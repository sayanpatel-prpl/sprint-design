# Stratist - High-Level Design (HLD)

**Document Version**: 1.0
**Date**: February 1, 2026
**Status**: Draft for Review
**Product**: Stratist - Multi-Customer Competitive Intelligence Platform

---

## Table of Contents

1. [System Overview](#1-system-overview)
2. [Architecture Diagram](#2-architecture-diagram)
3. [Component Architecture](#3-component-architecture)
4. [Data Flow](#4-data-flow)
5. [Technology Stack](#5-technology-stack)
6. [Security Architecture](#6-security-architecture)
7. [Scalability & Performance](#7-scalability--performance)
8. [Deployment Architecture](#8-deployment-architecture)
9. [Non-Functional Requirements](#9-non-functional-requirements)

---

## 1. System Overview

### 1.1 Purpose

Stratist is a **multi-customer SaaS platform** that generates competitive intelligence reports using AI agents and consulting frameworks. The platform scrapes competitor data, analyzes it using AI, and produces professional-grade strategic reports.

### 1.2 Key Characteristics

- **Multi-Tenant**: Supports unlimited customers, each analyzing their own set of competitors
- **AI-Driven**: Uses Google Gemini API for competitive analysis
- **Framework-Based**: Applies proven consulting frameworks (Porter's Five Forces, BCG Matrix, etc.)
- **Automated**: Scrapes data, generates insights, produces reports with minimal manual intervention
- **Scalable**: Designed to scale from 1 to 1000+ customers

### 1.3 Target Users

- **Primary**: SaaS companies needing competitive intelligence (HighRadius is first customer)
- **Admin Users**: Stratist team managing platform, frameworks, and knowledge base
- **Future**: Customer users (employees at customer companies) viewing reports

---

## 2. Architecture Diagram

### 2.1 System Architecture (High-Level)

```
┌─────────────────────────────────────────────────────────────────────┐
│                         INTERNET                                     │
└────────────────┬─────────────────────────────┬──────────────────────┘
                 │                              │
                 │                              │
         ┌───────▼────────┐             ┌──────▼──────────┐
         │  Admin Users   │             │  External APIs  │
         │  (Browser)     │             │  - Firecrawl    │
         └───────┬────────┘             │  - G2           │
                 │                      │  - Gemini AI    │
                 │                      │  - SendGrid     │
                 │                      └──────┬──────────┘
                 │                             │
    ┌────────────▼─────────────────────────────▼──────────────┐
    │              NGINX (Reverse Proxy)                       │
    │              SSL Termination, Load Balancing             │
    └────────────┬─────────────────────────────┬───────────────┘
                 │                             │
         ┌───────▼────────┐          ┌─────────▼──────────┐
         │  React SPA     │          │   FastAPI Backend  │
         │  (Admin UI)    │◄────────►│   (Python 3.11)    │
         │  Port 3000     │          │   Port 8000        │
         └────────────────┘          └─────────┬──────────┘
                                              │
                            ┌─────────────────┼─────────────────┐
                            │                 │                 │
                    ┌───────▼────────┐ ┌─────▼──────┐  ┌──────▼──────┐
                    │  PostgreSQL    │ │  S3 Storage│  │   Redis     │
                    │  (Data)        │ │  (Files)   │  │  (Cache)    │
                    │  Port 5432     │ │            │  │  Optional   │
                    └────────────────┘ └────────────┘  └─────────────┘
```

### 2.2 Layer Architecture

```
┌─────────────────────────────────────────────────────────┐
│                  Presentation Layer                      │
│  React Admin Dashboard + Future Customer Portal         │
└──────────────────┬──────────────────────────────────────┘
                   │ REST API / JSON
┌──────────────────▼──────────────────────────────────────┐
│                  Application Layer                       │
│  FastAPI Routes + Business Logic + AI Agents            │
└──────────────────┬──────────────────────────────────────┘
                   │ ORM (SQLAlchemy)
┌──────────────────▼──────────────────────────────────────┐
│                  Data Layer                              │
│  PostgreSQL + S3 Storage + Redis Cache                  │
└─────────────────────────────────────────────────────────┘
```

---

## 3. Component Architecture

### 3.1 Frontend Components

#### Admin Dashboard (React SPA)

```
/admin
├── /auth
│   ├── Login.tsx
│   └── Logout.tsx
├── /dashboard
│   └── Overview.tsx (metrics, recent reports)
├── /customers
│   ├── CustomerList.tsx
│   ├── CustomerForm.tsx (add/edit customer)
│   └── CompetitorSelector.tsx (select 5 competitors)
├── /frameworks
│   ├── FrameworkList.tsx
│   └── FrameworkEditor.tsx (edit prompts)
├── /knowledge
│   ├── KnowledgeLibrary.tsx
│   └── PDFUploader.tsx
├── /reports
│   ├── ReportList.tsx
│   └── ReportViewer.tsx (HTML preview)
└── /common
    ├── Navbar.tsx
    ├── Sidebar.tsx
    └── AuthContext.tsx
```

**Key Features**:
- JWT authentication
- Customer management (CRUD)
- Framework editing (modify AI prompts)
- Knowledge library management
- Report generation triggers
- Report preview/download

### 3.2 Backend Components

#### FastAPI Application Structure

```
backend/
├── main.py                    # FastAPI app entry point
├── config.py                  # Environment config
├── database.py                # SQLAlchemy setup
├── auth/
│   ├── jwt.py                 # JWT utilities
│   ├── dependencies.py        # Auth dependencies
│   └── models.py              # User models
├── routes/
│   ├── auth.py                # /api/auth/*
│   ├── customers.py           # /api/customers/*
│   ├── frameworks.py          # /api/frameworks/*
│   ├── knowledge.py           # /api/knowledge/*
│   ├── reports.py             # /api/reports/*
│   └── health.py              # /health
├── models/                    # SQLAlchemy models
│   ├── user.py
│   ├── customer.py
│   ├── company.py
│   ├── framework.py
│   ├── knowledge.py
│   └── report.py
├── services/
│   ├── scraping/
│   │   ├── firecrawl.py       # Web scraping
│   │   ├── g2.py              # Review scraping
│   │   └── normalizer.py      # Data normalization
│   ├── ai/
│   │   ├── gemini_client.py   # Gemini API wrapper
│   │   ├── pricing_agent.py   # Pricing analysis
│   │   ├── product_agent.py   # Product analysis
│   │   ├── review_agent.py    # Review analysis
│   │   └── strategy_agent.py  # Strategy synthesis
│   ├── report/
│   │   ├── generator.py       # HTML report generation
│   │   └── pdf_exporter.py    # PDF conversion
│   └── storage/
│       └── s3_client.py       # S3 operations
├── utils/
│   ├── logging.py             # Structured logging
│   └── validators.py          # Input validation
└── tests/
    ├── test_auth.py
    ├── test_agents.py
    └── test_scraping.py
```

### 3.3 AI Agent Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    Agent Orchestrator                    │
│  Coordinates execution of all agents for a customer     │
└──────────────┬──────────────────────────────────────────┘
               │
      ┌────────┼─────────┬─────────┬──────────┐
      │        │         │         │          │
┌─────▼────┐ ┌▼─────┐ ┌─▼─────┐ ┌─▼──────┐ ┌─▼────────┐
│ Pricing  │ │Product│ │Review │ │Strategy│ │Framework │
│  Agent   │ │ Agent │ │ Agent │ │ Agent  │ │  Loader  │
└─────┬────┘ └┬──────┘ └┬──────┘ └┬───────┘ └┬─────────┘
      │       │         │         │          │
      └───────┴─────────┴─────────┴──────────┘
                        │
              ┌─────────▼──────────┐
              │   Gemini API       │
              │  (Google AI)       │
              └────────────────────┘
```

**Agent Flow**:
1. **Framework Loader**: Loads consulting frameworks from database
2. **Data Collection**: Scraping service provides competitor data
3. **Agent Execution**: Each agent analyzes one aspect (pricing, product, reviews)
4. **Strategy Synthesis**: Strategy agent combines all insights
5. **Report Generation**: Compiled into HTML/PDF report

---

## 4. Data Flow

### 4.1 Customer Onboarding Flow

```
Admin User → Login → Dashboard → Add Customer
                                      ↓
                         Customer Form (name, industry, context)
                                      ↓
                         Select 5 Competitors (from master list)
                                      ↓
                         POST /api/customers
                                      ↓
                         Backend: Create customer record
                                      ↓
                         Backend: Create customer_competitors mappings
                                      ↓
                         Trigger initial data collection (async)
```

### 4.2 Data Collection Flow

```
Trigger Data Collection (for customer)
            ↓
Get customer's 5 competitors from DB
            ↓
For each competitor:
    ├─► Firecrawl: Scrape website (pricing, features, about)
    ├─► G2 API: Fetch reviews
    ├─► RSS/Blog: Scrape announcements
    └─► Store in scraped_data, g2_reviews, product_announcements tables
            ↓
Run normalization scripts
    ├─► Extract pricing → normalized_pricing
    ├─► Extract features → normalized_features
    └─► Extract key info → companies table
            ↓
Data ready for AI analysis
```

### 4.3 Report Generation Flow

```
Admin triggers report for customer
            ↓
Backend: Load customer context
            ↓
Backend: Load 5 competitors' data
            ↓
Backend: Load framework templates
            ↓
Backend: Load knowledge library (filtered by industry)
            ↓
Execute AI Agents in sequence:
    1. Pricing Agent
        ├─► Prompt: Framework + Customer data + Competitor data
        ├─► Gemini API call
        └─► Output: Pricing analysis (stored in customer_analyses)
    2. Product Agent
        ├─► Same pattern
        └─► Output: Product analysis
    3. Review Agent
        └─► Output: Review sentiment analysis
    4. Strategy Agent
        ├─► Input: All above analyses + frameworks
        └─► Output: Strategic recommendations
            ↓
Backend: Generate HTML report
    ├─► Jinja2 template
    ├─► Inject agent outputs
    └─► Create charts (Chart.js data)
            ↓
Backend: Convert to PDF (WeasyPrint)
            ↓
Backend: Upload to S3
            ↓
Backend: Store report metadata in reports table
            ↓
Backend: Send email with download link (SendGrid)
```

### 4.4 Authentication Flow

```
User submits login (email, password)
            ↓
Backend: Fetch user from database
            ↓
Backend: Verify password hash (bcrypt)
            ↓
Backend: Generate JWT token
    ├─► Payload: {email, role, customer_id, exp}
    └─► Sign with JWT_SECRET
            ↓
Frontend: Store token in localStorage
            ↓
Frontend: Include token in all API requests
    └─► Header: Authorization: Bearer <token>
            ↓
Backend middleware: Verify JWT on each request
    ├─► Decode token
    ├─► Validate signature
    ├─► Check expiration
    └─► Set current_user in request context
            ↓
Backend: Execute business logic with user context
    └─► Set PostgreSQL session variables for RLS
```

---

## 5. Technology Stack

### 5.1 Frontend

| Component | Technology | Justification |
|-----------|-----------|---------------|
| Framework | React 18 | Modern, component-based, large ecosystem |
| Styling | Tailwind CSS | Utility-first, fast development |
| State Management | React Context + Hooks | Sufficient for admin dashboard |
| HTTP Client | Axios | Clean API, interceptors for auth |
| Routing | React Router v6 | Standard routing solution |
| Build Tool | Vite | Fast HMR, modern tooling |

### 5.2 Backend

| Component | Technology | Justification |
|-----------|-----------|---------------|
| Framework | FastAPI | High performance, async, auto docs |
| Language | Python 3.11 | AI/ML ecosystem, readable |
| ORM | SQLAlchemy | Mature, supports PostgreSQL features |
| Auth | PyJWT + passlib | Standard JWT implementation |
| Validation | Pydantic | Built into FastAPI, type-safe |
| Task Queue | (Future) Celery | Async background jobs |

### 5.3 Data & Storage

| Component | Technology | Justification |
|-----------|-----------|---------------|
| Database | PostgreSQL 14+ | JSONB, row-level security, mature |
| Object Storage | DigitalOcean Spaces | S3-compatible, CDN included |
| Cache | Redis (optional) | Fast key-value store for caching |
| Migrations | Alembic | SQLAlchemy integration |

### 5.4 AI & Data Collection

| Component | Technology | Justification |
|-----------|-----------|---------------|
| LLM | Google Gemini API | Cost-effective, long context window |
| Web Scraping | Firecrawl | Handles JS rendering, structured output |
| Reviews | G2 API/Scraper | Primary B2B review source |
| PDF Processing | pdfplumber + Gemini | Extract + summarize |

### 5.5 Infrastructure

| Component | Technology | Justification |
|-----------|-----------|---------------|
| Compute | DigitalOcean Droplet | Simple, predictable pricing |
| Web Server | Nginx | Reverse proxy, static files |
| Containerization | Docker | Consistent environments |
| CI/CD | GitHub Actions | Free, integrated with GitHub |
| Monitoring | Sentry | Error tracking, free tier |
| Email | SendGrid | Reliable email delivery |

---

## 6. Security Architecture

### 6.1 Authentication & Authorization

```
┌──────────────────────────────────────────────────┐
│              Security Layers                      │
├──────────────────────────────────────────────────┤
│  Layer 1: HTTPS/TLS                              │
│    - All traffic encrypted                       │
│    - SSL certificate (Let's Encrypt)             │
├──────────────────────────────────────────────────┤
│  Layer 2: JWT Authentication                     │
│    - Stateless tokens                            │
│    - 24-hour expiration                          │
│    - Role-based claims (admin, customer_user)    │
├──────────────────────────────────────────────────┤
│  Layer 3: Password Security                      │
│    - bcrypt hashing (cost factor 12)             │
│    - No plaintext passwords stored               │
│    - Strong password requirements (future)       │
├──────────────────────────────────────────────────┤
│  Layer 4: Row-Level Security (PostgreSQL)        │
│    - customer_id isolation                       │
│    - Role-based policies                         │
│    - Admin bypass for management                 │
├──────────────────────────────────────────────────┤
│  Layer 5: API Rate Limiting (Future)             │
│    - 100 req/min per IP                          │
│    - 1000 req/day per API key                    │
└──────────────────────────────────────────────────┘
```

### 6.2 Multi-Tenancy Isolation

**Database-Level Isolation**:
```sql
-- Set session variables on each request
SET app.current_customer_id = 'uuid-here';
SET app.user_role = 'admin';

-- Row-level security policy
CREATE POLICY customer_isolation ON customer_analyses
  USING (customer_id = current_setting('app.current_customer_id')::UUID);
```

**Application-Level Checks**:
- Middleware validates user has access to requested customer_id
- All queries filtered by customer_id
- Audit log tracks all cross-customer access attempts

### 6.3 Data Protection

| Asset | Protection Mechanism |
|-------|---------------------|
| Database credentials | Environment variables, never in code |
| API keys | .env file, not committed to git |
| JWT secret | Strong random string, rotated quarterly |
| Customer data | Encrypted at rest (PostgreSQL encryption) |
| PDFs/Reports | Private S3 buckets, presigned URLs |
| User passwords | bcrypt with salt, never reversible |

---

## 7. Scalability & Performance

### 7.1 Current Architecture (MVP)

**Capacity**:
- 1-10 customers: Single server handles easily
- Concurrent users: 10-20 admin users
- Report generation: ~5 minutes per report
- Data storage: 10GB (database) + 50GB (files)

**Bottlenecks**:
- Gemini API rate limits (60 requests/minute)
- Single server CPU for PDF generation
- PostgreSQL connection pool (20 connections)

### 7.2 Scaling Strategy

#### Phase 1: Vertical Scaling (10-50 customers)

```
Current: 2GB RAM, 1 vCPU
Upgrade: 4GB RAM, 2 vCPU

Cost: $12/month → $24/month
```

#### Phase 2: Horizontal Scaling (50-200 customers)

```
┌──────────────────────────────────────────────┐
│         Load Balancer (DigitalOcean)         │
└────────┬─────────────────────┬───────────────┘
         │                     │
┌────────▼────────┐   ┌────────▼────────┐
│  Backend Pod 1  │   │  Backend Pod 2  │
│  (Stateless)    │   │  (Stateless)    │
└────────┬────────┘   └────────┬────────┘
         │                     │
         └──────────┬──────────┘
                    │
         ┌──────────▼──────────┐
         │  PostgreSQL         │
         │  (Managed, HA)      │
         └─────────────────────┘
```

**Changes Required**:
- Use managed PostgreSQL with read replicas
- Redis for session storage (JWT is stateless, so minimal)
- S3 for all file storage (already planned)
- Celery for background jobs (report generation)

#### Phase 3: Global Scaling (200+ customers)

- CDN for static assets (Cloudflare)
- Database sharding by customer_id
- Multi-region deployment
- Microservices architecture (optional)

### 7.3 Performance Optimizations

**Database**:
- Indexes on customer_id, company_id, created_at
- Connection pooling (SQLAlchemy pool_size=20)
- Query optimization (avoid N+1 queries)
- Materialized views for reports dashboard

**API**:
- Redis caching for framework templates (rarely change)
- Redis caching for knowledge library (TTL: 1 hour)
- Async endpoints for long-running tasks (report generation)
- Pagination for list endpoints (limit: 50 items/page)

**AI Agents**:
- Parallel execution where possible (pricing + product + review agents run concurrently)
- Gemini Flash for non-critical tasks (faster, cheaper)
- Cache agent outputs (TTL: 24 hours for non-stale data)

---

## 8. Deployment Architecture

### 8.1 Development Environment

```
Developer Machine
├── Docker Compose
│   ├── PostgreSQL container
│   ├── Backend container (with hot reload)
│   ├── Frontend container (Vite dev server)
│   └── Redis container (optional)
└── .env file (local secrets)
```

### 8.2 Production Environment (Week 7)

```
┌─────────────────────────────────────────────────┐
│         DigitalOcean Droplet (2GB RAM)          │
├─────────────────────────────────────────────────┤
│  Nginx (Port 80/443)                            │
│    ├─► SSL Termination (Let's Encrypt)          │
│    ├─► Reverse Proxy to Backend (8000)          │
│    └─► Serve Frontend Static Files              │
├─────────────────────────────────────────────────┤
│  Docker Containers                               │
│    ├─► Backend (FastAPI)                        │
│    └─► Redis (optional cache)                   │
├─────────────────────────────────────────────────┤
│  System Services                                 │
│    ├─► PostgreSQL (local or managed)            │
│    └─► Cron jobs (data refresh)                 │
└─────────────────────────────────────────────────┘

External Services:
├─► DigitalOcean Spaces (S3 storage)
├─► DigitalOcean Managed PostgreSQL (future)
├─► Sentry (error tracking)
└─► SendGrid (email)
```

### 8.3 CI/CD Pipeline

```
Developer pushes to GitHub
         ↓
GitHub Actions Triggered
         ├─► Run tests (pytest)
         ├─► Run linting (ruff)
         └─► Build Docker image
         ↓
If tests pass and branch = main
         ↓
Deploy to Production
         ├─► SSH to server
         ├─► Pull latest code
         ├─► Run migrations (alembic upgrade head)
         ├─► Restart containers (docker-compose up -d)
         └─► Health check (curl /health)
         ↓
Notify via Slack/Email (future)
```

---

## 9. Non-Functional Requirements

### 9.1 Performance

| Metric | Target | Notes |
|--------|--------|-------|
| API Response Time | <500ms (p95) | Excluding AI agent calls |
| Report Generation | <10 minutes | For 5 competitors, full analysis |
| Page Load Time | <2s | Frontend initial load |
| Database Query Time | <100ms (p95) | With proper indexes |
| Uptime | 99.5% | ~3.6 hours downtime/month acceptable for MVP |

### 9.2 Availability

- **Target**: 99.5% uptime (MVP)
- **Monitoring**: UptimeRobot checks every 5 minutes
- **Alerting**: Email notifications for downtime
- **Recovery**: Manual intervention acceptable (Week 1-7)
- **Backup**: Daily database backups, 7-day retention

### 9.3 Data Retention

| Data Type | Retention | Reason |
|-----------|-----------|--------|
| Customer data | Indefinite | Core platform data |
| Scraped data | 90 days | Refresh quarterly |
| Agent outputs | Indefinite | Audit trail for reports |
| Reports | Indefinite | Customer deliverables |
| Audit logs | 1 year | Compliance |
| Session data | 24 hours | JWT expiration |

### 9.4 Compliance & Privacy

- **GDPR**: Not applicable initially (B2B, no EU customers)
- **Data Ownership**: Customers own their reports
- **Data Deletion**: Manual process (admin deletes customer)
- **Privacy Policy**: Required before customer #2
- **Terms of Service**: Required before customer #2

---

## Appendix A: Glossary

| Term | Definition |
|------|------------|
| Customer | A company using Stratist platform (e.g., HighRadius) |
| Competitor | A company being analyzed (e.g., BlackLine) |
| Framework | A consulting framework (e.g., Porter's Five Forces) |
| Agent | An AI component analyzing one aspect (pricing, product, etc.) |
| Knowledge Library | Curated content (PDFs, URLs) used by agents |
| Multi-Tenancy | Multiple customers using same infrastructure, data isolated |
| Row-Level Security (RLS) | PostgreSQL feature for data isolation |

---

## Appendix B: Open Questions

1. **Gemini vs GPT-4**: Should we A/B test for quality?
2. **Real-time Updates**: Should reports auto-refresh when competitor data changes?
3. **API Access**: Should customers get API access to their data?
4. **White-Labeling**: Should reports be white-labeled for customers?

---

**Document Status**: Draft - Ready for Review
**Next Steps**: Review HLD → Create LLD → Start Implementation (PRI-5)
**Owner**: Prateek Kurkanji
**Reviewers**: TBD
