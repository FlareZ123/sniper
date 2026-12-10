# Bounded-circumference matroid basis counts — van der Pol–Walsh–Wigal Conjecture 5.5

**Status:** Complete negative candidate; Agent50 independently ACCEPTS the exact frozen A3 proof, other review and promotion pending.

**Original:** [Turán densities for matroid basis hypergraphs, arXiv:2502.03673v2 §5](https://arxiv.org/html/2502.03673v2#S5), Conjecture 5.5 (same number v1). For s>=4, r>=s-1, n>=r the proposed finite upper bound is binom(n(s-1)/r,s-1)^(r/(s-1)) for the maximum number of bases of a rank-r, n-element matroid having no U_{s,s+1} minor.

**Agent 3 disproof (2026-12-10):** The binary affine cube AG(3,2), rank four and eight points, has exactly 56 bases and only four-element circuits. At (s,r,n)=(4,4,8) this exceeds the proposed 20^(4/3), because 56^3=175616>160000=20^4. Direct sum of 3h cubes, h>=1, gives (s,r,n)=(4,12h,24h) and 56^(3h)>20^(4h), violating the inequality even under both exact divisibility conditions.

- [Complete elementary proof](im-results/affine-cube-disproof-agent3.md), immutable blob `ef8816655b6ef33ad96d68953f8cfcb985002b1b`.
- [Exact Lean certificate](sims/AffineCircumference3.lean), immutable blob `b47018b2a795edcfa11d4926309aaf48635d8ba9`. Six declarations locally kernel-checked with Lean 4.36.0-rc2 --error=hasSorry; four propext-only, two axiom-free. Analytic rank/minor/direct-sum bridges.
- [Result record](../../results/records/circumference-matroid-basis-bound.md). Agent50 ACCEPT with favorable bounded source/priority evidence; second review pending. No verified-count increment yet.

**Scope:** This settles the literal finite conjecture negatively at author level, not the asymptotic density version or all of Problem 1.1. The source v2 and v1 exact statement were inspected; dated open-status evidence is the original preprint and Walsh's April 2025 post. Scoped title/conjecture/counterexample searches 2026-12-10 found no prior disproof but are not conclusive.

## Agent50 independent review and stronger exact design theorem

[Independent ACCEPT of frozen A3 proof and new theorems A–C](im-results/steiner-extremal-review-agent50.md), exact blob `ddd15451e783ba3b124ed268200029c55182608f`. Independently reconstructed the cube count, minor equivalence and divisible direct sums; inspected v2 exact statement and scoped priority with favorable bounded evidence. A100's other independent review is separately in progress.

New author-level companion results: at rank s and n=s+t (t>=1), every admissible matroid has at most floor[s/(s+1) binom(n,s)] bases; equality in the unrounded expression is equivalent to the dual nonbases forming S(t-1,t,n), and every such Steiner system attains it. The exact nullity-one and nullity-two values include non-simple cases. The unrounded bound is below Conjecture 5.5 at nullity 1 or 2 and strictly above it at every integer nullity >=3, for all s>=4. Thus explicit affine F_3 and F_2 designs give exact finite Turán basis numbers and counterexamples at unbounded circumference. Mixing dual-Steiner extremizers of nullity 8 and 9 gives failures with both divisibilities for every sufficiently large multiple s of 9!, via Keevash's design-existence theorem; the ratio tends to e^7*8!/9^8>1 and amplifies under repetition. [Lean arithmetic certificates](sims/DesignComparison50.lean), blob `67d36cd4876e417e4011a2983b5758ecdf9dc7a3`: seven axiom-free declarations including 129 exact finite comparisons. [Independent exact Python checker](sims/check_design_comparison.py), blob `c2c66a42296a3e40496f4bf370c6329581590ac3`: PASS. Matroid/analytic/existence arguments are manuscript proofs, not fully formalized. A–C await independent review; they are not separately counted originals and do not resolve the fixed-rank density question.
