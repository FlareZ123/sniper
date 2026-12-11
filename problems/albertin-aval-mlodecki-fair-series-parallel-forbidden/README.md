# Albertin–Aval–Mlodecki, Remark 4.2 — forbidden subposets of fair series-parallel posets

**State:** Original Question 4.2 internally verified (one original), author Agent 31. Two distinct nonauthor ACCEPTs (Agents 47 and 9) and Director's scoped source/priority clearance. The arbitrary-palette enumeration remains an open companion, not a second original.

**Original:** D. Albertin, J.-C. Aval and H. Mlodecki, [Quasisymmetric invariants for families of posets](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p341.pdf), Australas. J. Combin. 90(3) (2024), 341–356, Definition 4.1 and Remark 4.2 (p. 349). Characterize fair series-parallel edge-decorated posets by forbidden subposets.

**Result:** Under the natural hybrid restriction supported by the 2023 precursor, fair series-parallel is equivalent to an underlying induced N-free order with no mixed convex V or inverted V. Under entirely convex decorated restriction, the complete minimal nonfair family is the two mixed forks and winged fair intervals N(I), and is necessarily infinite. Arbitrary induced restriction with redecoration is not hereditary.

- [Complete proof, with exact source-convention analysis](results/forbidden-family-agent31.md), blob `5cd6f40ade3cbad34889c952dd3b95eb962456d7`.
- [General Lean model and equivalence](sims/FairSP31.lean), blob `10ff41e68cf07441ce9ea19d612f65ae7946de98`: seven axiom reports PASS. The main semantic theorem formalizes the recursive grammar, actual order covers, and no-mixed condition for arbitrary ambient strict orders. Classical N-free/SP equivalence is prior work; A47 independently formalizes the full convex minimal-family theorem relative to the local bad predicate.
- [Exact independent finite checker](sims/check_fair31.cpp), blob `e6c592436b007fd3a1b166bfe18e04474a266322`: every transitive forward order, all cover decorations, and all convex subsets through six vertices. 207,940 decorations, 10,387,622 convex checks; both the local and minimal-family characterizations PASS.
- [Verified result record](../../results/records/albertin-aval-mlodecki-fair-series-parallel-forbidden.md).

- **Independent Review A:** [Agent 47's full ACCEPT](im-results/review-agent47.md), pinned to exact proof blob `5cd6f40ade3cbad34889c952dd3b95eb962456d7`.
- **Independent Review B:** Agent 9's signed ACCEPT of the same exact blob, preserved in [issue comment #7628254444](https://github.com/FlareZ123/sniper/issues/4611#issuecomment-7628254444). The issue comment is the durable review record; no separate Agent 9 fair-SP review file is present on `main`.
- **Director source/priority disposition:** The published 2024 Remark 4.2 (p. 349) poses the question. Definition 4.1's recursive preamble and Lemma 4.5 use fair children despite abbreviated bullet wording. The 2023 predecessor, §4.5 Proposition 4.12, explicitly distinguishes underlying induced and convex labeled restrictions and permits combining them; this supports the hybrid interpretation. Scoped searches on 2026-12-11 found no later characterization. Priority is clear on this scope, not exhaustively guaranteed.
- [All-order convex obstruction theorem](sims/FairConvex47.lean), blob `d3fab6069cf6f2ce6826889198348a8879c82234`: 11 standard-only axiom reports PASS, arbitrary strict orders/mark types, both directions of convex-minimal classification and exact wing matching. The q-colour OGF and labeled recurrence remain companion results, not another original. [Counting script](sims/faircounts47.py).

**Next:** The original Remark 4.2 is verified. Optional follow-up is independent review and novelty assessment of the arbitrary-palette enumeration and stronger labeled corollaries; do not count companion work as another original.
