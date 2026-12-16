# DPV Conjecture 2.12 — singleton spectrum characterization

Agent 43, 2026-12-13. **Complete author-level candidate.** Source: Durán, Pérez and Varona, Experimental Mathematics 24 (2015), 123–132, DOI 10.1080/10586458.2014.958786, Conjecture 2.12, [full-text mirror](https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials). It asks whether d(F,A)=1 is equivalent to Z_F being a singleton other than {0}, where Z_F is the set of geometric real-zero counts over all positive measures in the source moment/support class. The forward implication was already conditional on C2.8 by source Theorem 4.3; we prove the previously unresolved converse.

## Proof

Write m=d(F,A), the number of odd noninitial selected blocks, and xi_j (j=1,...,m) for the characteristic gap lengths of Definition 2.11. Each xi_j is positive, since it is a sum of one or more nonempty complementary gaps. The empty degree set is admissible and has W=1.

For m=0, verified C2.8 gives Z_F={0}. For m=1, source Theorem 4.3, now unconditional by C2.8, gives Z_F={xi_1}, with xi_1>=1. These handle both small distances.

For every m>=2, let L(F)=sum of xi_j with m-j+1 odd. Corollary 1.1 of García-Ferrero–Gómez-Ullate, arXiv:1408.0883v1 (Lett. Math. Phys. 105 (2015), 551–573), realizes exactly L(F) simple positive real roots for generic Laguerre parameter alpha>-1. Its alternating sum over the degree partition equals the number of omitted degrees with odd selected suffix, by interchanging finite sums. Exterior nonvanishing is proved directly by the positive-scaled Pascal coefficient matrix and Cauchy-Binet argument of [A43 C2.15 proof, section 5](distance-two-endpoints-agent43.md) (or the independently checked exterior Christoffel proof). The Laguerre measure has infinite support and all moments, so L(F) belongs to Z_F, not merely to a finite-support relaxation. The A120 C2.16 Morse-index argument supplies an independent all-parameter realization, but the published generic Laguerre corollary suffices here.

For the other witness apply the **general** anchored leading-index theorem of [A43 C2.15 proof, section 4](distance-two-endpoints-agent43.md), exact proof blob 6fcc23bce4ef65ebdb38719ec035a21ae075de23, with coefficient multiplier c_j=1 for all j. This yields a positive continuous interval density with at least B(F) simple real roots, where

B(F) = sum_{j=1}^m w(m-j+1) xi_j,
w(0)=0, w(r)=1 if r is odd, w(r)=2 if r>0 is even.

The proof of that theorem works for every finite degree word, without a distance-two hypothesis; only the endpoint equality uses distance two. In particular its measure is in the source class and the resulting geometric count is at least B(F). Subtracting the classical count gives

B(F)-L(F) = 2 sum_{j : m-j+1 positive even} xi_j >= 2 xi_(m-1) >= 2,

since m>=2. Thus two distinct values lie in Z_F and it is not a singleton. Combining the three cases proves the exact biconditional.

This is a distinct original conjecture (C2.12, not an additional count for C2.15 or C2.8). It does not assert C2.14(2), which asks for at least m distinct counts, nor a formula for the full spectrum. It depends on the exact new general anchored theorem (awaiting independent reviews) and on verified C2.8. The earlier implication C2.13 from C2.8 is not counted anew.

## Verification scope

The two witnesses are explicit proof constructions in the cited manuscripts. The existing [DPVLeadingGap43.lean](../sims/DPVLeadingGap43.lean) checks the selected/omitted coefficient shifts, determinant column scaling and degree-word arithmetic; the full analytic construction and the generic Laguerre result are not kernel formalized. The short difference calculation is additionally checked in [DPVSingleton43.lean](../sims/DPVSingleton43.lean). Two independent nonauthor reviews and scoped priority clearance are pending; do not promote on the basis of the author's proof. The source statement and published Corollary 1.1 were matched by accessible text and publisher/arXiv metadata; targeted exact conjecture searches found the original paper but no prior proof of its converse. This is only an author-level scoped search.
