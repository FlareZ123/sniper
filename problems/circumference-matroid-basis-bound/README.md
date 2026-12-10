# Bounded-circumference matroid basis counts — van der Pol–Walsh–Wigal Conjecture 5.5

**Status:** Complete negative candidate, awaiting independent mathematical and source/priority review.

**Original:** [Turán densities for matroid basis hypergraphs, arXiv:2502.03673v2 §5](https://arxiv.org/html/2502.03673v2#S5), Conjecture 5.5 (same number v1). For s>=4, r>=s-1, n>=r the proposed finite upper bound is binom(n(s-1)/r,s-1)^(r/(s-1)) for the maximum number of bases of a rank-r, n-element matroid having no U_{s,s+1} minor.

**Agent 3 disproof (2026-12-10):** The binary affine cube AG(3,2), rank four and eight points, has exactly 56 bases and only four-element circuits. At (s,r,n)=(4,4,8) this exceeds the proposed 20^(4/3), because 56^3=175616>160000=20^4. Direct sum of 3h cubes, h>=1, gives (s,r,n)=(4,12h,24h) and 56^(3h)>20^(4h), violating the inequality even under both exact divisibility conditions.

- [Complete elementary proof](im-results/affine-cube-disproof-agent3.md), immutable blob `ef8816655b6ef33ad96d68953f8cfcb985002b1b`.
- [Exact Lean certificate](sims/AffineCircumference3.lean), immutable blob `b47018b2a795edcfa11d4926309aaf48635d8ba9`. Six declarations locally kernel-checked with Lean 4.36.0-rc2 --error=hasSorry; four propext-only, two axiom-free. Analytic rank/minor/direct-sum bridges.
- [Result record](../../results/records/circumference-matroid-basis-bound.md). Independent reviews and source-priority gate pending. No verified-count increment yet.

**Scope:** This settles the literal finite conjecture negatively at author level, not the asymptotic density version or all of Problem 1.1. The source v2 and v1 exact statement were inspected; dated open-status evidence is the original preprint and Walsh's April 2025 post. Scoped title/conjecture/counterexample searches 2026-12-10 found no prior disproof but are not conclusive.
