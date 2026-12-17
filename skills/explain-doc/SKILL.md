---
name: explain-doc
description: Turn a code change, module, or concept into a one-page HTML explanation the user can actually understand (why, alternatives, where it breaks, one example traced end to end, optional quiz). Use only when the user explicitly asks for a document: "explanation doc", "make it an explanation doc" (Korean: "설명 문서로", "설명 문서 만들어줘"), or invokes explain-doc. A plain "I want to understand this" is answered in chat, a piece at a time, not with this skill. Not for quick questions.
---

# Explanation doc

Goal: not easy-to-read text, but text that leaves the reader understanding. Understanding comes from "why, what else was considered, where it breaks" and from tracing one concrete example end to end. Match the look of [assets/example.html](assets/example.html) (a made-up retry change); open it once before the first doc.

Write in the user's language.

## 1. Pick the subject
- "What you just did" / "this": the last change in this session and the reasons given for it.
- A file, folder, commit, PR or concept name: that. If ambiguous, say in one line what you took it to mean and go on.
- If the scope is wide (a whole module), split it: one doc, one topic. Say which topic this doc covers.

## 2. Gather
- Read the real code, the diff and the surrounding code.
- Look for the reasons in records: `work/decisions.md`, plans and designs in `work/`, commit messages, this conversation. **Keep reasons found in records apart from reasons you are inferring now.**
- Known-concepts list: if the user's instructions name one (for example a note in their vault), read it. Concepts listed as known get one line; others are explained from the basics. If there is none, skip this.

## 3. Structure (in this order; the first screen should be enough on its own)
1. **Title**: what was done, in one sentence.
2. **In one line**: what it is and why it matters. If something important was deliberately *not* done, say it here too.
3. **One diagram**: five boxes or fewer, showing how data or requests flow. Inline SVG or HTML, never ASCII.
4. **One example, end to end**: "this input comes in → here → result", step by step. Compare the case that works with the case that breaks, as tabs. Mark hypothetical cases in the tab name. Add a step-through button only when there are more than four steps.
5. **Reasons**: why / rejected alternative / when it breaks, one sentence each ("X, so it breaks when Y"), plus **a rule for next time**: one sentence on when to make the same choice and when to choose differently.
6. **Background** (collapsed): known concepts in one line with a "known" tag; new concepts from the basics with a "new" tag.
7. **Code** (collapsed): in story order, not file order. One line before each snippet on what happens there. Quote from the real files and give the location (file:line or commit).
8. **Quiz** (collapsed, optional): about three questions on what the reader must understand, no trick questions. At least one applies the idea to a new situation not in the doc. Vary the position of the right answer and keep options similar in length. Each option gets its own feedback when clicked.
9. **Last line**: what you read and did not read, and where you guessed.

## 4. Writing
- One idea per sentence.
- Explain each term or code name the first time it appears, in the same sentence. Use analogies only if the user asks.
- Numbers are real settings; made-up values are marked "(example)".
- Mark guesses "(guess)". Never drop an earlier "unverified".
- Length: even fully expanded, one topic. If it overflows, split.

## 5. HTML
- One self-contained file: inline CSS and JS, no network requests, under 512 KB.
- Use theme variables with fallbacks so it looks right both inside a host that themes it and in a plain browser, for example `var(--background,#fff)`, `var(--foreground,#171717)`, `var(--muted,#f4f4f5)`, `var(--border,#e5e5e5)`, `var(--chart-1,#2563eb)`.
- No `100vh`. Readable at phone width.
- The page is read-only. Do not add input fields; if the user wants to record their own thoughts, they say so in the chat.

## 6. Save and show
- Save to `work/explain/YYYY-MM-DD_topic.html` when the project has work notes (or `explain/` in a repo-less work folder). Otherwise ask once where to keep them.
- If the host can show HTML inline (for example Orca's `ORCA_CHAT_SCRATCH_DIR`), copy the file there under a new name and show it.
- Chat reply: one or two sentences on what the doc explains, plus its path. Do not repeat the content in chat.
- If you explained new concepts and a known-concepts list exists, add them under its "new" section and say so in one line (do not ask). Move items to "known" only when the user says so.
