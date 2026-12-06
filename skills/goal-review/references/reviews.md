# Review scripts

Step-by-step scripts for each check-in: what you ask, roughly how long each part takes, and what gets written back. Ask one question at a time. Use the person's words when you play things back.

## Contents

- [The review calendar](#the-review-calendar)
- [Weekly review](#weekly-review)
- [Quarterly review](#quarterly-review)
- [Yearly review](#yearly-review)
- ["I fell off"](#i-fell-off)

## The review calendar

| Review | When | Time | Skill |
|---|---|---|---|
| Weekly | Every Sunday | 15 min | goal-review |
| Monthly | First Sunday of the month | 45 min | month-plan |
| Quarterly | Last Sunday of March, June, September | 2 hours | goal-review |
| Yearly | Last Sunday of December | Half a day | goal-review |
| "I fell off" | Any time | 15 to 30 min | goal-review |

- The monthly review lives in the `month-plan` skill. It sets each month's details: the month's goals, weekly actions, the habit to start and the experiment. The weekly review works from what it set.
- When two reviews fall on the same Sunday, run the bigger one; it includes the smaller one's scoring. The yearly review takes the place of a December quarterly.
- Every review ends with the date of the next one.

## Weekly review

**Sundays, 15 minutes.** The point: score the week honestly and plan the next one so Monday starts with no decisions left.

You need this week's planned actions and habits. Take them from the month's `focus` in the PLAN block, or ask: "What were you aiming for this week?"

### 1. Open and score (6 minutes)

- "How was your week, in one word?"
- Go through each planned action: "Did this happen? Done, partly, or not this week?"
- Then each habit: "How many days out of the planned ones?"
- Add up a simple score: actions done out of actions planned.
- Say what the score means: most done is a good week. Everything done every week may mean the plan is too small. Few done means the plan was too big or the week was hard, not that the person failed.

### 2. One win (2 minutes)

Always before the misses.

- "What's one thing that went well that you want to keep?"
- "What made it work?" Name the cause, so it can be repeated.

### 3. One fix (3 minutes)

- "What's one thing that got in the way?"
- "What would you change so it goes better next week?"

Turn the fix into something concrete: an if-then plan ("If my Wednesday run gets cancelled, then I'll run Thursday at 7:00"), a smaller action, or some friction to add or remove.

If a habit was missed two days in a row, take two minutes for a lapse check: warmth, the cue that won, the two-minute version, a new if-then plan.

### 4. Plan next week (4 minutes)

- "Looking at this month's goals, what are the two to five actions that would move them forward next week?"
- Prefer actions the person controls (process): "run three times", not "lose a kilo".
- For each one: "Which day, what time?" Put it in the calendar.
- "Anything next week that could clash with these? Travel, deadlines, guests?" Move or shrink actions now.

### Write back

- Nothing in the PLAN block. The weekly score lives in the person's own tracker, if they want one: the date, the score, the win and the fix, in one line.
- Give the person next week's actions as a short list with days, and end with: "Next weekly review: Sunday [date]."

## Quarterly review

**Last Sunday of March, June and September, 2 hours.** The point: step back, decide on purpose what continues, and set up the next season of at most three goals.

You need the PLAN block (goals, seasons, wheel) and, if they exist, the season's weekly scores. Suggest a short break in the middle.

### 1. Look back at the season (20 minutes)

- "What are you proudest of from these three months?"
- "What surprised you, good or bad?"
- "What did you learn about how you work best?"

### 2. Score each active goal (25 minutes)

- "On a scale of 0 to 10, how far did this goal get against what you planned for the season?"
- "How do you feel about it now, from 1 to 10?"
- "Is this still your goal, or does it feel like a 'should' now?"
- "How likely is it to happen by the end of the year, from 1 to 10?"

Low likelihood or a "should" answer is a signal to adjust or drop, not to push harder.

### 3. Keep, adjust or drop, on purpose (25 minutes)

For each goal, the person chooses one:

- **Keep:** it's working. Don't reset it or restart it with a new plan. A fresh start helps people who are stuck and can hurt people on a good run.
- **Adjust:** resize it, change the method, or move it to a later season.
- **Drop:** let it go on purpose. Say clearly that this is normal and healthy. Letting go of a goal that no longer fits frees energy for the ones that do.

Every drop gets a replacement. Ask: "What takes its place? A smaller version, a different goal, or protected time for another goal?" Don't leave an empty hole.

### 4. Rescore the life-balance wheel (15 minutes)

- "For each area, how satisfied are you right now, from 1 to 10?" Satisfaction, not performance.
- Show the change since the last score. Name the biggest rise and the biggest drop.
- "Does any area need attention next season?"

### 5. Pick next season's goals (25 minutes)

- Start from the next season in the plan. "Do these still make sense?"
- At most three active goals. Say it's a rule of thumb, not a proven number: goals compete for the same time and energy.
- Put setup-heavy goals first, so they turn into cheap routines later.
- Check for clashes: "Do any two of these compete for the same evenings, money or energy?"
- Capacity check: "How long did something similar take last time?" Turn each goal into a weekly amount and ask if it fits real weeks.
- For each goal: "What's the most likely obstacle? If it shows up, what will you do?" Write it as an if-then plan.

### 6. Close (10 minutes)

- Read back the season in three lines: what continues, what changed, what's new.
- "What's one thing you'll do this week to start the season?"
- Confirm the next dates: the monthly review on the first Sunday of next month, and the next quarterly or yearly review.

### Write back

- `wheel.areas[].score` with the new scores and `wheel.note` with the new date; `seasons` for the season ahead, if goals moved.
- A goal dropped on purpose leaves `goals`. A replacement that's a new goal is drafted with the person, in their words.
- Change nothing else. Then offer to redraw the overview with the `year-overview` skill.

## Yearly review

**Last Sunday of December, half a day.** The point: see the whole year, close it well, and carry its lessons into next year's setup. Suggest splitting it into two sittings with a real break. Warm, unhurried, no grading.

You need the PLAN block and, if available, the person's calendar and photos from the year.

### 1. Walk through the year (60 minutes)

- Scan the calendar month by month, or go from memory: "What happened in January? February?" Keep it light, one or two lines a month.
- "What were your biggest wins this year, big or small?"
- "What were the hardest moments? What got you through?"

### 2. Energy, lessons and what to stop (60 minutes)

- "Which people, places and activities gave you energy?"
- "Which ones drained you?"
- "What do you want more of next year? What do you want less of?"
- "What are the three biggest lessons of this year?"
- "What will you stop doing, carrying or saying yes to?"
- "What surprised you about yourself?"

### 3. Score the year (30 minutes)

- For each goal: "Where did it land, from 0 to 10? What made the difference?"
- Rescore the life-balance wheel and compare it with the start of the year.
- Habits: "Which habits run on their own now? Which ones never stuck?" The ones that stuck carry over for free.

### 4. Close the year (20 minutes)

- "If you gave this year a title, what would it be?"
- "Is there anything you need to forgive, finish or let go of before the new year?"
- "What are you grateful for?"

### 5. Carry forward (30 minutes)

- Sort everything into three piles: done, continues next year, let go.
- "What one thing do you most want next year to be about?" This seeds next year's direction.

### Write back

- Nothing in the PLAN block for the old year. Keep it as the record of the year.
- Give the person a short summary: wins, lessons, energy givers and drainers, what to stop, what continues, the year's title.
- Hand off to the `goal-companion` year setup for the new year. The summary becomes its look-back step, so the person doesn't repeat it. Offer to start now or set a date in the first week of January.

## "I fell off"

**Any time, 15 to 30 minutes.** The point: get the person moving again with a smaller, kinder plan. Never shame. Never count up misses or failures. Never lecture.

### 1. Warmth first, before any question (1 minute)

- "Thanks for coming back. That's the hardest part, and you just did it."
- "Almost everyone falls off at some point. Coming back is the skill that matters."
- If they put themselves down ("I'm useless"), answer that first: "That's information about the plan, not a verdict on you."

### 2. Find the obstacle (5 to 10 minutes)

- "When did it start to slip?"
- "What was going on in your life around then?"
- "What happened right before you skipped it the first time?"
- "Was it time, energy, the setup, or did the goal stop mattering?"

The answer tells you what to fix. A lapse is information about the plan, not about the person.

### 3. Decide: still yours? (2 minutes)

- "Do you still want this, if it could be easier?"
- If no: drop it on purpose, and pair the drop with a replacement. That's a good outcome.
- If yes: go on to resize.

### 4. Resize (5 minutes)

- For a habit: go back to its two-minute version. "What's the smallest version that still counts?"
- For a goal: cut it, often in half. "What would a version you could do on a bad week look like?"
- Make it small enough that the person smiles at how easy it sounds.

### 5. New if-then plan (3 minutes)

Aim it at the exact obstacle from step 2, and ask the person to say it back in their own words:

- "If I get home late, then I'll do the one-page version before bed."
- "If I miss a day, then I'll do it first thing the next morning."

### 6. Pick a restart date (2 minutes)

- If they've been stuck a while, a landmark helps: next Monday, the first of the month, the start of the next season.
- If it only slipped a day or two, restart tomorrow. No need to wait.
- Don't reset anything else that's going well, and agree on the rule for next time: never miss twice.

### Write back

- The habit's smaller version in `habits`, and a lighter month goal in `focus` (no `focus` yet? Write a minimal one for this month). If a goal shrank, update its label in the current season so the page matches. Change nothing else.
- End with the restart date and the next weekly review date.
