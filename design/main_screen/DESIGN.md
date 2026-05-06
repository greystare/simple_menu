---
name: Verdant Bistro
colors:
  surface: '#f3fcf0'
  surface-dim: '#d3ddd1'
  surface-bright: '#f3fcf0'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#edf6ea'
  surface-container: '#e7f0e4'
  surface-container-high: '#e2ebdf'
  surface-container-highest: '#dce5d9'
  on-surface: '#151d16'
  on-surface-variant: '#3c4a3d'
  inverse-surface: '#2a322b'
  inverse-on-surface: '#eaf3e7'
  outline: '#6c7b6c'
  outline-variant: '#bbcbba'
  surface-tint: '#006d34'
  primary: '#006d34'
  on-primary: '#ffffff'
  primary-container: '#39e079'
  on-primary-container: '#005e2c'
  inverse-primary: '#3ce27b'
  secondary: '#55624f'
  on-secondary: '#ffffff'
  secondary-container: '#d9e7ce'
  on-secondary-container: '#5b6854'
  tertiary: '#895023'
  on-tertiary: '#ffffff'
  tertiary-container: '#ffb47e'
  on-tertiary-container: '#794417'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#62ff95'
  primary-fixed-dim: '#3ce27b'
  on-primary-fixed: '#00210b'
  on-primary-fixed-variant: '#005225'
  secondary-fixed: '#d9e7ce'
  secondary-fixed-dim: '#bdcbb3'
  on-secondary-fixed: '#131e0f'
  on-secondary-fixed-variant: '#3e4a38'
  tertiary-fixed: '#ffdcc5'
  tertiary-fixed-dim: '#ffb783'
  on-tertiary-fixed: '#301400'
  on-tertiary-fixed-variant: '#6c3a0d'
  background: '#f3fcf0'
  on-background: '#151d16'
  surface-variant: '#dce5d9'
typography:
  display-bold:
    fontFamily: Plus Jakarta Sans
    fontSize: 1.25rem
    fontWeight: '700'
    lineHeight: '1.2'
    letterSpacing: -0.015em
  title-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 1.125rem
    fontWeight: '700'
    lineHeight: '1.2'
  body-base:
    fontFamily: Plus Jakarta Sans
    fontSize: 1rem
    fontWeight: '400'
    lineHeight: '1.5'
  body-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 0.875rem
    fontWeight: '600'
    lineHeight: '1.4'
  caption-xs:
    fontFamily: Plus Jakarta Sans
    fontSize: 0.75rem
    fontWeight: '400'
    lineHeight: '1.4'
  tag-uppercase:
    fontFamily: Plus Jakarta Sans
    fontSize: 10px
    fontWeight: '700'
    lineHeight: '1'
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  container-max: 430px
  edge-margin: 1rem
  section-gap: 1.5rem
  item-gap: 0.75rem
  touch-target: 3rem
---

## Brand & Style
The brand identity is centered on "Freshness, Vitality, and Conscious Dining." It targets a health-conscious, modern urban demographic that values quality ingredients and transparency. 

The design style is **Corporate / Modern** with a strong leaning toward **Minimalism**. It uses a "clean-plate" philosophy: heavy whitespace, a restricted but vibrant color palette, and high-quality photography to let the food speak for itself. The interface feels light and breathable, utilizing subtle depth and high-quality typography to create a premium, approachable atmosphere.

## Colors
The palette is rooted in botanical greens and crisp neutrals. 
- **Primary (#39E079):** A high-energy, "living" green used for calls to action, highlights, and status indicators.
- **Secondary (#111C0D):** A deep, forest-black used for primary text and high-contrast UI elements like the floating cart.
- **Neutral/Surface:** The background uses a slightly desaturated off-white (#F6F8F7) to reduce glare and feel more organic than pure white.
- **Semantic Accents:** Subdued blues and oranges are used exclusively for dietary tags (Gluten-Free, Spicy) to ensure they are legible without competing with the primary brand color.

## Typography
We use **Plus Jakarta Sans** across all levels to maintain a soft, welcoming, and optimistic feel. 
- **Headlines:** Use tight tracking and bold weights to create a strong visual anchor.
- **Content:** Body text uses a generous line height (1.5) for readability, specifically for ingredient descriptions.
- **Functional Labels:** Tags and status indicators use uppercase styling with increased letter spacing to provide a distinct visual texture compared to descriptive text.

## Layout & Spacing
The system follows a **Mobile-First Fixed Grid** logic, optimized for a 430px width (iPhone Pro Max standard). 
- **Margins:** A consistent 16px (1rem) side margin is maintained for all main content.
- **Rhythm:** Vertical spacing is used to group related items (12px between cards) while larger gaps (24px-32px) define new sections.
- **Interactive zones:** All buttons and touch-points aim for a minimum 48px height to ensure accessibility in a high-activity environment (like a busy restaurant).

## Elevation & Depth
The system uses a mix of **Tonal Layers** and **Ambient Shadows** to create a structured hierarchy:
- **Level 0 (Background):** The base layer (#F6F8F7).
- **Level 1 (Cards/Inputs):** Pure white (#FFFFFF) with a very soft, diffused shadow (`shadow-sm`) and a subtle 1px border (#F1F5F9) to define edges against the off-white background.
- **Level 2 (Floating Elements):** The bottom cart bar and primary buttons use higher-contrast backgrounds and deeper shadows (`shadow-xl` or `shadow-2xl`) to appear "above" the scrollable content.
- **Glassmorphism:** The Header uses a backdrop-blur (80% opacity) to maintain context while scrolling.

## Shapes
The shape language is **Rounded**, reflecting the organic nature of the brand.
- **Standard Cards/Inputs:** 12px (rounded-xl) for a friendly but structured look.
- **Buttons/Chips:** Full pill-shape (9999px) for primary actions to make them feel "clickable" and distinct from layout containers.
- **Product Media:** 8px (rounded-lg) for food photos to maintain a slight structure while softening the corners.

## Components
- **Buttons:** Primary buttons are pill-shaped, using the secondary color (#111C0D) or primary green. Ghost buttons for secondary actions use a light tint (Primary 20% opacity).
- **Chips:** Used for category filtering. Active state: Primary background, dark text. Inactive state: White background, subtle border, dark text.
- **Inputs:** Search bars use a rounded-xl (12px) corner radius, white background, and no-border (shadow-only) styling to look modern and integrated.
- **Cards:** Horizontal layout for menu items. Image on the left (fixed square), content on the right. Includes a small '+' button in the bottom right corner as the primary conversion point.
- **Floating Cart:** A persistent, high-contrast bar at the bottom containing selection summary and a "View Cart" button. It should use a dark background in light mode to stand out.
- **Badges:** Small, uppercase-only tags inside cards with light tinted backgrounds corresponding to the category (e.g., green for Vegan, blue for GF).