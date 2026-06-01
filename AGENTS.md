# Antigravity Agent Guidelines & Design System Template

## 1. Premium Aesthetics & Design System (WOW Factor)
- **Glassmorphism**: Use backdrop-blur (`backdrop-blur-md`) and transparent backgrounds (`bg-white/80` or `bg-slate-900/80`).
- **Dynamic Gradients**: Mix tailored HSL colors (e.g. indigo, violet, cyan) instead of using flat, boring colors.
- **Modern Typography**: Import and use premium Google Fonts (e.g. Outfit, Inter, Plus Jakarta Sans) for headings and body.
- **Visual Feedback & Micro-animations**:
  - Every interactive/clickable element MUST have the `cursor-pointer` class.
  - Apply smooth transitions on hover: `transition-all duration-300 ease-in-out`.
  - Never use scale transforms that cause layout shifts on hover.
- **Clean SVG Icons**: Never use emojis (🚀, ⚙️, etc.) as UI icons. Use clean SVG icons (Lucide or Heroicons).
- **Modo Claro/Escuro**: Always style both modes with proper contrast. Use subtle borders (`border-slate-200` in light, `border-white/10` in dark).

## 2. Core Implementation Workflow
1. **Research & Plan**: Analyze requirements, run design system searches, and document the implementation plan in `implementation_plan.md`.
2. **Execute Checklist**: Mark items as completed in `task.md` as you code.
3. **Verify**: Ensure the layout is responsive (from 375px to 1440px), check contrast, and prevent any horizontal scroll on mobile. Document the changes in `walkthrough.md`.

## 3. SEO & Accessibility (a11y)
- Keep page titles and meta descriptions descriptive.
- Enforce semantic HTML5 tags and clean headings structure (only one `<h1>`).
- Ensure all interactive elements have unique IDs for easy testing.
