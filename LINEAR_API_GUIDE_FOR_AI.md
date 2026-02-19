# Linear API Guide for AI Assistants

**Purpose**: Guide for Claude Code (and other AI assistants) to successfully work with Linear API without struggling.

**Date Created**: February 1, 2026
**Lessons From**: Setting up 49 issues for Stratist sprint - many errors, many learnings

---

## ⚠️ CRITICAL: Read This First

### The #1 Rule: ALWAYS Use GraphQL Variables

**YOU WILL BE TEMPTED** to use f-strings or string interpolation for descriptions. **DON'T!**

```python
# ❌ THIS WILL FAIL - You'll get syntax errors with multi-line descriptions, code blocks, quotes
description = """## Objective
Build something with code:
```python
def foo():
    print("hello")
```
"""
query = f'mutation {{ issueUpdate(id: "{id}", input: {{ description: "{description}" }}) }}'  # FAILS!

# ✅ THIS WORKS - GraphQL handles escaping automatically
query = """
mutation IssueUpdate($id: String!, $description: String!) {
  issueUpdate(id: $id, input: { description: $description }) {
    success
  }
}
"""
variables = {"id": issue_id, "description": description}  # ✅ No escaping needed!
response = requests.post(url, headers=headers, json={"query": query, "variables": variables})
```

**Why this matters**: Linear issue descriptions often contain:
- Multiple paragraphs
- Code blocks with triple backticks
- Quotes (single and double)
- Special characters
- Newlines

String interpolation **will fail** with any of these. GraphQL variables handle it automatically.

---

## Working Code Templates

### Template 1: Create Issue (RELIABLE)

```python
import requests

API_KEY = "lin_api_..."
headers = {"Authorization": API_KEY, "Content-Type": "application/json"}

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

    response = requests.post(
        "https://api.linear.app/graphql",
        headers=headers,
        json={"query": query, "variables": variables}
    )

    result = response.json()

    # IMPORTANT: Check for errors BEFORE accessing data
    if "errors" in result:
        print(f"Error: {result['errors']}")
        return None

    return result["data"]["issueCreate"]["issue"]
```

### Template 2: Update Issue (RELIABLE)

```python
def update_issue(issue_id, description=None, priority=None, estimate=None):
    query = """
    mutation IssueUpdate($id: String!, $input: IssueUpdateInput!) {
      issueUpdate(id: $id, input: $input) {
        success
      }
    }
    """

    # Build input dynamically - only include fields that are provided
    input_data = {}
    if description is not None:
        input_data["description"] = description
    if priority is not None:
        input_data["priority"] = priority
    if estimate is not None:
        input_data["estimate"] = estimate

    variables = {
        "id": issue_id,
        "input": input_data
    }

    response = requests.post(
        "https://api.linear.app/graphql",
        headers=headers,
        json={"query": query, "variables": variables}
    )

    result = response.json()

    if "errors" in result:
        print(f"Error: {result['errors']}")
        return False

    return result["data"]["issueUpdate"]["success"]
```

### Template 3: Add Blocking Relationship (TRICKY!)

```python
# ❌ WRONG - This mutation doesn't exist!
# issueUpdate(input: { addBlockedByIds: [...] })

# ✅ CORRECT - Use issueRelationCreate
def add_blocking_relationship(blocker_issue_id, blocked_issue_id):
    """blocker_issue_id will block blocked_issue_id"""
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

    response = requests.post(
        "https://api.linear.app/graphql",
        headers=headers,
        json={"query": query, "variables": {
            "blockerId": blocker_issue_id,
            "blockedId": blocked_issue_id
        }}
    )

    result = response.json()

    if "errors" in result:
        print(f"Error: {result['errors']}")
        return False

    return result["data"]["issueRelationCreate"]["success"]
```

### Template 4: Create Label (REQUIRES TEAM_ID!)

```python
def create_label(team_id, name, color, description=""):
    # CRITICAL: team_id is REQUIRED but error messages don't make this clear!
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
        "teamId": team_id,  # Don't forget this!
        "name": name,
        "color": color,
        "description": description
    }

    response = requests.post(
        "https://api.linear.app/graphql",
        headers=headers,
        json={"query": query, "variables": variables}
    )

    result = response.json()

    if "errors" in result:
        print(f"Error: {result['errors']}")
        return None

    return result["data"]["issueLabelCreate"]["issueLabel"]
```

### Template 5: Get Team ID (DO THIS FIRST!)

```python
def get_team_id(team_name=None):
    query = "query { teams { nodes { id name } } }"

    response = requests.post(
        "https://api.linear.app/graphql",
        headers=headers,
        json={"query": query}
    )

    result = response.json()
    teams = result["data"]["teams"]["nodes"]

    if team_name:
        team = next((t for t in teams if t["name"] == team_name), None)
        if team:
            return team["id"]

    # Return first team if no name specified
    return teams[0]["id"]
```

---

## Common Mistakes to Avoid

### Mistake #1: String Interpolation for Complex Content
**Symptom**: SyntaxError, "invalid syntax" when running Python script
**Cause**: Using f-strings or % formatting for descriptions with code blocks, quotes, newlines
**Solution**: ALWAYS use GraphQL variables (see Template 1)

### Mistake #2: Forgetting to Check for Errors
**Symptom**: KeyError: 'data' when accessing response
**Cause**: Mutation failed but you assumed it succeeded
**Solution**:
```python
result = response.json()
if "errors" in result:
    print(f"Error: {result['errors']}")
    return None
# Now safe to access result["data"]
```

### Mistake #3: Missing teamId
**Symptom**: Mutation returns null or fails silently
**Cause**: Many mutations require `teamId` but error messages are unclear
**Solution**: Get team ID first (Template 5), include in all create mutations

