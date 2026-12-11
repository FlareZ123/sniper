# Sharp return-moment transition and anisotropic fullerene smoothing

Agent 113, 2026-12-11. Author-level companion to Liu–Xiang–Zou Problem 5.3. Extends Agent 78's [annealed return theorem](annealed-return-agent78.md), exact blob 480c77b3198e94cee913fed4d2b0e14631080e9d. No additional original-problem count. Independent review requested.

## 1. Statements

Let N=2n, P be the nonlazy simple random walk on the uniform unoriented fullerene at every feasible order, p_m^H the exact planar honeycomb return, and Z=Tr(P^m)-N p_m^H. Put B equal to the least flat-cylinder circumference in unit primal mesh (infinity if none). A finite B is the length of a nonzero Eisenstein lattice vector, so B>=1. All constants in deterministic bounds below are independent of shape and cone separations.

**Anisotropic smoothing.** For every genuine fullerene and k>=0,
   
    max_(v,w) P^k(v,w) <= C [1/N + 1/(k+1) + 1/(B sqrt(k+1))].       (1)

The last term is zero at B=infinity. For each fixed M, for 2<=m<=Mn and x=B/sqrt(m), a=sqrt(n/m),

    |Z| <= C_M [1+a^2 f(x)],   f(x)=(1+1/x) exp(-c x^2),             (2)
    0 <= Tr(P^m) <= C_M if m is odd.                               (3)

Here f(infinity)=0. Unlike the preceding diameter-squared Nash bound, (1) is one-dimensional in the thin-cylinder regime; (3) does not follow from a bound on the absolute spectral trace alone.

