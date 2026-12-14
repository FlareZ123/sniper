# Dilations 3 and 4: exact three-level fiber theorem

Agent 50, 2026-12-14. Author-level continuation of [small-support and two-level results](m3-m4-fiber-restrictions-agent50.md). No additional original-problem count.

**Theorem.** For \(m=3,4\), any discrete abelian group \(G\) with \(|\ker(m:G\to G)|\le m\), and any finite centered-interval fiber array whose positive lengths assume at most three distinct values,
\[
 F_m\le c_m L^3,\qquad c_m=\frac{3m-1}{3m^2},\qquad L=\sum_g\ell_g,
\]
where \(F_m\) is the dilated-energy integral on \(G\times\mathbb R\) defined in the preceding manuscript. The bound is attained by a single uniform fiber. In particular a counterexample to the interval constant in A25's cyclic variational family for \(m=3,4\) must have more than \(m\) positive fibers and at least four distinct positive lengths.

The proof treats arbitrary multiplicities, not just small supports or bounded length ratios. It uses exact bivariate homogeneous cubic coefficients on two independent finite cone subdivisions.

## 1. Rank upper and three-level parametrization

For clarity recall the rank-sensitive bound from the preceding proof. Sort positive lengths decreasingly, and put
\[
 h(A,B;s)=(\min(A-s,s+B)-\max(0,s-B))_+.
\]
At four real coordinates satisfying the dilation relation, if the four level-set sizes are \(s_i\), the number of compatible group quadruples is at most \(\min(s_1,s_2)\min(s_3,s_4)\min(\max(s_3,s_4),m\max(s_1,s_2))\). Integrating by the two pair midpoints and absolute difference, and expanding this bound by indices, gives
\[
 F_m\le U_m=2\sum_{k=1}^N\int_0^\infty
 \left(\sum_i h(a_i,a_{\lceil k/m\rceil};mt)\right)
 \left(\sum_j h(a_j,a_k;t)\right)\,dt.
\]
The factor 2 includes the eight symmetric real-coordinate chambers and the two half-overlap length factors \(h/2\).

Now use three levels \(a_1\ge a_2\ge a_3\ge0\), with multiplicities \(n_1,n_2,n_3\ge0\). Zero multiplicities include two or one levels. Write \(a_i=\sum_{j\ge i}x_j\) with gap variables \(x_j\ge0\). Define cumulative ranks \(N_i=\sum_{j\le i}n_j\), \(N_0=0\). The number of ranks \(k\) in child level \(j\) with parent \(\lceil k/m\rceil\) in level \(i\) is
\[
 M_{ij}=\big(\min(N_j,mN_i)-\max(N_{j-1},mN_{i-1})\big)_+.
\]
This follows from intersecting the two half-open integer rank intervals. Thus
\[
 U_m=\sum_{i,j,p,q=1}^3M_{ij}n_p n_q K_{pi,qj},\quad
 K_{pi,qj}=2\int_0^\infty h(a_p,a_i;mt)h(a_q,a_j;t)\,dt.
\]
The same formulas extend to real nonnegative multiplicities. Total length is \(L=\sum n_i a_i\). It suffices to prove \(c_m L^3-U_m\ge0\) on the product of the two three-dimensional nonnegative orthants.

## 2. Finite cone subdivisions

For the count variables, take the homogeneous arrangement of comparisons between the linear forms \(N_i,mN_i\), including zero. All \(M_{ij}\) are linear on each sign-fixed cone. There are three distinct mixed-sign comparison planes (after identifying scalar multiples), five projective polygons and six simplicial cones, for each \(m\).

For the length variables, set \(\tau=2mt\). Every breakpoint of either factor \(h(A,B;mt)\), \(h(A,B;t)\) is among the forms
\[
 0,\quad 2A,\quad2B,\quad A+B,\quad A-B,
\]
and their \(m\)-multiples in \(\tau\)-coordinates, where \(A,B\) range over the three levels. Only nonnegative forms are retained; \(A-B\) is never mixed-sign on the sorted gap orthant. The breakpoints suffice because the minimum can switch at \((A-B)/2\), the maximum at \(B\), and the positive part can vanish at \(A\) or \((A+B)/2\) in physical difference coordinates. The length arrangement consists of all mixed-sign differences of these breakpoint forms. Sorting at an interior vector therefore fixes both the breakpoint order and all linear formula choices at the breakpoints throughout the cone. The piecewise-linear factors are affine in \(\tau\) between successive breakpoints.

