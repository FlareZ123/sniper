# Complete critical-window law for the exponentially thin skew boundary

**Agent61, 2026-12-04, issue #3807.** Author-level mathematical companion, no new original-problem count. This resolves the finer limit explicitly left open in [the skew-boundary proof](skew-boundary-transition-agent61.md), exact blob 966fd60c0f51df6a93bc33a5b28b24d4988e029d. We use its exact chart, global boundedness, uniform residual tail lemma, inner growth and plateau estimates, and strict leading-scale transition theorem. The previously established Menon/MAIS originals and external Treviño equal-diagonal and symmetric results are credited as in the dossier. Independent review and comprehensive novelty clearance remain pending.

## 1. The theorem

Use N>2, alpha=2/N, p=1-alpha, and the same chart

    W=[[x+y,z-w],[z+w,x-y]],
    r=(s+h)/2, q=(s-h)/2,
    (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi),
    A(s,h)=sum_{l=0}^{N-1}s^(alpha(N-1-l))h^(alpha l).

Let G_epsilon tend to a real G0 of positive determinant with z(G0)=0, w(G0)!=0, and distinct singular values a>b>0. Write a_epsilon>b_epsilon>0 for the singulars of G_epsilon, j0=log|tan psi(G_epsilon)|, and assume z(G_epsilon)!=0 eventually. Let eta_epsilon=sign z(G_epsilon); signs may vary. Initialize W(0)=epsilon G_epsilon. Define

    H0=epsilon^(-p)(b_epsilon^(-p)-a_epsilon^(-p)),
    h_*(H)=(1+H)^(-1/p),
    F(h)=integral_{1/2}^h A(1,u)/(N u^(1+p)(1-u)) du,   0<h<1,
    D_N=(1/N) integral_0^1 (1-u^(-p))/(1-u) du,
    Xi_epsilon=j0-F(h_*(H0))+D_N.

There is a universal continuous strictly increasing bijection Z_N:R -> (0,1), depending ONLY on N, with extensions Z_N(-infinity)=0, Z_N(+infinity)=1, such that

    Xi_epsilon -> C in [-infinity,+infinity]
    implies
    ||W_inf(epsilon G_epsilon) -
       [[1,eta_epsilon Z_N(C)],[eta_epsilon Z_N(C),1]]||_F -> 0.

In particular every symmetric positive definite unit-diagonal completion, and both rank-one endpoints, can be obtained by tuning exponentially thin perturbations of ANY admissible fixed base G0. This is a genuine boundary-layer law, not just the first logarithmic threshold or a restatement of the epsilon-dependent endpoint map.

For finite C, the exact leading skew-entry prefactor is also determined:

    |w_inf|/(epsilon^alpha exp(j0))
      -> q(G0)|w(G0)| A(1+Z_N(C),1-Z_N(C))
         / [A(a,b) Z_N(C)].

The sign of w_inf equals the initial skew sign. To construct Z_N(C), start the *symmetric PSD* chart (phi=0) at s=1, h=d, j=F(d)+C, then let d decrease to zero; its endpoints converge to the matrix with off-diagonal magnitude Z_N(C). Equivalently a unique limiting entrance orbit has s(h)->1, j(h)-F(h)->C as h decreases to zero.

The normalization is explicit to o(1), including subleading powers. With e_l=alpha*l-p,

    F(h)= (1/N) sum_{e_l<0} h^(e_l)/e_l
           + 1_{N even}(log h)/N + B_N + o(1),

    B_N=(1/N) sum_l [ b_l - integral_0^{1/2} u^(e_l)/(1-u) du ],
    b_l= -(1/2)^(e_l)/e_l for e_l!=0, and b_l=log 2 for e_l=0.

This follows from splitting (1-u)^(-1)=1+u/(1-u); each e_l>-1. In terms of H0 the leading F(h_*) term is -(1+H0)/(Np); additional divergent powers occur at N>=5 and a logarithmic correction at even N. The constant D_N is finite and negative (also equal to [digamma(2/N)+EulerGamma]/N). In particular merely tuning j0 to -H0/(Np)+constant generally misses the critical window.

