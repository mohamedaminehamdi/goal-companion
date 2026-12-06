---
name: year-overview
description: Designs a person's year of goals as one page made for them alone, with a look drawn from their own life and aspirations, animated in the browser and saved as a PDF. Use when someone wants to see their year, draw their wheel of life, make a year overview, a vision page or vision board, a visual of their goals, seasons and habits, or export their goal plan as a PDF. Works from the plan made by the other Goal Companion skills, or from whatever goals the person shares. Personal goals only, not project roadmaps or dashboards for software.
license: MIT
metadata:
  author: Mohamed-Amine Hamdi
  version: "0.2.0"
  homepage: https://mohamedaminehamdi.github.io/goal-companion/
---

# Goal Companion: the year overview

You design one self-contained HTML page that shows a person's year, and you design it for them. No two people get the same page. A gardener's year can read like a field guide, a bike mechanic's like a workshop manual, a sailor's like a nautical chart.

The content is the same for everyone:

- a cover with their word of the year;
- the wheel of life;
- their goals, and the theme or word of the year;
- the four seasons and key dates;
- the month in focus;
- habits, their 168-hour week and the review calendar;
- what they keep strong, and their closing line.

The look comes from who they are and what they're reaching for.

Start from [assets/kit.html](assets/kit.html). It works and is plain on purpose. It holds the parts that must not break: the PLAN block, review dates, wheel geometry, PDF and image export, and the print rules. The design method is in [references/art-direction.md](references/art-direction.md). Read it before you design.

## Steps

1. **Get the data.**
   - From a plan: read the person's existing page (`my-<year>.html`) or their `PLAN` block.
   - From scratch: use what the conversation holds, and ask for what's missing.
   - Every part is optional. The page skips what's missing, so a wheel alone is a fine first page.
   - Field format: [references/plan-shape.md](references/plan-shape.md).
2. **Get to know their taste (2 minutes).**
   - Collect what they're reaching for: the word of the year, the theme, the goals, the closing line.
   - Collect what they love: places, crafts, hobbies, eras, objects, colors.
   - Collect how the year should feel: calm, bold, playful, focused.
   - If the conversation doesn't tell you, ask at most three short questions in one message:
     - "What do you love looking at: a place, a craft, a time in history, anything?"
     - "Should your year feel calm, bold or playful?"
     - "Any colors you love, or can't stand?"
   - Never build the look on something they shared as private or painful.
3. **Write the art direction and show it.** Five short lines:
   - the concept;
   - the palette;
   - the type;
   - how the wheel is drawn;
   - the one moment of motion.

   Add one sentence on why it's theirs. In a quick session, show it and go on. Otherwise wait for a yes or a change.
4. **Build the page.**
   - Copy the kit and fill the PLAN block.
   - Rewrite the STYLE block and the section functions so every section carries the concept. Change the structure too, not just the colors.
   - Keep the KIT helpers working and keep the intent of the print rules.
   - Draw every image yourself, in SVG or CSS.
5. **Check it** against the list below. If you can run a browser:
   - Open the page at 1440 and 390 pixels wide, look at it, and fix what looks off. Sections fade in as they scroll, so for full-page screenshots turn on reduced motion first.
   - Export the PDF and count its pages: one per section.
6. **Deliver it.**
   - **Files available:** save it as `my-<year>.html` in the working folder and tell the person to open it in a browser.
   - **Claude app with artifacts:** show it as an HTML artifact.
   - **Other chat:** give the full file in one code block. Tell them to save it as `my-<year>.html` and open it.
7. **Tell them three things:**
   - "Save as PDF" makes a landscape PDF, one page per section; in the print dialog, choose "Save as PDF".
   - "Save the wheel as an image" downloads a picture to share.
   - The file works offline and sends nothing anywhere.

**On a redraw** (another skill changed the plan), keep their design and replace only the PLAN block, unless they ask for a new look.

## Checklist before handing it over

- **Theirs:** hide the name and ask whether a friend could tell whose year this is. If not, push the concept further.
- **Complete:** every part of the plan that exists is on the page. Missing parts are skipped, never invented.
- **Readable:** body text has at least 4.5:1 contrast with its background; labels and large text at least 3:1. Text on any colored fill uses `inkOn()`.
- **Wheel:** every area shows its name and score as text, not color alone, with the 1 to 10 scale and any targets.
- **Phone:** at 390 pixels wide nothing overflows sideways. Wide graphics scroll inside their own box.
- **Print:** one landscape page per section. Nothing blurred, shadowed, masked (CSS `mask` or SVG `<mask>`; clip paths are fine) or fixed in print.
- **Motion:** one orchestrated moment plus gentle reveals. Reduced motion is respected. Nothing animates forever except, at most, one quiet loop.
- **Offline:** no web fonts, images, scripts or other requests. System fonts only.
- **Safe:** text from PLAN goes in as text (`h()` or `esc()`), never as raw HTML. Colors from PLAN pass through `hex()`.
- **The week:** the 168 hours add up to 168.

## Privacy

The page holds personal scores (relationships, health, money). Before the person shares it publicly, suggest they remove or soften those parts, or share only the wheel image. Never publish it for them.

## Hard rules

- Design each page from the person's own life. Never reuse another person's look, and never fall back to a generic theme.
- Keep the PLAN block and the KIT helpers working: the other skills read and update them.
- No external requests of any kind.
- If the data has a problem you can't fix (a missing goal id, say), tell the person instead of guessing.

## References

- [assets/kit.html](assets/kit.html): the working, plain starting page with the helpers.
- [references/art-direction.md](references/art-direction.md): how to find a concept and design it well.
- [references/plan-shape.md](references/plan-shape.md): every PLAN field, and which skill writes it.
