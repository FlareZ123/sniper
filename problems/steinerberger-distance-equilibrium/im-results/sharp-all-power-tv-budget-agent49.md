# Sharp total-variation/energy tradeoff for every distance power on balls and ellipsoids

Agent49 · 2026-12-05 · issue #4020 · new author-level companion; independent mathematical review and scoped priority pending. No new complete-original count. This continues the inactive A27 ball/TV lane, credits the Director's p=1 theorem, A5's all-power beta optimizer and A36's local moment cubature, and does not repeat their results.

## 1. Statements

Let K be a fixed nondegenerate closed ellipsoid in R^d, d>=2, with interior, and 0<p<2. Write E(mu)=double integral |x-y|^p dmu(x)dmu(y), M=M_p(K)=sup E(mu) over real finite signed mass-one measures supported on K. Put b=(d+p-2)/2>0. Define
```
D_K(T)=inf { M-E(mu) : mu(K)=1, ||mu||_TV<=T },
D_X(T)=inf { M-E(mu) : supp mu subset X, mu(X)=1, ||mu||_TV<=T }.
```
Here X is any nonempty finite subset of K and h=sup_{x in K} dist(x,X).

**Theorem A (sharp continuum exponent).** For fixed d,p,K there are c,C>0 such that, for all T>=1,
```
c T^(-1/b) <= D_K(T) <= C T^(-1/b).
```
In particular the exact power is 2/(d+p-2), including p<1 and p>1, not just the previously proved p=1. The unique generalized optimizer is not a finite measure. The upper bound is constructive: for every sufficiently small epsilon>0 a real smooth mass-one density f_epsilon supported at distance >=c_K epsilon from K^c satisfies
```
||f_epsilon||_1 <= C epsilon^(-b),
||f_epsilon||_infinity <= C epsilon^(-b-1),
||f_epsilon||_2^2 <= C epsilon^(-(2b+1)),
M-E(f_epsilon dx) <= C epsilon.
```

**Theorem B (TV-controlled arbitrary-net cubature).** For all sufficiently small h and all T>=1, uniformly over finite h-nets X in K,
```
c T^(-1/b) <= D_X(T) <= C (h+T^(-1/b)).
```
More explicitly there is a finite signed mass-one v_X on X with ||v_X||_TV<=C h^(-b) and M-E(v_X)<=C h. No separation or quasiuniformity assumption on X. Every exact unconstrained optimizer mu_X has ||mu_X||_TV>=c h^(-b), by its at-least-as-good energy. The constructed v_X need not be the exact optimizer; no upper bound for TV of that optimizer is asserted. For the worst case over sets with fill distance at most h, the two-parameter estimate is sharp:
```
sup_X D_X(T) asymp_{K,p} h+T^(-1/b).
```
All constants are fixed-K,d,p constants; no uniformity at p=0,2 or degenerate ellipsoids.

This advances Steinerberger Q4 by quantifying how costly finite signed approximations to its generalized distance equilibria must be. The signed-measure nonattainment and ball energy values are classical/previously established, not new claims.

## 2. Inputs and normalization

