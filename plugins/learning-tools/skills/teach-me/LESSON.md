# Lesson page specification

Every lesson page meets every item below. Walk the list before step 5.

## Explanation

- **One core idea.** State it at the top in a highlighted box, in one or two plain sentences.
- **Mechanism first.** Explain how it works before any commands or steps.
- **One analogy.** Pick one everyday analogy (a receptionist, a switchboard, a post office) and carry it through the whole lesson, including the simulator's labels. Use only that one.
- **No prior knowledge.** Define each piece of jargon in plain words the first time it appears. End with a "Words you'll meet" list.
- **Docs translated.** When quoting official docs, use a two-column table: "The docs say" (the exact quote) | "In plain words".
- **Goal box.** A short boxed section, "Why this matters for <goal>", connecting the idea to the goal in `course.md`.

## Interactive simulator (the most important part)

- A small visual of the mechanism: boxes or icons for the parts, and animated dots or arrows showing what moves between them.
- Buttons that change the situation ("send a message", "close the lid", "try the forbidden thing"). The visual reacts to every button.
- A live log under the visual that narrates each step in plain words: green for success, red for blocked, amber for waiting. Colour is never the only signal: prefix each line with a word or symbol too.
- A checklist of 2-3 small challenges ("make X happen", "try Y and see why it fails"). Each item ticks itself when the user achieves it in the simulator.
- A reset button that returns the simulator to its starting state.
- If there is something hands-on to do for real, write it as numbered steps that point back to what they saw in the simulator.

## Make it stick

- 3-5 multiple-choice questions at the end, answered from memory:
  - Every option in a question has the same number of words, so the formatting gives nothing away. Count them.
  - Options are shuffled on each page load.
  - An explanation shows after each answer, for right and wrong answers alike.
- One "Explain it to a friend in two sentences" recall box, with a model answer hidden until opened (`<details>`).
- One beginner-friendly primary source recommended to read next.
- A closing line inviting follow-up questions in the chat.

## Trust and size

- Facts checked against official, high-trust sources read in this run, cited in the page as numbered references with links.
- About 15 minutes of reading and playing. If it runs longer, the lesson holds more than one idea: split it and update the plan.

## Design

Clean and calm, Tufte-like: a readable serif body font, generous margins, few colours, no decoration that carries no meaning. Works on a phone, supports dark mode (`prefers-color-scheme`), and prints cleanly (hide the buttons, show the challenges and quiz answers as plain text). Respect `prefers-reduced-motion`: the simulator still works with animation off.

## Shared assets

`~/learning/assets/` holds what every lesson reuses, so all lessons look and behave the same:

- `lesson.css`: typography, layout, the core-idea box, goal box, docs table, log colours, dark mode, print styles.
- `quiz.js`: renders questions from a data object in the page, shuffles options, shows explanations.
- `sim.js`: helpers for the simulator (moving a dot between parts, writing a log line, ticking a challenge, reset).

Each lesson links them with relative paths (`../assets/...`) and holds only its own content, simulator wiring and quiz data. Lessons must open straight from disk, with no server and no network except for reference links.

When a lesson needs something the assets lack, add it without changing what existing lessons rely on: a new function or class, never a changed signature or a restyled existing class.
