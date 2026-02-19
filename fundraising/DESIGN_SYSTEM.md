# Kompete.ai Design System
## Enterprise Competitive Intelligence Platform

**Version 2.0** | **Last Updated: February 2026**

---

## Table of Contents

1. [Design Philosophy](#design-philosophy)
2. [Color System](#color-system)
3. [Typography](#typography)
4. [Spacing & Layout](#spacing--layout)
5. [Component Library](#component-library)
6. [Data Visualization](#data-visualization)
7. [Report Formatting](#report-formatting)
8. [Motion & Interaction](#motion--interaction)
9. [Accessibility](#accessibility)
10. [Implementation Guidelines](#implementation-guidelines)

---

## Design Philosophy

### Core Principles

Kompete.ai's design language is built on four foundational pillars that reflect our commitment to delivering McKinsey-quality competitive intelligence:

#### 1. **Authority Through Restraint**
Elite consulting firms communicate authority not through decoration, but through purposeful minimalism. Every element must earn its place on the page. We favor:
- Generous white space over visual clutter
- Precise typography over decorative fonts
- Subtle sophistication over obvious gradients
- Data clarity over aesthetic flourishes

#### 2. **Intelligence Made Accessible**
Complex competitive intelligence should feel approachable, not overwhelming. We achieve this through:
- Progressive disclosure of information
- Clear visual hierarchy that guides the eye
- Consistent patterns that reduce cognitive load
- Strategic use of color to highlight insights

#### 3. **Print-Quality Digital**
Our reports should look exceptional whether viewed on screen, exported to PDF, or presented in a boardroom. This means:
- Designs that work at any scale
- Typography that maintains elegance in print
- Charts that remain legible in grayscale
- Layouts that adapt gracefully to different mediums

#### 4. **Trustworthy & Professional**
Every pixel should reinforce that Kompete.ai is a serious enterprise tool trusted by Fortune 500 companies. We convey trust through:
- Consistent, predictable interactions
- Premium materials and finishes
- Professional color choices
- Attention to micro-details

---

## Color System

### Primary Palette

Our primary palette draws inspiration from the understated elegance of top-tier consulting presentations, combining deep blues (authority, trust) with warm neutrals (approachability, clarity).

#### Brand Colors

```css
/* Primary Brand */
--kompete-navy:        #0D1B2A;    /* Primary brand color - deep authority */
--kompete-blue:        #1B4B7A;    /* Secondary brand color - professional trust */
--kompete-azure:       #2E6BA6;    /* Accent - digital sophistication */

/* Brand Gradients (use sparingly) */
--gradient-brand: linear-gradient(135deg, #0D1B2A 0%, #1B4B7A 100%);
--gradient-subtle: linear-gradient(180deg, #F8F9FA 0%, #FFFFFF 100%);
```

#### Neutral Palette

```css
/* Grays - Warm undertone for approachability */
--gray-900:            #1A1A2E;    /* Darkest - primary text */
--gray-800:            #2D2D44;    /* Heavy text, headings */
--gray-700:            #4A4A68;    /* Secondary headings */
--gray-600:            #6B6B8D;    /* Body text */
--gray-500:            #8E8EA9;    /* Muted text */
--gray-400:            #B4B4C7;    /* Placeholder text */
--gray-300:            #D1D1DE;    /* Borders */
--gray-200:            #E8E8EF;    /* Dividers */
--gray-100:            #F4F4F8;    /* Subtle backgrounds */
--gray-50:             #FAFAFC;    /* Card backgrounds */

/* Pure Backgrounds */
--white:               #FFFFFF;
--off-white:           #FDFDFE;
```

### Semantic Colors

#### Status & Feedback

```css
/* Success - Growth, positive trends */
--success-900:         #064E3B;
--success-700:         #047857;
--success-500:         #10B981;    /* Primary success */
--success-300:         #6EE7B7;
--success-100:         #D1FAE5;
--success-50:          #ECFDF5;

/* Warning - Caution, attention needed */
--warning-900:         #78350F;
--warning-700:         #B45309;
--warning-500:         #F59E0B;    /* Primary warning */
--warning-300:         #FCD34D;
--warning-100:         #FEF3C7;
--warning-50:          #FFFBEB;

/* Danger - Risk, negative trends */
--danger-900:          #7F1D1D;
--danger-700:          #B91C1C;
--danger-500:          #EF4444;    /* Primary danger */
--danger-300:          #FCA5A5;
--danger-100:          #FEE2E2;
--danger-50:           #FEF2F2;

/* Info - Neutral information */
--info-900:            #1E3A5F;
--info-700:            #1D4ED8;
--info-500:            #3B82F6;    /* Primary info */
--info-300:            #93C5FD;
--info-100:            #DBEAFE;
--info-50:             #EFF6FF;
```

### Data Visualization Palette

Carefully selected for maximum differentiation, accessibility, and aesthetic harmony.

```css
/* Primary Data Colors - 8 color sequence */
--data-blue:           #2563EB;    /* Primary series */
--data-emerald:        #059669;    /* Secondary series */
--data-amber:          #D97706;    /* Tertiary series */
--data-rose:           #DC2626;    /* Quaternary series */
--data-purple:         #7C3AED;    /* Fifth series */
--data-cyan:           #0891B2;    /* Sixth series */
--data-orange:         #EA580C;    /* Seventh series */
--data-indigo:         #4F46E5;    /* Eighth series */

/* Gradient variants for area charts */
--data-blue-gradient:    linear-gradient(180deg, rgba(37,99,235,0.3) 0%, rgba(37,99,235,0) 100%);
--data-emerald-gradient: linear-gradient(180deg, rgba(5,150,105,0.3) 0%, rgba(5,150,105,0) 100%);
```

### Competitive Analysis Colors

Specific colors for competitor comparisons:

```css
/* Competitor Identification */
--competitor-leader:   #1E40AF;    /* Market leader - deep blue */
--competitor-mid:      #7C3AED;    /* Mid-market challenger - purple */
--competitor-niche:    #059669;    /* Niche player - emerald */
--competitor-legacy:   #6B7280;    /* Legacy incumbent - gray */
--customer-you:        #0D1B2A;    /* Client company - brand navy */
```

### Color Usage Guidelines

| Context | Primary | Secondary | Accent |
|---------|---------|-----------|--------|
| Headers | gray-900 | gray-800 | kompete-navy |
| Body Text | gray-700 | gray-600 | - |
| Links | kompete-blue | kompete-azure | - |
| Backgrounds | white | gray-50 | gray-100 |
| Cards | white | gray-50 | - |
| Borders | gray-200 | gray-300 | - |
| Positive Metrics | success-700 | success-500 | success-100 |
| Negative Metrics | danger-700 | danger-500 | danger-100 |
| Charts | data-blue (primary) | Use sequence | - |

---

## Typography

### Font Stack

```css
/* Primary Font - Display & Headings */
--font-display: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;

/* Secondary Font - Body & Data */
--font-body: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;

/* Monospace - Code & Metrics */
--font-mono: 'JetBrains Mono', 'SF Mono', 'Fira Code', Consolas, monospace;

/* Serif - Quotes & Editorial (optional accent) */
--font-serif: 'Source Serif Pro', 'Georgia', 'Times New Roman', serif;
```

### Type Scale

Based on a 1.25 modular scale (major third) for harmonious proportions:

```css
/* Display Sizes - Hero sections, report covers */
--text-6xl: 3.815rem;     /* 61px - Report title */
--text-5xl: 3.052rem;     /* 49px - Major section title */
--text-4xl: 2.441rem;     /* 39px - Section header */

/* Heading Sizes - Section organization */
--text-3xl: 1.953rem;     /* 31px - H1 equivalent */
--text-2xl: 1.563rem;     /* 25px - H2 equivalent */
--text-xl:  1.25rem;      /* 20px - H3 equivalent */

/* Body Sizes - Reading content */
--text-lg:  1.125rem;     /* 18px - Lead paragraphs */
--text-base: 1rem;        /* 16px - Body text */
--text-sm:  0.875rem;     /* 14px - Secondary text */
--text-xs:  0.75rem;      /* 12px - Captions, labels */

/* Micro Sizes - UI elements */
--text-xxs: 0.625rem;     /* 10px - Badges, tags */
```

### Font Weights

```css
--font-light:     300;    /* Subtle emphasis */
--font-regular:   400;    /* Body text */
--font-medium:    500;    /* UI elements, labels */
--font-semibold:  600;    /* Headings, emphasis */
--font-bold:      700;    /* Strong emphasis */
```

### Line Heights

```css
--leading-tight:   1.25;   /* Headings, compact */
--leading-snug:    1.375;  /* Subheadings */
--leading-normal:  1.5;    /* Body text */
--leading-relaxed: 1.625;  /* Long-form reading */
--leading-loose:   1.75;   /* Spacious body */
```

### Letter Spacing

```css
--tracking-tighter: -0.05em;   /* Large display text */
--tracking-tight:   -0.025em;  /* Headings */
--tracking-normal:  0;         /* Body text */
--tracking-wide:    0.025em;   /* Small caps, labels */
--tracking-wider:   0.05em;    /* All-caps headings */
--tracking-widest:  0.1em;     /* Badges, tags */
```

### Typography Compositions

#### Display Title (Report Cover)
```css
.display-title {
  font-family: var(--font-display);
  font-size: var(--text-5xl);
  font-weight: var(--font-bold);
  line-height: var(--leading-tight);
  letter-spacing: var(--tracking-tighter);
  color: var(--gray-900);
}
```

#### Section Header
```css
.section-header {
  font-family: var(--font-display);
  font-size: var(--text-2xl);
  font-weight: var(--font-semibold);
  line-height: var(--leading-snug);
  letter-spacing: var(--tracking-tight);
  color: var(--gray-800);
  margin-bottom: 1rem;
}
```

#### Body Text
```css
.body-text {
  font-family: var(--font-body);
  font-size: var(--text-base);
  font-weight: var(--font-regular);
  line-height: var(--leading-relaxed);
  color: var(--gray-700);
}
```

#### Metric Label
```css
.metric-label {
  font-family: var(--font-body);
  font-size: var(--text-xs);
  font-weight: var(--font-medium);
  line-height: var(--leading-normal);
  letter-spacing: var(--tracking-wide);
  text-transform: uppercase;
  color: var(--gray-500);
}
```

#### Metric Value
```css
.metric-value {
  font-family: var(--font-mono);
  font-size: var(--text-3xl);
  font-weight: var(--font-semibold);
  line-height: var(--leading-tight);
  letter-spacing: var(--tracking-tight);
  color: var(--gray-900);
}
```

### Typography Guidelines

1. **Never use more than 3 font sizes** on a single card or component
2. **Maintain minimum contrast ratio** of 4.5:1 for body text, 3:1 for large text
3. **Limit line length** to 65-75 characters for optimal readability
4. **Use sentence case** for headings (not Title Case or ALL CAPS)
5. **Reserve bold** for genuine emphasis, not decoration
6. **Use italic** for quotes, citations, and technical terms only

---

## Spacing & Layout

### Spacing Scale

Based on an 8px grid system with 4px for fine adjustments:

```css
/* Base unit: 4px */
--space-0:    0;
--space-0.5:  0.125rem;   /* 2px */
--space-1:    0.25rem;    /* 4px */
--space-1.5:  0.375rem;   /* 6px */
--space-2:    0.5rem;     /* 8px */
--space-2.5:  0.625rem;   /* 10px */
--space-3:    0.75rem;    /* 12px */
--space-4:    1rem;       /* 16px */
--space-5:    1.25rem;    /* 20px */
--space-6:    1.5rem;     /* 24px */
--space-7:    1.75rem;    /* 28px */
--space-8:    2rem;       /* 32px */
--space-9:    2.25rem;    /* 36px */
--space-10:   2.5rem;     /* 40px */
--space-12:   3rem;       /* 48px */
--space-14:   3.5rem;     /* 56px */
--space-16:   4rem;       /* 64px */
--space-20:   5rem;       /* 80px */
--space-24:   6rem;       /* 96px */
--space-32:   8rem;       /* 128px */
```

### Layout Grid

#### Report Layout
```css
.report-container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 var(--space-8);
}

.report-content {
  display: grid;
  grid-template-columns: 280px 1fr;
  gap: var(--space-8);
}

.report-main {
  max-width: 960px;
}
```

#### Card Grid
```css
.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
  gap: var(--space-6);
}

.card-grid-2 {
  grid-template-columns: repeat(2, 1fr);
}

.card-grid-3 {
  grid-template-columns: repeat(3, 1fr);
}

.card-grid-4 {
  grid-template-columns: repeat(4, 1fr);
}
```

### Container Widths

```css
--container-xs:  320px;    /* Mobile */
--container-sm:  640px;    /* Small tablet */
--container-md:  768px;    /* Tablet */
--container-lg:  1024px;   /* Desktop */
--container-xl:  1280px;   /* Large desktop */
--container-2xl: 1440px;   /* Wide screen */
--container-max: 1600px;   /* Maximum width */
```

### Responsive Breakpoints

```css
/* Mobile first approach */
--breakpoint-sm:  640px;   /* Small devices */
--breakpoint-md:  768px;   /* Tablets */
--breakpoint-lg:  1024px;  /* Laptops */
--breakpoint-xl:  1280px;  /* Desktops */
--breakpoint-2xl: 1536px;  /* Large screens */
```

### Section Spacing

```css
/* Report sections */
.section-spacing {
  padding-top: var(--space-16);
  padding-bottom: var(--space-16);
}

/* Within sections */
.subsection-spacing {
  margin-bottom: var(--space-10);
}

/* Card internal padding */
.card-padding {
  padding: var(--space-6);
}

.card-padding-compact {
  padding: var(--space-4);
}

.card-padding-spacious {
  padding: var(--space-8);
}
```

---

## Component Library

### Cards

#### Base Card
```css
.card {
  background: var(--white);
  border: 1px solid var(--gray-200);
  border-radius: var(--radius-lg);
  padding: var(--space-6);
  box-shadow: var(--shadow-sm);
  transition: all 0.2s ease;
}

.card:hover {
  box-shadow: var(--shadow-md);
  border-color: var(--gray-300);
}
```

#### Metric Card
```css
.metric-card {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
  padding: var(--space-5);
  background: var(--white);
  border: 1px solid var(--gray-200);
  border-radius: var(--radius-lg);
}

.metric-card__label {
  font-size: var(--text-xs);
  font-weight: var(--font-medium);
  text-transform: uppercase;
  letter-spacing: var(--tracking-wide);
  color: var(--gray-500);
}

.metric-card__value {
  font-family: var(--font-mono);
  font-size: var(--text-3xl);
  font-weight: var(--font-semibold);
  color: var(--gray-900);
}

.metric-card__change {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  font-size: var(--text-sm);
  font-weight: var(--font-medium);
}

.metric-card__change--positive {
  color: var(--success-700);
}

.metric-card__change--negative {
  color: var(--danger-700);
}
```

#### Insight Card
```css
.insight-card {
  padding: var(--space-6);
  background: linear-gradient(135deg, var(--gray-50) 0%, var(--white) 100%);
  border-left: 4px solid var(--kompete-blue);
  border-radius: var(--radius-lg);
}

.insight-card__icon {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--kompete-navy);
  border-radius: var(--radius-md);
  color: var(--white);
  margin-bottom: var(--space-4);
}

.insight-card__title {
  font-size: var(--text-lg);
  font-weight: var(--font-semibold);
  color: var(--gray-900);
  margin-bottom: var(--space-2);
}

.insight-card__text {
  font-size: var(--text-base);
  color: var(--gray-600);
  line-height: var(--leading-relaxed);
}
```

#### Competitor Card
```css
.competitor-card {
  position: relative;
  padding: var(--space-6);
  background: var(--white);
  border: 1px solid var(--gray-200);
  border-radius: var(--radius-lg);
  overflow: hidden;
}

.competitor-card__badge {
  position: absolute;
  top: 0;
  right: 0;
  padding: var(--space-1) var(--space-3);
  font-size: var(--text-xxs);
  font-weight: var(--font-semibold);
  text-transform: uppercase;
  letter-spacing: var(--tracking-wider);
  border-radius: 0 var(--radius-lg) 0 var(--radius-md);
}

.competitor-card__badge--leader {
  background: var(--competitor-leader);
  color: var(--white);
}

.competitor-card__badge--challenger {
  background: var(--competitor-mid);
  color: var(--white);
}

.competitor-card__header {
  display: flex;
  align-items: center;
  gap: var(--space-4);
  margin-bottom: var(--space-4);
}

.competitor-card__logo {
  width: 48px;
  height: 48px;
  border-radius: var(--radius-md);
  background: var(--gray-100);
  display: flex;
  align-items: center;
  justify-content: center;
}

.competitor-card__name {
  font-size: var(--text-xl);
  font-weight: var(--font-semibold);
  color: var(--gray-900);
}

.competitor-card__description {
  font-size: var(--text-sm);
  color: var(--gray-500);
}
```

### Border Radius

```css
--radius-none: 0;
--radius-sm:   0.25rem;    /* 4px - subtle rounding */
--radius-md:   0.5rem;     /* 8px - buttons, inputs */
--radius-lg:   0.75rem;    /* 12px - cards */
--radius-xl:   1rem;       /* 16px - modals */
--radius-2xl:  1.5rem;     /* 24px - large cards */
--radius-full: 9999px;     /* Pills, avatars */
```

### Shadows

```css
/* Elevation system - subtle, professional */
--shadow-xs:  0 1px 2px rgba(0, 0, 0, 0.04);
--shadow-sm:  0 2px 4px rgba(0, 0, 0, 0.04), 0 1px 2px rgba(0, 0, 0, 0.06);
--shadow-md:  0 4px 8px rgba(0, 0, 0, 0.04), 0 2px 4px rgba(0, 0, 0, 0.06);
--shadow-lg:  0 8px 16px rgba(0, 0, 0, 0.04), 0 4px 8px rgba(0, 0, 0, 0.06);
--shadow-xl:  0 16px 32px rgba(0, 0, 0, 0.06), 0 8px 16px rgba(0, 0, 0, 0.04);
--shadow-2xl: 0 24px 48px rgba(0, 0, 0, 0.08), 0 12px 24px rgba(0, 0, 0, 0.04);

/* Colored shadows for interactive elements */
--shadow-blue:    0 4px 14px rgba(27, 75, 122, 0.25);
--shadow-success: 0 4px 14px rgba(5, 150, 105, 0.25);
--shadow-danger:  0 4px 14px rgba(220, 38, 38, 0.25);
```

### Buttons

#### Primary Button
```css
.btn-primary {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  padding: var(--space-3) var(--space-6);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  font-weight: var(--font-medium);
  color: var(--white);
  background: var(--kompete-navy);
  border: none;
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-primary:hover {
  background: var(--kompete-blue);
  box-shadow: var(--shadow-blue);
  transform: translateY(-1px);
}

.btn-primary:active {
  transform: translateY(0);
}
```

#### Secondary Button
```css
.btn-secondary {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  padding: var(--space-3) var(--space-6);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  font-weight: var(--font-medium);
  color: var(--gray-700);
  background: var(--white);
  border: 1px solid var(--gray-300);
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-secondary:hover {
  background: var(--gray-50);
  border-color: var(--gray-400);
}
```

#### Ghost Button
```css
.btn-ghost {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  padding: var(--space-3) var(--space-4);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  font-weight: var(--font-medium);
  color: var(--gray-600);
  background: transparent;
  border: none;
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-ghost:hover {
  background: var(--gray-100);
  color: var(--gray-900);
}
```

### Tables

#### Data Table
```css
.data-table {
  width: 100%;
  border-collapse: separate;
  border-spacing: 0;
  font-size: var(--text-sm);
}

.data-table thead {
  position: sticky;
  top: 0;
  z-index: 10;
}

.data-table th {
  padding: var(--space-3) var(--space-4);
  font-weight: var(--font-semibold);
  text-align: left;
  color: var(--gray-700);
  background: var(--gray-50);
  border-bottom: 2px solid var(--gray-200);
}

.data-table th:first-child {
  border-radius: var(--radius-md) 0 0 0;
}

.data-table th:last-child {
  border-radius: 0 var(--radius-md) 0 0;
}

.data-table td {
  padding: var(--space-4);
  color: var(--gray-700);
  background: var(--white);
  border-bottom: 1px solid var(--gray-100);
  transition: background 0.15s ease;
}

.data-table tr:hover td {
  background: var(--gray-50);
}

.data-table tr:last-child td {
  border-bottom: none;
}

.data-table tr:last-child td:first-child {
  border-radius: 0 0 0 var(--radius-md);
}

.data-table tr:last-child td:last-child {
  border-radius: 0 0 var(--radius-md) 0;
}
```

#### Comparison Matrix
```css
.comparison-matrix {
  width: 100%;
  border: 1px solid var(--gray-200);
  border-radius: var(--radius-lg);
  overflow: hidden;
}

.comparison-matrix__header {
  display: grid;
  grid-template-columns: 200px repeat(5, 1fr);
  background: var(--kompete-navy);
  color: var(--white);
}

.comparison-matrix__header-cell {
  padding: var(--space-4);
  font-weight: var(--font-semibold);
  text-align: center;
  border-right: 1px solid rgba(255, 255, 255, 0.1);
}

.comparison-matrix__header-cell:first-child {
  text-align: left;
}

.comparison-matrix__row {
  display: grid;
  grid-template-columns: 200px repeat(5, 1fr);
  border-bottom: 1px solid var(--gray-100);
}

.comparison-matrix__row:nth-child(even) {
  background: var(--gray-50);
}

.comparison-matrix__cell {
  padding: var(--space-3) var(--space-4);
  display: flex;
  align-items: center;
  justify-content: center;
  border-right: 1px solid var(--gray-100);
}

.comparison-matrix__cell:first-child {
  justify-content: flex-start;
  font-weight: var(--font-medium);
  color: var(--gray-700);
}

/* Feature availability indicators */
.feature-yes {
  width: 24px;
  height: 24px;
  background: var(--success-100);
  border-radius: var(--radius-full);
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--success-700);
}

.feature-no {
  width: 24px;
  height: 24px;
  background: var(--gray-100);
  border-radius: var(--radius-full);
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--gray-400);
}

.feature-partial {
  width: 24px;
  height: 24px;
  background: var(--warning-100);
  border-radius: var(--radius-full);
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--warning-700);
}
```

### Navigation

#### Tab Navigation
```css
.tab-nav {
  display: flex;
  gap: var(--space-1);
  padding: var(--space-1);
  background: var(--gray-100);
  border-radius: var(--radius-lg);
}

.tab-nav__item {
  padding: var(--space-2) var(--space-4);
  font-size: var(--text-sm);
  font-weight: var(--font-medium);
  color: var(--gray-600);
  background: transparent;
  border: none;
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: all 0.2s ease;
}

.tab-nav__item:hover {
  color: var(--gray-900);
  background: rgba(255, 255, 255, 0.5);
}

.tab-nav__item--active {
  color: var(--gray-900);
  background: var(--white);
  box-shadow: var(--shadow-sm);
}
```

#### Sidebar Navigation
```css
.sidebar-nav {
  display: flex;
  flex-direction: column;
  gap: var(--space-1);
}

.sidebar-nav__item {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-3) var(--space-4);
  font-size: var(--text-sm);
  font-weight: var(--font-medium);
  color: var(--gray-600);
  background: transparent;
  border: none;
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: all 0.15s ease;
  text-align: left;
  width: 100%;
}

.sidebar-nav__item:hover {
  color: var(--gray-900);
  background: var(--gray-100);
}

.sidebar-nav__item--active {
  color: var(--kompete-navy);
  background: var(--info-50);
}

.sidebar-nav__icon {
  width: 20px;
  height: 20px;
  opacity: 0.7;
}

.sidebar-nav__item--active .sidebar-nav__icon {
  opacity: 1;
}
```

### Badges & Tags

```css
.badge {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  padding: var(--space-0.5) var(--space-2);
  font-size: var(--text-xs);
  font-weight: var(--font-semibold);
  border-radius: var(--radius-full);
}

.badge--default {
  background: var(--gray-100);
  color: var(--gray-700);
}

.badge--success {
  background: var(--success-100);
  color: var(--success-700);
}

.badge--warning {
  background: var(--warning-100);
  color: var(--warning-700);
}

.badge--danger {
  background: var(--danger-100);
  color: var(--danger-700);
}

.badge--info {
  background: var(--info-100);
  color: var(--info-700);
}

.badge--brand {
  background: var(--kompete-navy);
  color: var(--white);
}
```

### Form Elements

#### Input Field
```css
.input {
  width: 100%;
  padding: var(--space-3) var(--space-4);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  color: var(--gray-900);
  background: var(--white);
  border: 1px solid var(--gray-300);
  border-radius: var(--radius-md);
  transition: all 0.2s ease;
}

.input:focus {
  outline: none;
  border-color: var(--kompete-blue);
  box-shadow: 0 0 0 3px rgba(27, 75, 122, 0.1);
}

.input::placeholder {
  color: var(--gray-400);
}
```

#### Search Input
```css
.search-input {
  position: relative;
}

.search-input__icon {
  position: absolute;
  left: var(--space-4);
  top: 50%;
  transform: translateY(-50%);
  width: 20px;
  height: 20px;
  color: var(--gray-400);
  pointer-events: none;
}

.search-input__field {
  width: 100%;
  padding: var(--space-3) var(--space-4) var(--space-3) var(--space-12);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  color: var(--gray-900);
  background: var(--gray-50);
  border: 1px solid transparent;
  border-radius: var(--radius-lg);
  transition: all 0.2s ease;
}

.search-input__field:focus {
  outline: none;
  background: var(--white);
  border-color: var(--gray-300);
  box-shadow: var(--shadow-sm);
}
```

---

## Data Visualization

### Chart Design Principles

1. **Data-to-ink ratio**: Maximize data, minimize chart junk
2. **Clarity over cleverness**: Simple visualizations communicate faster
3. **Consistent scales**: Always start at zero for bar charts
4. **Meaningful colors**: Use semantic colors for positive/negative trends
5. **Readable labels**: Never rotate labels more than 45 degrees
6. **Accessible**: Design for colorblindness (use patterns as backup)

### Chart Type Selection Guide

| Data Type | Comparison | Trend Over Time | Distribution | Part of Whole | Correlation |
|-----------|------------|-----------------|--------------|---------------|-------------|
| Categorical | Bar Chart | - | - | Pie/Donut | - |
| Continuous | - | Line Chart | Histogram | Area Chart | Scatter Plot |
| Ranked | Horizontal Bar | - | - | Stacked Bar | - |
| Matrix | Heat Map | Sparklines | - | Treemap | Bubble Chart |

### Standard Chart Styles

#### Bar Chart Configuration
```css
.chart-bar {
  /* Bar styling */
  --bar-radius: 4px;
  --bar-min-width: 24px;
  --bar-max-width: 64px;
  --bar-gap: 8px;

  /* Grid */
  --grid-color: var(--gray-100);
  --grid-stroke-width: 1px;

  /* Labels */
  --label-color: var(--gray-500);
  --label-size: 12px;

  /* Values */
  --value-color: var(--gray-700);
  --value-size: 11px;
  --value-weight: 600;
}
```

#### Line Chart Configuration
```css
.chart-line {
  /* Line styling */
  --line-width: 2px;
  --line-cap: round;
  --line-join: round;

  /* Area fill */
  --area-opacity: 0.1;

  /* Points */
  --point-radius: 4px;
  --point-radius-hover: 6px;
  --point-fill: var(--white);
  --point-stroke-width: 2px;

  /* Grid */
  --grid-horizontal: true;
  --grid-vertical: false;
}
```

#### Gauge/Score Configuration
```css
.chart-gauge {
  /* Arc */
  --arc-background: var(--gray-100);
  --arc-width: 12px;
  --arc-cap: round;

  /* Score ranges */
  --range-low: var(--danger-500);
  --range-medium: var(--warning-500);
  --range-high: var(--success-500);

  /* Center value */
  --value-size: var(--text-3xl);
  --label-size: var(--text-sm);
}
```

### Competitive Analysis Visualizations

#### Positioning Map (2x2 Matrix)
```css
.positioning-map {
  width: 100%;
  aspect-ratio: 1;
  position: relative;
  background:
    linear-gradient(var(--gray-200) 1px, transparent 1px),
    linear-gradient(90deg, var(--gray-200) 1px, transparent 1px);
  background-size: 10% 10%;
  border: 1px solid var(--gray-200);
  border-radius: var(--radius-lg);
}

.positioning-map__quadrant-label {
  position: absolute;
  font-size: var(--text-xs);
  font-weight: var(--font-medium);
  color: var(--gray-400);
  text-transform: uppercase;
  letter-spacing: var(--tracking-wider);
}

.positioning-map__company {
  position: absolute;
  width: 48px;
  height: 48px;
  border-radius: var(--radius-full);
  background: var(--white);
  border: 2px solid;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: var(--text-xs);
  font-weight: var(--font-semibold);
  box-shadow: var(--shadow-md);
  transform: translate(-50%, -50%);
  transition: all 0.2s ease;
  cursor: pointer;
}

.positioning-map__company:hover {
  transform: translate(-50%, -50%) scale(1.1);
  box-shadow: var(--shadow-lg);
  z-index: 10;
}
```

#### Radar/Spider Chart
```css
.chart-radar {
  /* Web */
  --web-color: var(--gray-200);
  --web-stroke-width: 1px;
  --web-levels: 5;

  /* Area */
  --area-opacity: 0.2;
  --area-stroke-width: 2px;

  /* Points */
  --point-radius: 4px;

  /* Labels */
  --label-distance: 16px;
  --label-size: var(--text-xs);
}
```

#### Feature Comparison Heatmap
```css
.heatmap {
  --cell-size: 40px;
  --cell-gap: 2px;
  --cell-radius: var(--radius-sm);

  /* Color scale for scores 1-10 */
  --score-1: #FEE2E2;
  --score-2: #FECACA;
  --score-3: #FED7AA;
  --score-4: #FEF3C7;
  --score-5: #FEF9C3;
  --score-6: #D9F99D;
  --score-7: #BBF7D0;
  --score-8: #86EFAC;
  --score-9: #6EE7B7;
  --score-10: #34D399;
}
```

### Sparklines

```css
.sparkline {
  display: inline-flex;
  align-items: flex-end;
  height: 32px;
  gap: 2px;
}

.sparkline__bar {
  width: 4px;
  background: var(--data-blue);
  border-radius: 2px 2px 0 0;
  transition: background 0.15s ease;
}

.sparkline__bar:last-child {
  background: var(--kompete-navy);
}

.sparkline__bar--negative {
  background: var(--danger-300);
}

/* Line sparkline */
.sparkline-line {
  --stroke-width: 1.5px;
  --stroke-color: var(--data-blue);
  --fill-color: rgba(37, 99, 235, 0.1);
}
```

### Chart Annotations

```css
.chart-annotation {
  position: absolute;
  padding: var(--space-2) var(--space-3);
  background: var(--gray-900);
  color: var(--white);
  font-size: var(--text-xs);
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-lg);
  max-width: 200px;
  z-index: 100;
}

.chart-annotation::before {
  content: '';
  position: absolute;
  width: 8px;
  height: 8px;
  background: var(--gray-900);
  transform: rotate(45deg);
}

.chart-annotation--top::before {
  bottom: -4px;
  left: 50%;
  margin-left: -4px;
}
```

---

## Report Formatting

### Page Structure

#### Cover Page
```css
.report-cover {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  background: var(--gradient-brand);
  color: var(--white);
  padding: var(--space-16);
}

.report-cover__logo {
  margin-bottom: var(--space-12);
}

.report-cover__title {
  font-size: var(--text-5xl);
  font-weight: var(--font-bold);
  letter-spacing: var(--tracking-tighter);
  margin-bottom: var(--space-4);
}

.report-cover__subtitle {
  font-size: var(--text-xl);
  font-weight: var(--font-regular);
  opacity: 0.8;
  margin-bottom: var(--space-8);
}

.report-cover__meta {
  font-size: var(--text-sm);
  opacity: 0.6;
}
```

#### Executive Summary
```css
.executive-summary {
  background: var(--gray-50);
  padding: var(--space-12);
  border-radius: var(--radius-xl);
  margin-bottom: var(--space-12);
}

.executive-summary__headline {
  font-size: var(--text-2xl);
  font-weight: var(--font-semibold);
  color: var(--gray-900);
  margin-bottom: var(--space-6);
}

.executive-summary__grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: var(--space-6);
  margin-bottom: var(--space-8);
}

.executive-summary__insight {
  padding: var(--space-4);
  background: var(--white);
  border-radius: var(--radius-lg);
  border-left: 3px solid var(--kompete-blue);
}
```

#### Section Header
```css
.section-header {
  display: flex;
  align-items: center;
  gap: var(--space-4);
  padding-bottom: var(--space-4);
  border-bottom: 2px solid var(--gray-200);
  margin-bottom: var(--space-8);
}

.section-header__number {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  background: var(--kompete-navy);
  color: var(--white);
  font-size: var(--text-lg);
  font-weight: var(--font-bold);
  border-radius: var(--radius-full);
}

.section-header__title {
  font-size: var(--text-2xl);
  font-weight: var(--font-semibold);
  color: var(--gray-900);
}
```

### Content Blocks

#### Key Finding Block
```css
.key-finding {
  display: flex;
  gap: var(--space-4);
  padding: var(--space-6);
  background: var(--info-50);
  border-radius: var(--radius-lg);
  margin-bottom: var(--space-6);
}

.key-finding__icon {
  flex-shrink: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--info-500);
  color: var(--white);
  border-radius: var(--radius-md);
}

.key-finding__content {
  flex: 1;
}

.key-finding__title {
  font-size: var(--text-base);
  font-weight: var(--font-semibold);
  color: var(--gray-900);
  margin-bottom: var(--space-1);
}

.key-finding__text {
  font-size: var(--text-sm);
  color: var(--gray-600);
  line-height: var(--leading-relaxed);
}
```

#### Quote Block
```css
.quote-block {
  position: relative;
  padding: var(--space-6) var(--space-8);
  background: var(--white);
  border-left: 4px solid var(--kompete-blue);
  margin: var(--space-8) 0;
}

.quote-block__text {
  font-family: var(--font-serif);
  font-size: var(--text-lg);
  font-style: italic;
  color: var(--gray-700);
  line-height: var(--leading-relaxed);
}

.quote-block__attribution {
  margin-top: var(--space-4);
  font-size: var(--text-sm);
  color: var(--gray-500);
}
```

#### Data Point Callout
```css
.data-callout {
  display: inline-flex;
  flex-direction: column;
  align-items: center;
  padding: var(--space-4) var(--space-6);
  background: var(--white);
  border: 1px solid var(--gray-200);
  border-radius: var(--radius-lg);
  text-align: center;
}

.data-callout__value {
  font-family: var(--font-mono);
  font-size: var(--text-4xl);
  font-weight: var(--font-bold);
  color: var(--kompete-navy);
  line-height: 1;
}

.data-callout__label {
  font-size: var(--text-xs);
  font-weight: var(--font-medium);
  text-transform: uppercase;
  letter-spacing: var(--tracking-wider);
  color: var(--gray-500);
  margin-top: var(--space-2);
}
```

### Print Styles

```css
@media print {
  /* Reset for print */
  * {
    -webkit-print-color-adjust: exact !important;
    print-color-adjust: exact !important;
  }

  body {
    font-size: 10pt;
    line-height: 1.4;
    color: #000;
    background: #fff;
  }

  /* Page breaks */
  .page-break-before {
    page-break-before: always;
  }

  .page-break-after {
    page-break-after: always;
  }

  .avoid-break {
    page-break-inside: avoid;
  }

  /* Hide interactive elements */
  .no-print,
  button,
  .btn,
  .tab-nav,
  .search-input {
    display: none !important;
  }

  /* Optimize for paper */
  .card {
    border: 1px solid #ddd;
    box-shadow: none;
  }

  a {
    color: inherit;
    text-decoration: none;
  }

  /* Page margins */
  @page {
    margin: 0.75in;
    size: letter;
  }

  @page :first {
    margin-top: 0;
  }
}
```

---

## Motion & Interaction

### Animation Principles

1. **Purpose over decoration**: Every animation should serve a functional purpose
2. **Quick and subtle**: Most animations should be 150-300ms
3. **Natural easing**: Use ease-out for entrances, ease-in for exits
4. **Reduced motion**: Respect user preferences for reduced motion

### Timing Functions

```css
/* Easing curves */
--ease-out:       cubic-bezier(0.33, 1, 0.68, 1);      /* Deceleration */
--ease-in:        cubic-bezier(0.32, 0, 0.67, 0);      /* Acceleration */
--ease-in-out:    cubic-bezier(0.65, 0, 0.35, 1);      /* Smooth in and out */
--ease-bounce:    cubic-bezier(0.34, 1.56, 0.64, 1);   /* Slight overshoot */

/* Duration scale */
--duration-instant: 50ms;    /* Micro-interactions */
--duration-fast:    150ms;   /* Hover states */
--duration-normal:  250ms;   /* Standard transitions */
--duration-slow:    400ms;   /* Complex animations */
--duration-slower:  600ms;   /* Page transitions */
```

### Transition Classes

```css
/* Fade */
.transition-fade {
  transition: opacity var(--duration-normal) var(--ease-out);
}

/* Scale */
.transition-scale {
  transition: transform var(--duration-normal) var(--ease-out);
}

/* Slide */
.transition-slide {
  transition: transform var(--duration-normal) var(--ease-out),
              opacity var(--duration-normal) var(--ease-out);
}

/* Color */
.transition-color {
  transition: color var(--duration-fast) var(--ease-out),
              background-color var(--duration-fast) var(--ease-out),
              border-color var(--duration-fast) var(--ease-out);
}

/* All (use sparingly) */
.transition-all {
  transition: all var(--duration-normal) var(--ease-out);
}
```

### Animation Keyframes

```css
/* Fade in */
@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

/* Fade in up */
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(16px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* Fade in scale */
@keyframes fadeInScale {
  from {
    opacity: 0;
    transform: scale(0.95);
  }
  to {
    opacity: 1;
    transform: scale(1);
  }
}

/* Slide in from right */
@keyframes slideInRight {
  from {
    opacity: 0;
    transform: translateX(24px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

/* Pulse (for loading states) */
@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

/* Spin (for loading indicators) */
@keyframes spin {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}
```

### Interaction States

```css
/* Hover lift */
.hover-lift {
  transition: transform var(--duration-fast) var(--ease-out),
              box-shadow var(--duration-fast) var(--ease-out);
}

.hover-lift:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-md);
}

/* Hover glow */
.hover-glow {
  transition: box-shadow var(--duration-fast) var(--ease-out);
}

.hover-glow:hover {
  box-shadow: var(--shadow-blue);
}

/* Press down */
.press-down:active {
  transform: scale(0.98);
}
```

### Reduced Motion

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## Accessibility

### Color Contrast Requirements

| Element | Minimum Ratio | Our Target |
|---------|---------------|------------|
| Body text (gray-700 on white) | 4.5:1 | 6.14:1 |
| Large text (gray-600 on white) | 3:1 | 4.48:1 |
| UI components | 3:1 | 4.5:1 |
| Graphics | 3:1 | 4.5:1 |

### Focus States

```css
/* Default focus ring */
:focus-visible {
  outline: 2px solid var(--kompete-blue);
  outline-offset: 2px;
}

/* Custom focus for buttons */
.btn:focus-visible {
  outline: none;
  box-shadow: 0 0 0 3px rgba(27, 75, 122, 0.3);
}

/* Remove default outline when using custom */
:focus:not(:focus-visible) {
  outline: none;
}
```

### Screen Reader Utilities

```css
/* Visually hidden but accessible */
.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip: rect(0, 0, 0, 0);
  white-space: nowrap;
  border: 0;
}

/* Show on focus for skip links */
.sr-only-focusable:focus {
  position: static;
  width: auto;
  height: auto;
  padding: var(--space-2) var(--space-4);
  margin: 0;
  overflow: visible;
  clip: auto;
  white-space: normal;
}
```

### ARIA Patterns

```html
<!-- Tab panel -->
<div role="tablist" aria-label="Report sections">
  <button role="tab" aria-selected="true" aria-controls="panel-1">
    Executive Summary
  </button>
  <button role="tab" aria-selected="false" aria-controls="panel-2">
    Market Analysis
  </button>
</div>

<!-- Expandable section -->
<button aria-expanded="false" aria-controls="content-1">
  View Details
</button>
<div id="content-1" aria-hidden="true">
  Expanded content here
</div>

<!-- Live region for updates -->
<div aria-live="polite" aria-atomic="true">
  Report generated successfully
</div>
```

---

## Implementation Guidelines

### CSS Architecture

We use a modified BEM (Block Element Modifier) methodology:

```css
/* Block */
.card { }

/* Element */
.card__header { }
.card__body { }
.card__footer { }

/* Modifier */
.card--featured { }
.card--compact { }

/* State */
.card.is-loading { }
.card.is-expanded { }
```

### CSS Custom Properties Structure

```css
:root {
  /* 1. Colors */
  /* 2. Typography */
  /* 3. Spacing */
  /* 4. Layout */
  /* 5. Shadows */
  /* 6. Borders */
  /* 7. Animations */
  /* 8. Z-index scale */
}
```

### Z-Index Scale

```css
--z-base:      0;
--z-dropdown:  1000;
--z-sticky:    1020;
--z-fixed:     1030;
--z-modal-bg:  1040;
--z-modal:     1050;
--z-popover:   1060;
--z-tooltip:   1070;
--z-toast:     1080;
```

### File Structure

```
/styles
  /base
    _reset.css
    _typography.css
    _utilities.css
  /components
    _buttons.css
    _cards.css
    _tables.css
    _charts.css
    _navigation.css
    _forms.css
  /layouts
    _report.css
    _grid.css
    _sections.css
  /themes
    _light.css
    _dark.css (future)
    _print.css
  main.css (imports all)
```

### Performance Guidelines

1. **Minimize repaints**: Animate only `transform` and `opacity` when possible
2. **Use CSS containment**: Add `contain: content` to card components
3. **Optimize selectors**: Avoid deep nesting (max 3 levels)
4. **Reduce layout shifts**: Always specify dimensions for images and charts
5. **Lazy load**: Defer non-critical CSS and images below the fold

### Browser Support

| Browser | Minimum Version |
|---------|-----------------|
| Chrome | 88+ |
| Firefox | 85+ |
| Safari | 14+ |
| Edge | 88+ |

### Quality Checklist

Before shipping any component, verify:

- [ ] Works at 200% zoom
- [ ] Keyboard navigable
- [ ] Screen reader tested
- [ ] Color contrast passes WCAG AA
- [ ] Responsive at all breakpoints
- [ ] Print styles verified
- [ ] Animations respect reduced motion
- [ ] Loading states implemented
- [ ] Error states implemented
- [ ] Empty states implemented

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 2.0 | Feb 2026 | Complete redesign for enterprise launch |
| 1.5 | Jan 2026 | Added chart components |
| 1.0 | Dec 2025 | Initial design system |

---

**Kompete.ai Design System** | Crafted with precision for enterprise competitive intelligence

*For questions or contributions, contact design@kompete.ai*
