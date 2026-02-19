# Linear API Quick Reference

**One-page cheat sheet for common operations**

---

## Setup
```python
import requests

API_KEY = "lin_api_..."
headers = {"Authorization": API_KEY, "Content-Type": "application/json"}
url = "https://api.linear.app/graphql"

def gql(query, variables=None):
    r = requests.post(url, headers=headers, json={"query": query, "variables": variables})
    return r.json()
```

---

## Create Issue
```python
result = gql("""
mutation IssueCreate($teamId: String!, $title: String!, $description: String!) {
  issueCreate(input: { teamId: $teamId, title: $title, description: $description }) {
    issue { id identifier url }
  }
}
""", {"teamId": "...", "title": "...", "description": "..."})
```

---

## Update Issue
```python
# Description
gql("""
mutation { issueUpdate(id: "issue_id", input: { description: "..." }) { success } }
""")

# Priority (0=None, 1=Urgent, 2=High, 3=Medium, 4=Low)
gql("""
mutation { issueUpdate(id: "issue_id", input: { priority: 2 }) { success } }
""")

# Story Points
gql("""
mutation { issueUpdate(id: "issue_id", input: { estimate: 5 }) { success } }
""")

# Due Date
gql("""
mutation { issueUpdate(id: "issue_id", input: { dueDate: "2026-02-06" }) { success } }
""")
```

---

## Add Label
```python
# Create label
gql("""
mutation { issueLabelCreate(input: {
  teamId: "...",
  name: "Dev",
  color: "#3B82F6"
}) { issueLabel { id } } }
""")

# Add to issue
gql("""
mutation { issueUpdate(id: "issue_id", input: { labelIds: ["label_id"] }) { success } }
""")
```

---

## Create Cycle
```python
gql("""
mutation { cycleCreate(input: {
  teamId: "...",
  name: "Week 1",
  startsAt: "2026-01-31T00:00:00.000Z",
  endsAt: "2026-02-06T23:59:59.999Z"
}) { cycle { id } } }
""")

# Assign issue to cycle
gql("""
mutation { issueUpdate(id: "issue_id", input: { cycleId: "cycle_id" }) { success } }
""")
```

---

## Add Blocking Relationship
```python
# blocker_id blocks blocked_id
gql("""
mutation { issueRelationCreate(input: {
  issueId: "blocker_id",
  relatedIssueId: "blocked_id",
  type: blocks
}) { success } }
""")
```

---

## Query Issues
```python
# All issues
gql("query { issues(first: 100) { nodes { id identifier title } } }")

# Filter by state
gql("""
query { issues(filter: { state: { type: { eq: "started" } } }) {
  nodes { id identifier title }
} }
""")

# Filter by priority
gql("""
query { issues(filter: { priority: { eq: 1 } }) {
  nodes { id identifier title priority }
} }
""")
```

---

## Get Team ID
```python
result = gql("query { teams { nodes { id name } } }")
team_id = result["data"]["teams"]["nodes"][0]["id"]
```

---

## Enable Cycles
```python
gql("""
mutation { teamUpdate(id: "team_id", input: { cyclesEnabled: true }) { success } }
""")
```

---

## Common Errors & Fixes

| Error | Fix |
|-------|-----|
| "Field not found" | Check API docs for correct field name |
| Mutation returns null | Add required `teamId` |
| String escaping issues | Use GraphQL variables, not string interpolation |
| Cycles not visible | Enable cycles: `teamUpdate(input: { cyclesEnabled: true })` |
| Labels replaced | Query existing labels first, include in update |

---

## Priority Values
- `0` = No priority
- `1` = Urgent (🔴)
- `2` = High (🟠)
- `3` = Medium (🟡)
- `4` = Low (🟢)

---

## Date Formats
- Due dates: `"2026-02-06"` (YYYY-MM-DD)
- DateTime: `"2026-02-06T00:00:00.000Z"` (ISO 8601 with timezone)

---

## Relation Types
- `blocks` - This issue blocks another
- `blocked_by` - This issue is blocked by another
- `duplicate` - Duplicate issue
- `related` - Related issue

---

**See LINEAR_API_GUIDE.md for detailed explanations and troubleshooting.**
