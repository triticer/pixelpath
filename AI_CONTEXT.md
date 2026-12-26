# AI_CONTEXT.md — PixelPath project briefing

Use this file as the short entry point when connecting a new AI assistant to PixelPath.

## First read

Read these files from the repository before proposing or making substantial changes:

1. `docs/README.md` — map of project documentation.
2. `docs/PROJECT_VISION.md` — purpose, audience and product principles.
3. `docs/DECISIONS.md` — approved decisions, hypotheses and open questions.
4. The relevant specialist document listed in `docs/README.md`.
5. `AGENTS.md` — collaboration, safety and engineering rules for AI contributors.

## Workstream organization

Project work is split into six chats: Project HQ, Product & UX, Development & Engineering, Content & Research, Growth & Business, and Economy & Analytics. All six are active from the start, and each delivers a required weekly result. The dedicated instructions and handoff protocol are in `docs/CHAT_WORKSPACES.md`.

## Short project briefing

PixelPath (working name; brand is being reconsidered) is a hybrid of:
- an interactive museum of video game history;
- an educational platform for understanding game design;
- a community where users can publish and discuss research about games.

Main audiences: curious gamers and aspiring Game Designers.

The educational product is one evolving **genome of knowledge**. It starts as one main sequence; thematic branches become visible only when enough connected content exists. Do not model it as independent "worlds".

Approved terminology:
- **DNA / ДНК:** foundational knowledge, theory, history, mechanics and principles.
- **RNA / РНК:** practical application — experiments, secrets, discoveries and user research. RNA is not a currency.
- **ATP / АТФ:** internal virtual platform currency.
- **XP:** non-spendable educational progress, separate from ATP.

## Current implementation — verify before relying on it

The repository currently includes:
- a GitHub Pages site at `https://triticer.github.io/pixelpath/`;
- a historical GameTree interface in `index.html`;
- Supabase Auth;
- a `user_progress` table storing viewed / completed historical game nodes;
- progress synchronization through the `merge_user_progress` RPC.

The owner has tested progress restoration in a second browser.

The current data model does **not** yet implement educational lesson progress, assessment attempts, XP events, ATP transactions, RNA publications, a full profile, or the target genome graph. Treat these as planned until confirmed in code and database schema.

## Collaboration contract

- The owner makes final product, brand, budget and scope decisions.
- Label statements as approved decisions, hypotheses, or open questions.
- Check source code and schema before claiming that a feature exists.
- Do not silently change approved terminology or product architecture.
- Do not put database passwords, service-role keys, SMTP secrets, or private credentials in Git.
- Do not trust client-side code to issue XP / ATP rewards or execute privileged operations.
- Do not make destructive database changes without a backup and rollback plan.
- For substantial changes, work on a branch and report changed files, checks, limitations and the PR.
- Update `docs/DECISIONS.md` and the relevant specialist document when an owner-approved decision changes.

## Prompt template for a new AI session

> You are helping develop PixelPath. First read `AI_CONTEXT.md`, `AGENTS.md`, `docs/README.md`, `docs/PROJECT_VISION.md`, and `docs/DECISIONS.md`. Then read the domain document relevant to my task. Treat the repository code as the source of implementation truth. Clearly distinguish approved decisions from hypotheses and open questions. Do not change approved terminology, architecture, data handling, or scope without explaining the trade-offs and asking for the owner's decision. At the end, summarize the changes and verification performed.
