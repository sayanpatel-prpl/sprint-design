# Stratist 45-Day Sprint PRD

**Goal:** Launch MVP by March 20, 2026
**Today:** January 31, 2026
**Days Available:** 49 days (buffer: 4 days)

---

## 🎯 North Star Metric

**By March 20, 2026:**
Generate 1 high-quality competitive intelligence report for 1 customer (HighRadius vs 4 competitors)

---

## 📋 MVP Scope (Ruthlessly Prioritized)

### ✅ IN SCOPE (Must Ship)

**Report Type:** Enterprise Intelligence Report (like Financial Close example)
- Real market with undisclosed pricing (more challenging test case)
- We have existing research/data to validate against
- Demonstrates full system capability

**Customer Count:** 1 (HighRadius analyzing BlackLine, FloQast, Anaplan, Planful)

**Report Frequency:** Monthly only (no daily/weekly alerts)

**Data Points (Priority 1 only):**
- ✅ Pricing data (tiers, features, gates)
- ✅ Product announcements (last 90 days)
- ✅ G2 reviews (sentiment, ratings)
- ✅ Basic company info (positioning, website messaging)

**Agents (4 core agents only):**
- ✅ Pricing Analysis Agent
- ✅ Product Intelligence Agent
- ✅ Review Intelligence Agent
- ✅ Strategy Consulting Agent (synthesis)

**Output:**
- ✅ HTML report (like landing-page-v2.html style)
- ✅ Email delivery (PDF export)

**Learning System (Minimal):**
- ✅ 5 core consulting frameworks (database-driven, editable via admin)
- ✅ Knowledge library (Reddit, podcasts, PDF uploads)
- ✅ Admin dashboard (frameworks, knowledge snippets, agent output review)
- ✅ Customer context form (simple onboarding questionnaire)
- ✅ Manual feedback collection (email survey after report)

---

### ❌ OUT OF SCOPE (Defer to Phase 2)

**Deferred to Post-Launch:**
- ❌ Daily/weekly alerts (just monthly reports)
- ❌ Enterprise intelligence reports (undisclosed pricing)
- ❌ Full 7-agent system (start with 4)
- ❌ Hiring intelligence (no LinkedIn API integration yet)
- ❌ Messaging drift tracking (manual for now)
- ❌ Partnership/M&A tracking (manual for now)
- ❌ Full RAG system (Pinecone, vector embeddings)
- ❌ Customer-facing document upload portal (admin has PDF upload)
- ❌ Customer-facing dashboard UI (admin dashboard is IN SCOPE)
- ❌ Automated feedback loop (manual surveys)
- ❌ A/B testing of agent prompts
- ❌ Pattern library automation
- ❌ External knowledge ingestion (RSS feeds, blog parsing)
- ❌ Integrations (Salesforce, HubSpot)
- ❌ Real-time monitoring
- ❌ Multi-customer platform (single customer first)

---

## 🗓️ 45-Day Timeline (7 Weeks)

### Week 1 (Jan 31 - Feb 6): Foundation + Admin Dashboard
**Goal:** Admin dashboard live + data collection working for 1 competitor

**Deliverables:**
- [ ] PostgreSQL database setup (including admin tables: frameworks, knowledge_snippets, agent_output_overrides)
- [ ] Admin Dashboard UI (React + Tailwind CSS)
  - [ ] Frameworks manager (CRUD for 5 consulting frameworks)
  - [ ] Knowledge library (add URLs, text, PDF uploads with auto-summarization)
  - [ ] PDF processing pipeline (PyPDF2/pdfplumber + Gemini summarization)
- [ ] Firecrawl integration (scrape company websites)
- [ ] G2 API integration (fetch reviews)
- [ ] Data normalization scripts (HTML → JSON schemas)
- [ ] Test: Upload Gartner PDF → Extract insights → View in knowledge library
- [ ] Test: Successfully scrape BlackLine website + G2 reviews

