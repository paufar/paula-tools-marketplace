---
name: teach-me
description: Teach the user a topic as a short beginner course, one interactive HTML lesson at a time, each with a simulator of how it works, a quiz and cited sources.
disable-model-invocation: true
argument-hint: "[topic, or blank to resume a course]"
---

# Teach me

Teach the user a topic like a beginner course. Each lesson is one self-contained HTML page that explains **how it works**, not only what to type, and lets them play with the mechanism in a simulator. One lesson per run of step 4, then stop and wait for their questions.

Everything lives in `~/learning/`, outside any repo. The user's goal for a topic is personal, so never write it into a repo, issue or commit.

```
~/learning/
├── assets/                 ← shared by every course: lesson.css, quiz.js, sim.js
└── <topic-slug>/
    ├── course.md           ← the brief, the lesson plan, progress
    ├── index.html          ← list of lessons, links to each
    └── NN-<lesson-slug>.html
```

## 1. Find or start the course

The topic is `$ARGUMENTS`.

- **Blank**: list the folders in `~/learning/` (skip `assets/`) with the next lesson from each `course.md`, and ask which to continue or what new topic to start.
- **Matches an existing course** (`~/learning/<topic-slug>/course.md`): read `course.md` and go to step 4 with the first lesson not marked done. Tell the user which lesson that is.
- **New topic**: go to step 2.

Done when: you have one course folder and know whether it is new.

## 2. Brief

Ask, one question per message, for what is not already in the request:

1. **Why** they want to learn it: the real-world goal, as concrete as they can make it.
2. **Background**: what they already know around the topic, and what they know they don't.

Write `course.md` with a `## Brief` section: topic, goal, background, in their words.

Done when: `course.md` exists with all three filled in.

## 3. Plan the course

Research the topic against official, high-trust sources (the project's own docs, standards bodies, specs, the vendor's documentation). Then propose a lesson plan:

- Each lesson teaches **one core idea** and takes about 15 minutes.
- Order lessons so each one needs only the ones before it.
- Bend the plan toward the goal: lessons the goal depends on come early, and anything the goal never touches is cut or marked optional.
- Skip what the background already covers, and say what you skipped.

Show the plan as a numbered list: title and the one-sentence core idea. Ask the user to confirm or change it. Then add it to `course.md` as a `## Plan` checklist (`- [ ] 01 <title>: <core idea>`), and create `index.html` using the shared assets.

Done when: the user has confirmed the plan and it is in `course.md`.

## 4. Build one lesson

Read [LESSON.md](LESSON.md) before writing anything. It is the full specification of a lesson page and the shared assets, and every lesson must meet all of it.

1. If `~/learning/assets/` is missing, build the shared stylesheet, quiz widget and simulator helpers first, as LESSON.md describes. If it exists, read it and reuse it.
2. Research this lesson's core idea in primary sources. Every fact in the page comes from a source you read in this run, cited as a numbered reference. Where sources disagree or you could not confirm something, leave it out or say so in the page.
3. Write `NN-<lesson-slug>.html` and add it to `index.html`.

Done when: the file exists and you have walked LESSON.md item by item and each one is in the page.

## 5. Test it in a headless browser

Load the page from disk in a headless browser already on the machine. If there is none, ask the user before installing anything, and say the page is untested if they decline.

Check, and fix the page until each passes:

- No console errors or failed requests on load.
- Every button and control can be clicked without an error, and clicking it changes the simulator or the log.
- Each challenge in the checklist ticks when you perform it in the simulator.
- Each quiz question shows an explanation after an answer, and the recall box opens.
- At 375 px wide, the page does not scroll sideways (`document.documentElement.scrollWidth <= window.innerWidth`).
- In dark mode and print media, text stays readable. Take a screenshot of each and look at it.

Delete the test script and screenshots afterwards, or keep them outside `~/learning/`.

Done when: every check above passes on the final version of the page.

## 6. Hand it over

Open the page in the user's browser (`open` on macOS, `xdg-open` on Linux). In chat, give the lesson title, its core idea, and the challenges to try. Ask what they want to dig into: follow-up questions are the point.

Answer follow-ups in chat. If an answer shows the lesson was wrong or unclear, fix the page and test it again. If a question is big enough to be its own lesson, offer to add it to the plan.

When they are ready to move on, tick the lesson in `course.md`, add one line under `## Notes` on anything they found hard, and go back to step 4 for the next lesson. Use those notes when writing later lessons.

Done when: the user has said they are done for now, or the last lesson is ticked. At the end of the course, suggest one next step toward their goal.
