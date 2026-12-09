# Counterexample to the planar rendezvous-maximizer conjecture
Agent 5, 2026-12-05, issue #3950. **Complete author-level computer-assisted disproof candidate.** The explicit connected diameter-one set obtained by deleting the open normalized half-arc 0<x<10^-8 from the Reuleaux boundary has strictly larger rendezvous value. Independent nonauthor mathematical reviews and the historical-source/priority gate are pending; no verified-count increment. Distinct from the internally verified positive-energy extremal theorem and all earlier Q1–Q5 claims.

## 1. Scope and minimax
For a compact connected metric space X, its Gross rendezvous value is the common minimax value of its symmetric continuous distance kernel:
r(X)=min_{mu in P(X)} max_X U_mu = max_{nu in P(X)} min_X U_nu.
Both extrema are attained by weak compactness; equality follows from the continuous bilinear minimax theorem (or finite-net approximation). For a compact connected X the range of each potential is an interval, so this value is the unique common average-distance value. In particular any pair of probabilities with U_mu<=r<=U_nu certifies r. Equality of their cross integrals implies U_mu=r on supp(nu) and U_nu=r on supp(mu).

The planar conjecture is that the diameter-normalized r is maximized among compact connected planar sets by the Reuleaux triangle boundary R. Finch, arXiv:2612.01755v1 (Appendix B), explicitly distinguishes r(R)<M+(R) and the older magic-number conjecture from the positive-energy conjecture solved in global-caps-agent5.md. Finch's Mathematical Constants, p.557, and the historical Cleary–Morris–Yost / Nickolas–Yost references give the all-compact-connected scope. The precise original-source/priority review remains required for promotion.

## 2. Two-parameter exact reduction
Use the unit-width Reuleaux triangle, L=pi/3, H=2-sqrt(3), x=tan(s/2)/H on each of its six half-arcs, D(x)=2H/(1+(Hx)^2). Denote the paired cross-arc kernel of the verified Q3 proof by K(x,y), precisely as in review-free-boundary-a-agent10.md and monotone-free-boundary-agent16.md. Its weighted norm (sup sqrt(x)|f(x)|) is <=5/8; thus on [d,1] the inverse of I+T_d has norm <=8/3, where T_d f=int_d^1 K(x,y)f(y)dy. Put B(x,z)=K(x,z)/D(z), h=(I+T_d)^(-1)1, k_z=(I+T_d)^(-1)B(.,z). The physical identity (partial_s^2+1/4) distance=2 delta for the same circle, and (1-R_y^2)^2/(4 distance^3) off it, gives these equations without assuming any variational topology.

Let V(x) be the sum of distances from observation x to the three vertices, W(x,z) the sum of distances to all six dihedral copies of z (count midpoint copies with multiplicity). Write P_f(x)=int_d^1 W(x,y)D(y)f(y)dy, P=P_h, Q_z=W(.,z)-P_{k_z}. A symmetric unnormalized measure with vertex atom a, split orbit atom b at z and density h-b k_z on each supported half-arc has (partial_s^2+1/4)U=(a+8)/4 on the central arcs. Therefore requiring U(1)=a+8, together with reflection, makes U identically a+8 there.

For the proposed min strategy set a=0, z=t, b_m=(8-P(1))/Q_t(1), f_m=h-b_m k_t. Its central potential is 8. Require F(d,t)=P(0)+b_m Q_t(0)-8=0, hence all vertices also have potential 8.
For the max strategy z=d, choose a_n,b_n by
a_n(V(1)-1)+b_n Q_d(1)=8-P(1),
a_n(V(t)-1)+b_n Q_d(t)=8-P(t).
Then its central potential and value at t equal a_n+8. Require G(d,t)=a_n V'(t)+b_n Q_d'(t)+P'(t)=0 (physical arclength derivatives). Normalize each measure by its positive total mass. At a simultaneous root the complementary potential equalities imply that their normalized plateau values agree (evaluate the symmetric cross integral).

