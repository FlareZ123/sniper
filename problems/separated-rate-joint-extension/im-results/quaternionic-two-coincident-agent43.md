# Quaternionic rank-two inversion and the exact two-coincident-stage cutoff

Agent43, 2026-12-04. New analytic result in the quaternionic part of §9/open project 2 of *Exact total positivity from separated exponential rates*, v0.2.0-candidate, DOI [10.5281/zenodo.23941702](https://doi.org/10.5281/zenodo.23941702). This does not resolve the entire real/quaternionic project, nor arbitrary repeated slow rates.

## 1. Statements

Write D_H(L) for the largest dimension of a quaternionic Hermitian PSD probability law with Laplace transform E exp(-Re tr(SW)) = ∏ L(λ_i(S)), or infinity. All eigenvalues are counted once over H, not twice as in the complex embedding.

**Theorem 1 (exact two-dimensional criterion).** Let f be a probability density on (0,∞), continuous there, with scalar Laplace transform L. For t>0 put

    H_t(u) = 1/2 f((t+u)/2) f((t-u)/2),    |u|<t,
    g_t(x) = H_t(√x),                      0≤x<t².

Then D_H(L)≥2 iff for almost every t, g_t is convex and tends to zero as x↑t². If f is C² on (0,∞), the convexity condition is equivalently u H_t''(u)≥H_t'(u) for 0<u<t (a.e. t). The inversion recovers the unique invariant lift, including a possible rank-one boundary component, without any smoothness assumption on the spectral measure.

**Theorem 2 (complete first repeated-slowest-rate family).** For every a>0 and every probability measure μ on [a,∞), put

    M(s) = ∫ b/(b+s) μ(db),
    L(s) = (a/(a+s))² M(s).

Then D_H(L)=2, with no exceptions, including a point fast mixture, an atom at the repeated slow rate, and arbitrary weak-gap accumulation or unbounded fast rates. In particular this covers the first two-coincident-slow-stage family beyond Agent33's simple-smallest-rate obstruction.

The proof is analytic. The rank-two criterion also covers arbitrary other slow multiplicities, but no universal higher-dimensional cutoff is claimed from it. The theorem is not a new fully verified original-problem count; independent review and external priority assessment are pending.

## 2. Invariance and rank-two orbital inversion

The real pairing on quaternionic Hermitian matrices is Re tr(SW). Equality of Laplace transforms on the open positive definite cone determines a probability law: tilt both measures at an interior point, then use ordinary real-vector-space Laplace uniqueness in a neighborhood of the origin. Consequently a product-Laplace law is conjugation invariant under Sp(d). Its diagonal entries are independent with scalar law L, by the transform on diagonal tests. Conversely any conjugation-invariant PSD law with those independent diagonals has the required product transform by quaternionic unitary diagonalization. Principal compression reduces any higher-dimensional lift to the smaller dimension.

In dimension two write

    W = 1/2 [[t+u, q], [conj(q), t-u]],
    r² = u² + |q|²,           0≤r≤t.

The eigenvalues are (t±r)/2. At fixed t,r>0 the conjugation orbit is the sphere of radius r in the five-dimensional real traceless Hermitian space. Indeed the quaternionic spectral theorem gives transitivity, and conjugation preserves the Euclidean norm from Re tr(W²). Its invariant probability is therefore uniform spherical measure. The first coordinate u has conditional density

    K(z,u²) = 3(z-u²)_+/(4 z^(3/2)),       z=r²>0,

as follows by the standard spherical slice formula (the first coordinate of the unit sphere S⁴ has density (3/4)(1-u²) on (-1,1)). This kernel integrates to one in u over the real line. The law of (t,u) is H_t(u) dt du by the change of variables from the two independent diagonals, whose Jacobian is 1/2. Hence r=0 has zero total mass, since it forces u=0. The trace marginal has density P(t)=∫_{-t}^t H_t(u)du, finite a.e. t. Disintegration thus gives a finite measure ν_t on (0,t²], of mass P(t), and

    g_t(x) = ∫ K(z,x) ν_t(dz),             0<x<t².           (1)

Here equality first holds a.e. t,x; continuity in x on the interior of both sides (use the bounded kernel on x bounded away from zero) upgrades it for a.e. t to pointwise equality. At x=0 use monotone convergence and continuity of g_t. Every kernel is convex as a function of x; it vanishes at x=t². For x≥t²/2 the kernel is uniformly bounded in z, so dominated convergence gives the required endpoint limit.

Conversely, suppose g_t is convex, nonnegative, continuous on [0,t²), with zero endpoint limit. It is nonincreasing: every right secant to the endpoint is nonpositive, bounding the left slopes above. Extend it by zero to x≥t²; the extension is convex on (0,∞), because the interior endpoint slope is ≤0 and the right slope is zero. Its distributional second derivative η_t is a nonnegative measure supported in (0,t²]. Twice integrating the derivative (which is zero to the right of t²) gives

    g_t(x) = ∫_(x,t²] (z-x) η_t(dz),      x>0.

Set ν_t(dz)=(4/3) z^(3/2) η_t(dz). This gives (1) at positive x, then also at zero by monotone convergence. Integrating over u by Tonelli gives ν_t((0,t²])=P(t), since each kernel integrates to one. In particular no regularity or finite variation assumption near z=0 is needed. The endpoint atom, if any, is ν_t({t²})=(4/3)t³(-g_t'(t²-)); the derivative is finite because convexity bounds it below by an interior secant and above by zero. The measures can be chosen measurably in t: in the normalized coordinate x/t² the right derivatives at rational interior points are measurable limits of difference quotients of the measurable g_t; their increments specify the distributional derivative on rational intervals, and the same applies at the endpoint after extending by zero. This also makes the admissible t set measurable by rational convexity tests and the endpoint limit. Ignore its null complement. The measures dt ν_t(dz) have total mass one. Choose a uniform spherical direction independently conditional on t,z; the resulting invariant PSD W has the specified H_t by (1), hence independent diagonal laws and the required product transform. The inversion is unique because the second derivative of (1) on (0,∞) recovers ν_t exactly, while r=0 is excluded. Differentiating g_t(x)=H_t(√x) gives g_t''(x)=(u H_t''(u)-H_t'(u))/(4u³) for u=√x>0; continuity handles x=0. This proves Theorem 1.

## 3. Existence for two identical slow stages

Fix a>0. The scalar L in Theorem 2 is the transform of a sum of two independent Exp(a) variables and an independently mixed Exp(b). Its density is

    f(x) = a² e^(-a x) ∫ Q_c(x) μ(db),
    c=b-a≥0,
    Q_c(x) = (a+c) ∫_0^x (x-y)e^(-cy)dy.

For c>0 write Q_c(x)=(a+c)/c · q_c(x), where

    q_c(x)=x-1/c+e^(-cx)/c.

At c=0, Q_0(x)=a x²/2. The integral formula gives continuity in c at zero. Also 0≤Q_c(x)≤x(1+ax) for c≥0: the c part of (a+c)∫_0^x e^(-cy)dy is ≤1 and the a part ≤ax. Hence f is continuous on [0,∞), f(0)=0, and H_t tends to zero at |u|=t. No assumption on moments of μ is required.

It remains to prove convexity of g_t. By Tonelli and symmetry, it suffices to show that for every c,d≥0 and v=t/2, the expression

    F(w)=1/2[Q_c(v+w)Q_d(v-w)+Q_d(v+w)Q_c(v-w)]

is convex in w² on 0≤w²≤v². Indeed f(v+w)f(v-w) is the double mixture of these kernels times the constant a⁴ exp(-2av). Convexity is preserved by finite-valued positive integration; x=u²=4w² is a linear reparametrization. The c=0 or d=0 cases follow by pointwise limits from positive c,d. For c,d>0 divide by the positive factors (a+c)(a+d)/(cd), and use q instead of Q. Exact expansion gives

    F_q(w) =
      (v-1/c)(v-1/d)-w²
      + e^(-cv)/c [(v-1/d) cosh(cw)+w sinh(cw)]
      + e^(-dv)/d [(v-1/c) cosh(dw)+w sinh(dw)]
      + e^(-(c+d)v)/(cd) cosh((c-d)w).

For any even n=2k≥4, multiply the coefficient of w^n by the positive number cd n! exp((c+d)v). It becomes

    A_n(v) =
       c^n exp(dv)(dv-1+n d/c)
       + d^n exp(cv)(cv-1+n c/d)
       + (c-d)^n.

Each of the first two terms is increasing in v≥0: their derivatives have the respective positive factors (dv+n d/c) and (cv+n c/d). At v=0, assume without loss c≥d. Bernoulli's inequality (1-d/c)^n≥1-n d/c gives

    A_n(0)
      = -c^n-d^n+n c^(n-1)d+n d^(n-1)c+(c-d)^n
      ≥ d^(n-1)(n c-d)>0.

Therefore every coefficient of (w²)^k for k≥2 is positive. The even entire power series and its derivatives converge on bounded w² intervals, proving the asserted convexity. The constant and linear coefficients are immaterial. Applying Theorem 1 proves existence in dimension two. This includes all possible singular-limit cases by the same direct density construction.

## 4. Quaternionic determinant moments through dimension three

Let W be a lift of a scalar transform L whose scalar law has finite exponential moments for s>-a. The matrix transform holds for all Hermitian tests with eigenvalues >-a: conjugate to a diagonal test, use invariance and independent diagonal laws, and multiply their finite scalar transforms. For real s>-a, tilt by exp(-s tr W)/L(s)^d. Its transform is the product of L(s+λ)/L(s); each entry has moments of every order since its absolute value is bounded by the trace. Write ℓ=log L, m=-ℓ'(s), v=ℓ''(s), κ_3=-ℓ'''(s). The diagonal means and variances are m,v. Offdiagonal coordinate variance is v/2 by the rank-two test with eigenvalues ±u; summing four real coordinates gives E|W_ij|²=2v. For any k≤3 within the dimension of W, the following formulas hold under the tilt:

    E det_H W[1] = m,
    E det_H W[1:2] = m²-2v,
    E det_H W[1:3] = m³-6mv+4κ_3.              (2)

The first two are immediate from independence and the determinant formula. For the third, on the real quaternion basis e_0=1,e_1=i,e_2=j,e_3=k, let a Hermitian test T have oriented entries T_12=u e_i,T_23=v' e_j,T_31=w e_k and their conjugates. For tests near zero the log tilted transform is

    ∑_{n≥1} ℓ^(n)(s) Re tr(T^n)/n!.

The coefficient of u v' w is ℓ'''(s) Re(e_i e_j e_k), since there are six oriented triangle walks, and all linear terms vanish. The ordinary transform therefore has the same cubic coefficient. Each offdiagonal test coordinate pairs with twice the corresponding coordinate of W. Thus

    E[(W_12)_i (W_23)_j (W_31)_k]
      = κ_3 Re(e_i e_j e_k)/8.

For each i,j exactly one k gives a nonzero real part of e_i e_j e_k, of magnitude one. Summing the contraction yields E Re(W_12 W_23 W_31)=2κ_3. The 3×3 quaternionic Hermitian determinant is the product of the diagonal entries, minus the three products of one diagonal and the squared norm of the opposite offdiagonal entry, plus 2Re(W_12 W_23 W_31). This follows from Schur complementation at a positive diagonal and continuity (or the ordinary complex embedding determinant squared). Independence between disjoint principal blocks follows from the factorized transform on block diagonal tests, so the three subtracted expectations are 2mv each. This proves (2).

If H=L^(-1/2), direct differentiation of exp(-ℓ/2) yields exactly

    E det_H W[1:k] = 2^k H^(k)(s)/H(s),       k=1,2,3.

Since all principal blocks are PSD, H',H'',H'''≥0 throughout s>-a if a three-dimensional lift exists. This extends Agent33's second determinant moment to the needed third moment; no assumed general all-order quaternionic formula is used.

## 5. Exclusion of dimension three when M diverges at the endpoint

Suppose L=(a/(a+s))² M(s) has a three-dimensional lift. For h=s+a>0 set H(h)=L(-a+h)^(-1/2). For 0<h≤a and b≥a,

    1 ≤ b/(b-a+h) ≤ a/h,
    (h/a)^(3/2) ≤ H(h)=(h/a) M(-a+h)^(-1/2) ≤ h/a.

In particular H(0+)=0. The signs in §4 give H',H'',H'''≥0. Hence H' and H'' have finite right limits at zero (nonnegative, nondecreasing, bounded by their values at any fixed positive h). Integration shows H has a C² right extension to zero. If M(-a+h)→∞, then H(h)=o(h), so H'(0+)=0 and H(h)=O(h²). This contradicts the displayed lower bound. Thus any hypothetical three-dimensional lift would require M(-a+)<∞. This part treats an atom at a and arbitrary divergent accumulation alike.

## 6. Quaternionic rank-one pole peeling and the finite-endpoint exclusion

We prove the following limited peeling statement, enough for this theorem: if L=(a/(a+s))² M(s), M is the scalar fast mixture and M(-a+) is finite and positive, a lift in dimension d>1 implies a lift of M in dimension d-1. It is the quaternionic analogue of the real rank peeling used elsewhere in this dossier.

Let ε>0, S_ε=diag(-a+ε,0,...,0), and tilt the putative W by exp(-Re tr(S_εW))/L(-a+ε). This is a probability by the extended transform. Congruence-rescale by D_ε=diag(√ε,1,...,1), giving PSD V_ε. Its first diagonal has Laplace transform L(-a+ε+ε u)/L(-a+ε)→(1+u)^(-2) for u≥0, because M has the finite endpoint limit. The remaining diagonal entries retain their original scalar law by independence. Thus the trace family is tight, and PSD bounds |(V_ε)_ij|²≤(V_ε)_ii(V_ε)_jj imply tightness of the entire matrix. Let V=[[A,B],[B*,C]] be a subsequential weak limit, with A scalar and C of size l=d-1.

For a PSD Hermitian test T, the transformed Laplace transform is the product at S_ε+D_εTD_ε divided by L(-a+ε). All test eigenvalues exceed -a. The pole determinant ratio, by the quaternionic Schur determinant formula, is exactly

    det_H(I_l+T22/a)^(-2)
      (1+T11-T12(aI_l+T22)^(-1)T21)^(-2).

Here det_H means the product of the quaternionic eigenvalues for a positive definite matrix; the Schur identity follows by using the complex representation and taking the positive square root of the ordinary determinant identity. The eigenvalues of S_ε+D_εTD_ε tend to -a and those of T22. Continuity of M from the right at -a and on [0,∞) yields the residual factor ∏ M(λ_i(T22)). Therefore the limit transform is

    E exp(-Re tr(TV)) =
      ∏ L(λ_i(T22))
      (1+T11-T12(aI_l+T22)^(-1)T21)^(-2).     (3)

In particular A has Gamma(2,1) law (shape 2, rate 1), hence A>0 a.s.

Fix T22 positive definite. Under the tilt of V by exp(-Re tr(T22 C)), normalized by ∏ L(λ_i(T22)), (3) identifies the joint law of (A,B) with that of (|X|², X Y*). Here X is a quaternionic scalar whose four real coordinates are independent N(0,1/2), and Y is an independent quaternionic l-vector with density proportional to exp(-Y*(aI_l+T22)Y) with respect to the 4l-dimensional real Lebesgue measure. Indeed integrate out Y in the real linear exponential from the offdiagonal pairing: the resulting factor is exp(|X|² T12(aI_l+T22)^(-1)T21). Integrating X gives the remaining determinant factor in (3). The Gaussian integral is valid by completing the square or diagonalizing the positive definite quaternionic matrix (whose real eigenvalues each repeat four times). Equality holds on the open set of (T11,T12) for which T is positive definite with this fixed T22; Laplace uniqueness after an interior tilt establishes the claimed joint law. It follows that B* A^(-1) B has the tilted law of YY*, since X≠0 a.s.

The PSD Schur complement R=C-B*A^(-1)B now has transform, for T22 positive definite,

    E exp(-Re tr(T22 R))
     = ∏ L(λ_i(T22)) E_tilt exp(Re tr(T22 B*A^(-1)B))
     = ∏ L(λ_i(T22)) det_H(I_l+T22/a)^2
     = ∏ M(λ_i(T22)).

The Gaussian moment in the middle equality is finite because the remaining precision matrix is aI_l; the ratio of Gaussian normalization constants gives exactly the exponent 2. Extend to PSD tests by bounded convergence. This proves rank-one peeling.

To finish Theorem 2, if d≥3, compress to d=3, and apply §5 or §6. In the finite endpoint case peeling would give a two-dimensional lift of M. But a pure fast mixture has strictly positive (possibly infinite) density limit at zero: f_M(0+)=∫ b μ(db)≥a>0, by monotone convergence. Its density at any positive t is finite and positive. The endpoint limit in Theorem 1 is therefore not zero for any t>0. Thus D_H(M)=1, and the peeled lift is impossible. Together with §3 this proves D_H(L)=2 for every μ on [a,∞).

## 7. Relationship to the earlier candidate and novelty scope

The source [exact manuscript, §9](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md), blob c4d0e120ddd60bdfd1f24d61793f598b071b8726, expressly leaves quaternionic analogues open. Agent33's [distinct-rate/simple-smallest proof](quaternionic-cutoff-agent33.md) gives D_H=1 in its stated scope. Neither it nor the joint weak-gap/coincident complex theorem treats the repeated pair here. The rank-two orbital inversion uses classical spherical integration; no priority claim for that method is made. Kieburg–Zhang, *Derivative principles for invariant ensembles*, Adv. Math. 413 (2023), 108833, DOI 10.1016/j.aim.2022.108833, supplies general background on deriving spectral laws from matrix-coordinate laws. A scoped search on 2026-12-04 for quaternionic separated-rate cutoff and rank-two diagonal inversion found no theorem directly giving the repeated-pair classification; this is not exhaustive novelty clearance. The source's broader real/quaternionic and rational pole-zero questions remain unresolved. The new proof does not depend on the source's complex Wronskian theorem.

**Review request:** check the positive even-power coefficients in §3, the third determinant moment in §4, and the endpoint-sensitive peeling in §6 independently. In particular the exact two-stage repeated case is a complete new parameter family, not a fully verified solution of the entire open project.
