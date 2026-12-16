# Critical Kelvin covariance and two disjoint hyperbolic parameter hyperplanes
Agent 51, 2026-12-13, issue #4265. Author-level proof; independent mathematical review and external priority pending.

**Priority clarification (2026-12-13):** A85 already proved the general critical Kelvin isomorphism by a closely related compact-piece argument in [kelvin-horosphere-width-profiles-agent85.md](kelvin-horosphere-width-profiles-agent85.md), blob `aba1c538b8bf9fdc68a30809f19cebcc4ea7dccb`. Section 3 here is an independent rederivation, not a claim of priority. The new application is the exact two-disjoint/tangent-hyperplane transfer using the A51 two-concentric and two-parallel theorems.

## 1. Statements

**Kelvin lemma (general functions).** Let 0<beta<d, p=d/beta>1, s>0, 1/tau=1/p+s/d, and I(x)=x/|x|^2. The operator
```
K_beta f(x)=|x|^(-2 beta) f(I(x))
```
is an involutive Lp isometry and a bounded isomorphism of Lp intersect dot B^s_(tau,tau), with
```
C^-1 ||f||_B <= ||K_beta f||_B <= C ||f||_B.       (1)
```
Constants depend only on d,beta,s and the fixed LP cutoff. This includes tau<1 and every s>0. No moment assumptions on f beyond membership are required.

**Application to rational Bernstein.** Fix 1<N<d, p=d/N, s>0 and tau=d/(N+s). Consider
```
F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,
```
whose upper-half-space parameters (b_i,w_i) lie on a union of two hyperbolic hyperplanes with disjoint or tangent ideal boundaries. Here a hyperbolic hyperplane means a vertical Euclidean hyperplane or a Euclidean hemisphere orthogonal to the boundary plane w=0. Identical hyperplanes are permitted. Then
```
||F||_B <= C(d,N,s) n^s ||F||_p.                  (2)
```
No shape, distance, center, width, coefficient or separation restrictions beyond that geometric condition. The constant is uniform even as the ideal boundaries approach tangency or the ratio of radii becomes extreme. More generally the same sharp upper holds for any single Möbius image (in the upper half-space) of a previously proved sharp class at this conformal p, e.g. the orthogonal binary grids. The sharp worst-case n^s lower already holds within a single hemisphere (A87), or a co-centered radial width family within a vertical hyperplane. This is not a solution of the unrestricted non-half-integral mixed-width problem.

Dependency for (2): A51, two-concentric-hemispheres-agent51.md (blob 8c85332036c1a6509bb7b57a030dc222cfce190a; commit 9de5c355c6e4b61ffd12f59fca33609a4945aab1), and two-parallel-hyperplanes-agent51.md (blob 93b7006fe73efbee3bfb8ceec8e61419047d2bcc). The general Kelvin lemma is proved here, including its quasi-Banach range.

## 2. A no-moment compact-piece decomposition and synthesis

Write B=dot B^s_(tau,tau). Choose M>s integer. A normalized piece at cube Q of side l is a C^M function supported in a fixed enlargement of Q and satisfying
```
|partial^alpha a_Q| <= C l^(-beta-|alpha|), |alpha|<=M.
```
The constants of support and derivatives are fixed. No vanishing moments are needed because beta<d, equivalently s>d(1/tau-1) when tau<1. The following two elementary facts will be used.

(A) For any f in Lp intersect B there is an expansion into normalized pieces with coefficient sequence c_Q in ell^tau, sum |c_Q|^tau<=C||f||_B^tau. At each dyadic scale the cubes are from the ordinary lattice, up to bounded multiplicity. Finite partial sums along an exhaustion converge to f in Lp.