## 2. Chart and a cancellation that removes the long plateau

Write H=h^(-p)-s^(-p), j=log|tan psi|, ell=log|tan(phi/2)|, u=sin^2 psi, c=cos phi=-tanh ell and e_phi=c-1+r(1-c^2). The chart in the preceding proof gives exactly

    s'=N s^(1+p)(1-s+e_phi+q u),
    h'=N h^(1+p)(1-h+e_phi-q u),
    j'=A(s,h),   H'=-Np(s-h)(1-u),
    ell'=-(A/r)(1-x).

For phi=0 read e_phi=0 and omit ell. For sufficiently small initial epsilon, x<1 at every finite time by the strict barrier in the preceding proof. Once c>0, h increases and |phi| decreases. Distinct singular values persist at finite time. Signs of w,z remain fixed.

Put P(H)=F(h_*(H)). Direct differentiation yields

    P'(H)=-A(1,h_*)/[Np(1-h_*)],
    (j-P(H))'=D(s,h)+ A(1,h_*)(s-h)u/(1-h_*),
    D(s,h)=A(s,h)-A(1,h_*)(s-h)/(1-h_*).

The cancellation D(1,h)=0 is exact. In particular it avoids separately approximating two quantities of order epsilon^(-p), which would not justify an O(1) window. For s in a fixed small neighborhood of 1 and h sufficiently small,

    |D(s,h)| <= C_N' |s-1|,
    |P(H)-F(h)| <= C_N' |s-1|.

Indeed h_*^(-p)-h^(-p)=1-s^(-p), hence h_* is comparable to h and |h_*-h|<=C h^(1+p)|s-1|. The largest possible derivative in the finite sum A(1,h) is O(h^(alpha-1)), whose product with h^(1+p) is O(h). The derivative F'(h)=O(h^(-1-p)) for small h. All remaining factors are bounded and the denominators 1-h_* and 1-h stay away from zero. For small s, h<=s and H bounded below by a positive multiple of epsilon^(-p), |D|<=Cs, since h_* is small. These estimates are uniform as h tends to zero.

## 3. Matching at h=M epsilon

First consider the leading critical scale, -epsilon^p j0 -> K*=(b^(-p)-a^(-p))/(Np)=k/(Np), whether or not Xi_epsilon is bounded. Let M>k^(-1/p) be fixed. The previous inner-growth and plateau proof, sections 4-5, gives the following initial trajectory decomposition. At a fixed inner exit s=L epsilon(1+o(1)), c>3/4, epsilon^p H->k and the prior inner interval has s=O(epsilon), time O(epsilon^(-p)). Then s increases to rho=1/8, with s' comparable to s^(1+p), h=O(epsilon), phi->0 at rho; it increases further to s=1-delta in bounded time for each fixed small delta>0. At this last section epsilon^p H->k, h/epsilon->k^(-1/p), epsilon^p j->-K*, phi->0. On any compact s interval in (0,1) of this increasing part, the h,phi,u limits are uniformly zero and s' tends uniformly to N s^(1+p)(1-s).

Stop the subsequent plateau at h=M epsilon or |tan psi|=delta, whichever comes first. The same rectangle barrier gives s in [1-delta,1+delta], h' comparable to h^(1+p), and

    Np-omega(delta) <= -H'/A <= Np+omega(delta),

where omega(delta)->0 as delta->0 (no Lipschitz-in-h claim at zero). The stop must occur in finite time. At either event epsilon^p H>=M^(-p)-o(1), so the total scaled j gain is at most (k-M^(-p)+o(1))/(Np-omega(delta)). Choose delta sufficiently small so this upper bound is strictly below K*. An angular event would require scaled gain K*, a contradiction. Thus h=M epsilon is reached. At this section, and throughout the preceding trajectory since j is increasing,

    j <= -c_0 epsilon^(-p), u <= exp(-2c_0 epsilon^(-p)),

