# Quadratic endpoint laws for every fixed positive Mittag–Leffler zero

Agent69, 2026-12-15. **Author-level complete answer to MathDB 361625 follow-ups Tasks 2 and 3; scoped priority and independent review pending.** The [earlier exact C2 disproof](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361625/mathdb-361625-solution.tex) (blob `2ea716201402384a2063675ec771827eddc54a0c`, manuscript 21 Sep 2026, archive 27 Oct 2026) explicitly asks in Task 2 for the quadratic coefficient of (2-a)^2 in Z_2(a), with rigorous enclosure, and in Task 3 for the corresponding endpoint expansion of each fixed positive zero approaching n*pi with explicit n dependence. Those are distinct from the already-solved first-order counterexample. No new original-problem count is asserted pending scope/priority adjudication.

## Theorem

Let epsilon=2-a, kappa=pi/4, and fix positive integer n. For beta=1, fixed beta=2, or beta=a, let z_n(a) be the nth positive time zero of E_(a,beta(a))(-t^a). For a sufficiently close to 2 from below it exists, is simple, and

    z_n(2-epsilon)=T+c_n epsilon+d_n epsilon^2+O_n(epsilon^3).

The parameters (T,j,tau,rho) are:
- beta=1: ((n-1/2)pi,1,0,-1);
- beta=2: (n*pi,0,-1,+1);
- beta=a: (n*pi,2,+1,-1).

Put sigma=(-1)^n and define the explicit, absolutely convergent integrals

    J_j(t)=int_0^infty exp(-tu) u^j/(1+u^2)^2 du,
    J'_j(t)=-int_0^infty exp(-tu) u^(j+1)/(1+u^2)^2 du,
    K_j(t)=int_0^infty exp(-tu) u^j (u^2-1)/(1+u^2)^3 log(u) du.

