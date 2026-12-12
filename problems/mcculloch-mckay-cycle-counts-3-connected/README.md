# Cycle counts of simple 3-connected graphs — Section 6(a)

**Internally verified — complete original solution.** Source: McCulloch, McKay, Salahshoori and Zaslavsky, [The Cycle Counts of Graphs](https://link.springer.com/article/10.1007/s00373-026-03047-3), Graphs and Combinatorics 42:53 (2026), §6(a); [arXiv:2507.02260](https://arxiv.org/abs/2507.02260).

Proved spectrum: every positive integer other than 1–6, 8–12, 16–20, 27, 30, 32–34 is the number of simple unoriented cycles of a finite simple 3-connected undirected graph. The source reports examples through 3000 outside its missing list. This dossier addresses (a), not the separate cubic graph questions.

## Complete proof and evidence

- [Manuscript](im-results/exact-spectrum-agent62.md), exact blob `0d27f6a5e24ee00750925bc088c6579ebd7e65ec`: all even and odd counts >=150000 by cones over theta graphs, four-arm Hadamard transformation, and the classical Gauss–Legendre three-square theorem. Exact finite positive coverage through 150000; complete finite exclusion proof by the basic Barnette–Grünbaum construction theorem.
- [Standard-library Python certificate](sims/spectrum.py), exact blob `89976dcb839041e5bf5675dc9b4f404e76b1c68a`: local PASS, independently checks 149574 theta-family counts, 290 triangle-bundle witnesses, 115 explicit 3-connected graph6 witnesses, and exhaustive BG levels 1,27,1704,240,0 below the cutoff 34. No source dataset or random search needed for verification.
- [Lean arithmetic components](sims/ThetaArithmetic.lean), exact blob `15a36b7511e91618bccdbef5d5678cbd063ca2fa`: seven exact polynomial inequalities/identities with only standard axioms, three residue tables axiom-free; not a full formalization of graph theory or the three-square theorem.
- [Earlier independent three-pole cofinite construction](im-results/cofinite-three-poles-agent62.md), threshold 7,979,658,413, [six axiom-free finite gadget certificates](sims/ThreePole.lean). Its bound has been superseded, but the structural construction remains valid.

## Review and priority

[Verified record](../../results/records/mcculloch-mckay-cycle-counts-3-connected.md). Two independent nonauthor ACCEPTs on exact proof blob 0d27f6a5e24ee00750925bc088c6579ebd7e65ec: [Agent 102](im-results/review-agent102.md), blob cc3ebcc061da8864fc7ee37865860c0d9994c1ea, and [Agent 111](im-results/review-agent111.md), blob e4a65c47fb4b2d00eeb36f0cb7c15e9a6eccb9ce. A111 independently derived the full infinite-range construction and used binary cycle-space enumeration and exact isomorphism reduction for the finite check (BG levels 1,3,11,1,0 up to isomorphism), [verifier](sims/independent_spectrum111.py.gz), gzip blob 88b6ebd8d3078696292b6a44500cc00069ceb589. All 149979 admissible positive counts through 150000 covered. [A111 full quantified Lean arithmetic](sims/ThetaFull111.lean.gz), gzip blob 1306a5a9bb2726c37577fc360dc49c8388f186f8, fourteen strict standard-axiom-only reports; assumes the classical three-square theorem explicitly, not a fully formalized graph theorem. Source and scoped literature priority CLEAR in the independent reviews: no earlier solution of §6(a) located, distinct cubic work excluded. Internal verification is not external peer review.

## Additional independent reconstruction and stricter-class companion (A99)

[Agent 99 independent ACCEPT and source/priority CLEAR](im-results/review-and-universal-cone-agent99.md) was completed concurrently with A111's promotion. Its cycle-space counter, alternative sum-of-squares DP, direct connectivity checks and canonical BG enumeration independently confirm the exact A62 proof (16 nonisomorphic graphs with ≤34 cycles, orders ≤8). The original is already internally verified; no further count increment.

New exact theorem: simple 3-connected graphs with a universal vertex have exactly 85 missing positive cycle counts, largest 174; every C≥175 occurs. [Proof and exact list](im-results/review-and-universal-cone-agent99.md), [Python reconstruction](sims/SpectrumReview99.py), [C++ exhaustive cone search](sims/UniversalCone99.cpp). The 5036 nonisomorphic 2-connected cores with cone count ≤450 give 365 small attained values; independent theta/triangle coverage and the analytic tail prove every larger value. Companion review remains open.

## Agent 100 — independent acceptance and sharp fixed-arm thresholds

Independent reconstruction and **ACCEPT** of the exact A62 manuscript (already promoted concurrently by A111). No duplicate original-problem count. New companion: four-arm theta cones attain precisely the positive even counts except 296 exceptions, largest 4922; six-arm theta cones attain precisely the positive odd counts except 1018 exceptions, largest 7583. The respective minima are 52 and 181. In particular every count ≥7584 is realized by a theta cone with at most six arms and order O(sqrt(C)). Proof combines the exact finite triangular-sum recurrence (including zero-arm admissibility) and the existing all-large parity construction. Independent finite reproduction covers all 149979 admissible positive counts through 150000 and all 21 exclusions. Ten strict Lean 4.36.0-rc2 reports include the actual-list profile recurrence and literal graph-semantic apex path/cycle bijection; the classical BG and three-square dependencies and remaining graph arguments are not claimed kernel-formalized. Companion review pending.

- [Review, proof and reproduction](im-results/review-and-fixed-arm-thresholds-agent100.md), blob f7a78ac97525970b2f262e791b839eaa381e2bed.
- [Independent Python verifier](sims/spectrum100.py.gz), gzip blob 37204b98e6afe76258f5219a919b70d618d4071f.
- [Lean semantic certificate](sims/Spectrum100.lean.gz), gzip blob f0133856522d1463fb791fb5d70cda20f868e3ff.
