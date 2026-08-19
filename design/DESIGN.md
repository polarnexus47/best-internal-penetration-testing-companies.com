---
name: Sentinel Intelligence
colors:
  surface: '#f7f9fb'
  surface-dim: '#d8dadc'
  surface-bright: '#f7f9fb'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f4f6'
  surface-container: '#eceef0'
  surface-container-high: '#e6e8ea'
  surface-container-highest: '#e0e3e5'
  on-surface: '#191c1e'
  on-surface-variant: '#3c4a46'
  inverse-surface: '#2d3133'
  inverse-on-surface: '#eff1f3'
  outline: '#6c7a76'
  outline-variant: '#bbcac4'
  surface-tint: '#006b5c'
  primary: '#006b5c'
  on-primary: '#ffffff'
  primary-container: '#00bfa5'
  on-primary-container: '#00473c'
  inverse-primary: '#44ddc1'
  secondary: '#515f78'
  on-secondary: '#ffffff'
  secondary-container: '#d2e0fe'
  on-secondary-container: '#55637d'
  tertiary: '#4f5e80'
  on-tertiary: '#ffffff'
  tertiary-container: '#9aaacf'
  on-tertiary-container: '#2f3e5e'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#68fadd'
  primary-fixed-dim: '#44ddc1'
  on-primary-fixed: '#00201a'
  on-primary-fixed-variant: '#005145'
  secondary-fixed: '#d6e3ff'
  secondary-fixed-dim: '#b9c7e4'
  on-secondary-fixed: '#0d1c32'
  on-secondary-fixed-variant: '#39475f'
  tertiary-fixed: '#d8e2ff'
  tertiary-fixed-dim: '#b6c6ed'
  on-tertiary-fixed: '#091b39'
  on-tertiary-fixed-variant: '#374767'
  background: '#f7f9fb'
  on-background: '#191c1e'
  surface-variant: '#e0e3e5'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.05em
  data-tabular:
    fontFamily: Inter
    fontSize: 15px
    fontWeight: '500'
    lineHeight: 20px
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  base: 8px
  section-gap: 80px
  content-gap: 32px
  gutter: 24px
  container-max: 1200px
---

## Brand & Style

The design system is engineered for high-trust cybersecurity analysis, balancing technical authority with approachable guidance. It targets enterprise decision-makers and C-suite executives who require clarity in a complex threat landscape.

The aesthetic follows a **Modern Corporate Minimalism** approach. It leverages expansive whitespace to reduce cognitive load and emphasizes precision through strict grid alignment. To prevent the interface from feeling sterile, the system integrates friendly, flat-design illustrations (inspired by the "Astra" style)—character-driven guides that assist users through data-heavy comparisons and ranking methodologies. The overall mood is "expensive," stable, and secure.

## Colors

The palette is anchored in a foundation of **Deep Navy (#0A192F)** and **Space Blue (#112240)**, colors traditionally associated with stability and institutional intelligence. 

- **Primary (Security Green):** #00BFA5 is used exclusively for primary actions, success states, and critical "Secure" indicators. It provides a vibrant, high-contrast signal against the darker navy.
- **Surface Strategy:** The system uses a clean white background for content readability, with the secondary/tertiary navies reserved for sidebars, headers, and footer sections to create a structural "frame."
- **Functional Grays:** A range of cool-toned neutrals handles borders and secondary text to maintain a low-noise environment.

## Typography

**Inter** is the sole typeface, chosen for its exceptional legibility in data-heavy environments and its neutral, systematic character.

- **Authority through Weight:** Headlines use Bold (700) and Semi-bold (600) weights with slight negative letter-spacing to create a "dense" and authoritative feel.
- **Information Hierarchy:** Section labels use a tracked-out, uppercase style to clearly demarcate page segments without adding visual weight.
- **Readability:** Body copy maintains a generous line height (1.5x - 1.6x) to ensure long-form reviews and company descriptions remain accessible.

## Layout & Spacing

The system employs a **Fixed Grid** philosophy for desktop to maintain the "editorial" feel of a high-end publication, transitioning to a fluid model for mobile.

- **Desktop:** 12-column grid, 1200px max-width, 24px gutters.
- **Vertical Rhythm:** Large 80px gaps between major sections ensure the "minimalist and spacious" requirement is met.
- **Comparison Views:** Tables and ranking lists utilize a "Comfortable" density, with a minimum of 16px padding within cells to prevent data from feeling cramped.
- **Responsive Behavior:** On mobile, margins reduce to 16px and complex tables reflow into "Card-stack" views to maintain usability.

## Elevation & Depth

Depth is used sparingly to maintain the minimalist aesthetic. This design system favors **Low-contrast outlines** over heavy shadows.

- **Cards & Containers:** Use a 1px border (#E2E8F0) with a very subtle, diffused shadow (0px 4px 20px rgba(10, 25, 47, 0.03)) to lift them slightly from the background.
- **Interactive States:** On hover, cards may increase their shadow depth slightly and shift the border color to the primary teal.
- **Layering:** The deep navy sidebar or header should feel anchored, while content cards float above on the white/light-gray background.

## Shapes

The shape language is **Soft (0.25rem - 0.75rem)**. 

- **Precision:** Most functional elements like input fields and buttons use a 4px (0.25rem) radius to feel sharp and precise.
- **Friendliness:** The illustrations and "Guide" tooltips use larger radii (rounded-lg/xl) to signal a more approachable, human tone that contrasts with the rigid data structures.
- **Indicators:** Security scores and badges may use full pill-shapes (rounded-full) to stand out as distinct UI objects.

## Components

- **Ranking Lists:** Each entry is housed in a white card with a subtle border. The rank number should be prominent, using the Secondary Navy in a Bold weight.
- **Comparison Tables:** Header rows use the Secondary Navy background with white text. Alternating row stripes are avoided; instead, 1px horizontal dividers are used for a cleaner look.
- **Primary Buttons:** Solid #00BFA5 background with White text. No gradients. Subtle lift on hover.
- **Secondary Buttons:** Transparent background with #0A192F border and text.
- **Security Badges:** High-contrast tags (e.g., "Verified," "Top Rated") using the primary teal at 10% opacity with solid teal text.
- **Astra Assistants:** Small, flat-design character illustrations placed near complex data points or CTA sections (e.g., "Need help choosing?"). They should be static or use very subtle hover animations.