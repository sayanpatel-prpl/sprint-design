#!/bin/bash

# Stratist MVP - Linear Import Script (REVISED Feb 13, 2026)
# Replaces the old 7-week PRD plan with focused 4-week sprint
#
# Reality check:
# - Review Intelligence Agent V3 is DONE and working great
# - HighRadius demo is next week
# - We need 3 more agents + report viewer + delivery, not admin dashboards
#
# Run: chmod +x linear-import.sh && ./linear-import.sh
#
# Prerequisites:
# 1. Install Linear CLI: npm install -g @linear/cli
# 2. Authenticate: linear auth
# 3. Set your team key below

TEAM="STRAT"  # Change to your Linear team key

echo "🚀 Creating Stratist MVP Sprint (Revised) in Linear..."
echo "Team: $TEAM"
echo ""
echo "⚠️  IMPORTANT: Cancel/archive all old 7-week PRD tickets first!"
echo ""

# ============================================================
# DONE - These exist to document what's already shipped
# (Don't import these - just for reference)
# ============================================================
# ✅ Supabase database setup (running, 2,993+ reviews)
# ✅ G2 scraper via Apify (all competitors scraped)
# ✅ Firecrawl integration (website scraping working)
# ✅ Data normalization + FP&A filtering
# ✅ Review Intelligence Agent V3 (anaplan-battlecards-v3.html)
# ✅ Basic frontend (Companies, Projects, Tenants pages)
# ✅ Backend API (Express + Supabase + OpenAI)

# ============================================================
# CUT - These are deferred indefinitely
# ============================================================
# ❌ Admin Dashboard for frameworks (curate manually)
# ❌ Knowledge Library UI (not needed for MVP)
# ❌ PDF processing pipeline (not needed for MVP)
# ❌ Agent Output Review/Override UI (review HTML yourself)
# ❌ Customer Context Manager UI (hardcode JSON config)
# ❌ Feedback survey system (just ask on calls)
# ❌ Prediction tracking spreadsheet (manual)
# ❌ Consulting frameworks in DB (hardcode in prompts)

# ============================================================
# DEMO SPRINT (Feb 13-18) - HighRadius demo next week
# ============================================================
echo "📅 Creating Demo Sprint issues..."

linear issue create \
  --team "$TEAM" \
  --title "Scrape FloQast G2 reviews into Supabase" \
  --description "FloQast has 1,000 reviews in backend/data/g2/floquast.json but need to verify they're in Supabase DB for the HighRadius battlecards script. If not, import from JSON or run Apify scraper.

**Due:** Feb 14
**Estimate:** 2 hours" \
  --label "Demo-Sprint" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Scrape Planful G2 reviews into Supabase" \
  --description "Planful has 436 reviews in backend/data/g2/planful.json but need to verify they're in Supabase DB. If not, import from JSON or run Apify scraper.

**Due:** Feb 14
**Estimate:** 2 hours" \
  --label "Demo-Sprint" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build HighRadius V3 battlecards script" \
  --description "Adapt generate-anaplan-battlecards-v3.js for HighRadius perspective.

**Key changes:**
- HighRadius is the CUSTOMER (not a competitor)
- Competitors: BlackLine, FloQast, Anaplan, Planful
- Include HighRadius self-assessment tab (184 G2 reviews)
- Same 4-phase pipeline, same quality as Anaplan V3

**Output:** /runs/highradius-battlecards-v3.html

**Due:** Feb 16
**Estimate:** 6 hours" \
  --label "Demo-Sprint" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Generate and QA HighRadius demo report" \
  --description "Run HighRadius V3 script. Review all tabs for quality.

**QA checklist:**
- [ ] All competitor tabs have unique insights
- [ ] Quote verification passing (>80%)
- [ ] HighRadius self-assessment is honest (not flattering)
- [ ] Landmine questions are specific and actionable
- [ ] Market overview comparison matrix is accurate
- [ ] No visual/rendering issues

**Due:** Feb 17
**Estimate:** 3 hours" \
  --label "Demo-Sprint" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Prep HighRadius demo" \
  --description "Update demo script for HighRadius-specific report.

**Prep:**
- Practice walkthrough (focus on their top 2 competitors)
- Prepare answers for: customization, accuracy, update frequency, other verticals
- Update DEMO_CHECKLIST.md with HighRadius-specific notes
- Test screen share, zoom level, scrolling