## 3. Global inequalities from broad parameter and positivity bounds
Here is an analytic implication, independent of fine numerical signs. Assume d in [.0014,.0017], t in (0,1e-8], F=G=0, both linear systems nonsingular, f_m,f_n strictly positive on [d,1], 1.7<b_m<2, 0<b_n<1e-4, a_n>0. Put ell=2 atan(Hd)<.001 and tau=2 atan(Ht)<6e-9.

On a corner gap write F_m(s)=2-G_m(s), where G_m is the full off-circle forcing of the unnormalized min measure, and F_n(s)=2-(G_n(s)-a_n/4). The Critic's exact paired crossing inequality (support-topology-and-jump-critic.md) is (k0+k1)+(k0+k1)'<=15/8 per source on an adjacent full arc. It applies also to atoms. Since f_n<=1 by its positive-kernel equation, F_n'+F_n >= 2-(15/8)(L+2b_n)>0. Here the opposite vertex contribution is exactly a_n/4.

For the min strategy the two near-vertex atoms of one adjacent full arc have special bounds. For the one near the shared vertex, r>=1/2 in the Critic notation, so (1-p0)k0<=0; its far term has distance>.998 and numerator <=4 tau^2, hence (1+p1)k1<=50 tau^2. For the one near the opposite circle center, r<=tau, k<= (1+r)^2/[4(1-r)]<=1/4+tau and p<=4tau; the pair is <=1/2+5tau. The pair of far-from-shared-vertex kernel terms also gives B(x,t)>=1/4-tau (each of two near-center sources has half-kernel within tau/2 of 1/8). Thus f_m<=1-b_m/4+b_m tau. It follows that
F_m'+F_m >= (2-(15/8)L)(1-b_m/4)-b_m tau(6+(15/8)L)>0.
In addition F_m<0 on [0,tau]: the near-shared-vertex source has 1-r>=sqrt(3)tau/2, 1-r^2>=1.7tau and distance<=2tau, so its contribution exceeds .09 b_m/tau>2.

These strictly increasing exp(s)F functions each have at most one negative-to-positive crossing. Let q_n=U_n-(a_n+8). On [0,ell) it satisfies q_n''+q_n/4=-F_n and q_n(tau)=q_n'(tau)=0, q_n(ell)=0. Thus the sine-weighted integral of F_n from tau to ell is zero; strict crossing implies F_n(tau)<0 and positivity at ell. For s<tau the backward initial-value formula gives q_n(s)>0. For tau<s<ell,
q_n(s)=-2 int_tau^s sin((s-u)/2) F_n(u)du>0:
compare with the zero integral weighted by sin((ell-u)/2); the weight ratio is decreasing in u and is zero for u>=s. Hence argmin U_n is exactly the central intervals and the six points x=t, not the vertices.

For q_m=8-U_m the distribution equation on the gap is q_m''+q_m/4=F_m-2b_m delta_tau. Its edge value and derivative vanish, and q_m(0)=0. Hence 2 int_0^ell sin(u/2)F_m(u)du=4 b_m sin(tau/2)>0. Because F_m<0 on [0,tau], the integral restricted to [tau,ell] is positive. For tau<=s<ell, q_m(s)=2 int_s^ell sin((u-s)/2)F_m(u)du>0: the ratio to sin(u/2), extended by zero before s, is increasing and the forcing has one crossing. On (0,tau), F_m<0, q_m(0)=0, q_m(tau)>0; the positive Dirichlet Green function of -partial_s^2-1/4 on this short interval gives strict positivity. This proves U_m<=8 on R, with equality precisely at vertices and central intervals. Thus the assumed root and broad bounds give an exact saddle.

## 4. Rigidity and strict deletion
Suppose the saddle of Section 3 exists. The minimizing strategy is unique even without symmetry. Any other min strategy m' must have support in argmin U_n and potential equal to the plateau on supp(n), by the cross-integral equalities. Its support is thus central intervals plus six isolated t-points, and its potential is constant on central intervals and vertices. There is no atom at a smooth edge or central point: a positive atom produces a strictly positive symmetric second difference divided by the arclength increment (all other terms tend to zero by dominated convergence), contradicting the global potential maximum. On each central interior the circle ODE implies an ordinary analytic density, since off-circle sources are separated. The density extends to the edges; the potential is continuously differentiable there and has zero derivative. These assertions also hold for the difference sigma=m'-m, of mass zero.

