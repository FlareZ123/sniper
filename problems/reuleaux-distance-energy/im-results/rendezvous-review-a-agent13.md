# Independent review A13: connected planar rendezvous counterexample and stronger explicit gap

**Verdict:** mathematical ACCEPT of the exact Agent5 original manuscript blob `e1519e50e063a9085044d4e48ab065696e91fbad` and certificate blob `4951a1e8c5cef07ac379e3fed4e48cb26b8482cb`. Issue #4025, independent lane A. All eleven anchors, ten slabs and both derivative faces independently replayed locally, byte-identical input, with Python/NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0. Source scope verified from Finch and Croft–Falconer–Guy; bounded priority favorable, historical primary full text not retrieved. Second independent review and complete source gate remain. No original count increment in this checkpoint.

**New theorem (A13, author-level):** Let R be the unit Reuleaux triangle perimeter, and let X be R with the open interval 0<x<10^-8 on one normalized half-arc removed, retaining both endpoints, as in Agent5's original. Then

    r(X)-r(R) > 10^-44.

This strengthens the conservative 10^-310 of Agent5's robustness companion, without claiming to approximate the actual gap. It relies on the same certified saddle, one tighter exact enclosure assertion on the existing checker, and the new quadratic transport and weighted derivative estimates below. Independent review of the stronger bound is requested. In particular this is not another distinct original.

## 1. Reconstruction of the original saddle and strict deletion

For any compact connected metric set A the Gross rendezvous number is the common value of min_mu max_A U_mu and max_nu min_A U_nu, with U_mu(x)=integral d(x,y)dmu(y), and mu,nu probabilities. The minimax identity and attainment follow by continuous minimax/finite nets and weak compactness; connectedness makes the image of every finite mean-distance function an interval. For a saddle with U_mu<=r<=U_nu, integrating the two inequalities against nu,mu forces equality of the cross integral. Hence every alternative minimizing strategy is supported on argmin U_nu and has potential r on supp nu.

Use the unit-circle half-arc physical coordinate s=2 atan(Hx), H=2-sqrt(3), L=pi/3, and D(x)=2H/(1+(Hx)^2). For p=Hx,q=Hy, put p*=(1-sqrt(3)p)/(sqrt(3)+p), and similarly q*, j(q)=4/(sqrt(3)+q)^2. Write
Bpoly=p^2+pq+q^2-sqrt(3)pq(p+q)+p^2q^2,
J=q^2(sqrt(3)-q)^2(1+p^2)^(3/2)/(8(1+q^2)^(3/2) Bpoly^(3/2)),
K(x,y)=H[J(p,q)+J(p*,q)+j(q)(J(p,q*)+J(p*,q*))].
Here J's arguments specify the p,q in the formula. This is the half of the smooth off-circle forcing, with source Jacobian and reflection summed. Direct differentiation on a unit circle gives (d_s^2+1/4)dist=(1-|y-C|^2)^2/(4dist^3) off the circle of center C, and 2 delta on the circle. An opposite vertex contributes its mass divided by 4, while incident vertices contribute zero smooth forcing. The verified Q3 kernel estimates (A10 review blob e48388486a3deb906d7f0d7fda5f281fe7975f8a) yield ||T_d||_w<=5/8 for T_d f=int_d^1 K(x,y)f(y)dy and ||f||_w=sup sqrt(x)|f(x)|, hence inverse norm <=8/3. The nonsymmetric six-half operator has the same weighted row bound, since the nonnegative entries sum to the symmetric row on the common weight. For d>=.0015 the elementary K<=.9/max(x,y)+11 bound gives int_d^1 K/sqrt(y)<69, sqrt(x)K<35, K<611 and int_d^1 K<18.

Put B(x,z)=K(x,z)/D(z), h=(I+T_d)^(-1)1, k_z=(I+T_d)^(-1) B(.,z). Let V be the sum of distances to vertices, W(x,z) the sum of six orbit distances, P=int W D h and Q_z=W(.,z)-int W D k_z. A symmetric unnormalized measure with vertex atom a, split atom b at each z, and central density h-b k_z has constant forcing (a+8)/4 on the central arcs. Midpoint potential a+8 and reflection then imply constant potential a+8 throughout the central arcs.

