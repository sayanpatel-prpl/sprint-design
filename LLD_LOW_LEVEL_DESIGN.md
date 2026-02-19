# Stratist - Low-Level Design (LLD)

**Document Version**: 1.0
**Date**: February 1, 2026
**Status**: Draft for Implementation
**Product**: Stratist - Multi-Customer Competitive Intelligence Platform

---

## Table of Contents

1. [Database Design](#1-database-design)
2. [API Specifications](#2-api-specifications)
3. [Class Diagrams](#3-class-diagrams)
4. [Sequence Diagrams](#4-sequence-diagrams)
5. [AI Agent Design](#5-ai-agent-design)
6. [Authentication & Security](#6-authentication--security)
7. [Error Handling](#7-error-handling)
8. [Code Standards](#8-code-standards)

---

## 1. Database Design

### 1.1 Complete Schema (PostgreSQL)

#### Users & Authentication

```sql
-- Users table (admin users, future customer users)
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  full_name VARCHAR(255),
  role VARCHAR(50) NOT NULL DEFAULT 'admin', -- 'admin', 'customer_user'
  customer_id UUID REFERENCES customers(id),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  last_login TIMESTAMP,
  CONSTRAINT valid_role CHECK (role IN ('admin', 'customer_user'))
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_customer ON users(customer_id);
CREATE INDEX idx_users_role ON users(role);

-- Sessions table
CREATE TABLE user_sessions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  token_hash VARCHAR(255) NOT NULL,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  ip_address VARCHAR(45),
  user_agent TEXT
);

CREATE INDEX idx_sessions_user ON user_sessions(user_id);
CREATE INDEX idx_sessions_token ON user_sessions(token_hash);
CREATE INDEX idx_sessions_expires ON user_sessions(expires_at);

-- API keys for programmatic access
CREATE TABLE api_keys (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID REFERENCES customers(id) ON DELETE CASCADE,
  key_hash VARCHAR(255) NOT NULL UNIQUE,
  name VARCHAR(255),
  last_used TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW(),
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT true
);

CREATE INDEX idx_api_keys_customer ON api_keys(customer_id);
CREATE INDEX idx_api_keys_hash ON api_keys(key_hash);
```

#### Multi-Customer Core Schema

```sql
-- Master company list (shared across customers)
CREATE TABLE companies (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(200) UNIQUE NOT NULL,
  website VARCHAR(500),
  industry VARCHAR(100),
  headquarters VARCHAR(200),
  employee_count INT,
  founded_year INT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_companies_name ON companies(name);
CREATE INDEX idx_companies_industry ON companies(industry);

-- Customers (companies using Stratist)
CREATE TABLE customers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(200) NOT NULL,
  website VARCHAR(500),
  industry VARCHAR(100),
  arr_range VARCHAR(50),
  employee_count INT,
  headquarters VARCHAR(200),
  positioning_statement TEXT,
  target_segment VARCHAR(500),
  key_differentiators TEXT[],
  strategic_priorities TEXT[],
  onboarded_at TIMESTAMP DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

CREATE INDEX idx_customers_name ON customers(name);
CREATE INDEX idx_customers_industry ON customers(industry);

-- Customer-competitor mapping
CREATE TABLE customer_competitors (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID REFERENCES customers(id) ON DELETE CASCADE,
  competitor_company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  added_at TIMESTAMP DEFAULT NOW(),
  notes TEXT,
  UNIQUE(customer_id, competitor_company_id),
  CONSTRAINT max_5_competitors CHECK (
    (SELECT COUNT(*) FROM customer_competitors
     WHERE customer_id = customer_competitors.customer_id) <= 5
  )
);

CREATE INDEX idx_cust_comp_customer ON customer_competitors(customer_id);
CREATE INDEX idx_cust_comp_company ON customer_competitors(competitor_company_id);
```

#### Data Collection Tables

```sql
-- Scraped website data
CREATE TABLE scraped_data (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  source VARCHAR(100) NOT NULL,
  page_type VARCHAR(100),
  url VARCHAR(1000),
  content TEXT,
  metadata JSONB,
  scraped_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_scraped_company ON scraped_data(company_id);
CREATE INDEX idx_scraped_source ON scraped_data(source);
CREATE INDEX idx_scraped_date ON scraped_data(scraped_at);
CREATE INDEX idx_scraped_metadata ON scraped_data USING GIN (metadata);

-- G2 reviews
CREATE TABLE g2_reviews (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  overall_rating DECIMAL(2,1),
  num_reviews INT,
  review_text TEXT[],
  pros TEXT[],
  cons TEXT[],
  reviewer_company_size VARCHAR(100)[],
  scraped_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_reviews_company ON g2_reviews(company_id);

-- Product announcements
CREATE TABLE product_announcements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  title VARCHAR(500),
  url VARCHAR(1000),
  published_date DATE,
  content TEXT,
  category VARCHAR(100),
  scraped_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_announcements_company ON product_announcements(company_id);
CREATE INDEX idx_announcements_date ON product_announcements(published_date);

-- Normalized data
CREATE TABLE normalized_pricing (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  plan_name VARCHAR(200),
  price_monthly DECIMAL(10,2),
  price_annual DECIMAL(10,2),
  features TEXT[],
  target_segment VARCHAR(100),
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_pricing_company ON normalized_pricing(company_id);

CREATE TABLE normalized_features (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  feature_name VARCHAR(500),
  category VARCHAR(100),
  description TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_features_company ON normalized_features(company_id);
CREATE INDEX idx_features_category ON normalized_features(category);
```

#### Knowledge & Frameworks

```sql
-- Consulting frameworks (editable via admin)
CREATE TABLE frameworks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(200) NOT NULL,
  description TEXT,
  prompt_template TEXT NOT NULL,
  variables VARCHAR[] NOT NULL,
  industry_agnostic BOOLEAN DEFAULT true,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  version INT DEFAULT 1
);

CREATE INDEX idx_frameworks_name ON frameworks(name);
CREATE INDEX idx_frameworks_active ON frameworks(is_active);

-- Knowledge library
CREATE TABLE knowledge_library (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID REFERENCES customers(id),
  type VARCHAR(50) NOT NULL,
  title VARCHAR(500),
  content TEXT,
  source_url VARCHAR(1000),
  industry_tags VARCHAR[],
  category VARCHAR(100),
  file_path VARCHAR(500),
  relevance_score INT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  CONSTRAINT valid_type CHECK (type IN ('url', 'text', 'pdf'))
);

CREATE INDEX idx_knowledge_customer ON knowledge_library(customer_id);
CREATE INDEX idx_knowledge_type ON knowledge_library(type);
CREATE INDEX idx_knowledge_industry ON knowledge_library USING GIN (industry_tags);
CREATE INDEX idx_knowledge_category ON knowledge_library(category);
```

#### AI Agent Outputs & Reports

```sql
-- Customer-specific analyses
CREATE TABLE customer_analyses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID REFERENCES customers(id) ON DELETE CASCADE,
  analysis_type VARCHAR(100) NOT NULL,
  agent_name VARCHAR(100),
  content TEXT NOT NULL,
  metadata JSONB,
  generated_at TIMESTAMP DEFAULT NOW(),
  approved_by UUID REFERENCES users(id),
  approved_at TIMESTAMP,
  CONSTRAINT valid_analysis_type CHECK (analysis_type IN ('pricing', 'product', 'review', 'strategy'))
);

CREATE INDEX idx_analyses_customer ON customer_analyses(customer_id);
CREATE INDEX idx_analyses_type ON customer_analyses(analysis_type);
CREATE INDEX idx_analyses_date ON customer_analyses(generated_at);
CREATE INDEX idx_analyses_metadata ON customer_analyses USING GIN (metadata);

-- Enable row-level security
ALTER TABLE customer_analyses ENABLE ROW LEVEL SECURITY;

CREATE POLICY customer_isolation_analyses ON customer_analyses
  USING (customer_id = current_setting('app.current_customer_id', true)::UUID);

CREATE POLICY admin_all_access_analyses ON customer_analyses
  USING (current_setting('app.user_role', true) = 'admin');

-- Agent output overrides
CREATE TABLE agent_output_overrides (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  analysis_id UUID REFERENCES customer_analyses(id) ON DELETE CASCADE,
  original_content TEXT,
  override_content TEXT NOT NULL,
  override_reason TEXT,
  overridden_by UUID REFERENCES users(id),
  overridden_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_overrides_analysis ON agent_output_overrides(analysis_id);

-- Generated reports
CREATE TABLE reports (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID REFERENCES customers(id) ON DELETE CASCADE,
  report_type VARCHAR(100) DEFAULT 'monthly_ci',
  html_content TEXT,
  pdf_path VARCHAR(500),
  status VARCHAR(50) DEFAULT 'draft',
  generated_at TIMESTAMP DEFAULT NOW(),
  delivered_at TIMESTAMP,
  delivered_to VARCHAR(255)[],
  CONSTRAINT valid_status CHECK (status IN ('draft', 'approved', 'delivered'))
);

CREATE INDEX idx_reports_customer ON reports(customer_id);
CREATE INDEX idx_reports_status ON reports(status);
CREATE INDEX idx_reports_date ON reports(generated_at);

-- Enable row-level security
ALTER TABLE reports ENABLE ROW LEVEL SECURITY;

CREATE POLICY customer_isolation_reports ON reports
  USING (customer_id = current_setting('app.current_customer_id', true)::UUID);

CREATE POLICY admin_all_access_reports ON reports
  USING (current_setting('app.user_role', true) = 'admin');
```

#### Audit & Logging

```sql
-- Audit log
CREATE TABLE audit_log (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  customer_id UUID REFERENCES customers(id),
  action VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id UUID,
  old_data JSONB,
  new_data JSONB,
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_audit_user ON audit_log(user_id);
CREATE INDEX idx_audit_customer ON audit_log(customer_id);
CREATE INDEX idx_audit_action ON audit_log(action);
CREATE INDEX idx_audit_date ON audit_log(created_at);
CREATE INDEX idx_audit_table ON audit_log(table_name);
```

### 1.2 Entity-Relationship Diagram

```
┌─────────────┐
│    users    │
└──────┬──────┘
       │ 1
       │
       │ N
┌──────▼──────────┐         ┌─────────────────┐
│   customers     │◄───────┤customer_analyses│
└──────┬──────────┘    1:N  └─────────────────┘
       │ 1
       │
       │ N
┌──────▼──────────────┐
│customer_competitors │
└──────┬──────────────┘
       │ N
       │
       │ 1
┌──────▼──────┐       ┌─────────────────┐
│  companies  │◄──────┤  scraped_data   │
└──────┬──────┘  1:N  └─────────────────┘
       │
       ├──────────────►┌─────────────────┐
       │          1:N  │   g2_reviews    │
       │               └─────────────────┘
       │
       └──────────────►┌──────────────────────┐
                  1:N  │product_announcements │
                       └──────────────────────┘

┌─────────────────┐
│   frameworks    │  (No FK, standalone)
└─────────────────┘

┌──────────────────┐
│knowledge_library │  (Optional FK to customers)
└──────────────────┘
```

---

## 2. API Specifications

### 2.1 Authentication Endpoints

#### POST /api/auth/token
**Description**: User login, returns JWT token

**Request**:
```http
POST /api/auth/token
Content-Type: application/x-www-form-urlencoded

username=admin@stratist.com&password=SecurePass123
```

**Response** (200 OK):
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "expires_in": 86400
}
```

**Errors**:
- 401 Unauthorized: Invalid credentials
- 422 Validation Error: Missing fields

#### POST /api/auth/register
**Description**: Create new user (admin only)

**Request**:
```json
{
  "email": "user@stratist.com",
  "password": "SecurePass123",
  "full_name": "John Doe",
  "role": "admin",
  "customer_id": null
}
```

**Response** (201 Created):
```json
{
  "id": "uuid-here",
  "email": "user@stratist.com",
  "full_name": "John Doe",
  "role": "admin",
  "created_at": "2026-02-01T10:00:00Z"
}
```

#### GET /api/auth/me
**Description**: Get current user info

**Headers**:
```
Authorization: Bearer <token>
```

**Response** (200 OK):
```json
{
  "id": "uuid-here",
  "email": "admin@stratist.com",
  "full_name": "Admin User",
  "role": "admin",
  "customer_id": null,
  "last_login": "2026-02-01T09:30:00Z"
}
```

### 2.2 Customer Management Endpoints

#### GET /api/customers
**Description**: List all customers (paginated)

**Query Parameters**:
- `page` (int, default=1)
- `limit` (int, default=50, max=100)
- `industry` (string, optional)
- `is_active` (boolean, optional)

**Response** (200 OK):
```json
{
  "total": 10,
  "page": 1,
  "limit": 50,
  "customers": [
    {
      "id": "uuid-1",
      "name": "HighRadius",
      "website": "highradius.com",
      "industry": "fintech",
      "arr_range": "$100M+",
      "onboarded_at": "2026-02-01T00:00:00Z",
      "is_active": true,
      "competitor_count": 5
    }
  ]
}
```

#### POST /api/customers
**Description**: Create new customer

**Request**:
```json
{
  "name": "HighRadius",
  "website": "highradius.com",
  "industry": "fintech",
  "arr_range": "$100M+",
  "employee_count": 500,
  "headquarters": "Houston, TX",
  "positioning_statement": "AI-powered order-to-cash automation",
  "target_segment": "Enterprise finance teams",
  "key_differentiators": [
    "AI-first approach",
    "Deep integration with ERPs"
  ],
  "strategic_priorities": [
    "Expand mid-market",
    "International growth"
  ]
}
```

**Response** (201 Created):
```json
{
  "id": "uuid-here",
  "name": "HighRadius",
  "website": "highradius.com",
  ...
  "onboarded_at": "2026-02-01T10:00:00Z"
}
```

#### GET /api/customers/{customer_id}
**Description**: Get customer details

**Response** (200 OK):
```json
{
  "id": "uuid-here",
  "name": "HighRadius",
  "website": "highradius.com",
  "industry": "fintech",
  ...
  "competitors": [
    {
      "id": "uuid-comp-1",
      "name": "BlackLine",
      "website": "blackline.com"
    },
    ...
  ]
}
```

#### PUT /api/customers/{customer_id}
**Description**: Update customer

**Request**: Same as POST, all fields optional

#### DELETE /api/customers/{customer_id}
**Description**: Deactivate customer (soft delete)

**Response** (204 No Content)

#### POST /api/customers/{customer_id}/competitors
**Description**: Add competitor to customer (max 5)

**Request**:
```json
{
  "competitor_company_id": "uuid-of-blackline",
  "notes": "Primary competitor in enterprise segment"
}
```

**Response** (201 Created):
```json
{
  "id": "uuid-mapping",
  "customer_id": "uuid-customer",
  "competitor_company_id": "uuid-blackline",
  "added_at": "2026-02-01T10:00:00Z"
}
```

**Errors**:
- 400 Bad Request: Already 5 competitors
- 409 Conflict: Competitor already added

### 2.3 Framework Management Endpoints

#### GET /api/frameworks
**Description**: List all frameworks

**Response** (200 OK):
```json
{
  "frameworks": [
    {
      "id": "uuid-1",
      "name": "Porter's Five Forces",
      "description": "Analyze competitive intensity",
      "variables": ["customer_name", "competitor_list", "industry"],
      "is_active": true,
      "version": 1
    }
  ]
}
```

#### GET /api/frameworks/{framework_id}
**Description**: Get framework with full prompt template

**Response** (200 OK):
```json
{
  "id": "uuid-1",
  "name": "Porter's Five Forces",
  "description": "...",
  "prompt_template": "Analyze {customer_name} using Porter's Five Forces...",
  "variables": ["customer_name", "competitor_list", "industry"],
  "is_active": true,
  "created_at": "2026-01-31T00:00:00Z",
  "version": 1
}
```

#### PUT /api/frameworks/{framework_id}
**Description**: Update framework prompt (increments version)

**Request**:
```json
{
  "prompt_template": "Updated prompt with {variables}...",
  "description": "Updated description"
}
```

**Response** (200 OK):
```json
{
  "id": "uuid-1",
  "name": "Porter's Five Forces",
  "version": 2,
  "updated_at": "2026-02-01T10:00:00Z"
}
```

### 2.4 Report Generation Endpoints

#### POST /api/reports/generate
**Description**: Trigger report generation for customer (async)

**Request**:
```json
{
  "customer_id": "uuid-customer",
  "report_type": "monthly_ci"
}
```

**Response** (202 Accepted):
```json
{
  "report_id": "uuid-report",
  "status": "processing",
  "estimated_completion": "2026-02-01T10:15:00Z"
}
```

#### GET /api/reports/{report_id}/status
**Description**: Check report generation status

**Response** (200 OK):
```json
{
  "report_id": "uuid-report",
  "status": "completed",
  "progress": 100,
  "generated_at": "2026-02-01T10:12:00Z",
  "pdf_url": "https://cdn.stratist.com/reports/..."
}
```

**Status values**: `processing`, `completed`, `failed`

#### GET /api/reports
**Description**: List reports for customer

**Query Parameters**:
- `customer_id` (UUID, required for non-admin)
- `status` (string, optional)
- `page`, `limit`

**Response** (200 OK):
```json
{
  "reports": [
    {
      "id": "uuid-1",
      "customer_id": "uuid-customer",
      "report_type": "monthly_ci",
      "status": "delivered",
      "generated_at": "2026-02-01T10:00:00Z",
      "pdf_url": "..."
    }
  ]
}
```

### 2.5 Data Collection Endpoints

#### POST /api/scraping/trigger
**Description**: Trigger data collection for customer's competitors

**Request**:
```json
{
  "customer_id": "uuid-customer",
  "refresh_all": false
}
```

**Response** (202 Accepted):
```json
{
  "job_id": "uuid-job",
  "status": "queued",
  "competitors_to_scrape": 5
}
```

#### GET /api/scraping/jobs/{job_id}
**Description**: Check scraping job status

**Response** (200 OK):
```json
{
  "job_id": "uuid-job",
  "status": "in_progress",
  "progress": {
    "total": 5,
    "completed": 3,
    "failed": 0
  },
  "started_at": "2026-02-01T10:00:00Z",
  "estimated_completion": "2026-02-01T10:30:00Z"
}
```

---

## 3. Class Diagrams

### 3.1 Backend Core Classes

```python
# models/user.py
class User(Base):
    __tablename__ = "users"

    id: UUID
    email: str
    password_hash: str
    full_name: str
    role: str  # 'admin', 'customer_user'
    customer_id: Optional[UUID]
    is_active: bool
    created_at: datetime
    last_login: Optional[datetime]

    # Relationships
    customer: Optional[Customer]
    sessions: List[UserSession]

    # Methods
    def verify_password(self, password: str) -> bool:
        """Verify bcrypt password"""
        pass

    def set_password(self, password: str) -> None:
        """Hash and set password"""
        pass

# models/customer.py
class Customer(Base):
    __tablename__ = "customers"

    id: UUID
    name: str
    website: str
    industry: str
    arr_range: str
    positioning_statement: str
    target_segment: str
    key_differentiators: List[str]
    strategic_priorities: List[str]
    onboarded_at: datetime
    is_active: bool

    # Relationships
    users: List[User]
    competitors: List[CustomerCompetitor]
    analyses: List[CustomerAnalysis]
    reports: List[Report]

    # Methods
    def get_competitor_companies(self) -> List[Company]:
        """Get list of competitor companies"""
        pass

    def has_max_competitors(self) -> bool:
        """Check if customer has 5 competitors"""
        pass

# models/company.py
class Company(Base):
    __tablename__ = "companies"

    id: UUID
    name: str
    website: str
    industry: str
    headquarters: str
    employee_count: int
    founded_year: int

    # Relationships
    scraped_data: List[ScrapedData]
    g2_reviews: List[G2Review]
    announcements: List[ProductAnnouncement]
    pricing: List[NormalizedPricing]
    features: List[NormalizedFeature]

    # Methods
    def get_latest_scraped_data(self, page_type: str) -> Optional[ScrapedData]:
        """Get most recent scraped data for page type"""
        pass

    def needs_refresh(self) -> bool:
        """Check if data is stale (>7 days old)"""
        pass

# models/framework.py
class Framework(Base):
    __tablename__ = "frameworks"

    id: UUID
    name: str
    description: str
    prompt_template: str
    variables: List[str]
    industry_agnostic: bool
    is_active: bool
    version: int

    # Methods
    def render_prompt(self, **kwargs) -> str:
        """Render prompt template with variables"""
        template = Template(self.prompt_template)
        return template.render(**kwargs)

    def validate_variables(self, provided: Dict) -> bool:
        """Ensure all required variables provided"""
        return all(var in provided for var in self.variables)
```

### 3.2 AI Agent Classes

```python
# services/ai/base_agent.py
class BaseAgent(ABC):
    """Abstract base class for all AI agents"""

    def __init__(self, gemini_client: GeminiClient):
        self.client = gemini_client

    @abstractmethod
    async def analyze(self, customer: Customer, competitors: List[Company],
                     knowledge: List[KnowledgeItem]) -> str:
        """Execute analysis and return result"""
        pass

    def _build_prompt(self, framework: Framework, **kwargs) -> str:
        """Build prompt from framework template"""
        pass

    def _extract_insights(self, response: str) -> Dict:
        """Parse AI response into structured insights"""
        pass

# services/ai/pricing_agent.py
class PricingAgent(BaseAgent):
    """Analyzes pricing strategies"""

    async def analyze(self, customer: Customer, competitors: List[Company],
                     knowledge: List[KnowledgeItem]) -> str:
        # Load framework
        framework = await get_framework("pricing_analysis")

        # Gather pricing data
        customer_pricing = await self._get_pricing_data(customer)
        competitor_pricing = [
            await self._get_pricing_data(comp) for comp in competitors
        ]

        # Build prompt
        prompt = self._build_prompt(
            framework,
            customer_name=customer.name,
            customer_pricing=customer_pricing,
            competitor_pricing=competitor_pricing,
            knowledge=self._filter_knowledge(knowledge, "pricing")
        )

        # Call Gemini
        response = await self.client.generate(prompt)

        # Extract insights
        insights = self._extract_insights(response)

        # Store in database
        await self._save_analysis(customer.id, "pricing", insights)

        return insights

    async def _get_pricing_data(self, company: Company) -> Dict:
        """Fetch normalized pricing data for company"""
        pass

# services/ai/strategy_agent.py
class StrategyAgent(BaseAgent):
    """Synthesizes all analyses into strategic recommendations"""

    async def analyze(self, customer: Customer, competitors: List[Company],
                     knowledge: List[KnowledgeItem]) -> str:
        # Load all prior analyses
        pricing_analysis = await get_analysis(customer.id, "pricing")
        product_analysis = await get_analysis(customer.id, "product")
        review_analysis = await get_analysis(customer.id, "review")

        # Load all frameworks
        frameworks = await get_all_frameworks()

        # Build synthesis prompt
        prompt = self._build_synthesis_prompt(
            customer=customer,
            analyses={
                "pricing": pricing_analysis,
                "product": product_analysis,
                "review": review_analysis
            },
            frameworks=frameworks,
            knowledge=knowledge
        )

        # Generate strategic recommendations
        response = await self.client.generate(prompt, model="gemini-pro")

        return response
```

### 3.3 Scraping Service Classes

```python
# services/scraping/firecrawl.py
class FirecrawlService:
    """Web scraping using Firecrawl API"""

    def __init__(self, api_key: str):
        self.api_key = api_key
        self.base_url = "https://api.firecrawl.dev"

    async def scrape_website(self, url: str, page_type: str) -> Dict:
        """Scrape single page"""
        response = await self._call_api("scrape", {
            "url": url,
            "formats": ["markdown", "html"]
        })
        return {
            "url": url,
            "page_type": page_type,
            "content": response["markdown"],
            "metadata": response["metadata"]
        }

    async def scrape_company(self, company: Company) -> List[Dict]:
        """Scrape all relevant pages for company"""
        results = []

        # Scrape pricing page
        pricing_url = self._find_pricing_url(company.website)
        results.append(await self.scrape_website(pricing_url, "pricing"))

        # Scrape features page
        features_url = self._find_features_url(company.website)
        results.append(await self.scrape_website(features_url, "features"))

        # Scrape about page
        about_url = f"{company.website}/about"
        results.append(await self.scrape_website(about_url, "about"))

        return results

    def _find_pricing_url(self, base_url: str) -> str:
        """Heuristic to find pricing page"""
        # Try common patterns
        candidates = [
            f"{base_url}/pricing",
            f"{base_url}/plans",
            f"{base_url}/buy"
        ]
        # Return first that exists (simplified)
        return candidates[0]

# services/scraping/g2.py
class G2Service:
    """G2 review scraping/API"""

    async def get_reviews(self, company_name: str) -> Dict:
        """Fetch G2 reviews for company"""
        # Search for company on G2
        product_id = await self._search_g2(company_name)

        if not product_id:
            return None

        # Scrape product page
        reviews_data = await self._scrape_product_page(product_id)

        return {
            "overall_rating": reviews_data["rating"],
            "num_reviews": reviews_data["count"],
            "review_text": reviews_data["recent_reviews"],
            "pros": reviews_data["common_pros"],
            "cons": reviews_data["common_cons"]
        }
```

---

## 4. Sequence Diagrams

### 4.1 User Login Flow

```
User          Frontend         Backend         Database
 |              |                |                |
 |--Login Form->|                |                |
 |              |                |                |
 |              |--POST /auth/token              |
 |              |   (email, password)            |
 |              |                |                |
 |              |                |--SELECT user  |
 |              |                |   WHERE email |
 |              |                |<--------------|
 |              |                |                |
 |              |                |--Verify bcrypt|
 |              |                |   password    |
 |              |                |                |
 |              |                |--Generate JWT |
 |              |                |   token       |
 |              |                |                |
 |              |                |--UPDATE       |
 |              |                |   last_login  |
 |              |                |-------------->|
 |              |                |                |
 |              |<--200 OK       |                |
 |              |   {token}      |                |
 |              |                |                |
 |<-Store token-|                |                |
 |  localStorage|                |                |
 |              |                |                |
```

### 4.2 Report Generation Flow

```
Admin    Frontend    Backend    Database    GeminiAPI    S3
 |         |           |           |            |          |
 |--Trigger Report     |           |            |          |
 |-------->|           |           |            |          |
 |         |           |           |            |          |
 |         |--POST /api/reports/generate       |          |
 |         |  {customer_id}                    |          |
 |         |---------->|           |            |          |
 |         |           |           |            |          |
 |         |           |--SELECT customer       |          |
 |         |           |---------->|            |          |
 |         |           |<----------|            |          |
 |         |           |           |            |          |
 |         |           |--SELECT competitors    |          |
 |         |           |---------->|            |          |
 |         |           |<----------|            |          |
 |         |           |           |            |          |
 |         |           |--SELECT frameworks     |          |
 |         |           |---------->|            |          |
 |         |           |<----------|            |          |
 |         |           |           |            |          |
 |         |<--202 Accepted       |            |          |
 |         |   {report_id}        |            |          |
 |<--------|           |           |            |          |
 |         |           |           |            |          |
 |         |           |--Execute Pricing Agent |          |
 |         |           |-----------|----------->|          |
 |         |           |           |<-----------|          |
 |         |           |           |            |          |
 |         |           |--Execute Product Agent |          |
 |         |           |-----------|----------->|          |
 |         |           |           |<-----------|          |
 |         |           |           |            |          |
 |         |           |--Execute Review Agent  |          |
 |         |           |-----------|----------->|          |
 |         |           |           |<-----------|          |
 |         |           |           |            |          |
 |         |           |--Execute Strategy Agent|          |
 |         |           |-----------|----------->|          |
 |         |           |           |<-----------|          |
 |         |           |           |            |          |
 |         |           |--INSERT analyses       |          |
 |         |           |---------->|            |          |
 |         |           |           |            |          |
 |         |           |--Generate HTML         |          |
 |         |           |           |            |          |
 |         |           |--Convert to PDF        |          |
 |         |           |           |            |          |
 |         |           |--Upload to S3----------|--------->|
 |         |           |           |            |          |
 |         |           |--INSERT report         |          |
 |         |           |---------->|            |          |
 |         |           |           |            |          |
 |         |--Poll /api/reports/{id}/status    |          |
 |         |---------->|           |            |          |
 |         |<--200 OK {status: "completed"}    |          |
 |<--------|           |           |            |          |
```

### 4.3 Data Collection Flow

```
Backend      Database    Firecrawl    G2API
  |             |            |           |
  |--Get competitors         |           |
  |------------>|            |           |
  |<------------|            |           |
  |             |            |           |
  |--For each competitor:    |           |
  |             |            |           |
  |  --Scrape pricing page   |           |
  |  ----------------------->|           |
  |  <-----------------------|           |
  |             |            |           |
  |  --INSERT scraped_data   |           |
  |  ---------->|            |           |
  |             |            |           |
  |  --Scrape features page  |           |
  |  ----------------------->|           |
  |  <-----------------------|           |
  |             |            |           |
  |  --INSERT scraped_data   |           |
  |  ---------->|            |           |
  |             |            |           |
  |  --Fetch G2 reviews------|---------->|
  |  <-----------------------|-----------|
  |             |            |           |
  |  --INSERT g2_reviews     |           |
  |  ---------->|            |           |
  |             |            |           |
  |--Run normalization       |           |
  |             |            |           |
  |--INSERT normalized_pricing          |
  |------------>|            |           |
  |             |            |           |
  |--INSERT normalized_features         |
  |------------>|            |           |
```

---

## 5. AI Agent Design

### 5.1 Prompt Engineering

#### Framework Template Example (Porter's Five Forces)

```python
PROMPT_TEMPLATE = """
You are a strategic consultant analyzing {customer_name} in the {industry} industry.

CONTEXT:
{customer_name} is positioned as: {positioning_statement}
Target segment: {target_segment}
Key differentiators: {key_differentiators}

COMPETITORS BEING ANALYZED:
{competitor_list}

FRAMEWORK: Porter's Five Forces

Analyze the competitive landscape using Porter's Five Forces:

1. **Competitive Rivalry**
   - How intense is competition between {customer_name} and {competitor_list}?
   - What differentiates {customer_name} from competitors?
   - Data: {pricing_comparison}, {feature_comparison}

2. **Threat of New Entrants**
   - How easy is it for new competitors to enter this market?
   - Barriers to entry?

3. **Bargaining Power of Suppliers**
   - Who are the key suppliers (technology, data, APIs)?
   - How much power do they have?

4. **Bargaining Power of Buyers**
   - How price-sensitive are customers?
   - What leverage do buyers have?

5. **Threat of Substitutes**
   - What alternative solutions exist?
   - How do they compare?

ADDITIONAL KNOWLEDGE:
{knowledge_snippets}

Provide a comprehensive analysis with specific examples and actionable insights.

Format your response in markdown with clear headings and bullet points.
"""
```

#### Pricing Agent Prompt

```python
PRICING_AGENT_PROMPT = """
Analyze pricing strategies for {customer_name} compared to:
{competitor_pricing_table}

CUSTOMER PRICING:
{customer_pricing_details}

COMPETITOR PRICING:
{competitor_pricing_details}

ANALYSIS REQUIREMENTS:
1. **Price Positioning**: Where does {customer_name} sit (premium, mid-market, budget)?
2. **Feature-Price Ratio**: Are they delivering more features for the price?
3. **Pricing Model**: Usage-based, seat-based, tiered?
4. **Opportunities**:
   - Underpriced features that could be upsold
   - Overpriced tiers that may lose deals
   - Gaps in competitor pricing {customer_name} can exploit

5. **Risks**:
   - Competitors undercutting on price
   - Price-feature mismatch

6. **Recommendations**: 3-5 actionable pricing strategies

Use data from: {pricing_data_sources}

Additional context: {knowledge_snippets}
"""
```

### 5.2 Response Parsing

```python
class ResponseParser:
    """Parse AI responses into structured data"""

    def parse_pricing_analysis(self, response: str) -> Dict:
        """Extract structured pricing insights"""
        return {
            "price_positioning": self._extract_section(response, "Price Positioning"),
            "feature_price_ratio": self._extract_section(response, "Feature-Price Ratio"),
            "opportunities": self._extract_list(response, "Opportunities"),
            "risks": self._extract_list(response, "Risks"),
            "recommendations": self._extract_list(response, "Recommendations"),
            "raw_analysis": response
        }

    def _extract_section(self, text: str, heading: str) -> str:
        """Extract content under markdown heading"""
        pattern = rf"##?\s*{heading}.*?\n(.*?)(?=\n##|\Z)"
        match = re.search(pattern, text, re.DOTALL | re.IGNORECASE)
        return match.group(1).strip() if match else ""

    def _extract_list(self, text: str, heading: str) -> List[str]:
        """Extract bullet points under heading"""
        section = self._extract_section(text, heading)
        # Extract lines starting with - or *
        items = re.findall(r'^[\s]*[-*]\s*(.+)$', section, re.MULTILINE)
        return [item.strip() for item in items]
```

---

## 6. Authentication & Security

### 6.1 JWT Implementation

```python
# auth/jwt.py
from datetime import datetime, timedelta
from jose import JWTError, jwt
from passlib.context import CryptContext
import os

# Configuration
SECRET_KEY = os.getenv("JWT_SECRET")
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_HOURS = 24

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

def create_access_token(data: dict) -> str:
    """Generate JWT token"""
    to_encode = data.copy()
    expire = datetime.utcnow() + timedelta(hours=ACCESS_TOKEN_EXPIRE_HOURS)
    to_encode.update({"exp": expire})
    encoded_jwt = jwt.encode(to_encode, SECRET_KEY, algorithm=ALGORITHM)
    return encoded_jwt

def verify_token(token: str) -> dict:
    """Verify and decode JWT token"""
    try:
        payload = jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
        return payload
    except JWTError:
        raise HTTPException(
            status_code=401,
            detail="Could not validate credentials",
            headers={"WWW-Authenticate": "Bearer"},
        )

def verify_password(plain_password: str, hashed_password: str) -> bool:
    """Verify bcrypt password"""
    return pwd_context.verify(plain_password, hashed_password)

def get_password_hash(password: str) -> str:
    """Hash password with bcrypt"""
    return pwd_context.hash(password)
```

### 6.2 Authentication Dependency

```python
# auth/dependencies.py
from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from sqlalchemy.orm import Session

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="api/auth/token")

async def get_current_user(
    token: str = Depends(oauth2_scheme),
    db: Session = Depends(get_db)
) -> User:
    """Get current authenticated user"""
    payload = verify_token(token)
    email = payload.get("sub")

    if email is None:
        raise HTTPException(status_code=401, detail="Invalid token")

    user = db.query(User).filter(User.email == email).first()

    if user is None or not user.is_active:
        raise HTTPException(status_code=401, detail="User not found")

    return user

async def get_current_active_admin(
    current_user: User = Depends(get_current_user)
) -> User:
    """Ensure user is admin"""
    if current_user.role != "admin":
        raise HTTPException(status_code=403, detail="Admin access required")
    return current_user

def set_customer_context(user: User, db: Session):
    """Set PostgreSQL session variables for RLS"""
    if user.customer_id:
        db.execute(f"SET app.current_customer_id = '{user.customer_id}'")
    db.execute(f"SET app.user_role = '{user.role}'")
```

### 6.3 Middleware for Multi-Tenancy

```python
# middleware/customer_context.py
from starlette.middleware.base import BaseHTTPMiddleware

class CustomerContextMiddleware(BaseHTTPMiddleware):
    """Set customer context for row-level security"""

    async def dispatch(self, request, call_next):
        # Get user from request state (set by auth dependency)
        user = getattr(request.state, "user", None)

        if user:
            # Set PostgreSQL session variables
            async with request.app.state.db() as session:
                if user.customer_id:
                    await session.execute(
                        f"SET LOCAL app.current_customer_id = '{user.customer_id}'"
                    )
                await session.execute(
                    f"SET LOCAL app.user_role = '{user.role}'"
                )

        response = await call_next(request)
        return response
```

---

## 7. Error Handling

### 7.1 Exception Hierarchy

```python
# exceptions.py
class StratistException(Exception):
    """Base exception for Stratist"""
    pass

class AuthenticationError(StratistException):
    """Authentication failed"""
    status_code = 401

class AuthorizationError(StratistException):
    """User not authorized for resource"""
    status_code = 403

class ResourceNotFoundError(StratistException):
    """Resource not found"""
    status_code = 404

class ValidationError(StratistException):
    """Input validation failed"""
    status_code = 422

class ExternalServiceError(StratistException):
    """External API error (Gemini, Firecrawl, etc.)"""
    status_code = 503

class RateLimitExceeded(StratistException):
    """API rate limit exceeded"""
    status_code = 429

class DatabaseError(StratistException):
    """Database operation failed"""
    status_code = 500
```

### 7.2 Error Response Format

```json
{
  "error": {
    "code": "RESOURCE_NOT_FOUND",
    "message": "Customer with ID 'uuid' not found",
    "details": {
      "resource_type": "customer",
      "resource_id": "uuid"
    },
    "timestamp": "2026-02-01T10:00:00Z",
    "request_id": "req_abc123"
  }
}
```

### 7.3 Error Handler

```python
# main.py
from fastapi import FastAPI, Request, status
from fastapi.responses import JSONResponse

app = FastAPI()

@app.exception_handler(StratistException)
async def stratist_exception_handler(request: Request, exc: StratistException):
    """Handle custom exceptions"""
    return JSONResponse(
        status_code=exc.status_code,
        content={
            "error": {
                "code": exc.__class__.__name__.upper(),
                "message": str(exc),
                "timestamp": datetime.utcnow().isoformat(),
                "request_id": request.state.request_id
            }
        }
    )

@app.exception_handler(Exception)
async def global_exception_handler(request: Request, exc: Exception):
    """Handle unexpected exceptions"""
    # Log error to Sentry
    logger.exception("Unhandled exception", exc_info=exc)

    return JSONResponse(
        status_code=500,
        content={
            "error": {
                "code": "INTERNAL_SERVER_ERROR",
                "message": "An unexpected error occurred",
                "timestamp": datetime.utcnow().isoformat(),
                "request_id": request.state.request_id
            }
        }
    )
```

---

## 8. Code Standards

### 8.1 Python Style Guide

**Follow PEP 8** with these additions:

```python
# Use type hints everywhere
def get_customer(customer_id: UUID, db: Session) -> Optional[Customer]:
    """Get customer by ID"""
    return db.query(Customer).filter(Customer.id == customer_id).first()

# Use docstrings for all public methods
def analyze_pricing(customer: Customer, competitors: List[Company]) -> Dict:
    """
    Analyze pricing strategy for customer vs competitors.

    Args:
        customer: Customer to analyze
        competitors: List of competitor companies

    Returns:
        Dict containing pricing analysis with keys:
        - price_positioning
        - opportunities
        - risks
        - recommendations

    Raises:
        ValidationError: If customer has no pricing data
        ExternalServiceError: If Gemini API fails
    """
    pass

# Use async/await for I/O operations
async def scrape_website(url: str) -> Dict:
    async with httpx.AsyncClient() as client:
        response = await client.get(url)
        return response.json()

# Use constants for magic values
MAX_COMPETITORS_PER_CUSTOMER = 5
DEFAULT_PAGE_LIMIT = 50
GEMINI_MODEL = "gemini-pro"
```

### 8.2 File Organization

```
backend/
├── models/           # SQLAlchemy models
├── routes/           # FastAPI route handlers
├── services/         # Business logic
├── utils/            # Utilities
├── middleware/       # FastAPI middleware
├── auth/             # Authentication
└── tests/            # Tests

# Each service should be in its own module
services/
├── ai/
│   ├── __init__.py
│   ├── base_agent.py
│   ├── pricing_agent.py
│   └── gemini_client.py
├── scraping/
│   ├── __init__.py
│   ├── firecrawl.py
│   └── g2.py
└── report/
    ├── __init__.py
    ├── generator.py
    └── pdf_exporter.py
```

### 8.3 Testing Standards

```python
# Use pytest
# Test file: tests/test_pricing_agent.py

import pytest
from services.ai.pricing_agent import PricingAgent
from models.customer import Customer

@pytest.fixture
def mock_customer():
    """Create mock customer for testing"""
    return Customer(
        id="test-uuid",
        name="TestCo",
        industry="fintech"
    )

@pytest.mark.asyncio
async def test_pricing_agent_analysis(mock_customer):
    """Test pricing agent generates analysis"""
    agent = PricingAgent(mock_gemini_client)

    result = await agent.analyze(
        customer=mock_customer,
        competitors=[],
        knowledge=[]
    )

    assert result is not None
    assert "price_positioning" in result
    assert "recommendations" in result

# Test coverage target: 80%
```

---

## Appendix: Database Indexes Performance

```sql
-- Critical indexes for performance

-- Customer queries (admin dashboard)
CREATE INDEX idx_customers_active ON customers(is_active) WHERE is_active = true;
CREATE INDEX idx_customers_industry ON customers(industry);

-- Report queries (most frequent)
CREATE INDEX idx_reports_customer_date ON reports(customer_id, generated_at DESC);
CREATE INDEX idx_reports_status ON reports(status) WHERE status = 'completed';

-- Analysis queries (agent outputs)
CREATE INDEX idx_analyses_customer_type ON customer_analyses(customer_id, analysis_type);
CREATE INDEX idx_analyses_date ON customer_analyses(generated_at DESC);

-- Scraped data queries (data freshness checks)
CREATE INDEX idx_scraped_company_date ON scraped_data(company_id, scraped_at DESC);

-- Composite index for common query pattern
CREATE INDEX idx_customer_competitors_lookup
  ON customer_competitors(customer_id, competitor_company_id);
```

---

**Document Status**: Ready for Implementation
**Next Steps**: Review LLD → Begin Coding PRI-5
**Owner**: Prateek Kurkanji
