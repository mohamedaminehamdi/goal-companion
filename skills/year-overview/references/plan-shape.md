# The plan data block

Every Goal Companion skill reads and writes one JavaScript object, `PLAN`, kept inside the person's overview page (`my-<year>.html`, designed for them by the `year-overview` skill). The page draws everything from it. This file is the contract between the skills.

## Where the plan lives

- **Files available** (Claude Code, Cursor, other agents): the overview page in the person's working folder, `my-<year>.html`. Read the `const PLAN = { ... };` block, change only your part, write it back.
- **Chat only** (Claude app, ChatGPT): ask the person to upload their overview page or paste its `PLAN` block. When you're done, give back the full updated page (or the updated block, if they prefer pasting).
- **No plan yet:** run the `goal-companion` year setup first, or start one with only the parts you have. Every part is optional: the page skips what's missing.

## Who writes what

| Part | Written by | When |
|---|---|---|
| `year`, `locale`, `person`, `word`, `tagline`, `theme`, `dates`, `keep`, `closing` | goal-companion | Year setup (the yearly review hands off to it) |
| `goals`, `seasons` | goal-companion, then goal-review | Setup; a quarterly review can drop, replace or move goals |
| `wheel` | goal-companion, then goal-review | Setup; rescored each quarter |
| `focus` | month-plan (goal-review lightens it after "I fell off") | Each monthly review |
| `habits` | habit-coach (goal-companion drafts the first one; goal-review shrinks one after "I fell off") | Whenever a habit starts or changes |
| `week` | goal-companion | Setup, from the hours given at intake; guesses noted as estimated |
| `reviews`, `movedReviews` | goal-companion | Setup (defaults below rarely change) |

Never delete a part another skill owns. If something there looks wrong, say so and ask.

## Fields

```js
const PLAN = {
  year: 2027,                      // the year being planned
  locale: "en-US",                 // for month and date names; match the person's language
  person: "Sam",                   // first name or nickname, optional
  word: "Steady",                  // word or theme of the year, the cover title
  tagline: "One line on what this year is for.",

  wheel: {
    note: "Satisfaction from 1 to 10, December 2026.",
    areas: [                       // 6 to 12 life areas, in wheel order; each needs a score (left blank: ask for a rough number, or drop the area)
      { name: "Health", score: 4, target: 7 }   // target optional: where they aim by December (a 10 sits on the rim); color optional (hex)
    ]
  },

  goals: [                         // 2 to 5; each tied to one wheel area
    { id: "health", area: "Health", label: "Health",   // label optional, shown instead of area
      title: "I feel strong", line: "One line: what success looks like in December." }
  ],

  theme: {                         // optional
    name: "Something new each month",   // differs from `word`, or labels just repeat it
    line: "What the theme means in practice.",
    months: ["12 short labels", "one per month", "..."]  // a small new experience each month
  },

  seasons: [                       // exactly 4, Q1 to Q4; at most 3 big goals each
    { name: "Reset", goals: [["health", "Short label for this season's push"]] }
  ],

  dates: [                         // key moments; review dates are added automatically
    { date: "2027-05-10", text: "10K race", goal: "health" },   // or theme: true; if a date is both, pick the goal
    { date: "2027-09-01", text: "Course starts", when: true }   // when: true = month is known, day isn't; use the 15th
  ],

  focus: {                         // the month being planned; month-plan replaces it each month
    month: 0,                      // 0 = January
    title: "Set up the base",
    line: "One line on the month.",
    goals: [["health", "General goal for the month, no deadline needed"]],   // 2 to 4
    also: [["theme", "Lighter things this month"]],
    starts: ["Habit that starts this month"],
    oneoffs: ["Change made once at the kickoff"],
    next: "Next: the monthly review on the first Sunday of February."
  },

  habits: {
    chain: { name: "Every evening", steps: [["22:30", "Phone out of the bedroom"], ["", "Read 10 pages"]] },
    swap: ["Fruit instead of sweets"],          // replacements for habits being broken
    rules: "One or two new habits at a time. Never miss twice."
  },

  week: {                          // 168 hours; use the person's real numbers or say "estimated"
    note: "Estimated.",
    parts: [{ name: "Sleep", hours: 56, color: "#454d85" }, { name: "Work", hours: 40, area: "Work" }]
  },

  reviews: {
    weekly: ["15 min", "Score the week, plan the next."],
    monthly: ["45 min", "Score the month, set the next month's goals."],
    quarterly: ["2 hours", "Keep, adjust or drop. Pick the next season's three."],
    yearly: ["half a day", "The whole year, then the next one."]
  },
  movedReviews: { "2027-09-26": "2027-10-03" },   // optional: a review on a key date moves to the next free Sunday

  keep: [["Family", "One line: keep it strong, no big goal"]],   // maintenance areas
  closing: "It's December 2027, and this was a great year because...",
  credit: { text: "Made with Goal Companion", url: "https://mohamedaminehamdi.github.io/goal-companion/" }
};
```

## Rules for writing it

- `id`s are short, lowercase, and stable all year: seasons, dates and focus point at them.
- `goals[].area` must match a `wheel.areas[].name` so the colors line up.
- Keep text short: the page is a picture of the year, not the full plan. Titles under 6 words, lines under 25.
- Use the person's language in every text field and set `locale` to match.
- Strings are plain text. Use straight or curly quotes, never HTML.
- After writing, check the object still parses: matching brackets, commas between items, no trailing comma after the last property is fine in JavaScript.