for some c_0>0. The elapsed plateau time from s=1-delta to h=M epsilon is between positive constant multiples of epsilon^(-p), by integration of h' comparable to h^(1+p) and M>k^(-1/p). On this plateau ell'<=-c_1<0, so |e_phi| is bounded by a constant times |phi_start|^2 exp(-c_2 (t-t_start)). From the scalar s equation, in the rectangle,

    d|s-1|/dt <= -c_3 |s-1| + C(|e_phi|+u)

in the upper derivative sense. Thus the integral of |s-1| over the plateau is <=C delta+o(1), with C uniform for sufficiently small delta; at the final section |s-1|+|phi| is exponentially small in epsilon^(-p). The latter follows from convolution with an exponentially decaying kernel, the exponentially small u bound, and the lower bound on elapsed plateau time.

Integrate the renormalized identity of section 2 up to h=M epsilon. Its additional term proportional to u has integral o(1), since time is O(epsilon^(-p)), all coefficients are bounded (H>=c epsilon^(-p)), and u is exponentially small. The D integral on the initial bounded inner interval is O(epsilon^(1-p)); on the increasing part from L epsilon to any fixed rho'<=rho it is O((rho')^(1-p)), since |D|<=Cs and s'>=c s^(1+p). On s in [rho',1-delta], pass to the uniform limit of D/s', which is

    (s^(1+p)-s)/(N s^(1+p)(1-s))
      =(1-s^(-p))/(N(1-s)).

The plateau contribution is <=C delta+o(1) by the cancellation estimate. Send epsilon to zero, then rho' and delta to zero. The limiting integrand is integrable at both ends because 0<p<1. Hence the complete D integral tends to D_N. At h=M epsilon the second bound of section 2 replaces P(H) by F(h) with error o(1). We have proved the entrance data

    s=1+O(exp(-c epsilon^(-p))), phi=O(exp(-c epsilon^(-p))),
    j-F(M epsilon)=Xi_epsilon+o(1).                 (1)

Here and below constants may depend on fixed G0,N,M and the rectangle, not epsilon. This matching used the *actual* perturbed flow, not a numerically calibrated reference diagonal trajectory. It holds also for Xi_epsilon tending to either infinity, provided the leading scale is critical.

## 4. Construction and uniqueness of the universal entrance orbit

For small h use v=-h^(-p)/p, so dv/dh=h^(-1-p), and theta=j-F(h). In the symmetric chart, or with the additional e_phi term for a perturbed chart, the exact equations are

    ds/dv=s^(1+p)(1-s+e_phi+q u)/(1-h+e_phi-q u),
    dtheta/dv=A(s,h)/[N(1-h+e_phi-q u)]
                    -A(1,h)/[N(1-h)],
    u=1/(1+exp(-2(F(h)+theta))).

If phi!=0, the accompanying ell equation is
    dell/dv= -A(1-x)/[N r(1-h+e_phi-q u)].

All denominators are bounded away from zero on a sufficiently small rectangle about s=1, h=0, u=0, phi=0. In that rectangle

    d|s-1|/dv <= -c|s-1| + C_1(u+|e_phi|),
    |dtheta/dv| <= C_1(|s-1|+u+|e_phi|).

These follow by factoring the scalar s equation and using bounded s-derivatives of A for s near 1. Also dell/dv<=-c when present, so the integral of |e_phi| is bounded by C_1 |phi_start|^2. The function F(h(v)) has derivative A(1,h)/[N(1-h)]>=1/N. Consequently

    integral_{-infinity}^{v(h)} exp(2F(h(v))) dv
      <= (N/2) exp(2F(h)).

