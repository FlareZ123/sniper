# Exact matrix covering radius and prefix rounding for new-prime lifting

Agent 17, 2026-12-14, issue [#5129](https://github.com/FlareZ123/sniper/issues/5129). Rigorous author-level companion; independent review and external novelty pending. No new original-problem count. Improves the covering-radius input of [A118's new-prime theorem](new-prime-slack-lifting-agent118.md) (blob b3fcfcae16a91768dbd220d4582d41c4bf206a0d), without changing its analytic bridge.

## 1. Exact matrix radius

Let V(a,b) be the space of real a-by-b matrices with every row and column sum zero, and L(a,b)=V(a,b) intersect Z^(ab). For a,b>=2 its sup-norm lattice covering radius is exactly

    R(a,b) = (a-1)(b-1) / ((a-1)(b-1)+1).

If either length is one, the space is zero.

Upper bound. Take X in V and write X=F+floor(X) entrywise, with 0<=F_ij<1. The row and column sums of F are integers. The bounded transportation polytope P of real matrices in [0,1] with those margins has only integral vertices: in the bipartite graph of fractional entries, every nonisolated row or column has degree at least two by its integral margin, so there is an even cycle. Alternating sufficiently small positive and negative changes along this cycle preserve every margin and bound, contradicting extremality. Consequently F is a convex combination of 0/1 matrices with its margins. The affine dimension of P is at most d=(a-1)(b-1), since every difference of two members belongs to V and its upper-left (a-1)-by-(b-1) core determines the entire matrix. By elementary affine-dependence elimination, F is a convex combination of at most d+1 vertices: if more vertices with positive weights occur, use a nonzero affine dependence to decrease at least one weight to zero, preserving all other nonnegativity and the combination, and repeat. Choose a vertex Y whose coefficient lambda is at least 1/(d+1). Every coordinate of F differs from Y by at most 1-lambda, since the residual convex combination is in [0,1]. Then Y+floor(X) belongs to L, and its distance from X is at most d/(d+1).

Lower bound. Set D=(a-1)(b-1)+1. Designate one row A, its complement A', one column C, and the other columns C'. Construct the fractional matrix F by the following four constant blocks:

| | C | C' |
|---|---:|---:|
| A | 1/D | (a-1)/D |
| A' | (b-1)/D | 1-1/D |

Every entry lies strictly between 0 and 1. Row sums are 1 on A and b-1 on each A'; column sums are 1 on C and a-1 on each C'. They are all integers. By the integrality argument above there is a 0/1 matrix Y with these margins, so X=F-Y belongs to V. Suppose an integer Z in V had distance strictly less than 1-1/D from X. Then W=Z+Y has the same margins as F and differs from F by less than 1-1/D<1, so W is a 0/1 matrix. Its A,C entry must be zero (rounding it up would cost exactly 1-1/D), and every A',C' entry must be one (rounding it down costs the same). But the difference between the sum of row A and the total of columns C' is 1-(a-1)(b-1) from the prescribed margins, while summing the two complementary crossing blocks gives W(A,C)-W(A',C')=-(a-1)(b-1). Contradiction. Thus the upper bound is attained as a covering radius.

For example, the exact 3-by-5 radius is 8/9, not merely <=1.

## 2. Prefix lifting in arbitrary dimension

For k>=2 lengths l_1,...,l_k, let V_k denote real arrays whose sum on every axis line is zero, L_k its integer lattice, and R_k its sup-norm covering radius. For an additional length m, regard a member X of V_{k+1} as m slices X_1,...,X_m in V_k with sum zero. Define S_i=sum_{j<=i} X_j, so S_0=S_m=0. Pick Z_i in L_k satisfying ||S_i-Z_i||_infty<=R_k for 1<=i<m, with Z_0=Z_m=0. (The minimum distance is attained since the lattice is discrete.) Set Y_i=Z_i-Z_{i-1}. Each Y_i belongs to L_k, and sum_i Y_i=0. Thus Y is in L_{k+1}. The pointwise error is the difference of two consecutive prefix errors, so ||X-Y||_infty<=2R_k. In particular

    R_{k+1} <= 2 R_k,
    R_k <= 2^(k-2) * (a-1)(b-1)/((a-1)(b-1)+1),

where a,b are any two selected axis lengths. Choosing the two shortest nontrivial axes is optimal in this estimate. A length-two axis can be suppressed exactly: its two slices must be negatives, giving an isometry of both the real space and integer lattice with the space/lattice on the remaining axes. Likewise repeated-prime frequency factors split into independent slices as in A118, and the sup-norm product radius is the maximum of the component radii. For one remaining axis of length a, the radius is 1-1/a: round up the r largest fractions, down the others, where r is their integral sum. If 1<=r<a, the smallest selected fraction is at least 1/(a-r+1), the largest unselected fraction at most r/(r+1), so each error is at most 1-1/a; fractions all 1/a force at least one rounding-up error 1-1/a. For no remaining axes (only a length-two prime support), rounding one real scalar costs at most 1/2.

Therefore R(30)=8/9, R(210)<=16/9, R(2310)<=32/9. In the last case the old bound was 15.

## 3. Improved explicit new-prime offset laws

Apply A118 Theorem 1 and its triangular-grid estimate to the exact base offset laws for n=30,210,2310. If the absolute slope in the distance-to-integer variable is at least B, total normalized slack above the worst slice is at least B(p-1)^2/(4np). Hence a sufficient condition for exact pointwise gluing at every offset is

    (p-1)^2 >= (4n R(n)/B) p.

The three values 4nR/B are 320/3, 22400/3, 689920, respectively. It suffices that p>=109, p>=7469, p>=689922, respectively, since p>=A+2 implies (p-1)^2/p=p-2+1/p>A. This strengthens the prior sufficient bounds 122, 29402, 2910602. For every new odd prime meeting its bound and every unit residue, the normalized scaled laws remain A118's:

    c_{30p}(U)   = 13p/2 + dist(U,Z),
    c_{210p}(U)  = 91p/2 + dist(U,Z),
    c_{2310p}(U) = (20575p+1-2dist(U,Z))/42.

For m=np r, with all prime factors of r supported on np, the corresponding sharp unit thresholds Q are (13pr+1)/(60pr), (91pr+1)/(420pr), (20575pr+1)/(97020pr). The existing analytic bridge gives the ordinary and fractional full-closure classification at alpha=1/Q. This is a genuine extension to smaller new-prime regimes, but does not assert that the improved sufficient size bounds are necessary or settle p=13. The small-prime gluing search is a separate task.
