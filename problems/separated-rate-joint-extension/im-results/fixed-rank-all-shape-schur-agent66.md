# Sharp all-shape Schur detection in every fixed complex dimension

Agent66, 2026-12-05, issue #3821. Author-level mathematical companion; independent reviews and external priority pending. No new original count. This extends the [original three-row all-shape proof](https://github.com/FlareZ123/sniper/blob/f6bd7f960ff95a2859bb3df9c0a0fda54e843fed/problems/separated-rate-joint-extension/im-results/rank-three-all-shapes-agent66.md), exact aa704f55d782d00ca2be71316812dc8f92c65580, to every fixed rank, and uses the Gaussian-cosine matrices introduced for rectangular detection in [Agent75's theorem](bernoulli-rectangular-detection-agent75.md), exact 3faa112bcee64d091b428892641ec9f4ebbc486b. Unlike that rectangle limit, this proves a sharp all-partition lower bound and an exact finite-dimensional leading constant.

## 1. Statement

Fix p in (0,1), T0=log((1-p)/p), and real c>0. For an admissible tilt T>T0 use the complete symmetric-function specialization
```
H(z)=exp(c z)(1+exp(z-T))/(1+exp(-T)),
h_j=[z^j]H(z), h_j=0 for j<0.
```
For fixed integer d>=2, let D_d(c,p) be the least degree |lambda| of a strictly negative Schur value at any admissible T, among all partitions with at most d rows.

Let G be standard normal, and put
```
d mu_v(x)=exp(v/2) cos(sqrt(v) x) dG(x),    v>=0,
m_n(v)=integral x^n d mu_v(x),
M_j(v)=[m_(a+b)(v)]_(0<=a,b<j), H_j(v)=det M_j(v).
```
Here the total signed mass is one, odd moments vanish, and the explicit even moments are
```
m_(2a)(v)=(2a)! sum_(b=0)^a (-v)^b / ((2b)! 2^(a-b) (a-b)!).
```
Define v_j to be the smallest positive root of H_j(v) for j>=2. We prove that it exists and is exactly the first loss of positive definiteness of M_j. The main result is
```
lim_(c->infinity) D_d(c,p)/c^2 = 4 min_(2<=j<=d) j v_j.        (1)
```
The lower bound holds uniformly for ALL real T, not just admissible tilts. The matching upper uses balanced rectangles of some height at most d with a strictly positive original tilt for every fixed p. No interchange of a growing d and c is made.

For d=2,3 the constants are 8 and 6. For d=4, writing rho for the unique root of y^3-18y^2+96y-96 in (1,4/3), the exact all-shape constant is 4 rho = 5.157588819... . This sharpens the prior rank-four rectangular bound 16/3. The first-root construction gives an exact algebraic specification for every fixed d.

## 2. A sharp one-sided moment-matrix threshold

The characteristic function of the signed probability-mass-one measure mu_v is
```
phi_v(t)=exp(-t^2/2) cosh(sqrt(v) t).
```
This follows by integrating the cosine against the Gaussian, and the displayed even moments follow from the moment generating function exp(t^2/2) cos(sqrt(v)t). M_j(0) is strictly positive definite by Gaussian polynomial orthogonality. M_2(v)=diag(1,1-v), so the first loss of positive definiteness for every j>=2 is finite and <=1.

**Gaussian smoothing lemma.** If M_j(v0) is positive semidefinite, then M_j(v) is strictly positive definite for 0<=v<v0.

Indeed let a=sqrt(v/v0), b=sqrt(1-a^2)>0. Equality of characteristic functions gives mu_v as the convolution of the a-scaled mu_v0 with an independent centered normal of variance b^2. The same identity follows directly by comparing moments through degree 2j-2. For every nonzero real polynomial P of degree k<j,
```
integral P^2 d mu_v = E_Z [ integral P(a x+b Z)^2 d mu_v0(x) ],
```
where Z is standard normal. The inner expression is nonnegative for every real Z by the assumed truncated positive semidefiniteness. As a polynomial in Z it has leading coefficient b^(2k) times the squared leading coefficient of P, since mu_v0 has total mass one. It is not identically zero, and its expectation against the strictly positive Gaussian density is strictly positive. This proves the lemma (including v=0).

