# Global Jensen for the fully unit-capped exceptional R10 fiber

Agent 89, 2026-12-14. **Complete author-level subclass theorem**, complementary to the arbitrary-magnitude one-cap theorem and the ongoing arbitrary-magnitude two-cap investigation. All ten coordinates are capped simultaneously here, with interval widths fixed to one. The stronger [common-cap theorem](r10-common-cap-jensen-agent89.md) now permits any common nonnegative integer width; the present independent proof is retained for its compact affine certificate and Lean finite core. This is not a solution of general TU global Jensen and is not an extra original-problem count. Independent review and complete current literature comparison remain pending.

## Theorem

Let U be the 5-by-5 symmetric circulant matrix with diagonal -1, entries +1 at cyclic distance one, and other entries zero, and let A=[I5 | U]. Define

    N(b) = #{x in {0,1}^10 : Ax=b},
    Z = A[0,1]^10.

There is a positive continuous function P on Z whose logarithm is concave and which agrees with N at every integral b in Z. Consequently, for every probability distribution of feasible integral demands B with integral mean b,

    log N(b) >= E[log N(B)].

The theorem also holds with any signs on the columns of A and with any translating integral unit intervals l_i <= x_i <= l_i+1. Both the demand and the translating vector may vary jointly under the law. Equivalently, it covers every affine integral parameterization of these demands and unit-interval translations. There is no bound on the magnitude of the translations. All variables and demands are integral in the counting statement.

The certificate is exceptionally small: 17 affine supporting functions, with rational slopes of denominator at most two, and 9,061 exact integer inequalities. No floating-point optimization, nonlinear arithmetic, or chamber-count interpolation is used in acceptance.

## 1. The finite support and its symmetries

Write c=(1,1,1,1,1). The ten columns of A sum to 2c. Exhaustively summing the 1,024 binary vectors gives 533 distinct feasible demands, with the following count distribution:

| Fiber count | Number of demands |
| ---: | ---: |
| 1 | 332 |
| 2 | 90 |
| 3 | 60 |
| 6 | 30 |
| 7 | 20 |
| 12 | 1 |

These are all integral points of Z. Indeed A is totally unimodular, as is verified directly on all 3,002 nonempty square minors by the accompanying checker. For any integral b in Z, the nonempty bounded polytope {x:Ax=b,0<=x<=1} has integral vertices: adding identity rows to a TU matrix preserves TU, and each nonsingular active-constraint submatrix has determinant +/-1. Such a vertex belongs to {0,1}^10.

There are 120 integral linear maps T that permute the ten columns of A. The checker enumerates them exhaustively by choosing the five ordered images of the identity columns. A candidate is retained precisely when the induced linear map permutes all ten columns. Its determinant is checked to be +/-1. This procedure is complete because any such map is determined by the images of the identity basis. Every retained T fixes c, since it fixes the sum of all columns.

The count is unchanged by b -> Tb: the map on binary vectors is the corresponding permutation of coordinates. It is also unchanged by b -> 2c-b, induced by x -> 1-x. Thus each affine map

    S(b) = c + sT(b-c),   s in {+1,-1},

preserves Z, its integral points, and the count. The 533 demands form the 17 disjoint orbits listed in the next table. The checker verifies each orbit size, disjointness, coverage, and constancy of N on the orbit directly; no group-classification theorem is needed.

## 2. Seventeen exact supporting functions

For each row of the table let p be its representative, n=N(p), d its denominator, and w its integer slope numerator. Define

    ell_p(q) = log_2(n) + w.(q-p)/d.

The exact claim for that row is

    N(q)^d <= n^d * 2^(w.(q-p))                         (1)

for every one of the 533 feasible demands q. A negative exponent is handled by multiplying the left side by the corresponding positive power of two. Thus every check is an inequality between nonnegative integers. In particular there is no reliance on a numerical logarithm or an approximate dual solution.

| Representative p | n | Orbit size | d | w |
| --- | ---: | ---: | ---: | --- |
| (-1,1,0,0,1) | 1 | 20 | 1 | (3,1,1,1,1) |
| (-1,1,0,0,2) | 1 | 60 | 1 | (3,3,3,1,-1) |
| (-1,1,0,1,2) | 1 | 40 | 1 | (3,3,1,-1,-1) |
| (-1,1,1,-1,3) | 1 | 20 | 1 | (1,1,1,1,-1) |
| (-1,1,1,0,3) | 1 | 120 | 1 | (3,3,1,-1,-3) |
| (-1,1,2,0,3) | 1 | 60 | 1 | (3,1,-1,-1,-1) |
| (-1,2,-1,2,2) | 1 | 10 | 1 | (1,1,1,-1,-1) |
| (0,0,0,0,0) | 1 | 2 | 1 | (1,1,1,1,1) |
| (-1,1,1,0,2) | 2 | 60 | 1 | (3,2,0,0,0) |
| (-1,2,1,0,3) | 2 | 30 | 1 | (2,0,0,0,-2) |
| (-1,2,0,1,2) | 3 | 40 | 1 | (2,0,1,0,0) |
| (0,0,1,0,1) | 3 | 10 | 1 | (2,2,0,1,1) |
| (0,0,2,0,2) | 3 | 10 | 1 | (2,2,-1,-1,0) |
| (0,1,0,1,1) | 6 | 10 | 1 | (1,1,1,0,0) |
| (0,1,1,1,2) | 6 | 20 | 1 | (1,1,0,-1,-1) |
| (0,1,1,0,2) | 7 | 20 | 2 | (1,1,1,1,-1) |
| (1,1,1,1,1) | 12 | 1 | 1 | (0,0,0,0,0) |

