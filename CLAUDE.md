# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

A personal workspace for producing **auxiliary Doppelkopf resources**: summaries, overviews,
and cheat sheets of official DDV (Deutscher Doppelkopf-Verband) rules, of specific unofficial
/ local rule sets, and of theory and strategy material.

The deliverables are documents for the repository owner's own use — not a library or
application. Optimize for a reader who already plays: compact, skimmable, tabular where
possible, no padding.

## Repository state

No commits yet; the only tracked files are the Nix flake. There is no build, test, or lint
command beyond compiling documents (see below). Re-run `/init` once a document/source layout
has settled.

## Dev environment

Nix flake with a single `x86_64-linux` dev shell; `.envrc` is `use flake`, so direnv activates
it automatically. Enter manually with `nix develop`.

Provided tooling: `typst` only — documents are expected to be written in Typst.

- Compile: `typst compile <file>.typ`
- Live preview while editing: `typst watch <file>.typ`

`flake.nix`'s `description` is still copy-pasted from an unrelated project ("MPC paper:
Finding Irreducible Infeasible Subsystems"); fix it when next touching the flake.

## Source material

The PDFs in the repository root are the **authoritative sources** — consult them instead of
recalling Doppelkopf rules from memory, since tournament rules differ from common house rules
and change between editions. They are in German. Extract text with `pdftotext <file>.pdf -`
(available in the dev shell's environment via poppler, else `nix run nixpkgs#poppler_utils`).

- `Turnierspielregeln-Stand-2026-02-21.pdf` — DDV Turnier-Spielregeln (TSR), official
  tournament rules, version dated 2026-02-21. Cite the TSR section number when a summary
  condenses a rule, so it can be re-checked against a later edition.
- `Essener-System.pdf` — the "Essener System", a convention system for announcements and
  partner information in tournament Doppelkopf. Unofficial but widely used; keep it clearly
  separated from TSR content in any document that covers both.
- `Spielzettel-4er-2-auf-A4-quer.pdf` — official DDV score sheet (*Spielzettel*), 4-player
  table, two per A4 landscape page. Reference for layout and terminology when generating
  printable sheets.

## Conventions

- Keep domain terminology German and verbatim from the sources (Vorbehalt, Ansage, Hochzeit,
  Armut, Schweinchen, Spielzettel, Schreiber, Re/Kontra) even if surrounding prose is not —
  translated or invented terms make a summary unusable at the table.
- Documents are print-targeted: assume A4, and that the owner may print a sheet to bring to a
  tournament. Prefer layouts that stay legible in black and white.