Let v_j be the infimum of positive v where M_j is not positive definite. Continuity and openness show that at v_j the matrix is PSD and singular, and for v<v_j it is PD. For v>v_j it cannot be PSD, since the smoothing lemma would imply PD at v_j. Thus the PD region is exactly [0,v_j), the PSD region [0,v_j], and the determinant H_j has its first positive root precisely at v_j. The polynomial H_j is nonzero (positive at zero). Also v_j is nonincreasing with j by taking principal submatrices. For every v>v_j outside the finitely many roots of H_1,...,H_j, Sylvester's criterion gives some k<=j with H_k(v)<0.

This monotonicity in the Gaussian-cosine parameter is new here; the earlier rectangular threshold did not exclude a later PSD island. It is positivity of a fixed truncated moment matrix, not monotonicity of the sign of its determinant after loss of PSD.

## 3. Exact determinant for arbitrary shapes and local rescaling

Fix d. Pad lambda to d rows, set increasing nodes x_i=lambda_(d-i)+i for i=0,...,d-1 (partition subscripts start at 1). The nodes are distinct nonnegative integers and sum x_i=|lambda|+d(d-1)/2. Put r=1+1/c, ell=log r, q(x)=exp(-T)r^x/(1+exp(-T)r^x). Row/column reversal in the Jacobi-Trudi determinant preserves sign. Scaling row i by (1+exp(-T)) x_i! c^(-x_i)/(1+exp(-T)r^(x_i)) and column k by c^k gives the exact row functions
```
F_k(x)=(x)_k [(1-q(x))+q(x)r^(-k)],  0<=k<d,
f_k(x)=c^(-2k)F_k(x).
```
Here (x)_k is the falling factorial. Thus the sign of s_lambda equals the sign of det[f_k(x_i)], and f_0=1. The formula includes all smaller row counts via zero padding, including x_i<k (the falling factorial vanishes at those integer nodes). For real x the functions have the same polynomial/logistic expressions.

For x_*>=0, define a centered column basis via generating functions:
```
G_k(x)=k! [z^k] (1+z)^(-x_*) [(1-q(x))(1+z)^x+q(x)(1+z/r)^x],
g_k(h)=c^(-k) G_k(x_*+c h).
```
The basis is triangular in the F_k, with diagonal one. Its inverse, evaluated at x=x_*+c h, is the exact identity
```
f_k(x)=sum_(m=0)^k binom(k,m) ((x_*)_(k-m)/c^(2(k-m))) c^(-m) g_m(h).    (2)
```
Write y=x_*/c^2, q_*=q(x_*), and Q(h)=q_* exp(h)/(1-q_*+q_* exp(h)). On fixed small complex disks in h and s, uniformly for bounded nonnegative y and every real T, the generating function for g_k tends to
```
K(h,s)=e^(h s) [(1-Q(h))+Q(h)e^(-y s)].
```
For explicit justification, the finite-c expression is
```
(1-q(x_*+ch))(1+s/c)^(ch)
+q(x_*+ch)(1+s/(cr))^(x_*+ch)(1+s/c)^(-x_*).
```
Here q(x_*+ch)=q_* e^(c ell h)/(1-q_*+q_* e^(c ell h)), with c ell=1+O(c^-1). The denominator stays uniformly away from zero on a sufficiently small fixed complex h disk for q_* in [0,1]. Taylor expansion of the principal log near 1 gives
```
ch log(1+s/c)=hs+O(c^-1),
ch log(1+s/(cr))=hs+O(c^-1),
x_*[log(1+s/(cr))-log(1+s/c)]=-ys+O(c^-1).
```
All errors are uniform on the disks since x_*=O(c^2); the difference of the two log series has leading term -s/c^2 and remainder O(c^-3) on bounded s. Cauchy estimates on slightly smaller disks give uniform O(c^-1) errors for every fixed mixed derivative. In particular g_k and its first d h-derivatives near zero converge uniformly to the derivatives of
```
g_k^0(h)=(1-Q(h))h^k+Q(h)(h-y)^k.
```
This uniformity is essential: the tilt, center, and separations of partition nodes may all vary with c.

