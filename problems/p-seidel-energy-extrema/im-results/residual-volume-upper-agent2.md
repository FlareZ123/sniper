# Residual determinant volume: strict improvements of both global Seidel crossover upper constants

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1. Independent review and external priority pending; no verified-count increment.

## Theorem

Use the single-crossover parameters of the [Pell construction and previous global upper bound](pell-mixed-twin-crossover-agent2.md) and [nonsingular upper bound](nonsingular-determinant-crossover-agent2.md). Put
```
T=(sqrt(13)-1)/2, U=1-T+6 log T,
T(c)=(sqrt(13+12 exp(-2c))-1)/(2(1+exp(-2c))),
F(c)=c-6 log T(c)-4+(1+exp(-2c))T(c)^2+2T(c).
```
Let U_ns be the unique root of F on [1,infinity). Then
```
limsup tau_n log n <= U-9/10000 = 1.28330692816...,
limsup tau_n^ns log n <= U_ns-6/10000 = 1.10441348377....
```
The second applies in every residue, and to the unrestricted crossover for n!=1 mod 4. The previous explicit subsequential lower bounds 1.2716121330... and 1.0914611314... are unchanged. Uniform liminf bounds from the [fixed large-port construction](large-port-padding-agent2.md) are also unchanged. This is a new joint restriction on the near-extremal spectral exponents, not a proof of the exact limsup.

## 1. A residual determinant-volume lemma

Let B=I+2A on a nonisolated core of order m<=n along a sequence, with p=c/log n and c>0 fixed. Suppose E_p(B)-m=O(1). Use the exact homogeneous twin decomposition of [localized rank-one crossover](localized-rank-one-crossover-agent2.md), §2: for every fixed epsilon>0 the graph has at most n^(epsilon/2) exceptional vertices and a bounded number of exact twin classes (the exponent in that theorem may be taken epsilon/2). Assume three absolute eigenvalues of B grow polynomially, with limiting scaled logarithms X_1,X_2,X_3>0, and a distinguished polynomially tiny mode with scaled logarithm -cs<0; take the three largest absolute eigenvalues and the smallest absolute eigenvalue. Let x>=0 be the limiting largest positive part of p log|b_i| over all residual eigenvalues, excluding these four. Let y_1,...,y_6>=0 be the limits of the six largest negative parts of p log|b_i| over the same residual modes, padding with zero as needed. Pass to subsequences throughout to obtain limits. They are bounded by the Phi budget, where Phi(v)=exp(v)-1-v. The limiting exponent d=lim log|det B|/log n exists on a further subsequence and is nonnegative, since det B is odd and E_p(B)-m=p log|det B|+sum Phi(p log|b_i|).

For any fixed epsilon satisfying 2x/c<epsilon<X_1/c (where X_1 is the largest exponent), the following inequality holds:
```
c d >= X_1+X_2+X_3-cs-3c epsilon-sum(y_i).    (1)
```
The upper restriction on epsilon guarantees at least one retained class. All three large modes lie in the quotient, since all discarded difference modes are exactly +/-1.

Proof. Retain all twin classes of size >=n^epsilon, moving the smaller ones into the exceptional set C. Its size k<=n^(epsilon+o(1)), as the number of classes is bounded independently of n. Write H for the symmetric 0-1 matrix of retained class adjacency bits (including clique/independent diagonal bits), and X for the binary adjacency to individual exceptional vertices. Merge any retained classes with identical rows of [H X]. This is legitimate: by symmetry their internal bits and mutual bit agree and all other adjacency bits agree. Since the core has no isolates and the retained classes have size >1 eventually, no row is zero. The same row rank holds after merging. Let W be the diagonal matrix of retained class sizes. The compression of B to normalized class-constant coordinates and the original exceptional vertices is a symmetric matrix B_Q. On its orthogonal complement B is exactly +/-1. The retained row block of B_Q is the rectangular matrix
```
2 W^(1/2) [ H W^(1/2), X ]
```
plus a rectangular diagonal correction of norm 1.