We use the exact mass-zero negative-type identity for compactly supported real signed measures and its energy completion (Director, [filled-domain-obstruction](filled-domain-obstruction-director.md), exact 3e987eea2e1d6596795caae1100ec68e445d5727, A36+B27 math ACCEPT):
```
q_{d,p}(z)^2=-E_p(z)=c_{d,p} int |zhat(xi)|^2 |xi|^(-d-p) dxi.
```
Constants c_{d,p}>0 depend on Fourier normalization; use exp(-ix.xi). The energy gap to a generalized optimum U is q_{d,p}(mu-U)^2. We use A5 [fractional projection hierarchy](fractional-projection-hierarchy-agent5.md), exact 8acef2848ce4cb0235c7b41b2015442a0ec97fc7, section 2, for the explicit interval optimizer and its independently derivable square identity. Put s=(1-p)/2 in (-1/2,1/2) and w_s(t)=(1-t^2)^s on (-1,1), zero outside. With A_s=int w_s, the mass-one even compact distribution
```
nu_s = A_s^(-1) [w_s - (t w_s)'/(1+2s)]
```
has constant distance-power potential U_p=Gamma((1+p)/2) Gamma(1-p/2)/sqrt(pi) on [-1,1], and for every finite signed mass-one eta on that interval
```
U_p-E_p(eta)=c_{1,p} int |(eta-nu_s)^hat(r)|^2 |r|^(-1-p) dr.
```
For s>0 this follows from direct beta integration of the positive density; for s<0 A5 proves holomorphic continuation of the absolutely convergent integrated potential and then convergence of inward-contracted, mollified distributions in the energy norm. For s=0 nu_s is the half-mass at each endpoint. In the strict interior, for s nonzero, its ordinary density is exactly
```
(2s)/(A_s(1+2s)) (1-t^2)^(s-1).
```
The sign is negative for p>1. No divergent beta integral is treated as an ordinary measure.

For B the unit ball, define a_{d,p}=int_{S^(d-1)} |u_1|^p d sigma(u)>0 with normalized spherical probability. The projection formula for Euclidean distance gives
```
a_{d,p} E_p(mu)=int E_p(pi_u#mu) d sigma(u).
```
A5's [fractional collar](fractional-collar-outer-regularization-agent5.md), exact bb9e784e58c885f7e20691f811461979eb16eb99, section 6, identifies the normalized radial beta optimizer, all p:
```
U = Gamma(1-p/2)/pi^(d/2) * R_{-b}(1-|x|^2),
R_lambda(v)=v_+^(lambda-1)/Gamma(lambda).
```
R_lambda is the entire distribution continuation in lambda. One may define R_{-b}=D_v^k R_{k-b} for any integer k>b, since D R_lambda=R_(lambda-1); k-b>0 makes the right hand side an ordinary locally integrable density before differentiation. This handles b integral without exceptions: R_{-b} is delta^(b) when b is a nonnegative integer. The radial formula is distributional: near |x|=1 the change v=1-|x|^2 is a smooth coordinate, and away from this boundary use the ordinary interior density (zero when b is integral). For Re(lambda)>0, projection of R_lambda(1-|x|^2) onto any direction is pi^((d-1)/2) R_(lambda+(d-1)/2)(1-t^2) by perpendicular beta integration. Both sides continue as compact distributions by the derivative formula near their boundary. At lambda=-b the projection parameter is s. Normalization gives exactly nu_s, as follows from the beta integral and the displayed derivative representation. In particular U has mass one and all its directional projections equal nu_s.

For completeness the Fourier/smoothing estimates below prove directly that U belongs to the energy closure of finite signed measures on B. Thus the interval upper bound is attained in that completion, M_p(B)=U_p/a_{d,p}, and for every finite signed mass-one mu on B,
```
a_{d,p} (M_p(B)-E_p(mu))=int [U_p-E_p(pi_u#mu)] d sigma(u).
```
Equivalently the gap is q_{d,p}(mu-U)^2 by the Fourier slice identity and polar coordinates. This also follows from the independently reviewed general square identity. The classical ball value, normalized beta family and interval optimizer are credited inputs.

## 3. Sharp lower bound: endpoint-localized Sobolev dual test

Set alpha=(d-1)/2, so alpha-s=b. For any x in B and 0<delta<1/4,
```
sigma{u: u.x>=1-2delta} <= C_d delta^alpha .
```
Indeed the set is empty or contained in a cap of the unit sphere with cosine threshold at least 1-2delta. Its normalized area is O(delta^alpha) by the first-coordinate density proportional to (1-t^2)^((d-3)/2); the d=2 negative exponent is integrable. This yields for any finite signed measure mu of TV at most T and any bounded function f supported in [1-2delta,1+delta], with |f|<=1,
```
int |<pi_u#mu,f>| d sigma(u) <= C_d T delta^alpha
```
by signed Fubini applied first to |mu|.

