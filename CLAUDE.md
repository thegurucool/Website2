# theGurucool.ai — Website

## What This Is

thegurucool.ai is an AI-powered, competency-based professional development platform for teachers and educators in schools, colleges and institutions. The website is a static multi-file HTML site with no build tools, no frameworks, and no dependencies beyond Google Fonts.

---

## File Structure

```
/
├── index.html          # Home page
├── teachers.html       # /teachers — product page for teachers
├── schools.html        # /schools — product page for school leaders
├── blog.html           # Blog index (all posts listed)
├── style.css           # Shared stylesheet — all pages link to this
├── CLAUDE.md           # This file
└── posts/
    ├── ai-6-hours.html
    ├── ai-asian-classrooms.html
    ├── philippines-deped.html
    ├── teachers-financial.html
    ├── vietnam-reform.html
    ├── singapore-teachers.html
    ├── india-burnout.html
    ├── did-anyone-learn.html
    ├── homework-broken.html
    └── mandatory-cpd-teacher-professional-development-industries.html
```

All pages share the same nav: **Home · For Teachers · For Schools · Blog · Log in / Sign Up (CTA)**. The CTA links to https://app.thegurucool.ai/signup. School pages link to the demo form at `/schools#book-a-demo`.

---

## Brand

The source of truth for positioning and copy rules is `thegurucool-brand-positioning - Nov.md` in the Business OS folder (`/Users/mayyang/Desktop/thegurucool/Business OS/`). Read it before editing user-facing copy. Key rules: say "AI competency" not "AI skills" or "AI readiness"; no verified/QR/blockchain credential claims; no hiring language; never use the "K-12" label (describe the audience as teachers and educators in schools, colleges and institutions); no UNESCO alignment claims; no session length; never publish the 14 competency titles or proficiency level names.

### Colours
```css
--black:     #111111   /* primary background, nav, footer */
--orange:    #FF7F50   /* brand coral — buttons, links, highlights */
--orange-rgb: 255,127,80  /* for rgba(var(--orange-rgb), alpha) */
--white:     #FFFFFF
--paper:     #FAFAFA   /* light section backgrounds */
--chalk:     #F0EDE8   /* text on dark backgrounds */
--chalk-dim: rgba(240,237,232,0.55)  /* subdued text on dark */
--mid:       #888888   /* body text on light backgrounds */
```