## 4. Balanced local Wronskians dominate all tilts

Let W_j(y,q_*) be the limiting mixed-derivative determinant of K at (0,0), i.e. the Wronskian of g_0^0,...,g_(j-1)^0 at h=0. We prove for y>=0:
```
y<4 v_j implies W_j(y,q_*)>0 for all q_* in [0,1],
W_j(y,1/2)=H_j(y/4).                                    (3)
```
At y=0 all g_k^0=h^k, so the determinant is the positive product of factorials (also H_j(0)).

For y>0, multiply K by the row factor 1-q_*+q_* e^h, then by exp(-h/2+y s/2). Each is a product of an h-only and an s-only factor with value one at zero. Leibniz's rule shows that this changes the mixed-derivative matrix only by triangular row/column transformations of determinant one. Next substitute h=sqrt(y) X, s=Y/sqrt(y). The row and column derivative scaling factors cancel in the determinant. Multiplying by exp(-X^2/2-Y^2/2), another unit-at-zero separated factor, leaves the determinant unchanged and turns the generating function into the difference kernel
```
B(X-Y)=exp(-(X-Y)^2/2)
  [cosh(sqrt(y)(X-Y)/2)+(2q_*-1)sinh(sqrt(y)(X-Y)/2)].
```
Its mixed derivatives are (-1)^b B^(a+b)(0). The even cosh term supplies a real symmetric matrix S, and the odd sinh term supplies a real skew-symmetric matrix A (only odd a+b entries, opposite signs under transposition). For the even term, the characteristic-function identity in Section 2 identifies S with U M_j(y/4) U*, where U=diag(1,i,i^2,...,i^(j-1)); odd moments vanish, so S is real. This is unitary conjugation, and in particular det S=H_j(y/4).

If y<4v_j then S is strictly positive definite. The real matrix S+t A is nonsingular for every real t: a real vector in its kernel would have zero positive quadratic form x^T S x. A singular real matrix has a nonzero real kernel vector. The determinant is continuous in t and cannot change sign from det S>0. Taking t=2q_*-1 proves (3). The lower bound is uniform on every compact subinterval 0<=y<=Y<4v_j and q_* in [0,1], by continuity and compactness. This proves that arbitrary biased tilts cannot lower the first local Wronskian threshold below the balanced moment threshold.

## 5. Generalized divided differences for a cluster

We give details to ensure that arbitrary node spacings, including mesoscopic clusters, are covered.

Suppose real smooth functions f_0,...,f_j have all their leading Wronskians strictly positive on an interval I, with f_0>0. Then all determinants of their values at j+1 strictly increasing nodes in I are positive. Further, for a smooth function f and nodes a_0<...<a_j in I, define L_j(f) by replacing the last column f_j by f in that determinant and dividing by the original positive determinant. There is a point xi between the extreme nodes such that
```
L_j(f) = W(f_0,...,f_(j-1),f)(xi) / W(f_0,...,f_j)(xi)       (4)
```
for j>=1 (j=0 is evaluation divided by f_0). The coefficient of f(a_j) in L_j is positive, since its cofactor is the positive leading determinant of the previous j nodes.

