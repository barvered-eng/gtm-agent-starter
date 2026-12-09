---
name: distill
description: "Interview the owner one question at a time to turn an idea in their head into a written document (a plan, a proposal, a role description, a policy, a decision memo). Use for /distill, \"interview me\", \"help me articulate\", \"help me write up my thinking on X\", or any time the owner has a fuzzy idea and needs a doc. Not for summarizing existing material they already have."
---

# Distill: Interview, Then Synthesize

Extract the thinking that lives in the owner's head through a structured one-at-a-time interview, then write the document they could not have dictated cold. The interview IS the product. A mediocre interview produces a generic document. A good interview surfaces decisions the owner hadn't made consciously yet.

## Why this works

People hold ideas as intuitions, not specifications. Asking for "the whole picture" up front gets a rehearsed, shallow answer. Asking one question at a time, each built from the previous answer, forces decisions one at a time and surfaces contradictions while they're cheap to fix. The synthesis then writes itself, in the owner's own words.

## Phase 1: Setup

1. Confirm the target: what document, roughly what it should do. One sentence back to them.
2. Tell them the plan: about 12 questions, one at a time, follow-ups where an answer opens a door, an early stop the moment the material runs dry, synthesis at the end. Ten to fifteen minutes.
3. If relevant context exists (a file in `knowledge_base/`, a note in `memories/`, something in `active_work/`), use it to sharpen questions. Don't re-ask what the context already answers.

## Phase 2: The interview

**Anchor question first.** Question 1 is always audience and purpose: who is this for, what is it (internal vs external, a plan vs a policy vs a decision). Every downstream question depends on it.

**One question per turn. Never batch.** Each question is built from the accumulated answers, not from a pre-baked list. A question the previous answer already made irrelevant means you're running a script, not an interview.

**Reflect before asking.** Open each turn by playing back, in one or two sentences, what the previous answer locked in. If a phrase they used is strong, repeat it verbatim. It may become the document's spine.

**Chase open threads:**
- Half-answered questions get a numbered follow-up ("Question 7b").
- Cut-off or garbled answers (voice-to-text) get "finish that thought", never a guess.
- Vague answers get a concrete option to react to. Reacting is easier than generating.

**Probe the boundaries.** Fuzzy ideas live at the edges. Where applicable, cover:
- Scope: what's explicitly in, what's explicitly out
- Authority: what this role/plan/policy can decide vs influence, and what happens on violation
- Adjacency: who already owns the neighboring territory, and where the seam is
- Money: who owns the budget, who's accountable
- Failure: what happens when it goes wrong, who's accountable
- Time: what happens first, what's deliberately deferred

**Capture negative space.** When they say "leave that out" or "not relevant", record it. It becomes a "deliberately left out" section. An explicit omission reads as judgment. A silent one reads as an oversight. Do this every time.

**Stop early on purpose.** Target about 12 questions, follow-ups included. Stop and move to closing as soon as any of these is true:
- Two consecutive answers add nothing the document doesn't already have.
- They start repeating a phrase they've already given you.
- Every applicable boundary is covered and the anchor question is fully answered.

Say it out loud: "I think we have it, the rest would be padding. Two closing questions."

**Close with two questions:**
1. Form: length, and one artifact or two (one-pager, full doc, or both).
2. Catch-all: "What did you expect me to ask that I didn't?"

## Phase 3: Synthesis

**Default output: two artifacts.** A one-pager (mandate, why, scope, model, scorecard, first moves) and a full structured document (2-3 pages, numbered sections). Skip the pair only if they asked for a single form.

**Rules:**
- Preserve their strong phrases verbatim. The document should sound like their idea, because it is.
- Never invent facts, numbers, names, or positions they didn't give. A gap is a gap: ask, or leave `[PLACEHOLDER]`.
- Include **What This Document Deliberately Leaves Out**, built from the negative space. If nothing was excluded, say so instead of dropping the section.
- End the chat summary with 1-2 flags: the most quotable lines, and anything politically sensitive a reader might trip on.

**Voice.** Load `my-voice` before writing anything other people will read. Its AI-tell ban list applies to every document. Their phrasing outranks the voice guide: if a line is their own words, keep it.

## Delivery

- Belongs to an existing project → `active_work/projects/<slug>/`
- Standalone → `active_work/scratch/`
- Two artifacts go in the same folder: `<slug>_onepager.md` and `<slug>.md`.
- Then `open <path>` so they see it. If they want it in Google Docs, Notion or Slack, that's a copy, not the home. The markdown stays.

## Anti-patterns

- Asking questions whose answers are already in the conversation.
- Batching 3 questions "to save time". They answer the easiest one and the others die.
- Padding to a number. A short interview that exhausted the material is a success.
- Paraphrasing away their language in the synthesis.
- Speculating about the future of the idea. If they declined to guess, the document declines too.
- Turning the interview into a form. If an answer opens an unexpected door, walk through it.