**Success Metric:**
- Admin dashboard live (can edit Porter's Five Forces, upload PDF with auto-summary)
- JSON files with BlackLine company data + 50 G2 reviews

---

### Week 2 (Feb 7 - Feb 13): Data Pipeline + Knowledge Accumulation
**Goal:** Full data collection for 4 competitors + knowledge library populated

**Deliverables:**
- [ ] Scrape all 4 competitors (BlackLine, FloQast, Anaplan, Planful)
- [ ] Product announcement collection (blogs, press releases)
- [ ] Data storage in PostgreSQL (company info, reviews, announcements)
- [ ] Data quality validation (>90% fields populated)
- [ ] Populate knowledge library with Reddit threads, podcast transcripts, analyst reports (PDFs)
- [ ] Tag knowledge snippets (pricing, positioning, enterprise, etc.)

**Success Metric:**
- Database populated with 4 competitors' data (company info, reviews, announcements)
- Knowledge library has 10+ high-quality snippets (relevance score 7+)

---

### Week 3 (Feb 14 - Feb 20): Agent Development (Framework-Driven)
**Goal:** 4 core agents generating intelligence using database frameworks + knowledge

**Deliverables:**
- [ ] Gemini API integration
- [ ] Pricing Analysis Agent (prompt + code, pulls knowledge snippets from DB)
- [ ] Product Intelligence Agent (prompt + code, pulls knowledge snippets from DB)
- [ ] Review Intelligence Agent (prompt + code, pulls knowledge snippets from DB)
- [ ] Knowledge injection logic (agents pull relevant snippets based on tags)
- [ ] Test: Edit framework in admin → Regenerate agent output → Verify changes applied
- [ ] Test: Agents generate insights for HighRadius vs BlackLine

**Success Metric:**
- Agent JSON outputs with insights for HighRadius vs BlackLine
- Framework edits in admin dashboard propagate to agent outputs

---

### Week 4 (Feb 21 - Feb 27): Synthesis Agent + Admin Review
**Goal:** Strategy Consulting Agent synthesizing insights + agent output review

**Deliverables:**
- [ ] Strategy Consulting Agent (master synthesizer, pulls frameworks from DB)
- [ ] Load 5 consulting frameworks into database (BCG matrix, Porter's Five Forces, Strategic Positioning, Crossing the Chasm, Jobs-to-be-Done)
- [ ] Cross-signal pattern detection logic
- [ ] Threat matrix generation
- [ ] Agent Output Review feature in admin dashboard (preview/override agent outputs)
- [ ] Test: Preview agent outputs → Override insights → Verify overrides applied to report
- [ ] Test: Generate strategic recommendations for HighRadius vs BlackLine

**Success Metric:**
- Strategy agent output with threat assessment + recommendations
- Admin can review and override agent outputs before report generation

---

### Week 5 (Feb 28 - Mar 6): Report Generation
**Goal:** HTML report rendering

**Deliverables:**
- [ ] HTML report template (based on Linear audit example)
- [ ] Chart.js integration (pricing comparison, review sentiment)
- [ ] Report rendering pipeline (agent outputs → HTML)
- [ ] PDF export functionality
- [ ] Test: Generate full report for HighRadius vs 4 competitors

**Success Metric:** Beautiful HTML report with charts + insights

---

### Week 6 (Mar 7 - Mar 13): Customer Context Manager + Testing
**Goal:** Customer context management + end-to-end testing

**Deliverables:**
- [ ] Customer Context Manager in admin dashboard (edit ARR, competitors, positioning, goals)
- [ ] Customer context integration (inject into agent prompts)
- [ ] Manual feedback survey (post-report email)
- [ ] Prediction tracking spreadsheet (manual)
- [ ] End-to-end testing (admin edits → agent outputs → report changes)
- [ ] Test: Edit customer context → Regenerate report → Verify personalization applied
- [ ] Test: Generate personalized report with customer context

**Success Metric:**
- Report that references HighRadius's specific positioning + goals
- Admin dashboard edits (frameworks, knowledge, customer context) all propagate to final report

---

### Week 7 (Mar 14 - Mar 20): Polish & Launch
**Goal:** Polish + ship

**Deliverables:**
- [ ] Bug fixes (admin dashboard + report generation pipeline)
- [ ] Report quality review (does it match sample quality?)
- [ ] Admin dashboard polish (UI/UX improvements)
- [ ] Email delivery setup (SendGrid/Resend)
- [ ] Generate Month 1 report for HighRadius (using admin-curated frameworks + knowledge)
- [ ] Documentation (how to run, how to maintain, how to use admin dashboard)

**Success Metric:**
- Report delivered to HighRadius on March 20, 2026
- Admin dashboard fully functional (frameworks, knowledge, customer context, agent review)

---

## 📊 Detailed Requirements

### 1. Data Collection

**1.1 Company & Market Data Collection**

**Competitors to Monitor:**
- BlackLine (https://blackline.com)
- FloQast (https://floqast.com)
- Anaplan (https://anaplan.com)
- Planful (https://planful.com)

**Note:** These are enterprise financial close management tools with undisclosed/custom pricing.
Focus on: product features, positioning, integrations, customer segments.

**Data to Extract:**
```json
{
  "competitor_id": "blackline",
  "snapshot_date": "2026-02-15",
  "company_info": {
    "positioning": "Market leader in financial close automation",
    "target_market": "Enterprise (Fortune 500)",
    "product_focus": ["Account reconciliation", "Task management", "Journal entry automation"]
  },
  "integrations": {
    "erp_platforms": ["SAP", "Oracle", "NetSuite", "Microsoft D365"],
    "integration_depth": "native"
  },
  "pricing_model": "enterprise_custom",
  "pricing_signals": {
    "mentioned_in_reviews": ["Expensive", "$450K/year quoted"],
    "estimated_range": "$100K-$500K annual"
  }
}
```

**Collection Method:**
- Firecrawl API (web scraping)
- Manual fallback if scraping fails
- Weekly snapshots (store historical data)

**Storage:** `pricing_snapshots` table in PostgreSQL

---

**1.2 G2 Reviews Collection**

**Data to Extract:**
```json
{
  "competitor_id": "blackline",
  "snapshot_date": "2026-02-15",
  "review_metrics": {
    "total_reviews": 847,
    "average_rating": 4.1,
    "ease_of_use": 7.8,
    "value_for_money": 7.2
  },
  "recent_reviews": [
    {
      "review_date": "2026-01-15",
      "rating": 4,
      "title": "Comprehensive but expensive",
      "pros": "Enterprise-grade features, good support",
      "cons": "Pricing is high, implementation takes long"
    }
  ]
}
```

**Collection Method:**
- G2 API (if available)
- Web scraping fallback
- Collect last 90 days of reviews

**Storage:** `reviews` table in PostgreSQL

---

**1.3 Product Announcements Collection**

**Sources:**
- Company blog RSS feeds
- Press release pages
- LinkedIn company posts (manual)

**Data to Extract:**
```json
{
  "competitor_id": "floqast",
  "announcements": [
    {
      "date": "2026-01-10",
      "type": "marketing_campaign",
      "title": "FloQast Launches 'Close in 5 Days Challenge'",
      "summary": "Marketing campaign targeting BlackLine's slow implementation",
      "source_url": "https://floqast.com/blog/5-day-challenge"
    }
  ]
}
```

**Collection Method:**
- RSS feed parsing
- Manual collection (Week 1-2)
- Automated scraping (Week 3+)

**Storage:** `product_announcements` table in PostgreSQL

---

### 2. Agent Development

**2.1 Market Position Analysis Agent**

**Input:**
```json
{
  "target_company": "highradius",
  "target_info": {...},
  "competitors": [
    {"competitor": "blackline", "info": {...}},
    {"competitor": "floqast", "info": {...}},
    {"competitor": "anaplan", "info": {...}},
    {"competitor": "planful", "info": {...}}
  ]
}
```

**Gemini Prompt (Simplified):**
```
You are a market positioning analyst.

TARGET COMPANY: HighRadius
POSITIONING: "Autonomous Finance - AI-powered R2R automation"
PRODUCT FOCUS: Record-to-Report suite (O2C + Financial Close)
TARGET MARKET: Enterprise ($500M+ revenue)

COMPETITOR DATA:
- BlackLine: Market leader, financial close automation, Fortune 500 focus
- FloQast: Mid-market challenger, workflow-focused, "Close in 5 Days" positioning
- Anaplan: Connected planning platform expanding into close
- Planful: FP&A platform expanding into close

MARKET CONTEXT:
- Enterprise pricing undisclosed (all competitors use "Contact Sales")
- Pricing signals from G2 reviews: BlackLine $450K/year quoted, FloQast "1/3 the cost"
- Integration coverage as key differentiator (SAP, Oracle, NetSuite)

Tasks:
1. Assess market positioning (leader, challenger, niche)
2. Identify differentiation strategy (AI-first, bundle advantage, suite play)
3. Analyze target market overlap
4. Assess strategic threats

Output JSON:
{
  "market_position": "challenger",
  "differentiation": "ai_first_bundle",
  "competitive_threats": [...],
  "strategic_insights": [...]
}
```

**Output:**
```json
{
  "market_position": "challenger",
  "differentiation": "ai_first_bundle",
  "target_market_overlap": {
    "vs_blackline": "High - both target F500",
    "vs_floqast": "Low - FloQast moving upmarket but still mid-market focused",
    "vs_anaplan": "Medium - both have planning heritage, competing on close",
    "vs_planful": "Medium - similar FP&A → close expansion strategy"
  },
  "competitive_threats": [
    {
      "competitor": "blackline",
      "threat_level": "high",
      "attack_vector": "Incumbent advantage, established relationships",
      "vulnerability": "Innovation slowdown, implementation speed"
    }
  ],
  "strategic_insights": [
    "HighRadius bundle advantage (O2C + R2R) provides pricing leverage vs point solutions",
    "AI differentiation creates timing advantage - launch before BlackLine",
    "FloQast upmarket push creates mid-market pincer with BlackLine defending enterprise"
  ]
}
```

---

**2.2 Product Intelligence Agent**

**Input:**
```json
{
  "competitor_id": "floqast",
  "announcements": [
    {
      "date": "2026-01-10",
      "type": "marketing_campaign",
      "title": "Close in 5 Days Challenge",
      "summary": "..."
    }
  ],
  "time_window_days": 90
}
```

**Gemini Prompt (Simplified):**
```
You are a product strategy analyst.

COMPETITOR: FloQast
ANNOUNCEMENTS (Last 90 days):
1. Jan 10: "Close in 5 Days Challenge" marketing campaign
2. Dec 5: NetSuite Advanced Connector launched

Tasks:
1. Categorize announcements (AI features, integrations, marketing campaigns)
2. Compare announcement frequency vs competitor average (BlackLine, Anaplan, Planful)
3. Identify positioning attacks (targeting competitor weaknesses)

Output JSON:
{
  "announcement_frequency": {...},
  "theme_analysis": {...},
  "strategic_signals": [...]
}
```

**Output:**
```json
{
  "announcement_frequency": {
    "current": 3,
    "blackline_frequency": 2,
    "competitor_average": 2.5,
    "assessment": "above_average"
  },
  "theme_analysis": {
    "ai_features": 0,
    "integrations": 2,
    "marketing_positioning": 1
  },
  "strategic_signals": [
    {
      "signal": "upmarket_expansion",
      "confidence": "high",
      "evidence": "'Close in 5 Days' targets BlackLine's slow implementation weakness",
      "implication": "FloQast executing deliberate enterprise push, attacking BlackLine perception gap"
    }
  ]
}
```

---

**2.3 Review Intelligence Agent**

**Input:**
```json
{
  "competitor_id": "blackline",
  "review_data": {
    "average_rating": 4.1,
    "ease_of_use": 7.8,
    "value_for_money": 7.2,
    "recent_reviews": [...]
  }
}
```

**Gemini Prompt (Simplified):**
```
You are a customer sentiment analyst.

COMPETITOR: BlackLine
REVIEW DATA:
- Average rating: 4.1/5
- Ease of use: 7.8/10
- Value for money: 7.2/10
- Recent reviews (last 90 days): 18 reviews

Sample reviews:
1. "Comprehensive features but expensive" (4 stars)
2. "Implementation took 9 months, they quoted 4" (3 stars)
3. "Enterprise-grade features are solid" (4 stars)

Tasks:
1. Identify common praise themes (>30% mention rate)
2. Identify common criticism themes (>20% mention rate)
3. Compare category scores vs competitors (FloQast, HighRadius)

Output JSON:
{
  "praise_themes": [...],
  "criticism_themes": [...],
  "perception_gaps": [...]
}
```

**Output:**
```json
{
  "praise_themes": [
    {
      "theme": "comprehensive_features",
      "mention_count": 14,
      "mention_frequency": 78,
      "sentiment_score": 0.85
    },
    {
      "theme": "customer_support",
      "mention_count": 11,
      "mention_frequency": 61,
      "sentiment_score": 0.80
    }
  ],
  "criticism_themes": [
    {
      "theme": "pricing_expensive",
      "mention_count": 12,
      "mention_frequency": 67,
      "sentiment_score": -0.75
    },
    {
      "theme": "implementation_slow",
      "mention_count": 7,
      "mention_frequency": 39,
      "sentiment_score": -0.82
    }
  ],
  "perception_gaps": [
    {
      "category": "ease_of_use",
      "blackline_score": 7.8,
      "floqast_score": 9.1,
      "competitor_avg": 8.5,
      "gap_vs_floqast": -1.3
    }
  ]
}
```

---

**2.4 Strategy Consulting Agent**

**Input:**
```json
{
  "target_company": "highradius",
  "position_intelligence": {...},
  "product_intelligence": {...},
  "review_intelligence": {...},
  "competitors": ["blackline", "floqast", "anaplan", "planful"]
}
```

**Gemini Prompt (Simplified):**
```
You are a strategy consultant from McKinsey. Synthesize competitive intelligence.

TARGET COMPANY: HighRadius
POSITIONING: Autonomous Finance - AI-powered R2R automation
PRODUCT: Record-to-Report suite (O2C + Financial Close)
COMPETITORS: BlackLine, FloQast, Anaplan, Planful

INTELLIGENCE INPUTS:
1. MARKET POSITION: {position_agent_output}
2. PRODUCT: {product_agent_output}
3. REVIEWS: {review_agent_output}

CONSULTING FRAMEWORKS:
- Porter's Five Forces: High competitive intensity in financial close market
- BCG Growth-Share Matrix: BlackLine = Cash Cow (leader, mature), FloQast = Star (growing share), HighRadius = Question Mark (high growth potential)
- Strategic Positioning: HighRadius = Focused Differentiation (AI-first + bundle advantage)

Tasks:
1. Assess strategic threat level for each competitor (HIGH, MEDIUM, LOW)
2. Identify cross-signal patterns (e.g., innovation velocity + customer sentiment alignment)
3. Generate 2-3 predictions with confidence scores
4. Write scenario-based recommendations for HighRadius positioning

Output JSON:
{
  "threat_matrix": [...],
  "strategic_patterns": [...],
  "predictive_intelligence": [...],
  "scenario_recommendations": [...],
  "executive_brief": "..."
}
```

**Output:**
```json
{
  "threat_matrix": [
    {
      "competitor": "blackline",
      "threat_level": "MEDIUM",
      "threat_score": 6.5,
      "primary_attack_vector": "Incumbent advantage, established F500 relationships",
      "vulnerability": "Innovation slowdown, implementation speed perception gap",
      "evidence": [
        "2 announcements in 60 days vs HighRadius 5 announcements",
        "Implementation criticism in 39% of reviews (vs 0% baseline)",
        "1 AI/ML hire vs HighRadius 8 ML hires"
      ]
    },
    {
      "competitor": "floqast",
      "threat_level": "MEDIUM",
      "threat_score": 7.0,
      "primary_attack_vector": "Upmarket expansion, ease of use differentiation",
      "vulnerability": "Limited enterprise feature set, narrow product scope",
      "evidence": [
        "6 Enterprise AE roles posted (upmarket push confirmed)",
        "'Close in 5 Days' campaign attacks BlackLine weakness",
        "9.1/10 ease of use vs BlackLine 7.8/10"
      ]
    }
  ],
  "strategic_patterns": [
    {
      "pattern": "innovation_plateau_incumbent",
      "confidence": "high",
      "description": "BlackLine showing innovation slowdown while challengers accelerate—typical pattern before market share erosion",
      "implication": "HighRadius timing advantage for AI feature launch—6-12 month window before BlackLine responds"
    }
  ],
  "predictive_intelligence": [
    {
      "prediction": "FloQast will launch Enterprise Edition by Q2 2026",
      "confidence": 87,
      "signal_basis": [
        "Enterprise AE hiring (6 roles)",
        "Advanced ERP integrations targeting enterprise",
        "'Close in 5 Days' = enterprise aspiration"
      ],
      "timeframe": "Q1-Q2 2026",
      "impact": "Pricing pressure in $100M-$500M segment"
    },
    {
      "prediction": "HighRadius AI reconciliation agent launch will create feature gap vs BlackLine",
      "confidence": 92,
      "signal_basis": [
        "CloseIQ acquisition (Dec 2025)",
        "8 ML engineers hired (last 90 days)",
        "'Autonomous Finance' messaging shift"
      ],
      "timeframe": "Q1 2026 (March)",
      "impact": "BlackLine positioned as 'legacy' if no AI response"
    }
  ],
  "scenario_recommendations": [
    {
      "scenario": "Enterprise Deal ($500M+ revenue company)",
      "recommendation": "Emphasize bundle advantage (O2C + R2R) vs BlackLine point solution + AI differentiation ('90% reduction in manual reconciliation')",
      "rationale": "Bundle provides pricing leverage, AI creates urgency (BlackLine 6-12 months behind)"
    }
  ],
  "executive_brief": "HighRadius occupies challenger position with strategic advantages: AI-first differentiation (92% confidence launch Q1 2026) and bundle leverage (O2C + R2R suite). Primary opportunity: BlackLine innovation slowdown creates 6-12 month window for market share gains. Secondary threat: FloQast upmarket expansion into mid-market ($100M-$500M) creates competitive squeeze from below. Strategic imperative: Accelerate AI agent launch to capitalize on BlackLine plateau, emphasize bundle ROI vs FloQast narrow scope."
}
```

---

### 3. Report Generation

**HTML Report Structure:**

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Stratist Competitive Intelligence Report - February 2026</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <!-- Header -->
    <div class="bg-gradient-to-r from-stratist-navy to-deep-blue">
        <h1>Competitive Intelligence Report</h1>
        <p>Stratist vs Klue, Kompyte, Crayon</p>
    </div>

    <!-- Executive Intelligence Brief -->
    <section>
        <h2>Executive Intelligence Brief</h2>
        <div>Position Score: 75/100</div>
        <p>{executive_brief_from_strategy_agent}</p>
    </section>

    <!-- Strategic Threat Matrix -->
    <section>
        <h2>Strategic Threat Matrix</h2>
        {threat_cards_for_each_competitor}
    </section>

    <!-- Pricing Comparison -->
    <section>
        <h2>Pricing Analysis</h2>
        <canvas id="pricingChart"></canvas>
        {pricing_insights}
    </section>

    <!-- Product Intelligence -->
    <section>
        <h2>Product Intelligence</h2>
        {announcement_timeline}
        {theme_analysis}
    </section>

    <!-- Review Sentiment -->
    <section>
        <h2>Customer Sentiment Analysis</h2>
        <canvas id="sentimentChart"></canvas>
        {praise_and_criticism_themes}
    </section>

    <!-- Predictive Intelligence -->
    <section>
        <h2>Predictive Intelligence</h2>
        {predictions_with_confidence_bars}
    </section>

    <!-- Strategic Recommendations -->
    <section>
        <h2>Strategic Recommendations</h2>
        {scenario_based_recommendations}
    </section>

    <!-- Footer -->
    <footer>
        <p>Report Generated: February 28, 2026</p>
        <p>Next Update: March 31, 2026</p>
    </footer>

    <script>
        // Chart.js code for pricing comparison
        // Chart.js code for sentiment analysis
    </script>
</body>
</html>
```

**Template Variables (Jinja2):**
```python
report_template = {
    "customer_name": "Stratist",
    "report_date": "2026-02-28",
    "competitors": ["Klue", "Kompyte", "Crayon"],
    "executive_brief": strategy_agent_output["executive_brief"],
    "threat_matrix": strategy_agent_output["threat_matrix"],
    "pricing_insights": pricing_agent_output,
    "product_intelligence": product_agent_output,
    "review_sentiment": review_agent_output,
    "predictive_intelligence": strategy_agent_output["predictive_intelligence"],
    "recommendations": strategy_agent_output["scenario_recommendations"]
}
```

---

### 4. Customer Context Integration

**Onboarding Form (Simple):**

```html
<form id="onboarding-form">
    <h2>Tell us about HighRadius</h2>

    <label>Company ARR:</label>
    <select name="arr">
        <option>$1M-$10M</option>
        <option>$10M-$50M</option>
        <option>$50M-$100M</option>
        <option>$100M-$500M</option>
        <option>$500M+</option>
    </select>

    <label>Target Market:</label>
    <input type="text" name="target_market" placeholder="e.g., Enterprise ($500M+ revenue)">

    <label>Key Competitors (select 3-5):</label>
    <input type="text" name="competitors" placeholder="e.g., BlackLine, FloQast, Anaplan, Planful">

    <label>Your Key Differentiation:</label>
    <textarea name="differentiation" placeholder="e.g., AI-powered R2R automation with bundle advantage (O2C + Close)"></textarea>

    <label>Strategic Goals (next 6 months):</label>
    <textarea name="goals" placeholder="e.g., Launch AI reconciliation agent, win 10 F500 accounts, increase market share vs BlackLine"></textarea>

    <button type="submit">Generate Report</button>
</form>
```

**Stored in Database:**
```json
{
  "customer_id": "highradius_001",
  "company_name": "HighRadius",
  "arr": "$100M+",
  "target_market": "Enterprise ($500M+ revenue)",
  "competitors": ["blackline", "floqast", "anaplan", "planful"],
  "differentiation": "AI-powered R2R automation with bundle advantage (O2C + Close)",
  "goals": ["Launch AI reconciliation agent", "Win 10 F500 accounts", "Increase market share vs BlackLine"]
}
```

**Injected into Agent Prompts:**
```
CUSTOMER CONTEXT:
- Company: HighRadius
- ARR: $100M+
- Target Market: Enterprise ($500M+ revenue)
- Key Differentiation: AI-powered R2R automation with bundle advantage (O2C + Close)
- Goals: Launch AI reconciliation agent, win 10 F500 accounts, increase market share vs BlackLine

When analyzing competitors, consider relevance to HighRadius's context.
Example: If FloQast targets mid-market ($100M-$500M), note "Medium threat—moving upmarket but different segment today."
```

---

### 5. Admin Dashboard & Learning System

**5.1 Admin Dashboard (React + Tailwind CSS)**

**Purpose:** Central hub for managing frameworks, knowledge, customer context, and agent outputs.

**Core Features:**

**A. Frameworks Manager**
- View/edit 5 consulting frameworks (stored in database, not hardcoded)
- Preview how frameworks appear in agent prompts
- Track framework version history

**B. Knowledge Library**
- Add knowledge snippets from multiple sources:
  - URLs (Reddit threads, articles, blogs)
  - Manual text entry
  - PDF uploads (analyst reports, whitepapers, research docs)
- PDF processing: Auto-extract text + Gemini summarization
- Tagging system (pricing, positioning, enterprise, etc.)
- Relevance scoring (1-10)
- Search and filter by tags

**C. Agent Output Review**
- Preview agent outputs before report generation
- Override/edit specific insights
- Track what was changed and why (improves prompts later)

**D. Customer Context Manager**
- Edit customer profiles (ARR, competitors, positioning, goals)
- View how context is injected into agent prompts
- Track context changes over time

---

**5.2 Database-Driven Frameworks (5 Core)**

**Frameworks stored in ****`frameworks`**** table, editable via admin:**

```python
# Initial frameworks loaded into database (Week 4)
INITIAL_FRAMEWORKS = {
    "porters_five_forces": {
        "name": "Porter's Five Forces",
        "description": "Framework for analyzing competitive intensity",
        "forces": [
            "Threat of new entrants",
            "Bargaining power of suppliers",
            "Bargaining power of buyers",
            "Threat of substitutes",
            "Competitive rivalry"
        ],
        "application": "Assess competitive intensity in CI tool market. High rivalry (many tools), low switching costs (high buyer power), SaaS enables easy new entrants."
    },
    "bcg_matrix": {
        "name": "BCG Growth-Share Matrix",
        "description": "Portfolio analysis based on market growth and market share",
        "quadrants": {
            "stars": "High growth, high share (Klue - market leader, growing market)",
            "cash_cows": "Low growth, high share (mature category players)",
            "question_marks": "High growth, low share (Stratist - new entrant, growing market)",
            "dogs": "Low growth, low share (legacy tools)"
        },
        "application": "Stratist is a Question Mark—high growth market, low share. Strategy: Invest to gain share or exit."
    },
    "strategic_positioning": {
        "name": "Strategic Positioning (Porter)",
        "description": "Differentiation vs Cost Leadership",
        "positions": {
            "differentiation": "Unique value, premium pricing (Klue - brand + integrations)",
            "cost_leadership": "Low cost, high volume (Kompyte - value pricing)",
            "focus": "Niche market, specialized (Stratist - intelligence vs monitoring)"
        },
        "application": "Stratist pursuing focused differentiation—narrow target market, unique positioning."
    },
    "crossing_the_chasm": {
        "name": "Crossing the Chasm (Technology Adoption)",
        "description": "Technology adoption lifecycle",
        "stages": [
            "Innovators (2.5%)",
            "Early Adopters (13.5%)",
            "Early Majority (34%)",
            "Late Majority (34%)",
            "Laggards (16%)"
        ],
        "application": "CI tools in Early Majority stage. Stratist targeting Early Adopters with differentiated positioning."
    },
    "jobs_to_be_done": {
        "name": "Jobs-to-be-Done Framework",
        "description": "Focus on customer jobs, not product features",
        "application": "Customer's job: 'Help me understand competitive threats so I can act strategically.' Current solutions (Klue, Kompyte): 'Monitor competitors' (functional job). Stratist: 'Decode strategic implications' (emotional + social job—look smart to execs)."
    }
}
```

**Dynamic Framework Injection (pulled from database):**
```python
def get_frameworks_context():
    """Pull frameworks from database for agent prompts"""
    frameworks = db.query(Framework).all()

    context = "CONSULTING FRAMEWORKS:\n\n"
    for fw in frameworks:
        context += f"{fw.name}:\n"
        context += f"{fw.framework_data['application']}\n\n"

    return context

# Injected into Strategy Agent Prompt
strategy_prompt = f"""
You are a strategy consultant from McKinsey.

{get_frameworks_context()}

{get_knowledge_context(['positioning', 'market_trends'])}

Analyze competitive intelligence...
"""
```

---

**5.3 Knowledge Library (PDF + URL + Text)**

**PDF Processing Pipeline:**

```python
# backend/pdf_processor.py

from pdfplumber import PDF
import google.generativeai as genai

def process_pdf_upload(file_path: str, auto_summarize: bool = True):
    """Extract text from PDF and optionally summarize with Gemini"""

    # 1. Extract text
    with pdfplumber.open(file_path) as pdf:
        full_text = ""
        page_count = len(pdf.pages)

        for page in pdf.pages:
            full_text += page.extract_text()

    # 2. Summarize with Gemini (if enabled)
    if auto_summarize:
        summary = summarize_with_gemini(full_text)
        insights = extract_insights_with_gemini(full_text)
    else:
        summary = full_text[:5000]
        insights = []

    return {
        "extracted_text": full_text,
        "page_count": page_count,
        "summary": summary,
        "insights": insights
    }

def summarize_with_gemini(text: str) -> str:
    """Summarize long PDF into 500-word key points"""
    prompt = f"""
    Summarize this competitive intelligence document.
    Focus on: pricing insights, market positioning, strategic threats.

    Document:
    {text[:50000]}  # Gemini context limit

    Output: 500-word summary with bullet points.
    """

    model = genai.GenerativeModel('gemini-1.5-flash')
    response = model.generate_content(prompt)
    return response.text

def extract_insights_with_gemini(text: str) -> list:
    """Extract specific competitive insights from PDF"""
    prompt = f"""
    Extract competitive intelligence insights from this document.

    Categories:
    - Pricing data (specific numbers, ranges, models)
    - Market positioning (how companies position themselves)
    - Product announcements (new features, launches)
    - Strategic threats (competitive moves)

    Document:
    {text[:50000]}

    Output JSON:
    [
      {{"category": "pricing", "insight": "BlackLine quoted at $450K/year", "confidence": "high"}},
      ...
    ]
    """

    model = genai.GenerativeModel('gemini-1.5-flash')
    response = model.generate_content(prompt)
    return json.loads(response.text)
```

**Knowledge Injection into Agent Prompts:**

```python
def get_knowledge_context(tags: list, min_relevance: int = 7):
    """Pull relevant knowledge snippets including PDFs"""

    snippets = db.query(KnowledgeSnippet).filter(
        KnowledgeSnippet.tags.contains(tags),
        KnowledgeSnippet.relevance_score >= min_relevance
    ).all()

    context = "KNOWLEDGE BASE:\n\n"

    for snippet in snippets:
        if snippet.file_type == 'pdf':
            # Use summary, not full text (token efficiency)
            context += f"📄 {snippet.title} (PDF, {snippet.page_count} pages)\n"
            context += f"{snippet.content[:1000]}...\n\n"
        else:
            context += f"🔗 {snippet.title}\n"
            context += f"{snippet.content}\n\n"

    return context
```

---

**5.4 Manual Feedback Collection** *(unchanged from original)*

---

**5.5 Manual Feedback Collection**

**Post-Report Email (7 days after delivery):**
```
Subject: Quick feedback on your Stratist report?

Hi [Name],

We sent your February competitive intelligence report last week.

Quick 2-minute survey—help us improve:

1. Was the report helpful?
   [Very Helpful] [Somewhat Helpful] [Not Helpful]

2. Which sections were most valuable? (select all)
   [ ] Executive Brief
   [ ] Threat Matrix
   [ ] Pricing Analysis
   [ ] Product Intelligence
   [ ] Review Sentiment
   [ ] Predictions
   [ ] Recommendations

3. Which sections were least valuable?
   [ ] Same options...

4. What would make the report more useful?
   [Free text field]

5. Did you take any action based on the report?
   [ ] Yes, evaluated competitor features
   [ ] Yes, adjusted pricing strategy
   [ ] Yes, updated positioning
   [ ] No, not yet
   [ ] No, report wasn't actionable

[Submit Feedback]

Thanks!
Stratist Team
```

**Stored in Spreadsheet (Manual):**
```
| Customer | Report Date | Helpful? | Most Valuable | Least Valuable | Action Taken? | Comments |
|----------|-------------|----------|---------------|----------------|---------------|----------|
| Stratist | 2026-02-28  | Very     | Threat Matrix | Review Sentiment | Not yet    | "Want more on messaging differences" |
```

**Reviewed Monthly:** Product team reviews feedback, identifies patterns, updates agent prompts

---

**5.6 Prediction Tracking (Manual Spreadsheet)**

```
| Prediction | Date | Confidence | Timeframe | Status | Outcome Date | Accurate? | Notes |
|------------|------|------------|-----------|--------|--------------|-----------|-------|
| Klue launches freemium | 2026-02-28 | 72% | Q2 2026 | Pending | - | - | Check May 1 |
| Kompyte adds AI features | 2026-02-28 | 85% | Q1 2026 | Pending | - | - | Check Mar 31 |
```

**Monthly Review:** Check if predictions came true, update spreadsheet, extract lessons

---

## 🗄️ Database Schema (PostgreSQL)

```sql
-- Competitors
CREATE TABLE competitors (
    competitor_id VARCHAR(50) PRIMARY KEY,
    competitor_name VARCHAR(100) NOT NULL,
    website_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW()
);

-- Customer (just 1 for MVP)
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    arr VARCHAR(50),
    target_market TEXT,
    differentiation TEXT,
    goals TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Pricing snapshots
CREATE TABLE pricing_snapshots (
    snapshot_id SERIAL PRIMARY KEY,
    competitor_id VARCHAR(50) REFERENCES competitors(competitor_id),
    snapshot_date DATE NOT NULL,
    pricing_data JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Product announcements
CREATE TABLE product_announcements (
    announcement_id VARCHAR(100) PRIMARY KEY,
    competitor_id VARCHAR(50) REFERENCES competitors(competitor_id),
    announcement_date DATE NOT NULL,
    announcement_type VARCHAR(50),
    announcement_data JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Reviews
CREATE TABLE reviews (
    review_id VARCHAR(100) PRIMARY KEY,
    competitor_id VARCHAR(50) REFERENCES competitors(competitor_id),
    platform VARCHAR(50) NOT NULL,
    review_date DATE NOT NULL,
    rating DECIMAL(2,1),
    review_data JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Agent outputs
CREATE TABLE agent_outputs (
    output_id SERIAL PRIMARY KEY,
    competitor_id VARCHAR(50) REFERENCES competitors(competitor_id),
    agent_type VARCHAR(50) NOT NULL,
    analysis_date DATE NOT NULL,
    output_data JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Reports
CREATE TABLE reports (
    report_id SERIAL PRIMARY KEY,
    customer_id VARCHAR(50) REFERENCES customers(customer_id),
    report_date DATE NOT NULL,
    report_html TEXT NOT NULL,
    report_json JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Admin Dashboard Tables

-- Consulting frameworks (editable)
CREATE TABLE frameworks (
    framework_id VARCHAR(50) PRIMARY KEY,
    framework_name VARCHAR(100) NOT NULL,
    description TEXT,
    framework_data JSONB NOT NULL,
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Knowledge snippets (Reddit, podcasts, PDFs, articles)
CREATE TABLE knowledge_snippets (
    snippet_id SERIAL PRIMARY KEY,
    source_type VARCHAR(50), -- 'reddit', 'podcast', 'article', 'pdf', 'manual'
    source_url VARCHAR(500),
    file_path VARCHAR(500), -- For PDFs
    file_type VARCHAR(20), -- 'pdf', 'text', 'url'
    title VARCHAR(255),
    content TEXT NOT NULL, -- Summary for PDFs, full text for others
    extracted_text TEXT, -- Full PDF text (not used in prompts)
    page_count INT, -- For PDFs
    tags JSONB, -- ['pricing', 'positioning', 'enterprise']
    relevance_score INT, -- 1-10, manual rating
    created_at TIMESTAMP DEFAULT NOW()
);

-- Agent output overrides (manual edits)
CREATE TABLE agent_output_overrides (
    override_id SERIAL PRIMARY KEY,
    original_output_id INT REFERENCES agent_outputs(output_id),
    edited_output JSONB NOT NULL,
    edit_reason TEXT,
    edited_by VARCHAR(100),
    edited_at TIMESTAMP DEFAULT NOW()
);
```

---

## 🚀 Success Criteria

**By March 20, 2026:**

1. **Data Collection:** ✅
  - 4 competitors scraped (BlackLine, FloQast, Anaplan, Planful)
  - Company info, reviews, announcements in database
  - Data freshness: <7 days old

2. **Agent Intelligence:** ✅
  - 4 agents generating insights
  - Strategy agent producing threat matrix + recommendations
  - Insights reference consulting frameworks (from database)
  - Knowledge snippets injected into agent prompts

3. **Report Quality:** ✅
  - HTML report matches sample quality (Enterprise Financial Close example)
  - Charts rendering correctly
  - No placeholder text

4. **Personalization:** ✅
  - Report includes HighRadius's positioning
  - Recommendations relevant to HighRadius's context (AI-first, bundle advantage)

5. **Delivery:** ✅
  - Report sent via email (PDF)
  - Feedback survey sent 7 days later

6. **Admin Dashboard:** ✅
  - Frameworks manager (edit 5 consulting frameworks)
  - Knowledge library (PDFs, URLs, text with 10+ high-quality snippets)
  - Agent output review (preview/override insights)
  - Customer context manager (edit customer profiles)

---

## 🎯 Post-MVP Roadmap (Phase 2: April-June)

**April (Month 2):**
- Add 5 customers
- Automate data collection (weekly cron jobs)
- Add Hiring Intelligence Agent
- Expand admin dashboard (view past reports, analytics on framework usage)

**May (Month 3):**
- Add 20 customers
- Launch weekly alerts (basic version)
- Add Messaging Drift Agent
- Start RAG system (Pinecone + embeddings)

**June (Month 4):**
- Add 50 customers
- Full 7-agent system
- Customer-facing document upload portal (admin already has PDF upload)
- Automated feedback loop
- Framework performance analytics (which frameworks lead to best reports)

---

## 🔧 Technical Stack

**Backend:**
- Python 3.11+
- FastAPI (API endpoints)
- PostgreSQL (data storage)
- SQLAlchemy (ORM)

**Frontend (Admin Dashboard):**
- React 18+
- Tailwind CSS (styling)
- Axios (API calls)
- React Router (navigation)

**AI/ML:**
- Gemini API (agent intelligence)
- Gemini Flash (PDF summarization, faster/cheaper)
- Gemini Embedding API (future: RAG)

**Data Collection:**
- Firecrawl API (web scraping)
- G2 API (reviews)
- Feedparser (RSS feeds)
- BeautifulSoup (HTML parsing fallback)

**PDF Processing:**
- PyPDF2 or pdfplumber (text extraction)
- Gemini Flash (auto-summarization + insight extraction)

**Report Generation:**
- Jinja2 (HTML templating)
- Chart.js (data visualization)
- WeasyPrint (PDF export)

**Deployment:**
- DigitalOcean Droplet (single server for MVP)
- PostgreSQL managed database
- Nginx (reverse proxy for React frontend + FastAPI backend)
- Cron jobs (automated tasks)

**Email:**
- SendGrid or Resend (email delivery)

**File Storage:**
- Local filesystem for MVP (`/uploads/pdfs/`)

---

## 📋 Risk Mitigation

**Risk 1: Data Collection Fails**
- **Mitigation:** Manual fallback—scrape data manually if API/scraping fails
- **Owner:** Dev team
- **Deadline:** Week 2

**Risk 2: Agent Output Quality Poor**
- **Mitigation:** Iterate on prompts Week 3-4, have human review outputs
- **Owner:** Product lead
- **Deadline:** Week 4

**Risk 3: Report Not Ready by March 20**
- **Mitigation:** Daily standups Week 6-7, cut scope if needed (e.g., remove charts)
- **Owner:** Project manager
- **Deadline:** Week 7

**Risk 4: Gemini API Latency/Cost**
- **Mitigation:** Cache agent outputs, use Gemini Flash (cheaper/faster model) for non-critical agents
- **Owner:** Dev team
- **Deadline:** Week 3

---

**PRD Status:** ✅ Complete for 45-day sprint (Updated with Admin Dashboard + PDF Upload)
**Last Updated:** January 31, 2026
**Next Step:** Start Week 1 execution (Foundation + Admin Dashboard)

**Key Changes from Original:**
- ✅ Admin dashboard moved to Week 1 (admin-first approach)
- ✅ Frameworks now database-driven (editable via admin)
- ✅ PDF upload capability added to knowledge library
- ✅ Agent output review feature added
- ✅ Customer context manager added

**Owner:** Prateek Kurkanji
**Approver:** Prateek Kurkanji
**Execution Start Date:** February 1, 2026
**Target Launch Date:** March 20, 2026