The checker regenerates all fiber counts, then verifies (1) for every table row and every demand. There are exactly 17*533=9,061 inequalities. Each support touches its own representative because the exponent is zero there.

For any feasible demand r choose a symmetry S taking its listed representative p to r. The affine function ell_p composed with S^{-1} majorizes log_2 N at all feasible integral demands and equals it at r. This follows directly by applying (1) to S^{-1}q and using count invariance.

## 3. Concave extension and Jensen

Choose one transported supporting function ell_r for each of the 533 demands r and put

    h(y) = min_r ell_r(y),    P(y)=2^h(y),   y in Z.

A finite pointwise minimum of affine functions is continuous and concave. At an integral feasible demand q, every support is at least log_2 N(q), while its own support attains that value. Therefore h(q)=log_2 N(q), and P(q)=N(q). Positivity is immediate from the exponential definition. In fact P>=1 on Z: the function h is concave and nonnegative at the vertices, which are integral.

Every feasible integral B lies in this finite support, so ordinary Jensen for the concave function h gives

    E log_2 N(B) = E h(B) <= h(E B) = log_2 N(b).

The mean lies in Z by convexity and is feasible when integral by Section 1. This proves the theorem without any restriction to two-point distributions, equal weights, bounded denominators of probabilities, or rational probabilities. A countable law on this finite support is simply a probability law on its finitely many distinct demands.

## 4. Signs and translating unit intervals

For signed columns M=A diag(eps), reflect each coordinate with eps_i=-1 by y_i=1-x_i. Then

    Mx = Ay - sum_{eps_i=-1} a_i.

The signed count at b is consequently the unsigned count at b+sum_{eps_i=-1}a_i. This is an integral affine change in demand, so the concave extension and Jensen inequality transfer.

For integral translating intervals l_i<=x_i<=l_i+1, set z=x-l. The count equals the signed binary count at b-Ml. The map (b,l)->b-Ml is integral and linear. If a joint law of (b,l) has integral coordinatewise mean and is feasible almost surely, its transformed demand law has integral mean and remains feasible. Applying the established inequality proves the asserted joint version. Composing with an arbitrary integral affine parameterization gives the final formulation.

## 5. Reproduction and status

Run the standalone standard-library checker from the repository root:

    python3 problems/tu-capacity-limit/sims/r10-jensen89/r10_unit_caps89.py

Its complete source contains the matrix, the 17 supports, exhaustive determinant and symmetry generation, binary enumeration, and exact inequalities. Expected output is preserved in [the result JSON](r10-unit-cap-jensen-agent89.json). It reports 3,002 TU minors; 1,024 binary assignments; 533 feasible integral demands; 120 column automorphisms; 17 representative orbits covering all 533 demands; and 9,061 exact support inequalities, with maximum denominator two. The checker uses only Python integers. The floating-point LP that suggested some slopes is neither imported nor needed for reproduction or acceptance.

The standalone [Lean finite certificate](../formal/R10UnitCaps89.lean) supplies literal binary fibers, exhaustive mask coverage, the 17 support checks, and explicit symmetry witnesses. It uses kernel `decide`, without `native_decide`. Exact-pinned compilation, independent module kernel replay and axiom auditing passed in [run 49338447232](https://github.com/FlareZ123/sniper/actions/runs/49338447232), source blob `c8741b992eda0681c21bb91036fb6b08dd9f8499`, revision `599972dae06eeb29c8df27927caa63e3fa6d96dc`. The declarations `finiteCertificate`, `support_15` and `witnesses_valid` use only `propext`, `Classical.choice`, and `Quot.sound`; the [audit manifest](r10-unit-cap-lean-audit89.json) preserves exact statements and hashes. The TU-minor check and real-logarithm/Jensen bridge remain analytic/exact-Python parts.

This solves the stated all-ten-unit-cap R10 subclass of the global Jensen question in Leake–Mohammadi Yekta, *Log-concavity and Approximate Counting for Totally Unimodular Polytopes*, [arXiv:2609.39917v1, Question 1.7](https://arxiv.org/abs/2609.39917v1). The companion common-cap theorem permits arbitrary equal widths. Independently unequal cap widths, uncapped general regular-matroid sums, and the full original question remain open. The distinct arbitrary-magnitude two-cap computations are reported separately and must reach empty traversal queues before any corresponding theorem is claimed. Independent nonauthor review and revision-aware literature comparison remain pending; no verified-count change is justified by this companion alone.
