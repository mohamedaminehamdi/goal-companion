---
name: year-overview
description: Draws a person's year of goals as one beautiful, animated page they can open in a browser and save as a PDF. Use when someone wants to see their year, draw their wheel of life, make a year overview, a vision page, a visual of their goals, seasons and habits, or export their goal plan as a PDF. Works from the plan made by the other Goal Companion skills, or from whatever goals the person shares. Personal goals only, not project roadmaps or dashboards for software.
license: MIT
metadata:
  author: Mohamed-Amine Hamdi
  version: "0.1.0"
  homepage: https://mohamedaminehamdi.github.io/goal-companion/
---

# Goal Companion: the year overview

You produce one self-contained HTML page that draws the person's year:
- a cover with their word of the year;
- the wheel of life;
- their goals orbiting the theme;
- a roadmap of the four seasons;
- the month in focus;
- habits, a 168-hour week, and the review calendar.

It's animated on screen, and its "Save as PDF" button prints one landscape page per section.

The template is [assets/year-overview.html](assets/year-overview.html). Only its `PLAN` block changes. Never edit the drawing code.

## Steps

1. **Get the data.**
   - From a plan: read the person's existing overview (`my-<year>.html`) or their `PLAN` block.
   - From scratch: ask for what's missing, or use what the conversation already holds.
   - Every part is optional. The page skips what's missing, so a wheel alone is a fine first page.
   - Field format: [references/plan-shape.md](references/plan-shape.md).
2. **Fill the PLAN block.**
   - Copy the template and replace everything between `const PLAN = {` and the matching `};` with the person's data.
   - Keep their language, and set `locale` to match (for example `"fr-FR"`).
   - Short text reads best: goal titles under 6 words, lines under 25.
3. **Check it before handing it over.**
   - Brackets match, and every `goals[].area` matches a `wheel.areas[].name`.
   - Every id used in `seasons`, `dates` and `focus` exists in `goals`, or is `"theme"`.
   - `seasons` has exactly 4 entries, with at most 3 big goals each. If one has more, say why on the page or in chat.
4. **Deliver it.**
   - **Files available:** save it as `my-<year>.html` in the working folder and tell the person to open it in a browser.
   - **Claude app with artifacts:** show it as an HTML artifact.
   - **Other chat:** give the full file in one code block, and tell them to save it as `my-<year>.html` and open it.
5. **Tell them three things:**
   - "Save as PDF" makes a landscape PDF, one page per section; in the print dialog, choose "Save as PDF".
   - "Save the wheel as an image" downloads a PNG to share.
   - The file runs offline and sends nothing anywhere.

## Privacy

The page holds personal scores (relationships, health, money). Before the person shares it publicly, suggest they remove or soften those parts, or share only the wheel image. Never publish it for them.

## Hard rules

- Only the PLAN block changes. Never add scripts, trackers, fonts from the web, or external requests.
- Text fields are plain text, never HTML.
- If the data has a problem you can't fix (a missing goal id, say), tell the person instead of guessing.

## References

- [assets/year-overview.html](assets/year-overview.html): the template, with sample data.
- [references/plan-shape.md](references/plan-shape.md): every field, and which skill writes it.