If [H X] has rank at least four, choose a nonsingular 4 by 4 binary minor. The least singular value of every nonsingular 4 by 4 binary matrix is bounded below by an absolute positive constant (finitely many matrices, or use its integer determinant). Row scales on this minor are >=n^(epsilon/2) and all column scales are >=1. Its fourth singular value is therefore >=constant*n^(epsilon/2)-1 after the diagonal correction. Orthogonal coordinate compression cannot increase any singular value. This contradicts the assumed exponent of the fourth singular value of B, which is at most x/c<epsilon/2. Hence [H X] has rank at most three. A choice of pivot columns maps its distinct rows injectively into binary vectors of length <=3. Since no row is zero, the number q of retained classes is <=7.

All three large modes and the tiny mode lie in B_Q, of dimension k+q. Its absolute determinant equals |det B|. Its principal exceptional block B_C=I+2A[C] has odd nonzero determinant and norm <=2k+1. Write sigma_i for singular values of B_Q in decreasing order. For k>=3, singular-value interlacing under compression gives
```
prod_(i=4)^k sigma_i(B_Q) >= prod_(i=4)^k sigma_i(B_C)
 >= (2k+1)^(-3).
```
Here q>=1: otherwise B=B_C would have norm <=2k+1=n^(epsilon+o(1)), contradicting X_1/c>epsilon. Thus the product on the left excludes the last (tiny) mode. After excluding the top three and bottom one, there are at most q-1<=6 other factors not covered by this estimate. For k<3 the entire residual product has at most q-1 factors, with the same conclusion. Each of these at most six factors is bounded in negative scaled log by the six largest negative residual parts of the full B spectrum. This proves (1).

In the applications below epsilon can decrease to 2x/c while still being smaller than X_1/c; we obtain
```
c d >= X_1+X_2+X_3-cs-6x-sum(y_i).            (2)
```
The proof applies also directly to the product with the tiny mode omitted (delete -cs from the right, and replace c d on the left by its scaled log-product). This is an integer determinant estimate on a principal compression; no bounded-determinant hypothesis is required.

## 2. Unrestricted upper bound

