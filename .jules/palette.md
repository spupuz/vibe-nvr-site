## 2024-05-14 - Redundant Screen Reader Announcements for Icons
**Learning:** Decorative icons (like `<ion-icon>`) nested inside interactive buttons can be redundantly announced by screen readers if the parent button already provides an accessible `aria-label`.
**Action:** Always add `aria-hidden="true"` to decorative icon elements nested inside interactive buttons to prevent redundant screen reader announcements when the parent button already provides an accessible `aria-label`.

## 2024-05-15 - Missing Active States for Interactive Elements
**Learning:** For mobile and pointer interactions, relying solely on CSS `:hover` and `:focus-visible` is insufficient. Adding an `:active` pseudo-class ensures immediate tactile visual feedback during tap or click events.
**Action:** Always pair CSS `:hover` and `:focus-visible` pseudo-classes with an `:active` state (e.g., via `transform` or `box-shadow` changes) to provide immediate tactile visual feedback for pointer and touch interactions.
## 2024-05-24 - Accessibility for Image-Only Links
**Learning:** Anchor tags (`<a>`) that exclusively contain images or decorative icons (such as GitHub stat badges or 'Buy Me A Coffee' buttons) can lack context for screen readers and missing tooltips for mouse users, making them less accessible and discoverable.
**Action:** Always add explicit `aria-label` and `title` attributes to such anchor tags to ensure they are fully accessible to screen readers and offer descriptive tooltips for all users.

## 2026-09-21 - Accessibility for Dynamically Generated Icons
**Learning:** Decorative icons (like `<ion-icon>`) that are dynamically generated via JavaScript and injected into the DOM may lack the `aria-hidden="true"` attribute if not explicitly set during creation, causing screen readers to announce them redundantly.
**Action:** Always ensure that dynamically created decorative elements have `aria-hidden="true"` explicitly set via `setAttribute` before appending them to the DOM.

## 2024-09-24 - Inline Copy to Clipboard Feedback
**Learning:** Users often copy installation commands from code blocks. Providing an inline copy button without external dependencies improves UX, but it must include immediate visual feedback (like an icon change and aria-label update) to confirm the action succeeded.
**Action:** When adding copy-to-clipboard buttons, use native `navigator.clipboard.writeText` and temporarily update the button's icon (e.g., to a checkmark) and `aria-label` for ~2 seconds to provide accessible, immediate confirmation of success.

## 2024-09-25 - Redundant Announcements for Images in Descriptive Links
**Learning:** Images with `alt` text nested inside anchor tags (`<a>`) that already have an explicit `aria-label` (or adjacent descriptive text) cause screen readers to announce the link's purpose redundantly, degrading the auditory UX.
**Action:** Always set `alt=""` and `aria-hidden="true"` on images nested inside links if the parent link already provides an explicit `aria-label` or contains adjacent descriptive text that fully conveys the link's purpose.

## 2026-10-06 - Dynamic Error State Buttons Accessibility
**Learning:** Buttons dynamically generated via JavaScript to handle error states (e.g., 'Retry' buttons after API failures) often lack critical accessibility attributes like `aria-label` and `title` because they are constructed purely for functional recovery rather than being part of the static, templated HTML.
**Action:** When creating interactive elements (like 'Retry' buttons) dynamically via `document.createElement`, always use `setAttribute` to add appropriate `aria-label` and `title` attributes before appending them to the DOM to ensure they are accessible to screen readers and mouse users.

## 2024-10-14 - Accessibility for Logo Anchor Links
**Learning:** Main logo anchor links acting as 'Home' buttons (e.g., `href="#"`) can benefit from explicit `aria-label` and `title` attributes to improve screen reader discoverability and provide tooltips for mouse users, even if the link already contains visible text.
**Action:** Always add explicit `aria-label` and `title` attributes (e.g., 'VibeNVR Home') to main logo anchor links acting as 'Home' buttons to ensure they are fully accessible to screen readers and offer descriptive tooltips for mouse users.

## 2026-10-16 - Add Active State to Theme Toggle Button
**Learning:** The theme toggle button in the header (`.site-theme-toggle`) lacked an `:active` pseudo-class, which is necessary for tactile visual feedback during tap or click events, especially on mobile devices.
**Action:** Added `.site-theme-toggle:active { transform: scale(0.95); box-shadow: var(--shadow-sm); }` to provide immediate tactile feedback when the user interacts with the button.

## 2026-10-19 - Dynamic Alt Text for Lightbox Modals
**Learning:** Generic alt text (like "Enlarged view") on reusable lightbox modal images deprives screen reader users of context, making it impossible to know which image was expanded.
**Action:** Always dynamically update the `alt` text of the lightbox image element to match the specific context or description of the thumbnail that was activated.

## 2024-10-23 - Interactive States for Reused Components
**Learning:** Scoping interactive pseudo-classes (like `:hover`, `:active`) to specific sections (e.g., `#support .support-btn`) prevents components from receiving essential tactile visual feedback when reused elsewhere (like in a `.hero` section).
**Action:** Always declare interactive states for reusable UI elements (like `.support-btn` or `.badge-link`) globally rather than scoping them tightly to specific layout containers.

## 2026-11-09 - Respecting User Preferences for Motion
**Learning:** Decorative animations (like scroll reveals, zooming lightboxes, and shimmer loaders) can cause discomfort or nausea for users with vestibular disorders. The site lacked support for the OS-level `prefers-reduced-motion` setting, meaning these users were subjected to potentially harmful animations.
**Action:** Always include a global `@media (prefers-reduced-motion: reduce)` CSS block that nullifies `animation-duration`, `transition-duration`, and enforces `scroll-behavior: auto` to respect users' accessibility preferences regarding motion.
## 2026-11-11 - Remove generic alt text from Lightbox
**Learning:** Using generic alt text like "Enlarged view" on expanded images deprives screen reader users of context.
**Action:** Dynamically updated the alt attribute of the expanded image element to match the specific context or description of the thumbnail that was activated, and defaulted to an empty string to avoid generic fallbacks.

## 2026-12-19 - Fix skipped heading levels without changing visuals
**Learning:** Section subheadings in architecture, docs and roadmap used `<h4>` directly under `<h2>`, skipping `<h3>` and breaking the screen-reader heading outline. Because `style.css` only sets an explicit `font-size` for `h1`–`h3`, blindly renaming `h4` → `h3` enlarges those headings from the browser-default 1em to 1.5rem — a visual regression.
**Action:** When promoting headings to fix hierarchy, add a scoped rule (e.g. `#section h3 { font-size: 1rem; }`) that pins the original size so semantics improve while the rendered design stays identical.
