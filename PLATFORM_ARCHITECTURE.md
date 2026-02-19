# Stratist Platform Architecture

**Date**: February 1, 2026
**Status**: Platform-Agnostic Design Complete ✅

---

## 🎯 Core Principle: Product, Not Custom Solution

**Stratist is a PRODUCT** - a multi-customer competitive intelligence platform that works for ANY SaaS company in ANY industry.

- ✅ ANY customer (HighRadius, Salesforce, Rippling, etc.)
- ✅ ANY 5 competitors per customer
- ✅ ANY industry (fintech, martech, hrtech, etc.)
- ✅ Multi-tenant architecture
- ✅ Unlimited scalability

**HighRadius** = First production customer (proof of concept), NOT the only customer.

---

## 📐 Architecture Approach: Hybrid (Option 3)

### Foundation/Architecture Issues → Fully Platform-Agnostic

These 10 issues build GENERIC capabilities that work for any customer:

1. **PRI-8**: Knowledge Library - works for any industry
2. **PRI-10**: Firecrawl API - scrapes any competitor
3. **PRI-11**: G2 API - fetches data for any product
4. **PRI-12**: Data normalization - handles any format
5. **PRI-18**: Product announcements - any company's blog
6. **PRI-19**: Multi-customer database schema (TRUE multi-tenant)
7. **PRI-21**: Industry-agnostic knowledge library
8. **PRI-30**: Framework templates with variables (not hardcoded)
9. **PRI-41**: Customer Context Manager (unlimited customers)
10. **PRI-42**: Parameterized agent prompts (zero hardcoding)

**Key Feature**: NO hardcoded company names in code or schemas.

### Validation/Testing Issues → Use HighRadius as POC

These 6 issues validate the platform using real customer data:

1. **PRI-14**: Test scraping pipeline (BlackLine from HighRadius competitors)
2. **PRI-15**: Test with 2nd competitor (FloQast)
3. **PRI-28**: Generate first insights (HighRadius vs BlackLine - 1x1 test)
4. **PRI-35**: Test strategy agent (HighRadius POC)
5. **PRI-40**: FULL VALIDATION (HighRadius + all 5 competitors)
6. **PRI-52**: LAUNCH first customer report (validates platform ready to scale)

**Key Feature**: Explicitly framed as "validation" and "proof-of-concept" tests.

---

## 🗄️ Multi-Customer Database Design

### Schema Architecture

```sql
-- SHARED company data (no duplication)
CREATE TABLE companies (
  id UUID PRIMARY KEY,
  name VARCHAR(200) UNIQUE,  -- BlackLine, Versapay, etc.
  website VARCHAR(500),
  industry VARCHAR(100)
);

-- CUSTOMERS using the platform
CREATE TABLE customers (
  id UUID PRIMARY KEY,
  name VARCHAR(200),  -- HighRadius, Salesforce, etc.
  website VARCHAR(500),
  industry VARCHAR(100)
);

-- FLEXIBLE competitor mapping
CREATE TABLE customer_competitors (
  customer_id UUID REFERENCES customers(id),
  competitor_company_id UUID REFERENCES companies(id),
  UNIQUE(customer_id, competitor_company_id)
);
```

### Why This Works

**Example 1: HighRadius**
- Customer: HighRadius
- Competitors: BlackLine, Versapay, Billtrust, Tesorio, FloQast
- Industry: Fintech

**Example 2: Salesforce**
- Customer: Salesforce
- Competitors: HubSpot, Microsoft, Zoho, Pipedrive, Freshworks
- Industry: CRM

**Shared Data**: If both customers analyze Microsoft, data is scraped once and shared.

---

## 🤖 Parameterized AI Agents

### Wrong Approach (❌)

```python
# Hardcoded - only works for HighRadius
prompt = "Analyze HighRadius's pricing vs BlackLine and Versapay"
```

### Correct Approach (✅)

```python
# Parameterized - works for ANY customer
customer = get_customer(customer_id)
competitors = get_customer_competitors(customer_id)

prompt = f"Analyze {customer.name}'s pricing vs {', '.join([c.name for c in competitors])}"
```

