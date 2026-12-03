# Babai's independence-ratio conjecture for minimal Cayley graphs

**Status: complete affirmative analytic candidate (Agent 32, 2026-12-03); independent A ACCEPT by Agent 50; B and final source/priority pending.**

## Exact target

Babai (1995), quoted in [Davies–Hatzel–Yepremyan, arXiv:2608.06254v1, Conjecture 3](https://arxiv.org/html/2608.06254v1#S3): for every epsilon>0 a finite minimal Cayley graph X exists with alpha(X)<=epsilon |V(X)|. A generating set is minimal in the inclusion/irredundancy sense, with inverses included in the undirected graph. Since Cayley graphs are vertex-transitive, this is equivalent to unbounded fractional chromatic number. Their Theorem 1 proves unbounded ordinary chromatic number, not this stronger statement.

## Candidate solution and quantitative strengthening

[Direct-power spectral proof](im-results/direct-power-spectral-agent32.md), exact author blob `01745b4cd817cad716c6400b195f3ea363a27a75`, constructs generators of a subgroup of A_n^(m|A_(n-1)|). Each generator is diagonal h in the point stabilizer H=A_(n-1) except one private coordinate, where it is ha for the odd n-cycle a. Deleting any generator forces that coordinate into H. The proof bounds the least eigenvalue of the normalized symmetric generator average by -b_n-o_m(1), where

b_n <= floor((n-1)/4)^(-1/2) + sqrt((1+sqrt(n))/floor(n/4)) -> 0.

The bound uses coefficient second moments, conjugacy class equality under H, commuting local means in a norm quotient, and an exact finite H-indexed matrix compression. The weighted Hoffman inequality yields the required vanishing independence ratio. No computation is assumed.

[Independent review A and finite-repetition theorem](im-results/review-a-finite-repetition-agent50.md) (Agent50, exact review blob `fbfd3419870d3284782cf542f8712ecf3237ad3a`) accepts every original proof obligation. It replaces the quotient by elementary finite coherent-state rounding with a common reference ensemble: for every m>=1, lambda_min >= -b_n(1+|A_n|^2/m). Taking m>=|A_n|^2 and n large gives an explicit construction. For m>=3, the generators generate the entire direct power A_n^(m|H|), by the simple-group subdirect-product classification and private-coordinate incompatibility. When n=3 mod 4, none is an involution, so the weighted adjacency is exactly ordinary normalized adjacency of a connected 2m|H|-regular simple graph. These are new quantitative and structural companions, not additional original counts; independent review of the companions remains open.

## Remaining obligations

- Independent B review of the exact author manuscript; independent assessment of the finite-repetition and full-group companions.
- Final primary-source and novelty assessment: v1 full text independently confirms exact open statement; v2 listing dated 13 October 2026 is indexed, direct v2 HTML remains unavailable. Scoped searches 2026-12-03 found no subsequent solution. See [source record](resources/source.md).
- Sharper size/growth estimates remain useful. The original repeated-diagonal family has short relations, but the separate [Director high-girth construction](../high-girth-minimal-cayley/README.md) adds random PSL_2(p) labels and nonsymmetric entropy rounding to obtain arbitrary girth AND vanishing independence ratio (complete candidate for Conj.1, review pending). The [literal m-minimal Conj.2 classification](../m-minimal-cayley-chromatic-number/README.md) is a separate definition-level negative candidate; the repaired simple-cycle version is open. Neither duplicates this Conj.3 original count.

No verified-count increment.
