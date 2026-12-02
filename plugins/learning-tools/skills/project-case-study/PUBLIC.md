# Public version

Rules for `local-docs/case-study-public.html`. Make it only when the user asked for the public version in this run.

The public version is written so it could become a project page on the user's site. It reads as a description of the project, not of the user's job search or learning.

## Build it

1. Start from the finished reference `local-docs/case-study.html`, so both versions state the same facts. If it does not exist or is out of date, run steps 1 to 3 of [SKILL.md](SKILL.md) first.
2. Make a copy and apply every rule below.
3. Set the title and eyebrow to "public version", and drop the date from the head comment (keep the commit).

## Remove

- Every `.private` "Explain it in an interview" box.
- Job-hunting and learning motives: interviews, vacancies, "to learn X", "to show Y", personal goals. State the technical reason instead, or drop the sentence.
- Dates on content: "fixed 2 Dec", "since October", "as of today". Describe the current state.
- Internal issue and PR numbers, and links to private issues. A known issue stays only as a description of the gap or the planned improvement.
- Secrets, environment variable values, keys, project refs, internal URLs, personal email addresses and other personal details. Environment variable names may stay.
- Anything from `local-docs/` files other than the reference case study.

## Keep

- All 16 sections, in order, with the same plain-English summaries, technical detail, flows and packages tables.
- Section 15, reworded as trade-offs and what's next, without severities tied to internal tracking.

Done when: a search of the file finds no `class="private"`, no issue or PR reference such as `#123` outside the `<style>` block, no dates, no email addresses and no `[bracketed]` placeholders.