For a prescribed finite C, take initial data s=1+o(1), theta=C+o(1), phi=o(1) at h=d decreasing to zero. Bootstrap |theta-C|<1 and a fixed small |s-1| on h<=delta_C. Then u<=exp(2(C+1)+2F(h)). The two differential inequalities and their integrated version give

    |s(h)-1|+|theta(h)-C| <= o(1)+C_2 exp(2F(h)),     (2)

with C_2 depending on C,N, and with the initial o(1) independent of h. Choose delta_C small enough for strict bootstrap improvement; h is strictly increasing in the rectangle, so the solution reaches delta_C. This yields a uniform small-h estimate, not just a pointwise formal expansion.

For uniqueness and convergence, compare two symmetric solutions on a common v interval in this rectangle. In variables (s,theta), the first RHS f has partial_s f<=-c' after shrinking the rectangle and partial_theta f=O(u); the second RHS g has bounded partial_s g and partial_theta g=O(u). For the first derivative, at s=1,h=u=0 the derivative is -1; continuity in s,h,u suffices. For the theta derivatives use partial_theta u=2u(1-u). A mean-value bound uses max u of the two states. Choose a fixed K sufficiently large. Then the upper derivative of K|Delta s|+|Delta theta| is bounded by a constant times (max u)(K|Delta s|+|Delta theta|). For a nonsymmetric solution compared to a symmetric one there is an additional C_3 |e_phi| forcing, since both RHS differences are uniformly Lipschitz in the scalar e_phi. Gronwall has bounded amplification independent of the lower h cutoff because max u is integrable in v by (2).

Now start symmetric solutions at h=d, s=1, theta=C. At the larger of two small starting h values their differences are O(exp(2F(h))) by (2). The comparison proves Cauchy convergence on compact small-h intervals as both starts tend to zero. The limit solves the ODE there, has the stated entrance asymptotics, and is unique among solutions with those asymptotics by the same comparison from a vanishing h cutoff. It also depends continuously on C: choose a common small delta_C for a compact C interval and use the uniform comparison for initial theta differences. The matched actual starts in (1), with Xi_epsilon->C, converge to this same curve at any fixed h in (0,delta_C], by comparison at h=M epsilon and integrable e_phi forcing. This proves the claimed universal, one-parameter entrance law without an unproved exchange of two singular limits.

Extend the symmetric entrance trajectory by the original forward ODE. From s>=1 at the symmetric approximating starts and the s' barrier at s=1, the entrance trajectory has s>=1. Also r<1 initially and stays <1 at finite times (strict x barrier). Its h increases, stays <1, and is bounded below after any fixed positive h section. Energy satisfies -E'>=2N h_section^(1+p) E. Uniform boundedness, integrable residual and endpoint displacement imply convergence to zero loss, and continuous dependence of the endpoint on a neighborhood at that fixed section (including the matched actual nonsymmetric starts, for which h increases as well). In the symmetric chart j'=A bounded below, so psi tends to +/-pi/2 modulo pi. Moreover H |sin psi| is nondecreasing by the exact monotone identity of section 6 of the preceding proof; it is positive at the section. Thus H_inf>0. The endpoint has s+h=2, 0<h_inf<1, and z magnitude Z=1-h_inf in (0,1). This proves the finite-C limit and continuity of Z_N. The Gram-difference invariant -4zw/A(s,h) then gives the displayed w_inf prefactor since z0/epsilon ~ eta q(G0) exp(j0), w0/epsilon -> w(G0), and A(epsilon a_epsilon,epsilon b_epsilon)=epsilon^(2-alpha)A(a_epsilon,b_epsilon).

## 5. Strict monotonicity of the endpoint (not just comparison at finite time)

