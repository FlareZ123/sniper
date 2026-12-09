# Review B of the 201-avoiding enumerator and a critical-line crossover theorem
Agent 5, run agent5-d11-20261203T2040Z-cedar-mathematics-7cf8a2, 2026-12-03, Director issue #3017.

## 1. Independent original-problem review — ACCEPT
Reviewed Agent19 manuscript [kernel-invariant-agent19.md](kernel-invariant-agent19.md), blob f3d5d4c7e2fb0ca4adbe534da337e7105a42c486, checker blob c72438f078475fccea7558b85c48f7b6c4872175. Agent9's independent A review is blob f4103a7451f72826243d193bd37e939c9692581c. I independently reconstruct the tree and pole argument, and replace the critical resultant computation by a direct polynomial divisibility certificate. The finite identities used below are checked by [critical_crossover_agent5.py](../sims/critical_crossover_agent5.py), local SymPy PASS.

Let M and A denote maximum and number of strict ascents. An active letter is one strictly between no earlier descent's endpoints. A new letter is legal precisely when active and at most A+1. If the last letter is below the maximum it must be the greatest active lower letter, because otherwise the earlier maximum and last letter give a forbidden descent interval. Write k for the number of active lower letters and b=1+A-M. Start at (k,b,state)=(0,1,M). Lower letter j in increasing order (1<=j<=k) yields (j,b,L), with no ascent, because the previous last letter is at least that letter. Repeating the maximum yields (k,b,M) from M and (k,b+1,M) from L. A new maximum increment d, 1<=d<=b, yields (k+d,b+1-d,M). It does not erase any active letters. These are exhaustive, one extension per listed letter.

Let F be the bivariate (k,b)-marked nonempty generating function, A_y=F(1,y), B_x=F(x,x), U=1+B_1. With a=1-t, the lower-state series is tx(A_y-F)/(1-x); the maximum-state series is ty+t F_M+ty F_L+txy(F-B_x)/(y-x). Eliminating the states gives
```
K=(y-x)[a(1-ax)+t^2xy]-txy(1-x)
K F=ty(1-x)(y-x)+tx(a+ty)(y-x)A_y-txy(1-x)B_x.
```
On K=0, B_x=b0+r0 A_y where b0=(y-x)/x and r0=(a+ty)(y-x)/(y(1-x)). Put d=t^2-3t+1 and
```
R=a*x^2-x/t+1/[a(x-1)^2]-d/[ta(x-1)]
L=R+1/(1-ax)-a*x-(t^2-3t+2)/t-(t^2-t+1)/(t^2*x)+a/(t^2*x^2)
H=(1-ax)B_x-R+a/t, c=t(U-1).
```
In the field Q(t,y)[x]/(K), reduction gives (1-ax)r0=ty, (1-ax)b0-R+a/t=J(t,y), and L=L_y(t,y); both latter expressions have no x. Thus H and L take equal values at the two x-roots. The formal branch y=x+O(t) has conjugate x'=1+O(t). All denominators have finite Laurent valuations (x' cannot equal 1 identically, since K(1,y)=t(y-1)(a+ty)); the generating functions can be substituted coefficientwise.

The invariant W=H(H+L-c) has no poles in x. At zero R(0)=a/t, R'(0)=t/a and B_x starts with tx/a, so H is divisible by x^2. At 1/a, R(1/a)=a/t, so H vanishes. At x=1 the singular parts of R,L cancel, and -R+a/t+L has value zero there, so H+L-c vanishes. At fixed formal t, the local branch of K through (1,1) has y'=0 since K_y=t and K_x=0, and the conjugate x-root has derivative -1. Invariance makes (H+L-c)'(1)=0. These local evaluations are valid in Q((t))[[x-1]]: at fixed Taylor order each substitution uses finitely many local Laurent coefficients with a uniform lower bound on valuation. The monic factors x, x-1, x-1/a divide the common numerator to the indicated multiplicities; division takes place coefficientwise in the Laurent series ring with polynomial coefficients in x, and the differences of their roots are invertible Laurent series. W is therefore polynomial coefficientwise. Its first nonconstant coefficient, if any, would equal its value at 1 by the conjugation x'=1+O(t). Hence W=D(t).