Fix Delta=9/10000 and c=U-Delta. Suppose infinitely many counterexamples at p=c/log n. We use the previous simple/complex threshold dichotomy and core/isolate reduction exactly as in §1 of the [Pell paper](pell-mixed-twin-crossover-agent2.md). In particular switch/complement to N>=a0 n isolates, core B=I+2A, D=B+J/(N-1), E_p(D)-m<=o(1), E_p(B)-m=O(1). The case of subpolynomial core is already impossible for c>1. Let a in (0,1) be the critical (supremal complex) exponent, z=ca. The endpoints are excluded by the earlier argument. Simple thresholds approaching a from above yield a negative tiny mode of magnitude <=n^(-1+a+o(1)), in the limiting exponent sense, and
```
limsup(E_p(B)-m) <= exp(-c+z).
```
Precisely, apply the localization bound H0<=n^(a'-1+o(1)) for every fixed simple threshold a'>a; the positive constant Phi contribution of a polynomially large mode forces a negative tiny mode by the sharpened loss estimate, and then let a' decrease to a and its tiny-mode slack decrease to zero. Write -cs for the scaled log of the smallest absolute mode in the limit, so s>=1-a.

Define
```
g(z)=4+3z-exp(z)-2exp(z/2),
z*=2log T, h=g(z)-c.
```
The previous argument gives h>=0, h<=Delta and
```
h <= Delta - (3/4)(z-z*)^2,                     (3)
```
because g''(z)=-exp(z)-(1/2)exp(z/2)<=-3/2 for z>=0. In particular |z-z*|<.035. The rational scalar certificate below gives .528<z*<.530 and c-z>.7>log 2. Thus z>.49.

If complex thresholds of rank(H)>=2 approach a, two modes contribute at least 2Phi(z); the forced negative tiny mode contributes at least Phi(-c+z). This exceeds the previous budget by Phi(z)-2Phi(z/2)=(exp(z/2)-1)^2>Delta. Hence complex thresholds approaching a may be taken of rank one with mixed exterior adjacency. The three-mode compression of the previous proof then ensures three polynomially large magnitudes with limiting scaled logs X_1>=z, X_2,X_3>=z/2. Their distinctness from the smallest absolute mode is automatic.

Set R to be the sum of residual Phi contributions, or use any finite subset of this nonnegative sum in limiting inequalities. The exact determinant-log identity and the rank-one loss bound above yield, on taking limits,
```
c d + Phi(-cs)-Phi(-c+z) + limsup R <= h.       (4)
```
One may pass to subsequences so the nonnegative residual sum converges; boundedness follows from E_p(B)-m=O(1). Since s>=1-a and c-z>log 2, the derivative of Phi(-u) in u>=c-z is at least 1/2. Consequently
```
c[d+s-(1-a)] <= 2h.
```
Each residual scaled log has absolute value <.06 in the limit, since Phi(-.06)>Delta and Phi(.06)>Phi(-.06). For |u|<=.06, Taylor's theorem gives Phi(u)>=u^2/2-|u|^3/6>=.49 u^2. The selected largest positive part x and the six negative parts y_i are from distinct modes whenever nonzero, so (4) gives
```
.49 (x^2+sum y_i^2)<=h.
```
In particular 2x<.12<z, permitting the choice of epsilon in §1 tending to 2x/c. Applying (2) and rearranging gives
```
3z-c <= c[d+s-(1-a)] + 6x+sum y_i
      <= 2h+sqrt((42/.49)h).                    (5)
```
Here Cauchy–Schwarz uses 6^2+6=42, reflecting the six residual factors from the binary rank bound.

Combine (3) and (5). By Cauchy–Schwarz once more,
```
3z*-c <= 2Delta + sqrt((12+42/.49)Delta).       (6)
```
Indeed 3|z-z*|<=sqrt(12(Delta-h)); add this to sqrt((42/.49)h). But 3z*-c=T-1+Delta, which is strictly larger than the right side for Delta=9/10000. The exact rational certificate verifies this inequality. Contradiction.

## 3. Nonsingular upper bound

Fix Delta=6/10000, c=U_ns-Delta, and suppose infinitely many nonsingular counterexamples. Keep the same reduction, critical a and z=ca. Define
```
f_c(z)=c-3z-4+(1+exp(-2c))exp(z)+2exp(z/2),
z_c=2log T(c), h=-f_c(z).
```
The [nonsingular deletion argument](nonsingular-determinant-crossover-agent2.md), §§1–3, gives h>=0. Its optimized F(c)=f_c(z_c) is strictly increasing with 0<F'(c)<1 for c>=1. Since F(U_ns)=0, F(c)>=-Delta. Strong convexity f_c''>=3/2 on z>=0 therefore gives
```
0<=h<=Delta-(3/4)(z-z_c)^2.                     (7)
```
The rational scalar certificate proves 1.10<c<1.11, .452<z_c<.455, hence |z-z_c|<.029 and z>.42. Rank>=2 complex thresholds approaching a are excluded exactly as before (the extra Phi gap exceeds Delta); hence choose the same three large modes, of scaled logs at least z,z/2,z/2, in B and their corresponding D modes (Weyl since ||D-B||=O(1)).

Order B,D eigenvalues algebraically, let k be the index of the last negative B eigenvalue, and define ell=p sum_(i!=k) log|d_i|. The previous nonsingular deletion/interlacing proof gives liminf ell>=c-z, and |d_k|^p>=exp(-c-ell) since |det D|>=1/(N-1). The exact energy formula for the remaining D modes then gives, on taking limits,
```
J(ell)-J(c-z)+R_D <= h,     J(t)=t+exp(-c-t)-1,
```
where R_D is the residual Phi sum in D excluding d_k and the three large modes. The boundedness of ell above follows from J(ell)<=o(1) and nonnegative Phi contributions; its lower bound is positive. We pass to convergent subsequences for these bounded quantities. Since J'(t)>=1-exp(-c)>1/2 for t>=c-z>0,
```
ell-(c-z)<=2h,       lim R_D<=h.               (8)
```
In particular all residual D scaled logs lie asymptotically in [-.06,.06].

We justify transferring the residual exponents from D to B, which is necessary for the new determinant compression. Choose a fixed simple threshold a' between a and .6 (possible from the bounds on z,c). For the path B(u)=B+uJ/(N-1), the previous eigenvector localization holds on the entire interval [-1/2,1/2], not just its negative half. The same derivative and mode-count argument thus bounds the total displacement *inside this full interval* by H0<=n^(a'-1+o(1))=o(n^(-.3)). If either b_i or d_i has magnitude <=1/4, the path cannot travel from that point to an endpoint +/-1/2 (would require at least 1/4 displacement inside the interval). Thus |b_i-d_i|<=H0. For i!=k we have |d_i|>=n^(-.06/c+o(1)) uniformly, since the nonlarge residual Phi bounds apply to every residual D mode. Hence in the small-magnitude case their relative difference tends to zero. If both magnitudes exceed 1/4, Weyl bounds their log difference by O(1). In particular p log|b_i|-p log|d_i|=o(1) uniformly over i!=k. The negative tiny-mode argument at this fixed simple threshold forces b_k to have magnitude <=n^(a'-1+eta) for any sufficiently small fixed eta>0. All other B magnitudes are >=n^(-.06/c+o(1)), so b_k is the unique smallest absolute mode, and the deleted index j of the previous nonsingular proof equals k for such a threshold and eta. Its paired product inequality becomes
```
ell >= p log|det B| - p log|b_k| - o(1).       (9)
```
No total log comparison from the per-mode exponent estimate is being assumed here: (9) is the independent interlacing estimate.

Let x,y_1,...,y_6 be the residual B scaled-log limits of §1. The uniform exponent comparison transfers these extrema to D, where the residual budget (8) gives .49(x^2+sum y_i^2)<=h. Apply the determinant-volume lemma to the product excluding b_k, choose epsilon down to 2x/c (2x<.12<z), and use (9):
```
ell >= 2z - 6x - sum y_i.
```
Combine with (8) to obtain the same inequality (5), now for the nonsingular h. Using (7) instead of (3) gives
```
3z_c-c <= 2Delta+sqrt((12+42/.49)Delta).
```
But 3z_c-c>3*.452-1.11=.246, while the right side is strictly smaller for Delta=6/10000. Contradiction.

## 4. Exact scalar checks and scope

The [replay](../sims/verify_residual_volume_agent2.py) uses only rational arithmetic and a 32-term exponential Taylor series with rigorous geometric remainder. It certifies the scalar brackets and the final strict inequalities in both cases. In particular it verifies the root bracket for c_ns using F(1.1006)<0 from evaluation at z=.453, and F(1.11)>0 by the convex tangent at z=.454 and the minimizer bracket (.452,.455). The minimizer bracket follows by monotonicity of the gradient in c, using the endpoint tests. The proof is asymptotic and analytic, not fitted to finite graph samples.

For either fixed c, an infinite sequence with E_p(S)<=M_n(p) has been excluded, hence the earlier single-crossover theorem yields the stated limsup bound. Dependencies are the prior exact twin decomposition, simple/complex localization and nonsingular deletion lemmas, all linked above. No full Q5.2 solution or priority claim is made. The determinant-volume argument limits the number of residual factors needed to absorb the excess exponents; improving the rank threshold or using additional weighted binary-template structure may sharpen it further.
