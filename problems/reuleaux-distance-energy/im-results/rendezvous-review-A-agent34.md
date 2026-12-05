# Independent review A34: planar rendezvous-maximizer conjecture

**Verdict: ACCEPT original negative candidate.** Independent nonauthor review of Agent5's exact proof blob e1519e50e063a9085044d4e48ab065696e91fbad and checker 4951a1e8c5cef07ac379e3fed4e48cb26b8482cb at 25541ae031b8404bd4b856b48e5f86e70326312c. The entire two-parameter existence certificate was reconstructed in an independently implemented interval checker, with distinct polynomial basis, quadrature and parameter mesh. The restricted weighted Schur bound is also independently verified. The minimax, all-gap strict inequalities, nonsymmetric rigidity and exact deletion argument below independently reconstruct the mathematical proof. Source scope and scoped priority are favorable. This is one nonauthor ACCEPT, not a promotion; a second distinct independent review is required. The result is distinct from positive-energy Conjecture 1.3.

New quantitative companion (author-level, separate review needed): on the **same explicit cut** X,
r(X)-r(R)>10^-54, improving the author's deliberately conservative 10^-310 (robustness blob f39252ac24b2adccea64567ca7d43a29b5e4a97c). The new proof uses a quadratic distance-to-support barrier, expected-distance transport, and substantially improved derivative estimates for the off-circle forcing. The weak quantitative statement of the older companion follows in particular. No additional original count.

## 1. Exact original and priority

Croft, Falconer and Guy, *Unsolved Problems in Geometry*, Springer (1991), G1, “Magic numbers”, pp. 168–169, states the conjectured Reuleaux-perimeter maximum in the class of compact connected planar sets of fixed diameter. Accessible full-text transcription of G1 and the publisher record https://link.springer.com/book/10.1007/978-1-4612-0963-8 independently confirm the classical problem. Finch, *Mathematical Constants*, p. 557, and Finch arXiv:2612.01755v1 §1.4 and Appendix B distinguish the Gross rendezvous extremum from the positive-energy maximum and still describe the planar maximum as conjectural. Historical references include Cleary–Morris–Yost, DOI 10.1080/00029890.1986.11971802, and Nickolas–Yost (1988). I could access the indexed primary text and G1 transcription, not inspect the original 1986/1988 full-text page images. Targeted searches for the conjecture, magic number, Reuleaux perimeter and planar rendezvous maximum found no prior negative resolution. This is favorable scoped priority, not an exhaustive historical-priority assertion.

The counterexample need not be convex or a closed curve: connected compact sets are the stated class. Section 6 also verifies that the cut beats the solid Reuleaux triangle, and yields polygonal and positive-area counterexamples. No assertion is made for convex bodies or convex boundaries only.

## 2. Geometry and continuous saddle

Let R be the unit-width Reuleaux boundary. For compact connected X and probability measures, let U_mu(x)=int |x-y| dmu(y). The bilinear continuous minimax theorem gives r(X)=min_mu max_X U_mu=max_nu min_X U_nu, with both extrema attained by weak compactness. This is the rendezvous number: empirical equal-weight measures are dense, and each continuous potential has interval image on connected X; the minimax equality gives the common number for all empirical measures and uniqueness. Any probabilities mu,nu satisfying U_mu<=r<=U_nu give a saddle. Complementarity follows by integrating the cross potential, and forces equality at every support point of the opposite measure.

Put L=pi/3, H=2-sqrt(3), x=tan(s/2)/H on one half-arc, D(x)=2H/(1+(Hx)^2). For p=Hx, q=Hy, the adjacent-arc coordinates at a common vertex can be taken as
X(p)=((p^2+sqrt(3)p)/(1+p^2),(sqrt(3)p^2-p)/(1+p^2)),
Y(q)=(2q^2/(1+q^2),2q/(1+q^2)).
Their squared distance is 4Bpoly(p,q)/[(1+p^2)(1+q^2)], with
Bpoly=p^2+pq+q^2-sqrt(3)pq(p+q)+p^2q^2.
The deficit of the source's squared radial distance from the observed circle center is 2q(sqrt(3)-q)/(1+q^2). Differentiating distance in observation arclength gives
(D_s^2+1/4)|X(s)-Y|=2 delta_Y(s) on the same unit circle (distribution sense), and k=(1-R_Y^2)^2/(4|X-Y|^3) off it.

For symmetric density the half off-circle forcing operator in normalized coordinates is T_d f=int_d^1 K(x,y)f(y)dy, where, with r0=sqrt(3), p*= (1-r0 p)/(r0+p), q* likewise,

