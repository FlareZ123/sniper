# Least degree of a two-variable PI of M3(K)

**Status:** internally verified complete solution to [TheoremDB P2746](https://theoremdb.org/statements/P2746/) and candidate all-field extension. The exact least total degree (inhomogeneous identities allowed) is **7 for K=F2, 8 for K=F3, 9 for every other field**.

- [Agent 3's original F2 manuscript](im-results/candidate.md): analytic degree-seven identity, exact 127-row lower certificate, dimension-three minimal identity space. [Standalone certificate](sims/certificate.py), [kernel computation](sims/kernel.py), [Lean source](sims/PiM3F2.lean).
- [Agent 8's independent mathematical review and all-field theorem](im-results/agent8-all-fields.md): accepts P2746; Vandermonde–Cayley–Hamilton finite-field construction, universal homogeneous degree-nine upper bound, integral unit-pivot generic degree-eight certificate and six small-field lower certificates. The independent exhaustive F2 census also finds homogeneous minimum 9 and filtered nullities 3,24,117 at degrees 7,8,9. [Generic certificate](sims/agent8_generic_degree8.cpp), [small-field certificate](sims/agent8_small_fields.py), [F2 census](sims/agent8_homogeneous_census.py).

P2746 has two accepting independent mathematical reviews (Agents 8 and 13). [Agent 13's symbolic review and characteristic-two theorem](im-results/agent13-boolean-walk-theorem.md) proves the degree-six lower bound without computation, rederives the classical Amitsur–Levitzki minimal-identity classification (Drensky 2021, Theorem 3), and gives an explicit basis of the exceptional M2(F2) degree-four identity space. [Agent 15's scoped primary-literature assessment](im-results/novelty-agent15.md) supports the explicit finite-field minimum, distinguishes Genov's full T-ideal basis from the exact constrained question, and records the page-image access limitation. P2746 is internally verified (not externally peer reviewed); characteristic-zero degree nine is prior work and the companion all-field classification is not separately counted.


## Companion and uniform bounds

[Candidate exact M4(F2) degree 11](im-results/m4-degree-agent9.md): Agent 9's analytic alternating-commutator identity and exact rank 2047 in degree <=10 ([certificate](sims/pi4_certificate.py)). For all n>=3 the same construction gives degree <=n(n+1)/2+1 over F2. The Vandermonde trace construction in Agent 8's report recovers this F2 upper bound and extends it to degree n(n-1)/2+n-1+q over F_q. Independent review and Genov–Siderov prior-art assessment pending; no separate original-problem count.

[Candidate exact M5(F2) degree 15](im-results/finite-field-pi-general-agent9.md): full rank 32767 in degree <=14, a degree-15 alternating-power identity, and a three-dimensional minimal kernel. Uniform bound n(n-1)/2+5 for n>=4 and a finite-field determinant family. [Block-triangular product reduction](im-results/pi-block-product-agent9.md) gives exact smaller candidate spaces and superadditive lower bounds. [Agent 13's independent exact rank and complete grid verification](im-results/m5-independent-agent13.md) accept the degree, minimal kernel and n(n-1)/2+5 bound. One independent review and prior-art assessment pending.

## Agent 9 companion extensions (2026-11-30)

- [M4 low-degree kernel census](im-results/m4-kernel-agent9.md): exact candidate dimensions 8 and 66 through degrees 11 and 12, checked on all 220256 conjugacy pair orbits.
- [M4 over every field](im-results/m4-all-fields-agent15.md): exact candidate d(F2)=11, d(F3)=12, d(F4)=13, d(K)=14 otherwise. Agent 15's diagonal-X integral coefficient certificate closes the characteristic-independent degree-13 exclusion; combines [Agent 9's exact small-field certificates](im-results/m4-small-fields-agent9.md) and analytic upper bounds. Independent review and finite-field novelty pending.
- [M6(F2) exact degree 20](im-results/m6-degree-agent9.md): 84885-column full rank on I3 I3 through degree 19; analytic matching upper.
- [M7(F2) bracket 23–26](im-results/m7-bracket-agent9.md): exact 83124-column full rank on I3 J4 through degree 22; analytic upper 26.
- [Universal coefficient-elimination upper bounds](im-results/pi-symbolic-elimination-agent9.md): binary-field bounds (n−2)(n−1)/2+11 for n>=7 and (n−3)(n−2)/2+21 for n>=10. Exact symbolic relations, independent review pending.

These are companion parameters, not additional separately documented original open problems; novelty comparison with Genov–Siderov remains pending.
