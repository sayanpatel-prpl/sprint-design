# Tech Stack Review & Recommendations

**Date**: February 1, 2026
**Context**: 45-day sprint to build multi-customer CI platform
**Current Status**: Stack defined in PRD.md, needs validation for production readiness

---

## 📋 Current Tech Stack (from PRD.md)

### Backend
- **Python 3.11+** - Language
- **FastAPI** - API framework
- **PostgreSQL** - Database
- **SQLAlchemy** - ORM

### Frontend (Admin Dashboard)
- **React 18+** - UI framework
- **Tailwind CSS** - Styling
- **Axios** - API calls
- **React Router** - Navigation

### AI/ML
- **Gemini API** - Agent intelligence
- **Gemini Flash** - PDF summarization
- **Gemini Embedding API** - Future RAG

### Data Collection
- **Firecrawl API** - Web scraping
- **G2 API** - Reviews
- **Feedparser** - RSS feeds
- **BeautifulSoup** - HTML parsing fallback

### Report Generation
- **Jinja2** - HTML templating
- **Chart.js** - Data visualization
- **WeasyPrint** - PDF export

### Deployment
- **DigitalOcean Droplet** - Single server
- **PostgreSQL Managed Database** - Data storage
- **Nginx** - Reverse proxy
- **Cron jobs** - Scheduled tasks
- **SendGrid/Resend** - Email delivery

### File Storage
- **Local filesystem** - `/uploads/pdfs/`

---

## ⚠️ GAPS & CONCERNS FOR MULTI-CUSTOMER SAAS

### 1. Authentication & Authorization 🚨 CRITICAL
**Missing**: No auth system mentioned
**Problem**: Multi-customer platform needs:
- User authentication (login/logout)
- Role-based access control (admin vs customer users)
- Multi-tenancy isolation (customer A can't see customer B's data)
- API key management (for automated access)

**Recommendation**:
```
Add to stack:
- FastAPI JWT authentication (PyJWT)
- Password hashing (passlib with bcrypt)
- Session management (Redis or FastAPI sessions)
- Row-level security in PostgreSQL (customer_id isolation)
```

### 2. File Storage 🚨 CRITICAL
**Current**: Local filesystem `/uploads/pdfs/`
**Problem**:
- Single server = single point of failure
- No backup strategy
- Can't scale horizontally
- Lost if server crashes

**Recommendation**:
```
Replace with object storage:
- AWS S3 (or DigitalOcean Spaces - S3-compatible)
- Benefits: Scalable, backed up, CDN-ready
- Cost: ~$5/month for 100GB

Change:
- Local: /uploads/pdfs/report.pdf
- S3: s3://stratist-uploads/customers/{customer_id}/reports/{report_id}.pdf
```

### 3. Containerization 🟡 IMPORTANT
**Missing**: Docker/containerization
**Problem**:
- Deployment is manual and error-prone
- "Works on my machine" issues
- Hard to replicate environments

**Recommendation**:
```
Add Docker:
- Dockerfile for backend (FastAPI + Python)
- Dockerfile for frontend (React build)
- docker-compose.yml for local development
- PostgreSQL in container for dev (managed DB for prod)

Benefits:
- Consistent environments (dev = prod)
- Easy deployment
- CI/CD friendly
```

### 4. CI/CD Pipeline 🟡 IMPORTANT
**Missing**: Automated deployment
**Problem**:
- Manual deployments are slow and risky
- No automated testing before deploy
- Hard to rollback if issues

**Recommendation**:
```
Add GitHub Actions:
1. On push to main:
   - Run tests (pytest for backend, jest for frontend)
   - Build Docker images
   - Push to registry
   - Deploy to production

2. On PR:
   - Run linting (ruff, eslint)
   - Run tests
   - Preview deploy (optional)

Cost: Free (GitHub Actions free tier)
```

### 5. Monitoring & Logging 🟡 IMPORTANT
**Missing**: No observability stack
**Problem**:
- Can't debug production issues
- Don't know when things break
- No performance metrics

