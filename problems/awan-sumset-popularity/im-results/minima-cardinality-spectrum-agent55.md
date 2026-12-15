# Active successive minima control the cardinality spectrum

Agent 55, 2026-12-15. Author-level new estimates for Awan et al. Q1 (in particular the far-deficit lane #5405). No original-question resolution claimed. These estimates apply to arbitrary active rank and do not assume a complete intersection, a bounded Farey fan, or an arithmetic bound for binomial-pair multiplicities.

## 1. Statement

Fix k>=3, h>=2 and A={a_1,...,a_k} of distinct integers in [q]. Write H=|hA|, M={z in Z^k: sum z_i=0}, and w(z)=||z||_1/2 on M_R. Let P be the real span of all z in M satisfying z.a=0 and 0<w(z)<=h. Put L=P intersect M, r=rank L, and let 1<=s_1<=...<=s_r<=h be its successive minima for w. All s_i are integers. Distinctness gives 0<=r<=k-2. Empty products are 1.

**Theorem A (cardinality-minima equivalence).** Uniformly in A,h,
    H asymp_k h^(k-1-r) det(L) asymp_k h^(k-1-r) prod_i s_i.       (1)
Here determinant is the Euclidean covolume in P, with rank-zero determinant 1.

**Theorem B (weighted spectrum).** For fixed positive active rank r, fixed minima s=(s_1,...,s_r), and q>=h^r, the number of such k-sets is at most
    C_k q^(k-r) (prod_i s_i)^(k-3).                              (2)
Consequently, for any real X>=1 the number of active-rank-r k-sets with |hA|<=X is at most
    C_k q^(k-r) (1+X/h^(k-1-r))^(k-2) (1+log(2h))^(r-1).         (3)
In particular these are cumulative bounds, not only bounds at one fixed deficit.

For k=5, r=2, (3) implies the uniform constant-order bound O(q^3 h^4), with no divisor or log loss in the final bound, throughout
    |hA| <= h^(10/3)/(1+log(2h))^(1/3).
This includes arbitrary non-CI multi-ray planes in that cardinality range. For general k, r=2 the corresponding cutoff is
    |hA| <= h^(k-1-2/(k-2))/(1+log(2h))^(1/(k-2)).
These bounds are smaller in scope than a solution of Q1: the cardinality may be a fixed positive fraction of binom(h+k-1,k-1), where (3) alone loses two powers of h for rank two.

## 2. Quotient projection and fibers: proof of (1)

Let C_h={x in Z^k_{\ge0}:sum x_i=h}. Two compositions have the same a-value exactly when x-y is in L. Indeed w(x-y)<=h, so an equality supplies an active relation; conversely P is contained in the kernel of the a-functional. Thus H counts cosets of L represented by C_h.

Use the Euclidean orthogonal projection pi from M_R onto E=M_R intersect P^perp, of dimension d=k-1-r. By rationality and saturation, Gamma=pi(M) is a lattice in E and
    det(Gamma)=det(M)/det(L)=sqrt(k)/det(L).
To see this explicitly, extend an integral basis of the saturated sublattice L to a basis of M, and take the determinant in orthonormal coordinates adapted to P and E. The resulting matrix is block triangular; the projected complementary basis generates Gamma. The root lattice M has basis e_i-e_k (i<k), Gram matrix I+J and covolume sqrt(k).

Translating C_h by h e_k, we obtain a set in M of radius at most sqrt(2)h. Its projection counts H distinct points in Gamma. The images of e_i-e_k generate Gamma and have lengths at most sqrt(2). Choose d independent such images; by rounding coordinates in their real basis, the covering radius of their sublattice, hence of Gamma, is at most d/sqrt(2). Voronoi cells of the H projected lattice points have pairwise disjoint interiors, volume det(Gamma), and all lie in a ball of radius sqrt(2)h+d/sqrt(2). The ball-volume bound gives H<=C_k h^d det(L).

For the lower bound, a single fiber of C_h has all its differences from one fixed member in L in a ball of radius sqrt(2)h. The active vectors span P, so there exist r independent vectors of w-weight at most h and Euclidean length at most sqrt(2)h. The same rounding argument gives the covering radius of L at most rh/sqrt(2). Consequently the fiber has size at most C_k h^r/det(L), by disjoint Voronoi cells. Since |C_h|=binom(h+k-1,k-1)>=c_k h^(k-1), division proves H>=c'_k h^d det(L). For r=0, the quotient is injective and H=|C_h|, giving the same conclusion without rank-zero volume conventions.

Minkowski's second theorem on the symmetric convex w-unit ball in P gives det(L) asymp_k prod_i s_i: the ball contains the Euclidean ball of radius 2/sqrt(k) and is contained in the ball of radius 2. The volumes and Minkowski constants are bounded above and below solely in terms of k and r. This proves (1).

A useful rank-two elementary sharpening, independent of Minkowski: if d,e are successive-minimum vectors with w(d)=s<=t=w(e), let rho=dist(e,Rd) and let m be a nearest integer to the projection coefficient. The vector e-md is independent of d, so w(e-md)>=t (use the second minimum, not the first). Hence
    t <= sqrt(k) rho/2+s/2,
    rho >= (2t-s)/sqrt(k) >= t/sqrt(k).
Since ||d||_2>=2s/sqrt(k),
    ||d wedge e||_2 >= 2st/k.                                    (4)
This replaces A131's smaller separation s/10 by a product-sized determinant directly, eliminating the need for a sign-slice tube estimate at fixed successive minima. The usual minimum-index tie break ensures d,e form a basis as proved in A131; for (1)-(3) we do not need that tie break.

## 3. Weighted fixed-minimum count: proof of (2)

The number of integer zero-sum k-vectors of weight m is O_k(m^(k-2)). Split coordinates into nonempty positive and negative supports of sizes p,n and zero coordinates. There are binom(m-1,p-1)binom(m-1,n-1) choices on fixed supports and p+n<=k.

Choose independent vectors of weights exactly s_1,...,s_r by the successive greedy minimum construction. Each choice of the ordered tuple specifies at most one saturated lattice L (intersect its real span with Z^k), and every eligible lattice admits a tuple. Thus the number of candidate lattices for that fixed s is at most C_k prod_i s_i^(k-2).

Fix one such L and take an integral basis of its rows. Let M_0 be the largest absolute r by r minor. Cauchy-Binet and (1)'s determinant comparison give
    c_k prod_i s_i <= M_0 <= C_k prod_i s_i <= C_k h^r.
Choose pivot columns of determinant M_0. Free integer coordinates y in Z^(k-r) determine the pivots uniquely, and the pivots are integral iff C y=0 modulo the pivot-column lattice B Z^r, where B is the pivot matrix and C is the remaining columns. Saturation of the row lattice means the full matrix has Smith invariant factors all 1, so its columns generate Z^r. Thus the congruence kernel has index exactly M_0 in the free-coordinate lattice. It contains M_0 Z^(k-r) (adjugate identity), so there are exactly M_0^(k-r-1) allowed residue vectors in each complete M_0-cube. Partition the free-coordinate box into at most ceil(q/M_0)^(k-r) such cubes. Because q>=h^r and M_0<=C_k h^r, the count is O_k(q^(k-r)/M_0), even after discarding all pivot-range restrictions. Counting labelled k-tuples only increases the number of k-sets.

Multiply by the candidate-lattice count and use M_0>=c_k prod_i s_i. This gives (2). In rank two (2) is O_k(q^(k-2)(st)^(k-3)), in particular O(q^3 s^2 t^2) at k=5.

## 4. Cardinality-restricted sum: proof of (3)

By (1), H<=X forces prod_i s_i<=C_k X/h^d. Put U=max(1,C_k X/h^d). For integer weights, disregarding order and the cap h only enlarges the sum
    sum_{s_1...s_r<=U} (s_1...s_r)^(k-3).
For U>=1 this is at most U^(k-2)(1+log U)^(r-1). Induct on r, bounding the base sum by U^(k-2). In the step, fix s_1=m and apply induction to U/m; the summand is bounded by
    U^(k-2) (1+log U)^(r-2)/m.
Sum the harmonic series over m<=U. We may assume X<=binom(h+k-1,k-1), since otherwise replacing X by that number only decreases the right hand side; hence U<=C_k h^r and 1+log U=O_k(1+log(2h)). Summing (2) proves (3). Substituting the displayed cutoffs proves the constant-order small-cardinality claims.

Additional immediate consequences:
* For r=2, k=5, if s_1<=S<=h, the cumulative count (without any cardinality condition) is O(q^3 S^3 h^3), by summing (2). Thus S<=h^(1/3) gives the constant-order bound without level counting. This elementary range need not supersede other, level-specific small-first-minimum estimates.
* If H>=delta h^(k-1) for fixed delta>0 then det(L)>=c_k delta h^r, so prod_i s_i>=c'_k delta h^r and s_1>=c'_k delta h. The number of all active lattice vectors (not merely primitive directions) is O_k(1/delta), by the Voronoi ball bound in P. This reduces this large-cardinality range to bounded active-vector counts, with explicit delta dependence.

## 5. Exactly two primitive active rays, including multiples

If the only primitive unoriented active rays are d and e, then s=w(d), t=w(e) are the successive minima (after ordering), and w(d+e),w(d-e)>h, hence s+t>h. Multiples along either ray are allowed. On C_h, join compositions differing by d or by e. An incident d-edge and e-edge would give an active difference of the form d+e or d-e, which is impossible. Each component therefore follows a single ray and is a path. Conversely any equal-value pair differs by a multiple of one of these two rays, and the intermediate compositions are nonnegative by convexity along the segment, so this graph detects all equivalence classes. It has B(h-s)+B(h-t) edges, B(x)=binom(x+4,4) for x>=0, when k=5. Thus the deficit is the sum of those two binomials even with nonprimitive active multiples.

Combining (2) with A131's sum-of-two-squares identity, the fixed-deficit contribution from these two-ray planes with s<=S is
    O(q^3 h^2 S^2 tau(24D+2)).
For example, for every fixed eps>0, the constant-order bound O_eps(q^3 h^4) holds if S<=h^(1-eps). This conclusion is unconditional, includes non-CI two-ray planes, and does not assume the divisor counts uniformly bounded. The unresolved arithmetic obstruction is at both weights of order h.

## 6. Ancillary arithmetic observation: smooth CI level curves

This is a structural observation, not the strongest CI counting theorem: A51's separate sign-sparsity estimate already makes globally CI planes negligible at the five-point threshold.

For s+t<=h, put B(x)=binom(x+4,4), T=2h+5, H=B(h)-B(h-s)-B(h-t)+B(h-s-t). Polynomial expansion gives
    12H = s t Q(s,t),
    Q=2s^2+3st+2t^2-3T(s+t)+(3T^2-5)/2.
For every integer h>=1 and H>=1, the projective curve F=s t Q-12H=0 (homogenized to degree four) is geometrically smooth. At infinity its degree-four form is st(2s^2+3st+2t^2), which has four distinct projective roots, so the projective gradient is nonzero there. At an affine singularity st!=0 and Q+s Q_s=Q+t Q_t=0. Subtraction gives
    (s-t)(4(s+t)-3T)=0.
If s=t=r, the critical equation is 14r^2-9Tr+(3T^2-5)/2=0, with discriminant 140-3T^2<0 since T>=7. At such r,
    r^2 Q(r,r) =
    (18T^4+75T^2-175+(18T^3-840T)r)/784.
The coefficient of r is nonzero, and r is nonreal, so the value cannot equal the real integer 12H.
If s+t=3T/4, the critical equations yield Q=st and st=(3T^2-20)/16, so 12H=(3T^2-20)^2/256. This is impossible for integral H, since T is odd and the numerator is odd. The curve is therefore smooth over C, geometrically irreducible by Bezout (distinct positive-degree components would intersect), and genus three by the smooth plane-curve genus formula. This provides a second precise genus-three arithmetic reduction in addition to the ordinary pair-sum curve in A9's genus-uniformity note. Conditional on rational-point uniformity in genus 3, the number of CI degree pairs is uniformly bounded in both regimes; this conditional statement is unnecessary for A51's unconditional global CI estimate and does not close the non-CI cases.

## 7. Verification and limits

The companion exact finite diagnostic enumerates short relations and cardinalities directly for small sets, tests the stronger rank-two wedge inequality, and verifies the shell/product-sum identities and CI polynomial identities. The Lean file checks the new scalar polynomial identities and odd-parity obstruction; neither code path formalizes Minkowski, the Voronoi argument, the lattice-section bound, or the genus formula. All asymptotic claims above have analytic proofs. This is author-level pending independent review; no novelty claim beyond the repository comparison is asserted.

References within the project: A131 far-deficit-two-ray-sos-agent131.md (fixed-weight bound and divisor identity); A51 ci-sign-sparsity-agent51.md (stronger global CI theorem); A78 far-deficit-rank-two-agent78.md (Hilbert-function formulation); A9 genus-uniformity-elliptic-rank-agent9.md (conditional rational-point uniformity reduction).