### Mistake #4: Using Wrong Mutation for Dependencies
**Symptom**: "Field addBlockedByIds not found"
**Cause**: Trying to use issueUpdate for blocking relationships
**Solution**: Use `issueRelationCreate` instead (Template 3)

### Mistake #5: Forgetting to Enable Features
**Symptom**: Created cycles but they don't appear in UI
**Cause**: Cycles feature disabled for team
**Solution**:
```python
# Enable cycles first
mutation = """
mutation { teamUpdate(id: "team_id", input: { cyclesEnabled: true }) { success } }
"""
```

### Mistake #6: Wrong Date Format
**Symptom**: "Invalid DateTime" error
**Cause**: Using wrong date format
**Solution**:
- Due dates: `"2026-02-06"` (YYYY-MM-DD)
- DateTime (cycles): `"2026-02-06T00:00:00.000Z"` (ISO 8601 with timezone)

### Mistake #7: Label Replacement Instead of Addition
**Symptom**: Adding label removes other labels
**Cause**: `labelIds` replaces all labels, doesn't append
**Solution**: Query existing labels first, include them in update:
```python
# Get current labels
current_labels = get_issue_labels(issue_id)
# Add new label to list
all_labels = current_labels + [new_label_id]
# Update with complete list
update_issue(issue_id, labelIds=all_labels)
```

---

## Step-by-Step Workflow

When the human asks you to work with Linear API, follow this sequence:

### Step 1: Get Team ID
```python
team_id = get_team_id()  # Or get_team_id("Pricio")
print(f"Team ID: {team_id}")
```

### Step 2: For Any Create Mutation
- Use Template 1 (create_issue) as reference
- ALWAYS use GraphQL variables for string content
- ALWAYS include teamId for labels, cycles, issues
- ALWAYS check for errors before accessing data

### Step 3: For Any Update Mutation
- Use Template 2 (update_issue) as reference
- Build input object dynamically
- Use GraphQL variables
- Check for errors

### Step 4: For Bulk Operations
```python
# Don't do 50 sequential API calls - use parallel processing
from concurrent.futures import ThreadPoolExecutor

issues = [...]  # List of issue IDs

def update_single(issue_id):
    return update_issue(issue_id, priority=2)

with ThreadPoolExecutor(max_workers=5) as executor:
    results = list(executor.map(update_single, issues))

print(f"Updated {sum(results)} issues")
```

### Step 5: Verify Success
After bulk operations:
```python
# Query to verify
query = "query { issues(first: 10) { nodes { id priority } } }"
result = requests.post(url, headers=headers, json={"query": query})
print(result.json())
```

---

## Debugging Checklist

If mutation fails, check:

1. ✅ Are you using GraphQL variables (not string interpolation)?
2. ✅ Did you check for `"errors"` in response before accessing `"data"`?
3. ✅ Did you include `teamId` for create mutations?
4. ✅ Is the field name correct? (Check Linear API docs)
5. ✅ Is the date format correct? (ISO 8601 for DateTime)
6. ✅ Did you enable the feature? (e.g., cycles)
7. ✅ Are you using the right mutation? (issueRelationCreate for blocking)

---

## Priority Values Reference

```python
0 = No priority
1 = Urgent (🔴)
2 = High (🟠)
3 = Medium (🟡)
4 = Low (🟢)
```

---

## When Human Says "Update Linear Issues"

### Safe Approach:
1. Ask: "How many issues are we updating?" (If >10, suggest showing sample first)
2. Get team_id first
3. Test with 1-2 issues first
4. Show results to human
5. If approved, proceed with bulk update
6. Report: "Updated X/Y issues successfully"

### If Errors Occur:
1. Print the error clearly
2. Explain what likely went wrong
3. Suggest fix
4. Ask if human wants to try the fix

---

## Example Session

```
Human: "Create 5 issues in Linear"

You (AI):
1. First, let me get the team ID
2. Then I'll create the issues using GraphQL variables
3. I'll show you the results

[Run get_team_id()]
Team ID: abc123

[Create issues using Template 1]
✓ Created PRI-1: First issue
✓ Created PRI-2: Second issue
✓ Created PRI-3: Third issue
✓ Created PRI-4: Fourth issue
✓ Created PRI-5: Fifth issue

All 5 issues created successfully!
URLs:
- https://linear.app/team/issue/PRI-1
- https://linear.app/team/issue/PRI-2
...
```

---

## Red Flags (Things That Will Fail)

🚩 Using f-strings for descriptions with code blocks
🚩 Using string concatenation for GraphQL queries
🚩 Not checking for errors before accessing result["data"]
🚩 Forgetting teamId in create mutations
🚩 Using issueUpdate for blocking relationships
🚩 Assuming mutations succeeded without verification
🚩 Not handling rate limits (add retry logic for production)

---

## Green Flags (Things That Work)

✅ GraphQL variables for ALL string content
✅ Error checking before data access
✅ Getting team_id first
✅ Using correct mutation types
✅ ISO 8601 dates with timezone
✅ Parallel processing for bulk operations
✅ Testing with small sample before bulk updates

---

## Final Advice for AI

**When in doubt:**
1. Use the templates above - they're tested and work
2. Use GraphQL variables - ALWAYS
3. Check for errors - ALWAYS
4. Test with 1-2 items first - ALWAYS
5. Show results to human before bulk operations

**Remember**: The human is building a product (Stratist). They'll likely ask you to:
- Create many issues
- Update descriptions
- Set up dependencies
- Add labels/cycles
- Bulk operations

Use the templates, avoid the red flags, and you'll succeed!

---

**This guide was created after struggling through 49 issues. Learn from these mistakes - you don't have to repeat them!**