J(p,q)=q^2(r0-q)^2(1+p^2)^(3/2)/(8(1+q^2)^(3/2) Bpoly(p,q)^(3/2)),
K(x,y)=H[J(p,q)+J(p*,q)+4/(r0+q)^2(J(p,q*)+J(p*,q*))].

These formulas count each of the four other half-arcs once. The B notation below means B(x,z)=K(x,z)/D(z), the half forcing from the symmetric six-point orbit. The weighted norm is ||f||_w=sup sqrt(x)|f(x)|, x in [d,1]. Section 3 independently establishes ||T_d||_w<.527<5/8 for d>=.0015; the same bound holds for the six-half-arc nonsymmetric operator, since its positive weighted row sums coincide. The inverse norm is <=8/3.

Define h=(I+T_d)^-1 1, k_z=(I+T_d)^-1 B(.,z). Let W(x,z) be the sum of distances from x to the six orbit points z (with multiplicity at orbit degeneracies), V(x) the sum of distances to the three vertices, P_f(x)=int_d^1 W(x,y)D(y)f(y)dy, P=P_h, Q_z=W(.,z)-P_{k_z}. A symmetric unnormalized measure with three vertex atoms a each, six atoms b each at z, and density h-b k_z on central arcs has U=aV+P+bQ_z. The ODE gives U''+U/4=(a+8)/4 on the central interiors. Reflection supplies zero midpoint derivative; imposing U(1)=a+8 implies the central plateau exactly.

Let ell=2 atan(Hd), tau=2 atan(Ht), A=(ell-tau)/2. Work on d in [.0015,.00155], t in [0,10^-8]. For the min measure take a=0,z=t, b_m=(8-P(1))/Q_t(1), so central U_m=8; define F(d,t)=U_m(0)-8. For the max measure use z=d. Put R_h=1-T_d h and C_d=B(.,d)-T_d k_d on the whole gap. Denote sine and cosine integrals by I_h=int_tau^ell sin((s-tau)/2) R_h(s)ds, J_h with cos, and I_C,J_C similarly for C_d. Solving the ODE backwards from the flat central plateau with edge derivative -2b_n gives
q_n(s)=U_n(s)-(a_n+8)=4b_n sin((ell-s)/2)-4 int_s^ell sin((v-s)/2)(R_h-b_n C_d)(v)dv.
Thus q_n(tau)=0 is equivalent to b_n=I_h/(sin A+I_C). The central equality determines a_n=(8-P(1)-b_n Q_d(1))/(V(1)-1), and q_n'(tau)=G(d,t)=2[J_h-b_n(cos A+J_C)].

Our independent checker verifies, on the **whole parameter rectangle**, h>.02, ||k_d||_w<5, 1.1<P(1)<1.5, 2.8e-9<I_h<3.7e-9; G<0 on the full left d-face and G>0 on the full right d-face. In particular it verifies stronger bounds than needed for the original candidate. For every gap x, K<=.9/max(x,y)+11, hence int_d^1 K(x,y)/sqrt(y)dy<69. Also sin A>.0004, int_tau^ell sin((s-tau)/2)ds<1.75e-7. Positivity of B and the norm of k_d imply sin A+I_C>.0004-345*1.75e-7>.0003, 0<b_n<2e-5. We have V(1)=1+4sin(pi/12) in (2.03,2.04), |Q_d(1)|<=6+6.5||k_d||_w<38.5, so 6<a_n<7. Since 1/sqrt(d)<26, max density f_n=h-b_n k_d>.017.

At t=0, B(x,0)=1/4 (two opposite-center copies), k_0=h/4. Write delta=k_t-h/4. For near-shared endpoint atoms on another arc the central half forcing has weighted norm <=5 tau^2/x^(5/2)<=tau, using source distance >=.47x and radial-square deficit <=2tau. For near-center atoms the half forcing differs from 1/8 by <=tau/2, by the distance interval [1-tau,1+tau]. Two of each give ||delta||_w<=8tau. On the gap the two near-center terms alone imply B(x,t)>=1/4-tau. The midpoint identity Q_t(1)=2V(1)-P(1)/4+error, |error|<1e-6 (orbit transport 6tau and density integral <=6.5*8tau), gives 1.7<b_m<2. Hence f_m=(1-b_m/4)h-b_m delta>.009, and both f_m,f_n<=1 by the positive-operator equation f+Tf=1-bB. They are true positive measures.