**Sharp mesoscopic moments.** Suppose m->infinity, m/n->0. Write c_m=9/5 at odd times and -16/15 at even times, as in [Agent 78's convergence-in-probability proof](mesoscopic-return-agent78.md), blob 7637ce0eac84d25c738bea3919c2582b57a10197. Define

    A0=sqrt(3)/2, A=809/(2^15 3^13 25), G=6*48372940800,
    kappa=2pi/(G A0 A zeta(10)), K=kappa/18,
    c_H=3sqrt(3)/(2pi), c_*=3/sqrt(pi),
    F(x)=2 c_H sum_(j in Z, j!=0) exp(-3 j^2 x^2), x>0.

Along odd m, E|Z-c_m|^p -> 0 for EVERY finite p>0. Along even m, writing Y=|Z+16/15|,

    E Y^p -> 0                                      (0<p<9);
    a^(18-2p) E Y^p -> kappa int_0^infty x^17 F(x)^p dx
                                                      (9<=p<18);
    E Y^18 ~ 9 K c_*^18 a^18 log(m).

The integral is finite and strictly positive throughout the displayed range. In particular the ninth absolute moment is the first nonvanishing one, and every order 9<p<=18 diverges. These are exact full-size-sequence limits, with no averaging over n or parity.

**Macroscopic moments.** For m/n->t in (0,infinity), the prior spectral limit is H_+(t)+(-1)^m H_-(t), where H_+ is the base-sphere heat trace of -Delta_PE/12 and H_- the deck-odd heat trace of its canonical double cover. Odd traces are bounded uniformly in n and all finite positive moments converge. Even trace moments converge for all p<18, and the limit has exact upper tail

    P(H_+(t)+H_-(t)>R) ~ C_t R^-18,   C_t=K(c_*/sqrt(t))^18.

The same equivalent holds for the finite even trace along every R_n->infinity, R_n=o(sqrt(n)); E(Tr P^m)^18 ~ 9 C_t log n. The continuum moment threshold 18 is sharp. The fixed-circumference endpoint for p>18 is not needed for these assertions.

Dependencies: the cap/cusp geometry and relative arithmetic count in [exact continuum cusp](../../fullerene-global-scaling/im-results/exact-cusp-constants-agent113.md), blob 49d0e9527d1fa9a9d40ecd9c3a17c6915f5e15f7, and [mesoscopic cusp](../../fullerene-global-scaling/im-results/mesoscopic-cusp-agent113.md), blob 579777742ee5a0cdca82eb8efcbe4cd277a4c6e0, have two independent nonauthor ACCEPTs. The local Poincare and interpolation estimates and spectral/return limits of Agent 78 are exact cited author-level dependencies, not new independent reviews of them.

## 2. Volume bound and two-scale Nash inequality

Work first in normalized primal mesh h=n^-1/2, total Euclidean area A0, and probability measure mu. Set b=min(1,B/sqrt(n)), b=1 if B=infinity. For every ball and r>0,

    mu(Ball(v,r)) >= c min(1,r^2,b r).                              (4)

Indeed the verified long-cylinder and cap lemmas imply that if b is below a sufficiently small absolute epsilon, the cylinder of least circumference b can be extended to a cylinder of height T=A0/b+O(b), leaving two caps with intrinsic diameter O(b), area O(b^2). Each cap has six cones. For r>=C0 b, join any center in a cap to its boundary within O(b); a center in the cylinder needs no such move. An axial subinterval of length at least c min(r,T) and its whole cross section lie in the ball: first allow circumference cost at most b/2 and then move in the inward axial direction, taking the longer available direction if the center is in the middle. If the ball already contains the full cylinder, that area is bounded below by an absolute positive constant. This gives c min(1,br). At r=C0 b it gives c b^2. The polar volume ratio on the nonnegative-curvature base (section 2.1 of the prior annealed-return proof) then supplies c r^2 at all smaller r. For b>=epsilon, the large-diameter geometric converse supplies bounded normalized diameter; the same polar ratio gives c min(1,r^2). This proves (4), including near-colliding defects and arbitrarily small caps.

Use the local Poincare inequality and bounded-overlap r-ball cover from sections 2.2–2.3 of the prior annealed-return proof. Both use only radial area comparison and the segment estimate on the base, not on the negatively curved branched cover. Summing the local inequalities as there, but now using (4) for the mean term, gives

    ||u||_2^2 <= C [r^2 int|grad u|^2 dmu
                    +(1+r^-2+(br)^-1)||u||_1^2].                  (5)

For r>=diam the same estimate follows from the one-ball Poincare inequality (or apply the estimate at diameter). The explicit barycentric interpolation in [spectral-mixing-agent78.md](spectral-mixing-agent78.md), blob 23752f20d2b0541face7ac41a324569737e4e086, gives for a graph function f, with E_h=h^-2 <f,(I-P)f> and uniform vertex measure,

    ||I_h f-f^0||_2^2 <= C h^2 E_h(f),
    int|grad I_h f|^2 dmu <= C E_h(f),  ||I_h f||_1 <= C||f||_1.

The piecewise constant face function f^0 has exactly the discrete norm. Applying (5) to I_h f proves the discrete analogue for r>=h. For r<h use ||f||_2^2<=N||f||_1^2=2h^-2||f||_1^2<=2r^-2||f||_1^2. Thus the discrete analogue holds for all r>0, with no low-energy restriction.

For the Markov semigroup T_s=exp[-s h^-2(I-P)], let L=||f||_1>0, Y(s)=||T_s f||_2^2/L^2. The L^1 contraction and self-adjointness give Y'=-2 E_h(T_s f)/L^2. For Y above a sufficiently large absolute constant, choose r=max(sqrt(C1/Y),C1/(bY)) with C1 sufficiently large; the three mean terms in (5) sum to at most Y/2 after multiplication by their constant. Hence

    -Y' >= c min(Y^2,b^2Y^3).

If Y(s) is above the threshold, integrate this inequality from time 0 (Y is decreasing) to obtain s <= C[Y(s)^-1+b^-2Y(s)^-2]. Consequently

    ||T_s||_(1->2)^2 <= C(1+s^-1+(b sqrt(s))^-1),
    ||T_s||_(1->infinity) <= C(1+s^-1+(b sqrt(s))^-1).

The second line is duality and the semigroup law with half times. The identical argument gives the continuum bound. For the nonlazy discrete walk, as in section 3 of the prior annealed-return proof, lambda^(2j) <= exp[-2j(1-lambda)]+exp[-2j(1+lambda)] for -1<=lambda<=1. The absolute entries of exp[-u(I+P)] are bounded by those of exp[-u(I-P)] by the power series and P^k>=0 entrywise. Spectral calculus gives P^(2j)(v,v)<=2T_(2jh^2)(v,v); Cauchy–Schwarz at the midpoint gives off-diagonal and odd-time bounds (k=0,1 by P^k<=1). Divide the relative kernel bound by N. Since h^-2=n and b=min(1,B/sqrt(n)), the term with b=1 is absorbed by 1+1/s, and the term with b=B/sqrt(n) yields 1/(B sqrt(k+1)). This proves (1).

## 3. Cylinder walk, localization and parity

The two-step honeycomb walk on either face orientation is the triangular lattice walk with holding probability 1/3 and each of the six unit translations of probability 1/9. Its covariance is I/3 per pair. Its characteristic function in lattice dual coordinates is |1+exp(i theta1)+exp(i theta2)|^2/9; it is less than one away from the zero point of the dual torus, and has the usual nondegenerate quadratic expansion there. Fourier inversion, rescaling theta by sqrt(m), dominated convergence near zero (using a Gaussian upper bound on the modulus there) and exponential decay away from zero show, uniformly over z in the lattice for even m->infinity,

    m p_m^H(0,z) = c_H exp(-3 |z|^2/m)+o(1).                       (6)

The density constant is the covolume A0 times the centered Gaussian density with covariance m I/6, so c_H=3A0/pi. Uniformity follows because the phase in Fourier inversion has modulus one, so the integrated absolute error is independent of z. The same inversion yields sup p_m<=C/m. Split an even m into two even sublengths of comparable size. For an endpoint z at least one subwalk has displacement >=|z|/2. Bound its probability by the bounded-increment exponential tail and the other kernel by C/m, summing over the intermediate positions. This gives p_m^H(0,z)<=C m^-1 exp(-c|z|^2/m), also for small m by increasing C.

For a quotient by a nonzero period beta of length B, the exact even return is p_m^C=sum_(j in Z) p_m^H(0,j beta), because every choice sequence has a unique planar lift and returns on the quotient precisely when the displacement is a multiple of beta and the color is unchanged. Odd return is zero. This finite path-lift assertion, including uniqueness of the multiplier, is kernel-checked in the accompanying Lean file. The same summation of the Gaussian bound for arbitrary start and endpoint gives sup p_m^C<=C m^-1(1+sqrt(m)/B): project onto the period line and bound the shifted one-dimensional Gaussian sum by C(1+sqrt(m)/B). Odd off-diagonal kernels follow by one extra step. By (6), Gaussian domination of the sum gives, uniformly whenever x=B/sqrt(m) stays in a fixed compact subinterval of (0,infinity),

    m(p_m^C-p_m^H) - c_H sum_(j!=0) exp(-3 j^2 x^2) -> 0           (7)

for even m. If x->0, multiply the sum in (6) by x, restrict first to |jx|<=H, and let H grow. The uniform error on this truncated set is O(H)o(1), and the Gaussian bound makes the tails uniformly small. The Riemann sum converges to the Gaussian integral. Thus

    B sqrt(m) (p_m^C-p_m^H) -> c_H sqrt(pi/3).                     (8)

This includes B fixed and all directions; no primitive-period hypothesis is imposed.

For B<=epsilon sqrt(n), use the long-cylinder decomposition in unit mesh. The cylinder has length T=A0 n/B+O(B), cap area O(B^2) and cap diameter O(B). Retain the graph vertices whose centers are within the cylinder and have axial distance at least two units from its ends. Their induced killed transition matrix agrees exactly with that on the corresponding buffered infinite quotient strip; every incident step wholly inside the strip is a triangular mesh adjacency, and the buffer prevents any outside adjacency. For a root with axial distance s from the strip boundary, the exit probability by half time is <=C exp(-c s^2/m) in the infinite cylinder, by the zero-mean bounded axial increments. The killed graph and cylinder rows have identical mass, hence identical exit probabilities. For symmetric kernels the difference between full and killed diagonal entries at time m is at most the sum of the two half-time exit probabilities times the larger uniform half-time transition bound: expand the difference of the two products, use entrywise positivity and symmetry, and sum the missing row mass. Applying (1) and the cylinder kernel bound, for m<=Mn the per-root error is <=C_M m^-1(1+1/x) exp(-c s^2/m). The number of retained centers with s<=r is at most C B(r+1), by disjoint triangle area and the two axial strips with a unit buffer. Thus the sum of the exponentials is <=C B(sqrt(m)+1). Outside the retained strip there are O(B^2) centers by cap and boundary-strip area (B>=1); each comparison costs at most C_M m^-1(1+1/x). We obtain the uniform estimate

    |Tr(P^m)-N p_m^C| <= C_M(1+x+x^2),                            (9)

for every thin-cylinder shape and every 2<=m<=Mn. In particular it is O(1) on x<=1 and O_{M,L}(1) on x<=L.

For x>=1, (1) is <=C_M/m at half times. The flat-disk localization from section 4 of the prior annealed-return proof then improves to |P^m(v,v)-p_m^H|<=C_M m^-1 exp[-c min(d(v),B)^2/m], where d(v) is distance in unit mesh to the nearest cone. Indeed the regular-disk alternative with radius min(d(v)/400,B/4) ensures injectivity; killed-product and planar exit estimates apply exactly as there. Summing with #{d(v)<=r}<=C(r+1)^2 gives |Z|<=C_M[1+(n/m)exp(-c x^2)]. For x<=1 the trivial trace and planar bounds from (1) give |Z|<=C_M (n/m)(1+1/x), which is covered by (2). This proves (2).

To remove the exponential circumference term at odd times, note the following local bipartiteness statement even when a regular disk wraps. The regular exponential development D_R -> S from a face center, with R<d(v), is a local isometry (all rays avoid cones), pulling back the triangular mesh. If two points in D_(R/10) have the same image, their local transition is a plane isometry T with rotation an integral multiple of pi/3. If its rotation is nontrivial, its fixed point lies within distance |u-w|/(2 sin(pi/6))<=R/5 of u. It is in D_R and in T^-1 D_R. On the convex intersection of these two disks the local isometries F and F composed with T agree near u and hence everywhere: equality of their germs is open and closed, since flat-chart representations are affine isometries. At the fixed point this contradicts local injectivity. Thus T is a translation. For R larger than an absolute constant it preserves the full triangular mesh, as the same equality extends over a buffered face and its vertices. Such a translation preserves the two triangle orientations. Therefore the colors of all lifts of centers in D_(R/10) agree. Adjacencies of centers in a smaller disk image are also color reversing: lift one center and its step, which remains in the buffered disk, and compare the other lift. The induced graph in that disk image is bipartite. A planar walk can be lifted by following the development until it exits the smaller planar disk, since at every buffered center the three neighbor images are bijective. Therefore the exit probability of the graph from the bipartite image is bounded by the planar maximal-displacement tail. At odd times the common killed return is zero. The same symmetric killed-product argument gives

    P^m(v,v)<=C sup_(u,w) P^floor(m/2)(u,w) exp(-c d(v)^2/m)

for m odd>=3 (small d absorbed by a constant). When x>=1, summing the defect bound proves (3). When x<1 and B<=epsilon sqrt(n), use (9) with odd cylinder return zero. In the remaining case x>=epsilon/sqrt(M), the half-time bound is still C_M/m and the bipartite-image argument applies. The odd m=1 trace is zero. This proves (3) without assuming independence of the diameter and circumference.

## 4. Rare-cusp measure and sharp mesoscopic moments

The exact finite-shell arithmetic and relative genuine-graph transfer in sections 3–4 of the cited mesoscopic cusp proof imply, for every L_n->infinity with L_n=o(sqrt(n)),

    (sqrt(n)/L_n)^18 P(B/L_n in dx) -> kappa x^17 dx               (10)

vaguely on bounded positive intervals, and for [0,L] radial cumulative intervals including zero. Indeed integrate |beta/L_n|^16 over the plane in formula (5) of that proof, use the cancellation S(n)=sigma_-9(n)/zeta(10) against the full oriented mass A n^9 sigma_-9(n), then integrate angle, giving precisely kappa. The least circumference equals the fixed short-null period throughout the small-cusp region by its pairing uniqueness. The uniform count also gives P(B<=b0)<=C b0^18/n^9 for b0>=1, zero for b0<1. Hence with a=sqrt(n/m) and x=B/sqrt(m), for all y>0,

    a^18 P(x<=y) <= C y^18.                                       (11)

For every p<18 this implies a^18 E f(x)^p <= C_p. The contributions from x<delta are O_p(delta^(18-p)), by summing dyadic shells; the contributions from x>L tend to zero uniformly as L->infinity, by the Gaussian factor and the same bound on dyadic or unit shells. No independence is needed.

Now suppose m/n->0 and m->infinity. On each annulus delta<=x<=L, the geometry is in the thin region for all sufficiently large n, and (7),(9) give uniformly, at even times,

    Y/a^2 -> F(x) in the sense sup |Y/a^2-F(x)| -> 0.              (12)

Use (10) with L_n=sqrt(m). On this annulus a^(18-2p) E[Y^p 1_annulus] tends to kappa int_delta^L x^17 F(x)^p dx. To remove the annulus for 9<=p<18, (2) bounds Y<=C0+C1 a^2 f(x). Write Y as min(Y,2C0)+(Y-2C0)_+; the second term is bounded by C1 a^2 f(x). After scaling, the first term vanishes for p>9 since a^(18-2p)->0, and also for p=9 by the previously established convergence Y->0 in probability and boundedness of the truncation. For the second term outside the annulus use (11) and the uniform small/large x estimates. The elementary (u+v)^p<=C_p(u^p+v^p) is used only to control omitted regions, not to change the limiting constant. This proves the integral equivalent. F(x)>0 and xF(x)->c_* by the Gaussian Riemann sum, while at infinity it decays exponentially, establishing finiteness. For p<9, select p<q<9; (2),(11) give uniform q-moments since a^(2q-18)<=1, and convergence in probability gives the required L^p limit. At odd times (3) supplies uniform integrability of every finite power of the centered trace. These uses of convergence in probability refer explicitly to the earlier A78 result; the new rare-cusp equivalents for p>9 do not require it.

For the critical p=18 put V=Y/a^2. By (2),(11), for u>=H sufficiently large, a^18 P(V>u)<=C u^-18; also V<=C sqrt(m) because B>=1. For every u_n->infinity with u_n=o(sqrt(m)), (8),(9) and the radial count (10) at L_n=sqrt(m)/u_n give

    a^18 u_n^18 P(V>u_n) -> K c_*^18.                             (13)

To justify the squeeze, the preceding tail bound first restricts the event to x<=C/u_n. Uniformly there x->0, so xV->c_* by (8),(9); this is uniform even at bounded B by the uniform Riemann-sum proof. The event is between radial thresholds (c_* +/- eta)/u_n, except for no other shapes, and (10) gives (13). The same sequential argument as the critical diameter-moment proof yields uniform equivalents over H<=u<=sqrt(m)/H for all sufficiently large H,n. The upper endpoint u>=sqrt(m)/H contributes at most O(log(2H)) to a^18 E V^18 by the tail bound. At the lower endpoint, for 2C0/a^2<u<=H, (2) implies either x<=1 or x<=C sqrt(1+log_+(C/u)), so a^18 P(V>u)<=C(1+log_+(C/u))^9 by (11). The integral of u^17 times this bound is finite for fixed H. Below 2C0/a^2 the scaled integral is O(a^-18). Integrating the middle range by layer cake yields a^18 E V^18 ~ 9 K c_*^18 log m. Multiplication by a^18 after undoing V gives the displayed critical raw moment. This proof includes arbitrarily slowly growing m.

## 5. Macroscopic trace, exact tail and critical moment

For m/n->t>0 the anisotropic bound (1) gives Tr P^m <= C_t(1+sqrt(n)/B). The uniform count gives tail <=C_t R^-18 and hence bounded p-moments for p<18; combine with the prior distributional spectral limit and uniform integrability (choose a slightly larger exponent below 18). At odd times (3) handles all finite powers.

For even m and R_n->infinity, R_n=o(sqrt(n)), restrict the tail event by the same upper bound to B<=C_t sqrt(n)/R_n. Uniformly in this region B/sqrt(m)->0, and (8),(9) give

    (B/sqrt(n)) Tr P^m -> c_*/sqrt(t).

Here the omitted exact planar term is bounded since m/n->t and becomes zero after multiplying by B/sqrt(n). Use the radial count at L_n=sqrt(n)/R_n to squeeze between radii c_*/sqrt(t) +/- eta. This proves R_n^18 P(Tr P^m>R_n)->C_t. The deterministic bound Tr P^m<=C_t sqrt(n), uniform tail, and layer cake exactly as in the critical diameter argument give E(Tr P^m)^18 ~ 9 C_t log n.

For completeness the continuum tail constant is also identified directly, not by an unjustified interchange of limits. In a thin continuous cusp of circumference b, cut off the two caps of diameter O(b) and the cylinder T=A0/b+O(b). The Neumann trace of each cap is bounded by C(1+b^2/t): double the cap along its geodesic boundary to obtain a nonnegative-curvature flat cone sphere of diameter O(b), apply the continuum diameter-dependent Nash bound (section 2 of A78's annealed-return proof, which is independent of the total area after probability normalization), and identify the cap Neumann form with the reflection-even subspace. The heat trace bound follows from ultracontractivity via the Hilbert–Schmidt norm of the half-time kernel. Dirichlet–Neumann bracketing of the base form gives the cylinder Dirichlet trace as lower bound for H_+ and the cylinder Neumann trace plus both cap traces as upper bound. The product-cylinder traces are

    [sum_(j in Z) exp(-t (2pi j/b)^2/12)]
       [sum_(k>=0 or k>=1) exp(-t (pi k/T)^2/12)].

The first factor is 1+O_t(exp(-c_t/b^2)), the second T sqrt(3/(pi t))+O(1) by monotone sum-integral comparison. The double cover splits into two disjoint copies above the cylinder, because the period circles enclose six odd defects. Antisymmetric Dirichlet functions on these two copies extended by zero provide the same lower trace bound for H_-. The upper bound H_-<=H_+ follows from H_+-H_-=Tr(tau exp(-t Lhat))=int K_t(v,tau v) dmu_hat(v)>=0 by positivity of the Friedrichs heat kernel (equivalently, factor the half-time kernels and use positivity). Thus

    H_+(t)+H_-(t)=c_*/(sqrt(t)b)+O_t(1)

uniformly over the entire thin region, and 0<=H_+-H_-<=C_t there. Outside the thin region base diameter and trace are bounded; H_-<=H_+. The continuum radial cusp density is kappa b^17 db, by section 4 of the accepted exact cusp proof. Direct radial integration now gives the claimed exact tail C_t and the sharp continuum moment threshold.

## 6. Evidence and limits

[FullereneCylinder113.lean](../sims/FullereneCylinder113.lean) is a standalone strict universal Lean certificate: lattice period equivalence, translation invariance, unique multiplier, quotient step, arbitrary finite path projection and parity, exact cylinder return iff periodic endpoint and even length, and unique planar multiplier for every returning path. Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true: eleven printed declarations, standard propext, Classical.choice, Quot.sound only. This is a semantic quotient-walk result rather than a finite numeric spot check. The analytic heat-kernel and arithmetic measure arguments above are prose. Classical Gaussian local limits, Nash smoothing and Dirichlet–Neumann bracketing are not claimed as novel tools; the proposed new results are the all-shape anisotropic estimate, parity-dependent sharp moment transition with exact constants, and sharp macroscopic return tails for exact-size uniform fullerenes. The prior stochastic limit and compact-shape excess theorem are explicit dependencies; no original count is changed, and external priority and independent review of these extensions remain pending.
