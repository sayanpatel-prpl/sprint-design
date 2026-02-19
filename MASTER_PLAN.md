# Stratist - Master Plan Document

**Product**: Multi-Customer Competitive Intelligence Platform
**Launch Target**: March 20, 2026 (48 days)
**Status**: ✅ Planning Complete - Ready to Build
**Version**: 1.0
**Last Updated**: February 1, 2026

---

## Executive Summary

Stratist is a **multi-customer SaaS platform** that generates professional competitive intelligence reports using AI agents and proven consulting frameworks. Think "AI-powered McKinsey for competitive analysis" - automated, scalable, and delivered monthly.

**First Customer**: HighRadius (fintech, order-to-cash automation)
**Proof**: Deliver first report by March 20, 2026
**Then**: Scale to unlimited customers with zero code changes

### Key Metrics

| Metric | Value |
|--------|-------|
| Development Timeline | 7 weeks (Feb 1 - Mar 20) |
| Total Issues | 54 (in Linear) |
| Story Points | 129 (adjusted for Claude Code) |
| Development Cost | ~$91 (infrastructure only) |
| First Year Costs | ~$10,500 (at 50 customers) |
| Break-Even | 1 customer |
| Year 1 Revenue Potential | $200,000+ (at 25 customers × $1,500/mo) |

---

## Table of Contents

