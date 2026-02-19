# Linear API Guide: Lessons Learned

**Created**: February 1, 2026
**Project**: Stratist 45-Day Sprint Setup
**Author**: Based on practical experience setting up 49 issues in Linear

---

## Table of Contents
1. [Quick Reference](#quick-reference)
2. [Common Pitfalls & Solutions](#common-pitfalls--solutions)
3. [Working Mutations](#working-mutations)
4. [Query Patterns](#query-patterns)
5. [Best Practices](#best-practices)
6. [Troubleshooting](#troubleshooting)
7. [Python Helper Functions](#python-helper-functions)

---

## Quick Reference

### Essential Constants
```python
API_KEY = "lin_api_..."  # Get from linear.app/settings/api
TEAM_ID = "..."          # Get from team query
BASE_URL = "https://api.linear.app/graphql"

headers = {
    "Authorization": API_KEY,
    "Content-Type": "application/json"
}
```

### Most Used Queries
```python
# Get all issues
query { issues(first: 100) { nodes { id identifier title } } }

# Get teams
query { teams { nodes { id name key } } }

# Get labels
query { issueLabels { nodes { id name color } } }

# Get cycles
query { cycles { nodes { id name startsAt endsAt } } }
```

---

## Common Pitfalls & Solutions

### 1. ❌ String Escaping in Descriptions (BIGGEST ISSUE!)

**Problem**: Multi-line descriptions with code blocks, quotes, newlines cause syntax errors.

**Bad Approach**:
```python
# This breaks with complex descriptions!
description = """
## Objective
Code example:
```python
def foo():
    print("hello")
```
"""

query = f'mutation {{ issueUpdate(id: "{id}", input: {{ description: "{description}" }}) {{ success }} }}'
```

**Good Approach**: Use GraphQL variables
```python
query = """
mutation IssueUpdate($id: String!, $description: String!) {
  issueUpdate(id: $id, input: { description: $description }) {
    success
  }
}
"""

variables = {
    "id": issue_id,
    "description": description  # No escaping needed!
}

response = requests.post(
    "https://api.linear.app/graphql",
    headers=headers,
    json={"query": query, "variables": variables}
)
```

**Key Lesson**: ALWAYS use variables for string content. Never string interpolation.

---

### 2. ❌ Invalid Mutation Field Names

**Problem**: Field names don't match Linear's schema

**Bad**:
```python
# addBlockedByIds doesn't exist!
issueUpdate(input: { addBlockedByIds: [...] })
```

**Good**:
```python
# Use issueRelationCreate instead
issueRelationCreate(input: {
  issueId: "id1",
  relatedIssueId: "id2",
  type: blocks
})
```

**How to Find Correct Fields**:
1. Check [Linear API docs](https://developers.linear.app/docs/graphql/working-with-the-graphql-api)
2. Use GraphQL introspection
3. Test in Linear's API explorer

---

### 3. ❌ Mutation Response Errors

**Problem**: Assuming mutation succeeded without checking

**Bad**:
```python
response = requests.post(url, json={...})
# Assuming it worked
return True
```

**Good**:
```python
response = requests.post(url, json={...})
result = response.json()

if "data" in result and result["data"]["issueUpdate"]["success"]:
    return True
else:
    print(f"Error: {result.get('errors', 'Unknown error')}")
    return False
```

**Key Lesson**: Always check for `errors` in response before accessing `data`.

---

### 4. ❌ Rate Limiting (Not Handling Retries)

**Problem**: Hitting API rate limits without backoff

**Good Approach**:
```python
import time

def api_call_with_retry(func, max_retries=3):
    for attempt in range(max_retries):
        try:
            response = func()
            result = response.json()

            if "errors" in result:
                error_msg = result["errors"][0].get("message", "")
                if "rate limit" in error_msg.lower():
                    wait_time = 2 ** attempt  # Exponential backoff
                    print(f"Rate limited. Waiting {wait_time}s...")
                    time.sleep(wait_time)
                    continue

            return result
        except Exception as e:
            if attempt == max_retries - 1:
                raise
            time.sleep(2 ** attempt)

    return None
```

---

### 5. ❌ Team ID Required (But Not Obvious)

**Problem**: Many mutations require `teamId` but error messages are unclear

**Example**: Creating labels requires team ID:
```python
# Won't work without teamId!
issueLabelCreate(input: {
  name: "Dev",
  color: "#3B82F6",
  teamId: "REQUIRED!"  # <-- Easy to miss
})
```

**Solution**: Always get team ID first:
```python
def get_team_id():
    query = "query { teams { nodes { id name } } }"
    response = requests.post(url, headers=headers, json={"query": query})
    teams = response.json()["data"]["teams"]["nodes"]
    return teams[0]["id"]  # Or filter by name
```

---

## Working Mutations

### Create Issue
```python
def create_issue(team_id, title, description):
    query = """
    mutation IssueCreate($teamId: String!, $title: String!, $description: String!) {
      issueCreate(input: {
        teamId: $teamId
        title: $title
        description: $description
      }) {
        success
        issue {
          id
          identifier
          url
        }
      }
    }
    """

    variables = {
        "teamId": team_id,
        "title": title,
        "description": description
    }

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": variables})
    return response.json()
```

### Update Issue (Description, Priority, Estimate)
```python
def update_issue(issue_id, description=None, priority=None, estimate=None):
    # Build input dynamically
    input_fields = {}
    if description:
        input_fields["description"] = description
    if priority is not None:
        input_fields["priority"] = priority
    if estimate is not None:
        input_fields["estimate"] = estimate

    query = """
    mutation IssueUpdate($id: String!, $input: IssueUpdateInput!) {
      issueUpdate(id: $id, input: $input) {
        success
        issue {
          id
          identifier
        }
      }
    }
    """

    variables = {
        "id": issue_id,
        "input": input_fields
    }

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": variables})
    return response.json()
```

### Add Label to Issue
```python
def add_label(issue_id, label_id):
    query = """
    mutation IssueUpdate($id: String!, $labelIds: [String!]!) {
      issueUpdate(id: $id, input: { labelIds: [$labelIds] }) {
        success
      }
    }
    """

    # Note: This REPLACES labels, not adds!
    # To add without replacing, query existing labels first

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": {
                               "id": issue_id,
                               "labelIds": [label_id]
                           }})
    return response.json()
```

### Create Blocking Relationship
```python
def add_blocking_relationship(blocker_id, blocked_id):
    """blocker_id blocks blocked_id"""
    query = """
    mutation IssueRelationCreate($blockerId: String!, $blockedId: String!) {
      issueRelationCreate(input: {
        issueId: $blockerId
        relatedIssueId: $blockedId
        type: blocks
      }) {
        success
      }
    }
    """

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": {
                               "blockerId": blocker_id,
                               "blockedId": blocked_id
                           }})
    return response.json()
```

### Assign to Cycle
```python
def assign_to_cycle(issue_id, cycle_id):
    query = """
    mutation IssueUpdate($id: String!, $cycleId: String!) {
      issueUpdate(id: $id, input: { cycleId: $cycleId }) {
        success
      }
    }
    """

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": {
                               "id": issue_id,
                               "cycleId": cycle_id
                           }})
    return response.json()
```

### Create Cycle
```python
def create_cycle(team_id, name, start_date, end_date):
    query = """
    mutation CycleCreate($teamId: String!, $name: String!, $startsAt: DateTime!, $endsAt: DateTime!) {
      cycleCreate(input: {
        teamId: $teamId
        name: $name
        startsAt: $startsAt
        endsAt: $endsAt
      }) {
        success
        cycle {
          id
          name
        }
      }
    }
    """

    # Dates must be ISO 8601 format with timezone
    variables = {
        "teamId": team_id,
        "name": name,
        "startsAt": f"{start_date}T00:00:00.000Z",
        "endsAt": f"{end_date}T23:59:59.999Z"
    }

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": variables})
    return response.json()
```

### Create Label
```python
def create_label(team_id, name, color, description=""):
    query = """
    mutation IssueLabelCreate($teamId: String!, $name: String!, $color: String!, $description: String) {
      issueLabelCreate(input: {
        teamId: $teamId
        name: $name
        color: $color
        description: $description
      }) {
        success
        issueLabel {
          id
          name
          color
        }
      }
    }
    """

    variables = {
        "teamId": team_id,
        "name": name,
        "color": color,
        "description": description
    }

    response = requests.post(BASE_URL, headers=headers,
                           json={"query": query, "variables": variables})
    return response.json()
```

---

## Query Patterns

### Get Issues with Full Details
```python
query = """
query {
  issues(first: 100, orderBy: createdAt) {
    nodes {
      id
      identifier
      title
      description
      priority
      estimate
      dueDate
      state {
        name
        type
      }
      assignee {
        name
        email
      }
      labels {
        nodes {
          name
          color
        }
      }
      cycle {
        name
      }
      relations {
        nodes {
          type
          relatedIssue {
            identifier
          }
        }
      }
    }
  }
}
"""
```

### Filter Issues
```python
# By state
query { issues(filter: { state: { type: { eq: "started" } } }) { ... } }

# By priority
query { issues(filter: { priority: { eq: 1 } }) { ... } }

# By label
query { issues(filter: { labels: { name: { eq: "Dev" } } }) { ... } }

# By cycle
query { issues(filter: { cycle: { name: { eq: "Week 1" } } }) { ... } }

# Multiple filters (AND)
query {
  issues(filter: {
    state: { type: { eq: "started" } }
    priority: { gte: 1 }
    labels: { name: { eq: "Dev" } }
  }) { ... }
}
```

### Pagination
```python
# First 50
query { issues(first: 50) { nodes { ... } } }

# Next 50 (use cursor from previous response)
query { issues(first: 50, after: "cursor_value") { nodes { ... } } }
```

---

## Best Practices

### 1. Use Helper Functions
```python
class LinearClient:
    def __init__(self, api_key):
        self.api_key = api_key
        self.headers = {
            "Authorization": api_key,
            "Content-Type": "application/json"
        }
        self.base_url = "https://api.linear.app/graphql"

    def query(self, query_str, variables=None):
        response = requests.post(
            self.base_url,
            headers=self.headers,
            json={"query": query_str, "variables": variables or {}}
        )
        result = response.json()

        if "errors" in result:
            raise Exception(f"GraphQL Error: {result['errors']}")

        return result["data"]

    def get_team_id(self, team_name=None):
        data = self.query("query { teams { nodes { id name } } }")
        teams = data["teams"]["nodes"]
        if team_name:
            return next(t["id"] for t in teams if t["name"] == team_name)
        return teams[0]["id"]

    # ... more helper methods
```

### 2. Batch Operations
```python
# Don't do this (50 API calls!)
for issue in issues:
    update_issue(issue.id, priority=2)

# Do this (1 API call)
# ... but Linear doesn't support batch mutations
# So use threading for parallel requests:

from concurrent.futures import ThreadPoolExecutor

def update_all_priorities(issues, priority):
    with ThreadPoolExecutor(max_workers=5) as executor:
        futures = [
            executor.submit(update_issue, issue.id, priority=priority)
            for issue in issues
        ]
        results = [f.result() for f in futures]
    return results
```

### 3. Error Handling
```python
def safe_mutation(mutation_func, *args, **kwargs):
    try:
        result = mutation_func(*args, **kwargs)

        if "errors" in result:
            print(f"GraphQL Errors: {result['errors']}")
            return None

        if "data" not in result:
            print("No data in response")
            return None

        return result["data"]

    except requests.exceptions.RequestException as e:
        print(f"Network error: {e}")
        return None
    except Exception as e:
        print(f"Unexpected error: {e}")
        return None
```

### 4. Validation Before Mutation
```python
def update_issue_safe(issue_id, **kwargs):
    # Validate inputs
    if "priority" in kwargs:
        if not 0 <= kwargs["priority"] <= 4:
            raise ValueError("Priority must be 0-4")

    if "estimate" in kwargs:
        if kwargs["estimate"] < 0:
            raise ValueError("Estimate must be positive")

    # Proceed with mutation
    return update_issue(issue_id, **kwargs)
```

---

## Troubleshooting

### Issue: "Field not found" Error
**Cause**: Field name doesn't exist in schema
**Solution**: Check [Linear API docs](https://developers.linear.app/docs/graphql/working-with-the-graphql-api) or use introspection query

### Issue: Mutation Returns Null
**Cause**: Missing required field (often `teamId`)
**Solution**: Check mutation requirements, add missing fields

### Issue: Labels Not Appearing
**Cause**: Using `labelIds` replaces all labels, not adds
**Solution**: Query existing labels first, then include them in update:
```python
# Get current labels
current_labels = get_issue_labels(issue_id)
# Add new label
all_labels = current_labels + [new_label_id]
# Update with all labels
update_issue(issue_id, labelIds=all_labels)
```

### Issue: Cycles Not Visible
**Cause**: Cycles feature disabled for team
**Solution**: Enable cycles:
```python
mutation {
  teamUpdate(id: "team_id", input: { cyclesEnabled: true }) {
    success
  }
}
```

### Issue: "Invalid DateTime" Error
**Cause**: Date format incorrect
**Solution**: Use ISO 8601 with timezone:
```python
# Good: "2026-02-01T00:00:00.000Z"
# Bad: "2026-02-01"
```

### Issue: Dependency Relationships Not Working
**Cause**: Using wrong mutation (issueUpdate vs issueRelationCreate)
**Solution**: Use `issueRelationCreate` for blocking relationships

---

## Python Helper Functions

### Complete Working Example
```python
import requests
from typing import Optional, Dict, Any

class LinearAPI:
    def __init__(self, api_key: str):
        self.api_key = api_key
        self.base_url = "https://api.linear.app/graphql"
        self.headers = {
            "Authorization": api_key,
            "Content-Type": "application/json"
        }

    def execute(self, query: str, variables: Optional[Dict] = None) -> Dict[str, Any]:
        """Execute GraphQL query/mutation with error handling"""
        response = requests.post(
            self.base_url,
            headers=self.headers,
            json={"query": query, "variables": variables or {}}
        )

        result = response.json()

        if "errors" in result:
            raise Exception(f"GraphQL Error: {result['errors']}")

        return result.get("data", {})

    def get_team_id(self, team_name: Optional[str] = None) -> str:
        """Get team ID by name or return first team"""
        data = self.execute("query { teams { nodes { id name } } }")
        teams = data["teams"]["nodes"]

        if team_name:
            team = next((t for t in teams if t["name"] == team_name), None)
            if not team:
                raise ValueError(f"Team '{team_name}' not found")
            return team["id"]

        return teams[0]["id"]

    def create_issue(self, team_id: str, title: str,
                    description: str = "", **kwargs) -> Dict:
        """Create new issue with optional fields"""
        query = """
        mutation IssueCreate($input: IssueCreateInput!) {
          issueCreate(input: $input) {
            success
            issue {
              id
              identifier
              title
              url
            }
          }
        }
        """

        input_data = {
            "teamId": team_id,
            "title": title,
            "description": description,
            **kwargs
        }

        data = self.execute(query, {"input": input_data})
        return data["issueCreate"]["issue"]

    def update_issue(self, issue_id: str, **kwargs) -> bool:
        """Update issue with any supported fields"""
        query = """
        mutation IssueUpdate($id: String!, $input: IssueUpdateInput!) {
          issueUpdate(id: $id, input: $input) {
            success
          }
        }
        """

        data = self.execute(query, {"id": issue_id, "input": kwargs})
        return data["issueUpdate"]["success"]

    def add_blocking_relation(self, blocker_id: str, blocked_id: str) -> bool:
        """Create blocking relationship: blocker_id blocks blocked_id"""
        query = """
        mutation IssueRelationCreate($blockerId: String!, $blockedId: String!) {
          issueRelationCreate(input: {
            issueId: $blockerId
            relatedIssueId: $blockedId
            type: blocks
          }) {
            success
          }
        }
        """

        data = self.execute(query, {
            "blockerId": blocker_id,
            "blockedId": blocked_id
        })
        return data["issueRelationCreate"]["success"]

    def create_label(self, team_id: str, name: str,
                    color: str, description: str = "") -> Dict:
        """Create new label"""
        query = """
        mutation IssueLabelCreate($input: IssueLabelCreateInput!) {
          issueLabelCreate(input: $input) {
            success
            issueLabel {
              id
              name
              color
            }
          }
        }
        """

        input_data = {
            "teamId": team_id,
            "name": name,
            "color": color,
            "description": description
        }

        data = self.execute(query, {"input": input_data})
        return data["issueLabelCreate"]["issueLabel"]

# Usage example
if __name__ == "__main__":
    api = LinearAPI("lin_api_...")

    # Get team
    team_id = api.get_team_id("Pricio")

    # Create issue
    issue = api.create_issue(
        team_id=team_id,
        title="Test Issue",
        description="This is a test",
        priority=2,
        estimate=3
    )

    print(f"Created: {issue['identifier']} - {issue['url']}")
```

---

## Key Learnings Summary

### ✅ DO
1. **Use GraphQL variables** for all string content (descriptions, titles)
2. **Check for errors** in response before accessing data
3. **Get team ID first** - many mutations require it
4. **Use issueRelationCreate** for blocking relationships
5. **Enable features** (like cycles) via teamUpdate before using
6. **Use ISO 8601 dates** with timezone (e.g., "2026-02-01T00:00:00.000Z")
7. **Handle rate limits** with exponential backoff
8. **Validate inputs** before sending mutations

### ❌ DON'T
1. **Don't use string interpolation** for descriptions (escaping nightmare)
2. **Don't assume mutations worked** - always check response
3. **Don't hardcode team IDs** - query them
4. **Don't batch update** the same issue field multiple times
5. **Don't forget teamId** in create mutations
6. **Don't use addBlockedByIds** - it doesn't exist (use issueRelationCreate)
7. **Don't skip error handling** - GraphQL can fail silently

---

## Resources

- [Linear API Documentation](https://developers.linear.app/docs/graphql/working-with-the-graphql-api)
- [Linear GraphQL Schema](https://studio.apollographql.com/public/Linear-API/variant/current/home)
- [Linear API Explorer](https://developers.linear.app/docs/graphql/working-with-the-graphql-api#using-the-api-explorer)

---

## Changelog

**February 1, 2026**
- Initial creation based on Stratist sprint setup experience
- Documented all pitfalls encountered
- Added working code examples
- Included complete Python helper class

---

**Next Steps**: Whenever you work with Linear API, reference this guide to avoid common pitfalls!
