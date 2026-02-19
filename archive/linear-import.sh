#!/bin/bash

# Stratist MVP - Linear Import Script
# Run: chmod +x linear-import.sh && ./linear-import.sh
#
# Prerequisites:
# 1. Install Linear CLI: npm install -g @linear/cli
# 2. Authenticate: linear auth
# 3. Set your team key below
# 4. Create cycles FIRST (see step 1 below)

TEAM="STRAT"  # Change this to your Linear team key (e.g., "ENG", "PROD", etc.)

echo "🚀 Creating Stratist MVP Sprint in Linear..."
echo "Team: $TEAM"
echo ""

# ============================================================
# STEP 1: CREATE CYCLES FIRST (Run these manually in Linear or via API)
# ============================================================
# Linear CLI doesn't support cycle creation directly.
# Create these cycles manually in Linear Settings → Cycles:
#
# Cycle Name                  | Start Date  | End Date
# --------------------------- | ----------- | ----------
# Week 1: Foundation + Admin  | 2026-01-31  | 2026-02-06
# Week 2: Data + Knowledge    | 2026-02-07  | 2026-02-13
# Week 3: Agent Development   | 2026-02-14  | 2026-02-20
# Week 4: Synthesis + Review  | 2026-02-21  | 2026-02-27
# Week 5: Report Generation   | 2026-02-28  | 2026-03-06
# Week 6: Customer Context    | 2026-03-07  | 2026-03-13
# Week 7: Polish & Launch     | 2026-03-14  | 2026-03-20
#
# After creating cycles, get cycle IDs with: linear cycle list --team $TEAM
# Then update the variables below:

CYCLE_WEEK1=""  # e.g., "abc123"
CYCLE_WEEK2=""
CYCLE_WEEK3=""
CYCLE_WEEK4=""
CYCLE_WEEK5=""
CYCLE_WEEK6=""
CYCLE_WEEK7=""

# ============================================================
# WEEK 1: Foundation + Admin Dashboard (Jan 31 - Feb 6)
# Due: Feb 6, 2026
# ============================================================
echo "📅 Creating Week 1 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Set up PostgreSQL database (including admin tables)" \
  --description "Install PostgreSQL, create database, run schema migrations.

**Tables to create:**
- competitors
- customers
- pricing_snapshots
- product_announcements
- reviews
- agent_outputs
- reports
- frameworks (admin)
- knowledge_snippets (admin)
- agent_output_overrides (admin)

**Due:** Feb 6, 2026
**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 1 \
  ${CYCLE_WEEK1:+--cycle "$CYCLE_WEEK1"}

linear issue create \
  --team "$TEAM" \
  --title "Build Admin Dashboard UI (React + Tailwind)" \
  --description "Create React app with Tailwind CSS, set up basic routing.

**Setup:**
- Create React 18+ app
- Configure Tailwind CSS
- Set up React Router
- Create basic layout/navigation

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build Frameworks Manager (admin feature)" \
  --description "CRUD interface for 5 consulting frameworks.

**Features:**
- List all frameworks
- Edit framework JSON inline
- Preview how framework appears in agent prompts
- Save changes to database

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build Knowledge Library (admin feature)" \
  --description "Interface for adding URLs, text, PDF uploads with tagging.

**Features:**
- Add knowledge snippets (URL, text, PDF)
- Tagging system (pricing, positioning, enterprise, etc.)
- Relevance scoring (1-10)
- Search and filter by tags

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build PDF processing pipeline" \
  --description "PyPDF2/pdfplumber + Gemini Flash auto-summarization.

**Features:**
- Extract text from PDF
- Auto-summarize with Gemini Flash
- Extract competitive insights
- Store in knowledge_snippets table

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Integrate Firecrawl API" \
  --description "Sign up for Firecrawl, get API key, test web scraping.