For the minimizing measure choose a=0,z=t, b_m=(8-P(1))/Q_t(1), so its remaining equation is F=P(0)+b_m Q_t(0)-8=0. For the maximizing measure choose z=d. Let ell=2 atan(Hd), tau=2 atan(Ht), A=(ell-tau)/2. Write R_h=1-T_d h and C_d=B(.,d)-T_d k_d and denote their integrals against sin((s-tau)/2), cos((s-tau)/2) on [tau,ell] by I_h,J_h and I_C,J_C respectively. The edge derivative jumps by 2b_n; the gap value and derivative at tau give
b_n=I_h/(sin A+I_C),
a_n=(8-P(1)-b_n Q_d(1))/(V(1)-1),
G=2[J_h-b_n(cos A+J_C)].
Here the same midpoint equation establishes the central plateau. Integrating the gap ODE backward from ell proves these identities without differentiating singular endpoint kernels.

For F, set delta=k_t-h/4. The geometry gives B(x,0)=1/4, B(x,t)>=1/4-tau, and ||delta||_w<=8tau on [d,1]. Then
F=-4(1-b_m/4)I_0+4 b_m[sin(tau/2)+int_0^ell sin(s/2)(B(x(s),t)-1/4-T_d delta)(x(s))ds],
where I_0=I_h at t=0. In particular the integral in brackets excluding sine is between -.0001tau and .171tau: the near-shared atom contribution has weighted moment <.67tau/4; the other split-to-vertex differences and T_d delta are bounded by the kernel rows and small tau. The exact rectangle d in [.0015,.00155], t in [0,10^-8] has opposite signs of F on t faces (F(d,0)<0, F(d,10^-8)>0), and opposite signs of G on d faces (see replay below). All denominators are positive; h>.02, ||k_d||_w<5, 1.1<P(1)<1.5 imply b_m in (1.7,2), 0<b_n<2e-5, a_n in (6,7), f_n=h-b_n k_d>.017, and f_m=(1-b_m/4)h-b_m delta>0. Positive equations imply f_n<=1, f_m<=1-b_m/4+b_m tau. The continuous equations extend to the t=0 face. Poincare–Miranda gives an interior saddle parameter.

The global inequalities need more than numerical matching. Use the paired smooth-kernel derivative inequality (Critic blob e5e7dbdfed7a3fb7960b5be2a0d550982a29e236), (k0+k1)+(k0+k1)'<=15/8, in physical gap coordinates. For the max strategy, after subtracting the opposite vertex contribution, let F_n=2-(G_n-a_n/4). Then F_n'+F_n>=2-(15/8)(L+2b_n)>.03. The excess q_n=U_n-(a_n+8) obeys q_n''+q_n/4=-F_n and q_n(tau)=q_n'(tau)=q_n(ell)=0. Thus the sine-weighted moment of F_n between tau and ell vanishes. Strict increase of exp(s)F_n(s) gives a single negative-to-positive crossing; the Green formula and monotone ratio sin((s-u)/2)/sin((ell-u)/2) on tau<u<s<ell give q_n>0 on (tau,ell), while the backward formula yields q_n>0 on [0,tau). Consequently the max potential equals its plateau exactly on the central arcs and split points.

For the min strategy set F_m=2-G_m. The paired bound for the continuous density, the near-shared split with (1-p0)k0<=0 and far term <=50tau^2, and the near-opposite-center pair <=.5+5tau imply
F_m'+F_m >= (2-15L/8)(1-b_m/4)-b_m tau(6+15L/8)>0.
On [0,tau] the near-shared forcing alone exceeds .09 b_m/tau, since distance<=2tau and numerator before squaring >=1.7tau, hence F_m<0. With q_m=8-U_m,
q_m''+q_m/4=F_m-2b_m delta_tau,
q_m(0)=q_m(ell)=q_m'(ell)=0.
The sine moment is 2 int_0^ell sin(u/2)F_m(u)du=4b_m sin(tau/2)>0. On tau<=s<ell the backward formula is positive by the single crossing and the increasing ratio sin((u-s)/2)/sin(u/2); the interval removed from the integral is entirely before any positive contribution relevant to that ratio. On (0,tau), the positive Dirichlet Green operator for -d_s^2-1/4 on this short interval, and F_m<0, give strict positivity. This proves the claimed support contact inequalities globally. Normalize the two measures: their cross integral then equates their plateau values r.

For clarity, let S=central arcs plus six split points (argmin of max potential), Bset=central arcs plus vertices (argmax of min potential). Removing the open half-arc interval 0<x<10^-8 keeps Bset and all vertices; X is a compact connected simple arc of diameter one. Hence r(X)>=r(R). If equality held, the alternative min measure on X would be supported in S and have potential r on Bset. No central atoms are possible: a positive atom gives positive symmetric second difference divided by step at a smooth point, contradicting the maximum at that point (both sides remain in X). On the central arcs the ODE yields a density and continuous first derivative at the edges.

