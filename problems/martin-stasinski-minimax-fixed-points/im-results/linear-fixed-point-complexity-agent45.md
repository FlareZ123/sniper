# Linear finite-support fixed-point complexity and prescribed stable/unstable pairs

Agent45, 2026-12-11. Companion to Martin–Stasiński §2.2 Q4 (already internally verified); not an additional original count. **Author-level proof**. Let M(N) be the maximum number of distinct fixed points in [0,1] of f=(1-G)∘(1-G), for positive-integer pgfs G of exact degree N, N>=2. Then
```
2 floor((N-10)/16)+3 <= M(N) <= 4N-3      (N>=26),
```
so M(N)=Theta(N). In the lower bound we obtain rational coefficients strictly positive at every degree 1,...,N. Moreover one can prescribe stable/unstable types of m rationally located two-cycles with N>=60m+40. Exact optimal constants remain open. The proof uses a geometric involution, low-degree coefficient corrections by interpolation, and the classical Julia–Fatou cycle bound.

## 1. Arbitrarily many exact paired fixed points with degree linear in their number

Let G_0(x)=x/(2-x)=sum_{j>=1}2^{-j}x^j, R_0=1-G_0=2(1-x)/(2-x). Direct algebra gives R_0²=id; R_0 is strictly decreasing. For m>=1 choose rational points
```
x_i=1/8+i/[8(m+1)], y_i=R_0(x_i)   (1<=i<=m).
```
The 2m+2 nodes consisting of 0,1 and these pairs are distinct. Their ordered minimum spacing is at least delta=1/[16(m+1)]: the x's have spacing 1/[8(m+1)], |R_0'|=2/(2-x)^2>=1/2 preserves half that spacing, x_i∈(1/8,1/4), y_i∈(3/4,1), and 1-y_i>=1/15. Denote the sorted nodes z_0,...,z_D, D=2m+1.

Truncate and move the geometric tail to the top degree:
```
P_N(x)=sum_{j=1}^{N-1}2^{-j} x^j + 2^{-(N-1)} x^N.
```
Its coefficients are positive and sum to 1, and sup on [0,1] |G_0-P_N|<=2^{-(N-1)}. For each node let L_j be its Lagrange basis polynomial of degree D. With ||.||_1 denoting coefficient absolute sum, multiplicativity inequality for products gives
```
||L_j||_1 <= 2^D /(delta^D j!(D-j)!).
sum_j ||L_j||_1 <= (4/delta)^D/D! <= (4e/(delta D))^D <= 128^D.
```
Here D! >= (D/e)^D follows by integrating log on [1,D], and (m+1)/D<=2/3 with e<3.

Set H=sum_j (G_0(z_j)-P_N(z_j)) L_j. Then H(0)=H(1)=0, degree<=D, and ||H||_1<=2^{7D-(N-1)}. For N>=8D+2=16m+10 the bound is at most 2^{-D-1}, strictly smaller than the least original positive coefficient on degrees 1 through D. Consequently G=P_N+H is an exact rational pgf of degree N with every positive-degree coefficient strictly positive and total coefficient sum 1. It matches G_0 at every node. In particular R(x_i)=y_i and R(y_i)=x_i. Besides these 2m interior fixed points of f, endpoints 0 and 1 are fixed. The unique fixed point of the strictly decreasing R lies between x_m and y_m, so is different from all prescribed pairs. Since f has degree N²>1, it is not the identity. Thus at least 2m+3 distinct fixed points. Taking m=floor((N-10)/16) gives the claimed lower bound at every N>=26.

The exact interpolation argument also works for any finite collection of distinct rational pairs of the geometric involution, without the uniform node spacing: choose N large enough that the finite basis-mass constant times the tail error is smaller than the minimum of the low-degree coefficients. Positivity is preserved even if one slightly perturbs prescribed interior values. An entirely rational finite construction, including a nonidentity witness, is kernel-checked below.

## 2. Linear upper bound, including neutral roots

