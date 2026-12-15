# AvaStack

**An AI production system for creators who would rather ship than prompt.**

AvaStack is a set of agent skills, production rules, and quality gates for making
original short-form and long-form video with an AI partner. It is built around a
simple idea: an agent should not just generate. It should research, plan, direct,
edit, check its own work, and only then publish.

> Status: **v0.1 local draft.** Nothing here is published yet, and no result is
> claimed that has not been measured.

## Why this exists

Most AI video workflows fail in predictable ways:

- still images pretending to be animation;
- voice, picture, and sound that do not match each other;
- a full batch produced before anyone approved one sample;
- copied styles, copied scripts, copied characters;
- impressive-sounding numbers with no evidence behind them.

AvaStack turns the fixes into reusable skills an agent can follow every time.

## The production crew

| Role | Job |
|---|---|
| **Director** | Owns the brief, the reference, and the final quality call |
| **Writer** | Researches first, then writes story with scene timings |
| **Animator** | Builds real movement, never a slideshow in disguise |
| **Editor** | Syncs voice, picture, captions, and scene-matched sound |
| **Publisher** | Checks metadata and rights before anything goes public |

See [`agents/ROLES.md`](agents/ROLES.md).

## First skills pack

| Skill | What it does | Status |
|---|---|---|
| [Reverse-Engineering Video](skills/reverse-engineering-video/SKILL.md) | Measure a reference frame by frame before rebuilding its style | Draft |
| [Animation Agent](skills/animation-agent/SKILL.md) | Code-built 3D Shorts with a proof-frame gate | Draft |
| [Podcast Clipping](skills/podcast-clipping/SKILL.md) | Exhaustive viral-moment extraction and vertical rendering | Draft |
| [Faceless YouTube](skills/faceless-youtube/SKILL.md) | Channel system: research, scripts, thumbnails, review loop | Draft |
| [Design Taste](skills/design-taste/SKILL.md) | Anti-generic design checks for sites, thumbnails, and channel art | Draft |
| [Sample Acceptance](skills/sample-acceptance/SKILL.md) | Prove one sample on a phone before any batch | Draft |

## The constitution

Every skill obeys [`CONSTITUTION.md`](CONSTITUTION.md). The short version:

1. Real movement only.
2. Voice, picture, and sound in sync.
3. Loud and clear on a phone.
4. Original work only — systems may be studied, assets may not be copied.
5. One approved sample before any batch.
6. Honest numbers, always.

## How to use it

1. Give your agent `CONSTITUTION.md` first. It outranks every skill.
2. Pick the skill that matches the job and give the agent that `SKILL.md`.
3. Assign the roles in `agents/ROLES.md` — one agent can play them in
   sequence, checking its own work at each handoff.
4. Enforce the proof gate: one sample, approved on a phone, before any batch.
5. Before publishing anything from your fork, run
   `scripts/check-private.sh`.

## What is not in this repo

No credentials, no private channel data, no client work, no copied third-party
skill packs, and no unpublished personal material. See
[`docs/PRIVATE-BOUNDARY.md`](docs/PRIVATE-BOUNDARY.md).

## Roadmap

See [`ROADMAP.md`](ROADMAP.md).

## License

MIT — see [`LICENSE`](LICENSE). Third-party tools referenced in
[`tools/README.md`](tools/README.md) keep their own licenses and are linked,
not vendored.