**Tasks:**
- Sign up for Firecrawl account
- Get API key
- Write wrapper for scraping competitor websites
- Test with BlackLine website

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Integrate G2 API (or scraper)" \
  --description "Fetch BlackLine reviews from G2, parse JSON response.

**Tasks:**
- Research G2 API access
- Implement scraping fallback if needed
- Parse review data (rating, pros, cons, date)
- Store in reviews table

**Estimate:** 5 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Build data normalization scripts" \
  --description "HTML → JSON schema for pricing, reviews.

**Schemas:**
- Company info (positioning, target_market, product_focus)
- Pricing signals (from reviews, website)
- Review metrics (ratings, sentiment)

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-1" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Test: Upload Gartner PDF → Extract insights" \
  --description "Verify PDF upload, text extraction, Gemini summarization works.

**Acceptance Criteria:**
- [ ] PDF uploads successfully
- [ ] Text extracted correctly
- [ ] Gemini summary generated
- [ ] Insights visible in knowledge library

**Estimate:** 2 hours
**Owner:** QA" \
  --label "Week-1" \
  --priority 3

linear issue create \
  --team "$TEAM" \
  --title "Test: Scrape BlackLine website + G2 reviews" \
  --description "Verify data extracted correctly, 50+ reviews captured.

**Acceptance Criteria:**
- [ ] BlackLine website scraped successfully
- [ ] Company info extracted (positioning, products)
- [ ] 50+ G2 reviews fetched
- [ ] Data stored in PostgreSQL

**Estimate:** 2 hours
**Owner:** QA" \
  --label "Week-1" \
  --priority 3

# ============================================================
# WEEK 2: Data Pipeline + Knowledge Accumulation (Feb 7 - Feb 13)
# ============================================================
echo "📅 Creating Week 2 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Scrape FloQast pricing + reviews" \
  --description "Use Firecrawl to scrape FloQast website and G2 reviews.

**Data to extract:**
- Company positioning
- Product features
- Integration info
- G2 reviews (50+)

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-2" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Scrape Anaplan pricing + reviews" \
  --description "Use Firecrawl to scrape Anaplan website and G2 reviews.

**Data to extract:**
- Company positioning
- Product features
- Integration info
- G2 reviews (50+)

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-2" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Scrape Planful pricing + reviews" \
  --description "Use Firecrawl to scrape Planful website and G2 reviews.

**Data to extract:**
- Company positioning
- Product features
- Integration info
- G2 reviews (50+)

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-2" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Collect product announcements (blogs/press releases)" \
  --description "Scrape competitor blogs and press release pages.

**Sources:**
- Company blog RSS feeds
- Press release pages
- Last 90 days of announcements

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-2" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Store all data in PostgreSQL" \
  --description "Ensure all scraped data is properly stored.

**Tables to populate:**
- competitors
- pricing_snapshots
- product_announcements
- reviews

**Estimate:** 3 hours
**Owner:** Dev" \
  --label "Week-2" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Data quality validation (>90% fields populated)" \
  --description "Validate data quality across all scraped competitors.

**Checks:**
- >90% of required fields populated
- No duplicate entries
- Dates parsed correctly
- Review counts match G2

**Estimate:** 3 hours
**Owner:** QA" \
  --label "Week-2" \
  --priority 3

linear issue create \
  --team "$TEAM" \
  --title "Populate knowledge library (Reddit, podcasts, PDFs)" \
  --description "Add 10+ high-quality snippets with tags.

**Sources to find:**
- Reddit threads about financial close tools
- Podcast transcripts (CFO Stack, etc.)
- Analyst reports (Gartner, Forrester)
- Industry articles

**Target:** 10+ snippets with relevance score 7+

**Estimate:** 6 hours
**Owner:** Product" \
  --label "Week-2" \
  --priority 1

# ============================================================
# WEEK 3: Agent Development (Feb 14 - Feb 20)
# ============================================================
echo "📅 Creating Week 3 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Integrate Gemini API" \
  --description "Set up Gemini API for agent intelligence.