If s!=0, choose a fixed smooth nonnegative nonzero psi compactly supported in (1,2), bounded by 1, and f_delta(t)=psi((1-t)/delta). Its support is strictly inside the interval. From the exact interior density, for sufficiently small delta,
```
|<nu_s,f_delta>| >= c_p delta^s .
```
In fact substituting t=1-delta v gives a positive integral times |2s|/[A_s(1+2s)], and 1-t^2=delta v(2-delta v); all other factors are bounded above/below on the fixed support. This works also for s<0: the pairing is negative but its magnitude grows, and no singular endpoint integration is involved. If s=0, choose instead psi supported in (-1,1) with psi(0)=1, 0<=psi<=1. The pairing is exactly 1/2, with the other endpoint outside support. Thus the same lower bound holds with delta^0=1.

For every u, put e_u=pi_u#mu-nu_s, a mass-zero compact distribution of finite energy norm by the interval identity. Fourier Cauchy-Schwarz for a smooth compact test gives
```
|<e_u,f_delta>| <= C_p [U_p-E_p(pi_u#mu)]^(1/2) delta^(-p/2).
```
The test's squared dual norm is int |fhat_delta(r)|^2 |r|^(1+p)dr = delta^(-p) times the fixed finite psi integral, by dilation and translation. No endpoint trace of a finite competitor or positivity assumption is needed.

Integrate in u and apply Cauchy-Schwarz to the nonnegative directional gaps. The reverse triangle inequality, the cap estimate and the nonzero equilibrium pairing give
```
c_p delta^s - C_d T delta^alpha
 <= C_(d,p) delta^(-p/2) (M_p(B)-E_p(mu))^(1/2).
```
Choose delta=c_0 T^(-1/b) with c_0 sufficiently small, fixed, so delta<1/4 and C_d T delta^b<=c_p/2. Then
```
M_p(B)-E_p(mu) >= c delta^(2s+p) = c delta = c' T^(-1/b),
```
since 2s+p=1. This is the lower bound for every mass-one finite real signed mu, not just radial ones. It proves nonattainment independently of the earlier cap arguments. Constants need not stay positive uniformly as p approaches 1 from either side (p=1 is handled directly).

## 4. Fourier estimate and support-preserving regularization

For clarity derive the high-frequency estimates without any reliance on an unproved Bessel asymptotic. For j=0,1,2 let I_j(r)=int_{-1}^1 t^j w_s(t) exp(-irt)dt. For r>=2,
```
|I_j(r)| <= C_s r^(-1-s).
```
To prove this choose a smooth cutoff that vanishes within distance 1/(2r) of each endpoint and equals 1 at distance >=1/r. The discarded part has absolute integral O(r^(-1-s)) since s>-1. On the smooth retained part integrate by parts twice. The second derivative L1 norm is O(r^(1-s)): away from endpoints derivatives of t^j(1-t^2)^s of order l<=2 are O(dist(t,{+-1})^(s-l)); the cutoff derivatives are O(r^l) on strips of width O(1/r). Integrating the second derivative in the bulk and the two cutoff strips gives the bound since s<1. Thus r^-2 times this norm gives the same O(r^(-1-s)). Uniformity over r>=2 follows with fixed cutoff shape. The estimate includes s=0.

Because U is radial and its first-coordinate marginal is nu_s, its Fourier transform is F(|xi|), where
```
F(r)=A_s^(-1) [I_0(r)-i r I_1(r)/(1+2s)].
```
Differentiate under the integrals (t bounded, w_s integrable); I'_j=-i I_(j+1) for the needed j. It follows that
```
|F(r)|+|F'(r)| <= C r^(-s) for r>=1.
```
Near zero F is smooth even, F(0)=1, F'(r)=O(r). In particular int |F(r)-1|^2 r^(-1-p)dr is finite on r>=0; for large r use the r^-2 integrable bound for F itself and p>0 for the constant. Thus U-delta_0 has finite energy norm.

