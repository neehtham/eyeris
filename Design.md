---
name: Therapeutic Clarity
colors:
  surface: '#faf8ff'
  surface-dim: '#d2d9f4'
  surface-bright: '#faf8ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f3ff'
  surface-container: '#eaedff'
  surface-container-high: '#e2e7ff'
  surface-container-highest: '#dae2fd'
  on-surface: '#131b2e'
  on-surface-variant: '#3d4947'
  inverse-surface: '#283044'
  inverse-on-surface: '#eef0ff'
  outline: '#6d7a77'
  outline-variant: '#bcc9c6'
  surface-tint: '#006a61'
  primary: '#00685f'
  on-primary: '#ffffff'
  primary-container: '#008378'
  on-primary-container: '#f4fffc'
  inverse-primary: '#6bd8cb'
  secondary: '#006b5e'
  on-secondary: '#ffffff'
  secondary-container: '#96f3e1'
  on-secondary-container: '#007164'
  tertiary: '#525e5c'
  on-tertiary: '#ffffff'
  tertiary-container: '#6b7775'
  on-tertiary-container: '#f3fffc'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#89f5e7'
  primary-fixed-dim: '#6bd8cb'
  on-primary-fixed: '#00201d'
  on-primary-fixed-variant: '#005049'
  secondary-fixed: '#96f3e1'
  secondary-fixed-dim: '#7ad7c6'
  on-secondary-fixed: '#00201b'
  on-secondary-fixed-variant: '#005046'
  tertiary-fixed: '#d8e5e2'
  tertiary-fixed-dim: '#bcc9c6'
  on-tertiary-fixed: '#121e1c'
  on-tertiary-fixed-variant: '#3d4947'
  background: '#faf8ff'
  on-background: '#131b2e'
  surface-variant: '#dae2fd'
typography:
  display-lg:
    fontFamily: Manrope
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Manrope
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Manrope
    fontSize: 28px
    fontWeight: '600'
    lineHeight: 36px
  headline-md:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  body-lg:
    fontFamily: Manrope
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 30px
  body-md:
    fontFamily: Manrope
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 26px
  label-md:
    fontFamily: Manrope
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Manrope
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 8px
  gutter-desktop: 24px
  margin-desktop: 80px
  gutter-mobile: 16px
  margin-mobile: 20px
  container-max: 1200px
---

## Brand & Style

The design system is centered on the concept of "Visual Sanctuary." It targets users experiencing digital eye strain, requiring a UI that feels like a relief rather than an additional cognitive load. The personality is clinical yet empathetic—balancing the authority of a healthcare professional with the approachability of a wellness companion.

The style leverages **Corporate Modernism** with a **Tactile** softness. It prioritizes low-glare surfaces, generous negative space to reduce visual noise, and a steady rhythmic layout that guides the eye without effort. The emotional goal is to evoke a sense of cooling, quiet, and recovery.

## Colors

This design system utilizes a palette optimized for low ocular fatigue. 

- **Primary (Soothing Teal):** Used for therapeutic actions, progress indicators, and primary brand touchpoints. It provides a calming focal point.
- **Secondary (Soft Mint):** Employed for supportive elements, success states, and subtle highlights.
- **Tertiary (Mint Wash):** Reserved for large surface areas to provide a hint of cool tinting, further reducing the harshness of pure white.
- **Neutral (Deep Navy):** Specifically chosen for text to ensure high contrast without the vibrating effect of pure black on white. 
- **Background (Off-White):** A soft, slightly warm grey-white base to minimize glare and blue-light perception.

## Typography

Typography is the cornerstone of accessibility in this design system. We utilize **Manrope** for its modern, geometric clarity and open apertures, which aid legibility at all sizes.

To combat eye fatigue, the system employs a **generous line height (1.5x - 1.6x)** across all body copy. Headlines are kept tight and authoritative but use a medium-to-bold weight rather than heavy black weights to avoid excessive ink-to-surface contrast. Letter spacing is slightly increased for labels to ensure quick scanning without squinting.

## Layout & Spacing

The layout philosophy follows a **fixed grid model** on desktop and a **fluid grid** on mobile, emphasizing a single-column focal path whenever possible to minimize eye movement.

- **Desktop:** A 12-column grid with a 1200px max-width. Large 80px side margins ensure the content remains in the central "comfort zone" of the user's vision.
- **Mobile:** A 4-column grid with 20px margins. 
- **Spacing Rhythm:** An 8px linear scale is used. Components are separated by "breathing room" (32px or 48px increments) to prevent visual crowding, which can lead to cognitive fatigue.

## Elevation & Depth

Hierarchy is established through **Ambient Shadows** and **Tonal Layering**. We avoid harsh black shadows in favor of soft, diffused shadows tinted with the Deep Navy neutral color at low opacities (8-12%).

- **Level 0 (Base):** Off-White background.
- **Level 1 (Cards):** Pure white surfaces with a soft 1px border (#E2E8F0) and a subtle blur.
- **Level 2 (Interactive):** Elements that require immediate attention (like active exercise cards) use a secondary soft shadow with a 16px blur radius to appear "lifted" and easily identifiable.
- **Level 3 (Modals):** High-diffusion shadows with a background backdrop blur (8px) to focus the user’s eye on the foreground task while muting background noise.

## Shapes

The shape language is organic and approachable. This design system utilizes **Rounded (0.5rem)** corners as the standard for all interactive elements and containers. 

Larger containers like cards use **1rem (rounded-lg)**, and decorative elements or progress trackers use **1.5rem (rounded-xl)**. The absence of sharp 90-degree angles reduces the "clinical coldness" and makes the interface feel safer and more inviting for a wellness application.

## Components

- **Buttons:** Primary buttons use a solid Teal fill with white text. Secondary buttons use a Teal outline with a Soft Mint hover state. All buttons feature a 0.5rem radius and a minimum height of 48px for easy interaction.
- **Input Fields:** Use a subtle Off-White fill with a 1px border. On focus, the border transitions to Teal with a soft outer glow to clearly indicate the active input without harsh color shifts.
- **Exercise Cards:** These are the primary interface for physiotherapy. They feature high-contrast icons, 1rem rounded corners, and a "Progress Mint" accent bar at the bottom to show completion status.
- **Chips/Tags:** Used for categorizing eye symptoms (e.g., "Dryness," "Strain"). These are pill-shaped with a Soft Mint background and Deep Navy text, ensuring they are legible but secondary in hierarchy.
- **Progress Indicators:** Circular rings using a thick Teal stroke for the active value and a Soft Mint stroke for the remaining track, providing a clear visual representation of therapy goals.
- **Navigation:** A bottom navigation bar on mobile with oversized icons and labels, ensuring the most frequent actions are always within the "thumb zone" to minimize physical and visual searching.