**Tasks:**
- Get Gemini API key
- Create API wrapper
- Test basic prompts
- Configure Gemini Flash for cost efficiency

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build Pricing Analysis Agent" \
  --description "Agent for analyzing competitor pricing strategies.

**Features:**
- Pulls knowledge snippets from DB
- Analyzes pricing signals from reviews
- Compares pricing models
- Outputs JSON with pricing insights

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build Product Intelligence Agent" \
  --description "Agent for analyzing product announcements.

**Features:**
- Categorizes announcements (AI, integrations, marketing)
- Compares announcement frequency
- Identifies strategic signals
- Outputs JSON with product insights

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build Review Intelligence Agent" \
  --description "Agent for analyzing customer sentiment.

**Features:**
- Identifies praise/criticism themes
- Calculates mention frequencies
- Compares category scores vs competitors
- Outputs JSON with sentiment insights

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-3" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build knowledge injection logic" \
  --description "Agents pull relevant snippets based on tags.

**Features:**
- Query knowledge_snippets by tags
- Filter by relevance score
- Format for agent prompts
- Handle PDFs (use summary, not full text)

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-3" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Test: Edit framework → Regenerate agent output" \
  --description "Verify framework edits in admin propagate to agent outputs.

**Acceptance Criteria:**
- [ ] Edit Porter's Five Forces in admin
- [ ] Regenerate agent output
- [ ] Verify new framework text appears in output
- [ ] Changes persist after page refresh

**Estimate:** 2 hours
**Owner:** QA" \
  --label "Week-3" \
  --priority 3

linear issue create \
  --team "$TEAM" \
  --title "Test: Generate insights for HighRadius vs BlackLine" \
  --description "Review agent outputs, validate JSON structure.

**Acceptance Criteria:**
- [ ] Pricing agent produces valid JSON
- [ ] Product agent produces valid JSON
- [ ] Review agent produces valid JSON
- [ ] Insights are relevant to HighRadius context

**Estimate:** 4 hours
**Owner:** Product" \
  --label "Week-3" \
  --priority 3

# ============================================================
# WEEK 4: Synthesis Agent + Admin Review (Feb 21 - Feb 27)
# ============================================================
echo "📅 Creating Week 4 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Build Strategy Consulting Agent" \
  --description "Master synthesizer agent pulling all insights together.

**Features:**
- Pulls frameworks from database
- Synthesizes pricing + product + review intelligence
- Generates threat matrix
- Creates strategic recommendations
- Outputs executive brief

**Estimate:** 10 hours
**Owner:** Dev" \
  --label "Week-4" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Load 5 consulting frameworks into database" \
  --description "Seed the frameworks table with initial frameworks.

**Frameworks:**
1. Porter's Five Forces
2. BCG Growth-Share Matrix
3. Strategic Positioning
4. Crossing the Chasm
5. Jobs-to-be-Done

**Estimate:** 4 hours
**Owner:** Product" \
  --label "Week-4" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build cross-signal pattern detection" \
  --description "Logic for identifying patterns across agent outputs.

**Patterns to detect:**
- Innovation plateau (low announcement frequency)
- Sentiment-price disconnect
- Upmarket expansion signals

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-4" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Build threat matrix generation" \
  --description "Generate threat matrix for each competitor.

**Output:**
- Threat level (HIGH/MEDIUM/LOW)
- Primary attack vector
- Vulnerability
- Evidence list

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-4" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Build Agent Output Review feature (admin)" \
  --description "Preview/override agent outputs before report generation.

**Features:**
- List all agent outputs
- Preview JSON in formatted view
- Override specific fields
- Track edit reason
- Apply overrides to report

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-4" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Test: Preview outputs → Override → Verify applied" \
  --description "Ensure overrides propagate to final report.

**Acceptance Criteria:**
- [ ] Can preview agent output in admin
- [ ] Can override specific insight
- [ ] Override persists in database
- [ ] Report shows overridden value

