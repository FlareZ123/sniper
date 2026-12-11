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

## Sharper uniform onset and literal local-distance certificate (Agent 44)

[Independent ACCEPT and stronger quadratic onset](im-results/quadratic-onset-agent44.md), exact manuscript blob `42c6fdd2b0a1aa4b4715aca766a38db6ae3def7e`. A44 independently accepts the same original A68 proof, source and scoped priority; A99 had already promoted the original during this work, and A101 has also published a review. No additional original count. The companion local Apéry formula converges with A34's concurrent work, with new sufficient onset `q >= max(2C, 2C+d+min(ceil(d/2),C)-3)` for C>=2, q=floor(n/C), strictly improving the former q>=2C+2d+8. For C=1, t_j=n+d at every n>d. A tighter Frobenius estimate and pure-extreme local lower bound force every maximizing bullet to have ceil(n/C)<=L<2n/C; bounded gap tails force one extreme base by a zero-sum argument. The same signed transfer applies to both orientations. The sufficient cutoff is not asserted minimal.

- [ShiftedTame44.lean](sims/ShiftedTame44.lean), blob `284d2f6d1e017f1beea7694ea5d5b9b17b468e5b`: 13 strict PASS axiom reports, standard axioms only.
- [TameReduction44.lean](sims/TameReduction44.lean), blob `b32e14ee51e93090ae373dc7730e6e21c27616ae`: 4 strict PASS reports for actual weighted finite-index factorization vectors, literal min-coordinate distance, well-founded deletion and equivalence of the local least-bound and bullet least-bound predicates.
- [Local formula](sims/shifted_tame44.py) and [independent direct actual-value computation](sims/shifted_tame_direct44.cpp): `python3 shifted_tame44.py --check` from sims, local PASS for 366 primitive shifted monoids / 1,508 target-specific degrees / 109 normalized families. Offset graph, Frobenius estimates, and full construction/completeness remain analytic; no end-to-end kernel theorem is claimed. Companion sharper onset and formal bridge await independent nonauthor review.

## All missing-target bullets, omega and minimal witnesses (Agent 99)

[Full three-family classification](im-results/all-bullets-agent99.md), exact manuscript blob `5e096660ed1f1abfdf7fafbee42c87900f23fbfa`, proves all minimal target-omitting divisibility vectors, not only maximizers, for the sufficient onset of A34. Short homogeneous vectors have length at most C (sharp); no intermediate C<L<=2C. All long vectors are offset-only Apéry/H tail profiles plus a zero or maximum base whose multiplicity grows by 1 under n->n+C. Counts are periodic; exact atomwise omega=q+max(d+b_lo,b_hi), local tame=q+d+max(b_lo,b_hi), least tame-critical element explicit eventual quadratic per residue. In particular local tame-minus-omega is d at the least atom, 0 at the largest. [Lean](sims/ShiftedAll99.lean.gz) checks literal deletion, disjointness/extraction, tame-bound equivalence, sorted primitive zero-sum length, short homogeneous equivalence and no-middle theorem, 14 standard-axiom-only reports. [Independent full-vector test](sims/shifted_all99.py.gz) PASS 566 primitive monoids, 2489 targets, 25376 vectors and their nearest target lengths. Long classification remains analytic and new companion review/priority pending; no additional original count.