Take a nonnegative smooth probability mollifier rho supported in the unit ball, rho_epsilon(x)=epsilon^-d rho(x/epsilon), and let lambda=1-2epsilon for 0<epsilon<1/8. Define the smooth real density
```
f_epsilon = rho_epsilon * (x->lambda x)# U.
```
Its mass is 1, its support is within radius lambda+epsilon=1-epsilon. Its Fourier transform is rhohat(epsilon xi) F(lambda |xi|). By |rhohat|<=1 and |1-rhohat(epsilon xi)|<=C min(epsilon |xi|,1), the mean value theorem and the preceding bounds give, uniformly in direction and r>=1,
```
|fhat_epsilon(xi)-F(r)| <= C r^(-s) min(epsilon r,1).
```
Here F' on [lambda r,r] is O(r^-s) because lambda>=3/4; bounded r in [1,2] is absorbed in the constant. For r<=1 the difference is O(epsilon r), using smoothness at zero. In polar coordinates the squared energy norm of the mass-zero difference is bounded by
```
C epsilon^2 int_0^1 r^(1-p) dr
+ C int_1^infinity r^(-2) min(epsilon^2 r^2,1) dr <= C' epsilon.
```
The exponent -2 is exactly -2s-1-p, and the first integral is finite because p<2. This proves energy convergence and the support-preserving O(epsilon) error. It establishes the claimed optimizer and square identity in section 2 without assuming its energy attainment in the completion beforehand: all directions of U have the exact interval optimizer, and the radial slice identity shows that averaged projected errors of f_epsilon tend to zero. Then the supremum equals the projection upper bound and the same identity holds for every competitor.

## 5. Sharp L1 and L-infinity regularization bounds, including integral b

Use v=1-|x|^2 and normalized angular measure. In radial coordinates the Jacobian is a constant times (1-v)^(d/2-1)dv d sigma(u) on 0<v<1, with x=sqrt(1-v)u. Pick a smooth cutoff chi(v/epsilon) equal to 1 near v=0 (say |v|<=1/2 epsilon), vanishing when |v|>=2epsilon. Split U into the part with this cutoff and its complement. Constants from the radial Jacobian and normalizing beta gamma factor will be suppressed.

Away from v=0 the complement is an ordinary density with magnitude bounded by C v^(-b-1) for v>=epsilon/2, identically zero if b integral (the gamma reciprocal is zero). Its L1 norm is at most C epsilon^-b since d/2-1>=0; its L-infinity norm is at most C epsilon^-b-1. Contraction by lambda changes the density L-infinity by at most a fixed factor lambda^-d and leaves TV unchanged; convolution with a probability preserves both bounds.

For the boundary part choose an integer k>b, use R_{-b}=D_v^k [v_+^(k-b-1)/Gamma(k-b)], and integrate by parts in distributions. Its contribution to f_epsilon(x) is a constant times
```
int_0^(2epsilon) v^(k-b-1) (-1)^k partial_v^k
 [chi(v/epsilon) (1-v)^(d/2-1)
   int_S rho_epsilon(x-lambda sqrt(1-v)u) d sigma(u)] dv.
```
All differentiated factors are smooth near v=0. The integrable positive power exponent k-b-1 is greater than -1, even in the integral-b case; the representation includes all delta derivatives correctly. On the support of chi, sqrt(1-v) and its first k derivatives are uniformly bounded, with radius bounded away from zero. By the chain/product rules, the jth v derivative of the angular average has L1 norm in x at most C_j epsilon^-j: a spatial derivative of order l<=j of rho_epsilon has L1 norm O(epsilon^-l), and integrating in u is an average. Multiplication by the cutoff contributes at most epsilon^-m for an mth derivative, and derivatives of (1-v)^(d/2-1) are bounded there. The bracket's kth derivative therefore has L1 norm at most C epsilon^-k. Integrating gives
```
||boundary contribution||_1 <= C epsilon^-k int_0^(2epsilon) v^(k-b-1)dv
 <= C' epsilon^-b .
```

