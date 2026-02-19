# Stratist - Complete Cost Analysis

**Date**: February 1, 2026
**Scope**: Infrastructure, APIs, and operational costs (excluding labor)
**Currency**: USD

---

## Table of Contents

1. [Development Phase (Week 1-7)](#development-phase)
2. [Launch Phase (Month 1)](#launch-phase)
3. [Growth Phase (Months 2-6)](#growth-phase)
4. [Scale Phase (6+ months)](#scale-phase)
5. [Cost Breakdown by Category](#cost-breakdown)
6. [Cost Optimization Tips](#cost-optimization)

---

## Development Phase (Week 1-7)

**Target**: MVP for HighRadius (first customer)
**Timeline**: 7 weeks (Feb 1 - March 20, 2026)

### Infrastructure

| Service | Tier | Cost/Month | Notes |
| --- | --- | --- | --- |
| **DigitalOcean Droplet** | Basic (2GB RAM, 1 vCPU) | $12 | Single server for MVP |
| **PostgreSQL** | Managed DB (1GB RAM) | $15 | Automated backups, HA |
| **DigitalOcean Spaces** | 250GB storage + CDN | $5 | S3-compatible object storage |
| **Domain Name** | .com domain | $12/year | stratist.com (~$1/month) |
| **SSL Certificate** | Let's Encrypt | $0 | Free |
| **Total Infrastructure** |  | **$33/month** |  |

### AI & Data Collection APIs

| Service | Usage (Week 1-7) | Cost | Notes |
| --- | --- | --- | --- |
| **Gemini API** | ~500 API calls | $15 | Testing agents, framework iterations |
| **Firecrawl** | ~50 website scrapes | $10 | 5 competitors × 3 pages × 3 retries |
| **G2 API/Scraping** | ~5 companies | $0 | Free tier or manual scraping |
| **SendGrid** | <100 emails | $0 | Free tier (100 emails/day) |
| **Total APIs** |  | **$25** | One-time during development |

### Development Tools

| Service | Tier | Cost | Notes |
| --- | --- | --- | --- |
| **GitHub** | Free tier | $0 | Code hosting, Actions (2000 min/month free) |
| **Sentry** | Free tier | $0 | 5,000 errors/month |
| **UptimeRobot** | Free tier | $0 | 50 monitors |
| **Postman/Insomnia** | Free | $0 | API testing |
| **VS Code** | Free | $0 | Editor |
| **Total Tools** |  | **$0** | All free tiers |

### **Development Phase Total**

```
Infrastructure: $33/month × 2 months = $66
APIs (one-time):                      = $25
Tools:                                = $0
────────────────────────────────────────────
TOTAL (7 weeks):                      = $91
```

**Per Week**: ~$13/week

---

## Launch Phase (Month 1 Post-Launch)

**Target**: HighRadius report delivered, platform live
**Timeline**: March 21 - April 20, 2026

### Infrastructure (Same as Dev)

| Service | Tier | Cost/Month |
| --- | --- | --- |
| DigitalOcean Droplet | Basic | $12 |
| PostgreSQL | Managed DB | $15 |
| Spaces | 250GB + CDN | $5 |
| Domain | Annual | $1 |
| **Total** |  | **$33** |

### Production API Usage (1 Customer)

| Service | Usage/Month | Cost | Calculation |
| --- | --- | --- | --- |
| **Gemini API** | ~200 calls | $20 | 1 report/month + weekly refreshes |
|  |  |  | - Report: 4 agents × 5 competitors = 20 calls |
|  |  |  | - Weekly refresh: 20 calls × 4 weeks = 80 calls |
|  |  |  | - Testing/iterations: 100 calls |
|  |  |  | Total: ~200 calls @ $0.10/call = $20 |
| **Firecrawl** | ~60 scrapes | $15 | 5 competitors × 3 pages × 4 weeks |
| **G2 API** | 5 companies | $0 | Manual or free tier |
| **SendGrid** | ~50 emails | $0 | Free tier sufficient |
| **Total APIs** |  | **$35** |  |

### **Month 1 Post-Launch Total**

```
Infrastructure:  $33
APIs:            $35
────────────────────
TOTAL:           $68/month
```

---

## Growth Phase (Months 2-6)

**Target**: 5-10 customers onboarded
**Assumptions**:
- 5 customers by Month 3
- 10 customers by Month 6
- 1 report/customer/month
- Weekly data refreshes

### Infrastructure Scaling

| Service | Month 2-3 (5 customers) | Month 4-6 (10 customers) |
| --- | --- | --- |
| **Droplet** | Upgrade to 4GB RAM, 2 vCPU | Upgrade to 8GB RAM, 4 vCPU |
| Cost | $24/month | $48/month |
| **PostgreSQL** | Upgrade to 2GB RAM | Upgrade to 4GB RAM |
| Cost | $30/month | $60/month |
| **Spaces** | 500GB storage | 1TB storage |
| Cost | $10/month | $20/month |
| **Domain** | Same | Same |
| Cost | $1/month | $1/month |
| **Total Infrastructure** | **$65/month** | **$129/month** |

### API Costs Scaling

**5 Customers (Month 2-3)**:
```
Gemini API:
  - 5 customers × 200 calls/month = 1,000 calls
  - Cost: $100/month

Firecrawl:
  - 5 customers × 60 scrapes/month = 300 scrapes
  - Cost: $60/month

SendGrid:
  - Still free tier (<100 emails/day)
  - Cost: $0

Total APIs: $160/month
```

**10 Customers (Month 4-6)**:
```
Gemini API:
  - 10 customers × 200 calls/month = 2,000 calls
  - Cost: $200/month

Firecrawl:
  - 10 customers × 60 scrapes/month = 600 scrapes
  - Cost: $120/month

SendGrid:
  - Upgrade to paid tier (~500 emails/month)
  - Cost: $20/month

Total APIs: $340/month
```

### **Growth Phase Monthly Costs**

| Customers | Infrastructure | APIs | Total/Month | Total/Customer |
| --- | --- | --- | --- | --- |
| **5** | $65 | $160 | **$225** | $45 |
| **10** | $129 | $340 | **$469** | $47 |

---

## Scale Phase (6+ months, 20-50 customers)

**Target**: 20 customers by Month 9, 50 by Month 12

### Infrastructure (Multi-Server Setup)

| Service | 20 Customers | 50 Customers |
| --- | --- | --- |
| **App Servers** | 2× 8GB droplets | 3× 16GB droplets |
| Cost | $96/month | $192/month |
| **Load Balancer** | DigitalOcean LB | DigitalOcean LB |
| Cost | $12/month | $12/month |
| **PostgreSQL** | 8GB managed DB | 16GB managed DB |
| Cost | $120/month | $240/month |
| **Spaces** | 2TB storage | 5TB storage |
| Cost | $40/month | $100/month |
| **Redis** | 1GB cache | 2GB cache |
| Cost | $15/month | $30/month |
| **Monitoring** | Sentry paid tier | Sentry paid tier |
| Cost | $26/month (10k errors) | $26/month |
| **Total Infrastructure** | **$309/month** | **$600/month** |

### API Costs (Scale Phase)

**20 Customers**:
```
Gemini API:
  - 20 × 200 calls/month = 4,000 calls
  - Cost: $400/month

Firecrawl:
  - 20 × 60 scrapes = 1,200 scrapes
  - Negotiate volume discount: $200/month

SendGrid:
  - ~1,000 emails/month
  - Cost: $40/month

Total APIs: $640/month
```

**50 Customers**:
```
Gemini API:
  - 50 × 200 calls/month = 10,000 calls
  - Negotiate volume discount: $800/month

Firecrawl:
  - 50 × 60 scrapes = 3,000 scrapes
  - Volume pricing: $400/month

SendGrid:
  - ~2,500 emails/month
  - Cost: $80/month

Total APIs: $1,280/month
```

### **Scale Phase Monthly Costs**

| Customers | Infrastructure | APIs | Total/Month | Total/Customer |
| --- | --- | --- | --- | --- |
| **20** | $309 | $640 | **$949** | $47 |
| **50** | $600 | $1,280 | **$1,880** | $38 |

**Note**: Cost per customer decreases with scale due to:
- Infrastructure shared across customers
- API volume discounts
- Better resource utilization

---

## Cost Breakdown by Category

### Summary Table (All Phases)

| Phase | Timeline | Customers | Monthly Cost | Cumulative Cost |
| --- | --- | --- | --- | --- |
| **Development** | Week 1-7 | 0 | $33 + $25 one-time | **$91** |
| **Launch** | Month 1 | 1 | $68 | $91 + $68 = **$159** |
| **Early Growth** | Month 2-3 | 5 | $225 | $159 + ($225 × 2) = **$609** |
| **Growth** | Month 4-6 | 10 | $469 | $609 + ($469 × 3) = **$2,016** |
| **Scale** | Month 7-9 | 20 | $949 | $2,016 + ($949 × 3) = **$4,863** |
| **Mature** | Month 10-12 | 50 | $1,880 | $4,863 + ($1,880 × 3) = **$10,503** |

### **First Year Total: \~$10,500**

### Cost Per Customer Analysis

| Customer Count | Monthly Cost | Cost/Customer | Annual Run Rate |
| --- | --- | --- | --- |
| 1 | $68 | $68 | $816 |
| 5 | $225 | $45 | $2,700 |
| 10 | $469 | $47 | $5,628 |
| 20 | $949 | $47 | $11,388 |
| 50 | $1,880 | $38 | $22,560 |

**Key Insight**: Cost per customer **decreases** with scale (from $68 → $38)

---

## Cost Breakdown by Service Category

### Infrastructure (Compute, Storage, Database)

| Phase | Monthly | % of Total |
| --- | --- | --- |
| Development | $33 | 49% |
| Launch | $33 | 49% |
| 5 customers | $65 | 29% |
| 10 customers | $129 | 27% |
| 20 customers | $309 | 33% |
| 50 customers | $600 | 32% |

### APIs (Gemini, Firecrawl, SendGrid)

| Phase | Monthly | % of Total |
| --- | --- | --- |
| Development | $25 (one-time) | 27% |
| Launch | $35 | 51% |
| 5 customers | $160 | 71% |
| 10 customers | $340 | 73% |
| 20 customers | $640 | 67% |
| 50 customers | $1,280 | 68% |

**Key Insight**: APIs are the dominant cost (60-70% at scale)

---

## Pricing Strategy (Revenue Comparison)

To understand if these costs are sustainable, let's compare to potential pricing:

### Option 1: Conservative Pricing ($500/month/customer)

| Customers | Monthly Revenue | Monthly Cost | Profit Margin | Annual Profit |
| --- | --- | --- | --- | --- |
| 1 | $500 | $68 | $432 (86%) | $5,184 |
| 5 | $2,500 | $225 | $2,275 (91%) | $27,300 |
| 10 | $5,000 | $469 | $4,531 (91%) | $54,372 |
| 20 | $10,000 | $949 | $9,051 (91%) | $108,612 |
| 50 | $25,000 | $1,880 | $23,120 (92%) | $277,440 |

### Option 2: Competitive Pricing ($1,500/month/customer)

| Customers | Monthly Revenue | Monthly Cost | Profit Margin | Annual Profit |
| --- | --- | --- | --- | --- |
| 1 | $1,500 | $68 | $1,432 (95%) | $17,184 |
| 5 | $7,500 | $225 | $7,275 (97%) | $87,300 |
| 10 | $15,000 | $469 | $14,531 (97%) | $174,372 |
| 20 | $30,000 | $949 | $29,051 (97%) | $348,612 |
| 50 | $75,000 | $1,880 | $73,120 (97%) | $877,440 |

### Option 3: Premium Pricing ($3,000/month/customer)

| Customers | Monthly Revenue | Monthly Cost | Profit Margin | Annual Profit |
| --- | --- | --- | --- | --- |
| 1 | $3,000 | $68 | $2,932 (98%) | $35,184 |
| 5 | $15,000 | $225 | $14,775 (99%) | $177,300 |
| 10 | $30,000 | $469 | $29,531 (98%) | $354,372 |
| 20 | $60,000 | $949 | $59,051 (98%) | $708,612 |
| 50 | $150,000 | $1,880 | $148,120 (99%) | $1,777,440 |

**Competitive Comparison**:
- Klue: $2,000-5,000/month
- Kompyte: $1,500-3,000/month
- Crayon: $3,000+/month

**Stratist Target**: $1,500-2,500/month (competitive with better AI)

---

## Cost Optimization Strategies

### 1. API Cost Reduction

**Problem**: APIs = 70% of costs at scale

**Solutions**:
- **Caching**: Cache Gemini responses for 24 hours (reduce calls by 50%)
  - Savings: $200/month at 20 customers, $640/month at 50 customers
- **Batch Processing**: Combine multiple analyses into single API calls
  - Savings: 20-30% reduction in API costs
- **Gemini Flash**: Use cheaper model for non-critical tasks
  - Gemini Pro: $0.10/call
  - Gemini Flash: $0.05/call (50% cheaper)
  - Savings: $100/month at 20 customers

**Total Potential Savings**: $300-400/month at scale

### 2. Infrastructure Optimization

**Problem**: Over-provisioning during low usage

**Solutions**:
- **Auto-scaling**: Scale down servers during off-hours
  - Savings: 20-30% on compute costs
- **Database Optimization**:
  - Use connection pooling (already planned)
  - Read replicas only when needed
  - Savings: Delay upgrade by 6 months ($30/month saved)
- **CDN Caching**: Reduce S3 bandwidth costs
  - Already using DigitalOcean Spaces CDN
  - Minimal additional cost

**Total Potential Savings**: $50-100/month

### 3. Smart Scheduling

**Data Refresh Strategy**:
- Weekly refreshes (not daily) unless customer pays premium
- Off-peak scraping (night-time) for rate limit efficiency
- Batch scraping (all customers at once) for efficiency

**Savings**: 30% reduction in Firecrawl costs = $60/month at 20 customers

---

## Risk Mitigation: Cost Overruns

### Potential Cost Increases

| Risk | Impact | Mitigation |
| --- | --- | --- |
| **Gemini API price increase** | +20-50% | Cache aggressively, evaluate GPT-4/Claude alternatives |
| **Firecrawl rate limits** | Need paid tier | Implement own scraper as backup |
| **Database growth** | Storage costs 2x | Implement data retention policy (90 days for scraped data) |
| **Traffic spike** | Compute costs 2x | Set up auto-scaling limits, monitor usage |
| **G2 requires paid API** | +$200/month | Build scraper alternative or manual fallback |

### Budget Buffer Recommendations

- **Development**: Budget $150 (actual ~$91) - 65% buffer
- **Month 1-3**: Budget $300/month (actual ~$225) - 33% buffer
- **Month 4-6**: Budget $600/month (actual ~$469) - 28% buffer
- **Month 7+**: Budget 20% above projected costs

---

## Alternative Cost Scenarios

### Scenario 1: Bootstrapped (Minimal Spend)

**Changes**:
- Self-hosted PostgreSQL (not managed) → Save $15/month
- Manual G2 scraping → Save $0 (already free)
- Use Gemini Flash only → Save 50% on Gemini costs
- No monitoring (Sentry free tier) → Save $0

**Savings**: $15 + 50% Gemini = $25-150/month depending on scale

**Trade-offs**: More manual work, slower database, higher maintenance

### Scenario 2: Premium (Best Performance)

**Changes**:
- Use GPT-4 instead of Gemini → +100% AI costs
- Dedicated servers (not shared) → +50% infrastructure
- Premium Firecrawl tier → +$100/month
- Full monitoring suite (Datadog) → +$100/month

**Increased Cost**: +$300-500/month at scale

**Benefits**: Better AI quality, faster performance, better observability

---

## Break-Even Analysis

### Assumptions
- Average customer pays: $1,500/month
- Customer acquisition cost (CAC): $500 (marketing, sales - excluded from this analysis)
- Monthly operational cost: As per tables above

### Break-Even Points

| Phase | Customers | Monthly Cost | Revenue Needed | Customers to Break-Even |
| --- | --- | --- | --- | --- |
| Launch | 1 | $68 | $68 | **1 customer** ✅ |
| Growth (5) | 5 | $225 | $225 | **1 customer** ✅ |
| Growth (10) | 10 | $469 | $469 | **1 customer** ✅ |
| Scale (20) | 20 | $949 | $949 | **1 customer** ✅ |
| Scale (50) | 50 | $1,880 | $1,880 | **2 customers** ✅ |

**Key Finding**: Even at 50 customers, you only need 2 paying customers to cover infrastructure costs!

### Profitability Timeline

If you charge $1,500/month and acquire customers gradually:

| Month | Customers | Revenue | Costs | Profit |
| --- | --- | --- | --- | --- |
| 1 | 1 (HighRadius) | $1,500 | $68 | +$1,432 |
| 2 | 2 | $3,000 | $225 | +$2,775 |
| 3 | 3 | $4,500 | $225 | +$4,275 |
| 4 | 5 | $7,500 | $225 | +$7,275 |
| 6 | 8 | $12,000 | $469 | +$11,531 |
| 9 | 15 | $22,500 | $949 | +$21,551 |
| 12 | 25 | $37,500 | $1,880 | +$35,620 |

**Cumulative Profit (Year 1)**: ~$180,000+ (excluding labor)

---

## Final Cost Summary

### Development to Launch (7 weeks)
```
Total Cost: $91
```

### Year 1 Operating Costs (Cumulative)
```
Months 1-3:   $609
Months 4-6:   $1,407 (additional)
Months 7-9:   $2,847 (additional)
Months 10-12: $5,640 (additional)
───────────────────────────────
YEAR 1 TOTAL: ~$10,500
```

### Key Metrics

| Metric | Value |
| --- | --- |
| **Initial Investment** | $91 (7 weeks) |
| **Monthly at 1 customer** | $68 |
| **Monthly at 10 customers** | $469 |
| **Monthly at 50 customers** | $1,880 |
| **Cost per customer (at scale)** | $38/month |
| **Year 1 total costs** | ~$10,500 |

### ROI Analysis

**If you reach 20 customers by Month 9**:
```
Revenue (20 × $1,500 × 9 months):  $270,000
Costs (cumulative):                 $4,863
Gross Profit:                       $265,137
Margin:                             98%
```

**Extremely capital-efficient SaaS business!**

---

## Recommendations

### For Bootstrapped Startup (Your Situation)

1. **Start Lean**:
  - Use all free tiers during development
  - Budget $100 for Week 1-7

2. **Month 1-3** (1-5 customers):
  - Budget $300/month (includes buffer)
  - Focus on proving value with HighRadius

3. **Month 4-6** (5-10 customers):
  - Budget $600/month
  - Negotiate annual contracts with customers for predictable revenue

4. **Reinvest Profits**:
  - First $10K revenue → Infrastructure upgrades
  - Next $20K → Marketing to acquire more customers
  - Costs stay <5% of revenue at scale

### Biggest Cost Drivers to Watch

1. **Gemini API** (40-50% of total costs)
  - Implement caching early
  - Monitor usage per customer
  - Consider Gemini Flash for non-critical tasks

2. **Firecrawl** (20-30% of total costs)
  - Batch scraping to reduce calls
  - Consider building own scraper if costs exceed $500/month

3. **Infrastructure** (30% of costs)
  - Don't over-provision early
  - Upgrade only when necessary
  - Monitor resource utilization

---

**Last Updated**: February 1, 2026
**Status**: Comprehensive cost analysis complete
**Confidence Level**: High (based on current API pricing)

**Next Steps**:
1. Set up budget tracking spreadsheet
2. Monitor actual costs weekly during development
3. Re-evaluate after first customer