Coral is defined once in `style.css` as `--orange` / `--orange-rgb`. Never hard-code the hex or rgb values in pages; use `var(--orange)` or `rgba(var(--orange-rgb), alpha)`. (`getting-started-standalone.html` doesn't load style.css, so it keeps its own copy of the token.)

**Contrast:** use black text (`var(--black)`) on coral buttons, badges and small labels. White on coral is only allowed for large, bold text (24px+ regular or 18.66px+ bold), because smaller white text on coral fails WCAG AA.

### Typography
- **All text:** Montserrat (Google Fonts) — weights 300, 400, 500, 600, 700, plus italic 300/400
- **No other fonts.** Do not introduce Inter, Roboto, or system fonts.

### Logo
- The logo is embedded as a base64 PNG in every HTML file (transparent background).
- Source file: `logo_transparent.png` (379×96px, cropped from brand PNG with black background removed).
- Always use `alt="thegurucool.ai, Teacher Professional Development Platform"`.

### Voice
- Lowercase brand name: **thegurucool** or **thegurucool.ai** — never "TheGurucool" or "TheGurucool.AI"
- No em dashes anywhere. Use commas or rewrite the sentence.
- No exclamation marks in body copy.
- Tone: direct, warm, credible. Not corporate. Not hype.

---

## Architecture Rules

### Static HTML only
- No React, Vue, Next.js, or any framework.
- No npm, no build step, no bundler.
- CSS is in `style.css` (shared) plus `<style>` blocks inside each HTML file for page-specific styles.
- JavaScript is inline `<script>` at the bottom of each file. Keep it minimal.

### Navigation between pages
- All nav links are standard `<a href="">` links. No JavaScript routing.
- Links from `index.html` and `blog.html` to posts: `href="posts/[slug].html"`
- Links from post pages back: `href="../index.html"` and `href="../blog.html"`
- Link to stylesheet from posts: `href="../style.css"`

### Page size limit
- Keep every HTML file under 100KB. The logo base64 is ~58KB so page-specific content should stay under 40KB.
- Do not put all pages in a single file (the old gurucool-v7.html approach caused JS loading failures).

---

## Adding a New Blog Post

### Step 1 — Create the post file
Copy any existing post as a template, e.g. `posts/india-burnout.html`. Save as `posts/[new-slug].html`.

Update these fields in the new file:
```html
<!-- <title> tag -->
<title>[Post Title] | theGurucool.ai</title>

<!-- Meta description -->
<meta name="description" content="[150-char description]"/>

<!-- Canonical -->
<link rel="canonical" href="https://thegurucool.ai/blog/[slug]"/>

<!-- OG tags -->
<meta property="og:title" content="[Post Title]"/>
<meta property="og:image" content="[image URL]"/>
<meta property="og:url" content="https://thegurucool.ai/blog/[slug]"/>

<!-- Twitter -->
<meta name="twitter:title" content="[Post Title]"/>
<meta name="twitter:image" content="[image URL]"/>

<!-- JSON-LD -->
"headline":"[Post Title]"
"author":{"@type":"Person","name":"[Author Name]"}
"datePublished":"[Date]"
"image":"[image URL]"

<!-- Post hero -->
<span class="post-cat">[Category]</span>
<h1 class="post-title">[Post Title]</h1>
<p class="post-meta">[Date] &nbsp;·&nbsp; By [Author]</p>

<!-- Thumbnail -->
<img src="[image URL]" alt="[Post Title]" class="post-thumb">

<!-- Body -->
<div class="post-body-wrap">
  [HTML content — use <h2>, <h3>, <p>, <strong>, <ul>, <li>, <hr>]
</div>
```

### Step 2 — Add a card to blog.html
Find the `blog-featured` div (for the top 3 posts) or the `blog-sub-grid` div (for all others).

Card template:
```html
<a class="bc" href="/blog/[slug]" data-cat="[category]">
  <div class="bc-img"><img src="[image URL]" alt="[Post Title]" loading="lazy"><div class="bc-tag">[Category Label]</div></div>
  <div class="bc-body">
    <div class="bc-meta"><span class="bc-cat-lbl">[Category Label]</span><span class="bc-sep"></span><span class="bc-date">[Month Year]</span></div>
    <div class="bc-title">[Post Title]</div>
    <div class="bc-excerpt">[2–3 sentence excerpt]</div>
    <div class="bc-foot"><div class="bc-author-row"><span class="bc-auth-emo">👩‍💻</span><span class="bc-auth-name">[Author]</span></div><span class="bc-arr">→</span></div>
  </div>
</a>
```

Valid `data-cat` values: `research`, `policy`, `wellbeing`, `opinion`

---

## Key Sections on index.html

| Section | ID / Class | Notes |
|---|---|---|
| Nav | `<nav>` | Fixed. Contains logo, Home, For Teachers, For Schools, Blog, Log in / Sign Up CTA |
| Hero | `.hero.ruled-bg` | Dark bg. H1 (Montserrat 400, italic `<em>` accent in orange), sub, CTA button, browser mockup |
| Marquee | `.marquee` | Horizontal scrolling tagline strip |
| TEACH-AI Framework | `.framework-section` | Dark bg. Split layout: foundations left, domains right |
| How it works | `.how-section` | 4 steps with animated circles on scroll |
| Waitlist form | `#waitlist` | Light bg. Submit calls `submitWaitlist()`, posts to Brevo, shows success state |
| Footer | `<footer>` | Dark bg |

The "Built for teachers. Visible to schools." platform toggle section (formerly `#panels-teacher` / `#panels-school` with `switchToggle()`) was removed from `index.html`. The teacher and school panel HTML now lives on `teachers.html` and `schools.html` respectively, always visible (no toggle).

---

## Key Sections on teachers.html and schools.html

Both subpages share the same scaffold:

| Section | Class | Notes |
|---|---|---|
| Nav | `<nav>` | Same nav as homepage. Mark the current page's link with `class="active"` |
| Hero | `.sub-hero` | Dark bg. Breadcrumb · eyebrow pill · H1 (italic `<em>` accent) · sub copy · orange CTA · trust line · image on right |
| Pain (teachers) / Problem (schools) | `.pain` / `.problem` | Light bg. Copy left + 2×2 `.stat-grid` of `.stat-card` on right |
| Product blocks | `.product-blocks` | Three `.feat-panel` blocks, lifted verbatim from the old homepage toggle |
| Use cases (schools only) | `.use-cases` | Three `.uc-card` grid (Principals / HODs / EdTech) |
| Book a demo (schools) | `.wl-section` at `#book-a-demo` | Submits to same Brevo endpoint as homepage |
| Footer | `<footer>` | Identical to homepage |

The dashboard mockups inside the product blocks (`.screen-analytics`, `.san-*`, `.screen-coach`) are interactive HTML/CSS, not static images — keep the inline `<style>` block for these classes in each subpage.

The schools hero right column references `/images/school-dashboard.png` with an `onerror` fallback to a placeholder div. Replace the placeholder when the real image is uploaded.

---

## JavaScript Functions (index.html, teachers.html, schools.html)

```js
submitWaitlist(event)
// All three pages share this function. POSTs the form to the Brevo
// (sibforms.com) endpoint via fetch with `mode: 'no-cors'`, hides
// #wl-form-body and shows #wl-success on completion.
// Note: no-cors means the JS can't actually verify Brevo accepted
// the submission — the success state shows whenever the request is
// dispatched. Verify in the Brevo dashboard.

toggleChip2(el)  // index.html only — chip-style role picker on the homepage waitlist.
```

## JavaScript Functions (blog.html)

```js
filterCat(btn, cat)
// Filters .bc cards by data-cat attribute.
// Shows all if cat === 'all'.
```

---

## SEO Requirements

Every page must have:
- Unique `<title>` — format: `[Page/Post Title] | theGurucool.ai`
- Unique `<meta name="description">` — 150–160 chars
- `<link rel="canonical" href="https://thegurucool.ai/[path]"/>`
- Open Graph: `og:title`, `og:description`, `og:image`, `og:url`
- Twitter Card: `twitter:card`, `twitter:title`, `twitter:image`

Post pages also need:
- JSON-LD `Article` schema with `headline`, `author`, `datePublished`, `image`, `publisher`
- One `<h1>` only (the post title in `.post-title`)
- `loading="eager"` on the hero image, `loading="lazy"` on all other images

---

## The TEACH-AI Framework (do not change without approval)

7 competency domains, mapped to 4 pedagogical foundations:

**Foundations:**
1. Bloom's Taxonomy (Anderson and Krathwohl, 2001)
2. TPACK (Mishra and Koehler, 2006)
3. Universal Design for Learning (CAST, 2018)
4. Hattie's Visible Learning (Hattie, 2009)

**Domains (spell exactly as shown):**
- T — Technology Fluency
- E — Ethical Intelligence
- A — Assessment Mastery
- C — Community Engagement
- H — Hybrid Pedagogy
- A — Agile Learning
- I — Impact Amplification

---

## Platform Screens (index.html)

### Teacher view (3 panels):
1. **Competency Assessment** — 140 scenario-based questions, 7 domains, 25 minutes
2. **GuruCool, your personal AI Tutor** — Guide / Analyst / Examiner modes
3. **Personal Dashboard** — domain scores, earned badges, next milestone

### School view (3 panels):
1. **Assign Professional Development** — HODs assign paths by domain with deadlines
2. **Individual Teacher Analytics** — per-teacher domain breakdown and recommendations
3. **School-Level Metrics** — whole-school overview by department

---

## Product Status

- Status: **Live.** Teachers sign up free at app.thegurucool.ai/signup and start right away. Schools book a demo or email the team.
- Never describe the platform as a pilot, beta, pre-launch, early access or waitlist in any public copy, meta description, structured data or llms.txt.
- Geography: Southeast Asia (SG, PH, ID, MY, VN, TH) + India
- Contact: `admin@thegurucool.ai`
- Pricing: free for individual teachers (app.thegurucool.ai/signup). Schools contact admin@thegurucool.ai for pricing details.

---

## Do Not Change Without Asking

- The TEACH-AI framework domain names or academic citations
- The Brevo (sibforms.com) endpoint URL inside `submitWaitlist()`
- The brand colour palette (`--black`, `--orange`, `--paper`, `--chalk`, etc.)
- The font stack (Montserrat only — no Fraunces, DM Sans, Inter, Roboto, or system fonts)
- The nav structure across pages (must stay consistent)

### Waitlist form fields by page
- `index.html`: FIRSTNAME, LASTNAME, EMAIL, SCHOOL, ROLE (chips)
- `teachers.html`: FIRSTNAME, EMAIL, SCHOOL, ROLE (select), COUNTRY
- `schools.html`: FIRSTNAME, LASTNAME, EMAIL, SCHOOL, ROLE, COUNTRY, NUMTEACHERS

Field names are uppercase to match Brevo's expected contact attribute keys. Unmapped fields (e.g. NUMTEACHERS) are silently dropped by Brevo until configured in the dashboard.