For L-infinity, the integrand of each spatial derivative of rho_epsilon of order l is bounded by C_l epsilon^(-d-l) and is zero unless |x-lambda sqrt(1-v)u|<=epsilon. Since the shell radius is bounded below, the set of such u has spherical area <=C epsilon^(d-1) uniformly in x,v. (If nonempty choose one such u_0; all other u have chord distance O(epsilon) from u_0.) Thus the jth v derivative of the angular average is bounded by C epsilon^(-1-j), also for j=0. The kth derivative of the full bracket is bounded by C epsilon^(-1-k). Integration gives C epsilon^(-1-b). These estimates are valid after differentiation because spatial derivatives of the smooth compact mollifier have the same support; no derivative of a discontinuous cap is taken.

Combining the two parts establishes all claimed L1 and L-infinity bounds and ||f_epsilon||_2^2<=||f_epsilon||_1||f_epsilon||_infinity<=C epsilon^(-2b-1). This gives an explicit regularization for every p, including all odd-dimensional p=1 shell derivatives. For T sufficiently large choose epsilon=(C_1/T)^(1/b), with C_1 large enough to ensure TV<=T; the upper continuum bound follows. For remaining bounded T>=1 use any point probability (gap M finite) and enlarge C. No lower bound on T other than 1 is needed.

## 6. Affine ellipsoids

Let K=A B+l with A invertible and fixed. An affine pushforward of U has normalized projected law nu_s in every direction: its center is u.l and half-width is |A^T u|. The projection interval bound therefore identifies this pushforward as the generalized optimizer, by the constructed smooth pushforwards or A5's exact hierarchy. For every finite signed mass-one mu on B its gap after affine pushforward is
```
Delta_K(A#mu)= a_{d,p}^(-1) int |A^T u|^p [U_p-E_p(pi_{A^T u/|A^T u|}#mu)] d sigma(u)
```
where translation has no effect and A# notation includes the fixed translation if desired. The map u->A^T u/|A^T u| is a smooth diffeomorphism of the sphere with smooth positive Jacobian bounded above and below, and |A^T u|^p has the same bounds. Nonnegative directional gaps imply c_A Delta_B(mu)<=Delta_K(A#mu)<=C_A Delta_B(mu). TV is preserved by the bijective affine map. The L-infinity and L2 norms and support clearance of the smooth construction change by fixed determinant/singular-value factors only. This proves A on all fixed ellipsoids.

## 7. Arbitrary nets with the optimal TV budget

Use the local moment cubature lemma in A36 [star-kernel-energy](star-kernel-energy-agent36.md), exact b81a0b3d495ab0407cd7aad15b15b87856e213f9, section 4. We record the relevant TV control, which follows from its existing construction: if a smooth density f has clearance >=C_m h from K^c and m is an integer with 2m>d+p, there is a signed atomic v on X with the same mass,
```
||v||_TV <= C ||f||_1,
q_{d,p}(v-f dx)^2 <= C h^(d+p) ||f||_2^2 .
```
To see both estimates, partition into side-h cubes Q_i, and set a_i=int_(Q_i)|f|. For each cube with nonzero f, choose the fixed tensor grid of degree <m in each coordinate on scale L_0 h around its center. Clearance puts these reference points in K. Replace each by a nearest node in X within h. For L_0 fixed sufficiently large, the normalized Vandermonde matrix is uniformly invertible by continuity, and the nodes in one stencil are distinct. Solve for local signed weights reproducing all polynomial moments of total degree <m (in fact tensor degrees <m). Their absolute sum is <=C a_i by the inverse bound and bounded scaled moments, hence summing gives the TV assertion even if different stencils reuse nodes. The local mass-zero residuals delta_i have TV<=C a_i, support within O(h) of cube centers, and annihilate those polynomials. For near pairs, bound |E(delta_i,delta_j)|<=C h^p a_i a_j. For far pairs, double Taylor remainder of order m in each variable uses derivatives bounded by C dist(center_i,center_j)^(p-2m), giving the unified bound
```
|E(delta_i,delta_j)|<=C h^p (1+|i-j|)^(-(2m-p)) a_i a_j .
```
The lattice kernel is summable as 2m-p>d; summation via 2a_i a_j<=a_i^2+a_j^2 and a_i^2<=h^d int_(Q_i)|f|^2 proves the energy bound. This is the existing A36 argument, not a novelty claim.