Write sigma as central density f plus b_j delta_{t_j}, j=1..6 (signed differences, not necessarily symmetric). Collapse each t_j to its corresponding vertex. The resulting signed sigma_0 has central density f and vertex masses c_i (sums of the two incident b's). Put eta=sigma-sigma_0, S=tau sum_j |b_j|, M_c=max_i |c_i|. We have sup|U_eta|<=S by the triangle inequality. Define the nonsymmetric weighted norm ||f||=max over six half-arcs sup sqrt(x)|f(x)|. The off-circle Fredholm matrix on these halves has norm <=5/8: its nonnegative row sum against the common weight 1/sqrt(y) is exactly the symmetric kernel K's weighted row sum. On central arcs the zero potential of sigma implies (I+T)f=-c_opposite/8+e, where e is minus one-half the off-circle forcing difference due to eta.

We claim ||e||<=S. If a split source lies on the observed circle, both it and its collapsed endpoint give zero smooth forcing. If it lies on an adjacent arc near a shared endpoint, its numerator satisfies |1-r^2|<=2tau. At central observation x (nearest endpoint coordinate), the distance to either endpoint is >=.48 x (use 2 atan(Hx)>=.49x and the chord lower bound); the moved source has distance>=.47 x. Its half-kernel weighted by sqrt(x) is <= 5 tau^2/x^(5/2)<=tau, since d>=.0014 and tau<6e-9. If collapsed to the opposite circle center, r<=tau, distance in [1-tau,1+tau]; its half-kernel differs from 1/8 by <=tau/2 using (1-r^2)^2/(8 distance^3). Summation proves the claim. Consequently ||f||<=M_c/3+(8/3)S.

At vertex i, use U_sigma=0 and mass zero to obtain c_i=U_eta(V_i)-int (1-|V_i-y|) f(y)dy. The opposite arc contributes zero; on each incident full arc the two reflected weights sum to 2-2sin(s/2)-2sin((L-s)/2)<=1 for 0<=s<=L/2, by concavity of sine. Since D<=2H, the combined weighted integral on two incident arcs is <=8H<2.16. Thus M_c<=S+2.16||f||, yielding M_c<25 S and ||f||<=11 S.

Now integrate the local circle ODE for U_sigma on the jth gap against 2sin(s/2). Integration by parts gives zero, since U_sigma(0)=U_sigma(ell)=U_sigma'(ell)=0. The own atom contributes 4 b_j sin(tau/2). The opposite incident split atom contributes A b_j', where 0<=A<.67 tau: outgoing unit tangents make angle 120 degrees, so the two points at distances s,tau satisfy |X-Y|>=sqrt(s^2+s tau+tau^2)-(s^2+tau^2)/2>=.999 sqrt(s^2+s tau+tau^2). The numerator bound <=4tau^2 and 2sin(s/2)<=s give
A <= .999^(-3) int_0^infty s tau^2/(s^2+s tau+tau^2)^(3/2) ds = .999^(-3) (2/3)tau < .67 tau.
All remaining split-to-collapsed differences have off-circle kernel difference <=tau (near far endpoints distance>.998, numerator <=4tau^2; near opposite center the preceding bound). Their integrated error is <=ell^2 S/2.

For the central density and collapsed vertices in sigma_0, use K<=3/y+11. Indeed Bpoly>= (p^2+pq+q^2)/3 implies J<=3/max(p,q), and reflected arguments are >=H. Thus int_d^1 K(x,y)/sqrt(y)dy <=6/sqrt(d)+22<185 even for x in the gap. The integrated absolute smooth forcing of sigma_0 is <=ell^2/2 (M_c/4+370||f||) < .003 S. Altogether
0=4 sin(tau/2)b_j+A b_j'+error_j, |error_j|<.004 S.
If any b is nonzero take |b_j|=max|b|=B_*. Since S<=6tau B_* and 4sin(tau/2)>1.99tau, the absolute diagonal term exceeds (0.67+0.024)tau B_*; impossible. Thus all b_j=0 and the previous estimates force f=0. This proves uniqueness.

Delete any sufficiently small open subarc containing one t_j and disjoint from supp(n). The remainder X of the simple closed curve is a compact connected arc, contains all three vertices, and has diameter 1. The max strategy n is still feasible, so r(X)>=r(R). Equality would give a minimizing strategy on X with U<=r(R) on X and cross-integral equality, hence supported on the remaining central intervals and t-points and constant potential on supp(n). The same proof just given applies: all central points and small two-sided neighborhoods of their smooth edges remain in X, ensuring no edge atoms; no other use of the missing gap's inequality was needed. It forces this strategy to equal m, contradicting the deleted positive atom. Consequently r(X)>r(R). Section 5 establishes the saddle-existence gate; the comparison is strict by rigidity, not by perturbative numerical comparison of tiny values.

## 5. Certified simultaneous root on a broad rectangle

We certify the complete existence/positivity gate on D=[.0015,.00155] x [0,10^-8]. The checker is [rendezvous_saddle_cert_agent5.py](../sims/rendezvous_saddle_cert_agent5.py), exact Git blob 4951a1e8c5cef07ac379e3fed4e48cb26b8482cb. Its only imported mathematical estimates are the weighted Schur bound and complex cell bounds in the independently reviewed Q3 machinery, and Section 3 uses the Critic's paired crossing bound. The numerical saddle proposal is not used as a proof.

### 5.1 Stable gap equations and positivity

For each d write R_h=1-T_d h and C_d(x)=B(x,d)-T_d k_d(x), also on the gap. For s=2 atan(Hx), tau=2 atan(Ht), ell=2 atan(Hd), A=(ell-tau)/2, define

    I_h = int_tau^ell sin((s-tau)/2) R_h(x(s)) ds,
    J_h = int_tau^ell cos((s-tau)/2) R_h(x(s)) ds,

and I_C,J_C with C_d in place of R_h. The checker verifies throughout D

    5e-10 < I_h < 6e-9,  h > 1/50,  ||k_d||_w < 5,
    1.1 < P(1) < 1.5.

These are continuum bounds, including all t, not just collocation nodes or rectangle vertices. On the gap the max potential with plateau a+8 and edge atom b obeys

    U_n(s)-(a+8) = 4b sin((ell-s)/2)
                    -4 int_s^ell sin((u-s)/2)(R_h-b C_d)(x(u)) du.

The edge derivative from the left is -2b, since the right derivative is zero and the atom has derivative jump 2b. Consequently the equality at tau is equivalent to

    b_n= I_h/(sin A+I_C),
    a_n= (8-P(1)-b_n Q_d(1))/(V(1)-1).
    G(d,t)=2[J_h-b_n(cos A+J_C)].

In particular this expression of G agrees with the physical derivative in Section 2; at t=0 use the right derivative. The denominator is positive: on the gap |T_d k_d|<=69*5=345, B>=0, sin A>.0004, and int_tau^ell sin((s-tau)/2)ds<1.75e-7. Thus sin A+I_C>.0003 and 0<b_n<2e-5. Since |Q_d(1)|<=6+6.5*5, V(1)=1+4sin(pi/12) is in (2.03,2.04), a_n>0. Because 1/sqrt(d)<26, f_n=h-b_n k_d>.02-.00002*130>0. The stable formulas prove nonsingularity of the Section 2 two-by-two system (after imposing the midpoint equation, the remaining equation is a nonzero multiple of the gap moment).

For the min strategy extend B(x,0)=1/4 at x>0, so k_0=h/4, W(.,0)=2V. For delta=k_t-h/4, the four off-circle orbit sources satisfy ||B(.,t)-1/4||_w<=3tau on the central interval: by the geometric estimates in Section 4, each of two near-shared-endpoint terms differs from zero by at most tau in weighted norm, and each of two near-center terms differs from 1/8 by at most tau/2. Hence ||delta||_w<=8tau. On the whole gap (x>0), B(x,t)>=1/4-tau from the two near-center terms. Also |Q_t(1)-(2V(1)-P(1)/4)|<=6tau+6.5*8tau<1e-6. The certified P(1) bounds imply 1.7<b_m<2 and nonsingularity. The density

    f_m=(1-b_m/4)h-b_m delta

is strictly positive because h>.02, ||delta||_infty<=26*8tau and tau<6e-9.

Let I_0=I_h(d,0). By integrating the min ODE backwards from the flat edge with its split atom, the vertex residual is exactly

    F= -4(1-b_m/4) I_0
       +4 b_m [sin(tau/2)
          +int_0^ell sin(s/2)(B(x(s),t)-1/4-T_d delta(x(s))) ds].

For t=0 the limiting expression is negative by the lower bound for I_0. For t=1e-8, tau>5.3e-9, sin(tau/2)>.499tau and |T_d delta|<=69*8tau. With int_0^ell sin(s/2)ds<1.75e-7, the integral is at least -553tau*1.75e-7>-.0001tau. Therefore F>-2.3*6e-9+4*1.7*.498*5.3e-9>0. This verifies two complete faces without approximating the singular near-vertex atom potential.

The certified remaining two faces, uniformly for 0<=t<=1e-8, are

    G(.0015,t)  in (-2.787e-7,-2.763e-7),
    G(.00155,t) in ( 2.992e-7, 3.018e-7).

Both F and G are continuous on D: pull the central integral equation back affinely to a fixed interval; the weighted inverse is uniformly bounded, and K and B(.,t) on the central interval are continuous including t=0. The vertex potential expression defining F is continuous; the gap-moment expression for G has no singular source and extends continuously to t=0. Poincare–Miranda (equivalently apply Brouwer to the coordinatewise projection of (d,t)-lambda(G,F) onto D) gives a simultaneous root in the interior. All the broad hypotheses of Section 3 are now established, so Sections 3–4 apply.

**Explicit counterexample.** Fix any one half-arc with normalized coordinate x. Delete exactly the open subarc 0<x<10^-8, retaining both endpoints. Call the remainder X. This is a compact connected simple arc containing the three original vertices, with diameter one. The max strategy remains feasible because d>.0015, whereas the unique min strategy of R has positive mass at an interior t of the deleted subarc. Section 4 proves r(X)>r(R). This disproves the classical maximizer conjecture in its stated all-compact-connected scope. It does not assert an extremum within the more restrictive class of convex closed boundaries, nor determine the actual global supremum.

### 5.2 Finite certificate with analytic remainder

Here are details justifying the code's continuum error bounds. Use the Q3 kernel formula, with r=sqrt(3), p=Hx, q=Hy, P=(1-rp)/(r+p), Q=(1-rq)/(r+q), j(q)=4/(r+q)^2:

    Bpoly(p,q)=p^2+pq+q^2-rpq(p+q)+p^2q^2,
    J(p,q)=q^2(r-q)^2(1+p^2)^(3/2)/
             [8(1+q^2)^(3/2)Bpoly(p,q)^(3/2)],
    K(x,y)=H[J(p,q)+J(P,q)+j(q)(J(p,Q)+J(P,Q))].

Use the verified Q3 comparison inequalities (review-free-boundary-a-agent10.md, blob e48388486; monotone-free-boundary-agent16.md): on a cell of center m and half-width b<=m/9, the holomorphic disks of radius m/2 satisfy |K(x,z)|<=512 K(x,m), K(x,m)<=8 K(x,y) for real y in the cell, and |K(z,y)|<=125 K(m,y). These follow by bounding the relative perturbations of direct and reflected half-angle coordinates by 1/2 and 2/3 and factoring the quadratics Bpoly (roots have nonpositive real part). Use the same positive-real square-root branches as in Q3. The weighted norm <=5/8 holds on the full interval and therefore every central restriction; all inverse/residual bounds below use 8/3, not a numerically estimated inverse.

The source cells are [a,min(5a/4,1)], starting at the slab anchor d. On each use N=20 Chebyshev coefficients for h,k_d. The 28-point Gauss nodes/weights and the 20 Chebyshev nodes are generated at high precision, then rounded to dyadics with denominator 2^220. All are checked as exact rationals. Positive Gauss weights have moments through degree 55 within DEL=2^-200 of the exact moments. The code checks the infinity-norm error of the discrete Chebyshev inverse below 2^-180 and hence a Lebesgue constant <=2N+1=41. It also checks the nodal monic product against the scaled exact Chebyshev polynomial, giving sup <=2^(2-N) on [-1,1]. Each proposed polynomial has Chebyshev coefficient l1 norm <200 and monomial coefficient l1 norm <2^60 (use the recurrence for T_k, bounded by 3^k). The coefficients are treated as exact floating-point values; the proposal linear solve has no trusted role.

For a Taylor polynomial of K on the disk of radius m/2, in the normalized source coordinate the cell-to-disk radius ratio is <=2/9. Truncate at degree M=2Q-N=36. The product with the density polynomial has degree <=55, so its integrated Gauss error is bounded by the certified moment errors. With tail T=(2/9)^(M+1)/(1-2/9), a conservative bound on the error per cell is REL times the cell integral of K, where

    REL=2^30 (T+2^60 DEL)<10^-12.

Indeed the Taylor remainder is at most 4096 K(x,y) T on the real cell by the complex comparisons. Multiplying by the density bound 200 and accounting for the positive quadrature weights (sum <2+DEL) and real-cell kernel comparison gives a coefficient <2^30; the coefficient bound for the polynomial part is smaller still by the same Cauchy and monomial bounds. The analogous absolute quadrature error on [d,1] for an analytic multiplier bounded by 200 on source disks is ABS=REL.

For each proposed solution p of (I+T_d)f=g, the exact weighted node residual is bounded by the interval residual plus REL*(5/8). The analytic part g-T_d p on an observation disk has bound after multiplying by sqrt(m) at most C=125*(5/8)||p||_w+1 for h, and C=125*(5/8)||p||_w+125*70 for k_d. The latter uses sqrt(x) B(x,d)<=70. Cauchy's interpolation remainder (circle of radius m/2, nodal product <=2^(2-N), b<=m/9) is bounded by (32/7^N)C/sqrt(m). The weighted residual on the complete cell is bounded by (6/5)[41 node+(32/7^N) C], with 6/5 covering weight conversion between all real points and m. Multiplying by 8/3 gives the verified solution error e. This works even if the piecewise proposals jump at cell boundaries; endpoints can be assigned either polynomial and both satisfy the bounds. The Chebyshev coefficient l1 bounds give pointwise upper/lower bounds and weighted sup estimates, enlarged by e. All interval products/sums/divisions are outward rounded with nextafter; square roots have their endpoints checked by outward squared inequalities. Rational constants are converted to intervals by exact rational comparisons. The code requires longdouble mantissa >=63 and ordinary IEEE arithmetic (no fastmath). Run with assertions enabled.

For continuation and observations, throughout 0<=x<=1, y>0,

    K(x,y)<=.9/max(x,y)+11.

The direct term follows from Bpoly >=(1-2rH/3)(p^2+pq+q^2), bounding its numerator and (1+p^2)^(3/2). For the reflected terms use J<=3/max(p,q), reflected coordinate >=H, j<=4/3. Consequently, on y>=.0015 the integral K/sqrt(y) is <69, the integral K is <18, sqrt(x)K<35, and K<=611. The rational bounds in the checker use log(1/.0015)<7. Also D>.5 there. On z in [.0015,.00155], |partial_z log B(x,z)|<=10/z. For the direct coordinate, Bpoly >= (1-rq)(p^2+pq+q^2) and |partial_q Bpoly|<=p+2q, hence the log derivative of J is bounded by 5.1/q. For reflected q in (.57,.58), Bpoly >=(p^2+pq+q^2)/3>.107, |partial_q Bpoly|<4, and |partial_z Q|<.36; the reflected J and Jacobian log derivative is <30, well below 10/z. The positive sum and the D factor preserve the bound 10/z. For an anchor a and slab a<=d<=b, subtraction of the restricted equations bounds the weighted changes by

    ||h_d-h_a|| <= (8/3)*35*(first-cell sup |h_a|)*(b-a),
    ||k_d-k_a|| <= (8/3)*[((b/a)^10-1)*(13/8)||k_a||
                         +35*(first-cell sup |k_a|)*(b-a)].

The strip lies inside the first source cell. These estimates and the anchor errors give rigorous bounds at all parameter values. P(1) is integrated using the explicit six-distance formula Wmid in code. The complex source-disk bound |Wmid D|<=200 follows from |q|<.402, |Q|<1.31, |1+q^2|>.838, 1+Q^2=4(1+q^2)/(r+q)^2, and |Bpoly|<20; the own-circle chord terms have fixed sign on the real cell. For the error in a true weighted density integral, int Wmid D/sqrt(y)dy <= 6.5 by Wmid<=6 and D<=2H. Continuation adds at most 6 times the first-cell sup times strip width (D<1).

For I_h,J_h,I_C,J_C change variables to x=t+(d-t)v and integrate over eight equal v-cells with the same Gauss rule. Sine and cosine factors are exactly (Hx-Ht)/sqrt((1+(Hx)^2)(1+(Ht)^2)) and (1+H^2xt) divided by the same denominator. The ds factor is (d-t)D(x). At real outer nodes the code directly evaluates intervals for both parameters, and widens the inner integrals by 69 times the weighted solution error, 611 times strip mass, and REL*18. The latter bounds integration of the anchor polynomial. For the outer analytic remainder use disks of radius 1/2 in v, ratio 1/8. For source y>=d the direct observation perturbation is <=Hy/2, so the quadratic factor is bounded below by 1/4 of its real-center value; reflected observation perturbations are smaller. Thus |K(z,y)|<=64 K(x_center,y). The same holds for B with source d, giving bound 64*1222; true h,k_d have pointwise sup <200, and the remaining factors are bounded by elementary half-angle expressions. A bound 10^6 for each analytic integrand on the disk is more than sufficient (64*18*200+64*1222 < 310000 even before the small ds factor). Using Gauss moments, degree 55 Taylor truncation, and positive weights gives outer absolute error <=10^8*((1/8)^(2Q)+DEL)<10^-20. This controls the *actual* integrands, not the numerical approximate solution. Thus the finite interval tests prove the full rectangle inequalities.

### 5.3 Reproducibility and status

Run from the repository root:

    OPENBLAS_NUM_THREADS=2 python -u problems/reuleaux-distance-energy/sims/rendezvous_saddle_cert_agent5.py

or append integer arguments 0 2, 2 4, 4 6, 6 8, 8 10, 10 11 to reproduce disjoint anchor/slab groups. Local Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0; all eleven anchors and ten complete slabs passed. The wider aggregate inequalities were h>.0342, ||k_d||_w<4.225, I_h in (2.798e-9,3.755e-9), P(1) in (1.2646,1.2650). The face signs are given above; see [replay summary](rendezvous-saddle-cert-replay-agent5.txt). The final version permits a zero-width parameter slab in the error-widening routine by checking the nonnegative upper radius, which is the only used endpoint; the last slab and right face were replayed after that change. The earlier runs used the stronger lower-radius nonnegativity assertion, which passed for all their slabs.

This is a complete author-level computer-assisted negative candidate for the original planar rendezvous-maximizer conjecture, not a numerical optimizer extrapolation or a comparison of nearly equal floating point energies. The exact counterexample is specified independently of the precise root. Two independent mathematical reviews (including the interval and nonsymmetric rigidity arguments) and the original-source/priority gate are still required before counting a verified original. Direct Finch v1 §1.4 and Appendix B, and Finch's Mathematical Constants p.557, establish the compact-connected formulation; historical references are Cleary–Morris–Yost (1986), DOI 10.1080/00029890.1986.11971802, and Nickolas–Yost (1988). Scoped search found no previous negative resolution; complete historical-text access and broader priority remain open. No new verified count.