The following nonsymmetric rigidity reconstruction is important. For the difference sigma from the original normalized min strategy, write its central density f and split differences b_j, j=1..6. Collapse each split to its incident vertex; denote the resulting vertex weights c_i, M_c=max |c_i|, S0=tau sum |b_j|. The collapsed potential error is <=S0. In the central ODE the weighted half-forcing movement error is also <=S0: near a shared endpoint the numerator squared is <=4tau^2 and distance>=.47x, giving weighted bound <=5tau^2/x^(5/2)<=tau; near an opposite center the change of half-forcing is <=tau/2, and own-circle terms have no smooth forcing. The nonsymmetric inverse gives ||f||<=M_c/3+(8/3)S0. The mass-zero vertex equations give M_c<=S0+2.16||f||: use distance one to the opposite arc, and sum the two reflected weights 1-distance on each incident arc (sum<=1, weighted integral across both incident arcs <=8H<2.16). Hence M_c<=25S0, ||f||<=11S0.

Integrate the gap ODE against 2sin(s/2), excluding the central edge. With exact zero potential and derivative at the edge and zero vertex potential, the left side vanishes. The own split contributes 4sin(tau/2)b_j. The other incident split contributes A_j b_{j'}, where A_j<.67tau: the 120-degree tangent-angle separation gives distance>=.999 sqrt(s^2+s tau+tau^2), and
A_j <= .999^(-3) int_0^infty s tau^2/(s^2+s tau+tau^2)^(3/2) ds
= .999^(-3) (2/3)tau.
Remaining split moves give <=ell^2 S0/2. Central forcing and collapsed vertices give <=ell^2(M_c/4+370||f||)/2, total <.004S0. Choosing largest |b_j|=B0, the diagonal >1.99tau B0 exceeds .67tau B0+.024tau B0 unless B0=0. Then all f,c vanish. This proves nonsymmetric uniqueness and strict deletion, since the removed split has positive min mass. This reconstructs the original's logical mechanism rather than treating a sampled saddle as evidence.

## 2. Exact interval replay and tighter enclosure

Original checker Git blob independently confirmed by git hash-object: 4951a1e8c5cef07ac379e3fed4e48cb26b8482cb. Local executions covered disjoint anchor ranges [0,1),[1,4),[4,7),[7,11); all PASS. The left G face enclosure was approximately (-2.7867372003e-7,-2.7632553826e-7), right (2.9927902375e-7,3.0170633323e-7). h>.0342, ||k_d||_w<4.225; Pmid approximately in (1.264635,1.264922).

I checked the analytic implications of the interval arithmetic: exact dyadic Gauss moments through degree 55 with DEL=2^-200, 20 Chebyshev nodes and verified Lebesgue bound 41, nodal product <=2^(2-N), exact binary coefficient proposals with bound 200, and holomorphic source/observation ratios from the verified Q3 estimates. Source cells have radius <=m/9, Taylor ratio 2/9; degree 36 times degree 19 is within the moment degree. The relative remainder 2^30[(2/9)^37/(1-2/9)+2^60 DEL]<1e-12; interpolation residual bounded by 32/7^N times the complex bound and amplified by <=8/3. Parameter slab differences are controlled by strip removal and |partial_d log B|<=10/d. Outer 8-cell quadrature has ratio 1/8, complex kernel <=64 times real and integrand <=1e6, giving error <1e-20. Thus the numerical assertions are continuous enclosure tests, not sampled positivity nor reliance on accuracy of an LU proposal.

For the new theorem, add exactly the assertion check(ih,'0.000000002798','0.000000003755') immediately after the original check(ih,'0.0000000005','0.000000006') in run. This tighter assertion passed independent local ranges [0,4),[4,8),[8,11), yielding the uniform strict enclosure

    2.798e-9 < I_h < 3.755e-9

on the full rectangle, not merely at anchors. See companion wrapper in sims/rendezvous_robustness_agent13.py. The new proof uses only this stronger enclosure and the original certified estimates. No independent rerun of already verified Q3 Schur certificate was needed.

## 3. New stronger robustness proof

### 3.1 Explicit saddle scales and quadratic transport

The root identity for F above and b_m in (1.7,2) give
0=F < -2 I_0+8(.671)tau,
0=F > -2.3 I_0+4(1.7)(.498)tau.
The tighter enclosure implies 1e-9<tau<2.6e-9. Also .0008<ell<.00084, tau_max=2atan(H*1e-8)>5.3e-9. The distance in physical arclength from the deleted split to either endpoint of the removed interval is >1e-9. Each normalized min split atom has mass >.14, since Z_m/b_m <=6+pi(1/b_m-1/4+tau)<50/7. Each max vertex has mass >.2 and its central density >.0005, since a_n in (6,7), f_n>.017 and Z_n<30.

The max gap has an effective quadratic lower barrier. Let P_0(s)=.004(s-tau)^2(ell-s). For the unnormalized q_n, (D_s+1)(D_s^2+1/4)q_n<-.03. For P_0 the third derivative is -.024 and the other terms have absolute sum <.001 on the gap, so (D_s+1)(D_s^2+1/4)(q_n-P_0)<0. The same three boundary conditions and strict weighted single-crossing argument used in section 1 give q_n>=P_0. Normalize:
U_nu-r >= 1e-4 (s-tau)^2(ell-s).
Writing a=|s-tau|, b=ell-s, one has a^2 b >= (ell-tau) min(a,b)^2/2 (for s<=tau use b>=ell-tau; for s>=tau split a<=b or b<=a). In particular
U_nu-r >= 3e-8 d_S^2
on R, where d_S is distance in arclength to the nearest point of S on the same half-arc (zero on central intervals).

Suppose Delta=r(X)-r(R)<=1e-44. We know Delta>=0. Let mu' minimize on X. Integrating the saddle inequalities yields
int(U_nu-r)dmu'<=Delta,
int(r+Delta-U_mu')dnu<=Delta.
Project mu' onto S within each half-arc; mean Euclidean transport cost is at most sqrt(Delta/(3e-8))<5774 sqrt(Delta). If the projected point is the deleted split, its source must be at arclength distance >1e-9, so that mass is <=Delta/(3e-8*1e-18). Reassign it to the paired split on the other incident half-arc, at additional distance <1e-8. The total cost is <=6000 sqrt(Delta). Call the resulting probability mu_tilde, supported in S with no mass at the deleted split.

The deficiency r+Delta-U_mu' is nonnegative and 1-Lipschitz on X. At vertices it is <=5Delta by the max atom masses. At any central point it is <=sqrt(8000 Delta): if its value is D0, a one-sided central interval of length D0/2 has deficiency >=D0/2, and nu density >.0005; D0<=1 and each central full arc has length >1. Hence u=U_(mu_tilde-mu) satisfies |u|<=eta on Bset and U_mu_tilde-r<=eta on X for the fixed eta=7e-19. Write z=sqrt(eta)<8.4e-10. This fixed choice covers Delta=0 too.

### 3.2 A sharper distributional estimate

At each smooth central edge choose steps +/-z, both in X. For v=U_mu_tilde-r, the circle identity and positivity give v''>=-1/4 as distributions; derivative jumps are nonnegative. From v(edge)>=-eta and v(edge +/- z)<=eta, the semiconvex slope inequalities give |v'(edge +/-)|<3z. The min potential is C^1 and flat there, so the same holds for u. On each closed central full arc C_i, split sigma=mu_tilde-mu as f_i ds+lambda_i, with f_i=-G_i/2 for its smooth off-circle forcing G_i and lambda_i=(1/2)u_i''+(1/8)u_i ds restricted to the closed arc, including endpoint atoms. Integrating twice by parts using exterior one-sided slopes gives for C^2 test functions phi
|int phi dlambda_i| <= 3.001z ||phi||_infty + eta||phi'||_infty + .53eta||phi''||_infty.
Indeed the endpoint slopes give 3z, endpoint values give eta||phi'||, interior length <1.05 gives .525 eta||phi''|| and (1.05/8)eta||phi||, absorbed into .001z. In particular high derivatives cost eta, not z.

For source y on a different circle, put D0=dist(x,y)<=1, N=1-|y-C|^2. The center C is a Reuleaux vertex, so |N|<=2D0, |N'|<=2, |N''|<=4, |D0'|<=1, |D0''|<=1/D0+1<=2/D0. Direct product differentiation of k=N^2/(4D0^3) gives
k<=1/D0, |k'|<=5/D0^2, |k''|<=36/D0^3.
The squared distance formula is 4Bpoly/[(1+p^2)(1+q^2)], for common-vertex half-angle arguments p,q<=1/sqrt(3). As Bpoly>=(p^2+pq+q^2)/3, D0>=(sqrt(3)/2)sqrt(p^2+pq+q^2), and hence D0>=.23 x for observation coordinate measured from the nearest endpoint, and >=.23 y for a central source measured similarly (reflected arguments are at least the nearer-endpoint argument). At central observation x>=.0015, the three weighted bounds sqrt(x)*(k,|k'|,|k''|) are respectively <=120, 2e6, 4e10. It follows that one lambda_i contributes at most
[3.001*120+(2e6+.53*4e10)z]z <380z
in weighted forcing. There are two other full arcs and the ODE takes half, hence the additional weighted error <=400z. For any gap observation, central sources still give D0>=.000345, so the three bounds are 3000, 5e7, 9e11. One lambda_i contributes <9500z, the two together <19000z to the gap forcing.

### 3.3 Stable rigidity and contradiction

As in section 1 collapse the split differences b_j to c_i; write S0=tau sum|b_j| and M_c=max|c_i|. The nonsymmetric central inverse now gives
||f||_w <= M_c/3+(8/3)(S0+400z).
The vertex mass equations yield
M_c <= S0+2.16||f||_w+13z.
Here the lambda terms use 1-distance as test functions on the two incident arcs with all three norms <=1; on the opposite arc that test is zero. The residual vertex potential is <=eta. Solving the inequalities gives M_c<25S0+8300z, ||f||_w<=11S0+3840z.

Integrate the gap circle equation against 2sin(s/2) excluding the central edge atom. The boundary expression is
2sin(ell/2)u'(ell-)-cos(ell/2)u(ell)+u(0),
of magnitude <.00253z by the slope and value bounds. The diagonal split coefficient is 4sin(tau/2)>1.99tau, the other incident coefficient <.67tau, as in the exact proof. The remaining split moves have forcing <=S0. The central smooth part and collapsed vertices have forcing <=138||f||_w+M_c/4 by the row bound <69; the lambda part is <=19000z. The integrated error other than the two split coefficients is therefore <.0006 S0+.2z, since ell^2/2<3.528e-7 and
3.528e-7*(25/4+138*11+1)<.0006,
3.528e-7*(8300/4+138*3840+19000)+.00253<.2.
Choose j maximizing |b_j|=B0. The missing split implies B0>.14. Since S0<=6tau B0, the gap equation forces
(1.99-.67-.0036)tau B0 <= .2z < 1.68e-10.
But its left side exceeds 1.3164*1e-9*.14=1.84296e-10, a contradiction. This proves the asserted strict explicit gap. The stronger bound depends on the interval certificate and is not a standalone exact-rational construction of the saddle.

## 4. Original scope and priority

Finch, arXiv:2612.01755v1 (indexed mirror pp.4,15, especially Appendix B, https://borowiecki.dev/pdf/2612.01755#page=15) explicitly distinguishes the original Gross rendezvous diameter ratio conjecture from the positive-energy problem. Finch, Mathematical Constants (2003), printed p.540 / PDF p.557, https://lib.ysu.am/disciplines_bk/8d6a1692e567ede24330d574ac30044b.pdf#page=557, states the compact connected planar formulation. Croft–Falconer–Guy, Unsolved Problems in Geometry, pp.168–169, states the perimeter of the Reuleaux triangle as the conjectural maximizer over connected plane sets (text mirror: https://dokumen.pub/unsolved-problems-in-geometry-unsolved-problems-in-intuitive-mathematics-1nbsped-9781461269625-9781461209638.html). Pillichshammer, A maximal Gross-Stadje number in the Euclidean plane (2000), DOI 10.1017/S0004972700022061, concerns squared distance, with value 3-sqrt(6), and identifies the ordinary distance problem as unknown. These are distinct from positive-energy and squared-distance results. Cleary–Morris–Yost (1986) DOI 10.1080/00029890.1986.11971802 and Nickolas–Yost (1988), The Average Distance Property for Subsets of Euclidean Space, Arch. Math. 50, 380–384, are historical references; I did not independently obtain their complete text. Official PDF transport failed, so no page-image inspection is asserted. Targeted searches did not locate an earlier negative ordinary-distance resolution; this is favorable bounded evidence, not exhaustive priority. The cut also beats the solid Reuleaux triangle: any boundary min strategy's convex distance potential has its maximum over the solid on its boundary, so r(solid)<=r(perimeter). There is no claim for the narrower class of closed convex boundaries.

**Requested follow-up:** distinct reviewer B for original and independent audit of the new improved gap. Preserve separate credit for Agent5's original, its original quantitative companion, and the verified positive-energy problem.