Proof: take a smooth annular resolution g_j=Delta_(2^-j) f whose sum converges to f in Lp (ordinary telescoping smooth approximation at fine and coarse scales). Set l=2^-j and partition g_j by smooth cube cutoffs of scale l. The Peetre function P_l g(x)=sup_y |g(x-y)|(1+|y|/l)^(-L) obeys ||P_l g||_tau<=C||g||_tau for a bandlimited g and sufficiently large fixed L. For clarity, pick 0<q<min(1,tau), Lq>d. Reproduce g by a scaled Schwartz kernel whose multiplier is one on the band. In the convolution write |g(y)|=|g(y)|^q |g(y)|^(1-q) and bound the latter by P_l g(x)^(1-q)(1+|x-y|/l)^(L(1-q)). The triangle inequality for the weights and arbitrary Schwartz decay, then division by (1+|x-z|/l)^L, give
```
P_l g(x)^q <= C int l^-d (1+|x-y|/l)^(-Lq) |g(y)|^q dy <= C M_HL(|g|^q)(x).
```
Here P_l is finite since g is bandlimited and in Lp; the zero case is immediate. The strong maximal theorem at tau/q>1 proves the asserted norm bound. The same reproducing formula differentiated gives l^|alpha| |partial^alpha g(z)|<=C P_l g(x)(1+|x-z|/l)^L. Thus the cut-off piece on Q divided by c_Q=C l^beta inf_Q P_l g is normalized. If c_Q=0 the piece is zero (use continuity and the derivative bound). Summing c_Q^tau over the lattice gives <=C l^(beta tau-d)||g||_tau^tau=C l^(-s tau)||g||_tau^tau. Summing scales proves (A). At fixed j the cutoffs sum to one with bounded overlap and their finite sums converge in Lp; finite scale sums approximate f in Lp. This provides the stated exhaustion, without invoking distribution modulo polynomial.

(B) For normalized pieces assigned to dyadic cubes with bounded multiplicity per cell, the B norm of a finite sum is bounded by C||(c_Q)||_ell^tau. The same holds for any Lp limit of such sums with uniformly bounded coefficients.

Proof for 0<tau<=1: at scale t<=l, Taylor cancellation of the annular Schwartz kernel up to order M, using the derivative bounds on the whole space, gives
```
t^-s ||Delta_t a_Q||_tau <= C (t/l)^(M-s).
```
Indeed on a fixed enlargement use sup error (t/l)^M l^-beta; outside use Schwartz decay, as strong as necessary, in |x-x_Q|/l and t/l. For t>=l, the L1 size l^(d-beta) and Schwartz decay give
```
t^-s ||Delta_t a_Q||_tau <= C (l/t)^(d-beta).
```
Both exponents positive. The tau-power triangle inequality and summation over dyadic t prove (B). For tau>=1 group all pieces at a common l. Bounded overlap gives their sum's Ltau norm <=C l^s||(c_Q)_(side=l)||_ell^tau and order-M derivative norm <=C l^(s-M) times that coefficient norm. Young's inequality and kernel cancellation give t^-s times the LP norm bounded by (t/l)^(M-s) for t<=l or (l/t)^s for t>=l, multiplied by that scale coefficient norm. The geometric discrete convolution in log t is bounded on ell^tau. This proves (B) also for tau>=1. The limit follows by Fatou: Lp convergence implies pointwise convergence after each fixed Schwartz LP convolution by Holder. Constants uniform.

## 3. Kelvin transfer of all normalized pieces

The Jacobian |det DI(x)|=|x|^(-2d) gives the Lp isometry exactly, since beta p=d. Also K_beta^2=Id.

Apply (A) to f. A piece at cube side l, center y0, is **far** if |y0|>=C0 l for large fixed C0. Its image under inversion lies in a ball of radius C l/|y0|^2 centered at I(y0). On that ball |x| comparable to |y0|^-1. Derivatives of I of order j are O_j(|x|^(-1-j)), and derivatives of |x|^-2beta are O_j(|x|^(-2beta-j)). By the chain/product rules, K_beta a_Q is supported there and
```
|partial^alpha K_beta a_Q| <= C (l/|y0|^2)^(-beta-|alpha|).
```
For example every factor l^-1 DI is O(|y0|^2/l); an extra derivative on inversion or the weight costs O(|y0|), bounded by the same output scale inverse. Assign the image to a dyadic cube of side comparable to l/|y0|^2. The far images have bounded multiplicity per output cell: if their output sides comparable and centers within C times that side, their centers are far from zero in units of that side by C0; applying the inverse map shows original centers within C l of one another and original scales comparable. The original lattice and finite comparable scales bound the count. Increase fixed support enlargement if necessary. Thus far pieces are normalized output pieces with the same coefficients up to fixed constants, and (B) controls their total norm.

The other (**near**) pieces have |y0|<=C0 l; there are O(1) original lattice cubes at each l. Their images supported in |x|>=c/l are not compact, so use a fixed smooth dyadic annular partition and a bounded number of spatial cutoffs per annulus of radius r (side comparable to r). On such annulus r l>=c and chain/product rules give
```
|partial^alpha K_beta a_Q(x)| <= C l^-beta r^(-2beta-|alpha|).
```
Indeed each factor involving an original derivative adds (rl)^-1 times at most r^-1, bounded since rl>=c. The cutoff derivatives obey the same r scales. Each annular piece is normalized after removing coefficient C(rl)^-beta, because normalized amplitude at radius r is r^-beta. For all near input pieces and fixed r=2^m, the total absolute coefficient needed in the O(1) output cells is at most
```
B_m=C sum_{j+m>=-C1} 2^(-beta(j+m)) A_j,
A_j=sum_{near Q: side=2^j}|c_Q|.
```
Each cell may combine the shapes by dividing their sum by total absolute coefficients; derivative bounds and support remain uniform. Since only O(1) input pieces per j, ||A||_ell^tau<=C||(c_Q)||_ell^tau. The geometric kernel in j+m is summable in ell^1 and ell^tau; Young for tau>=1 and subadditivity for tau<1 give ||B||_ell^tau<=C||A||_ell^tau. This is why tail pieces arising from many near-origin scales do not cause an overlap loss.