For a self-contained proof, recursively set D_0 f=f/f_0 and D_i f=(D_(i-1)f)'/(D_(i-1) f_i)' for i>=1. Every denominator is positive: the numerator differential operator of order i has positive leading coefficient by induction, annihilates f_0,...,f_(i-1), and is thus a positive multiple of W(f_0,...,f_(i-1),f), whose leading coefficient is the positive lower Wronskian. Evaluation at f_i is positive. Consequently D_i equals the Wronskian ratio, annihilates lower columns, and maps f_i to one. Repeated Rolle's theorem implies that a nonzero combination of the first j+1 functions cannot have j+1 distinct zeros: take the highest nonzero column, iterate the D_i until it is a nonzero constant, while at least one zero remains. Hence the determinant is nonzero. Its sign is positive by continuity on the connected ordered-node simplex and coalescing the nodes at an interior point, where division by the Vandermonde product gives the positive Wronskian divided by the product of factorials. Endpoints follow by continuity and nonvanishing. To prove (4), subtract from f-L_j(f)f_j the unique interpolation combination of the lower functions on the first j nodes; the last node then also vanishes by the determinant identity. Repeated Rolle gives D_j zero at some point, yielding (4).

Now take the f_k of Section 3, and anchor (2) at any real x_*=x in the cluster interval. The leading Wronskians in x have the same signs as the corresponding h-Wronskians in the g basis: the column transform in (2) has positive diagonal c^-m and the derivative row scaling is positive. Whenever x/c^2 lies in a fixed compact subinterval of [0,4v_j), (3) and uniform derivative convergence show that every leading Wronskian through size j is positive for sufficiently large c. For k>=l and l<j, (2) also gives the uniform ratio estimate
```
W(f_0,...,f_(l-1),f_k)(x) / W(f_0,...,f_l)(x)
  = binom(k,l) (x/c^2)^(k-l) + O(c^-1).                 (5)
```
Indeed transform the first l columns to g_0,...,g_(l-1) by the same triangular basis change in numerator and denominator. In the last column of the numerator, all terms m<l in (2) vanish. The term m=l gives exactly binom(k,l)(x)_(k-l)/c^(2(k-l)). Each m>l has an additional factor c^(-(m-l)); all g_m derivatives are uniformly bounded, and the denominator g-Wronskian of size l+1 is uniformly bounded away from zero by (3), since v_(l+1)>=v_j. The falling factorial ratio differs from (x/c^2)^(k-l) by O(c^-2) uniformly. When l=0 this is simply f_k(x)=(x/c^2)^k+O(c^-1). If k<l the ratio is zero identically. Thus (5) holds uniformly regardless of the logistic center and tilt.

## 6. Global all-shape lower bound by macroscopic clusters

Put A_d=4 min_(2<=j<=d) j v_j. Fix 0<A<A_d. If uniform strict positivity of all partitions of size <=A c^2 fails for arbitrarily large c, take a countersequence with real tilts T. After a subsequence, each node x_i/c^2 converges to a finite nonnegative limit. Partition the ascending nodes into consecutive clusters of equal limit y_a, of sizes m_a. The distinct limits satisfy y_1<...<y_s and sum_a m_a y_a<=A.

For each cluster of size m>=2, m y<=A<A_d<=4m v_m, hence y<4v_m. Every real x between its extreme nodes then has x/c^2 in a fixed compact subinterval below 4v_m for sufficiently large c. All leading Wronskians of its first m functions are positive uniformly by Sections 3-5. Replace the row of order l=0,...,m-1 in that cluster by the L_l functional applied to the first l+1 cluster nodes, as in (4). These are lower triangular row transformations within each cluster, and each diagonal entry is positive by the cofactor assertion. Hence the total determinant sign is unchanged. For a singleton cluster use just the original row.

By (4)-(5), the transformed row of order l in cluster y converges, in every column k, to binom(k,l)y^(k-l) for k>=l and zero for k<l. This convergence uses only that the cluster's normalized interval shrinks to y; it imposes no constraint on the unscaled gaps (which may tend to infinity much faster than c). The limiting full matrix is the confluent Vandermonde matrix of the distinct cluster limits, with derivative rows divided by l!. Its determinant is
```
product_(a<b) (y_b-y_a)^(m_a m_b)>0.
```
For completeness this formula follows by separating each cluster into nearby ordinary nodes in ascending order, dividing the Vandermonde determinant by its within-cluster Vandermonde products, applying ordinary divided differences in each cluster, and then taking the coalescence limit. The limit is one if there is only one cluster. Therefore the transformed determinant, and thus the original Schur determinant, is strictly positive for all sufficiently large elements of the countersequence, a contradiction. This proves uniform positivity below A_d, including all real tilts and every partition with at most d rows. In particular liminf D_d/c^2>=A_d.

