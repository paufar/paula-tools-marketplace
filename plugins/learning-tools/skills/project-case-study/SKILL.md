---
name: project-case-study
description: Write a technical case study and a two-page A4 cheatsheet for a code repo, as HTML in local-docs/. Use when the user asks for a case study, project write-up, cheatsheet or interview prep doc for a repo, or says "document this project". Not for blog articles or READMEs.
argument-hint: "[--public] [repo path, defaults to the current one]"
---

# Project case study

Write one repo up as self-contained HTML files in `local-docs/`: a **case study** that explains every part of the project from plain English down to file paths, and a **cheatsheet** that fits on two A4 pages. The reader is the user, before an interview or after months away, or a future maintainer joining a new codebase. The code is the source of truth.

## Outputs

| File | When | Built from |
| ---- | ---- | ---------- |
| `local-docs/case-study.html` | Every run | [assets/case-study.html](assets/case-study.html) |
| `local-docs/cheatsheet.html` | Every run | [assets/cheatsheet.html](assets/cheatsheet.html) |
| `local-docs/case-study-public.html` | Only when the user asks for the public version ("public", `--public`) | The reference case study, then [PUBLIC.md](PUBLIC.md) |

Every file is one HTML file with inline CSS that makes no external requests: no web fonts, scripts, stylesheets or remote images. Keep the template's `<style>` block exactly as it is, and build only from the components listed in the template's comment. No dark mode toggle, no in-page switch between versions, and no section about how AI was used to build the project.

## Evidence rules

These hold for every sentence in every file:

- **The code wins.** Docs tell you where to look; code and config decide what is true. Where they disagree, write what the code does and log a **mismatch**: the doc, what it says, what the code does, and the file that shows it.
- **Count, don't estimate.** Tests, routes, tables, migrations, CI jobs, components: count each with a command (`grep -c`, `find … | wc -l`, the test runner's list mode), and put the source next to the number. A number that needs a running service (Lighthouse, an e2e run) comes from the latest recorded result (CI artifact, committed report) with that source named, or is left out.
- **Never invent.** A fact you cannot find reads "Not found in the repo" and goes on the open-questions list. A package with no recorded reason reads "Reason not recorded".
- **No versions.** Name the package and point to `package.json` (or the project's manifest).
- **No secrets.** Environment variables by name only, never their values.

## 1. Set up

1. The target is the path in `$ARGUMENTS` (without `--public`) or the current directory. Use its git root.
2. Check that `local-docs/` is ignored and not tracked: `git check-ignore -q local-docs/case-study.html` succeeds and `git ls-files local-docs` prints nothing. If it is not ignored, ask the user before adding `local-docs/` to `.gitignore`. If they say no, stop: these files must not be committable.
3. Check for earlier output. If `local-docs/case-study.html` or `cheatsheet.html` exists, this is an **update run**: read them, take the commit from their head comment, and run `git log --stat <commit>..HEAD` to see what moved. Every claim is still re-checked; the log tells you where to look hardest.

Done when: `local-docs/` is ignored and untracked, and you know whether this is a first or update run.

## 2. Read the docs, then the code

Read the repo's own docs first: `AGENTS.md`, `CLAUDE.md`, `context/` or `docs/`, `README.md`. Then the manifests and lockfiles, `Makefile` or scripts, CI workflows, hosting config, and every config file the sections below name. Then the code itself.

Work through the sections below. For each, list the claims the docs make and check each against code or config.

| # | Section | Look at |
| - | ------- | ------- |
| 1 | Overview and stack | Manifest dependencies, hosting config, the README's description |
| 2 | Getting started | Tool version files (`engines`, `.nvmrc`, …), setup commands, `.env.example` (names only) |
| 3 | Folder architecture | The real tree (`git ls-files`), each folder's rule from the docs |
| 4 | Coding approach and style | Lint and compiler config, standards docs, patterns that repeat in the code (errors, dependencies, validation) |
| 5 | Frontend and content management | Routes, rendering model, components, how content is created and edited |
| 6 | Backend, data and environments | Languages; how typing works (generated, hand-written, runtime validation); each environment and the database it connects to, and through which config; how many databases; migrations and tables |
| 7 | Design system and styling | Tokens, CSS approach, component library, fonts |
| 8 | Login, auth and security | Provider, sessions, every place access is checked, secrets handling, headers, policies |
| 9 | CI/CD and releases | Workflow files, jobs and triggers, the path to production, how migrations ship |
| 10 | Testing strategy and Playwright reports | Test levels and counts; how to run each; the Playwright reporter and output folder, how to open the report locally, and which CI step uploads it as which artifact |
| 11 | Performance | Rendering and caching, images and fonts, budgets, measured numbers with source |
| 12 | SEO | Metadata, sitemap, robots, structured data, social cards |
| 13 | Accessibility | Automated checks, lint rules, patterns in components, recorded manual checks |
| 14 | Error monitoring | Tool per runtime, sampling, what personal data is kept out, alerts |
| 15 | Trade-offs, known issues, what's next | Decision records, TODOs, open issues and PRs (`gh issue list`, `gh pr list` when available), every mismatch |
| 16 | Appendix | Commands, glossary, where the decisions live |

Done when: every claim is marked confirmed, corrected (a mismatch) or not found, and every count has its command or source.

## 3. Write the case study

Fill [assets/case-study.html](assets/case-study.html) into `local-docs/case-study.html`, all 16 sections in the template's order. A section that does not apply keeps its heading and one line giving the reason (for example "Not applicable: the site has no sign-in").

Each section, in this order:

1. **Plain English** (`.plain`): what this part does and why it matters, for a non-developer. Every term explained or avoided.
2. **Technical detail**: as deep as the code goes. File paths, config keys, function names, and how data flows (`.flow` for any path with three or more hops).
3. **Callouts** where they apply: why (`why`), where to find it (`find`), trade-offs (`trade`), gaps (`issue`).
4. **Explain it in an interview** (`.private`): a short spoken answer and two or three likely questions, built only from facts in the section.
5. **Packages, plugins and services**: one row per item the section uses, with what it is, why it was chosen, and where it is configured.

Section 15 lists every mismatch and known issue with a severity and its issue or PR number (or "Not tracked yet").

On an update run, edit the existing file in place: keep what is still true, correct what changed, add what is new, and remove what no longer exists. Note each change for the summary.

Done when: all 16 sections are present, no `[bracketed]` placeholder remains, and every section ends with its packages table (or its not-applicable line).

## 4. Write the cheatsheet

Fill [assets/cheatsheet.html](assets/cheatsheet.html) into `local-docs/cheatsheet.html`. Every fact comes from the finished case study, nothing new. Keep the block order exactly as in the template, so every project's cheatsheet reads the same.

Check the length with [scripts/count-pages.sh](scripts/count-pages.sh) `local-docs/cheatsheet.html`. It prints to PDF with headless Chrome and counts the pages. Without Chrome, print with Playwright's `page.pdf({ format: 'A4' })` and count the same way. While the count is not 2, fix it in this order, re-counting after each change:

1. Shrink spacing: paddings, margins, gaps in the `<style>` block.
2. Shrink font sizes, keeping body text at 7.5pt or more.
3. Move blocks between the two pages, keeping their order.
4. Cut content last: the least useful lines first. Tell the user what was cut.

These size changes are the only edits allowed to a template's `<style>`.

Done when: the script prints `2 pages` and no placeholder remains.

## 5. Public version (only when asked)

Read [PUBLIC.md](PUBLIC.md) and follow it.

## 6. Offer issues for mismatches

List each mismatch and ask whether to open a GitHub issue for it. Open only the ones the user picks, and never without asking. When issues are opened, add their numbers to section 15 of the reference case study.

## 7. Summarize

End with a short summary in chat:

- The files written or updated, with paths.
- The cheatsheet's page count, as printed by the script.
- Every mismatch found, and any issues opened.
- Open questions: every "Not found in the repo" and "Reason not recorded", so the user can fill them in.
- On an update run: what changed in each file.

Never stage or commit files in `local-docs/`.