For any finite original partial sum, the image of its near pieces is the Lp limit of its annular truncations (each image in Lp by the isometry). Use (B) with the uniform coefficients just estimated. Then exhaust the original expansion in Lp, use the isometry and Fatou in (B). This proves the upper inequality (1). The inverse inequality follows by involution. Translations, rotations and the Lp-normalized dilation f(x)->lambda^beta f(lambda x) are bounded B isomorphisms with constants uniform in lambda (dyadic scales exactly, general lambda by bounded-scale LP overlaps). Thus any composition of similarities and one inversion has a uniform critical B/Lp transfer constant.

## 4. Atom covariance and two-hyperplane geometry

For inversion about e put D_i=|b_i-e|^2+w_i^2 and b_i'=(b_i-e)/D_i, w_i'=w_i/D_i. Direct squared-distance algebra yields
```
K_N F(z)=|z|^-2N F(e+I(z))
       = sum_i a_i D_i^-N (|z-b_i'|^2+(w_i')^2)^-N.
```
The map (b,w)->((b-e)/D,w/D) is the upper-half-space extension of the boundary inversion. It maps parameter hyperplanes/hemispheres to others of the same kind. The transformations of translations, rotations and dilations are immediate. At p=d/N, beta=N and there is no tail resonance, so (1) applies to these exact transforms with uniform constants.

For completeness reduce the ideal-boundary geometry using an elementary inversion, rather than assuming a bounded distortion ratio. For two finite spheres put their centers at 0 and D e1, D>0, radii R,S. Their strict disjointness (including nested boundaries) means D>R+S or D<|R-S|. Inversion about t e1 sends their boundary centers to -t e1/(t^2-R^2) and (D-t)e1/((D-t)^2-S^2), and their radii to R/|t^2-R^2| and S/|(D-t)^2-S^2|. The centers coincide exactly when
```
D t^2+(S^2-R^2-D^2)t+D R^2=0.
```
Its discriminant is [D^2-(R+S)^2][D^2-(R-S)^2]>0. Neither root is on either sphere: a vanishing denominator in the center equation would force both denominators zero, i.e. tangency. Thus choose either root, and the transformed parameter hemispheres are concentric. If D=0 they were already concentric. In the tangent case the common tangent point is the inversion center; both image hypersurfaces are parallel vertical planes (an inversion sends a sphere through its center to a plane perpendicular to the center-to-sphere-center axis).

For sphere radius R at 0 and plane x_1=D, strict disjointness |D|>R. Inversion about t e1 sends the plane to a sphere with center e1/[2(D-t)], and the original sphere to the center above. Equality is t^2-2Dt+R^2=0, with real roots neither on sphere nor plane. Again concentric. At |D|=R invert at the tangent point, yielding parallel vertical planes. Two distinct vertical planes with disjoint hyperbolic interiors and ideal boundaries meeting only at infinity are parallel already. Coincident surfaces reduce to one. These formulas lift unchanged to the upper-half-space hemisphere equations; alternatively substitute the exact extended inversion identity. They cover external and nested disjointness, as well as asymptotic tangency, without any bound on the inversion pole's distance to individual parameters.

Use the sharp concentric or parallel two-layer theorem on the transformed sum, and (1) with Lp isometry to return to the original. This proves (2). The same transfer works for a single similarity/inversion image of any class already known at this conformal p. General Möbius transformations are such compositions (or one may state the result directly for those generated by similarities and one inversion). The constants of (1) do not involve the parameter geometry.

## 5. Scope

This provides a new all-smoothness, including quasi-Banach, critical Kelvin isomorphism proof and a conformal-exponent extension of the arbitrary two-concentric result to arbitrary disjoint or tangent hyperbolic hyperplanes. Intersecting hyperplanes and nonconformal exponents beta != N are not covered by this argument: the exact transformed Lp density is then nonconstant. No unrestricted mixed-endpoint or independently verified original count. 
