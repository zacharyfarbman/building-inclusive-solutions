# Contributing

Thanks for helping. This kit is two things that share one structure:

- **Study guides**, written in [Typst](https://typst.app) (`guides/src/*.typ`), compiled to PDFs in `guides/`.
- **The trainer**, a single HTML page (`trainer/index.html`) whose questions live in plain-data bank files (`trainer/banks/*.js`), one file per tab.

Two ground rules for content:

1. **Original questions only.** Write new questions in the *style* of the course's sample test. Don't copy test questions, lecture slides or third-party material (for example Microsoft's activity cards) word for word.
2. **Hypothetical scenarios.** Case scenarios about the Tim Hortons app are practice material built from the exam prep guide's 15 areas. Don't present them as facts about the real app. When you cite a real event (for example the privacy commissioners' 2022 findings about the app's location data), keep the claim general and point readers to the source.

## Quick fixes

Typos, wrong facts and broken links: edit the file and open a pull request. For a guide, edit the `.typ` source in `guides/src/` (not the PDF) and rebuild it (see below). For the trainer, edit the bank file and run `node scripts/check-banks.mjs`.

## Adding a study guide

### 1. Create the source file

Name it `guides/src/NN-topic.typ`, where `NN` continues the numbering:

```typst
#import "template.typ": *

#show: guide.with(
  title: "Topic",
  subtitle: "What this guide covers, in one line",
  accent: c-acc,               // c-fnd, c-acc, c-ai, c-biz or c-case
  intro: callout("Why this guide matters for the final", c-key)[
    One short paragraph linking the topic to the test.
  ],
)

= First section

#key[The one idea to remember from this section.]
#trap[The mistake people actually make.]
#tip[Advice for the test.]
#remember[Something worth memorizing word for word.]
#story("Name of the class story")[What happened, and the lesson.]

#lenses[The commercial argument.][The inclusion argument.]
#compare[A weak answer.][A strong answer.]

#selftest[
  #q[A question.][Its answer: collected into the answer key automatically.]
]

#summary[
  #table(columns: (auto, 1fr), table.header[Concept][Remember], [Term], [One line.])
]
```

### 2. What the template gives you

| Function | Use it for |
|---|---|
| `key`, `trap`, `tip`, `remember` | The four callout boxes |
| `story(title)[…]` | A story from lecture, used as evidence |
| `case(title)[…]` | A scenario box |
| `model(title: …)[…]` | A model answer (dashed box) |
| `lenses[commercial][inclusion]` | The two-lens side-by-side box (`left-label:` / `right-label:` to rename) |
| `compare[weak][strong]` | ✗ Weak / ✓ Strong answer comparison |
| `flow(color: …)[a][b][c]` | A row of steps with arrows |
| `cards((title, body), …, color: …, cols: …)` | A row of labelled cards that stay on one page |
| `selftest[ #q[question][answer] … ]` | A self-test; answers go to the answer key at the back |
| `summary[…]` | The one-page summary sheet |

### 3. Build it

```bash
./scripts/build-guides.sh NN-topic
```

Check the PDF for tables with squeezed columns (give text-heavy columns `fr` widths, not `auto`) and boxes split across pages.

### 4. Link it

Add a row to the **Study guides** table in `README.md` with the page count and the number of self-test questions (`grep -c '#q\[' guides/src/NN-topic.typ`), and add it to the relevant bank's `guides` list so the trainer links to it.

## Writing style for guides

- Short sentences, plain words, active voice. Bold the words a grader looks for.
- Lead with what a student must *do* on the test (recommend, challenge, justify), not with definitions.
- Use the class stories as evidence, and a Canadian example where one exists.
- Every section ends with a self-test.

## Adding trainer questions

Each tab's questions live in one file in `trainer/banks/`. The file calls `BIS.addBank(id, data)`, where `data` holds the tab's settings and one array per level:

```js
BIS.addBank("final", {
  tab: "Final: Tims case",            // tab label
  short: "15 areas · case questions", // tab subtitle
  title: "…", blurb: "…",
  format: [["Case", "…"], …],          // the format card on the tab's home page
  guides: [["05-tim-hortons-case", "Tims case"], …],
  topics: [["div", "Diversity in product design"], …],
  scenarios: { tims: { title: "…", html: "…" } },   // reusable case briefs (optional)
  recipes: { case: [{ title: "…", steps: ["…"] }] }, // collapsible tips per level (optional)
  mcq: [], spot: [], decide: [], budget: [], explain: [], case: [], mock: [],
});
```

A level with no items is hidden, and levels are numbered in order of what's present.

### Topics

`topic` is a topic key from the bank's `topics` list, or an array of keys. On the final tab, topics are the 15 areas of the prep guide, in order (set `numberTopics: true` to show their numbers).

### References to the guides

Every item has a `ref` naming the guide section that covers it: `FND §5.2`, `ACC §6`, `AI §3`, `BIZ §7.2`, or `TH Area 5` for the case guide (whose areas are numbered like the exam). Open-book levels show it; closed-book levels offer a "peek", which counts as help.

### Shared fields

| Field | Meaning |
|---|---|
| `id` | Unique across all banks, e.g. `th-m12`, `fd-e3` |
| `topic` | Topic key or array of keys |
| `ref` | Guide section |
| `scn` | Optional key into `scenarios`: shows the case brief above the question |

HTML is allowed in question text, options and model answers.

## Question formats

### `mcq` (multiple choice)

```js
{ id: "th-m1", topic: "div", ref: "TH Area 1",
  q: "Question text",
  opts: ["Right answer", "Distractor", "Distractor", "Distractor"],
  a: 0,                       // index of the right option (options are shuffled on screen)
  why: "Why the answer is right, and why the tempting ones aren't." }
```

Exactly four options. Good distractors are the course's classic wrong answers: absolutes ("always", "only"), single-category thinking, "remove everything for everyone", or a purely moral or purely commercial argument.

### `spot` (diagnose a scenario)

```js
{ id: "th-s1", topic: ["digital", "eq"], ref: "TH Area 5",
  scenario: "<p>The design decision…</p>",
  q: "Optional prompt (a default is shown otherwise)",
  items: [
    { t: "A claim that names a real problem", bad: true, why: "Why it's a problem" },
    { t: "A red herring: true but not a problem", bad: false, why: "Why it isn't" },
  ],
  takeaway: "One line: who is excluded, why, and the fix." }
```

At least four items, with both kinds. Fully right = green, ≥ 75% = yellow.

### `decide` (choose, then see both lenses)

```js
{ id: "th-d1", topic: "div", ref: "TH Area 1",
  scenario: "<p>Optional scenario</p>",
  q: "What should the team do?",
  opts: [
    { t: "Option", v: "best", com: "Commercial-lens verdict", inc: "Inclusion-lens verdict" },
    { t: "Option", v: "ok",   com: "…", inc: "…" },     // defensible but not the strongest
    { t: "Option", v: "weak", com: "…", inc: "…" },
  ],
  why: "The principle that makes the best option best." }
```

Three or four options, exactly one `best`. Best = green, `ok` = yellow, `weak` = red.

### `budget` (prioritize within a budget)

```js
{ id: "th-b1", topic: ["prio", "a11y"], ref: "TH Area 11", budget: 300,   // in $k, or set unit: "pts"
  scenario: "<p>The situation and the budget</p>",
  q: "Choose the items you'd fund.",
  opts: [
    { t: "A blocker fix", cost: 40, must: true, pick: true, why: "Why it's non-negotiable" },
    { t: "A high-value item", cost: 90, pick: true, why: "…" },   // in the model plan
    { t: "A tempting item", cost: 60, why: "Why it can wait" },
  ],
  model: "<p>The model plan and its reasoning.</p>" }
```

Every `must` is also a `pick`; musts and the model plan must each fit the budget. Missing a must = red; otherwise ≥ 75% of the model plan = green, else yellow.

### `explain` (short answer)

```js
{ id: "th-e1", topic: "div", ref: "TH Area 1", marks: 2,
  q: "Question text",
  points: [
    P("What a grader looks for (1 mark)", ["regex|alternatives", "second keyword group"], 2),
    P("Second point", ["keyword"]),
  ],
  model: "<p>Model answer</p>" }
```

`P(text, keywords, min)` is a helper defined at the top of each bank: a point is "spotted" when at least `min` (default 1) of its keyword regexes match the student's answer (case-insensitive). `marks` must equal the number of points, and **the model answer must trigger every point**; the checker enforces both. The mock tests draw short answers with `marks` ≤ the mock's `maxShort` (default 3), or exactly `shortMarks` when it is set.

Add `def: true` to a 2-mark **definition** question (mark 1: the definition; mark 2: a Tims example or why it matters). It gets a "Definition" tag, and a mock's `draw.defs` puts that many definitions in Part B.

### `case` (multi-part case study)

```js
{ id: "th-c1", topic: ["digital", "econ"], ref: "TH Areas 2, 5, 9",
  title: "Express lanes",
  scenario: "<p>The case</p>",
  q: "Optional overall instruction",
  parts: [
    { q: "Identify two groups…", marks: 2, points: [P(…), P(…)], model: "<p>…</p>" },
    …
  ] }
```

Each part follows the `explain` rules. On the final tab every case is the final's **10-mark long answer**: five 2-mark parts that walk the six moves (Who · Why · Cost · Fix · Risk · Measure). The final mock's `caseMarks: 10` makes the checker enforce it.

### `mock` (timed paper)

```js
{ id: "th-mock-full", title: "Final exam paper", minutes: 90,
  mcqMarks: 2,                      // marks per multiple-choice question
  shortMarks: 2,                    // Part B draws only short answers worth exactly this (or use maxShort)
  caseMarks: 10,                    // checker: every case in the bank must total this
  caseLabel: "Long answer (case)",  // Part C's name on the paper
  note: "One line shown on the cover",
  draw: { mcq: 15, explain: 10, defs: 3, case: 1 } }   // defs: how many of the short answers are definitions
```

Each sitting draws a fresh paper from the bank, spread across topics. The draw can't ask for more items than the bank holds.

## Testing your questions

```bash
node scripts/check-banks.mjs
```

It checks unique ids, known topics, guide refs, option counts, one `best` per decide item, budget plans that fit, marks = points, valid regexes, and that every model answer triggers its own points. It exits non-zero on any problem.

In the browser, `__selfTest()` in the console (or opening `trainer/index.html?selftest`) runs the same checks. Then click through your new items once, in light and dark mode.

## Adding a tab

1. Create `trainer/banks/newtab.js` calling `BIS.addBank("newtab", {…})`.
2. Add `<script src="banks/newtab.js"></script>` in `trainer/index.html`, next to the other banks.
3. Add `"newtab"` to `BIS.order` in `trainer/index.html`.
4. Run the checker, and add the tab to the README's trainer table.

## Checklist before you open a pull request

- [ ] Guides rebuilt (`./scripts/build-guides.sh`) and checked for layout problems
- [ ] `node scripts/check-banks.mjs` passes
- [ ] New questions are original, and scenarios are framed as hypothetical
- [ ] README tables updated (page counts, self-test counts, item counts)