**Recommendation**:
```
Add minimal monitoring:
- Sentry (error tracking) - Free tier: 5k errors/month
- Uptime monitoring (UptimeRobot) - Free: 50 monitors
- Application logs (structured JSON logging)
- FastAPI middleware for request logging

Week 6-7: Add basic health check endpoint
Week 7: Set up Sentry before launch
```

### 6. Database Backups 🚨 CRITICAL
**Current**: DigitalOcean managed PostgreSQL
**Check needed**: Are automated backups enabled?

**Recommendation**:
```
Verify:
- Daily automated backups (DigitalOcean provides this)
- Point-in-time recovery enabled
- Backup retention: 7 days minimum
- Test restore procedure before launch

Add to Week 7 checklist:
- [ ] Verify DB backups are working
- [ ] Document restore procedure
```

### 7. Secrets Management 🚨 CRITICAL
**Missing**: How are API keys stored?
**Problem**:
- Gemini API key
- Firecrawl API key
- G2 API key
- SendGrid API key
- Database credentials
- JWT secret

**Recommendation**:
```
Environment variables + .env file:
- Use python-dotenv for local dev
- Use DigitalOcean App Platform env vars for production
- NEVER commit .env to git (.gitignore it!)

Create .env.example:
GEMINI_API_KEY=your_key_here
FIRECRAWL_API_KEY=your_key_here
DATABASE_URL=postgresql://...
JWT_SECRET=random_secret_here
```

### 8. API Versioning 🟢 NICE TO HAVE
**Missing**: No versioning strategy
**Future problem**: Breaking changes will break clients

**Recommendation**:
```
Start with v1 prefix:
- /api/v1/customers
- /api/v1/reports
- /api/v1/frameworks

When breaking changes needed:
- Create /api/v2/...
- Keep v1 running for transition period
- Deprecate v1 after 6 months

(Not critical for Week 1-7, but plan for it)
```

### 9. Rate Limiting 🟢 NICE TO HAVE
**Missing**: No API rate limiting
**Future problem**: Abuse, DoS, API cost explosion

**Recommendation**:
```
Add FastAPI rate limiting:
- slowapi library
- Limit: 100 requests/minute per IP
- Limit: 1000 requests/day per API key

(Add in Week 5-6 when agents are running)
```

### 10. Caching Layer 🟢 NICE TO HAVE
**Missing**: No caching
**Future problem**: Slow API responses, high DB load

**Recommendation**:
```
Add Redis for caching:
- Cache framework templates (rarely change)
- Cache knowledge library items (rarely change)
- Cache competitor data (refresh daily)

Week 4-5: Add Redis if performance is slow
Cost: Free tier DigitalOcean Redis or self-hosted
```

---

## 🤔 ARCHITECTURE DECISIONS TO RECONSIDER

### Decision 1: Gemini API vs GPT-4 vs Claude

**Current**: Gemini API (Google)
**Alternatives**:
- OpenAI GPT-4 / GPT-4 Turbo
- Anthropic Claude 3.5 Sonnet / Opus

**Pros of Gemini**:
- ✅ Cheaper than GPT-4
- ✅ Good for long context (1M tokens)
- ✅ Gemini Flash is very fast
- ✅ Integrated with Google ecosystem

**Cons of Gemini**:
- ❌ Less proven for complex reasoning than GPT-4/Claude
- ❌ Smaller community/ecosystem
- ❌ Fewer examples/best practices

**Recommendation**:
```
KEEP Gemini for MVP (Week 1-7) because:
1. Already chosen, don't waste time switching
2. Cheaper = important for bootstrapped startup
3. Good enough for CI use case

BUT: Design agent layer to be LLM-agnostic
- Create abstraction: LLMProvider interface
- Gemini = default implementation
- Easy to swap to GPT-4/Claude later if needed

Week 3: When building agents, test with Gemini
Week 4-5: If quality is poor, consider GPT-4 for Strategy Agent only
```

### Decision 2: Single Server vs Serverless/Cloud

**Current**: DigitalOcean Droplet (single server)
**Alternatives**:
- Vercel (for frontend) + Railway/Render (for backend)
- AWS (ECS, Lambda, etc.)
- Full containerized (Kubernetes - overkill for MVP)