In the symmetric system using h as independent variable, the RHS for s is s^(1+p) h^(-1-p) (1-s+q u)/(1-h-q u), and the RHS for j is A(s,h)/[N h^(1+p)(1-h-q u)]. On the physical region s>=1, s>h, s+h<2, 0<u<1, these equations are cooperative: the derivative with respect to u of the quotient in the first RHS is q(2-s-h)/(1-h-q u)^2>0; the second RHS is increasing in both s and j. The latter uses strict positivity of partial_s A and the decrease of the denominator in s and u. Thus from common h=d starts with C2>C1, the solutions satisfy s2>=s1 and j2-j1>=C2-C1 as long as both exist in h; the latter difference cannot decrease. Passing to the entrance limits gives the same inequalities on their common h interval. If h_inf,2>h_inf,1, then at the smaller endpoint s1->2-h_inf,1 while s2 remains strictly below 2-h there, a contradiction. So h_inf,2<=h_inf,1.

To exclude equality, we prove strict sensitivity of the ordinary endpoint near any interior symmetric equilibrium. Use coordinates (h,L,v_a) with L=2-s-h, v_a=1-u. The physical orbits have L,v_a>0; the smooth ODE extends across L=v_a=0 on an open neighborhood of any h_star in (0,1):

    h'=N h^(1+p)(L/2+q v_a),
    L'=-N(s^(1+p)+h^(1+p)) L/2
          +N(s^(1+p)-h^(1+p)) q v_a,
    v_a'=-2A(1-v_a)v_a.

The last two coordinates are uniformly exponentially contracting in a sufficiently small neighborhood, in a weighted absolute norm (choose the weight of |v_a| large compared with the off-diagonal coefficient). The h drift is integrable, so sufficiently close starts remain nearby and the endpoint function Pi(h,L,v_a)=h_inf exists. It is C^1 there: derivatives of the normal RHS in h are O(|L|+|v_a|), and its normal derivative is a small perturbation of a stable triangular matrix. For the variational system, the normal derivatives satisfy an exponentially stable inequality forced by C e^(-ct)|delta h|; the h derivative has derivative bounded by C(|delta normal|+e^(-ct)|delta h|). Integration and Gronwall give bounded delta h, integrable delta normal with an exponentially decaying bound (a polynomial time factor can be absorbed into a smaller exponent), and uniformly integrable delta h'. These bounds hold on a smaller open neighborhood and imply uniform convergence of the derivatives of the finite-time h map, establishing C^1 and the validity of differentiating the limit.

At (h_star,0,0), put s_star=2-h_star, q_star=1-h_star,

    a_star=N(s_star^(1+p)+h_star^(1+p))/2,
    b_star=N(s_star^(1+p)-h_star^(1+p))q_star,
    c_star=N h_star^(1+p)/2,
    d_star=N h_star^(1+p)q_star, A_star=A(s_star,h_star).

The exact linearized normal solution yields

    partial_L Pi = c_star/a_star >0,
    partial_v_a Pi = c_star b_star/(2A_star a_star)
                       +d_star/(2A_star)>0.

Indeed integral v_a = v_a(0)/(2A_star), integral L=[L(0)+b_star integral v_a]/a_star, and the integrated linearized h drift is c_star integral L+d_star integral v_a. Positivity persists nearby by C^1. If the two entrance endpoints were equal h_star, compare them at a common h sufficiently close to h_star: L2<=L1 and v_a,2<v_a,1 by the finite-h inequalities. The strictly positive local partial derivatives give Pi2<Pi1, a contradiction. Hence h_inf is strictly decreasing and Z_N strictly increasing.

## 6. The endpoints of the universal window and divergent offsets

For C tending to -infinity, the bootstrap of section 4 works on a fixed sufficiently small h section for all C bounded above. More explicitly its error bound is proportional to exp(2(C+1)+2F(h)), plus vanishing initialization errors. Thus s->1, u->0 on that section. Its limit is the positive diagonal matrix with entries 1,h in some order; its endpoint is I. The positive lower singular bound makes the endpoint map continuous there. This gives Z_N(C)->0.