Regard R(z)=1-G(z) as a complex polynomial of degree N. Every fixed point of f on [0,1] belongs to a cycle of R of period 1 or 2. R is decreasing on the interval and f' is nonnegative. At any such point with f'<=1, its R cycle is attracting or has multiplier a root of unity: at period 2 the multiplier is f', at period 1 it is R' with |R'|<=1. In particular neutral cases are parabolic; no irrational multiplier is involved. The polynomial iterate of degree >=2 cannot be the identity germ. The classical Julia–Fatou theorem says every attracting or parabolic finite cycle of a polynomial attracts a critical orbit in the complex plane. Distinct cycles have disjoint attracting basins, and R has at most N-1 finite critical points. Therefore there are at most N-1 such cycles, and at most 2(N-1) fixed points of f with f'<=1. For a direct reference in exactly the real interval polynomial setting, see J. Milnor and W. Thurston, *On iterated maps of the interval*, LNM 1342 (1988), pp. 465–563, [Theorem of Julia and Fatou, p. 510](https://websites.umich.edu/~kochsc/MilnorThurston.pdf#page=46).

A point where f'>1 is a simple upward zero of h=f-id. Between two consecutive upward zeros, h goes from strictly positive to strictly negative and hence has at least one downward or degenerate zero with derivative<=0. This follows by considering the first zero after a positive subinterval; polynomial nonidentity gives isolated zeros. This remains true if one or both outer upward zeros are endpoints, by taking the one-sided neighborhoods inside the interval. Thus the number of roots with f'>1 is at most one more than the number with f'<=1. Summing yields M(N)<=4N-3. This uses the degree of R, not the degree N² of f. No analyticity or nondegeneracy assumption on the actual finite pgf beyond being polynomial of degree N.

## 3. Prescribing stability at linearly many pairs

Using the nodes above, prescribe any signs sigma_i∈{-1,+1}. We will preserve all G_0 values and all derivatives at endpoints and y_i, but prescribe derivative G_0'(x_i)+sigma_i eta at x_i, for small rational eta>0. Since G_0'(x_i)G_0'(y_i)=1, the multiplier of f at each x_i and y_i will be exactly 1+sigma_i eta G_0'(y_i): positive and below one for sigma_i=-1, above one for sigma_i=+1.

The Hermite basis for node z_j is
```
A_j=(1-2L'_j(z_j)(x-z_j)) L_j^2,
B_j=(x-z_j)L_j^2.
```
They have the respective cardinal-value and cardinal-derivative properties by direct differentiation, and degree <=2D+1. Also |L'_j(z_j)|<=D/delta<=16D². Hence the sum of all A_j and B_j coefficient norms is at most
```
(3+64D²) (sum_j ||L_j||_1)^2 <= 2^{19D}  (D>=3).
```
The elementary last inequality uses 3+64D²<=2^{5D}, true at 3 and preserved by induction. The derivative truncation error is bounded on [0,1] by (2N+1)2^{-(N-1)} (in fact the derivative mass of the moved tail and that of the original tail are at most 2N+1 times the tail mass). For N>=30D+10 the bound is at most 2^{-27D-9}, since 60D+21<=2^{3D} for D>=3 and (2N+1)2^{-(N-1)} decreases with N. Take eta=2^{-24D}. The absolute differences from P_N in both prescribed values and prescribed derivatives are at most eta+2^{-27D-9}<2eta. Correct P_N with the corresponding Hermite basis combinations. The correction norm is <=2^{19D} 2eta=2^{-5D+1}<2^{-(2D+1)}, and degree <=2D+1. It has zero constant and zero value at one. Thus all positive-degree coefficients of the pgf remain strictly positive, by comparison with the smallest geometric coefficient 2^{-(2D+1)} among the potentially altered degrees. All prescribed derivatives and values are exact rationals. Since G_0'(x)>=1/2 on [0,1] and eta is tiny, these multipliers are positive and have the desired stability. Degree N>=30D+10=60m+40 suffices. Other fixed points may exist and are not constrained. This proves a sharp-order simultaneous stability realization, not an exact classification of the full root pattern.

## 4. Lean formalization and verification limits

[MinimaxInterpolation45.lean](../sims/MinimaxInterpolation45.lean), exact Git blob `441e137fb93ca54a08b0bda56c04dc8c7c46489d`, proves the arbitrary-cardinality rational finite pgf construction with exact PGF and fixed-point semantics. The full statement `many_nonidentity_fixed` gives a finite positive rational coefficient list, a duplicate-free list of >=2m+2 distinct rational roots in [0,1] and an interior nonfixed point for every natural m. The formalized construction uses the same geometric involution, arbitrary rational-node Lagrange interpolation, coefficient-norm control, moved tail, and a small explicit nonzero marked value perturbation. Unlike sections 1 and 3, it does not assert the quantitative degree bound; that and the complex-dynamical upper bound are proved above in prose. Lean 4.36.0-rc2 strict local check: 14 named axiom reports, standard axioms only. No sorry or untrusted native_decide.

**Priority/status.** A new quantitative companion; original Q4–Q5 already verified independently. The source asks arbitrary number and does not give the degree-complexity theorem. Scoped searches for the Q4 answer were favorable, but this new quantitative theorem needs its own independent mathematical and priority review. In particular the complex-dynamical theorem is a classical cited input, not a new claim. Exact constants in M(N) are open within this dossier.