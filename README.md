# Goal Companion

An AI coach for your year. It helps you pick a few goals that matter, plan each month, review as you go, and build the habits that get you there. Then it designs your year as a page made only for you, drawn from your own life and what you're reaching for, that you can save as a PDF.

Free and open source. Works in Claude, ChatGPT and other AI tools.

- **Site:** <https://mohamedaminehamdi.github.io/goal-companion/>
- **Example years**, each designed by the coach for a different person: [Lina, a trail runner](https://mohamedaminehamdi.github.io/goal-companion/examples/lina.html), [Yusuf, a physics student](https://mohamedaminehamdi.github.io/goal-companion/examples/yusuf.html), [Maya, a painter](https://mohamedaminehamdi.github.io/goal-companion/examples/maya.html)

## Install

### Claude app (claude.ai, desktop, mobile)

1. Download the skills from the [latest release](https://github.com/mohamedaminehamdi/goal-companion/releases/latest). Start with [goal-companion.zip](https://github.com/mohamedaminehamdi/goal-companion/releases/latest/download/goal-companion.zip) (year setup); add the others when you want them:
   - [month-plan.zip](https://github.com/mohamedaminehamdi/goal-companion/releases/latest/download/month-plan.zip)
   - [goal-review.zip](https://github.com/mohamedaminehamdi/goal-companion/releases/latest/download/goal-review.zip)
   - [habit-coach.zip](https://github.com/mohamedaminehamdi/goal-companion/releases/latest/download/habit-coach.zip)
   - [year-overview.zip](https://github.com/mohamedaminehamdi/goal-companion/releases/latest/download/year-overview.zip)
2. In Claude, open **Customize > Skills**, choose **Upload skill**, and pick a ZIP. Repeat for each one. Code execution needs to be on.
3. Start a chat and say: **"Help me set up my year."**

### Claude Code

```text
/plugin install goal-companion --marketplace mohamedaminehamdi/goal-companion
```

On older versions: `/plugin marketplace add mohamedaminehamdi/goal-companion`, then `/plugin install goal-companion@goal-companion`.

### Cursor, Codex, GitHub Copilot, Gemini CLI and other agents

```bash
npx skills add mohamedaminehamdi/goal-companion
```

### ChatGPT, Gemini or any chatbot

Copy the prompt from [docs/prompt.md](docs/prompt.md) (or use the copy button on the [site](https://mohamedaminehamdi.github.io/goal-companion/#install)), paste it into a new chat, and answer the first question.

## The five skills

| Skill | Say | What it does |
|---|---|---|
| [goal-companion](skills/goal-companion/SKILL.md) | "Help me set up my year" | Wheel of life, 2 or 3 goals and a theme, four seasons, first habits, if-then plans, a dated review calendar |
| [month-plan](skills/month-plan/SKILL.md) | "Plan my month" | Scores last month, then sets this month's goals and habits from the current season |
| [goal-review](skills/goal-review/SKILL.md) | "Weekly review", "Quarterly review", "I fell off" | Weekly, quarterly and yearly reviews; a restart without shame |
| [habit-coach](skills/habit-coach/SKILL.md) | "Help me stop scrolling at night" | Build and break habits: stacking, chains, swaps, friction, habit lab |
| [year-overview](skills/year-overview/SKILL.md) | "Show my year" | Designs your year as one page in a look drawn from your life: wheel, goals, seasons, the month, habits, reviews; saves as PDF |

The skills share one plan: a data block inside your overview page (`my-<year>.html`). Each skill updates only its own part. See [shared/plan-shape.md](shared/plan-shape.md).

## Built on research, not myths

The coach follows what studies on goal setting actually show: specific goals, if-then plans, small weekly actions, reviewing progress, and kindness after a slip. It never repeats the famous made-up statistics. Sources and the myth list: [shared/science.md](shared/science.md). The method library, from the life-balance wheel to pre-mortems, is in [skills/goal-companion/references/strategies](skills/goal-companion/references/strategies).

Method names that are trademarks are used only to credit their owners. Every method is described in our own words.

## Privacy

Everything runs inside your own AI tool. No account, no tracking, no server. Your overview page works offline and sends nothing anywhere.

## Contributing

Ideas and fixes are welcome as issues or pull requests. Edit files in `shared/`, then run `scripts/build.sh` to copy them into each skill.

## License

MIT. See [LICENSE](LICENSE). Made by [Mohamed-Amine Hamdi](https://github.com/mohamedaminehamdi).
