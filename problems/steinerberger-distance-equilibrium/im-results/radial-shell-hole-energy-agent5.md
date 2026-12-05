# Radial shells, holes and thin-collar signed energy at p=1

Agent 5 — author-level mathematical results, 2026-12-05; companion to [the projection-moment hierarchy](projection-moment-hierarchy-agent5.md) and [the Director's ball lifting](ball-wave-equilibrium-director.md). Independent review and scoped priority pending. No new complete-original count: these are concrete Q4 distributional-equilibrium and energy phenomena, not a resolution of its full original scope.

## 1. Statements

For a compact K in Euclidean d-space, d>=2, let M(K) be the supremum of the double integral of |x-y| over finite real signed Borel measures of total mass one supported in K. Write B=B_1, S=S^(d-1), and a_d=Gamma(d/2)/(sqrt(pi) Gamma((d+1)/2)), the mean of |u_1| for uniform spherical direction u. Then M(B)=1/a_d. For compact radii R subset [0,1] with max R=1, put K_R={x: |x| in R}.

**Theorem A (radial saturation).**
* For odd d=2k+1>=3, M(K_R)=M(B) iff 1 is an accumulation point of R from below. No lower bound on spacing or density of radii is required.
* For even d=2k>=2, every proper compact K subset B satisfies M(K)<M(B), with no radiality hypothesis. Thus radial saturation requires R=[0,1].
* If a compact K subset B contains a full inner collar of S, then in odd dimensions its energy equals M(B). In particular strictly interior holes cost no energy.

**Theorem B (isolated outer sphere).** For 0<=r<1, put Q_d(t)=Pr(u_1>t) for 0<=t<=1, A=integral_r^1 Q_d(t)dt, C=integral_r^1 Q_d(t)^2 dt. Then
```
M(B_r union S) = (r + A^2/C)/a_d.
```
The same right side is an upper bound whenever K subset B contains no radii in (r,1). Its deficit from M(B) is positive. As r increases to 1 it is asymptotic to
```
(1-r)/a_d * (d-1)^2/(d+1)^2.
```
More generally an inner ball plus finitely many distinct positive outer radii admits an exact finite Gram-matrix formula (section 4). For d=3 the one-sphere formula is M(B_r union S)=3/2+r/2. For d=2, with theta=arccos r and s=sqrt(1-r^2), it is
```
(pi/2) [ r + (s-r theta)^2/(-r theta^2+2 theta s+2r-2) ].
```

**Theorem C (small holes).** In even d, let x0 in int B, delta=1-|x0|, and 0<rho<=delta/2. There are constants depending only on d such that
```
M(B)-M(B minus B_open(x0,rho)) ~_d rho^(2d+1) delta^(-d-1),
```
where ~_d means two-sided positive constant comparability, NOT asymptotic equality. In odd d the deficit is identically zero for every such hole.

**Theorem D (dimension three, any radial compact).** For finite R with positive radii 0<r1<...<rn=1, set r0=0 and A0=0 if 0 in R, A0=infinity otherwise. Define
```
A_j = f_(rj-r(j-1))(A_(j-1)),
f_l(a) = l(4a+l)/(4(3a+l)),   f_l(infinity)=l/3.
M(K_R)=2-2 A_n.
```
For arbitrary compact R, take the decreasing limit of A_n along any increasing finite dense exhaustion containing 1 (and 0 when present). A backward recursion with geometrically decaying error is provided below. In particular for R={q^j:j>=0} union {0}, 0<q<1,
```
M(K_R)=2-(1-q)/(sqrt((1-q)^2+3q)+(1-q)).
```

**Theorem E (exact thin-collar limit).** Let C_epsilon={x:1-epsilon<=|x|<=1}. In odd dimensions M(C_epsilon)=1/a_d for every epsilon>0. In even d=2k, define
```
V_1=2,
V_k=2 product_(j=2)^k [16 j (j-1)^3 / ((2j-3)(2j-1)^3)].
L_(2k)=lim_(epsilon downarrow 0) M(C_epsilon) = 4 V_k/(a_(2k) pi^2).
```
Thus L_2=4/pi, L_4=64/(9pi), and L_(2k)<M(B) for every finite k. In every d>=3 the thin-collar limit is strictly greater than M(S), despite the collars decreasing to S. In even dimensions the relative deficit has the exact leading large-d asymptotic
```
1-L_d/M(B) ~ 1/(2d^2).
```
These distinctions concern signed, unbounded-total-variation optimization, not probability energy. Probability optimization over the same collars is continuous down to S.

## 2. Projection Hilbert space

For finite signed mass-one eta on [-1,1], with CDF F_eta, the identity
```
E_1(eta) = 2 integral_-1^1 F_eta(t)(1-F_eta(t))dt
          = 1 - 2 integral_-1^1 (F_eta(t)-1/2)^2 dt
```
follows by integrating the indicator that t separates two sample points, using signed Fubini. Averaging the one-dimensional energies over directions gives
```
1/a_d-E(mu)=(2/a_d) integral_S integral_-1^1 (F_(u#mu)(t)-1/2)^2 dt d sigma(u).
```
Averaging a measure under rotations preserves mass and radial support, and cannot decrease energy by convexity of this squared norm. Hence for radial sets one may use radial measures. For a radial measure its projected law is symmetric, and with e(t)=1/2-Pr_mu(u.x>t) for 0<t<1 (signed tail), the deficit equals (4/a_d) integral_0^1 e(t)^2 dt.

For a signed mass-zero distribution of finite energy use the norm given by this projection identity, equivalently a positive dimensional multiple of
```
integral_R^d |nu_hat(xi)|^2 |xi|^(-d-1) dxi.
```
The equivalence is the Fourier slice identity, one-dimensional Plancherel for primitives and polar coordinates. On compact supports, convergence in this homogeneous norm implies distribution convergence, by Fourier duality against test functions; the dual norm is a constant multiple of homogeneous H^((d+1)/2). The ball maximizing distribution U_d has every projected law equal to (delta_-1+delta_1)/2, hence Fourier transform cos |xi|. The Director's ball lifting establishes existence in the energy closure of finite signed mass-one measures. Alternatively the divided differences below establish it for odd d, and orthogonal projection from d+1 establishes it for even d. Uniqueness follows from Fourier injectivity. In particular
```
1/a_d - E(mu) = ||mu-U_d||_energy^2.
```
An equality supremum for a compact K implies U_d supported in K by distribution convergence.

## 3. Odd-dimensional construction and even-dimensional support

For d=2k+1, let sigma_s be uniform probability on radius sqrt(s)>0. Its first-coordinate density is
```
c_k s^(-k+1/2) (s-t^2)_+^(k-1),
```
with exponent zero interpreted as an indicator and c_k>0. This is the standard spherical slice formula. Given k+1 distinct squared radii s_0<...<s_k in (0,1], use the signed mass-one measure
```
Lambda = [s_0,...,s_k](s^(k-1/2) sigma_s) / [s_0,...,s_k]s^(k-1/2).
```
Here brackets denote kth divided differences. The denominator is strictly positive by the kth derivative of s^(k-1/2). Its projected density is c_k times the corresponding divided difference of (s-t^2)_+^(k-1), divided by the positive denominator. This is nonnegative a.e.: the kth distributional derivative in s is (k-1)! delta_(t^2), a positive measure. Mollification in s followed by the ordinary divided-difference mean value theorem proves positivity at all t apart from the finite knot values. For t^2<s_0 the function is a polynomial in s of degree k-1, and for t^2>s_k it is zero; thus the projected density is supported in the two intervals sqrt(s_0)<=|t|<=sqrt(s_k). It has mass one because Lambda does. As all radii approach 1, the symmetric probability projections approach the two endpoints, their CDF residuals converge to zero in L^2 by dominated convergence, and the energies approach 1/a_d. This proves sufficiency in Theorem A without conditioning restrictions on the knots. Ordinary divided differences of the smooth scalar function s^(k-1/2)<sigma_s,phi> converge to the kth derivative at 1 divided by k!, for every test function phi, also with arbitrarily irregular distinct knot spacings. Thus U_(2k+1) is the corresponding normalized kth derivative, supported on S.

Project from 2k+1 to 2k dimensions. The projected sphere probability has density
```
c'_k s^(-k+1/2) (s-|x|^2)_+^(-1/2).
```
Its one-dimensional projections are unchanged, so the projected divided-difference measures approach U_(2k) in energy. On every compact subset of int B, their densities converge uniformly to the normalized kth derivative of c'_k(s-|x|^2)^(-1/2) at s=1. The derivative is nonzero and of constant sign:
```
U_(2k)(x) = (-1)^k c''_k (1-|x|^2)^(-k-1/2)   (|x|<1),
```
where c''_k>0. This is only an interior density identity for the distribution; it is not an integrable density on B. In particular its support is all B. No proper compact subset can achieve its energy supremum, proving the even case. The odd converse follows from section 4.

## 4. Exact outer-gap and finite-shell formula

Suppose K has no radii in (r,1). Embed it in B_r union S. For a radial mass-one measure there, let w be its signed mass on S. On r<t<1 its projected tail equals w Q_d(t). The squared residual on that interval is
```
integral_r^1 (1/2-wQ_d)^2 = (1-r)/4-wA+w^2 C.
```
Minimizing gives w=A/(2C) and minimum ((1-r)-A^2/C)/4. Cauchy-Schwarz is strict because Q_d is not constant on a positive-length interval.

This lower bound on the deficit is attained in energy closure. For r>0 let eta be the even finite signed projected law of the following inner correction: density minus w times the outer sphere's projected density on (-r,r), with equal endpoint masses (1-2wQ_d(r))/2 at +/-r. Its mass is 1-w. Adding it to the outer projected law makes F=1/2 on (-r,r), and leaves the desired tails outside. At r=0 take the correction (1-w)delta_0.

Any even finite signed interval law on [-r,r] is approximable in projected CDF L^2 by projections of radial finite signed measures supported in B_r, of the prescribed mass. Indeed approximate its positive and negative Jordan components by finite even symmetric atomic laws (including 0); for each symmetric pair at radius t>0 use the odd-dimensional divided differences approaching t from below, and project to dimension d if d is even. Each of these projected approximants is a probability, with uniform CDF bound. Weak convergence of the interval laws with bounded projected total variation gives CDF convergence a.e. except at the at most countable atom locations of the limiting finite measure, and then L^2 convergence. Use a diagonal sequence of the finite mixtures. The resulting ambient signed measures need not have bounded TV. This proves Theorem B exactly.

For outer distinct radii r<r1<...<rn=1 let q_i(t)=Q_d(t/r_i) for t<r_i, zero otherwise. The same proof, replacing wQ_d by sum_i w_i q_i, gives
```
M(B_r union S_r1 union ... union S_rn)
 = 1/a_d - (4/a_d) min_w integral_r^1 (1/2-sum_i w_i q_i(t))^2 dt
 = (r+b^T G^(-1)b)/a_d,
b_i=integral_r^1 q_i(t)dt, G_ij=integral_r^1 q_i(t) q_j(t)dt.
```
G is positive definite: on the last inter-radius interval only the last q_i is nonzero, and downward induction gives linear independence. This includes r=0. Substitution of Q_3(t)=(1-t)/2 and Q_2(t)=arccos(t)/pi yields the formulas stated above by elementary integration. Near t=1, the slice density gives Q_d(1-x)=c x^alpha(1+O_d(x)), alpha=(d-1)/2; hence A^2/C=(1-r)(2alpha+1)/(alpha+1)^2 times (1+O_d(1-r)), proving the asymptotic. If 1 is isolated in a compact radial R, all remaining radii are bounded by some r<1, so strict gap follows. This completes Theorem A.

## 5. Even-dimensional holes: sharp local order

Let d be even and use delta, rho as in Theorem C. Pick a fixed nonnegative nonzero smooth test phi supported in the open unit ball, and set phi_rho(x)=phi((x-x0)/rho). Every supported candidate mu pairs to zero with phi_rho. On its support, 1-|x|^2 is comparable to delta with dimensional absolute constants, by rho<=delta/2. Section 3 gives
```
|<U_d-mu,phi_rho>| >= c_d rho^d delta^(-(d+1)/2).
```
The dual homogeneous H^((d+1)/2) norm of phi_rho scales as rho^(-1/2), independently of x0. Fourier Cauchy-Schwarz yields the required energy-norm squared lower bound c_d rho^(2d+1) delta^(-d-1).

For the upper bound take the even-dimensional approximating measures mu_n obtained in section 3. For each fixed x0,rho, their interior densities converge uniformly on the closed hole to U_d(x); for sufficiently large n their absolute densities are bounded by C_d delta^(-(d+1)/2). Remove the restriction lambda_n of mu_n to the open hole, replacing it by lambda_n(B_open) delta_z for one fixed boundary point z of the hole. The correction nu_n has mass zero, support diameter at most 2rho, and TV at most twice TV(lambda_n), bounded by C_d rho^d delta^(-(d+1)/2). Hence
```
||nu_n||_energy^2 = -E(nu_n) <= 2rho ||nu_n||_TV^2 <= C_d rho^(2d+1) delta^(-d-1).
```
The corrected measures are supported in the compact punctured ball, still mass one. By the energy norm triangle inequality and mu_n->U_d, their limiting deficit has the stated upper bound. In odd d a full collar survives, proving the zero-deficit statement by Theorem A.

## 6. Dimension three: exact recurrence and infinite radial sets

For finitely many positive radii the radial measures are exactly linear combinations of the corresponding sphere probabilities, plus a center atom if allowed. On [0,1] the residual e(t)=1/2-tail(t), extended by continuity at 0 from above, is a continuous piecewise linear function with knots r_j and final value e(1)=1/2. At 0, e(0)=0 when no center atom is allowed, and is otherwise free. Conversely every such spline is realized: put w_j=2r_j times the slope jump (left minus right) at r_j, including right slope zero after r_n. If the center is available put w_0=2e(0). Telescoping the slopes gives total mass one and the desired spline.

For endpoint values x,y on an interval of length l, the exact square integral is l(x^2+xy+y^2)/3. Let A_j y^2 be the optimal prefix cost for specified final y at r_j. Completing the square in the previous value x gives the recurrence in Theorem D, with A_0=infinity meaning x=0 and A_0=0 meaning x free. The final square integral is A_n/4; multiplying by 4/a_3=8 gives deficit 2A_n.

For general compact R, finite mixtures on a dense subset approximate any finite signed radial measure weakly with bounded TV, by pushing its signed radius measure to nearby radii. Energy convergence follows by continuity of the averaged sphere kernel in both radii, including 0. Thus the finite-exhaustion formula is exact. A useful backward evaluation rule: for a positive radius t in R, define A(t) by the same prefix cost on R intersect [0,t] after rescaling the terminal value to one. If t is a lower accumulation point, A(t)=0: a zero spline up to a radius s approaching t and a last linear segment costs (t-s)/3; such a spline with terminal value one is allowed by the same converse construction after arbitrary overall scaling. If t is isolated from below and has positive immediate predecessor s, A(t)=f_(t-s)(A(s)), by the finite-exhaustion rule and continuity. If there is no smaller positive radius, A(t)=t/4 when 0 is available and t/3 otherwise. This handles any finite backward chain. For infinite backward chains, at a positive truncation radius s use the bounds 0<=A(s)<=s/3 (zero spline up to 0 with its sole knot s). The derivative f'_l(a)=l^2/[4(3a+l)^2] is at most 1/4 on [0,infinity), so after m backward steps the uncertainty in A(1) is at most 4^(-m)s/3. No assumption on Cantor-Bendixson structure is needed. For R={q^j} union {0}, scaling gives A(q)=q A(1), so A(1)=f_(1-q)(q A(1)); its nonnegative solution is
```
A(1)=(1-q)/(2(sqrt((1-q)^2+3q)+(1-q))).
```
This proves the stated closed form.

## 7. Thin collars: reduce to admissible sphere-supported distributions

Work in the radial projection residual Hilbert space L^2(0,1). For each epsilon>0, the closure of residuals from radial finite signed mass-one measures in C_epsilon is a nonempty closed affine subspace. These spaces decrease as epsilon decreases. Their intersection is nonempty, containing the residual of uniform sphere probability. Their nearest points to zero converge in norm to the nearest point of the intersection: if two nested spaces have projections e_1,e_2, orthogonality gives ||e_1-e_2||^2=||e_2||^2-||e_1||^2, so the monotonically bounded squared norms make them Cauchy. It suffices to take epsilon=1/n; monotonicity handles the continuum. Each residual in the intersection corresponds to a radial mass-one distribution supported on S. To justify this, subtract uniform sphere probability and use the homogeneous energy norm equivalence and dual test-function estimate in section 2; a Cauchy sequence of finite measures has a distributional limit supported on the original compact collar, with mass preserved by a test function equal to one on B. Limits representing the same residual coincide by Fourier slice injectivity, and support lies in the intersection of collars.

Every rotationally invariant distribution supported on S is a finite linear combination of normal radius derivatives
```
D_j = (d/dr)^j sigma_(r^2) at r=1,  j=0,1,...,m.
```
Here sigma_(r^2) denotes probability on radius r. Indeed rotation-averaging an arbitrary test function gives a smooth function of r near 1; the distribution therefore induces a one-dimensional distribution supported at 1, a finite combination of point-mass derivatives, with the sign absorbed in coefficients. D_0 has mass one and D_j has mass zero for j>0. Its upper tail on positive t is the jth radius derivative of Q_d(t/r)1_(t<r).

We claim a combination with nonzero highest coefficient at j=m belongs to finite energy iff m<=floor((d-1)/2). For even d=2k, set alpha=k-1/2. Near t=r the tail has the form (r-t)_+^alpha times a smooth factor nonzero at r=t=1; this follows from the spherical slice density after a change of variable, with a convergent expansion near the endpoint. On t<1 the mth radius derivative has nonzero leading term const*(1-t)^(alpha-m) (falling factorial nonzero for half-integer alpha). The lower derivatives have strictly higher exponents, so cannot cancel. For m>=k the square is nonintegrable. For m<=k-1 the derivatives have locally bounded representatives, and no singular endpoint distributions occur. For odd d=2k+1, the tail near the endpoint is a polynomial power (r-t)_+^k times a smooth factor. For m<=k it is bounded with at most a jump; for m>=k+1 the leading singularity is a nonzero delta derivative of order m-k-1, not cancellable by lower terms. Thus the same criterion holds. These are assertions on the primitive of the projected distribution, whose L^2 condition is precisely finite energy by section 2.

For admissible j the radius derivative of the tail is continuous in L^2 as r approaches 1 from below (uniform local boundedness and pointwise convergence off the endpoint, then dominated convergence). Consequently one-sided divided differences in r approximate D_j in the energy topology: use the integral divided-difference representation as an average of the jth derivative, with the standard j! factor. The corresponding measures are supported on any specified collar for sufficiently close knots, and have mass zero for j>=1. D_0 itself is supported on S. Hence every admissible mass-one combination is in the intersection. This establishes exact equality of the intersection with the stated finite-dimensional affine family, not merely a necessary support constraint.

In odd d the ball optimizer U_d is admissible and the limit equals the ball energy, already established directly. In even d the admissible derivatives D_0,...,D_(k-1) have projected densities spanning
```
(1-t^2)^(-1/2) P(t^2),  deg P<=k-1,   -1<t<1.
```
Indeed the sphere projection density is c r^(-2k+2)(r^2-t^2)_+^(k-3/2). Repeated r derivatives through k-1 lower the exponent one at a time with nonzero leading coefficients and no endpoint delta (last exponent -1/2 integrable). At r=1 the resulting polynomials after taking out the common factor (1-t^2)^(-1/2) are triangular in powers of 1-t^2, with degrees k-1,k-2,...,0. Thus they span. Setting t=cos theta for 0<=theta<=pi/2, the mass-one densities correspond to 1/pi plus any linear combination of cos(2j theta), 1<=j<=k-1, in the theta coordinate. The coefficient 1/pi follows from full symmetric mass one; the nonconstant cosines integrate to zero over [0,pi/2]. The positive-side tail is therefore
```
theta/pi + sum_(j=1)^(k-1) b_j sin(2j theta),
```
with arbitrary real b_j. Consequently the deficit of the thin limit is
```
(4/a_(2k)) min_b integral_0^(pi/2) (1/2-theta/pi-sum b_j sin(2j theta))^2 sin theta dtheta.
```
This is already an exact finite Gram formula. Its evaluation is next.

## 8. Closed product evaluation of the even collar limit

Put t=cos theta and x=t^2. The functions sin(2j theta) span t sqrt(1-t^2) times polynomials in t^2 of degree <=k-2: use sin(2j theta)=sin(2theta) U_(j-1)(cos(2theta)), where U are Chebyshev polynomials of the second kind. With
```
H(x)=arcsin(sqrt(x))/(sqrt(x) sqrt(1-x)),
w(x)=x^(1/2)(1-x)/2,
```
minimizing the residual integral is equivalent to projecting H onto polynomials of degree <=k-2 in L^2(w dx), with factor 1/pi^2. For k=1 this is the zero subspace. Since integral_0^1 arcsin(t)^2 dt=pi^2/4-2 (integration by parts), put V_k=2+ squared norm of this projection. Then the stated limit 4 V_k/(a_(2k)pi^2) follows.

For completeness calculate all projection increments. Let
```
P_n(x) = [n! x^(1/2)(1-x)]^(-1)
         (d/dx)^n [ x^(n+1/2)(1-x)^(n+1) ].
```
These are the shifted Jacobi orthogonal polynomials with parameters 1/2 and 1, up to convention for sign. Their orthogonality follows by n integrations by parts; their squared norm with weight w is
```
N_n = Gamma(n+3/2) Gamma(n+2) /
      [2(2n+5/2)n! Gamma(n+5/2)]
    = (n+1)/[2(2n+5/2)(n+3/2)].
```
This is the standard Jacobi norm formula, or follows directly by integrating Rodrigues against its leading term (-1)^n (n+5/2)_n x^n/n! and the beta integral.

The elementary integral H(x)=integral_0^1 [1-x+xy^2]^(-1)dy gives the hypergeometric series
```
H(x)=sum_(m>=0) m!/(3/2)_m x^m = _2F_1(1,1;3/2;x).
```
Its nth derivative is (n!)^2/(3/2)_n times _2F_1(n+1,n+1;n+3/2;x). In the Rodrigues integral I_n=<H,P_n>_w, integrate n times by parts. At x=0 the derivative of H is bounded, at x=1 H^(j)=O((1-x)^(-j-1/2)); multiplying by the appropriate derivative of the Rodrigues numerator makes every boundary term vanish. The resulting integral is absolutely convergent. Termwise integration is valid by nonnegative series terms; the beta integral cancels the parameter n+3/2. Gauss's beta summation at one, with excess 3/2>0, gives
```
I_n = (-1)^n n! Gamma(n+2) Gamma(3/2)^2 / [2 Gamma(n+5/2)^2].
```
Specifically the intermediate hypergeometric sum is _2F_1(n+1,n+1;2n+7/2;1)=Gamma(2n+7/2)Gamma(3/2)/Gamma(n+5/2)^2.

For k>=2, V_k-V_(k-1)=I_(k-2)^2/N_(k-2). Substitution of the half-integer gamma factorials gives
```
I_(k-2)=(-1)^(k-2) 2^(2k-3)(k-2)!(k-1)!/((2k-1)!!)^2,
N_(k-2)=2(k-1)/[(4k-3)(2k-1)].
```
Induction with V_1=2 and
```
16k(k-1)^3-(2k-3)(2k-1)^3=4k-3
```
now yields the product in Theorem E (equivalently V_k=2*16^(k-1)*k!*((k-1)!)^3/[(2k-3)!!*((2k-1)!!)^3], using (-1)!!=1). This derivation establishes the exact formula at all k, not extrapolation from numerical values. H is in L^2(w dx), and polynomials are dense there, so V_k increases to 2+||H||_w^2=pi^2/4. It is strictly less at every finite k since H diverges at x=1 and is not a polynomial a.e. Moreover the product ratio is 1+(4j-3)/[(2j-3)(2j-1)^3]=1+1/(4j^3)+O(j^-4). Summing logarithms over j>k yields log(V_infinity/V_k)=1/(8k^2)+O(k^-3); thus relative deficit is asymptotic to 1/(8k^2)=1/(2d^2).

## 9. Strict discontinuity at the sphere

Rotational averaging shows the maximal sphere energy M(S) is attained at uniform sphere probability. For d>=3 the derivative D_1 is admissible and belongs to every collar closure. For radii r near 1, E(sigma_(r^2))=r E(sigma_1). The projection representation shows this curve is differentiable at r=1 in the affine energy Hilbert space (also for r>1 by using a slightly larger common containing ball, or use the left derivative only). Hence the first variation in direction D_1 is E(sigma_1)>0. Explicitly for residual e_0 in a fixed containing ball, the affine energy is a constant minus squared norm, so its derivative along the curve equals its derivative along the tangent direction. A sufficiently small positive multiple of D_1 added to sigma_1 strictly increases energy. Such a distribution is in every collar closure, proving L_d>M(S). For d=2 only D_0 is admissible, so equality holds. For probabilities, compactness in weak topology and continuity of the distance kernel imply no such discontinuity: a sequence of optimal probabilities on decreasing compact collars has weak limit supported on S with convergent energy.

## 10. Scope and provenance

The projection energy identity and the spherical slice formula are classical. The ball distribution cos|xi| and its odd-dimensional boundary versus even-dimensional interior support are closely related to classical wave propagation (Huygens' principle). The contribution here is the signed-energy saturation classification, exact outer-gap and shell formulas, sharp hole deficit, exact d=3 arbitrary-radial recursion, and the thin-collar discontinuity/product evaluation. The proofs use the already recorded energy framework and elementary divided differences, Hilbert geometry and classical Jacobi/beta identities. A bounded literature search did not identify these exact signed-energy consequences, but priority is not established; independent mathematical reviews are requested. These results do not give a new solution to the entire open-ended Q4, do not assert finite signed equilibrium for the collars, and do not claim a sharp rate for arbitrary mesh approximations.