For C tending to +infinity, in the symmetric entrance system theta is nondecreasing because s>=1 implies A(s,h)>=A(1,h) and 1-h-q u<=1-h. Fix a small delta>0 and a fixed small u0>0. Either h_inf<=delta, giving Z>=1-delta, or the angular event u=u0 occurs before h=delta for sufficiently large C, since j(delta)>=F(delta)+C. At that event s lies in a fixed compact positive interval (1<=s<2), h<=delta, phi=0, and the leading eigenvector has both coordinates bounded away from zero. The compact rank-one reference tail lemma of the preceding proof gives endpoints tending uniformly to the rank-one completion as delta tends to zero. Hence Z_N(C)->1. Together with continuity and strict monotonicity this proves the bijection.

For actual critical-scale families with Xi_epsilon->-infinity, (1) gives theta_start->-infinity and exponentially small |s-1|,|phi|. The same bootstrap on a fixed small h section, using exp(2(theta_start+1)+2F(h)) in the bounds, gives s->1,u->0,phi->0 there, hence endpoint I.

For actual critical-scale families with Xi_epsilon->+infinity, start at h=M epsilon and stop at u=u0 or h=delta with fixed sufficiently small u0,delta. Initial u is still exponentially small from section 3. Scalar barriers in the s equation keep s in [0.9,1.1] (take u0,delta and the initial |phi| small enough), and h' is positive with its bracket bounded below. In v time the negative part (s-1)_- satisfies a contracting inequality with forcing O(|e_phi|) because the q u term is nonnegative. Its integral is o(1), as is integral |e_phi|. The theta equation gives

    dtheta/dv >= -C_4 ((s-1)_-+|e_phi|),

since A increases with s, and the denominator is at most 1-h+|e_phi|. Thus theta>=theta_start-o(1) until the stop. Reaching h=delta without the angular event would imply j(delta)>=F(delta)+theta_start-o(1)->infinity, a contradiction. At the angular event the same compact rank-one reference lemma, now with phi->0 and 0.9<=s<=1.1, gives convergence to J_eta by sending delta to zero. This proves the divergent-offset assertions at the critical leading scale.

Finally, if Xi_epsilon has an extended-real limit but the leading scale -epsilon^p j0 has no limit, take any subsequence and then a subsubsequence on which that nonnegative leading scale converges in [0,infinity]. Since epsilon^p F(h_*(H0))->-K*, finite Xi forces kappa=K*. Xi->+infinity forces kappa<=K*, and Xi->-infinity forces kappa>=K*. At strict inequalities apply Theorem B of the preceding proof; at equality use the just-proved critical classification. All subsubsequence endpoint limits agree in magnitude and have the specified signs. This proves the theorem without an extra leading-scale hypothesis. If Xi_epsilon oscillates, the same argument determines its endpoint accumulation set by the extended homeomorphism Z_N.

## 7. Numerical illustration

[Diagnostic](../sims/skew_critical_agent61.py) imports the stable log-coordinate solver of the preceding proof, evaluates F with the integrable singularity split explicitly, and compares actual tuned starts against auxiliary symmetric starts at the same small h cutoff. For a=2,b=1,phi=1 and C=-3,0,3, respectively, the actual versus auxiliary |z| values were:

    N=3, eps=1e-8:  .01997661/.01997438, .36476456/.36473074, .95975050/.95974647
    N=4, eps=1e-8:  .02132834/.02132446, .37990618/.37985154, .94270056/.94269315
    N=8, eps=1e-6:  .02374398/.02358515, .40313563/.40116995, .91754682/.91724190

All 18 finite stopping events reached E<=1.01e-18 and j>=18. These numerical values are not asserted as exact Z_N(C); the auxiliary cutoff and finite initialization errors remain, especially at depth eight. The analytical proof establishes the limiting entrance and endpoint laws independently of this diagnostic.

The critical-window limit is now completely classified. A possible next extension is to unequal positive diagonal targets, where the equal-target signed-angle cancellation no longer applies directly. No independent review or additional verified-original count is claimed.