**Due:** Feb 18
**Estimate:** 2 hours" \
  --label "Demo-Sprint" \
  --priority 1

# ============================================================
# WEEK 1 POST-DEMO (Feb 19-25)
# ============================================================
echo "📅 Creating Week 1 (Post-Demo) issues..."

linear issue create \
  --team "$TEAM" \
  --title "Parameterize V3 battlecards script" \
  --description "Refactor so any customer + competitor set can be passed as config.

**Config format:**
\`\`\`json
{
  \"customer\": \"highradius\",
  \"customerName\": \"HighRadius\",
  \"competitors\": [\"blackline\", \"floqast\", \"anaplan\", \"planful\"],
  \"useCase\": \"FP&A\",
  \"selfReviewSource\": \"g2\"
}
\`\`\`

**No more separate scripts per customer.** One generate-battlecards-v3.js with config.

**Due:** Feb 25
**Estimate:** 8 hours" \
  --label "Week-1-Post-Demo" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Add customer context injection to prompts" \
  --description "Hardcoded JSON config (NOT admin UI) per customer.

**Context to inject:**
- Company name, ARR, target market
- Key differentiation (e.g., 'AI-first R2R with O2C bundle')
- Strategic goals
- What they want to hear about competitors

**Inject into GPT-4o prompts** so battlecard insights reference the customer's positioning.

**Due:** Feb 25
**Estimate:** 4 hours" \
  --label "Week-1-Post-Demo" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build Product Intelligence Agent" \
  --description "Second agent. Scrapes competitor blogs, press releases, changelogs.

**Pipeline:**
1. Firecrawl scrape competitor blog/press pages
2. Extract announcements (title, date, type, summary)
3. GPT-4o analysis: categorize (AI features, integrations, pricing, partnerships)
4. Identify strategic signals (upmarket push, innovation velocity, competitive positioning)
5. Output JSON per competitor

**Categories:** AI/ML features, integrations, pricing changes, partnerships, marketing campaigns, enterprise features

**Due:** Feb 25
**Estimate:** 10 hours" \
  --label "Week-1-Post-Demo" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Collect product announcements for 4 competitors" \
  --description "Scrape BlackLine, FloQast, Anaplan, Planful blogs and press pages. Last 90 days.

**Sources per competitor:**
- Company blog
- Press/news page
- Product changelog (if public)

**Store in Supabase** product_announcements table. Need this data before Product Intelligence Agent can analyze it.

**Due:** Feb 25
**Estimate:** 6 hours" \
  --label "Week-1-Post-Demo" \
  --priority 2

# ============================================================
# WEEK 2 (Feb 26 - Mar 4)
# ============================================================
echo "📅 Creating Week 2 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Build Strategy Synthesis Agent" \
  --description "Third and final agent. Takes Review Intelligence + Product Intelligence outputs.

**Generates:**
- Executive brief (3-paragraph strategic summary)
- Threat matrix (threat level + attack vector + vulnerability per competitor)
- 2-3 predictions with confidence scores and evidence
- Scenario-based recommendations (enterprise deal, mid-market, competitive bake-off)

**Approach:** Single GPT-4o call with all agent outputs as context + lightweight consulting frameworks hardcoded in prompt (Porter's, BCG matrix positioning).

**Due:** Mar 4
**Estimate:** 10 hours" \
  --label "Week-2" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build unified multi-agent report" \
  --description "Combine all 3 agents into one premium HTML report.

**Sections:**
1. Executive Intelligence Brief (from Strategy agent)
2. Strategic Threat Matrix (from Strategy agent)
3. Per-Competitor Battlecards (from Review Intelligence - already built)
4. Product Intelligence Timeline (from Product agent)
5. Predictive Intelligence (from Strategy agent)
6. Strategic Recommendations (from Strategy agent)

**Reuse V3 CSS/JS** patterns. Add new sections around existing battlecards.

**Due:** Mar 4
**Estimate:** 8 hours" \
  --label "Week-2" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Add Chart.js visualizations to report" \
  --description "Makes the report look like a \$2,500/month deliverable.

**Charts:**
- Sentiment comparison bar chart (competitors side by side)
- Category score radar chart (6 categories per competitor)
- Review volume trend line (last 12 months)
- Threat level visual (color-coded cards)

**Use Chart.js CDN** - embed in HTML report.

**Due:** Mar 4
**Estimate:** 6 hours" \
  --label "Week-2" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Build cross-signal pattern detection" \
  --description "Feed patterns into Strategy Synthesis Agent.

**Patterns:**
- Innovation plateau: low announcement frequency + declining review sentiment
- Upmarket expansion: enterprise hiring + new enterprise integrations
- Pricing pressure: review complaints about cost + competitor undercutting
- Product gap: feature requests in reviews + no matching announcements

**Due:** Mar 4
**Estimate:** 4 hours" \
  --label "Week-2" \
  --priority 2

# ============================================================
# WEEK 3 (Mar 5-11)
# ============================================================
echo "📅 Creating Week 3 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Build frontend report viewer" \
  --description "Customer logs in and sees their report.

**Simple implementation:**
- New Reports page in existing React frontend
- Fetch list of reports from backend (customer_id, date, HTML path)
- Click report → render in page (iframe or dangerouslySetInnerHTML)
- Show report date, competitor count, data freshness

**No editing.** Just viewing. This is so customers don't need us to email them files.

**Due:** Mar 11
**Estimate:** 8 hours" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Add PDF export" \
  --description "One-click PDF export from the report.

**Options (pick one):**
- Puppeteer headless Chrome (best fidelity, handles Chart.js)
- WeasyPrint (lighter, may struggle with charts)

Must preserve: charts, color coding, tab content (expand all for PDF), styling.

**Due:** Mar 11
**Estimate:** 4 hours" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Set up email delivery (SendGrid/Resend)" \
  --description "Professional report delivery via email.

**Setup:**
- Configure SendGrid or Resend
- Build email template (branded, professional)
- Attach PDF report
- Manual trigger for now (button in admin or CLI command)
- Test with HighRadius team

**Due:** Mar 11
**Estimate:** 3 hours" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Generate and deliver first paid report to HighRadius" \
  --description "The real deliverable. Full multi-agent report.

**Steps:**
1. Run parameterized V3 with HighRadius config + customer context
2. Run Product Intelligence Agent
3. Run Strategy Synthesis Agent
4. Generate unified report with charts
5. QA all sections
6. Export PDF
7. Email to HighRadius

**This is the milestone that validates the business.**

**Due:** Mar 11
**Estimate:** 4 hours" \
  --label "Week-3" \
  --priority 1

# ============================================================
# WEEK 4 BUFFER (Mar 12-18)
# ============================================================
echo "📅 Creating Week 4 (Buffer) issues..."

linear issue create \
  --team "$TEAM" \
  --title "Bug fixes and report quality iteration" \
  --description "Address HighRadius demo feedback. Fix rendering bugs, improve insight quality, adjust prompts based on what they found valuable vs not.

**Due:** Mar 18
**Estimate:** 8 hours" \
  --label "Week-4-Buffer" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Second customer onboarding" \
  --description "Use parameterized script to generate report for second customer from pipeline. Should be fast now - just configure competitor set and run.

**Due:** Mar 18
**Estimate:** 6 hours" \
  --label "Week-4-Buffer" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Monthly refresh automation" \
  --description "Cron job to re-scrape G2 reviews and regenerate reports monthly. Store previous reports for comparison. Basic scheduled task, not a complex pipeline.

**Due:** Mar 18
**Estimate:** 4 hours" \
  --label "Week-4-Buffer" \
  --priority 3

echo ""
echo "✅ All issues created! (20 new tickets replacing 50 old ones)"
echo ""
echo "📋 Summary:"
echo "   7 DONE (already shipped)"
echo "   5 Demo Sprint (Feb 13-18) - HighRadius demo"
echo "   4 Week 1 (Feb 19-25) - Parameterize + Product Agent"
echo "   4 Week 2 (Feb 26 - Mar 4) - Strategy Agent + Unified Report"
echo "   4 Week 3 (Mar 5-11) - Report Viewer + Delivery"
echo "   3 Week 4 (Mar 12-18) - Buffer + Second Customer"
echo ""
echo "⚠️  Next steps:"
echo "   1. Archive/cancel all old 7-week PRD tickets"
echo "   2. Create 4 cycles in Linear:"
echo "      - Demo Sprint: Feb 13 - Feb 18"
echo "      - Week 1 Post-Demo: Feb 19 - Feb 25"
echo "      - Week 2: Feb 26 - Mar 4"
echo "      - Week 3: Mar 5 - Mar 11"
echo "      - Week 4 Buffer: Mar 12 - Mar 18"
echo "   3. Assign issues to cycles based on labels"