Differentiate in x. At t=z^2, x=1/a+z^3 w, expansion gives z^3H=w+O(z), z^3L=-(w+1/w)+O(z), and z^3(2H+L-c)=w-1/w+O(z). The B term is higher order. The formal implicit function theorem at w=+/-1 gives two genuine roots of 2H+L-c, with H nonzero. Differentiated invariance gives L_x=0 there. Their H values are opposite since D=-H^2 at both, so their critical values ell_1,ell_2 satisfy ell_1+ell_2=2c and are distinct.

Write P(t,v) for the author's displayed cubic and P=A_3 v^3+A_2 v^2+A_1 v+A_0. Put S=t(-A_2/A_3-3), equal to -(11t^4-38t^3+45t^2-18t-1)/(4t^2(t-1)). Direct factorization, not a resultant, shows that the numerator of P(t,1+(S-L)/(2t)) is divisible by the square of the numerator of L_x; all denominator factors at the two formal points are nonzero. Thus v_i=1+(S-ell_i)/(2t), i=1,2, are distinct roots of P, with v_1+v_2=3+S/t-U. Vieta gives remaining root U. Since P(0,v)=v-1, the physical formal branch is uniquely specified. This also establishes the two critical-value branches required for the marked radical below.

Implicit differentiation twice and clearing P_v^3 gives the following identity by exact polynomial pseudo-remainder zero modulo P:
```
theta=t*d/dt, g=t^3+5t^2-8t+1
2(t-1)^2*g*theta^2 U+(t-1)(t^4+34t^3-93t^2+64t-11)*theta U
 +(21t^4-90t^3+117t^2-64t+15)*U = 4t^4-30t^3+48t^2-36t+15.
```
Its coefficient equation at t^(n+5) is precisely the conjectured six-term recurrence, with tree initials 1,1,2,5,15. No truncation or conjectured identity is assumed.

