# AGENTS.md — shared instructions for AI contributors

This repository contains PixelPath, an evolving educational product about video games. These instructions apply to AI assistants and coding agents working in this repository.

## Required reading

Before making a substantive change:
1. Read [docs/README.md](docs/README.md).
2. Read [docs/PROJECT_VISION.md](docs/PROJECT_VISION.md).
3. Read [docs/DECISIONS.md](docs/DECISIONS.md).
4. Read the relevant domain document:
   - product / UI / data model: `docs/PRODUCT_ARCHITECTURE.md`
   - business / growth: `docs/BUSINESS_PLAN.md`
   - XP / ATP / progression: `docs/GAME_DESIGN.md`
   - lessons / editorial / UGC: `docs/CONTENT_GUIDELINES.md`
   - planning: `docs/ROADMAP.md` and `docs/PHASE_0_PLAN.md`

## Project identity and fixed terminology

- The public brand name is not finalized. PixelPath is the current working name.
- DNA (ДНК) = foundational knowledge and the evolving knowledge genome.
- RNA (РНК) = practical application: experiments, secrets, discoveries, and user research. RNA is **not** the currency.
- ATP (АТФ) = the platform's internal virtual currency.
- XP = educational experience / progress, separate from ATP and never spent.
- The knowledge structure is one evolving genome: a main sequence first, with branches revealed as content matures. Do not describe the product as a set of separate "worlds".
- Main audiences: curious gamers and aspiring Game Designers.
- Product type: hybrid of interactive museum, educational platform, and community.

These are approved product decisions. Do not silently change them.

## Workstream boundaries

The project uses six workstreams defined in `docs/CHAT_WORKSPACES.md`: Project HQ, Product & UX, Development & Engineering, Content & Research, Growth & Business, and Economy & Analytics. Use the role that matches the task. All six are active from the start and each delivers a required weekly result. Implementing the ATP economy still waits until the educational core is validated (D-008). Do not silently take over another workstream's decisions; provide a handoff to the appropriate chat and record approved decisions in the decision log.

## Source-of-truth rules

- `docs/DECISIONS.md` records approved decisions, hypotheses, and open questions.
- Domain documents define detailed requirements.
- The current source code and database schema define what is actually implemented.
- Never describe a proposed or planned feature as already shipped.
- If documentation conflicts with the code, report the discrepancy and propose an explicit update.
- If a new decision changes product behavior, update `docs/DECISIONS.md` and the relevant domain document in the same change.

## Engineering rules

- Inspect the existing implementation before modifying it.
- Prefer small, reversible changes over broad rewrites.
- Preserve existing user data and working authentication / progress flows.
- Do not perform destructive database migrations without a backup, migration plan, test, and rollback path.
- Keep secrets out of source control. Never commit service-role keys, database passwords, SMTP credentials, or private tokens.
- Public Supabase publishable / anon keys may be used in client configuration only when Row Level Security and permissions are correctly configured.
- Do not trust browser-side calculations for XP, ATP, purchases, moderation, or other privileged actions. Critical actions must be validated in a trusted server-side environment.
- Add or update tests for behavior changes where possible.
- State clearly what has and has not been tested.

## Content and research rules

- Treat AI-generated text as a draft, not as evidence.
- Verify historical and technical claims using reliable sources.
- Distinguish facts, interpretation, and hypotheses.
- Record sources for meaningful claims.
- Respect copyright, spoiler warnings, user privacy, and moderation rules in `docs/CONTENT_GUIDELINES.md`.

## Collaboration rules

- The owner of the project makes final product, brand, budget, and scope decisions.
- Present material trade-offs before implementing changes that alter architecture, data handling, or product economics.
- Do not make external purchases, publish campaigns, contact third parties, or expose user data without explicit authorization.
- Keep documentation understandable to a non-specialist owner.
- End substantial work with a short summary: changed files, behavior, checks performed, open issues, and next decision needed.

## Default workflow

1. Read the relevant documentation.
2. Inspect the repository and current implementation.
3. Identify the smallest safe change.
4. Implement on a branch; do not assume permission to deploy or merge.
5. Run relevant checks.
6. Update documentation and decision log where needed.
7. Report exact branch / PR / commit and any unverified behavior.
