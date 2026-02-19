# Linear Project Setup Guide for Stratist 45-Day Sprint

## Overview
This guide will help you translate your project tracker into Linear for smooth progress tracking.

## Project Structure

### 1. Create Project in Linear
- **Project Name**: Stratist 45-Day Sprint
- **Target Date**: March 20, 2026
- **Description**: Launch intelligence analysis platform with admin dashboard and automated competitive intelligence reports

### 2. Set Up Milestones

Create 7 milestones corresponding to each week:

| Milestone | Date Range | Goal | Success Metric |
|-----------|------------|------|----------------|
| Week 1: Foundation + Admin | Jan 31 - Feb 6 | Admin dashboard live + data collection working for 1 competitor | Admin dashboard functional + JSON files with BlackLine data + 50 G2 reviews |
| Week 2: Data + Knowledge | Feb 7 - Feb 13 | Full data collection for 4 competitors + knowledge library populated | Database with BlackLine, FloQast, Anaplan, Planful data + 10+ knowledge snippets |
| Week 3: Agents (Framework-Driven) | Feb 14 - Feb 20 | 4 core agents generating intelligence using database frameworks + knowledge | Agent outputs for HighRadius vs BlackLine + framework edits propagate |
| Week 4: Synthesis + Review | Feb 21 - Feb 27 | Strategy agent synthesizing insights + agent output review | Threat assessment + recommendations + admin can review/override outputs |
| Week 5: Report Generation | Feb 28 - Mar 6 | HTML report rendering | Beautiful HTML report with charts + insights |
| Week 6: Context + Testing | Mar 7 - Mar 13 | Customer context management + end-to-end testing | Report references HighRadius's positioning + admin dashboard edits propagate to final report |
| Week 7: Polish & Launch | Mar 14 - Mar 20 | Polish + ship | Report delivered to HighRadius on March 20, 2026 + admin dashboard fully functional |

### 3. Create Labels

Set up these labels for better categorization:

**By Type:**
- `frontend` - UI/UX work
- `backend` - Server-side logic
- `ai` - AI/ML integration
- `testing` - QA and testing tasks
- `integration` - Third-party API integrations
- `data-collection` - Web scraping and data gathering

**By Area:**
- `infrastructure` - Database, deployment
- `database` - Database-specific work
- `ui` - User interface
- `feature` - New features
- `api` - API development
- `content` - Content creation
- `documentation` - Docs and guides
- `bugfix` - Bug fixes
- `qa` - Quality assurance
- `review` - Review tasks
- `polish` - Final touches
- `deliverable` - Customer-facing deliverables
- `charts` - Chart/visualization work
- `reporting` - Report generation
- `email` - Email functionality

### 4. Import Tasks

**Option A: CSV Import (Recommended)**
1. Go to your Linear workspace
2. Click on "Settings" → "Import"
3. Select "CSV Import"
4. Upload `linear-import.csv`
5. Map fields:
   - Title → Title
   - Description → Description
   - Status → Status (map "Todo" to your backlog status)
   - Priority → Priority
   - Estimate → Estimate (hours)
   - Labels → Labels
   - Milestone → Milestone (or Cycle)
   - Assignee → Assignee

**Option B: Manual Creation**
Create issues manually using the CSV as reference

### 5. Set Up Cycles (Optional)

If you want to use Linear's cycle feature:
- Create 7 weekly cycles matching your sprint timeline
- Assign tasks to appropriate cycles instead of milestones

### 6. Create Views

Set up these saved views for easy tracking:

**View 1: By Week**
- Group by: Milestone
- Sort by: Priority (High → Low)

**View 2: By Type**
- Group by: Labels
- Filter: Show only current milestone

**View 3: Progress Dashboard**
- Filter: All tasks
- Display: Board view
- Columns: Todo → In Progress → In Review → Done

**View 4: Risk Tracker**
Create separate issues for risks:

| Risk | Priority | Mitigation |
|------|----------|------------|
| Data Collection Fails | High | Manual fallback—scrape data manually if API fails (Week 2) |
| Agent Output Quality Poor | Medium | Iterate on prompts Week 3-4, human review outputs (Week 4) |
| Report Not Ready by March 20 | Medium | Daily standups Week 6-7, cut scope if needed (e.g., remove charts) |
| Gemini API Latency/Cost | Low | Cache agent outputs, use Gemini Flash for faster/cheaper results (Week 3) |

### 7. Configure Project Settings

**Status Workflow:**
- Backlog → Todo → In Progress → In Review → Done → Canceled

**Priority Levels:**
- Urgent (P0) - Blockers
- High (P1) - Critical path items
- Medium (P2) - Important but not blocking
- Low (P3) - Nice to have

**Estimates:**
- Use hours as the unit
- Total project: ~250 hours across 7 weeks

### 8. Set Up Automations (Optional)

Linear automations you can set up:
1. **Auto-assign based on labels**: Assign `frontend` tasks to frontend dev
2. **Status updates**: Auto-move to "In Review" when PR is created
3. **Milestone progress alerts**: Get notified when milestone progress < 50% with 2 days left

### 9. Tracking Progress

**Daily:**
- Update task statuses
- Add comments on blockers
- Use Linear's "My Issues" view

**Weekly:**
- Review milestone completion %
- Check if success metrics are met
- Update risk status
- Plan next week's tasks

**Key Metrics to Track:**
- Tasks completed / Total tasks per week
- Estimated hours vs actual hours
- Number of blockers
- Milestone completion rate

### 10. Integration Tips

**GitHub Integration:**
- Connect Linear to GitHub
- Reference Linear issues in commit messages: `PROJ-123: Add PDF processing`
- PRs automatically update issue status

**Slack Integration:**
- Get notifications for task updates
- Create tasks from Slack
- Daily digest of your tasks

**API Access:**
- Use Linear API to pull metrics
- Create custom dashboards
- Automate reporting

## Quick Start Checklist

- [ ] Create "Stratist 45-Day Sprint" project in Linear
- [ ] Set up 7 weekly milestones
- [ ] Create all labels (frontend, backend, ai, etc.)
- [ ] Import tasks from `linear-import.csv`
- [ ] Create 4 risk-tracking issues
- [ ] Set up saved views (By Week, By Type, Progress Dashboard)
- [ ] Configure team assignments
- [ ] Set up GitHub integration (optional)
- [ ] Create first cycle (Week 1)
- [ ] Start moving tasks to "In Progress"

## Benefits of Using Linear

1. **Better Visibility**: See exactly what's in progress, blocked, or done
2. **Team Collaboration**: Comments, @mentions, task assignments
3. **Velocity Tracking**: Understand your team's capacity
4. **Integration**: GitHub, Slack, Figma, etc.
5. **Mobile Access**: Track progress on the go
6. **API Access**: Build custom integrations
7. **Keyboard Shortcuts**: Fast navigation (Cmd+K)
8. **Automatic Updates**: PRs auto-update issues

## Next Steps

1. Import the CSV into Linear
2. Assign tasks to team members
3. Start Week 1 and move first task to "In Progress"
4. Set up daily standup routine using Linear's "My Issues" view
5. Use Linear's project views to track milestone progress

## Resources

- Linear CSV Import: https://linear.app/docs/import-from-csv
- Linear API: https://developers.linear.app/
- Keyboard Shortcuts: Press `?` in Linear
