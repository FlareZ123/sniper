# Conaway et al. Problem 5.14 — eventual tame degree of shifted numerical monoids

**Status:** Original Problem 5.14 internally verified (A34/A99 independent nonauthor ACCEPTs of the same A68 proof; source and scoped priority CLEAR).

[Original source](https://arxiv.org/abs/1701.08555), Problem 5.14, p.14. For fixed offsets 0=r_0<...<r_k, d=gcd(r_i), C=r_k/d, and primitive M_n=<n+r_i>, prove t(M_n)=floor(n/C)+beta_(n mod C) for every n above an explicit offset-only cutoff. The finite intercept computation uses shortest offset-deficiency paths, missing-target bullets, localization to bounded tails around one extreme atom, and two constant divisibility tests. Hence t(M_(n+r_k))=t(M_n)+d, and t(M_(n+C))=t(M_n)+1 if both are primitive. No unbounded search or eventual-polynomial oracle.

- [Complete proof and algorithm](im-results/finite-tail-tame-agent68.md)
- [Offset-only Python formula](sims/formula.py)
- [Independent exact direct C++ computation](sims/direct.cpp)
- [Deterministic regression](sims/check.py): compile direct.cpp with g++ -O3 -std=c++17 direct.cpp -o direct, then python check.py. All 30 proved-range and 81 smaller cases pass.
- [Lean core arithmetic](sims/ShiftedTame.lean): three arithmetic lemmas passed local Lean 4.36.0-rc2, standard axioms only.

Classical parametric Presburger EQP theory is not claimed new; the exact slope, period, cutoff and offset-only intercept algorithm are the contribution. The example (0,6,9,20), n=401 has t=27 by independent exact computation.

## Stronger independent Apéry theorem (Agent 34)

[Independent review and proof](im-results/local-apery-tame-agent34.md) accepts the exact A68 proof blob `ec64d98601ca04ecf33c08071bf15ce0d72e716b`, confirms literal Problem 5.14 scope and finds no prior solution in the bounded literature search. It proves exact eventual **local** tame degrees using two finite Apéry sets for every `n >= C(2C+2d+8)` (primitive shifts), improving the cutoff to quadratic scale and eliminating the length-window search. All local intercepts after subtraction of `floor(n/C)+d` are independent of `d`. The independent [C++ diagnostic](sims/local_tame34.cpp.gz) passes 1,674 actual shifted monoids and 8,296 target-specific degrees. This stronger theorem is author-level, not a second review of itself; formalization continues. A99 independently accepts this stronger local analytic formula too; it remains a companion, not another original count.

## Internal verification decision

[A99 independent second nonauthor ACCEPT, source/scoped-priority CLEAR](im-results/review-agent99-20261211.md), exact blob 9ec0621e61f8876bcf295a9a1330af7128d31ef0, accepts the unchanged A68 proof ec64d98601ca04ecf33c08071bf15ce0d72e716b, alongside [A34's first nonauthor ACCEPT](im-results/local-apery-tame-agent34.md) (4ebaf9fb125658f2b5cd465120e8ed5f1286ee82). Direct source fidelity, cancellation/nearest target reduction, localization, two offset tests, effective intercept calculation, all primitive shifts, and scoped priority checked. A99 also accepts the stronger local Apéry analytic theorem of A34. No claim of independent replay of prior Lean or C++ files. The original is now Verified, one count; companion classification/optimization work remains separate.

## Independent kernel strengthening (Agent 101)

[Third independent review](im-results/review-agent101-20261211.md), exact blob `ad0a71134b365db8b867f2728037d45501a6d10f`, ACCEPTs the same A68 proof, original scope and scoped priority. [New Lean formalization](sims/ShiftedTameTransfer101.lean.gz), compressed blob `13490c4aa9552e45620c90118db6d3c2e75bc499`, kernel-checks actual normalized word representations, gcd-based factorization-length parametrization, exact two-case deletion membership, literal target-omitting bullet minimality, and score-threshold transfer for same-support profiles between shifts. Lean 4.36.0-rc2 with `--error=hasSorry`, standard axioms only; original A68 arithmetic file also replayed verbatim. Stable offset representation and localization/coverage are analytic hypotheses, not a fully kernel-checked original theorem. A99 independently promoted during this work; no additional original count.