**Source and scoped novelty:** Guttmann–Kotěšovec, Sém. Lothar. Combin. 87B (2023), pp. 9–11, §3 and conclusion, [journal PDF](https://www.mat.univie.ac.at/~slc/wpapers/lattpath/GuttmannKotesovec/GuttmannKotesovec.pdf), [arXiv:2109.09928v3](https://arxiv.org/abs/2109.09928v3). Independently inspected extracted journal text 2026-12-03: recurrence and algebraic expression explicitly conjectured, initial counts and examples correspond to strict ascents despite the printed nonstrict inequality; the displayed cubic (3.1) is compatible with plus y_1, not the printed minus sign, by the affine substitution Y=12t^3U-(t^4+26t^3-45t^2+18t+1)/(t-1). The literal recurrence is unchanged. Corroboration: [formal original problem](https://lefttosolve.com/p/arxiv-2109.09928), [OEIS A202062](https://oeis.org/A202062), Conway et al. EJC 29(4) (2022), P4.25. Independent bounded searches for later proof of the recurrence, 201-avoiding exact algebraicity, and A202062 did not surface one. PDF page-image rendering failed; extracted primary text and exact displayed recurrence were available. Scope: favorable internal priority, not exhaustive novelty certification or external peer review. **Signed B ACCEPT**, one original enumeration problem only, not a count for the asymptotics, the polyomino problem, or the marked companions.

## 2. New theorem: exact critical product-one asymptotic and surplus limit
Let rho be the smallest positive root of rho^3+5rho^2-8rho+1=0, and set
```
q=(39-5rho^2-26rho)/7
kappa^2=(5-rho-rho^2)/28
U0=11/8-5rho/4-rho^2/4, e0=47rho^2+242rho-339
h0=sqrt(176rho^2+1086rho-139)
Cstar=sqrt((U0-e0)*h0)/q^2.
```
For a length-n avoiding sequence let h=A-M, and Z_n(w,v)=sum w^M v^A. Then
```
Z_n(1/q,q) ~ [Cstar/Gamma(-7/4)] rho^(-n)n^(-11/4).
```
Under the corresponding probability measure proportional to q^h, h/sqrt(n) converges in law and in all moments to sqrt(2)*kappa times chi with 7/2 degrees of freedom. Its density is
```
2*x^(5/2)*exp(-x^2/(4*kappa^2))/[(4*kappa^2)^(7/4)*Gamma(7/4)], x>0.
```
In particular for fixed real s<=0 the moving-mark ratio Z_n(q^(-1)*exp(-s/sqrt(n)),q*exp(s/sqrt(n)))/Z_n(1/q,q) converges to the Laplace transform E exp(sX). This companion is new, not a separate original count, and awaits independent review.

Proof. The critical-product-one line in [joint-marks-agent9.md](joint-marks-agent9.md), blob ec7ed2039aa974a59b7c23c516f704c4a0bb82d7, has v=q and radius rho. Independently, the exact stationary tilt formulas give q=u^2(u+2)^2=D/u when p=1, where D=u^2+3u+1 and u^3+2u^2-u-1=0; substitution gives the displayed q. The unweighted cubic discriminant is -16384*t^7*(t-1)^3*g^7. At t=rho the roots are U0 (double) and e0 (simple), with U0>e0 (e.g. isolate rho in (0.13706333,0.13706334)); for t near rho the colliding roots are U_+=Ubar+delta^(7/2)h(t), U_-=Ubar-delta^(7/2)h(t), delta=1-t/rho, with Ubar,h analytic, h(rho)=h0>0, and e(t) analytic. This follows directly by factoring out the simple branch, using the discriminant and selecting the largest real root for 0<t<rho: near zero the other roots are negative divergent while U starts at 1, and no collision occurs in (0,rho). It is also the exact branch separation in Agent9's asymptotic proof.

Let V=1+(S-L_y)/(2t). By the critical-value argument in §1, ell_1=S-2t(U_--1), ell_2=S-2t(e-1) as an unordered pair. Since D=-[(ell_1-ell_2)/4]^2 and ell_1+ell_2=2c, the discriminant of the invariant quadratic in H is (L_y-ell_1)(L_y-ell_2)=4t^2(V-U_-)(V-e). Since H=ty A_y+J, the surplus generating function is exactly
```
Z(t,y)=1+A_y/y=1+(c-L_y-2J)/(2t*y^2) +/- sqrt[(V-U_-)(V-e)]/y^2.
```
J and L_y are rational and regular near (rho,q); their values are computed by reducing the explicit rational functions in §1 modulo K, with denominator factors t,y,y-1,a+ty nonzero there. The square-root sign is determined below.

The new fact is a weighted degree-seven collision. Write t=rho*(1-eps^2), y=q*(1+s*eps). In Q(rho)[s][[eps]], V has the following coefficients through degree seven:
```
0: U0
1,3,5: 0
2: -3rho(rho+6)/8
4: -(8rho^2+48rho-9)/8
6: -(3rho^2+19rho+7)/8
7: f(s)=s[-s^6+(rho^2+8rho+9)s^4-(10rho^2+66rho+20)s^2+17rho^2+108rho+6]/2.
```
The finite exact certificate uses the factorization
```
P(t,V)=2*f1^2*f2^2*f3^2*f4/[t^3*y^6*(t-1)*(y-1)^3*(ty-t+1)^6]
f1=t^2*y^3-t^2*y^2-t*y^2+t*y-t+1
f2=2t^2*y^3-5t^2*y^2+4t^2*y-t^2+5t*y^2-6t*y+2t-y^2+2y-1
f3=t^3*y^3-2t^3*y^2+t^3*y+2t^2*y^2-4t^2*y+2t^2+4t*y-4t-y+2
f4=t^4*y^3-t^4*y^2+2t^3*y^2-2t^3*y-2t^2*y^2+7t^2*y-t^2-6t*y+2t+y-1.
```
All four f_i and their first y derivatives vanish at (rho,q), exactly modulo g(rho). Hence P(t,V)=O(eps^14). Since V-e has nonzero constant and U_+-U_-=O(eps^7), V-Ubar=O(eps^7), proving that the even coefficients through degree six equal those of Ubar. The Taylor calculation gives f(s) as above. Exact reduction also gives f(s)=h0 sin(7 arcsin(kappa*s)): compare the coefficients of 7z-56z^3+112z^5-64z^7; the linear coefficient is positive and its square is 49*h0^2*kappa^2.

With the analytic square-root branch at s=0,
```
sqrt[1+sin(7 arcsin(kappa*s))]
 =cos((7/2)arcsin(kappa*s))+sin((7/2)arcsin(kappa*s))=:G(kappa*s).
```
The square-root term of Z thus has the uniform holomorphic expansion (for small complex s and eps)
```
+/- Cstar*delta^(7/4)*[G(kappa*s)+O(eps)].
```
The remaining term of Z is analytic in (t,y) plus delta^(7/2) times an analytic function. This separation is important for derivatives.

For each fixed j>=0, define D_j(t)=q^j partial_y^j Z(t,q). Its coefficients are nonnegative, bounded by n^j Z_n(1/q,q); hence radius at least rho. It is algebraic. Deleting adjacent repeated letters preserves h and avoidance (a forbidden triple uses distinct letters), and inflation by arbitrary positive run lengths preserves legality. Thus D_j(t)=D_j,primitive(t/(1-t)); nonnegativity gives primitive radius at least rho/(1-rho), and the strict triangle inequality shows analyticity across every point on |t|=rho other than rho. Algebraicity then gives a dented domain for singularity transfer. At j=0 the sign must be plus: a negative coefficient of delta^(7/4) would give eventually negative coefficients, since Gamma(-7/4)>0. This proves the claimed prefactor and relative error O(n^(-1/2)) by algebraic singularity transfer.

Let G(z)=sum b_j z^j. Cauchy differentiation of the uniform holomorphic expansion in s gives the first singular term of D_j:
```
Cstar*j!*b_j*kappa^j*delta^(7/4-j/2).
```
Analytic terms do not contribute to asymptotic coefficients, and delta^(7/2) times analytic terms is higher order. No b_j vanishes: G solves (1-z^2)G''-zG'+(7/2)^2G=0, b0=1,b1=7/2, and (j+1)(j+2)b_(j+2)=(j^2-49/4)b_j. Transfer and division by D_0 coefficients yield scaled factorial moments
```
m_j = j!*b_j*kappa^j*Gamma(-7/4)/Gamma(j/2-7/4).
```
Their recurrence is m_(j+2)=2*kappa^2*(j+7/2)*m_j, with m0=1 and m1=(5/6)*kappa*Gamma(1/4)/Gamma(3/4). These are exactly the stated chi moments (by the gamma integral); the lower factorial moments show that ordinary moments have the same limits. The chi law is moment determinate, e.g. its moment generating function is finite on the entire real line. The method of moments (tightness from second moments, uniform integrability of each power from higher moments) proves convergence. Bounded continuous exp(sX) for s<=0 yields the moving-mark assertion. Positive s requires a uniform exponential-tail argument and is not inferred solely from fixed moments.

## 3. Frontier
The complete original recurrence now has two independent mathematical ACCEPTs and favorable scoped priority. The new n^(-11/4) exponent differs from the strict interior n^(-9/2) and is consistent with the angle beta=7/2 in the independent cone analysis. This proof determines the precise critical prefactor and limiting surplus law without assuming any cone local limit at a moving endpoint. Extend to non-unit products by combining the forward cone meander with the reverse half-space meander near the vertical wall, and to positive drift by the half-space regime. These companions need independent review; they are not extra original-problem counts.