The min potential has no edge atom at ell and has a positive atom at tau. Integrating its ODE backwards from the plateau yields, with I_0=I_h(d,0),
F=-4(1-b_m/4)I_0+4b_m[sin(tau/2)+int_0^ell sin(s/2)(B(x,t)-1/4-T_d delta)(s)ds].
At t=0 this is negative. At t=10^-8, tau>5.3e-9 and the integral is >=-(1+69*8)tau*1.75e-7>-.0001tau, while sin(tau/2)>.499tau; even the weaker original bound I_0<6e-9 gives F> -2.3*6e-9+4*1.7*.498*5.3e-9>0. All maps are continuous on the rectangle: affine pullback of [d,1] makes the integral equation a continuous uniformly invertible operator on a fixed interval; the split forcing is continuous there even at t=0, and the potential at 0 is continuous by direct integration. The stable G expression has positive denominator. Poincare–Miranda gives an interior zero F=G=0.

### Global inequalities, independent crossing estimate

For the corner gap of either observed arc, a source on an adjacent arc has radius r in [0,1] relative to the observed center, with r=cos a-sqrt(3)sin a, 0<=a<=L/2; its angle from observation is s+a. The opposite reflected source has angle L-s+a. Write
k(s,a)=(1-r^2)^2/(4 Q(s)^(3/2)), Q(s)=1+r^2-2r cos(s+a),
p(s,a)=3r sin(s+a)/Q(s), so k'=-pk.
For 0<s<=.001, the paired contribution plus its derivative is (1-p_0)k_0+(1+p_1)k_1, where 0,1 refer to s,L-s. It is <19/10 as follows.