**Estimate:** 2 hours
**Owner:** QA" \
  --label "Week-4" \
  --priority 3

linear issue create \
  --team "$TEAM" \
  --title "Test: Generate strategic recommendations for HighRadius" \
  --description "Validate strategy agent output quality.

**Acceptance Criteria:**
- [ ] Threat matrix generated for all 4 competitors
- [ ] Predictions have confidence scores
- [ ] Recommendations are scenario-based
- [ ] Executive brief is coherent

**Estimate:** 4 hours
**Owner:** Product" \
  --label "Week-4" \
  --priority 3

# ============================================================
# WEEK 5: Report Generation (Feb 28 - Mar 6)
# ============================================================
echo "📅 Creating Week 5 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Build HTML report template" \
  --description "Based on landing-page-v2.html style, Jinja2 templating.

**Sections:**
- Executive Brief
- Strategic Threat Matrix
- Pricing Analysis
- Product Intelligence
- Customer Sentiment
- Predictive Intelligence
- Strategic Recommendations

**Estimate:** 10 hours
**Owner:** Dev" \
  --label "Week-5" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Integrate Chart.js" \
  --description "Pricing comparison charts, review sentiment visualization.

**Charts:**
- Pricing tier comparison
- Sentiment scores by competitor
- Review volume trends

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-5" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Build report rendering pipeline" \
  --description "Agent outputs → HTML template with data injection.

**Flow:**
1. Fetch agent outputs from database
2. Apply any overrides
3. Inject into Jinja2 template
4. Render final HTML

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-5" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Add PDF export functionality" \
  --description "WeasyPrint integration for HTML → PDF.

**Features:**
- Convert HTML report to PDF
- Preserve styling and charts
- Optimize for email attachment

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-5" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Test: Generate full report for HighRadius vs 4 competitors" \
  --description "Verify all sections render, charts display, no placeholder text.

**Acceptance Criteria:**
- [ ] All 7 report sections render
- [ ] Charts display correctly
- [ ] No placeholder text visible
- [ ] PDF exports correctly

**Estimate:** 4 hours
**Owner:** QA" \
  --label "Week-5" \
  --priority 3

# ============================================================
# WEEK 6: Customer Context Manager + Testing (Mar 7 - Mar 13)
# ============================================================
echo "📅 Creating Week 6 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Build Customer Context Manager (admin feature)" \
  --description "Edit ARR, competitors, positioning, goals.

**Features:**
- View customer profile
- Edit all fields (ARR, target market, differentiation, goals)
- Track change history
- Preview how context appears in prompts

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-6" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Integrate customer context into agent prompts" \
  --description "Dynamically inject customer context from database.

**Context to inject:**
- Company name
- ARR tier
- Target market
- Key differentiation
- Strategic goals

**Estimate:** 4 hours
**Owner:** Dev" \
  --label "Week-6" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Create manual feedback survey email" \
  --description "Post-report email template (sent 7 days after delivery).

**Questions:**
1. Was the report helpful?
2. Which sections were most valuable?
3. Which sections were least valuable?
4. What would make it more useful?
5. Did you take any action?

**Estimate:** 2 hours
**Owner:** Product" \
  --label "Week-6" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Set up prediction tracking spreadsheet" \
  --description "Manual spreadsheet for tracking agent predictions.

**Columns:**
- Prediction
- Date
- Confidence
- Timeframe
- Status
- Outcome Date
- Accurate?
- Notes

**Estimate:** 1 hour
**Owner:** Product" \
  --label "Week-6" \
  --priority 3

linear issue create \
  --team "$TEAM" \
  --title "End-to-end testing (admin edits → report changes)" \
  --description "Test all admin features propagate to final report.

**Test scenarios:**
- [ ] Edit framework → Report shows updated framework
- [ ] Add knowledge snippet → Agent uses it
- [ ] Override agent output → Report shows override
- [ ] Edit customer context → Report personalizes correctly

