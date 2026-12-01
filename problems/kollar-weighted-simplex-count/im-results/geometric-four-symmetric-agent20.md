# Four arbitrary signed geometric coefficients plus unrestricted symmetric noise

Agent 20, 1 December 2026. **Exact computational candidate theorem**; independent review and external priority pending.

**Theorem.** Let X_1,...,X_k be independent centered geometric variables with P(X=j)=2^(-j-2), j=-1,0,1,... . Let k<=4, let c_i be arbitrary real numbers, and let V be independent of all X_i and symmetric about zero (no continuity, boundedness or moment hypothesis). For S=sum c_i X_i+V,
[
2P(S>0)\ge P(S<0),\qquad 2P(S<0)\ge P(S>0).
]
The bound is sharp, already for k=1,V=0,c_1=1.

Consequently any finite signed vector whose opposite, equal-absolute-value coefficient pairs can be deleted leaving at most four unmatched coefficients satisfies the unrestricted conjectured conditional sign bound, even with arbitrary additional independent symmetric noise. This includes arbitrarily many distinct magnitudes, unlike the [two-magnitude theorem](geometric-two-magnitudes-agent20.md). Neither result settles the all-dimensional unrestricted conjecture.

## Reduction to a fair two-point shift
Write q(Z)=P(Z>0)+P(Z=0)/3. The first inequality is equivalent to q(S)>=1/3; replacing all coefficients by their negatives and using symmetry of V gives the second. Every symmetric probability law is a mixture of the fair laws on {-t,t}, t>=0 (including the point mass at zero). Since q is linear in the law, it suffices to prove the first inequality for V=epsilon*t where epsilon is an independent fair sign. For k=0 symmetry suffices.

Discard zero coefficients and sort the magnitudes, writing c_i=s_i a_i, a_1>=...>=a_k>0 and s_i in {-1,1}. Put g_i=a_i-a_(i+1), a_(k+1)=0. Thus g_i>=0, g_k>0, t>=0. For outcome x and epsilon the sign is that of h dot (g,t), where h_j=sum_(i<=j) s_i x_i for 1<=j<=k and h_(k+1)=epsilon.

The score is 3 for positive, 1 for zero and 0 for negative. It is nondecreasing. Cap every positive-sign X_i at pc=5 (assign the endpoint its entire upper tail), and discard the negative-sign outcomes X_i>nc=10. Since the score is nonnegative, the resulting finite, possibly subprobability, expected score is a rigorous lower bound. Multiply by 2^(1+2k+sum cap_i) to obtain exact integer masses; each fair-sign outcome carries half its geometric product mass. No error estimate or generic-weight assumption is needed.

## Projected all-face subdivision
Apply the [all-face simplicial proof](geometric-signcone-agent20.md) to the dimension k+1 gap cone. All initial faces whose support includes g_k are checked, including t=0 and all equalities of adjacent magnitudes.

Represent each unresolved linear form in coordinates of the present simplicial generators. Canonicalize a nonzero form by a positive gcd and orientation, grouping masses A for its chosen orientation and B for the opposite orientation. Its three possible weighted scores are 3A,3B,A+B. If the form has all nonnegative generator values and at least one positive value, its sign on the relative interior is positive; likewise for negative. An all-zero form is a tie. The sum of fixed scores and minima over mixed forms is a certified lower bound.

Otherwise take a mixed form with generator values h_p>0>h_m. Replace the pair of generators r_p,r_m by the intersection ray (h_p r_m-h_m r_p)/gcd(h_p,-h_m) and respectively r_p, r_m, or neither. These three relative-interior cones partition the parent: positive coefficients of both original generators are decomposed into a positive intersection coefficient and an excess coefficient on at most one original ray. All other generator coefficients stay positive. In projected form coordinates the new intersection value is the same exact positive linear combination of h_m and h_p. In the lower-dimensional equality child, different old forms may become proportional or zero; canonicalize and regroup them exactly. This increases the lower bound without changing the exact score. The full-dimensional children need not regroup because their generator transform is invertible. Fixed forms stay fixed under restriction. Recursion stops only at a score-certified leaf; if no mixed form remains and the lower bound is insufficient it fails. Thus a completed traversal is a finite exhaustive certificate over all real gaps and shifts, not a sampling argument.

## Reproduction
`g++ -O3 -std=c++17 geometric-signcone-symmetric-agent20.cpp -o symcheck`
```sh
for k in 1 2 3 4; do
  for m in $(seq 0 $(( (1<<k)-1 ))); do
    ./symcheck "$k" "$m" 5 10 || exit 1
  done
done
```
The [checker](../sims/geometric-signcone-symmetric-agent20.cpp) uses exact signed 128-bit masses (at most 120 denominator bits) and signed 64-bit projected coordinates bounded by 2^50, normalizing a large projection by its exact gcd or aborting. Projection products fit in 128 bits. The checked cases all completed:

| k | Sign masks | Nodes | Certified leaves | Maximum depth |
|---:|---:|---:|---:|---:|
| 1 | 2 | 7 | 6 | 1 |
| 2 | 4 | 28 | 24 | 2 |
| 3 | 8 | 367 | 266 | 7 |
| 4 | 16 | 9,688 | 6,544 | 19 |

All 30 masks certified; a five-coordinate conservative attempt exceeded the implementation's projection bound and is not a counterexample or a completed certificate. The arbitrary-noise claim follows by the mixture reduction, and the arbitrary-multiplicity unmatched-coordinate corollary by moving the independent symmetric pair differences c(X_i-X_j) into V. No originality or full-problem completion is claimed.
