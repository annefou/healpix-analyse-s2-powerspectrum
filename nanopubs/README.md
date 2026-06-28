# `nanopubs/` — FORRT nanopublication chain workspace

This directory holds the field-by-field drafts of the FORRT chain for this
research object, plus the registry of published URIs. The chain is published
manually on `https://platform.sciencelive4all.org` — drafts live in `drafts/`,
you review and copy-paste each into the platform UI, and the resulting URI goes
into `PUBLISHED.md`.

## This chain is question-rooted + PICO

This example is **not** testing a sentence in someone else's paper — it is a
methods/benchmark demonstration with a clear comparator (equal-area HEALPix vs a
lon/lat grid). Per `docs/chain-decision-tree.md` that makes it **question-rooted,
comparative → PICO**. Step 1 is therefore `drafts/01_pico.md` (the `01_quote.md`
and `01_pcc.md` alternates are not used here).

## The chain

| Step | Draft file | Template |
|---|---|---|
| 01 | `drafts/01_pico.md` | PICO Research Question |
| 02 | `drafts/02_aida.md` | AIDA Sentence |
| 03 | `drafts/03_claim.md` | FORRT Claim (type: *data quality*) |
| 04 | `drafts/04_study.md` | FORRT Replication Study |
| 05 | `drafts/05_outcome.md` | FORRT Replication Outcome |
| 06 | `drafts/06_citation.md` | CiTO Citation (`usesMethodIn` → HEALPix) |
| 07 (optional) | `drafts/07_research_software.md` | Research Software (the GRID4EARTH `healpix-analyse` tool) |

`drafts/00_paper_summary.md` is working notes only — not a nanopub.

## Order matters

Each step references the URI of the previous step, so publish in order and
record each URI in `PUBLISHED.md` as you go:

- AIDA *Relates to* → PICO URI
- FORRT Claim *Search for an AIDA* → AIDA URI
- Replication Study *Search for a FORRT claim* → Claim URI
- Replication Outcome *Search for a FORRT replication study* → Study URI
- CiTO Citation *citing creative work* → Outcome URI

## After publishing

Once all six step URIs are in `PUBLISHED.md`, run **`/verify-chain`** as the
final pre-comms check, then the Outcome URI can be wired into
`ro-crate-metadata.json` (`citation`) and the grid4earth.eu featured/community
card (`outcome_url`).