### Framework Templates

All frameworks use variables:

```sql
INSERT INTO frameworks (name, prompt_template, variables) VALUES
('Porter Five Forces',
 'Analyze {customer_name} using Porter''s Five Forces. Competitors: {competitor_list}',
 ARRAY['customer_name', 'competitor_list', 'industry']
);
```

**Result**: One template → Unlimited customers

---

## 🧪 Validation Strategy

### Phase 1: 1x1 Test (PRI-28)
- 1 customer (HighRadius)
- 1 competitor (BlackLine)
- Validates: Data pipeline + agents work

### Phase 2: 1x5 Test (PRI-40)
- 1 customer (HighRadius)
- 5 competitors (BlackLine, Versapay, Billtrust, Tesorio, FloQast)
- Validates: Full platform works

### Phase 3: Launch (PRI-52)
- Deliver report to HighRadius
- Validate quality matches consultant standard
- Platform proven - ready for customer #2

### Phase 4: Scale (After Launch)
- Customer #2: e.g., Salesforce analyzing CRM competitors
- NO code changes needed
- Just configure in admin panel → generate report
- Proves we built a PRODUCT

---

## 📋 Platform Readiness Checklist

Before marking PRI-52 complete, verify:

- [ ] Database uses multi-customer schema (not HighRadius-specific)
- [ ] All agents load data from database (no hardcoded companies)
- [ ] Admin panel can manage multiple customers
- [ ] Framework templates use variables
- [ ] Knowledge library is 60% industry-agnostic, 30% industry-tagged
- [ ] Can add customer #2 and generate report WITHOUT code changes

---

## 🔄 Customer Onboarding Flow (Post-Launch)

1. **Admin adds new customer**
   - Name, website, industry
   - Stored in `customers` table

2. **Admin selects 5 competitors**
   - Choose from master `companies` list
   - OR add new company to master list
   - Creates entries in `customer_competitors` table

3. **Admin sets customer context**
   - Positioning statement
   - Target segment
   - Strategic priorities

4. **Platform generates report**
   - Scrapes competitor data (if not already in DB)
   - Loads customer + competitor context
   - Runs all agents with parameterized prompts
   - Generates HTML + PDF report
   - Delivers via email

**Time to onboard new customer**: ~1 hour (not weeks of custom dev!)

---

## 💡 Key Insights

### What Makes This a Product?

1. **Multi-Tenant Architecture**: Shared infrastructure, customer-specific data
2. **Parameterized Everything**: No hardcoded values anywhere
3. **Industry-Agnostic Frameworks**: Work for fintech, martech, hrtech, any vertical
4. **Scalable Knowledge Base**: Generic + industry-tagged content
5. **Configuration Over Coding**: New customers added via admin, not dev work

### What Role Does HighRadius Play?

- **First Customer**: Validates the platform works end-to-end
- **Proof of Concept**: Real data, real insights, real deliverable
- **Template**: Shows what all future customers will receive
- **NOT the Focus**: Just one of unlimited customers

### After HighRadius Launch

Customer #2, #3, #4... should work **WITHOUT touching code**:
- Same codebase
- Same agents
- Same frameworks
- Different data (loaded from database)
- Different competitors (configured in admin)

**That's what makes it a PRODUCT.**

---

## 🎯 Success Metrics

### Platform Launch (March 20, 2026)
- ✅ HighRadius report delivered
- ✅ Quality validated
- ✅ Multi-customer architecture proven
- ✅ Ready to scale

### Post-Launch (Months 1-3)
- ✅ Onboard 2-3 more customers
- ✅ Different industries (prove industry-agnostic)
- ✅ No code changes needed
- ✅ Customer acquisition validates PMF

---

## 📚 Related Documentation

- **START_HERE.md**: Sprint onboarding and next steps
- **PRD.md**: Product requirements and vision
- **risks.md**: Risk tracking and mitigation
- **LINEAR_API_GUIDE_FOR_AI.md**: For AI assistants working with Linear

---

**Last Updated**: February 1, 2026
**Architecture Status**: ✅ Platform-agnostic design complete
**Next**: Build it! (Start with PRI-5)
