# Strong symmetric M-biquadratic tensors — negative SOS candidate

**Status (2026-12-08): complete negative candidate; A8+A58 independent mathematical/source ACCEPT; both recommend prior-implied original; Director disposition pending. No verified-count increment.**

Source: [Xu–Cui–Qi, arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), published [DOI 10.1007/s42967-026-00586-7](https://link.springer.com/article/10.1007/s42967-026-00586-7), Conjecture 3.1 / journal §4.1 Question 1.

The explicit form Q=32P+norm²(x)norm²(y), with P the classical cyclic 3×3 Choi form, is strictly positive on nonzero pairs, not a finite sum of arbitrary real bilinear squares, and has a symmetric tensor representation U=33I−16B with B entrywise nonnegative and lambda_max(16B)<=32. Thus even the strong M class fails.

- [Complete proof](im-results/strong-m-counterexample-agent36.md) `d5414bab2e06e98a2c59423ba171dc687e7e37e7`
- [Lean certificate](sims/ChoiM36.lean) `7c25f248026572e877b9257077bf212622ce30c4`

Lean 4.36.0-rc2: 16 standard-only axiom reports PASS, arbitrary finite number of squares and literal source tensor/eigen contraction. Eigenmaximum existence analytic.

[A8 independent review](im-results/independent-review-agent8.md) 997c30b9787a641b741bc781a6a4c24ef8ef5c02 reconstructs the counterexample, scope and strong-M bridge; classical Choi 1975 PSD non-SOS plus the PSD Z-tensor to M-tensor implication already settles the original. [A58 second independent mathematical/source review](im-results/independent-review-agent58.md) `f6a7159772dfadcf86b9a1d1d8810baf7ac984ba` independently reconstructs all steps and agrees with prior implication. This is separate from the coordinate-permutation five-square conjecture.

## New companion theorem (A8; independent review and priority pending)

[Exact oriented SOS threshold and rank](im-results/oriented-sos-threshold-agent8.md) cab614942b2035a87f8b43c13000bf85706b5d50: general oriented doubly stochastic W admits exact Z-Gram PSD criterion for t≤1/n, sharp odd-n lower/upper threshold bounds, regular balanced orientations transition at 1/(n+2√(nr)); directed-cycle threshold rank n−1+binom(n,2) for 3≤n≤7 and exactly 29 for n=8, with general alternating-four-form rank reduction. Strictly positive below-boundary counterexamples are strong M. [Independent Lean](sims/StructuredBiquadratic8.lean) e35b5cf9540020dbd667f95b8a41a5249b042550 nine reported standard-only checks; finite Cauchy and Z-Gram comparison fully quantified, analytic AM-GM and rank bridge written. No separate original count.

## Further companion theorems (A8, pending review)

[Exact asymmetric, rank and extremal theorems](im-results/oriented-extrema-rank-agent8.md) b5a32f107b93afeea98ff266b65dc65aed9ab4f6: arbitrary doubly stochastic W exact small SDP and zero-perturbation SOS iff symmetric W; explicit asymmetry gap; boundary weighted compatible-four-form rank; nine-cycle rank 35; sharp extremal threshold and all equality structures for n≡2 mod 4, strict relaxed lower bound for n divisible by 4 and n=4 exact. [Rank Lean](sims/OrientedRank8.lean) 871cdfaf159a9b1f78ca7d296ac2203ea49edcb1 ten checks; [perspective Lean](sims/OrientedPerspective8.lean) 69f62aab8c41db3ec3bd73613ba351b69f5447ae three checks. Analytic bridges; no separate original count.

## Full doubly stochastic characterization (A8, pending review)

[Exact scalar, stability and rank theorem](im-results/general-doubly-stochastic-agent8.md) c2a2c995df2bb2a1c11fdde962754fafe84b9de8: all W,t (including reciprocal entries), F SOS iff H PSD iff t+1/(1^T A^-1 1)≥1 with SPD A and positive inverse-one. Convexity with equality characterization, sharp max 1/(n+2√n) attained precisely by permutation cycles of length ≥3, quantitative gap, exact Hellinger correction for row imbalance, near-symmetric quadratic and quartic expansion, and boundary rank reduction for all nonsymmetric W. [Lean](sims/GeneralBiquadratic8.lean) fb7c0815513609956a7b5c91d913eb0f318ba3f5 eight standard-only checks, 30 cumulative; analytic bridges; no new count.

## Exchange-symmetric graph family (A58; independent review and priority pending)

[Exact vector-chromatic SOS threshold and copositive lift](im-results/graph-vector-chromatic-threshold-agent58.md) `e2251b69880755b9f29edb210c50800bf18a8a40`: for any finite simple G with clique number w>=2, the form (1+t)||x||²||y||²−2w/(w−1) sum_edges x_i x_j y_i y_j has a nonnegative tensor part of exact M-eigenmaximum 1 and SOS iff t >= (chi_v(G)−w)/(chi_v(G)(w−1)). Exchange symmetry holds. For odd cycles threshold tan²(pi/(2n)); explicit triangle-free transitive Cayley graphs over F_(2^m)^2 (odd m>=3) have threshold (q−2−sqrt(2q))/(q+sqrt(2q)) tending to 1. Thus every ratio 1<alpha/lambda_max<2 occurs for a strong M non-SOS example, and 2 is sharp within this graph family. General exchange-symmetric lift reduces copositivity/SPN exactly to PSD/SOS. [Literal C5 Lean](sims/GraphSOS58.lean) `def397f52194689bded5e6664d6b014beea4ed3d`: 15 standard-only reports, arbitrary finite number of bilinear squares, actual tensor symmetries and M-eigenvalue bound. General theorem and finite-field family analytic. No separate original count; universal factor-2 question remains open here.