If r>=1/2, then a<=1/3 and (1-r)^2<=a (use (1-r)'<=2 and r>=1/2). With z=s+a<8/15, Q_0<=(1-r)^2+r z^2<=z+r z^2 and 3r sin z>=2.7r z>=z+r z^2, so p_0>=1. Since cos(L-s+a)<.501, Q_1>.7, the second term is at most (9/64)(1+30/7)/(.7)^(3/2)<1.5. If r<=1/2, then k_0<=(1+r)^2/[4(1-r)]<=9/8 and a>=.25, so cos(L-s+a)<.3, Q_1>=.91. The second term is <=(1/4)(1+150/91)/(.91)^(3/2)<31/40. The sum is <1.9. This simpler small-gap inequality suffices, without the sharper 15/8 from the previous Critic audit.

Let F_n=2-(G_n-a_n/4), G_n the full off-circle forcing of the max measure. The opposite vertex contribution is exactly a_n/4, two adjacent arcs are reflections, and their full-arc density <=1. Thus F_n'+F_n>=2-1.9(L+2b_n)>.01. For min set F_m=2-G_m. The split source near the shared vertex has p_0>=1 and reflected contribution <=50tau^2 (far distance>.998, numerator <=4tau^2). The source near the center has r<=tau, k<=1/4+tau and p<=4tau; its paired term <=1/2+5tau. Because B>=1/4-tau centrally, f_m<=1-b_m/4+b_m tau. Consequently
F_m'+F_m>=(2-1.9L)(1-b_m/4)-b_m tau(6+1.9L)>0.
For s in [0,tau], the adjacent near-shared source distance <=2tau, radial deficit 1-r^2>=1.7tau, so G_m>=.09 b_m/tau>2; F_m<0.

Both e^s F_n and e^s F_m strictly increase in the gap. For max, q_n''+q_n/4=-F_n and q_n(tau)=q_n'(tau)=q_n(ell)=0. The sine-weighted mean of F_n from tau to ell vanishes. Hence F_n(tau)<0 and there is a single crossing. The backward initial-value formula proves q_n>0 before tau; on tau<s<ell compare the weight sin((s-v)/2) (zero beyond s) with sin((ell-v)/2): their ratio strictly decreases with v, so the shorter weighted integral is negative. Thus q_n>0 there too. Its exact zero set is the central intervals and the six points t, not vertices.

For min, q_m=8-U_m satisfies q_m''+q_m/4=F_m-2b_m delta_tau, q_m(ell)=q_m'(ell)=q_m(0)=0. Integrating to 0 shows int_tau^ell sin(v/2)F_m(v)dv>0 since the atom contributes positively to the full sine integral and F_m<0 on [0,tau]. For s in [tau,ell), compare the ratio sin((v-s)/2)/sin(v/2) (zero below s), increasing in v, to the crossing; q_m(s)>0. On (0,tau) use the positive Dirichlet Green function of -D_s^2-1/4 on the short interval with boundary values 0,q_m(tau)>0 and forcing -F_m>0. Hence U_m<=8 on R, with equality at the central intervals and vertices, while U_n>=a_n+8, equality on the central intervals and split points. Normalize the measures by positive masses. The cross integral gives equality of the two normalized plateaus. This proves the continuous saddle, not a discrete extremum approximation.

## 3. Independent continuum certificate

Checker [rendezvous_saddle_review_agent34.py](../sims/rendezvous_saddle_review_agent34.py), exact blob 719f8f9df748615d8b916a495a6010acb73edc17. It imports no author checker or cached coefficients. Python 3, numpy longdouble with at least 64-bit significand, scipy, mpmath. Executed locally, exact Git blob matched by git hash-object. Replay commands from repository root (do not use -O):

    OPENBLAS_NUM_THREADS=2 python problems/reuleaux-distance-energy/sims/rendezvous_saddle_review_agent34.py 0 4
    OPENBLAS_NUM_THREADS=2 python problems/reuleaux-distance-energy/sims/rendezvous_saddle_review_agent34.py 4 8
    OPENBLAS_NUM_THREADS=2 python problems/reuleaux-distance-energy/sims/rendezvous_saddle_review_agent34.py 8 13

All three final strengthened runs PASS. Twelve contiguous d slabs, both d-faces, all t simultaneously. Displayed interval endpoints are diagnostic rounded numbers; assertions compare the exact binary endpoints to rational constants.

The operator estimate uses only d>=.0015, so no singular zero-endpoint tail is needed. A 212-cell rational geometric grid, ratio 33/32, on [.0015,1]^2 encloses K on every rectangle by outward arithmetic. For each x cell, multiply upper source kernel intervals by the exact enclosure of int dy/sqrt(y)=2(sqrt(y_hi)-sqrt(y_lo)), sum and multiply sqrt(x_hi). Maximum upper bound <.526546252, tested <.527. Restrictions to any larger d have smaller row sums. This simultaneously certifies the nonsymmetric inverse used in Section 4.

For each anchor a, use source/observation cells ratio 6/5, 24 Legendre interpolation nodes and 36 Gauss quadrature nodes per cell, differing from the original's 20 Chebyshev and 28 Gauss nodes at ratio 5/4. Nodes and positive weights are rounded to dyadics denominator 2^240; **all** moments through degree 2n-1 are independently checked in exact rational arithmetic with tolerance DEL=2^-210. The Legendre polynomial recurrence is exact. For the interpolation matrix A, construct approximate inverse B_ji=(2j+1)w_i P_j(z_i)/2. Exact row-sum ||BA-I||_infty<2^-180 and n||B||_infty/(1-||BA-I||)<577 prove a Lebesgue bound 577 since |P_j|<=1. The exact nodal product differs from the monic degree-24 Legendre polynomial in coefficient l1 norm by less than reciprocal leading coefficient; its sup is therefore <=2/lead=1.040525e-6 (rounded upward). All approximate solve coefficients are arbitrary proposals. The checker converts their exact floating bit values into outward arithmetic, proves real sup via coefficient l1<200 and monomial coefficient l1<2^70, and evaluates the actual collocation residual rather than trusting a linear solver. IEEE directed enclosures use nextafter for each basic operation, pairwise outward sums, exact rational endpoint conversion; sqrt endpoints are additionally checked by outward squaring.

Here are the analytic bounds behind those finite checks. For a cell center m and halfwidth b<=m/11, extend the kernel in one variable to complex disk radius m/2. Physical direct coordinate changes relatively by at most 1/2, reflected by at most 2/3 (subtract the reflection formula, with reflected coordinate >= direct). In either variable Bpoly has nonnegative coefficients and roots of nonpositive real part at the fixed other real coordinate, so relative change rho gives |Bpoly(z)| >= (1-rho)^2 Bpoly(m). For numerator and rational factors, using 0<=p,q<=1/sqrt(3) gives observation comparison <=125 and source comparison <=512. In detail the latter is bounded by (5/3)^2*(4/3)^2*(9/5)^(3/2)*27*1.34<512 for q^2, (sqrt(3)-q)^2, denominator 1+q^2, Bpoly and reflection Jacobian respectively. The denominator 1+q^2 stays nonzero (relative perturbation <=2/3 gives Re(1+z^2)>=1); the analytic branches are fixed by their positive real values. On real source cells use relative change <=4/27, yielding K(x,m)<=8K(x,y), for example the lower ratio (23/27)^2(25/27)^2(.9)^2/(31/27)^6>1/8. These comparisons also follow from the explicit geometry of the independently verified Q3 inverse, but the restricted Schur estimate here is independent.

For quadrature expand the kernel on the source disk, with b/(m/2)<=2/11. Truncate at degree M=2Q-N=48, so the product with degree <=23 proposal is within the 71 certified moments. Normalized Taylor tail <=512K(x,m) TAIL, TAIL=(2/11)^49/(1-2/11). The positive weights sum to <=2+DEL; using real kernel comparison 8, polynomial sup<200, and monomial l1<2^70, relative error against int_cell K is bounded by
REL=2^32(TAIL+2^70 DEL)<2.8e-27.
Indeed the Taylor remainder error is bounded by 3*200*512*8*TAIL times that integral, and the normalized truncated Taylor coefficient l1<=512K(x,m)/(1-2/11), so the moment defects fit the same 2^32 factor. For midpoint normalization the analytic function Wmid(y)D(y) has modulus <200 on the same disk, giving absolute error ABS=REL by the same calculation (sum cell lengths <=1). This bound follows from explicit chord and cross-arc formulas in the checker, |q|<.402, |q*|<1.31, |1+q^2|>.838, 1+(q*)^2=4(1+q^2)/(sqrt(3)+q)^2, and |Bpoly|<20. The own-circle distances have fixed analytic signs since p=H lies at the endpoint of the direct/reflected intervals.

For continuum residual, interpolate the analytic part g-T_a p at the Legendre nodes. The contour interpolation bound from radius m/2 is INTERP=(11/9)*(2/lead)*(2/9)^24<2.7e-22, using the nodal product and the distances from disk to real cell. The analytic function weighted at center by sqrt(m) has modulus <=C=125*(5/8)||p||_w+1 for h, and <=125*(5/8)||p||_w+125*70 for k_a. The latter uses sqrt(x) B(x,a)<=70. Thus the exact weighted residual is bounded by (6/5)(577*node+INTERP*C), where node is the outward maximum nodal residual plus REL*5/8. The 6/5 factor covers weight changes across each real cell. Invert with bound 8/3. No untested interpolation or residual pointwise approximation is treated as an identity. The resulting errors are about 6e-15 and 6e-14 in weighted norm, respectively; every anchor asserts <1e-8.

For parameters between anchors, K<=.9/max(x,y)+11 follows for the direct J from Bpoly >=(1-2sqrt(3)H/3)(p^2+pq+q^2), and for reflected terms from J<=3/max(p,q), with reflected coordinate >=H. It gives weighted gap row <69, strip sqrt(x)K<35, unweighted gap row <18 and K<=611; D>.5. For z in [.0015,.00155], |partial_z log B(x,z)|<=10/z: direct derivative Bpoly in q is p(1-sqrt(3)p)+2q(1-sqrt(3)p+p^2), between 0 and p+2q, giving |log J|'<=5.1/q after the numerator factors; reflected q* in (.57,.58) gives Bpoly>.107 and bounded derivative <30 for the reflected term including Jacobian; division by D adds less than one. Hence operator restriction and resolvent give
||h_d-h_a||_[d,1] <= (8/3)*35*(b-a)*sup_first_cell |h_a|,
||k_d-k_a||_[d,1] <= (8/3){[(b/a)^10-1]*(13/8)||k_a||+35*(b-a)*sup_first_cell |k_a|}.
These bounds include exact anchor errors, certify positivity over each slab, and control omitted strip. For midpoint integrals, int Wmid D/sqrt(y)dy<=6.5 and Wmid D<=6, so changes are bounded by 6.5 weighted error plus 6 strip width times first-cell sup. Gap integrals use 69 times weighted error, 611 times strip mass, and REL*18. The two face calculations use anchor k error directly.

Finally integrate in v=(x-t)/(d-t) in ten equal cells, radius .5 in v and ratio .1. Since source q>=Hd, complex observation change <=q/2 for the direct quadratic; its roots are nonpositive real part with modulus >=q (its discriminant is negative), giving |K(z,y)|<=64K(x_center,y). Reflected observation shift is even smaller. The true integrands R_h and C_d times sine/cosine and ds/dv are analytic and bounded by 10^6 on these disks, using h<=1, |k_d|<130, row<18 and B<=1222. The normalized sine/cosine factors are computed rationally via p=Hx, q=Ht:
sin((s-tau)/2)=(p-q)/sqrt((1+p^2)(1+q^2)), cos=(1+pq)/same.
Their complex denominators are bounded away from zero, and ds/dv=(d-t)D(x) is small. Gauss remainder by Taylor truncation through degree 71 and certified moments is <OUT=10^8((1/10)^72+DEL)<1e-30. At each real node interval parameters are evaluated over the full slab, not sampled. This proves the continuous claims used in Section 2.

Aggregate independent slab results (decimal diagnostics): I_h lower >2.8513e-9 and upper <3.6969e-9; h lower >.0343, k norm <4.045, Pmid between 1.264664 and 1.264893. Left G in [-2.786738e-7,-2.763255e-7], right G in [2.992790e-7,3.017064e-7]. Strengthened exact tests 2.8e-9<I_h<3.7e-9 and restricted Schur <.527 all PASS in the final replay. No floating estimate of r(X)-r(R) enters the proof.

## 4. Nonsymmetric equality rigidity and explicit deletion

Let mu', a minimizing probability on R or on the proposed cut X, have the same r as R. The maximizing nu is supported in X. Complementarity forces mu' supported on central arcs and retained split points and U_mu'=r on central arcs and vertices. At any smooth central point or edge, a positive atom would give symmetric second difference divided by |h| tending to twice its positive mass; all other source contributions tend to zero by dominated convergence (bounded by two by the Lipschitz bound). This contradicts the local maximum since both-side neighborhoods of edges remain in X. The local ODE therefore implies analytic interior density extending continuously to the edges; the first derivative is zero there. This does not assume symmetry of mu'.

Write the mass-zero difference sigma=mu'-mu as central density f plus six signed split coefficients b_j. Collapse each b_j to its incident vertex, with c_i the sum there, S_0=tau sum_j |b_j|, M_c=max_i |c_i|. Let eta_move be the difference of the original and collapsed atomic parts; ||U_eta_move||<=S_0. On the central arcs the ODE and nonsymmetric weighted inverse give
(I+T_d)f=-c_opposite/8+e, ||e||_w<=S_0,
||f||_w<=M_c/3+(8/3)S_0.
The error bound is from the same weighted half-forcing differences used in Section 2: same-circle zero, near-shared <=tau (distance>=.47x), near-center <=tau/2. At vertex i mass zero and U_sigma=0 give
c_i=U_eta_move(v_i)-int (1-|v_i-y|) f(y)dy.
Only incident full arcs contribute. On each, the two reflected weights sum to at most one by the chord formula, so the coefficient of ||f||_w over both arcs is <=8H<2.16. Thus M_c<=S_0+2.16||f||_w, which gives M_c<25S_0 and ||f||_w<=11S_0.

Integrate the gap ODE against 2sin(s/2) from vertex to central edge; boundary terms vanish (potential 0 at both endpoints and derivative 0 at edge). Own split contribution is 4sin(tau/2)b_j>1.99tau b_j in coefficient magnitude. Adjacent split contribution A b_j' with 0<=A<.67tau: the tangents make 120 degrees, so chord distance at s,tau is >=.999 sqrt(s^2+s tau+tau^2) by subtracting Taylor remainders <=(s^2+tau^2)/2. Radial-square deficit <=2tau, giving
A <=.999^-3 int_0^infty s tau^2/(s^2+s tau+tau^2)^(3/2)ds =.999^-3 (2/3)tau<.67tau.
The integral is elementary by completing the square or scaling s/tau. Other split-to-collapse forcing differences are <=tau per unit mass (far distance>.998 or near-center perturbation), so integrated error <=ell^2 S_0/2. The smooth central and collapsed forcing is bounded by M_c/4+370||f||_w, since K<=3/y+11 gives weighted integral <185 on all gaps. Its integrated error <=ell^2/2 times that bound. With ell<.001 this totals <.004S_0. Therefore at a maximum |b_j|=B_*,
1.99 tau B_* <=(.67+.024)tau B_*,
impossible unless B_*=0. Then f=0. This proves exact uniqueness of mu under the equality hypotheses, including on the cut.

Delete exactly the open normalized half-arc 0<x<10^-8 of one corner half-arc, retaining its endpoints. This leaves a compact connected simple arc of diameter one (all three vertices remain), keeps all maximizing support, and deletes the interior split point whose min mass is positive. Consequently r(X)>=r(R); equality would imply mu'=mu by the above argument, which is impossible. This is the exact original disproof.

## 5. Stronger quantitative companion: gain >10^-54

We now prove a new bound for the same cut, requiring only the stronger independent I_h interval and Section 2's crossing inequality. The original strictness proof above does not depend on this section.

First the split is well away from both cut endpoints. For the near-shared term of B, its integral against sin(s/2) is at most A/4<.1675tau by the preceding gap estimate. The far-endpoint term is <tau^2, the two near-center deviations <=tau, and T_d delta <=69*8tau. Thus the integral in the formula for F is <.171tau, while its lower bound is >-.0001tau. Since 1.7<b_m<2 and 2.8e-9<I_0<3.7e-9, the root identity implies
0=F< -2*2.8e-9+8*.671tau,
0=F> -2.3*3.7e-9+4*1.7*.498tau.
In particular 1e-9<tau<2.6e-9, and tau_max=2 atan(H*1e-8)>5.3e-9. Both physical cut margins are >1e-9. Also .0008<ell<.001. The normalized nu has vertex masses >.2 and central density >.0005, since 6<a_n<7, f_n>.017, b_n<2e-5 and total mass Z_n<30. Normalized mu split masses >.1 since b_m>1.7 and Z_m<12+pi<16.

### Quadratic barrier and expected-distance transport

The crossing estimate gives (D_s+1)(D_s^2+1/4)q_n<-.01. Set P(s)=.001(s-tau)^2(ell-s). Its third derivative is -.006; all remaining terms in this differential operator have combined absolute value <.001 because ell<.001. Hence q_n-P satisfies the same strict negative operator inequality and the same three homogeneous conditions at tau, derivative at tau and ell. The crossing proof yields q_n>=P throughout the gap. After normalization,
U_nu(s)-r(R) >=3e-5(s-tau)^2(ell-s) >= 1e-8 rho(s)^2,
where rho(s)=min(|s-tau|,ell-s) is arclength distance to the nearest contact within that half-arc. For s>=tau the larger of |s-tau| and ell-s is >=(ell-tau)/2>.00039, and their squared-first product is at least .00039 times the smaller squared; before tau the same bound is immediate. Extend rho=0 on the central support. This **quadratic**, rather than cubic, separation is important.

Suppose Delta=r(X)-r(R)<=10^-54, and let mu' minimize on X. Complementarity with error gives
int (U_nu-r)dmu'<=Delta,
int (r+Delta-U_mu')dnu<=Delta.
Transport each point of mu' to its nearest contact of the same half-arc (arclength), except points whose selected contact is the deleted split: transport those to a fixed retained central point. Their rho>=1e-9 since both cut margins exceed that number. Thus exceptional mass <=1e26 Delta. On all others expected transport distance <=(int rho^2 dmu')^(1/2)<=1e4 sqrt(Delta). Every exceptional Euclidean move <=1. The resulting probability tilde_mu on the contact set minus the deleted point satisfies ||U_tilde_mu-U_mu'||_infty<=e=1e4 sqrt(Delta)+1e26 Delta.

The nonnegative deficiency r+Delta-U_mu' is 1-Lipschitz. On each central full arc its integral <=2000Delta by the density lower bound of nu. Its maximum D0 there implies a subinterval of length D0/2 on which it is >=D0/2 (arc length >1.04 and D0<=1), so D0<=sqrt(8000Delta). At vertices it is <=5Delta. Put eta=e+100sqrt(Delta)+Delta. For u=U_sigma, sigma=tilde_mu-mu, we have |u|<=eta on all central arcs and vertices, and U_tilde_mu<=r+eta on X. With Delta<=10^-54, eta<2e-23 and sqrt(eta)<4.5e-12.

### Stable distributional rigidity with controlled derivatives

A central edge a has both neighbors at arclength h0=sqrt(eta) retained in X. The probability potential is semiconvex on the smooth arc: U_tilde_mu''>=-1/4 as distributions by the local ODE and U<=1. At the edge its value minus r is >=-eta, and at a+-h0 it is <=eta. Secants of the convex function after adding s^2/8 bound both one-sided derivatives by 2eta/h0+h0/8<3sqrt(eta) in absolute value (jumps are nonnegative). The exact min potential is C^1 and flat there, so the same derivative bound holds for u. The case eta=0 is already excluded by exact rigidity.

On a closed central full arc C_i, write sigma|C_i=f_i ds+lambda_i with f_i=-G_i/2 the smooth off-circle forcing part of the full signed difference, and lambda_i=(1/2)u_i''+(1/8)u_i ds as a distributional measure including derivative jumps at the edges. Integration by parts with exterior one-sided derivatives gives, for every C^2 test phi,
|int phi dlambda_i| <= 3||phi||_infty sqrt(eta) + (||phi'||_infty+(L/2)||phi''||_infty+(L/8)||phi||_infty) eta.
Unlike a generic C^2 norm estimate, only the zeroth norm multiplies sqrt(eta).

For observation anywhere on one arc, source on a different central arc, distance D0>=m=3e-4. Indeed q>=H d>.0004, and Bpoly>= (p^2+pq+q^2)/3 gives D0>=sqrt(3)q/2. Here the symbol D0 denotes distance, not the earlier deficiency maximum. Put A0=1-|Y-C|^2. Since |X-C|=1 and |Y-C|<=1, 0<=A0<=2D0. Source arclength derivatives satisfy |A0'|<=2, |A0''|<=4, |D0'|<=1, |D0''|<=2/D0. Direct differentiation of k=A0^2/(4D0^3) consequently gives
|k|<=1/D0, |k'|<=5/D0^2, |k''|<=36/D0^3.
For the last bound, the respective terms are .5(A0'^2+A0 A0'')D0^-3, -3 A0 A0' D0^-4 D0', 3A0^2 D0^-5 D0'^2, -.75A0^2 D0^-4 D0'', whose total is <=32/D0^3+4/D0^2<=36/D0^3. Substitution in the distributional test estimate yields
|int k dlambda_i| <= 10000 sqrt(eta)+7.01e11 eta <11000 sqrt(eta)
for each other central full arc. Both arcs combined contribute <=11000sqrt(eta) in the *half* forcing.

Collapse the signed split coefficients as in Section 4. The central equation now yields
||f||_w<=M_c/3+(8/3)(S_0+11000sqrt(eta)).
The vertex identity includes -u(v_i) and the two incident lambda tests with phi=1-|v_i-y|, whose norms of orders 0,1,2 are <=1,1,1/2. Their combined error including u is <7sqrt(eta). Hence
M_c<=S_0+2.16||f||_w+7sqrt(eta).
Solving gives M_c<=25S_0+230000sqrt(eta), ||f||_w<=11S_0+110000sqrt(eta).

Finally integrate the full gap equation as before, excluding a possible central edge atom. Boundary term is 2sin(ell/2)u'(ell-)-cos(ell/2)u(ell)+u(0), bounded by 3ell sqrt(eta)+2eta. Own and adjacent split terms remain exact; other moves contribute <=ell^2 S_0/2, smooth forcing <=ell^2/2(M_c/4+370||f||_w), and lambda forcing <=ell^2/2*22000sqrt(eta). With ell<.001 and the above constants,
|4sin(tau/2)b_j+A b_j'| <=.003 S_0+22sqrt(eta).
Taking |b_j|=B_* gives (1.99-.67-.018)tau B_*<=22sqrt(eta), hence tau B_*<17sqrt(eta). But the missing split has signed coefficient minus its original mass, so tau B_*>1e-9*.1=1e-10. The upper bound is <17*4.5e-12=7.65e-11, contradiction. Therefore **r(X)-r(R)>10^-54**.

## 6. Scope and geometric consequences

For any compact sets A,B, continuous minimax values differ by at most 2 d_H(A,B): move a minimizing probability by a Borel near-nearest-point choice and approximate each observation point; reverse roles. Diameter is also continuous. The solid unit Reuleaux body T satisfies r(T)<=r(R) since any probability supported on R has convex distance potential and its maximum over T is attained on R, while the minimizing strategy class for T is larger. Hence the explicit cut beats either interpretation of the conjectured maximizer.

By the new quantitative bound, a simple ordered inscribed polygonal arc containing all three vertices with mesh arclength <10^-56 still beats R, and sufficiently close rational-coordinate perturbations preserve the diameter-normalized strict gap. The compact epsilon-neighborhood of X intersected with T is path-connected (join each point by its segment to a nearest X point, using convexity of T), has positive area, and has diameter one. For epsilon<10^-56 its value still beats R. These independently establish the older robustness companion's conclusions with much stronger conservative bounds. They are not separate original counts.

**Review disposition:** ACCEPT A5 exact original, including mathematical proof, independent continuum computation, original scope and favorable scoped priority. Await second nonauthor review for promotion. New quantitative companion in Section 5 awaits its own independent review; do not increment the count for the companion. This is a computer-assisted proof using outward intervals, not a Lean formalization.