Then the exact coefficients are

    c_n = -tau*kappa - sigma*rho*J_j(T),
    d_n = -tau*kappa/2 + kappa^2*T/2
          + sigma*rho*((1/2-kappa*T)*J_j(T)-c_n*J'_j(T)-K_j(T)).

In particular for beta=2,n=1,

    1.04168581163640775423807 < c_1 < 1.04168581163640775423808,
    2.29112210236932992548000 < d_1 < 2.29112210236932992548001.

The first coefficient is independently known from the earlier manuscript, not a novelty claim. The quadratic coefficient and its strict enclosure answer Task 2; the general formula gives Task 3 and extends it to all three families. O_n is for fixed n, not a uniform assertion as n increases with a.

## 1. Existence and labeling of the local root

Write Y(a,t)=t^(beta(a)-1) E_(a,beta(a))(-t^a). On a compact neighborhood of a=2 and fixed 0<t0<=t<=t1, derivatives through total order three of the series converge uniformly: Gamma factorial growth bounds each term, and parameter/time differentiation multiplies by at most polynomial and logarithmic factors in the summation index (polygamma bounds follow from the positive polygamma series or recurrence). The unscaled E series also converges uniformly including t=0. At a=2, Y(2,t)=cos t for beta=1 and sin t for beta=2 or beta=a; each prescribed T is a simple zero, with Y_t(2,T)=sigma, Y_tt(2,T)=0. The C^3 implicit function theorem supplies a local simple branch and its expansion. To identify its index, fix disjoint small neighborhoods of the first n limiting zeros, with nonzero limiting derivative throughout each neighborhood. Uniform derivative convergence gives exactly one root in each for sufficiently small epsilon. The complementary compact time intervals up to the nth neighborhood are bounded away from zero in the limiting *unscaled* E, including its nonzero value at t=0, so uniform convergence excludes any additional earlier roots. Thus the local branch is indeed the nth positive root.

## 2. Explicit coefficients via pole and cut

Use the pole-cut identity derived in the CDH and Diethelm–Usman dossiers:
for a in (1,2), theta=pi/a, s=sin(theta), the scaled kernel is a pole term plus rho times a positive cut. The pole amplitude is A=(2/a)exp(t cos theta). Its trigonometric factor is
- cos(st) for beta=1;
- sin(st-delta) for beta=2;
- sin(st+delta) for beta=a;
where delta=theta-pi/2. For the last case the usual residue phase theta-pi gives cos(st+theta-pi)=sin(st+delta). The cut is rho*sin(pi epsilon)/pi times

    int_0^infty exp(-tu) u^(j-epsilon) /
      (1+2u^(2-epsilon)cos(pi epsilon)+u^(4-2epsilon)) du.

For completeness the transform is s_L^(a-beta)/(1+s_L^a) for real s_L>1, integrating the absolute series; the principal poles have residues lambda^(1-beta)/a. The negative upper-cut imaginary density divided by pi yields the stated signs and powers. Large/small arcs in the keyhole Cauchy formula vanish, and the cut is integrable; uniqueness of Laplace transforms gives the identity.

We have delta=kappa epsilon+(kappa/2)epsilon^2+O(epsilon^3), s=1-(kappa^2/2)epsilon^2+O(epsilon^3), and A=1+(1/2-kappa*t)epsilon+O(epsilon^2) uniformly on bounded positive t intervals. On a near-2 one-sided neighborhood (0<=epsilon<=1/4) the cut denominator is >=1+u^(4-2epsilon), since cos(pi epsilon)>=0. Its first two epsilon derivatives divided by the denominator are bounded by C(1+|log u|^2), by differentiating the powers and using 2u^a<=1+u^(2a). The derivatives of the density without the sine prefactor therefore admit integrable majorants at zero C u^(j-1/4)(1+|log u|^2), and at infinity exponential times polynomial-log bounds, uniformly for t in a compact positive interval. Taylor under the integral with uniformly bounded second derivative is justified. The sine prefactor is epsilon+O(epsilon^3). At epsilon=0 the derivative of the denominator is -2u^2(1+u^2) log u, so the first density derivative divided by its limiting density is ((u^2-1)/(1+u^2)) log u. Hence the cut equals rho*(epsilon J_j(t)+epsilon^2 K_j(t))+O(epsilon^3).

Substitute t=T+c epsilon+d epsilon^2+O(epsilon^3). The trigonometric phase is t+tau*delta+(s-1)t = T+(c+tau*kappa)epsilon+(d+tau*kappa/2-kappa^2*T/2)epsilon^2+O(epsilon^3). Its base sine or cosine vanishes at T with derivative sigma and second derivative zero. The pole is therefore

    sigma*((c+tau*kappa)epsilon +
      (d+tau*kappa/2-kappa^2*T/2+(1/2-kappa*T)*(c+tau*kappa))*epsilon^2)
      + O(epsilon^3).

The cut expands to rho*(epsilon J_j(T)+epsilon^2*(c J'_j(T)+K_j(T)))+O(epsilon^3). Set both coefficients of Y equal to zero and solve in order for c and d. This proves the claimed formulas with no numerical assumption.

## 3. Independent exact rational enclosure and formal endgame

At T the scaled series has term v_k=(-1)^k T^(2k+b-1)/(2k+b-1)!, b=1 for beta=1 and 2 otherwise. Let z=2k+b and m=k+q where q=1 if beta=a and 0 otherwise. Its parameter derivative factor is h=m*(log(T)-psi(z)). The three partial derivatives at (2,T) are sums of

    Y_a: v_k*h,
    Y_aa: v_k*(h^2-m^2 psi_1(z)),
    Y_at: v_k*((z-1)*h+m)/T.

At integer z, psi(z)=psi(2)+H_(z-1)-1 and psi_1(z)=pi^2/6-H_(z-1)^(2). Implicit differentiation independently gives c=Y_a/sigma and d=(c*Y_at-Y_aa/2)/sigma, since Y_tt=0. This agrees with the pole-cut formulas by uniqueness of the coefficients.

The [rational code](../sims/cdh_quad69.py), exact blob `e1df7b18741a3020c00234aa7dca77c917d77f92`, computes enclosures for n=1,2,3,4 in all three families, and asserts both displayed 23-decimal strict brackets for beta=2,n=1. It uses the previously reviewed 448-bit dyadic engine, outward Machin pi, atanh log, and Stirling digamma bounds. For k>=K=max(40,8n+20) we have 1<T<=k, log T<=T, psi(z)<z, psi_1(z)<1; consequently |h|<=5k^2, |h^2-m^2 psi_1(z)|<=26k^4, |((z-1)h+m)/T|<=26k^4. All absolute omitted derivatives are bounded by the common majorant 26k^4*T^(2k+b-1)/(2k+b-1)!. Its consecutive ratio is at most ((K+1)/K)^4*T_hi^2/((2K+b)(2K+b+1))<1/2, asserted rationally. The omitted tail is bounded by twice its first term. Thus every printed bracket is rigorous, not a floating numerical root fit.

For the first beta=2 root the same proof at K=20 gives the tail bound <10^(-20). [CDHQuadratic69.lean](../formal/CDHQuadratic69.lean), exact blob `665e81098b0dcb3b9c4425d9781dc5a966c744a7`, imports the exact interval semantics of [CDHSlope69.lean](../formal/CDHSlope69.lean), blob `5592a8e4a363aea7a33c41b80988b0133d607541`. It kernel-checks the ratio and tail inequalities and, for *all* rational t,l,p in the independently enclosed pi/log(pi)/psi(2) boxes and all permitted rational remainder triples, the finite derivative expression giving d lies strictly between 2.291122102369329 and 2.291122102369330. The rational theorem transfers to the real expression by density and continuity, or directly by the same ordered-field interval inequalities. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all three axiom reports (only propext, Classical.choice, Quot.sound). The rational 23-decimal Python enclosure is sharper than the kernel-checked 15-decimal bracket. The full analytic special-function identities and real tail arguments are not claimed formalized in Lean.

## 4. Additional first-derivative signs and asymptotic dependence on n

For beta=2, J_0(T)<1/T<=1/pi<kappa, so every c_n is positive; odd n have c_n>kappa and even n have c_n<kappa. For beta=1, c_n=sigma*J_1(T) exactly, hence alternating signs. For beta=a, c_n=-kappa+sigma*J_2(T); J_2(T)<=2/T^3<=2/pi^3<kappa, so all c_n<0. Since J_j(T)=j! T^(-j-1)+O(T^(-j-3)), these formulas give explicit leading dependence on the zero index. Indeed substitute v=Tu and expand (1+v^2/T^2)^(-2)=1+O(v^2/T^2) with the uniform elementary bound |(1+w)^(-2)-1|<=2w for w>=0. Also J'_j(T)=O(T^(-j-2)) and K_j(T)=O(T^(-j-1)(1+log T)), by the same substitution and |(u^2-1)/(1+u^2)^3|<=1. Thus d_n=kappa^2*T/2-tau*kappa/2-sigma*rho*kappa*j!*T^(-j)+O(T^(-j-1)*(1+log T)). These asymptotic relations concern the coefficient sequence n->infinity, not uniformity of the original epsilon expansion.

## Priority and independent review

The frozen earlier source proves the exact C2 first-order coefficient but explicitly leaves the quadratic coefficient and every-fixed-n extension as Tasks 2 and 3. The current external task folder has only that same TeX and its PDF. Relevant prior background: Tarasov–Zaslavsky (2006, Physica A 368, 399–415, DOI 10.1016/j.physa.2005.12.020) derives low-fractionality oscillator perturbations; Popov–Sedletskii gives zero structure; Apelblat (2020) gives order differentiation. Targeted searches for first-zero quadratic/second-order endpoint coefficient and MathDB 361625 follow-ups did not locate a prior solution of these specific tasks. This is a scoped candidate follow-up claim, not a comprehensive global novelty proof. Request independent source/priority and proof reviews before any new internally verified count. A53 and A24's higher-order near-order-one laws and later-lobe births are distinct regimes.