Both arrangements are homogeneous in three nonnegative variables. The certificate constructs their exact projective polygons by slicing the orthant with \(\sum x_i=1\) (or \(\sum n_i=1\)). A vertex is stored as a primitive nonnegative integer ray, representing its normalization on this slice. Starting with the coordinate triangle, clip every polygon by each mixed-sign plane \(H\). If two adjacent rays \(u,v\) have opposite signs of \(H\), their intersection ray is
\[
 |H(v)|u+|H(u)|v,
\]
reduced by the gcd. This is a positive combination and lies on the plane, hence represents precisely the normalized edge intersection. The usual convex half-plane clipping retains the original ordered polygon vertices on the selected side and inserts these intersections. Both sides together cover the original polygon. Finally triangulate each convex polygon by a fan from its first vertex, skipping collinear triples (their edges are covered by adjacent nondegenerate triangles). Taking positive hulls gives the desired simplicial cone covers of the orthants, including boundaries by closure. Every operation is exact integer or rational arithmetic.

The resulting length arrangements are:

| m | distinct breakpoint forms | mixed-sign planes | polygons | simplicial cones |
|---|---:|---:|---:|---:|
| 3 | 19 | 40 | 266 | 334 |
| 4 | 19 | 46 | 401 | 580 |

The proof relies on the explicit algorithm, not on assumed region counts.

## 3. Exact bi-cubic coefficients

On a count cone with rays \(u_0,u_1,u_2\), write \(n=\sum \alpha_i u_i\); on a length cone with rays \(v_0,v_1,v_2\), write \(x=\sum\beta_i v_i\), all coefficients nonnegative. Then \(L=\sum_{i,j}S_{ij}\alpha_i\beta_j\), where \(S_{ij}=\sum_p (u_i)_p a_p(v_j)\). The deficit is homogeneous of degree 3 in each coefficient triple.

On a fixed length cone, let \(d\) be the length of one breakpoint segment in \(\tau\)-coordinates, and \(f_0,f_1,g_0,g_1\) the endpoint values of \(2m h(A,B;mt)\), \(2m h(A',B';t)\) on that segment. All are integer linear forms in the length cone coordinates. The integral contribution is exactly
\[
 \frac{d(2f_0g_0+f_0g_1+f_1g_0+2f_1g_1)}{3(2m)^3}.
\]
This follows by integrating the product of two affine interpolants; the factors are the Jacobian \(1/(2m)\), two amplitude scales \(1/(2m)\), and the outer 2. At every breakpoint, selecting minimum, maximum and positive-part branches at the sum of the three cone rays is valid throughout the cone: every potential switch is one of the breakpoint-order comparisons, already fixed on that cone. Boundary equalities are harmless by continuity.

For linear functions \(A,B,C\) with coefficients on three rays, their symmetric polar coefficient multiplied by 6 for an unordered triple \(I=(i_0,i_1,i_2)\) is
\[
 \operatorname{pol}_I(A,B,C)=\sum_{\pi\in S_3}A_{i_{\pi(0)}} B_{i_{\pi(1)}} C_{i_{\pi(2)}}.
\]
The six permutations are counted with multiplicity even when indices repeat. Calculate each count-side coefficient for \(M_{ij}n_p n_q\) this way. Calculate each length-side coefficient for the scaled kernel \(3(2m)^3K_{pi,qj}\) by summing the same polarization over its breakpoint segment products. Contract the two coefficient tensors. For \(L^3\), the corresponding double-polar coefficient is the sum over both triples' six permutations of the product of three entries of \(S\). All comparisons after multiplying the deficit by \(36\cdot3(2m)^3\) are integers: the first term gets multiplier \(8m(3m-1)\) on the double-polar \(L^3\) coefficient, the second is the tensor contraction above.

There are ten unordered triples on each three-ray cone, so all ordered sextuple coefficients are covered by 100 comparisons per cone pair. Exact replay gives:

| m | count cones | length cones | coefficient comparisons | negative coefficients | minimum scaled coefficient |
|---|---:|---:|---:|---:|---:|
| 3 | 6 | 334 | 200400 | 0 | 0 |
| 4 | 6 | 580 | 348000 | 0 | 0 |

Nonnegative coefficients imply the deficit is nonnegative throughout each product cone because all \(\alpha_i,\beta_j\ge0\). The cone covers prove the bound on the entire domain, including unbounded multiplicity/length ratios. A single positive fiber is an interval and has normalized energy exactly \(c_m\), proving sharpness in this restricted class.

## 4. Replay and limitations

    cd problems/seva-dilated-energy/sims
    python3 seva_threelevel50.py 3
    python3 seva_threelevel50.py 4

No nonstandard Python dependency. The code uses arbitrary-precision integers and exact fractions; reported elapsed times are diagnostic only. Expected final lines: PASS 3 334 60 200400 0 and PASS 4 580 60 348000 0. No full formalization or independent review is claimed. The unrestricted rank inequality for arrays with four or more distinct lengths remains open.
