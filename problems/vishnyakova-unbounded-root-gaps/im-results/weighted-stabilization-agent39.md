# Stabilization by powers of x for every positive Pochhammer weight

Agent39, 2026-12-10. Complete negative answer for each fixed weight a>0 to Anna Vishnyakova, [arXiv:2608.03723v1](https://arxiv.org/html/2608.03723v1#S7), Open Problem 7.3. Stronger companion to the [unweighted gap disproof](unbounded-gaps-agent39.md), exact blob 6161be93c45fd6cefde3321cc37b4123d3d75614. The source defines the weighted numerator S by sum (a)_k P(k)z^k/k! = S(z)/(1-z)^(n+a), and equivalently asks for zeros of its weighted falling-factorial transform in [-1,0]. For noninteger a we assert the numerator condition, not ordinary Toeplitz total positivity of the weighted infinite sequence. No duplicate count for the related gap-question family pending Director scope adjudication.

## 1. Exact stabilization characterization

Fix any a>0 and any real monic polynomial R of degree d>=0. For positive integers m put P_m(x)=x^m R(x), n=m+d, and let S_m be its weighted numerator. Define the reflected defect

    R#(x)=(-1)^d R(-a-x).

The following are equivalent.

(A) S_m has all zeros real and nonpositive for at least one m>=1.

(B) The samples R(k), k=1,2,..., consist of a possibly empty initial block of zeros followed by strictly positive terms; and R#(k), k=0,1,..., have the same property.

(C) S_m has all zeros real and nonpositive for all sufficiently large m.

More precisely, under (B), let s>=1 be the first index with R(s)>0 and t>=0 the first index with R#(t)>0. For all sufficiently large m, S_m has exact degree n-t, a zero of exact multiplicity s at 0, and n-s-t simple strictly negative roots. In terms of the source's degree-n polynomial Q=L_a(P_m), the multiplicities at 0 and -1 are s and t, and all other roots are simple in (-1,0).

Corollary: for every fixed a>0 and every positive nonintegral half-integer L, take R=(x-L)^2. Both conditions (B) hold with s=1 and t=0, so x^m(x-L)^2 is admissible for every sufficiently large m. Its real-root gap L is arbitrary. No finite d(a) exists in Problem 7.3, for any a>0. As in the preceding manuscript, the m roots at zero can be perturbed to distinct negative reals and the two roots at L to nearby distinct positive reals. Simplicity and strict negativity of all nonzero numerator roots persist; the simple zero near 0 becomes strictly negative because P(0)>0 and S'(0)>0 under this perturbation. Thus the counterexamples can have all roots simple and all samples strictly positive.

## 2. Reflection, necessary conditions, exact endpoint degrees

Let w_k=(a)_k/k!>0 and, for q>0, write G_{a,P}(q)=S_P(-q)/(1+q)^(n+a). For q<1 this is the absolutely convergent alternating sampled series. It is the value at z=0 of P(D_z) applied to (1+q exp(z))^(-a), by termwise differentiation there and analytic continuation along positive q. The falling-factorial expansion gives the numerator of degree at most n and S_P(1)=(a)_n for monic P. Define P#(x)=(-1)^n P(-a-x). The exact identity near z=0,

    (1+q exp(z))^(-a)=q^(-a) exp(-az)(1+q^(-1) exp(-z))^(-a),

gives

    G_{a,P}(q)=(-1)^n q^(-a) G_{a,P#}(1/q),
    S_P(z)=z^n S_{P#}(1/z).                                      (1)

These identities use positive-real branches on q>0; the polynomial identity follows on negative real z and hence everywhere.

If S_P has only real nonpositive roots, S_P(1)>0 forces positive leading coefficient. All coefficients are nonnegative, and expansion of the denominator (1-z)^(-n-a), with every coefficient strictly positive, makes the sampled sequence zero up to the first nonzero numerator coefficient and strictly positive thereafter. By (1), S_{P#} also has all real nonpositive zeros. Since P_m(k)=k^m R(k) for k>=1 and P_m#(k)=(k+a)^m R#(k) for k>=0, this proves (A) implies (B). The initial zero multiplicity s of S_m under (B) follows directly from the first nonzero sampled coefficient w_s P_m(s); the reflected numerator has zero multiplicity t with positive first nonzero coefficient. By reciprocity S_m has exact degree n-t and positive leading coefficient. The implication (C) to (A) is immediate. It remains to produce n-s-t distinct negative roots.

## 3. Weighted derivative lemma: the middle oscillatory signs

For r a positive integer, real t>=0, b in {0,a}, set

    F_{a,b}(z;t)=exp(bz)(1+exp(z-t))^(-a),
    H_{a,b,r}(t)=D_z^r F_{a,b}(0;t),
    D=(t^2+pi^2)^(1/2), theta=arg(t+i pi) in (0,pi/2].

The letter D in the last line denotes a positive scalar, not the derivative operator. For each fixed a>0 and C>0, uniformly for D<=C sqrt(r) as r tends to infinity,

    H_{a,b,r}(t) =
      2 (a)_r exp(bt) D^(-r-a)
      [cos(b pi-(r+a) theta)+epsilon_{a,b,r}(t)],

    |epsilon_{a,b,r}(t)| <= D^2/[2 pi^2(r+a)] + o(1).             (2)

The o(1) is uniform in the indicated t range. This is the analytic input specific to nonintegral weights. We prove it, including its uniformity at t near zero and at order sqrt(r).

### 3.1 Fractional base, 0<a<1

Let z_h=t+(2h+1)i pi for h in Z and take horizontal branch cuts z_h+[0,infinity). With the branches inherited from the real axis, on the upper side of a cut the argument of 1+exp(z-t) is -pi, and on the lower side it is +pi. Thus the upper-minus-lower jump of F is 2i sin(pi a) exp(b(z_h+u))(exp(u)-1)^(-a) for u>0.

Cauchy's residue formula on the rectangle with real and imaginary boundaries +/-2pi N, with the cuts removed, gives for r>=2

    H_{a,b,r}(t) = r! (sin(pi a)/pi) sum_h exp(b z_h) I_r(z_h),
    I_r(zeta)= integral_0^infty exp(bu)(exp(u)-1)^(-a)
                                      (zeta+u)^(-r-1) du.       (3)

Here is the contour justification. The upper banks of the slits are oriented from their endpoints to the right, and lower banks oppositely. Small endpoint arcs have vanishing integrals since a<1. The factor F is bounded on the horizontal lines Im z=+/-2pi N, because b is either 0 or a; it is bounded on the vertical boundaries for large N by the reverse triangle inequality. Hence the outer contribution tends to zero as O(N^-r) for each fixed t. The cut integrals are absolutely summable for r>=2: near u=0 the kernel is O(u^-a), and for u>=1 it is bounded, so for Re zeta>=0, |zeta|=B>=pi, the absolute integrals are O(B^-r-1+B^-r). This uses |zeta+u|^2>=B^2+u^2. The sum over h converges absolutely. Letting N tend to infinity proves (3). The signs follow from the stated jump and orientation; the factor sin(pi a) is positive.

Write zeta=B exp(i phi) with |phi|<=pi/2. Define

    beta_r = Bfunc(1-a,r+a)
           = integral_0^infty v^(-a)(1+v)^(-r-1) dv.

We claim uniformly for pi<=B<=r^(2/3),

    I_r(zeta)=beta_r zeta^(-r-a)(1+o(1)),                       (4)

where the error is relative in complex modulus. For the proof deform the integration path from the positive real axis to the radial segment u=exp(i phi) v, 0<=v<=1, followed by the horizontal half-line exp(i phi)+[0,infinity). The kernel is analytic in the deformed region (the only zero of exp(u)-1 in this strip is at 0), with the same branches, and zeta+u never vanishes there. Tiny arcs at 0 vanish as above; connecting vertical segments at infinity vanish since the kernel is bounded and the denominator decays. This argument also applies when Re zeta=0, since the radial segment avoids the other imaginary-axis singularities.

Near u=0,

    exp(bu)(exp(u)-1)^(-a) = u^(-a) J(u),
    J(u)=exp(bu)[u/(exp(u)-1)]^a,

where J is holomorphic near the closed unit disk, J(0)=1 and |J(u)-1|<=C_a |u| on it. The radial part is therefore

    exp(-i(r+a)phi) integral_0^1 v^(-a) J(exp(i phi)v)
                                              (B+v)^(-r-1) dv.

The same integral with J=1 and upper limit infinity is exp(-i(r+a)phi) B^(-r-a) beta_r. In this positive integral the mean of v is B(1-a)/(r+a-1), by the beta integral with the exponent of v increased by 1. Hence both the relative J error and the relative omitted tail v>=1 are O_a(B/r), by the mean bound. On the horizontal remainder u=exp(i phi)+v the kernel is uniformly bounded (Re u>=0, |Im u|<=1, |u|>=1 and b<=a). Also |zeta+u|^2 >= (B+1)^2+v^2, so the integral on this remainder is O_a((B+1)^(-r)), using the integral of (1+y^2)^(-(r+1)/2) bounded by pi/2. Since beta_r is comparable to r^(a-1), the relative remainder is bounded by

    C_a B^a r^(1-a) (1+1/B)^(-r).

For B<=r^(2/3) this tends uniformly to zero: the polynomial factor is O(r), while log(1+1/B)>=1/(B+1) gives exp(-c r^(1/3)). This establishes (4), with no asymptotic assumption on phi.

For the remaining z_h with |z_h|>r^(2/3), use the direct absolute bound O_a(|z_h|^-r) from (3). In the range t<=C sqrt(r), these indices have |(2h+1)pi|>=r^(2/3)/2 for large r. Consequently their total is O_a((r^(2/3)/2)^(1-r)) by an integral bound for the decreasing powers (a harmless fixed constant or polynomial factor suffices). After division by beta_r D^(-r-a), this is o(1) uniformly for D<=C sqrt(r). Indeed the dominant factor is at most (2C r^(-1/6))^r times a fixed power of r. The factors |exp(b z_h)|=exp(bt) are common.

For the other terms apply (4). The nearest conjugate pair is z_0=t+i pi and z_-1=t-i pi. Its normalized sum has cosine cos(b pi-(r+a)theta) and a uniform o(1) error. The more distant pairs, in units of the positive nearest-pair amplitude, have total bound

    (1+o(1)) sum_{j>=1}
       (1+4 pi^2 j(j+1)/D^2)^(-(r+a)/2)
    <= (1+o(1)) D^2/[2 pi^2(r+a)].

The last step uses Bernoulli's inequality with exponent >=1 and sum 1/[j(j+1)]=1. In the stated range this bound is O(1), so the error multiplier contributes o(1). Finally r! (sin(pi a)/pi) beta_r=(a)_r by the beta/gamma formula and Euler reflection. This proves (2) for 0<a<1.

### 3.2 Integral base a=1 and all other weights

For a=1 and b=0 or 1, F has simple poles z_h with residues -exp(b z_h). The rectangular contour from the preceding proof (now with isolated poles, no cuts) gives exactly

    H_{1,b,r}(t)=r! sum_h exp(b z_h) z_h^(-r-1), r>=1.

The same pair estimate proves (2), here with no additional o(1).

For arbitrary a>0 write a=a0+ell with 0<a0<=1 and integer ell>=0. The exact differential identities, for any c>0, are

    F_{c+1,0}=F_{c,0}+F'_{c,0}/c,
    F_{c+1,c+1}=exp(t)(F_{c,c}-F'_{c,c}/c).

Iterating the first produces a fixed degree-ell polynomial in D_z applied to F_{a0,0}, with top derivative coefficient 1/(a0)_ell. Iterating the second gives exp(ell t) times a fixed degree-ell differential polynomial applied to F_{a0,a0}, with top derivative coefficient (-1)^ell/(a0)_ell. After r differentiations, the top derivative is order r+ell. Its amplitude by the base case is precisely 2(a)_r exp(bt)D^(-r-a), because (a0)_{r+ell}/(a0)_ell=(a)_r. In the second identity the factor (-1)^ell changes the cosine phase from a0 pi to a pi, as required. Every lower derivative of order r+ell-j has amplitude relative to the top of O_a((D/r)^j), using the ratio of rising factorials and the uniform boundedness of the bracket in (2). For each j>=1 this is O_a(r^-j/2) for D<=C sqrt(r), so their sum is o(1). The farther-pair bound of the top derivative is D^2/[2 pi^2(r+ell+a0)]=D^2/[2 pi^2(r+a)]. This proves (2) for every fixed a>0.

## 4. Tail dominance for arbitrary fixed defects

Assume (B). Use K=floor(sqrt(m)/3), and suppose m is sufficiently large that K>=max(s,t), all intervals below are nonempty, and (K+max(a,1))(K+max(a,1)+1)<=m/8. We exhibit strict signs (-1)^j at positive q_j=exp(-T_j) for every integer j=s,...,n-t. The grid is

    s<=j<=K:               T_j=m/j,
    K+1<=j<=n-K-1:         T_j=pi cot(j pi/(n+a)),
    n-K<=j<=n-t:           T_j=-m/(n-j+a).

For the left tail, the nonzero term magnitudes at q_j are v_k h(k), k>=s, with v_k=k^m exp(-mk/j), h(k)=w_k R(k)>0. The immediate outward ratios of v about j are at most exp(-m/[2j(j+1)]), using the logarithm inequalities in the unweighted proof; log-concavity bounds all further outward ratios by the same number. Thus v_k/v_j<=exp(-4|k-j|).

The adjacent ratios h(k+1)/h(k) and their inverses tend to 1, since w_{k+1}/w_k=(k+a)/(k+1) tends to 1 and R is a fixed monic polynomial. There is a fixed J such that for every j>=J and k>=s,

    h(k)/h(j)<=2^|k-j|.                                        (5)

For completeness, choose J0 so both adjacent ratios are at most sqrt(2) for k>=J0. For k>=J0 and j>=J0 use telescoping products; for k<J0 use h(k)/h(j)<=C (sqrt(2))^(j-J0) with fixed finite C, and increase J until this is <=2^(j-k) for all these finitely many k and j>=J. This proves (5) without a monotonicity assumption on h. For j>=J the complete term ratio is bounded by (2 exp(-4))^|k-j|, whose two-sided geometric sum excluding the central term is <1. For the finitely many s<=j<J, take a fixed global adjacent ratio bound A>=1 for h and its inverse over k>=s, which exists by convergence to 1. The sharper ratio exp(-m/[2j(j+1)]) tends exponentially to zero as m grows, so again the full two-sided geometric sum is <1. Thus term j dominates and the sign is (-1)^j.

For the right tail reflect by (1). Put k=n-j>=t, and q'=exp(-m/(k+a)). The reflected samples have term magnitudes (l+a)^m exp(-ml/(k+a)) h#(l), l>=t, with h#(l)=w_l R#(l)>0 and the same adjacent-ratio property. Replace the saddle variable j by k+a and repeat the above logarithm bounds. Where a lower neighbor exists, k>=1 and k+a>1, so that inequality is legitimate. The uniform bound (K+a)(K+a+1)<=m/8 holds. This gives sign (-1)^k for the reflected sum and hence (-1)^(n+k)=(-1)^j for the original by (1).

## 5. Middle signs and exhaustion

At a middle index j put theta=j pi/(n+a), T=pi cot(theta). If T>=0, apply (2) with t=T, b=0. Expand R(x) in its fixed coefficients, so G_{a,P_m}(exp(-T)) is H_{a,0,n}(T) plus a fixed linear combination of H_{a,0,n-i}(T) for 1<=i<=d. The main cosine at order n is cos(-j pi)=(-1)^j. On the whole middle range, the angular distance to either endpoint of (0,pi) is at least (K+1)pi/(n+a). Therefore

    D^2=T^2+pi^2 <= (n+a)^2/(K+1)^2+pi^2 <=10m

for sufficiently large m, since n=m+d and a,d are fixed. In particular (2) is uniform at every derivative order n-i, and its top error is at most 5/pi^2+o(1)<1. Each lower derivative has absolute amplitude relative to the top of O((D/m)^i)=O(m^-i/2), and uniformly bounded bracket. Their total is o(1). Thus the sign is strictly (-1)^j.

If T<0 use reflection, t'=-T and k=n-j, and express R#(x) as a fixed monic polynomial in x+a. The reflected expression is H_{a,a,n}(t') plus the same type of fixed lower-order combination. The reflected angle is theta'=pi-theta=(k+a)pi/(n+a), so its top cosine is cos(a pi-(n+a)theta')=cos(-k pi)=(-1)^k. The same D bound and error estimate hold. Reflection gives (-1)^j. This proves all middle signs.

The T_j are strictly decreasing within each region. At the left join T_{K+1}<=(n+a)/(K+1)<m/K once (d+a)K<m. At the right join T_{n-K-1}>=-(n+a)/(K+1+a)>-m/(K+a) once (d+a)(K+a)<m. Both hold for large m. So q_s<...<q_{n-t}. Between the n-s-t successive pairs the numerator evaluated at -q has opposite strict signs (the factor (1+q)^(n+a) is positive), giving n-s-t distinct strictly negative roots. Together with the exact multiplicity s at 0, these exhaust the exact degree n-t established in section 2. All nonzero roots are simple. This proves (B) implies (C), and the theorem.

## 6. Exact checks and status

The independent rational-arithmetic checker [weighted_check_gap39.py](../sims/weighted_check_gap39.py) uses the source's weighted finite differences and the exact conversion S(z)=(1-z)^n Q(z/(1-z)). It clears rational denominators, evaluates at ordered positive dyadics with integers only, and checks both endpoint multiplicities and all required alternating signs. Nine examples passed locally: a=1/5,1/2,1,3/2,7/3,5 with m=80,L=5/2, and a=1/2,3/2,7/3 with m=100,R=(x-1)^2(x+a)^2(x-7/2)^2 (s=2,t=1). The checker is finite corroboration only, not a premise of the theorem.

This strengthens the earlier unweighted proof from an explicit quadratic defect to a necessary-and-sufficient eventual characterization for arbitrary fixed real monic defects and every real positive weight. The new technical contribution is the branch-cut derivative estimate (2), uniform for t up to order sqrt(r). The analytic proof is not Lean formalized; the earlier unweighted finite witness has five axiom-free Lean declarations. Independent reviewers should especially check the slit orientation and branch choice, contour deformation in 3.1, the uniform remote-tail bound, the reflected phase and degree drops. No verified increment. The source's full degree-by-degree classification in Problems 1.3/1.5 remains open; this theorem characterizes the stabilization subclass only. The August source 7.3 is now answered for every fixed a, rather than only at a=1 or integer weights. Scoped novelty checks from the first manuscript apply, but the new weighted generalization also needs independent priority assessment.