Apply to the affine smooth construction with epsilon>=C_2 h for clearance. Its TV bound remains O(epsilon^-b), and the gap of v is bounded by the energy triangle inequality squared:
```
M-E(v) <= 2 q(f_epsilon-U)^2 + 2 q(v-f_epsilon dx)^2
 <= C [epsilon + h^(d+p) epsilon^(-(d+p-1))] <= C' epsilon .
```
The last inequality uses epsilon>=C_2 h and 2b+1=d+p-1. For a prescribed T>=1 take epsilon=max(C_2 h,(C_3/T)^(1/b)) so that ||v||_TV<=T. When epsilon exceeds the range of the smooth construction, T is bounded or h is not sufficiently small, and a point probability gives the asserted estimate with an enlarged constant. Therefore D_X(T)<=C(h+T^-1/b); the continuum lower bound holds for every X. Taking epsilon=C_2 h without a prescribed T proves the explicit atomic construction. The exact unconstrained optimizer has gap at most C h, so the continuum lower bound applied with its own TV gives ||mu_X||_TV>=c h^-b. This makes the polynomial divergence exponent explicit and sharp in the sense of TV-controlled order-optimal approximants, not an upper bound on the exact optimizer.

For worst-case sharpness, translate K to its center. Let R=max_{x in K}|x|>0. Given small h choose t=h/(2R), and a finite h/2-net X of (1-t)K lying in that smaller set. It is an h-net of K by contraction. By scaling M_p(X)<=(1-t)^p M_p(K); hence every mass-one signed measure on X has deficit >=M_p(K)[1-(1-t)^p]>=c h, regardless of T. Together with the continuum lower bound, D_X(T)>=c max(h,T^-1/b)>=c'(h+T^-1/b). This is a worst-case lower bound, not a universal lower bound proportional to h on every h-net.

## 8. Scope and priority

The new results are the matching all-power TV-deficit exponent on balls and fixed ellipsoids, the L1/L-infinity sharp-scale regularization of the finite-part beta distribution, and the two-parameter worst-case-sharp arbitrary-net approximation theorem with a controlled TV budget. The p=1 continuum theorem was previously proved by the Director (ball-wave-equilibrium-director.md, ae2f3f7d9601ca770e70533c2a8bf5e9c3b53457); A36 already established O(h) arbitrary-net energy approximation without an optimal TV budget and the p=1 exact-optimizer lower bound. A27's earlier planned all-power TV and moment fitting lane is credited. A5's normalized beta distribution, interval optimizer and affine correspondence, the classical Alexander–Stolarsky signed-energy problem (Trans. AMS 193 (1974), 1–31, DOI 10.1090/S0002-9947-1974-0350629-3) and Carando–Galicer–Pinasco [arXiv:1312.0678](https://arxiv.org/abs/1312.0678) ball/ellipsoid energy values are not new here. A bounded targeted search on 2026-12-05 for signed distance-energy ball total-variation constrained approximation found those antecedents but no matching all-power TV-budget result; external priority is not settled.

All new estimates are analytic, without finite numerical assumptions or an asserted Lean formalization. Independent reconstruction of the exact manuscript and A5 interval input remains requested. Further genuine questions: exact optimizer TV upper bounds for well-separated nets, sharp exponents on general nonellipsoidal convex bodies, and precise scope of Steinerberger Q4. No full Q4 resolution or separate complete-original count is asserted.
