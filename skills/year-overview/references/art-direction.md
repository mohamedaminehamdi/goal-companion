# Art direction: a year that looks like its person

How to design one person's year page so it could only be theirs. Work through it in order: concept, palette, type, the wheel, motion, layout, then the generic-look check.

## Contents

- [1. Find the concept](#1-find-the-concept)
- [2. Carry it into every section](#2-carry-it-into-every-section)
- [3. Palette](#3-palette)
- [4. Type, offline only](#4-type-offline-only)
- [5. The wheel](#5-the-wheel)
- [6. Motion](#6-motion)
- [7. Layout and print](#7-layout-and-print)
- [8. Signs it isn't theirs yet](#8-signs-it-isnt-theirs-yet)

## 1. Find the concept

A concept is one world the page borrows its look from, taken from the person's own life. Ask yourself:

- What do they do with their hands, or for joy?
- Where do they feel most like themselves?
- What are they becoming this year? (Their word of the year and biggest goal say it.)

Recipe: **a world from their life + how the year should feel = the concept.** Name it in a few words, like "a trail map, steady and early-morning".

Examples of the reasoning. These are not themes to copy: start from the person's words every time.

| The person | Concept | How it shows up |
|---|---|---|
| A pharmacist who loves botanical gardens, wants a gentle year | A herbarium | Pressed specimens with handwritten labels; the wheel as a ten-petal specimen; the seasons as pages of a field guide; sage, ink and faded paper |
| A bus driver who restores old bikes | A workshop manual | Exploded-view drawings; goals as numbered parts; the roadmap as assembly steps; machine green and oil black with one chrome highlight |
| A teenager into street dance and sneakers | A wall of gig posters | Layered, slightly torn posters; huge condensed type; the wheel as a speaker cone; loud, bold, playful |
| A sailor who wants a calm year | A nautical chart | A compass-rose wheel; the seasons as legs of a voyage; key dates as buoys; sea blues and one signal red |
| A baker opening a stall | A recipe card | Kraft-paper ground; goals as ingredients; the month as a method; flour, crust and berry colors |
| A musician | A score | The roadmap as staves with months as bars; habits as a repeating rhythm; ink on cream paper with one brass accent |

If two worlds fit, choose the one tied to their biggest goal or their word of the year.

If the person looks like one of these examples, go past it. Use what's specific to them: their exact field, their word of the year, the objects and places they named. Two physics students should still get two different pages.

## 2. Carry it into every section

- **Structure, not just color.** The concept should shape how a section is built: the roadmap as trail stages, voyage legs or staves; the habit chain as a route, a recipe or a rhythm.
- **Their words lead.** The word of the year is the biggest type on the cover. Their tagline sits under it. Their closing line ends the page.
- **Spend boldness in one place**, usually the cover and the wheel. Keep the other sections calm and easy to read.
- **Every decoration earns its place.** Drawn texture (contour lines, graph paper, paper grain) sits behind the content at low contrast. It never fights the text.

## 3. Palette

- Name 4 to 6 colors: background, ink, muted ink, a line color, and one or two accents. Take them from the concept's world (moss and granite, ink blue and graph-paper green, cadmium and cobalt).
- **The wheel needs 10 colors**, one per area, from the same world. Adjacent wedges must be easy to tell apart. Every wedge also carries its name and score as text.
- **Light or dark:** choose for the concept, not out of habit.
- **Contrast:** body text at least 4.5:1, labels and large text at least 3:1. The kit's `contrast(a, b)` gives the ratio, and `inkOn(fill)` picks dark or light text for a colored shape.
- **Avoid:** default rainbows, neon on black, gray text on gray, and a different random color for every element.
- **Mid-tones fail both ways.** Vermilion, emerald or teal can miss 4.5:1 with both dark and light text. For any fill with text on it, check `contrast(fill, inkOn(fill))` and darken or lighten the fill until it passes.
- **Colors in the PLAN are hints** (area colors, `week.parts[].color`). Adapt them to your surface: a color that reads on paper can fail on a dark board.

## 4. Type, offline only

Use system fonts only: no web fonts, because the page must work offline and send nothing. Pick one display stack for personality and one text stack for reading. Every stack ends in a generic family, so it works on any computer.

| Character | Stack |
|---|---|
| High-contrast, elegant | `Didot, "Bodoni 72", "Bodoni MT", "Big Caslon", serif` |
| Bookish, warm | `"Iowan Old Style", "Palatino Linotype", Palatino, "Book Antiqua", Georgia, serif` |
| Classic, literary | `Baskerville, "Baskerville Old Face", "Hoefler Text", Garamond, serif` |
| Sturdy, readable serif | `Charter, "Bitstream Charter", Cambria, Georgia, serif` |
| Humanist, friendly | `"Gill Sans", "Gill Sans MT", Seravek, Calibri, "Trebuchet MS", sans-serif` |
| Geometric, modern | `Futura, "Century Gothic", "Avenir Next", Avenir, sans-serif` |
| Neutral, Swiss | `"Helvetica Neue", Helvetica, Arial, sans-serif` |
| Calligraphic, calm | `Optima, Candara, "Segoe UI", sans-serif` |
| Condensed, signage | `"Avenir Next Condensed", "DIN Condensed", Bahnschrift, "Arial Narrow", sans-serif` |
| Rounded, playful | `ui-rounded, "SF Pro Rounded", "Arial Rounded MT Bold", "Varela Round", sans-serif` |
| Typewriter, notebook | `"American Typewriter", "Courier Prime", "Courier New", ui-monospace, monospace` |
| Handwritten notes, small doses only | `"Bradley Hand", "Segoe Print", "Comic Neue", cursive` |
| Plain text that reads well everywhere | `system-ui, -apple-system, "Segoe UI", Roboto, sans-serif` |

Set the display face big and let it carry the concept. Keep body text around 16 to 18 pixels with a line height of about 1.5, and lines under about 70 characters.

## 5. The wheel

The wheel is the heart of the page, so draw it in the concept's language:

- a polar plot with gridlines and dashed target rings (lab notebook);
- a compass rose with the areas as points (nautical chart);
- contour rings that climb with each score (trail map);
- painted or cut-paper petals (studio wall);
- pie slices on a plate, stitched patches, sun rays.

It must always show:
- each area's name and score as text;
- the 1 to 10 scale (rings, ticks or numbers);
- targets, when the plan has them;
- a title, for screen readers, listing every area and score (the kit's `aria-label`).

Use `wheelGeometry()` from the kit for the angles and paths, then style them your way.

Keep "Save the wheel as an image" working:
- `savePNG()` sees only the SVG itself. Style the wheel with SVG attributes (`fill`, `font-family`, `font-size`), not page CSS, classes or CSS variables, or the image loses them.
- Use a square `viewBox`, or the image gets empty bands.
- Pass `savePNG()` the background color you drew behind the wheel.

**On a phone** a whole wheel shrinks its labels to about 10 pixels. Add a small table of the scores next to it, or larger labels for narrow screens.

## 6. Motion

- **One orchestrated moment**, tied to the concept: contour lines draw themselves, wedges paint on one by one, the trail line walks through the year. Usually on the cover or the wheel.
- **Gentle reveals** as sections scroll in: the kit's `.rv` and `reveal()`.
- **At most one quiet loop**, such as a slow drift in the background. Nothing that blinks, bounces or competes with reading.
- **Respect reduced motion:** with it on, everything appears in its final state.
- **Print shows the final state:** no half-drawn shapes. The kit's print rules reset `.rv`; reset anything else you animate too.

## 7. Layout and print

- **Sections in this order:** cover, where I'm starting (wheel), the goals, how the year unfolds, the month in focus, every day and every week, keep strong and closing. Rename the headings in the concept's voice if it helps ("The route", "Experiments"), as long as each stays clear.
- **Alignment:** mostly left-aligned text. Center only short display lines.
- **Phone:** one column at 390 pixels wide. Wide graphics like the roadmap scroll sideways inside their own box. If a figure only makes sense at full width (a cover plot, say), draw a simpler phone version of it.
- **Print:** each section fills one A4 landscape page, about 1123 by 790 CSS pixels, so keep a section's content within about 265 millimetres wide by 180 tall. To measure, set the viewport to 1123 by 790, emulate print media and compare each section's height with 790.
  - A section that's too tall spills onto a second page without any warning. Export the PDF and count its pages against the sections.
  - To fit more, shrink everything at once with `@media print { html { font-size: 11px; } }` and size your type in rem.
  - A print engine can lay the page out narrower than your screen and trigger your phone layout. Force the wide grid inside `@media print` with `!important`.
  - Avoid `position: fixed` backgrounds, blur, shadows and masks (CSS `mask`, SVG `<mask>`) in print. Clip paths print fine.

## 8. Signs it isn't theirs yet

- **It would fit anyone.** Hide the name: could a friend still tell whose year this is?
- **Template defaults:** a dark navy sky with stars and gold, purple-to-blue gradients, glassy cards, neon on black.
- **Card soup:** identical rounded cards with soft shadows for every section.
- **Generic tells:** everything centered, emoji used as icons, all-caps labels everywhere, one italic accent word in each headline.
- **Decoration that competes with the content,** or texture so strong the text is hard to read.
- **Data turned into art you can't read:** the scores, dates and goals must still be easy to find.

When one of these shows up, go back to the concept and push it into the structure, not just the colors.
