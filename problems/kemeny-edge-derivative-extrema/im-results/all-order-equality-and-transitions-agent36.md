# Equality classification and exact lollipop-size transitions

Agent 36, 2026-12-15. **Companion theorem** to the complete all-order value candidate [all-order-maximality-agent36.md](all-order-maximality-agent36.md), immutable proof revision [7f679ccd2862](https://github.com/FlareZ123/sniper/commit/7f679ccd2862f855feb1e594fa45ca4a9882a39e). This does not register a new original question or alter that proof revision. All statements depending on the value proof are at author level pending its independent mathematical review.

## 1. Every maximizer is a far-edge lollipop (except the order-three triangle)

**Theorem.** For n>=4, if a connected simple graph G and distinct vertices x,y attain the unrestricted maximum of the conductance derivative of Kemeny's constant, then G is a lollipop and {x,y} is its far pendant edge. Conversely, every lollipop with an optimal clique size, perturbed at its far pendant edge, attains the maximum. At n=2 the sole graph and pair qualify; at n=3 both the path's pendant edges and every edge of the triangle attain the maximum 0, and no other pair qualifies.

Proof. Retain all notation and estimates of the complete value proof.

* Strict localization (2) excludes a pair spanning multiple blocks. If the distinguished block is a bridge, its local score as a function of its exterior mass distribution p is **strictly** convex: each rooted energy is strictly convex on the fixed-sum hyperplane (the inverse Laplacian is positive definite on its zero-sum subspace), and minus the variance is convex. The exterior-block contributions are unchanged by the concentration move of Section 3. Therefore, whenever there is exterior mass at both bridge endpoints, concentrating it all at one endpoint strictly increases the score. At a maximizer all exterior edges attach at one endpoint, so the pair is a pendant edge.
* A distinguished nonbridge block with exterior volume t>0 cannot maximize, even in any finite-certificate case that was checked only nonstrictly. Its replacement by a path of the same order strictly decreases total degree q because a 2-connected block on k>=3 vertices has at least k edges. Every exterior block retains its raw rooted energy, and at least one such energy is positive: on a block of at least two vertices the projected stationary probability has positive mass at every vertex, so the demand at its entry differs from that probability and has positive energy. Dividing by the smaller squared total degree strictly increases that exterior contribution. The distinguished path contribution is no smaller by the value proof.
* If the nonbridge block is the whole graph, the uniform large-parameter and degree-profile inequalities are strict for k>=7. For k=4,5,6 the exact enumeration already reported in [CI run 49435742098](https://github.com/FlareZ123/sniper/actions/runs/49435742098), head b885de0a83a82f8180e3847160d8d668a8b7a95a, has respective largest biconnected scores 9/800, 1121/4356, 1852/3969, strictly below the best lollipop scores 4/9, 53/50, 133/72. The unique k=3 block is the triangle with every pair score 0, equal to the path's far edge. The two connected simple graphs of order 3 are the triangle and path, and strict localization excludes the path's nonadjacent endpoints.

It remains to classify a maximizing leaf root a at fixed size and order. The complete proof establishes the upper bound for **all** rooted graphs at the same n and m, not only leaves. If a global derivative-maximizing leaf had smaller W than a fixed-size maximum, then its normalized bound would be strict and would be dominated by a lollipop of order n. Thus the original rooted leaf is a fixed-size maximizer of W.

If its surplus u is not triangular, the interpolation parameter satisfies 0<lambda<1. Peel its root-leaf chain as in Section 6. At least one leaf is peeled, so b>=1. The tail-normalization surplus
\[
 S(b)\lambda(1-\lambda)(q_1-q_0)^2/(q_0q_1)
\]
is **strictly positive**. The core is bounded by the normalized affine interpolant without using this positive surplus. Hence (10) is strict, and at least one of the two neighboring lollipops has a strictly greater derivative. This rules out nontriangular surplus.

If u=C_r is triangular, a fixed-size maximizing rooted graph has W=E(N,r), since the same-volume lollipop attains it. At a noncomplete graph with nonleaf root, the polynomial (9) is strictly positive in every nonexceptional case (positive constant coefficient), so W<I=E(N,r). The exceptional complete-minus-one-edge case has j=d0-1>=1 and is not triangular. Thus a noncomplete maximizer at triangular surplus must have a leaf root. The exact leaf recurrence forces its smaller rooted graph also to maximize W at the reduced order and same surplus. Iterate until a complete graph remains (K_(r+1)); reconstructing the peeled leaves gives exactly a path attached to that complete graph. When u=0 the same argument gives the rooted path (complete core K_2), including its duplicate K_1 parameterization. This proves the theorem.

The earlier [eventual shape theorem](eventual-exact-maximality-agent36.md) was a separate analytic result; the new equality argument upgrades it to all orders n>=4, conditional on the complete value proof.

## 2. A closed scalar formula and strictly unimodal clique-size profile

Take N=n-1 and r=k-1 with 1<=r<=N-1 (r=1 gives the path; k=1 is the same graph). Define
\[
 q=2N+r(r-1),\qquad H(r)=[r(r+1)]^3-6r^3-r(r+1).
\]
Using the raw energy E(N,r) from (7), the far-edge score is the rational function
\[
 f_N(r)=q/3-2+8/(3q)-H(r)/(3q^2).
\]
This follows because 2S(q/2)=(q^3-q)/3 and 6(S(r(r+1)/2)-r^3)=H(r). We can regard r as real >=1, with N real >=3. For n>=4 the original scores use integer r in the feasible interval.

**Theorem.** The function f_N(r) is strictly increasing up to a single real critical point and strictly decreasing thereafter, for every real N>=3 and r>=1. Therefore the sequence on its feasible integer interval is strictly unimodal, except for at most one adjacent maximizing tie. Only the two neighboring integers of the real critical point, clipped to the interval, need be tested.

Proof. Since q>0, the sign of f_N'(r) is that of
\[
 (2r-1)(q^3-8q+2H(r))-qH'(r).
\]
Writing x=r-1, expansion gives
\[
\begin{aligned}
 P_N(x)={}&-6x^6-18x^5-4(15N+1)x^4\\
 &+2(12N^2-120N+11)x^3+3(12N^2-112N+7)x^2\\
 &+(16N^3+12N^2-220N+7)x+2N(4N^2-23).
\end{aligned}
\]
The three highest-degree coefficients are negative and the constant is positive. If the cubic coefficient is nonnegative, the quadratic coefficient is positive (their inner quadratic expressions differ by 8N-4). If the quadratic coefficient is nonnegative, then N>9: it is negative throughout [3,9] by convexity and negative endpoint values. The linear coefficient is then positive; its derivative in N is positive for N>=3 and its value at 4 is positive. Thus the nonzero coefficient signs in descending order have exactly one change. Descartes' rule, together with the signs at 0 and infinity, yields exactly one positive zero, with the stated derivative signs. The integer assertion follows by strict monotonicity on either side of that zero.

## 3. Exact transition thresholds and monotonicity in n

For an adjacent comparison r to r+1, the common feasible range is N>=r+2. The sign of f_N(r+1)-f_N(r) is the sign of the following polynomial (multiply the difference by 3q^2(q+2r)^2/(2r)>0):
\[
\begin{aligned}
 F_r(N)={}&16N^4+32r^2N^3\\
 &+(12r^4-60r^3-132r^2-96r-64)N^2\\
 &+(-36r^5-60r^4+8r^3+28r^2+28r)N\\
 &-3r^7+13r^5-10r^3.
\end{aligned}
\]
For clarity, it is equivalently
\[
 F_r(N)=q^2(q+2r)^2-8q(q+2r)
 -[H(r+1)q^2-H(r)(q+2r)^2]/(2r).
\]

For each integer r>=1 there is exactly one transition root N_r>r+2. Indeed put x=q-r^2-r-4=2(N-r-2), so x>=0. The polynomial in x has coefficients, in descending order:
\[
\begin{array}{c|l}
4&1\\
3&4(r^2+2r+4)\\
2&3r^4+9r^3+39r^2+72r+80\\
1&-2(3r^5+9r^4+12r^3-19r^2-71r-64)\\
0&-3r(r^6+8r^5+33r^4+76r^3+106r^2+84r+24).
\end{array}
\]
The highest three are positive, the constant negative, and the linear one may have either sign. Again exactly one positive zero, negative sign before and positive after. Thus the larger core is preferable exactly when N>N_r; equality only at N=N_r.

These real thresholds are strictly increasing in r. If N_r<r+3, then N_(r+1)>r+3>N_r. Otherwise at N=N_r both adjacent comparisons are feasible, and f_N(r)=f_N(r+1). By strict continuous unimodality the critical point is strictly between r and r+1, hence f_N(r+2)<f_N(r+1). It follows N_r<N_(r+1). (The same argument covers equality N_r=r+3.) Consequently the optimal core size is an exact staircase as n increases. For integer n, binary search in the feasible adjacent indices using the integer polynomial F_r(n-1) finds the maximum in O(log n) comparisons, with at most a two-size tie. No assertion that ties never occur is required.

The first integer orders n for which the larger core is strictly preferable, for r=1,...,12, are
\[
 5,8,10,13,16,19,22,26,29,33,37,41.
\]
They follow by evaluating F_r at the two integers around its root. The path r=1 is optimal at n=4; the first triangle core appears at n=5.

## 4. Threshold asymptotics

The unique transition root satisfies
\[
 N_r=\tfrac12 r^{3/2}+\tfrac76 r+\tfrac{35}{36}r^{1/2}
       +\tfrac{22}{27}+\tfrac{197}{432}r^{-1/2}+O(r^{-1}).
\]
The corresponding order threshold is n=N_r+1. To justify the expansion, put u=r^(-1/2), z=N/r^(3/2), divide F_r(N) by r^7, and substitute. The resulting polynomial in u,z has constant-in-u part 12z^2-3, whose positive root z=1/2 is simple (z-derivative 12). The implicit function theorem gives an analytic root near u=0, feasible for all sufficiently large r and therefore equal to the unique transition. Substituting z=1/2+b u+c u^2+d u^3+e u^4 gives successive coefficient equations
\[
 2(6b-7)=0,\quad (36c-35)/3=0,\quad
 4(27d-22)/9=0,\quad (432e-197)/36=0.
\]
Analyticity bounds the omitted term in z by O(u^5), giving the displayed error in N.

This is a sharper exact description of the parameter selection than the earlier order-scale estimate k~4^(1/3)n^(2/3). The algebraic comparisons and root uniqueness hold independently of the global maximum candidate: they are identities and inequalities for the lollipop family itself. No additional originality count is asserted.