**Pros of Single Server**:
- ✅ Simple to manage
- ✅ Predictable costs ($12-20/month)
- ✅ Good for MVP with low traffic
- ✅ No vendor lock-in

**Cons of Single Server**:
- ❌ Single point of failure
- ❌ Manual scaling
- ❌ Downtime during deploys

**Recommendation**:
```
KEEP Single Server for MVP (Week 1-7) because:
1. Fast to set up
2. Low cost
3. Good enough for 1-5 customers

BUT: Plan for scaling:
- Use Docker (makes migration easier)
- Design stateless backend (horizontal scaling ready)
- Use managed DB (already planned)
- Use S3 for files (already recommended)

After launch (Month 2-3):
- Migrate to DigitalOcean App Platform (PaaS)
- Or Render.com (simple scaling)
- Cost: ~$30-50/month for small scale
```

### Decision 3: React SPA vs Next.js

**Current**: React 18 (SPA)
**Alternative**: Next.js (React framework with SSR)

**Pros of React SPA**:
- ✅ Simple to deploy (static files)
- ✅ Fast to develop
- ✅ Good for admin dashboard (doesn't need SEO)

**Cons of React SPA**:
- ❌ No SEO (but admin dashboard doesn't need it)
- ❌ Slower initial load
- ❌ No server-side rendering

**Recommendation**:
```
KEEP React SPA for Admin Dashboard because:
1. Admin dashboard doesn't need SEO
2. Simpler deployment
3. Faster to build (no Next.js learning curve)

CONSIDER Next.js for future marketing site:
- When you build stratist.com (landing page)
- SEO matters for customer acquisition
- But NOT for admin dashboard

Split architecture:
- stratist.com (Next.js) → Marketing site
- app.stratist.com (React SPA) → Admin dashboard
```

### Decision 4: WeasyPrint vs Alternative PDF Libraries

**Current**: WeasyPrint (HTML to PDF)
**Alternatives**:
- Puppeteer/Playwright (headless browser)
- pdfkit (programmatic PDF)
- ReportLab (Python PDF library)

**Pros of WeasyPrint**:
- ✅ HTML/CSS to PDF (reuse your HTML templates)
- ✅ Python-native
- ✅ Good for reports

**Cons of WeasyPrint**:
- ❌ CSS support is limited (not all modern CSS)
- ❌ Can be slow for complex PDFs
- ❌ Harder to debug layout issues

**Recommendation**:
```
START with WeasyPrint (Week 5) because:
1. Already chosen
2. Reuses HTML templates
3. Good enough for MVP

IF problems occur (Week 5-6):
- Fallback: Playwright (headless Chrome)
- More reliable CSS rendering
- Slightly slower but more accurate

Test both in Week 5, choose based on results
```

---

## ✅ REVISED TECH STACK (RECOMMENDED)

### Core Stack (Keep as-is)
- ✅ Python 3.11 + FastAPI
- ✅ PostgreSQL + SQLAlchemy
- ✅ React 18 + Tailwind CSS
- ✅ Gemini API (for now)
- ✅ Firecrawl + G2 API

### Add for Production Readiness
- 🆕 **Authentication**: FastAPI JWT + PyJWT + passlib
- 🆕 **File Storage**: DigitalOcean Spaces (S3-compatible)
- 🆕 **Containerization**: Docker + docker-compose
- 🆕 **Secrets**: python-dotenv + environment variables
- 🆕 **Monitoring**: Sentry (error tracking)
- 🆕 **CI/CD**: GitHub Actions (testing + deployment)
- 🆕 **Logging**: Structured JSON logs + log rotation

### Optional (Add Later if Needed)
- ⏳ Redis (caching) - if performance issues
- ⏳ Rate limiting (slowapi) - if abuse concerns
- ⏳ Celery (background tasks) - if cron jobs not enough

---

## 📅 WEEK-BY-WEEK INTEGRATION

### Week 1 (Foundation)
- [x] PostgreSQL setup (PRI-5)
- [ ] **ADD**: Authentication system (login/logout for admin)
- [ ] **ADD**: Environment variables (.env setup)
- [ ] **ADD**: Docker setup (Dockerfile + docker-compose.yml)

### Week 2 (Data Pipeline)
- [x] Firecrawl + G2 integration
- [ ] **ADD**: DigitalOcean Spaces setup (replace local file storage)

### Week 3 (Agent Development)
- [x] Gemini API integration
- [ ] **ADD**: LLM abstraction layer (swap LLMs easily)

### Week 5 (Report Generation)
- [x] HTML reports + PDF export
- [ ] **TEST**: WeasyPrint vs Playwright (choose one)

### Week 6 (Testing)
- [ ] **ADD**: Sentry error tracking
- [ ] **ADD**: Health check endpoints
- [ ] **ADD**: Uptime monitoring (UptimeRobot)

### Week 7 (Launch Prep)
- [ ] **ADD**: CI/CD pipeline (GitHub Actions)
- [ ] **VERIFY**: Database backups working
- [ ] **VERIFY**: Secrets management (no keys in code)
- [ ] **TEST**: Deployment process (dry run)

---

## 🎯 CRITICAL ADDITIONS FOR MULTI-CUSTOMER PLATFORM

### Must-Have (Add in Week 1-2):
1. ✅ Authentication system (FastAPI JWT)
2. ✅ Row-level security in DB (customer_id filtering)
3. ✅ Environment variables for secrets
4. ✅ Docker containerization
5. ✅ S3-compatible storage (DigitalOcean Spaces)

### Should-Have (Add in Week 6-7):
6. ✅ Error monitoring (Sentry)
7. ✅ CI/CD pipeline (GitHub Actions)
8. ✅ Automated backups verified
9. ✅ Health check endpoints
10. ✅ Structured logging

### Nice-to-Have (Post-launch):
11. ⏳ Redis caching
12. ⏳ Rate limiting
13. ⏳ API versioning
14. ⏳ Background job queue (Celery)

---

## 💰 COST ESTIMATE

### MVP (Weeks 1-7):
- DigitalOcean Droplet: $12/month (2GB RAM, 1 vCPU)
- PostgreSQL Managed DB: $15/month (1GB RAM)
- DigitalOcean Spaces: $5/month (250GB storage + CDN)
- Gemini API: ~$20/month (estimate for 1-5 customers)
- SendGrid: Free tier (100 emails/day)
- Sentry: Free tier (5k errors/month)
- GitHub Actions: Free (public repo)
- **Total: ~$52/month**

### Post-Launch (10-20 customers):
- DigitalOcean App Platform: $30/month (auto-scaling)
- PostgreSQL: $30/month (upgraded)
- Spaces: $10/month
- Gemini API: ~$100/month
- SendGrid: $20/month (paid tier)
- **Total: ~$190/month**

---

## 🚨 ACTION ITEMS

### Immediate (Before Starting PRI-5):
- [ ] Add authentication system to PRI-5 database schema
- [ ] Create .env.example file with all required secrets
- [ ] Set up Docker (Dockerfile + docker-compose.yml)
- [ ] Create DigitalOcean Spaces bucket for file storage

### Week 1-2:
- [ ] Implement FastAPI JWT authentication
- [ ] Add user/customer tables to schema
- [ ] Test multi-tenant data isolation

### Week 6:
- [ ] Set up Sentry error tracking
- [ ] Create health check endpoint
- [ ] Verify database backups

### Week 7 (Pre-launch):
- [ ] Set up GitHub Actions CI/CD
- [ ] Test full deployment pipeline
- [ ] Security audit (secrets, auth, data isolation)
- [ ] Load testing (can it handle 5 customers?)

---

## ❓ QUESTIONS FOR YOU

Before finalizing, please confirm:

1. **Authentication**: Do you want admin-only login (Week 1) or customer logins too (later)?
2. **LLM Choice**: Stick with Gemini or test GPT-4 in parallel?
3. **Deployment**: Comfortable with Docker or prefer manual deployment initially?
4. **Budget**: $50/month for infrastructure is acceptable?
5. **File Storage**: Okay to use DigitalOcean Spaces instead of local filesystem?

---

**Last Updated**: February 1, 2026
**Status**: Awaiting approval on additions
**Next**: Update PRI-5 schema to include auth tables