**Estimate:** 6 hours
**Owner:** QA" \
  --label "Week-6" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Test: Edit customer context → Regenerate report" \
  --description "Verify personalization applied (HighRadius positioning visible).

**Acceptance Criteria:**
- [ ] Edit HighRadius goals in admin
- [ ] Regenerate report
- [ ] Report recommendations reference new goals
- [ ] Executive brief mentions HighRadius context

**Estimate:** 2 hours
**Owner:** QA" \
  --label "Week-6" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Test: Generate personalized report with customer context" \
  --description "Final validation of full personalization system.

**Acceptance Criteria:**
- [ ] Report mentions \"HighRadius\" by name
- [ ] Recommendations specific to AI-first positioning
- [ ] Bundle advantage referenced
- [ ] Goals visible in strategic recommendations

**Estimate:** 3 hours
**Owner:** Product" \
  --label "Week-6" \
  --priority 2

# ============================================================
# WEEK 7: Polish & Launch (Mar 14 - Mar 20)
# ============================================================
echo "📅 Creating Week 7 issues..."

linear issue create \
  --team "$TEAM" \
  --title "Bug fixes (admin dashboard + report pipeline)" \
  --description "Address all critical bugs found in testing.

**Focus areas:**
- Admin dashboard usability issues
- Report rendering bugs
- Data pipeline errors
- PDF export issues

**Estimate:** 8 hours
**Owner:** Dev" \
  --label "Week-7" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Report quality review" \
  --description "Compare to sample quality (Enterprise Financial Close example).

**Review checklist:**
- [ ] Visual design matches sample
- [ ] Chart styling consistent
- [ ] Typography readable
- [ ] Insights are actionable
- [ ] No typos or errors

**Estimate:** 4 hours
**Owner:** Product" \
  --label "Week-7" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Admin dashboard UI/UX polish" \
  --description "Final design improvements, loading states, error handling.

**Improvements:**
- Loading spinners
- Error messages
- Success toasts
- Empty states
- Mobile responsiveness

**Estimate:** 6 hours
**Owner:** Dev" \
  --label "Week-7" \
  --priority 2

linear issue create \
  --team "$TEAM" \
  --title "Set up email delivery (SendGrid/Resend)" \
  --description "Configure email service, test PDF delivery.

**Tasks:**
- Sign up for SendGrid/Resend
- Configure API key
- Create email template
- Test PDF attachment delivery

**Estimate:** 3 hours
**Owner:** Dev" \
  --label "Week-7" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Generate Month 1 report for HighRadius" \
  --description "Using admin-curated frameworks + knowledge snippets.

**Steps:**
1. Final review of frameworks
2. Verify knowledge library quality
3. Run full pipeline
4. Review report quality
5. Export PDF
6. Send to HighRadius

**Estimate:** 4 hours
**Owner:** Product" \
  --label "Week-7" \
  --priority 1

linear issue create \
  --team "$TEAM" \
  --title "Documentation" \
  --description "How to run, maintain, use admin dashboard.

**Docs to create:**
- README with setup instructions
- Admin dashboard user guide
- Troubleshooting guide
- API documentation

**Estimate:** 3 hours
**Owner:** Dev" \
  --label "Week-7" \
  --priority 2

echo ""
echo "✅ All issues created!"
echo ""
echo "Next steps:"
echo "1. Create 7 cycles in Linear (one per week)"
echo "2. Assign issues to cycles based on Week-X labels"
echo "3. Set cycle dates:"
echo "   - Week 1: Jan 31 - Feb 6"
echo "   - Week 2: Feb 7 - Feb 13"
echo "   - Week 3: Feb 14 - Feb 20"
echo "   - Week 4: Feb 21 - Feb 27"
echo "   - Week 5: Feb 28 - Mar 6"
echo "   - Week 6: Mar 7 - Mar 13"
echo "   - Week 7: Mar 14 - Mar 20"
