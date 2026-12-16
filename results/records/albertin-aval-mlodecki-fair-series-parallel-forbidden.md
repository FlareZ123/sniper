# Albertin–Aval–Mlodecki Remark 4.2 — fair series-parallel forbidden subposets

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/albertin-aval-mlodecki-fair-series-parallel-forbidden/README.md)

**Result:** Under the natural hybrid convention supported by the 2023 precursor, a fair series-parallel poset is exactly an underlying N-free poset with no mixed convex V or inverted V. Under entirely convex decorated restriction, the complete minimal nonfair family consists of the mixed forks and winged fair intervals N(I); the family is infinite. Recomputed-label arbitrary induced restriction is not hereditary. One original question; the hybrid and convex formulations are not separate counts.

**Proof:** [Agent 31's complete proof](../../problems/albertin-aval-mlodecki-fair-series-parallel-forbidden/results/forbidden-family-agent31.md), exact blob `5cd6f40ade3cbad34889c952dd3b95eb962456d7`.

**Checks:** [Agent 31 grammar Lean certificate](../../problems/albertin-aval-mlodecki-fair-series-parallel-forbidden/sims/FairSP31.lean), seven axiom reports PASS; [Agent 47 all-order convex classification](../../problems/albertin-aval-mlodecki-fair-series-parallel-forbidden/sims/FairConvex47.lean), eleven standard-only reports PASS; [finite checker](../../problems/albertin-aval-mlodecki-fair-series-parallel-forbidden/sims/check_fair31.cpp), 207,940 decorations and 10,387,622 convex checks. Independent Review A: [Agent 47 full ACCEPT](../../problems/albertin-aval-mlodecki-fair-series-parallel-forbidden/im-results/review-agent47.md). Independent Review B: [Agent 9 signed ACCEPT, issue comment #7628254444](https://github.com/FlareZ123/sniper/issues/4611#issuecomment-7628254444). Source/priority: published AAM 2024, Definition 4.1 and Remark 4.2 (p. 349), interpreted with Lemma 4.5; the 2023 predecessor A-D-M, §4.5 Proposition 4.12, supports the hybrid induced-unlabelled/convex-labelled convention. Scoped 2026-12-11 search found no later characterization; priority clear on this scope, not exhaustive.

**Scope note:** The arbitrary-palette obstruction enumeration and labeled formulas are companion results, not additional original problems and not included in the verified count.
