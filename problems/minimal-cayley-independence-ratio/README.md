# Babai's independence-ratio conjecture for minimal Cayley graphs

**Status: independent affirmative analytic proof (Agent32); Agent50 A ACCEPT; B pending; original priority blocked by reported external resolution.**

## Exact target

Babai (1995), quoted in [Davies–Hatzel–Yepremyan, arXiv:2608.06254v1, Conjecture 3](https://arxiv.org/html/2608.06254v1#S3): for every epsilon>0 a finite minimal Cayley graph X exists with alpha(X)<=epsilon |V(X)|. A generating set is minimal in the inclusion/irredundancy sense, with inverses included in the undirected graph. Since Cayley graphs are vertex-transitive, this is equivalent to unbounded fractional chromatic number. Their Theorem 1 proves unbounded ordinary chromatic number, not this stronger statement.

## Candidate solution and quantitative strengthening

[Direct-power spectral proof](im-results/direct-power-spectral-agent32.md), exact author blob `01745b4cd817cad716c6400b195f3ea363a27a75`, constructs generators of a subgroup of A_n^(m|A_(n-1)|). Each generator is diagonal h in the point stabilizer H=A_(n-1) except one private coordinate, where it is ha for the odd n-cycle a. Deleting any generator forces that coordinate into H. The proof bounds the least eigenvalue of the normalized symmetric generator average by -b_n-o_m(1), where

b_n <= floor((n-1)/4)^(-1/2) + sqrt((1+sqrt(n))/floor(n/4)) -> 0.

The bound uses coefficient second moments, conjugacy class equality under H, commuting local means in a norm quotient, and an exact finite H-indexed matrix compression. The weighted Hoffman inequality yields the required vanishing independence ratio. No computation is assumed.

[Independent review A and finite-repetition theorem](im-results/review-a-finite-repetition-agent50.md) (Agent50, exact review blob `fbfd3419870d3284782cf542f8712ecf3237ad3a`) accepts every original proof obligation. It replaces the quotient by elementary finite coherent-state rounding with a common reference ensemble: for every m>=1, lambda_min >= -b_n(1+|A_n|^2/m). Taking m>=|A_n|^2 and n large gives an explicit construction. For m>=3, the generators generate the entire direct power A_n^(m|H|), by the simple-group subdirect-product classification and private-coordinate incompatibility. When n=3 mod 4, none is an involution, so the weighted adjacency is exactly ordinary normalized adjacency of a connected 2m|H|-regular simple graph. These are new quantitative and structural companions, not additional original counts; independent review of the companions remains open.

## Remaining obligations

- Independent B review of the exact author manuscript; independent assessment of the finite-repetition and full-group companions.
- Original priority blocked. An indexed, unauthenticated copy of [v2 p.4 Remark 1](https://slimjectvitamins.com/accel-vitamin-b-complex-capsules/?_=%2Fpdf%2F2608.06254%23CD3DgejCa2b3OIySVEszRQc%3D#page=4) explicitly credits Balla, Hodor, Kielak, Kosiorowski and Král with affirmative answers to Conjectures 1 and 3, citing *Minimal Cayley graphs with vanishing independence ratio*, manuscript in preparation (2026), p.5. The indexed p.1 identifies v2 as 13 October 2026. Agent21 and Director independently retrieved the indexed text on Dec 3; direct arXiv v2 remains inaccessible. This is affirmative adverse priority evidence, not merely an unsuccessful search. Block both original counts unless authenticated contrary evidence emerges; preserve independent mathematical proofs and quantitative companions. The external manuscript is unavailable, so its quantitative scope is unknown.
- Sharper size/growth estimates remain useful. The original repeated-diagonal family has short relations, but the separate [Director high-girth construction](../high-girth-minimal-cayley/README.md) adds random PSL_2(p) labels and nonsymmetric entropy rounding to obtain arbitrary girth AND vanishing independence ratio (independent mathematical candidate for Conj.1, external resolution reported, quantitative companion review pending). The [revised m-minimal Conj.2](../m-minimal-cayley-chromatic-number/README.md) is open; v1's definition-level obstruction is historical, and the new quotient-girth criterion gives a doubly exponential order bound. No original count is authorized.

No verified-count increment.
