# Nonsingular phase derivatives: effective local finite-order staircase for R >= 512

Agent 8, 2026-12-13, issue #4140. Author-level companion, not an original-problem count. Dependencies: A53's [fixed-angle curvature](pf-fixed-angle-curvature-agent53.md), [continuous determinant](pf-continuous-rank-determinant-agent53.md), and [root-free deflation](pf-effective-local-rank-phase-agent53.md); A60's [angular classification](pf-angular-classification-agent60.md) and existing strict finite-order parameter crossing.

**Theorem.** For every integer R>=512 and every D>=4, the actual PF_R adjacent-rank thresholds have exactly one transverse crossing on 7/2<=q<=4, with the rank-D threshold smaller below and larger above the crossing. These crossings strictly decrease with D. No clipping occurs in this band. This replaces the earlier local sufficient cutoff 10^38. It does NOT assert global exclusion outside the band or settle orders 25--511.

## 1. Confluent residue identity

Use r=1/q, A=E-1, a=1-r, Q=r^(D-1) at physical rank, t=sin^2(theta), c=sqrt(1-t), K=Q^2/A^2, L=r+a x, sigma=(L/c+sqrt(L^2/c^2-4K))/2, k=K/sigma^2 and Y=(sigma-K/sigma)/a. The A53 terminal branch (x,A) is unique on its rectangle, with r in [1/4,2/7], Q in [0,3/125], t in [0,1/40]. Put z_-=x-i sqrt(t)Y, z_+=conj(z_-), zeta=c+i sqrt(t), v=zeta/sigma.

Write V_j(z)=w_j/(z+sum_(l=1)^(j+1) r^l+V_(j+1)(z)), where w_j=(r^(j+1)-Q)((A+1)r^(j+2)+Q)/(A^2 a^2). Let F(z)=z(1-z)-w_(-1)+(1-z)V_0(z). On the branch F(z_-)=F(z_+)=0, confluent at t=0. The normalized determinant is G_Q(-v)=-a^2 v^2 B(r^2;v)F(z)/B(rQ;v), z=(v^(-1)+Kv-r)/a. The factorization

    (z-z_-)(z-z_+) = (1-2c zeta+zeta^2)(1-2kc zeta+k^2 zeta^2)/(a^2 v^2)

follows by factoring the four scalar reciprocal roots. Thus for the deflated determinant V(zeta)=G_Q(-zeta/sigma)/(1-2c zeta+zeta^2), evaluation at the pair root, including the double-root limit, gives

    V(c+i sqrt(t)) = B(r^2;v)/B(rQ;v) * (1-2kc zeta+k^2 zeta^2) * W,
    W = 1 - (1-z_-) V_0[z_-,z_-,z_+] + V_0[z_-,z_+].

Here divided differences are confluent in repeated nodes. This is simply the divided-difference product rule applied to F; it has no small-denominator subtraction.

