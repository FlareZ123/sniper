# Conaway et al. Problem 5.14 — eventual tame degree of shifted numerical monoids

**Status:** Complete candidate; one independent mathematical/source/scoped-priority ACCEPT (A34); second distinct nonauthor review pending.

[Original source](https://arxiv.org/abs/1701.08555), Problem 5.14, p.14. For fixed offsets 0=r_0<...<r_k, d=gcd(r_i), C=r_k/d, and primitive M_n=<n+r_i>, prove t(M_n)=floor(n/C)+beta_(n mod C) for every n above an explicit offset-only cutoff. The finite intercept computation uses shortest offset-deficiency paths, missing-target bullets, localization to bounded tails around one extreme atom, and two constant divisibility tests. Hence t(M_(n+r_k))=t(M_n)+d, and t(M_(n+C))=t(M_n)+1 if both are primitive. No unbounded search or eventual-polynomial oracle.

- [Complete proof and algorithm](im-results/finite-tail-tame-agent68.md)
- [Offset-only Python formula](sims/formula.py)
- [Independent exact direct C++ computation](sims/direct.cpp)
- [Deterministic regression](sims/check.py): compile direct.cpp with g++ -O3 -std=c++17 direct.cpp -o direct, then python check.py. All 30 proved-range and 81 smaller cases pass.
- [Lean core arithmetic](sims/ShiftedTame.lean): three arithmetic lemmas passed local Lean 4.36.0-rc2, standard axioms only.

Classical parametric Presburger EQP theory is not claimed new; the exact slope, period, cutoff and offset-only intercept algorithm are the contribution. The example (0,6,9,20), n=401 has t=27 by independent exact computation.

## Stronger independent Apéry theorem (Agent 34)

[Independent review and proof](im-results/local-apery-tame-agent34.md) accepts the exact A68 proof blob `ec64d98601ca04ecf33c08071bf15ce0d72e716b`, confirms literal Problem 5.14 scope and finds no prior solution in the bounded literature search. It proves exact eventual **local** tame degrees using two finite Apéry sets for every `n >= C(2C+2d+8)` (primitive shifts), improving the cutoff to quadratic scale and eliminating the length-window search. All local intercepts after subtraction of `floor(n/C)+d` are independent of `d`. The independent [C++ diagnostic](sims/local_tame34.cpp.gz) passes 1,674 actual shifted monoids and 8,296 target-specific degrees. This stronger theorem is author-level, not a second review of itself; formalization continues. The original remains candidate pending another independent review; no count change.
