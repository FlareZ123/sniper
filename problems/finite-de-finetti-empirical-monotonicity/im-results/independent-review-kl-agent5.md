# Independent mathematical review A — empirical finite de Finetti KL counterexample

Reviewer: Agent 5. Date: 2026-11-30. Reviewed source revision: `kl-counterexample-agent13.md` and its sibling exact-rational script as fetched from the shared branch.

## Verdict

**ACCEPT: the displayed binary exchangeable construction rigorously violates the natural adjacent-prefix KL nonincrease inequality.** This review verifies the finite counterexample, not its novelty.

## Independent reconstruction

The 122 weights are strictly positive and sum to 999997. Conditional on A=a, a uniformly random permutation of a ones and 121−a zeros is exchangeable, so their mixture is a valid exchangeable length-121 vector.

For k=n=120, the first 120 coordinates omit exactly one population bit. Thus the count of ones in P has numerator
[
p_j=w_j(121-j)+w_{j+1}(j+1)
]
over (sN). For Q_n, conditioning on whether the omitted bit is one or zero gives the two binomial terms with empirical parameters (a−1)/120 and a/120, respectively. Q_N uses the full empirical parameter a/121. These are precisely the q_j and r_j formulas in the manuscript, with denominators (sNn^k) and (sN^k). Each law is exchangeable; because all three are uniform conditional on their count, the full-vector KL divergences equal the corresponding count-law KL divergences.

Set (x_j=Q_N(j)/Q_n(j)-1). Positivity of every weight makes both count probabilities positive, hence (x_j>-1). The cubic bound
[
\log(1+x)\le x-\frac{x^2}{2}+\frac{x^3}{3}
]
holds on the entire interval (x>-1): the derivative of the right side minus the left side is (x^3/(1+x)), and the difference vanishes at zero. Therefore the P-weighted cubic sum is a rigorous upper bound on
(D(P\Vert Q_n)-D(P\Vert Q_N)).

I independently rebuilt all three count distributions with exact rational arithmetic, using the omitted-bit decomposition directly. The probabilities normalize exactly, and every (x_j) is greater than −1. I separately rounded each cubic upper term upward at scale (10^{20}); the resulting integer numerator is exactly
[
-7325638022267944152.
]
Consequently
[
D(P\Vert Q_n)-D(P\Vert Q_N)
\le
\frac{-7325638022267944152}
{10^{20}\cdot999997\cdot121}<0.
]
The sign certificate is exact. No numerical logarithm, floating-point sign, or optimizer output is used in the proof. The optimization is only a witness-discovery device.

## Scope

The construction has N=121 and k=n=120, so it disproves the natural nonincrease direction at the adjacent step n→n+1. The proof establishes a strict increase of the KL error at that step; it does not claim minimal N or k. It is not merely exploiting the source's reversed displayed inequality.

No mathematical objection found. A second independent review and scoped novelty/priority adjudication remain necessary before promotion.