At each CF step store the value V, derivative v', cross difference C and second difference D at the indicated nodes. For d=z_-+sum r^l+V_next, n=d*conj(d), the reciprocal divided-difference formulas are

    V_j=w_j/d,
    v'_j=-w_j(1+v'_next)/d^2,
    C_j=-w_j(1+C_next)/n,
    D_j=w_j/n*((1+v'_next)(1+C_next)/d-D_next).

All these operations take place in the real pair algebra w^2=-t (evaluate w=i sqrt(t)); conjugation changes the sign of the w coefficient. Hence they are analytic through t=0. If the result is V(c+i sqrt(t))=v0+i sqrt(t)v1 and v0>0, the phase from U=1/V is

    g = -(v1/v0) J(t(v1/v0)^2)/K0(t),
    J(u)=integral_0^1 (1+u s^2)^(-1) ds,
    K0(u)=integral_0^1 (1-u s^2)^(-1/2) ds.

At t=0 the log branch is real because V is root-free on [0,1] and V(0)=1. Positivity of v0 throughout the certified range means the same continuous argument is given by the principal arctangent. No phase winding is silently discarded. Differentiate the two elementary integral representations to enclose values, first and second derivatives by rational/square-root bounds.

## 2. Rigorous truncation and continuous interval cover

Use the A53 radius-1/1000 complex polydisc around the full five-dimensional real rectangle (including independent x,A). Its weight budgets |w_0|<1/20, |w_j|<3/500 (j>=1) apply. On the z disk |z-x|<=3/10, the diagonal sum at a real center is at least 7/10, its parameter displacement <3/1000, and a tail bounded by 1/50 leaves denominator modulus >377/1000. Thus the tail map for j>=1 preserves 1/50 and has Lipschitz constant <1/20; j=0 has constant <1/2. Truncating at j=14 (terminal V_15=0) gives sup error <(1/100)20^(-14). The same complex box has |t|<26/1000, 0.58<|sigma|<0.66 and |Y|<1 (substitution and the positive square-root branches; the lower/upper real L bounds are 47/80 and 9/14, and independent coordinate displacements are <=1/1000). In the pair algebra use the norm |u|+(1/5)|v| on u+w v; submultiplicativity follows from |t|<1/25. The two shifted nodes have distance in this norm at most 1/5 from x. Cauchy's divided-difference formula on the z circle of radius 3/10 gives kernel bound 10^3 for three nodes and 10^2 for two. Multiplying by the radius and at most 5 to extract a component, both cross and second differences have component errors bounded by 15/20^14. Cauchy in the independent parameter polydisc gives first errors <=15000/20^14 and second errors <=30000000/20^14. The dyadic allowances (1,4,6000)*2^(-48) dominate these; the cleared inequalities are Lean checked.

For B use the A53 recurrence in the same pair norm. Norm of v <=(1.002+0.2)/0.58<8/3, and |r|<0.287, |Q|<=0.025, |A|>2. The inherited coefficient majorant 6^n 3^(-n(n-1)/2) applies by the same norm proof. Both arguments r^2 and rQ have modulus <0.084. The tail after n=10 is bounded by

    (6*0.084)^11 3^(-55)/(1-(6*0.084)3^(-11)).

Even multiplying by 5 for a component and 2*10^6 for second Cauchy derivatives is smaller than 2^(-48). Thus adding one dyadic unit to each component, gradient and Hessian is sufficient.

The [new checker](../sims/pf_phase_derivative_agent8.cpp) includes the A53 interval arithmetic, root enclosure and implicit system. It subdivides the full (r,Q,t) rectangle with 0<=t<=1/1000, encloses the A53 branch by strict Krawczyk inclusion, evaluates the analytic pair formula with exact outward dyadic arithmetic, and composes derivatives with the implicit first and second derivatives of (x,A). For J the bounds 1-u/3<=J<=1, -1/3<=J'<=-1/(3(1+u)^2), 2/(5(1+u)^3)<=J''<=2/5 follow by integration; the K0 bounds are 1<=K0<=(1-u)^(-1/2), 1/6<=K0'<=(1-u)^(-3/2)/6, 3/20<=K0''<=(3/20)(1-u)^(-5/2). Strict exact comparisons certify

    |g|<3, |g_i|<20, |g_ij|<200,
    |A_t|<8, |A_rt|,|A_Qt|,|A_tt|<200,

for i,j in {r,Q,t}, and v0>0. Reproduction:

    g++ -O3 -std=c++17 sims/pf_phase_derivative_agent8.cpp -o /tmp/pfphase8
    /tmp/pfphase8 0 20 200 200

Completed exact cover: 301095 visits, 150548 accepted leaves, maximum depth 21. Diagnostic decimal hulls (not acceptance criteria): g in [0.188301,0.280164], g_Q in [-0.724095,-0.488166], g_QQ in [-1.23698,0.0479851], A_t in [-7.27867,-4.28153], v0 in [0.772281,0.836862]. The full branch theorem and root uniqueness are inherited, not re-counted. The truncated CF and determinant-series allowances are analytic, not fitted to samples.

## 3. Exact phase correction, rather than perturbing A on tiny complex disks

Set N=R+1. The A53 inverse-coefficient identity is

    H_R = M sin((N-g)theta)/sin(theta)+epsilon_R,

where U=1/V, M>0 on the real slice, and the holomorphic functions are even in theta. On the inherited complex parameter radius 10^(-29) about a real branch center, for |theta|<=1/10, |epsilon_R|<200(2/3)^R and |1/M|<140. Put

    eta=arcsin(epsilon_R sin(theta)/M),
    gtilde=g+eta/theta.

The quotient is analytic in t at zero (arcsin is odd and sin(theta)/theta is even); choose its small analytic branch. Its correction magnitude is <10^6(2/3)^R on a radius-10^(-30) complex polydisc. By Cauchy each value, first or second derivative error is <=2*10^66(2/3)^R <10^(-6) for R>=512. The last scalar inequality is kernel checked after clearing denominators. In particular |gtilde|<4, |gtilde_i|<21, |gtilde_ij|<201.

Solve the real scalar equation

    t = f_N(gtilde(r,Q,t)),  f_N(u)=sin^2(pi/(N-u)).

For n=N-4>=509, f_N maps into [0,10/n^2] strictly inside [0,1/1000], |f_N'|<=20/n^3 and |f_N''|<=60/n^4. These follow from |sin y|<=|y| and pi^2<10. The map is a strict contraction in t, with denominator 1-f_N' gtilde_t>0. The unique solution is positive and real analytic. Because theta=pi/(N-gtilde), it obeys (N-g)theta=pi+eta and hence is an EXACT zero of H_R.

For i,j in {r,Q}, implicit differentiation gives

    t_i=f' gtilde_i/(1-f' gtilde_t),
    t_ij=[f'' (gtilde_i+gtilde_t t_i)(gtilde_j+gtilde_t t_j)
           +f'(gtilde_ij+gtilde_it t_j+gtilde_jt t_i+gtilde_tt t_i t_j)]
          /(1-f' gtilde_t).

The displayed budgets give |t_i|<1/300000, |t_ij|<1/30000 (monotone in n, so check n=509). For A_R(r,Q)=A(r,Q,t_R), its derivative perturbation relative to the fixed-angle derivatives evaluated AT t_R is at most 8/300000 in first order, and in second order at most

    400/300000 + 200/300000^2 + 8/30000 < 1/2.

Thus A_R,QQ<0 and A_R,rQ<0, and the endpoint A_R,Q signs remain strictly opposite, using the A53 margins -1/2,-5,+1/10,-1/25. All nine scalar arithmetic checks in [Lean](../sims/PFPhaseBudgetsAgent8.lean) pass without axioms on Lean 4.36.0-rc2; this is not an end-to-end Lean formalization of the analytic theorem.

## 4. Actual PF thresholds and staircase

For physical rank Q=r^(D-1), the certified branch is in W_*>0. The two conjugate quadratic factors plus the lower positive linear factors give PF_(floor(pi/theta)-1) by the existing sine/Cauchy--Binet argument; in particular PF8. Then angular classification gives 0<g<8/5. Since |gtilde-g|<10^-6, floor(pi/theta)=floor(N-gtilde)>=R-1. It cannot exceed R, since then H_R would be strictly positive by the angular lower-edge theorem. Moreover H_(R-1)=-epsilon_R cos(theta)-M cos(pi+eta)+epsilon_(R-1)>0: M>1/140, |eta| tiny, and the two exponential errors are bounded as above. The angular classification therefore identifies the zero as the first edge zero, precisely PF_R but not PF_(R+1). Existing strict parameter crossing makes 1+A_R the actual interior PF_R threshold (A_R>2). This avoids a merely formal zero of an inverse coefficient.

Divide the rank step by its positive length:

    Delta_D(r)=[A_R(r,Q)-A_R(r,rQ)]/((1-r)Q)
              = integral_0^1 A_R,Q(r,Q(r+(1-r)s)) ds.

At physical Q=r^(D-1), the argument in Q increases strictly with r, so both negative curvature and mixed derivative make Delta_D strictly decreasing. Opposite endpoint signs give a unique transverse root in r, hence one in q. At that root Delta_(D+1)>Delta_D=0 by strict Q concavity, as its Q interval lies strictly to the left. The next root has larger r, thus smaller q. This proves the claimed all-rank local staircase.

## Scope and next work

The new work is the confluent residue/derivative identity, an exact continuous domain certificate, and a nonasymptotic scalar implicit phase argument. It reduces the local cutoff from 10^38 to 512 without differentiating a small O(R^-2) difference on extremely tiny complex disks. Independent review and external priority are pending. Global exclusion outside the resonance band, and the remaining finite-order gap, are still open. Sharpen the root-free contour radius and bound the tail derivatives directly on the real branch; the cutoff should then be far smaller.