1. [Product Vision](#1-product-vision)
2. [Architecture Overview](#2-architecture-overview)
3. [Technical Stack](#3-technical-stack)
4. [Database Design](#4-database-design)
5. [Implementation Plan](#5-implementation-plan)
6. [Cost & Revenue](#6-cost--revenue)
7. [Security & Compliance](#7-security--compliance)
8. [Go-to-Market](#8-go-to-market)
9. [Risks & Mitigation](#9-risks--mitigation)
10. [Success Metrics](#10-success-metrics)

---

## 1. Product Vision

### What We're Building

**Stratist** = AI-powered competitive intelligence platform for B2B SaaS companies

**Core Offering**:
- Monthly competitive intelligence reports (20-30 pages)
- Data-driven insights on pricing, product, positioning, reviews
- Strategic recommendations using proven frameworks (Porter, BCG, etc.)
- Automated data collection + AI analysis + professional reports

### Target Market

**Primary**: B2B SaaS companies ($10M+ ARR)
- Need competitive intelligence for strategic decisions
- Can't afford full-time analyst or McKinsey ($500K/year)
- Want data-driven insights, not just monitoring tools

**Competitors**:
- Klue: $2,000-5,000/month (monitoring focused, not strategic)
- Kompyte: $1,500-3,000/month (feature tracking)
- Crayon: $3,000+/month (high-touch, expensive)

**Stratist Differentiation**:
- AI-first approach (faster, cheaper, better)
- Framework-driven insights (actual strategy, not just data)
- Multi-customer platform (scalable product, not custom solution)
- Pricing: $1,500-2,500/month (competitive with better quality)

### Product Philosophy

**We are building a PRODUCT, not a custom solution**

- ✅ ANY customer (HighRadius, Salesforce, Rippling, etc.)
- ✅ ANY 5 competitors per customer
- ✅ ANY industry (fintech, martech, hrtech, etc.)
- ✅ Multi-tenant architecture
- ✅ Unlimited scalability

**HighRadius Role**: First production customer (proof of concept), NOT the only customer

---

## 2. Architecture Overview

### System Architecture (High-Level)

```
┌─────────────────────────────────────────────────────────────────┐
│                         INTERNET                                 │
└────────────────┬──────────────────────────┬─────────────────────┘
                 │                          │
         ┌───────▼────────┐         ┌───────▼──────────┐
         │  Admin Users   │         │  External APIs   │
         │  (Browser)     │         │  - Firecrawl     │
         └───────┬────────┘         │  - G2            │
                 │                  │  - Gemini AI     │
                 │                  │  - SendGrid      │
                 │                  └───────┬──────────┘
                 │                          │
    ┌────────────▼──────────────────────────▼──────────────┐
    │         NGINX (Reverse Proxy + SSL)                   │
    └────────────┬──────────────────────────┬───────────────┘
                 │                          │
         ┌───────▼────────┐         ┌───────▼──────────┐
         │  React SPA     │◄───────►│ FastAPI Backend  │
         │  (Admin UI)    │         │  (Python 3.11)   │
         └────────────────┘         └───────┬──────────┘
                                            │
                          ┌─────────────────┼──────────────┐
                          │                 │              │
                  ┌───────▼────────┐ ┌─────▼──────┐ ┌────▼─────┐
                  │  PostgreSQL    │ │ S3 Storage │ │  Redis   │
                  │  (Multi-tenant)│ │  (Files)   │ │ (Cache)  │
                  └────────────────┘ └────────────┘ └──────────┘
```

### Data Flow (Report Generation)

```
Admin → Trigger Report
    ↓
Load Customer + 5 Competitors from DB
    ↓
Load Frameworks (Porter, BCG, etc.) from DB
    ↓
Load Knowledge Library (filtered by industry)
    ↓
Execute AI Agents (parallel where possible):
    ├─► Pricing Agent (Gemini API)
    ├─► Product Agent (Gemini API)
    ├─► Review Agent (Gemini API)
    └─► Strategy Agent (Gemini API - synthesizes all)
    ↓
Generate HTML Report (Jinja2 + Chart.js)
    ↓
Convert to PDF (WeasyPrint)
    ↓
Upload to S3
    ↓
Send Email (SendGrid)
```

### Multi-Tenancy Architecture

**Database-Level Isolation**:
```sql
-- Each request sets customer context
SET app.current_customer_id = 'uuid-here';
SET app.user_role = 'admin';

-- Row-level security enforces isolation
CREATE POLICY customer_isolation ON customer_analyses
  USING (customer_id = current_setting('app.current_customer_id')::UUID);
```

**Result**: Customer A can NEVER see Customer B's data

---

## 3. Technical Stack

### Frontend (Admin Dashboard)

| Component | Technology | Why |
|-----------|-----------|-----|
| Framework | **React 18** | Modern, component-based, large ecosystem |
| Styling | **Tailwind CSS** | Utility-first, fast development |
| State | React Context + Hooks | Sufficient for admin dashboard |
| HTTP | Axios | Clean API, interceptors for auth |
| Routing | React Router v6 | Standard |
| Build | Vite | Fast HMR |

### Backend (API + AI Agents)

| Component | Technology | Why |
|-----------|-----------|-----|
| Framework | **FastAPI** | High performance, async, auto docs |
| Language | **Python 3.11** | AI/ML ecosystem, readable |
| ORM | SQLAlchemy | Mature, PostgreSQL features |
| Auth | PyJWT + passlib | Standard JWT + bcrypt |
| Validation | Pydantic | Built into FastAPI |

### Data & Storage

| Component | Technology | Why |
|-----------|-----------|-----|
| Database | **PostgreSQL 14+** | JSONB, row-level security, mature |
| Object Storage | **DigitalOcean Spaces** | S3-compatible, CDN included |
| Cache | Redis (optional) | Fast key-value for caching |
| Migrations | Alembic | SQLAlchemy integration |

### AI & Data Collection

| Component | Technology | Why |
|-----------|-----------|-----|
| LLM | **Google Gemini API** | Cost-effective, long context (1M tokens) |
| Web Scraping | **Firecrawl** | Handles JS, structured output |
| Reviews | **G2 API/Scraper** | Primary B2B review source |
| PDF Processing | pdfplumber + Gemini | Extract + summarize |

### Infrastructure

| Component | Technology | Why |
|-----------|-----------|-----|
| Compute | DigitalOcean Droplet | Simple, predictable |
| Web Server | Nginx | Reverse proxy, static files |
| Containers | **Docker** | Consistent environments |
| CI/CD | **GitHub Actions** | Free, integrated |
| Monitoring | **Sentry** | Error tracking |
| Email | SendGrid | Reliable delivery |

---

## 4. Database Design

### Core Tables (15 total)

#### Authentication
- `users` - Admin users + future customer users
- `user_sessions` - Session management
- `api_keys` - Programmatic access

#### Multi-Customer Core
- `customers` - Companies using Stratist
- `companies` - Master list of all companies (shared)
- `customer_competitors` - Mapping (each customer picks 5)

#### Data Collection
- `scraped_data` - Website scrapes (pricing, features, about)
- `g2_reviews` - Review data
- `product_announcements` - Blogs, press releases
- `normalized_pricing` - Extracted pricing
- `normalized_features` - Extracted features

#### Knowledge & Frameworks
- `frameworks` - Consulting frameworks (editable)
- `knowledge_library` - Curated content (PDFs, URLs)

#### AI Outputs & Reports
- `customer_analyses` - Agent outputs (pricing, product, review, strategy)
- `agent_output_overrides` - Manual edits
- `reports` - Final deliverables

#### Audit
- `audit_log` - All changes tracked

### Key Schema Features

**Multi-Tenancy**:
```sql
-- Customer-specific competitor selection
CREATE TABLE customer_competitors (
  customer_id UUID REFERENCES customers(id),
  competitor_company_id UUID REFERENCES companies(id),
  UNIQUE(customer_id, competitor_company_id),
  CONSTRAINT max_5_competitors CHECK (...)
);

-- Row-level security
ALTER TABLE customer_analyses ENABLE ROW LEVEL SECURITY;
CREATE POLICY customer_isolation ...
```

**Shared Company Data**:
```sql
-- BlackLine scraped once, used by multiple customers
CREATE TABLE companies (
  name VARCHAR(200) UNIQUE,
  ...
);
```

---

## 5. Implementation Plan

### 7-Week Sprint (54 Issues, 129 Story Points)

**Week 1: Foundation + Admin Dashboard** (24 pts)
- PRI-5: PostgreSQL + Auth tables (3 pts) ← START HERE
- PRI-55: FastAPI JWT authentication (2 pts) ← URGENT
- PRI-54: Docker containerization (1 pt)
- PRI-6: Admin Dashboard UI (3 pts)
- PRI-7: Frameworks Manager (3 pts)
- PRI-8: Knowledge Library (3 pts)
- PRI-10: Firecrawl API (1 pt)
- PRI-11: G2 API (2 pts)
- PRI-22: Gemini API (1 pt)
- + 5 more tasks

**Week 2: Data Pipeline** (13 pts)
- PRI-56: S3 object storage (2 pts)
- Collect data for 4 competitors
- Normalize pricing, features
- Test data quality

**Week 3: Agent Development** (22 pts) ← MOST COMPLEX
- PRI-23: Pricing Agent (5 pts)
- PRI-24: Product Agent (5 pts)
- PRI-25: Review Agent (5 pts)
- Test with HighRadius + BlackLine

**Week 4: Strategy Agent** (21 pts)
- PRI-36: Strategy Agent (8 pts)
- PRI-30: Load 5 frameworks (2 pts)
- Admin review features
- Test recommendations

**Week 5: Report Generation** (15 pts)
- PRI-38: HTML report generator (5 pts)
- PRI-39: PDF export (3 pts)
- Charts, visualizations

**Week 6: Testing** (15 pts)
- PRI-57: Sentry monitoring (2 pts)
- PRI-41: Customer context manager (3 pts)
- PRI-28: Validation test (3 pts)
- E2E testing

**Week 7: Launch** (20 pts)
- PRI-58: CI/CD pipeline (2 pts)
- PRI-52: Deliver HighRadius report (3 pts)
- Polish, documentation
- Deploy to production

### Critical Path

```
PRI-5 (Database)
    ↓
PRI-55 (Auth) ──→ PRI-6 (Admin UI)
    ↓                   ↓
PRI-10,11 (APIs) ──→ PRI-14-21 (Data Collection)
    ↓                   ↓
PRI-22 (Gemini) ──→ PRI-23-25 (Agents)
    ↓                   ↓
PRI-30 (Frameworks) → PRI-36 (Strategy)
    ↓                   ↓
PRI-38,39 (Reports) → PRI-52 (Launch)
```

**4 URGENT Foundation Tasks**:
1. PRI-5: Database (blocks everything)
2. PRI-55: Auth (blocks admin features)
3. PRI-10: Firecrawl (blocks data collection)
4. PRI-11: G2 API (blocks reviews)

---

## 6. Cost & Revenue

### Development Costs (Week 1-7)

```
Infrastructure:  $33/month × 2 months = $66
API testing:     One-time             = $25
Tools:           Free tiers           = $0
────────────────────────────────────────────
TOTAL (7 weeks):                       $91
```

**Per week**: ~$13/week to build entire platform! 🎉

### Operating Costs (Scaling)

| Customers | Monthly Cost | Cost/Customer | Break-Even |
|-----------|--------------|---------------|------------|
| **1** (HighRadius) | $68 | $68 | 1 customer @ $68+ |
| **5** | $225 | $45 | 1 customer @ $225+ |
| **10** | $469 | $47 | 1 customer @ $469+ |
| **20** | $949 | $47 | 1 customer @ $949+ |
| **50** | $1,880 | $38 | 2 customers @ $940+ |

**Key Insight**: Even at 50 customers, only need 2 paying customers to cover costs!

### Revenue Scenarios

**Conservative Pricing: $1,500/month**

| Customers | Revenue | Costs | Profit | Margin |
|-----------|---------|-------|--------|--------|
| 1 | $1,500 | $68 | $1,432 | **95%** |
| 5 | $7,500 | $225 | $7,275 | **97%** |
| 10 | $15,000 | $469 | $14,531 | **97%** |
| 20 | $30,000 | $949 | $29,051 | **97%** |
| 50 | $75,000 | $1,880 | $73,120 | **97%** |

**Year 1 Projection** (25 customers by Month 12):
```
Revenue:         ~$200,000
Costs:           ~$10,500
Gross Profit:    ~$189,500
Margin:          95%
```

### Cost Breakdown

**At 10 customers**:
- Infrastructure: $129/month (27%)
  - DigitalOcean Droplet: $48
  - PostgreSQL: $60
  - S3 Storage: $20
- APIs: $340/month (73%)
  - Gemini: $200
  - Firecrawl: $120
  - SendGrid: $20

**Biggest Cost**: APIs (70% of total) - but still very affordable

### Cost Optimization

**Strategies to reduce costs by 30-40%**:
- Cache Gemini responses (24hr TTL) → Save $200/month at 20 customers
- Use Gemini Flash for simple tasks → Save $100/month
- Weekly (not daily) data refreshes → Save $60/month
- Batch scraping → 20% efficiency gain

---

## 7. Security & Compliance

### 5-Layer Security Architecture

**Layer 1: HTTPS/TLS**
- All traffic encrypted
- SSL certificate (Let's Encrypt)
- Enforced in production

**Layer 2: JWT Authentication**
- Stateless tokens (24-hour expiration)
- Role-based claims (admin, customer_user)
- Secure token generation

**Layer 3: Password Security**
- bcrypt hashing (cost factor 12)
- No plaintext passwords stored
- Strong password requirements

**Layer 4: Row-Level Security (PostgreSQL)**
- Customer_id isolation
- Role-based policies
- Admin bypass for management

**Layer 5: API Rate Limiting (Future)**
- 100 requests/minute per IP
- 1000 requests/day per API key

### Multi-Tenancy Isolation

**Database Level**:
```sql
-- Session variables set on each request
SET app.current_customer_id = 'uuid';
SET app.user_role = 'admin';

-- Policies enforce isolation
CREATE POLICY customer_isolation ON customer_analyses
  USING (customer_id = current_setting('app.current_customer_id')::UUID);
```

**Application Level**:
- Middleware validates user access to customer_id
- All queries filtered by customer_id
- Audit log tracks cross-customer attempts

### Data Protection

| Asset | Protection |
|-------|------------|
| Database credentials | Environment variables, never in code |
| API keys | .env file, not committed |
| JWT secret | Strong random string, rotated quarterly |
| Customer data | Encrypted at rest |
| PDFs/Reports | Private S3, presigned URLs |
| Passwords | bcrypt, never reversible |

### Compliance

- **GDPR**: Not applicable initially (B2B, no EU customers)
- **Data Ownership**: Customers own their reports
- **Data Deletion**: Manual process via admin
- **Privacy Policy**: Required before customer #2
- **Terms of Service**: Required before customer #2

---

## 8. Go-to-Market

### Launch Strategy

**Phase 1: Proof of Concept (Month 1)**
- Customer: HighRadius
- Goal: Deliver first report by March 20
- Success metric: Report quality matches McKinsey standard
- Pricing: $1,500-2,000/month

**Phase 2: Validation (Months 2-3)**
- Customers: 3-5 similar companies (fintech)
- Goal: Validate platform works for different customers
- Success metric: <2 hours/customer to onboard
- Pricing: $1,500/month

**Phase 3: Expansion (Months 4-6)**
- Customers: 10 total (different industries)
- Goal: Prove industry-agnostic
- Success metric: Fintech, martech, hrtech all working
- Pricing: $1,500-2,500/month (tiered)

**Phase 4: Scale (Months 7-12)**
- Customers: 25-50
- Goal: Product-market fit validation
- Success metric: <10% churn, NPS >50
- Pricing: Introduce annual plans (20% discount)

### Target Customer Profile

**Ideal Customer**:
- B2B SaaS company
- $10M - $100M ARR
- 50-500 employees
- Fast-growing (>30% YoY)
- Competitive market (3+ strong competitors)

**Decision Maker**:
- Chief Strategy Officer
- VP Product
- VP Marketing
- CEO (in smaller companies)

**Pain Points**:
- "We don't know what our competitors are doing"
- "Our sales team gets blindsided by competitor features"
- "We waste time manually tracking competitors"
- "We can't afford McKinsey ($500K) for CI"

### Pricing Strategy

**Tier 1: Starter** ($1,500/month)
- 1 report per month
- 5 competitors analyzed
- Email delivery
- Standard frameworks

**Tier 2: Professional** ($2,500/month)
- 2 reports per month
- 10 competitors analyzed
- Priority support
- Custom frameworks

**Tier 3: Enterprise** (Custom)
- Unlimited reports
- Unlimited competitors
- Dedicated analyst review
- API access
- White-label reports

**Annual Discount**: 20% off (10 months for 12)

### Sales Channels

**Month 1-3**: Founder-led sales
- Direct outreach to warm network
- Product Hunt launch
- LinkedIn content

**Month 4-6**: Content marketing
- Weekly blog posts (SEO)
- Case studies (HighRadius success)
- LinkedIn ads (B2B targeting)

**Month 7-12**: Sales team
- Hire 1 SDR (outbound)
- Hire 1 AE (close deals)
- Scale content + paid ads

### Customer Acquisition Cost (CAC) Target

- **Month 1-3**: $0-500 (warm network)
- **Month 4-6**: $500-1,000 (content + ads)
- **Month 7-12**: $1,000-2,000 (sales team)

**LTV:CAC Ratio Target**: 5:1 or better
- LTV: $1,500/month × 18 months average = $27,000
- CAC: $2,000 max
- Ratio: 13.5:1 ✅

---

## 9. Risks & Mitigation

### Technical Risks

**Risk 1: Gemini API quality insufficient**
- Impact: Reports not good enough
- Probability: Medium
- Mitigation:
  - Test with GPT-4 in parallel (Week 3)
  - Design LLM abstraction layer (easy to swap)
  - Have human review fallback

**Risk 2: Data collection fails**
- Impact: Can't generate reports
- Probability: Low-Medium
- Mitigation:
  - Manual data collection fallback
  - Build own scraper if Firecrawl fails
  - Multiple data sources (Firecrawl + G2 + manual)

**Risk 3: Can't scale past 20 customers**
- Impact: Infrastructure can't handle load
- Probability: Low
- Mitigation:
  - Horizontal scaling planned (PRI-54 Docker ready)
  - Managed database scales easily
  - S3 storage infinitely scalable

### Business Risks

**Risk 4: HighRadius report not good enough**
- Impact: No customer validation
- Probability: Low
- Mitigation:
  - Weekly check-ins with HighRadius
  - Iterate on quality in Week 4-5
  - Human analyst review before delivery

**Risk 5: Slow customer acquisition**
- Impact: Can't reach 10 customers by Month 6
- Probability: Medium
- Mitigation:
  - Start outreach in Week 5 (before launch)
  - Product Hunt launch on March 21
  - Leverage HighRadius case study

**Risk 6: Churn (customers cancel after 1-2 months)**
- Impact: No recurring revenue
- Probability: Medium
- Mitigation:
  - Focus on quality over quantity
  - Monthly report cadence (show continuous value)
  - Annual contracts with discount

### Cost Risks

**Risk 7: API costs explode**
- Impact: 2-3× expected costs
- Probability: Low
- Mitigation:
  - Aggressive caching (Week 3)
  - Monitor usage per customer
  - Set budget alerts
  - Alternative: build own scraper

**Risk 8: Customer doesn't pay**
- Impact: Negative cash flow
- Probability: Low
- Mitigation:
  - Upfront payment (credit card on file)
  - Pause service if payment fails
  - Annual contracts for stability

---

## 10. Success Metrics

### Week 7 (Launch) Success Criteria

**Technical**:
- [ ] All 54 issues completed
- [ ] Database schema implemented
- [ ] Authentication working
- [ ] Data collection for 5 competitors
- [ ] All 4 AI agents working
- [ ] Report generation end-to-end
- [ ] Deployed to production
- [ ] Monitoring (Sentry) active

**Product**:
- [ ] HighRadius report delivered
- [ ] Report quality: 8/10 or higher (internal review)
- [ ] <10 manual hours to generate report
- [ ] Platform can onboard customer #2 in <2 hours

**Business**:
- [ ] HighRadius feedback: Positive
- [ ] HighRadius commits to Month 2 payment
- [ ] 2-3 warm leads for customer #2

### Month 3 Success Criteria

**Product**:
- [ ] 3-5 customers onboarded
- [ ] <5% monthly churn
- [ ] Average report quality: 8/10+
- [ ] Can onboard new customer in <1 hour

**Technical**:
- [ ] Zero critical bugs
- [ ] API response time: <500ms (p95)
- [ ] Uptime: >99.5%
- [ ] Report generation: <10 minutes

**Business**:
- [ ] $5,000+ MRR
- [ ] CAC: <$1,000/customer
- [ ] Customer satisfaction: NPS >30

### Month 6 Success Criteria

**Product**:
- [ ] 10+ customers
- [ ] <5% monthly churn
- [ ] Product-market fit signals:
  - Customers renewing for Month 2+
  - Positive word-of-mouth
  - Feature requests (not complaints)

**Technical**:
- [ ] Multi-industry validated (fintech, martech, hrtech)
- [ ] Infrastructure scaled (handle 20 customers)
- [ ] No manual intervention for report generation

**Business**:
- [ ] $15,000+ MRR
- [ ] LTV:CAC ratio >3:1
- [ ] 50%+ gross margin (excluding labor)
- [ ] Customer #2-10 case studies

### Month 12 Success Criteria

**Product**:
- [ ] 25-50 customers
- [ ] <3% monthly churn
- [ ] Strong product-market fit:
  - NPS >50
  - Annual renewals >80%
  - Organic referrals

**Technical**:
- [ ] Platform scales to 100+ customers (infrastructure ready)
- [ ] API integrations for customers
- [ ] White-label reports (if requested)

**Business**:
- [ ] $40,000+ MRR
- [ ] $480,000+ ARR
- [ ] Profitability (excluding founder salary)
- [ ] Raise seed round OR bootstrap to profitability

---

## Appendix A: Quick Reference Links

### Documentation

| Document | Purpose | Size |
|----------|---------|------|
| **START_HERE.md** | Onboarding guide | 6 pages |
| **PRD.md** | Product requirements | 40 pages |
| **PLATFORM_ARCHITECTURE.md** | Multi-customer design | 8 pages |
| **HLD_HIGH_LEVEL_DESIGN.md** | System architecture | 30 pages |
| **LLD_LOW_LEVEL_DESIGN.md** | Technical specs | 40 pages |
| **TECH_STACK_REVIEW.md** | Tech decisions | 15 pages |
| **COST_ANALYSIS.md** | Financial projections | 15 pages |
| **THIS DOCUMENT** | Master plan | 25 pages |

### Linear Project

- **URL**: https://linear.app/pricio/team/PRI/active
- **Issues**: 54 total (PRI-5 to PRI-58)
- **Cycles**: 7 weekly cycles
- **First Issue**: PRI-5 (PostgreSQL Database Setup)

### Key Dates

| Milestone | Date |
|-----------|------|
| Sprint Start | February 1, 2026 |
| Week 1 Complete | February 6, 2026 |
| Week 3 Complete (Agents) | February 20, 2026 |
| Week 7 Complete (Launch) | March 20, 2026 |
| First Report Delivered | March 20, 2026 |

---

## Appendix B: Technology Cheat Sheet

### Environment Variables

```bash
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/stratist_db

# Authentication
JWT_SECRET=<generate_random_32_chars>
JWT_ALGORITHM=HS256
JWT_EXPIRATION_HOURS=24

# APIs
GEMINI_API_KEY=your_gemini_key
FIRECRAWL_API_KEY=your_firecrawl_key
G2_API_KEY=your_g2_key
SENDGRID_API_KEY=your_sendgrid_key

# Storage
S3_BUCKET=stratist-uploads
S3_ACCESS_KEY=your_access_key
S3_SECRET_KEY=your_secret_key
S3_REGION=nyc3

# Environment
ENV=development  # or 'production'
DEBUG=true
SENTRY_DSN=your_sentry_dsn
```

### Common Commands

```bash
# Development
docker-compose up -d              # Start services
docker-compose logs -f backend    # View logs
docker-compose down               # Stop services

# Database
alembic upgrade head              # Run migrations
alembic revision --autogenerate   # Create migration

# Testing
pytest --cov=backend tests/       # Run tests
ruff check backend/               # Lint code

# Deployment
git push origin main              # Triggers CI/CD
ssh user@server                   # SSH to production
```

### API Endpoints (Quick Reference)

```
POST   /api/auth/token                    # Login
GET    /api/auth/me                       # Current user
GET    /api/customers                     # List customers
POST   /api/customers                     # Create customer
POST   /api/customers/{id}/competitors    # Add competitor
GET    /api/frameworks                    # List frameworks
PUT    /api/frameworks/{id}               # Update framework
POST   /api/reports/generate              # Trigger report
GET    /api/reports/{id}/status           # Check status
GET    /health                            # Health check
```

---

## Appendix C: First Week Checklist

### Day 1-2: Database & Auth
- [ ] Read LLD Section 1 (Database Design)
- [ ] Complete PRI-5 (PostgreSQL setup)
- [ ] Complete PRI-55 (JWT authentication)
- [ ] Test: Create admin user, login works

### Day 3: Docker & APIs
- [ ] Complete PRI-54 (Docker setup)
- [ ] Complete PRI-10 (Firecrawl integration)
- [ ] Complete PRI-11 (G2 integration)
- [ ] Test: Scrape BlackLine website works

### Day 4-5: Admin Dashboard
- [ ] Complete PRI-6 (Admin UI scaffold)
- [ ] Complete PRI-7 (Frameworks manager)
- [ ] Complete PRI-8 (Knowledge library)
- [ ] Test: Can add customer, select competitors

### Day 6: Integration & Testing
- [ ] Complete PRI-22 (Gemini API)
- [ ] Test full stack: Login → Add customer → View data
- [ ] Fix any issues

### Day 7: Week 1 Review
- [ ] All Week 1 issues completed (24 story points)
- [ ] Can login, manage customers, scrape data
- [ ] Docker environment working
- [ ] Ready for Week 2 (data pipeline)

---

## Final Checklist: Ready to Build

Planning Phase Complete:
- [x] Product vision defined
- [x] Multi-customer architecture designed
- [x] Tech stack validated
- [x] High-level design complete
- [x] Low-level design complete
- [x] Cost analysis complete
- [x] 54 issues in Linear
- [x] 129 story points allocated
- [x] Dependencies mapped
- [x] Documentation complete

**Status**: ✅ READY TO BUILD

**Next Step**: Start PRI-5 (PostgreSQL Database Setup)

**Reference**: Use LLD Section 1 for exact database schema

---

**Document Owner**: Prateek Kurkanji
**Last Updated**: February 1, 2026
**Version**: 1.0
**Status**: Final - Ready for Implementation

🚀 **LET'S BUILD STRATIST!**