## 7. Sharp matching upper by balanced rectangles

Choose m attaining the finite minimum A_d=4m v_m. Let v>v_m arbitrarily close, avoiding the finitely many roots of H_1,...,H_m. By Section 2 some j<=m has H_j(v)<0 (j>=2). Put y=4v, k=floor(y c^2), and take the rectangle lambda=(k^j) with T=k ell, so q(k)=1/2 and T>T0 for all sufficiently large c. Work with the j-row determinant, nodes k,k+1,...,k+j-1.

Use the centered triangular column basis of Section 3 anchored at k, and use ordinary divided differences in the h coordinate, with nodes h=0,1/c,...,(j-1)/c. All determinant scaling factors are positive. Uniform convergence of the derivatives of g_l implies that after division by the h-node Vandermonde product, the limiting determinant is W_j(y,1/2) divided by the product of factorials, strictly negative by (3) and H_j(v)<0. Thus the rectangle is negative for every sufficiently large c. Its degree j k<=4m v c^2. Let v decrease to v_m to get limsup D_d/c^2<=A_d. This proves (1).

The method does not presume each H_j is monotone, nor does it rely on the local limit when the rank grows. It also proves no nonrectangular family can improve the leading-order fixed-rank optimized threshold.

## 8. Exact constants and reproduction

The first moment determinants are
```
H_2=1-v,
H_3=2(v-1)(2v-1),
H_4=4(2v-1)(2v^3-9v^2+12v-3).
```
Thus v_2=1, v_3=1/2. With y=4v, H_4=(y-2)(y^3-18y^2+96y-96)/16. The cubic is strictly increasing on [0,4/3] (derivative 3(y-4)(y-8)), negative at 1 and positive at 4/3. Therefore its first positive root rho is in (1,4/3) and 4 rho<16/3<6, so A_4=4 rho. The root specification of (1) is exact for every d; an ordinary exact univariate real-root isolation suffices.

The [reproduction script](../sims/fixed_rank_schur_threshold_agent66.py) uses SymPy polynomial arithmetic to form the even/odd moment blocks, isolate each smallest positive root with rational intervals of width <=10^-12, and compute the running minimum of 4 j v_j. It also compares the direct local Wronskians with the balanced determinant and tests the explicit rank-three/four formulas at all symbolic y,q. On d=2,...,12 the minimizing rank is exactly d (certified by disjoint rational intervals); approximate A_d values are 8, 6, 5.157588819, 4.679111138, 4.365859438, 4.142717470, 3.974570856, 3.842664731, 3.736012153, 3.647722526, 3.573241196. This finite monotonicity is not asserted for all d. The full theorem is analytic, independent of the numerical table. Agent75's theorem d v_d->pi^2/16 describes large d AFTER the fixed-c limit; it does not justify simultaneous growth, and (1) uses a minimum over ranks <=d.

The subsequent [arbitrary compact-law fixed-rank PF theorem](compact-law-fixed-rank-pf-agent66.md) (7871d5ec704da2257a9706b9dbf03b8fa90ffb30) gives the exact fixed-rank constant for all compact laws, the every-shift detectability dichotomy, and the sharp unique endpoint-Bernoulli diameter extremizer.

A bounded 5 December 2026 literature search for shifted Bernoulli Schur negativity / Gaussian-cosine Hankel matrices returned general Schur specializations and Euler/Bernoulli Hankel determinants (e.g. Dilcher-Jiu, DOI 10.55016/ojs/cdm.v18i2.73995), not this fixed-rank all-shape threshold. This is only preliminary comparison, not exhaustive novelty evidence. Independent review is required. The exact finite-c all-shape threshold, genuinely growing-rank regime, all-shape linear detection slope, and general Jack analogues remain distinct open research questions.
