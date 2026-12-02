# Testing Guide

> Keep this file to 100 - 150 lines once filled in. Every rule stays in; when a part grows
> long, move it to a linked doc rather than cutting it.

How to decide whether a behaviour gets a test, and at which level. Use it when writing a
spec's "Verify when done" checklist, when writing tests, and when reviewing them. Tools and
versions live in [ARCHITECTURE.md](ARCHITECTURE.md) and [the dependency manifest, e.g.
`package.json`]; commands in the `Makefile`.

**The root rule: test each behaviour once, at the lowest level that can see it.** Higher
levels only show that a rule proven lower down is wired in.

## 1. Should it be tested?

Write a test when a realistic change could break something [who, e.g. a visitor or the
owner] would notice, or break an invariant in [ARCHITECTURE.md](ARCHITECTURE.md).

**Always tested:**

- Every invariant in `ARCHITECTURE.md`, wherever a test, lint or [other automated check, e.g.
  the secret scan] can see it. Invariants only process or config can hold are kept by review.
- [Access rule — e.g. Every database access policy: what is allowed and what is refused]
- [Input rule — e.g. Every schema for external input: valid input passes, each kind of
  invalid input fails]
- [Ownership rule — e.g. Owner-only access, in both the pages and the actions they call]
- Each user flow's happy path from [PROJECT.md](PROJECT.md), once, end to end.
- Bugs, as the bug table below says.

**Left untested, because something else already covers it:**

- What the framework or a library guarantees ([e.g. routing, schema parsing]).
- What the type checker or lint already enforces.
- Styling and visual values: [e.g. the accessibility check covers contrast], and the rest is
  checked by eye (`manual`).
- Static copy: a test would only repeat the text.
- Implementation details: internal state, which function was called, class names.
- A rule already proven at a lower level.

### Bugs

A bug is shipped behaviour that differs from the spec, an invariant, or what [who, e.g. a
visitor or the owner] would reasonably expect. Write a regression test when an automated
check could have caught it **and** a realistic change could bring it back.

| Kind | Example | What to do |
| ---- | ------- | ---------- |
| Logic | [e.g. Wrong sort order, a crash on an empty field] | Regression test at the lowest level that reproduces it. It goes red before the fix. |
| Access or security | [e.g. Private data visible to the wrong user, an action that skips the ownership check] | Regression test, always: [database or integration]. |
| Accessibility or layout an existing check covers | [e.g. Sideways scroll on a phone, a missing label] | Extend the existing check to reach that page or state. |
| Visual only | [e.g. Spacing, alignment, a hover colour] | Fix it and check it by eye (`manual`). |
| Copy or content | A typo, wrong text | Fix it. |
| Environment or setup | [e.g. A wrong env var, a third-party outage] | Fix it; correct the doc if a doc was wrong. |
| Flaky or wrong test | A test that fails at random | Fix the test itself. |

## 2. Which level?

Start at unit and move up only when the level below cannot see the behaviour. Remove a level
the project does not have (no database, no UI) and its question below.

| Level | Tool | Sees | Spec tag |
| ----- | ---- | ---- | -------- |
| Unit | [e.g. Vitest, Testing Library] | One function, schema or component in isolation | `unit` |
| Integration | [e.g. Vitest] | Several real pieces together, with only the edges faked (below) | `integration` |
| [Database] | [e.g. pgTAP in `[folder]`] | [e.g. Access policies, table checks and triggers, where they live] | `database` |
| End to end | [e.g. Playwright with axe] | A real user flow in a browser, against [e.g. the seeded local stack] | `e2e` |

[Whole-site gates, if any — e.g. Lighthouse is a CI gate over fixed pages, set in
`[config file]`.] A gate is never chosen per feature.

Ask in order and stop at the first yes:

1. Can a pure function, schema or component with given inputs show it? **Unit.**
2. Does it need several of our modules working together ([e.g. an action validating,
   checking the owner and writing])? **Integration.**
3. Is the rule enforced by [the database, e.g. a policy, a check, a trigger]? **Database.**
4. Does it need a real browser: navigation, redirects, cookies, focus, the full page?
   **E2E.**

### Fakes stop at the edge

The **edge** is where the app meets something outside it: [modules whose job is reading or
writing an outside service, e.g. `[folder]/db.ts`], [third-party SDKs, e.g. email, error
tracking], and [framework runtime APIs, e.g. request headers, navigation]. Fake only the
edge. Everything inside it runs for real: logic modules, schemas, form parsing, components.

### Component tests

Find elements the way a user does: by role, label or visible text. Assert on what the user
sees or can do. Snapshot tests and assertions on class names or style values stay out: they
fail on harmless changes and do not say which rule broke. What a component shows for given
props is a unit test; anything needing a real page, navigation or data is e2e.

### End to end

- A rule a lower level proves gets one e2e **wiring check** per page or form that shows it
  reaches the screen, not one per case.
- Page-wide checks run at [viewports, e.g. phone and desktop] only.
- [Theme rule, if any — e.g. Light theme only; contrast unit tests cover the dark colours]
- A single global rule ([e.g. reduced motion]) is checked on [e.g. one page per area].
- [Shared check, if any — e.g. Pages a plain visit reaches are checked for accessibility in
  `[file]`. A feature spec checks only states that file cannot reach.]
- Tests read [the committed seed data, e.g. `[file]`] and do not insert their own rows.

## 3. Spec tags

Each item in a spec's "Verify when done" checklist names its level, for example
`(unit and e2e)`.

- The main level is the lowest one that can see the rule.
- Add `and e2e` only for the single wiring check described above.
- `manual` is for visual-only or copy criteria, checked by eye on [where, e.g. the local dev
  server] before commit. Logic, access and data always get a test.
- [Test-first or not — e.g. A spec's checklist reads: "Each has a test, written first, unless
  tagged `manual`."]

## 4. Worked examples

| Behaviour | Decision | Why |
| --------- | -------- | --- |
| [A pure function, e.g. a title becomes a URL slug] | Unit | A pure function shows it |
| [An input schema, e.g. the signup form rejects a malformed email] | Unit | A schema for external input |
| [An action, e.g. saving with invalid input writes nothing and returns field errors] | Integration | The action and its parsing run together; [the outside service] is faked at the edge |
| [An access rule, e.g. a visitor cannot read a private record] | [Database] | The rule lives where it is enforced |
| [The core user flow from PROJECT.md] | E2E | A real flow across pages |
| [A form shows a field error] | E2E, once | Wiring check; each rule is proven by the unit test |
| [The same field rule, again in e2e] | Leave out | The unit test already proves it |
| [A visual detail, e.g. the gap between cards] | `manual` | Visual only |
| [A fixed heading or label text] | Leave out | Static copy |
| [Framework behaviour, e.g. link prefetching] | Leave out | Framework behaviour |

## 5. When the guide has no answer

Pick the lowest level that can see the behaviour and say in the pull request that the guide
did not cover it. [Who decides, e.g. The owner] decides at review, and the case becomes a
new row in section 4.

## 6. Review checklist

Check each new or changed test and each spec checklist item:

1. Every checklist item has a tag, and its main level is the lowest that can see it.
2. Every test traces to a checklist item, an "always tested" item, or a row of the bug table.
3. Each rule is checked at one level, plus at most one e2e wiring check.
4. Fakes stop at the edge.
5. Component tests find elements by role, label or text, and assert on what the user sees.
6. A bug fix's regression test went red before the fix; the pull request says so.
7. `manual` covers only visual or copy criteria, and the pull request says they were checked.
8. Any case the guide did not cover is named in the pull request.
