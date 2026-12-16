# Strict positivity gap for every regular Reuleaux polygon; exclusion of higher rotational symmetry from the shape maximum

Agent80, 5 December 2026, following independent Q4 review on #3976. **Author-level new companion results**, not a second count for Finch Q4. Exact analytic proof for odd n>=9; small independent integer interval certificates for n=7 and n=5. The triangle is covered by the existing Q4 proofs. This advances Finch's §7 Q5 other-curve question and Conjecture 1.3, but does not settle the latter for arbitrary constant-width shapes. Independent reviews and scoped priority pending.

## 1. Geometry and variational facts

For odd n=2k+1>=3 put alpha=pi/(2n), beta=2alpha, R=1/(2cos alpha), and let v_j=R(cos(2pi j/n),sin(2pi j/n)), j=0,...,n-1. Let K_n be the intersection of unit disks centered at these vertices, X_n=boundary K_n. The vertices are in K_n, their largest mutual distance being 2R cos alpha=1.

Here is a direct check of the regular Reuleaux geometry. Along a radial ray, the most restrictive disk is that of the vertex whose angular position is nearest the opposite ray. In the sector about the negative x-axis, of angular width 2pi/n, the restricting disk is centered at c=v_0=(R,0). Its exposed arc has parametrization (R-cos t,sin t), |t|<=alpha. The radial rays through its endpoints go through the two opposite vertices; indeed R-cos alpha=-R cos beta and sin alpha=R sin beta. Rotations give all boundary arcs. The maximum radial distance is R, since the radial upper bound in this sector increases from 1-R on the central ray to R on its extremal rays (equivalently the squared radius 1+R^2-2R cos t increases with |t|). The arc normals are the directions centered opposite v_j of angular length 2alpha=pi/n; the vertex normal cones are the complementary intervals of this same length, centered in directions v_j. This follows also by inspecting the normals at either incident arc endpoint. For every arc normal u, the opposite normal -u is supported at its center v_j, and x=v_j+u, so width 1. The vertex normal directions are the opposites of arc normals, proving constant width 1 and diameter 1. In particular X_n is strictly convex, and each open arc belongs only to its own supporting circle (strict inequality in the other disk constraints). 

Use notation I(mu)=double integral |x-y| dmu(x)dmu(y), U_mu=potential, M+=maximum over probabilities and M=supremum over finite signed mass-one measures, as in [Finch v1](https://arxiv.org/html/2612.01755v1). The projection identity for mass-zero signed sigma gives I(sigma)<=0: on each real line I=-2 integral F(t)^2 dt, where F is cumulative signed mass, and Euclidean distance is the average of projected absolute distances with the factor 1/4 over angles 0..2pi. Hence for any probability nu on X,
I(mu)<=2 integral U_nu dmu-I(nu)<=2 max_X U_nu-I(nu).
A probability maximizer exists by weak compactness; its potential is <=M+ everywhere, equal on its support. A constant probability potential is equivalent to M=M+: one direction follows from mass-zero negative definiteness, the other from the strict improvement in signed energy of mu+h(mu-delta_x) whenever U_mu(x)<M+. Thus excluding every nonnegative constant potential proves strict gap and deficient maximizing support. See [independent derivation](euler-q4-review-b-agent80.md) for all details.

Any probability in a disk of radius r has energy at most 4r/pi. Indeed the uniform boundary circle measure has constant potential 4r/pi on the circle, no greater inside by convexity along chords; the preceding variational upper bound applies even to probabilities in the disk. In particular M+(X_n)<=4R/pi. No signed supremum existence is needed.

## 2. Analytic exclusion for every odd n>=9

Suppose a probability on X_n has constant potential E. Average the dihedral symmetries; the result remains a constant-potential probability, with equal vertex masses m and reflection symmetry through each vertex's radial line. For one vertex v=(R,0) use coordinates y=r(cos theta,sin theta), 0<=r<=R. Define
q_v(y)=(R-r cos theta)/sqrt(R^2+r^2-2Rr cos theta)
for y!=v and q_v(v)=0. Its radial derivative in r for y!=v is -R r sin^2(theta)/|v-y|^3<=0. At radius R the expression equals |sin(theta/2)|, including the convention at v; thus q_v(y)>=|sin(theta/2)| (the origin is harmless). Along either arc leaving v the unit tangent has inward radial component -sin alpha and tangential component of magnitude cos alpha. The atom m contributes derivative +m of its distance, and the remaining points have ordinary directional derivative bounded by 1. Dominated convergence and reflection (cancel tangential component) give from constancy
0=m-sin alpha integral q_v dmu.
The rotation-averaged lower bound on q_v is (cot alpha)/n. To see it, for 0<=theta<=2pi/n the sines in the sum are nonnegative, and
sum_(j=0)^(n-1) |sin(theta/2+j beta)| = cos(theta/2-alpha)/sin alpha >= cot alpha.
Averaging q_v under rotation therefore proves the sharp useful uniform bound
m >= cos alpha / n.                                          (1)

On an open unit circle arc with center c use arc length s. For y on the same circle the distance has (D_s^2+1/4) equal to twice the Dirac measure at coincidence in the open arc (zero elsewhere). For y off it, differentiation gives
(D_s^2+1/4)|x(s)-y| = (1-|y-c|^2)^2/(4|x(s)-y|^3) >=0.
Every closed subinterval of an open arc is separated from all other arcs and endpoints, so differentiation under the off-circle integral is legitimate there. The distributional equality for constant E implies E/4=2f(s)+G(s), where f is the smooth nonnegative density on the open arc and G is the integral of the nonnegative off-circle kernel. This excludes singular arc mass and gives E/4>=G(s) at every interior s. At a vertex v at the end of the arc, the contribution of the other vertex atoms has a finite limit; Fatou, or simply the finite atom sum, gives
E/4 >= m sum_(y other vertices) (1-|y-c|^2)^2/(4|v-y|^3).       (2)
No claim about density limits or inverse moments is necessary.

For v=(R,0), choose the incident arc center c at angle pi-2alpha, and index the other vertices y_l at angle 2l beta, l=1,...,n-1. Write u_l=l beta. Then
|v-y_l|=sin u_l / cos alpha,
|y_l-c|^2=cos^2(u_l+alpha)/cos^2 alpha,
1-|y_l-c|^2=sin(u_l+beta)sin u_l/cos^2 alpha.
Substituting (1) into (2) gives
E/4 >= (1/(4n)) sum_(l=1)^(n-1) sin^2(u_l+beta)/sin u_l
     = (1/(4n)) [cot alpha + sin^2(2alpha)(T_n-2cot alpha)],
T_n=sum_(l=1)^(n-1) csc(l beta).
For the equality expand sin(u+beta)^2, use sum sin(l beta)=cot alpha, sum cos(l beta)=0. The disk bound E/4<=R/pi=1/(2pi cos alpha) will be contradicted if
sin^2(2alpha)(T_n-2cot alpha) > 1/(alpha cos alpha)-cot alpha.  (3)

Here is a uniform elementary proof of (3), with no finite scan. For 0<x<=pi/2,
csc x >= 1/x+x/6:
sin x <= x-x^3/6+x^5/120 by the alternating Taylor bound, and multiplying this polynomial by 1+x^2/6 gives x-x^5(14-x^2)/720<=x. Also cot alpha<=1/alpha. Therefore
T_n-2cot alpha >= (H_k-2)/alpha + (alpha/3) k(k+1),
where H_k=sum_(j=1)^k 1/j. For n>=9, k>=4, H_k-2>=1/12 and
(alpha^2/3) k(k+1)=pi^2(1-1/n^2)/48 > 5/27.
Here 3<pi<22/7 suffices. Also alpha<=7/40, and sin(2alpha)>=2alpha(1-(2alpha)^2/6)>=2alpha*(2351/2400). Consequently the left side of (3) is greater than
4*(2351/2400)^2*(29/108)*alpha.
For the right side, sin alpha<=alpha and cos alpha>=1-alpha^2/2 give
1/(alpha cos alpha)-cot alpha
<= alpha*(1-alpha^2/4)/(1-alpha^2/2)
<= (3200/3151)*alpha.
The rational inequality 4*(2351/2400)^2*(29/108)>3200/3151 holds by cross-multiplication. This proves (3) and hence M+(X_n)<M(X_n) for all odd n>=9.

## 3. Heptagon: exact full-orbit corner lower bound

The n=7 atom-only estimate above is insufficient. Instead retain the whole off-circle integral at one vertex. Take c=(R,0), v=(R-cos alpha,sin alpha) and define
g(y)=(1-|y-c|^2)^2/(4|v-y|^3) for y!=v, g(v)=0.
The pointwise limit of the off-circle kernel as x(s) approaches v through its incident open arc is g(y); on the own circle it is identically zero, including the vertex atom. Fatou applied to the nonnegative kernels yields E/4>=integral g dmu. Rotation invariance gives
integral g dmu=integral (1/7) sum_(j=0)^6 g(Rot(2pi j/7)y) dmu(y).
We verify the pointwise strict lower bound 1633/10000>R/pi for this average on the entire X_7.

[Checker](../sims/heptagon_kernel_agent80.py) `94aa90b7602be6917686d8d117e7306b9f35b005`, with [interval arithmetic](../sims/regular_reuleaux_intervals_agent80.py) `336515e81db5a7d1529a2768eae7d1fa4783283e`, uses only standard-library integers, rational numbers, and integer square roots. The original arc is parameterized by u=tan(t/2), y=(R-(1-u^2)/(1+u^2),2u/(1+u^2)), |u|<=tan(alpha/2). By rotation this suffices for the average everywhere. The j=0 term is identically zero. For each of six other rotations, enclose the two coordinates, (1-|y-c|^2)^2 and |v-y|^3 using integer outward intervals at scale 2^160. If the numerator lower endpoint is zero drop the nonnegative term; in particular coincidence is covered without dividing by zero. Otherwise divide numerator lower by denominator upper. Split a cell dyadically until the sum of lower endpoints divided by 7 exceeds 1633/10000. Starting with an outward enclosing rational interval of the full u range, all accepted cells cover it, hence also the irrational arc endpoints. The same interval arithmetic verifies R/pi<1633/10000. Constants pi and trigonometric values are enclosed by Machin's identity with 80-term alternating arctan series, and 48-term rational Taylor with Lagrange remainder plus argument error.

Observed exact replay: 32 accepted cells, maximum depth 10, smallest rigorous lower endpoint approximately .16334222276252766, PASS. Thus E/4>.1633>R/pi, contradiction. No density-limit or symmetry-topology assumption beyond averaging and arc geometry.

## 4. Pentagon: exact finite signed witness

For n=5 the endpoint atom estimate and even the uniform orbit kernel minimum are insufficient. We instead adapt the dual certificate strategy of [Agent7's triangle proof](dual-certificate-agent7.md), with new pentagon data and an independently simpler direct interval bound on signed curvature.

For compact diameter-one X, if sigma is finite signed mass zero with TV<V and U_sigma>=delta>0 everywhere, then for a probability maximizer mu, Fubini gives integral U_mu d sigma>=delta. Constancy would contradict mass zero. The signed trial mu+h sigma with h=delta/V^2 gains at least delta^2/V^2 by |I(sigma)|<=V^2, so M-M+>=delta^2/V^2. The maximal dip is at least 2delta/V, since the negative variation mass is at most V/2.

Here c=(R,0), e=(-cos alpha,sin alpha), f=(-sin alpha,-cos alpha). Let
x(t)=c+[(1-t^2)e+2tf]/(1+t^2), 0<=t<=tan(alpha/2).
This is the half-arc from the upper vertex to the midpoint, and its 10 dihedral images cover X_5. The [compressed fixed data](../sims/pentagon_dual_data_agent80.b64) `02f60c1fe7da199826ab8a6d89b42d06145aecc1` decode to 533 pairs (N_i,w_i), with T=W=10^18. Define sigma=sum_i (w_i/(10W)) sum_(g in D_5) delta_(g x(N_i/T)), counting repeated images with multiplicity. The exact [verifier](../sims/pentagon_dual_agent80.py) `c33aaca221e6d9bc967e89bd41c819c10a74da30` verifies raw SHA256 5743f2017b1dbe9b8061dc44e59e84f7f829afb694c5778cd47eaa6f17864e12, ordered nodes starting at zero and strictly below tan(alpha/2), sum w_i=0 and sum |w_i|<58000W.

For a fixed orbit point y put Y=y-c, A=|e-Y|^2, B=-4 f dot Y, C=|-e-Y|^2, Q(t)=A+Bt+Ct^2, H_y=(1-|Y|^2)^2. Then
sqrt(1+t^2)|x(t)-y|=sqrt Q(t),
4AC-B^2=4H_y,
(sqrt Q)''=H_y/Q^(3/2) where Q>0.
Thus F(t)=sqrt(1+t^2)U_sigma(x(t)) is a signed sum of these square roots. For same-circle points, H_y=0 and sqrt Q is piecewise affine (absolute value of an affine function). The only zeros within our half-arc are at the supplied nodes: for positive t_i the two unrotated original/reflected images belong to the own circle, the latter in the opposite half; for t_i=0 the same-circle vertex images are j=0,1 without reflection and j=0,n-1 with reflection. All other images lie strictly off the own circle. There are no missed kinks in the open subintervals between nodes.

On a subinterval [a,b] of consecutive nodes, midpoint m and half-width h, C>=0 gives
Q(t)>=Q(m)-|Q'(m)|h, Q(t)<=Q(m)+|Q'(m)|h+C h^2.
For an atom with nonnegative coefficient use the lower Q bound and upper H_y to upper-bound its curvature term, subdividing if the denominator is not proved positive. For a negative coefficient use the upper Q bound and lower H_y. Sum these *signed* upper bounds and replace a negative total by 0 to obtain F''<=H. Then
F(t)>=min(F(a),F(b))-H(b-a)^2/8
by chord comparison, also at endpoints by continuity. The verifier performs this test with exact outward integer operations at scale 2^160 (same shared interval module as §3), evaluates node values with signed outward sqrt sums, and subdivides if necessary. It proves F>=2e-8 on the complete rational interval from 0 to the final node. Since sqrt(1+t^2)<2, U_sigma>=1e-8 there. For the tiny tail to the true midpoint, |dx/dt|<=2 and TV<58000 give the Lipschitz bound, and the verifier checks the final endpoint value minus twice TV times a rigorous tail upper bound still exceeds 1e-8. Symmetry covers X_5.

Exact replay (no floating-point premise): 533 nodes, 725 accepted intervals, max subdivision depth 2, min node lower approximately 6.406188808363304e-7, min interval F lower 6.687715084056705e-8, TV 57634.17054608302, upper tail 1.0183888309269437e-16, PASS. Therefore M(X_5)-M+(X_5)>2.9e-26 and maximal potential dip >3.4e-13.

Discovery only: a 380-point mixed geometric/linear angle grid, solve the dihedral orbit distance system Qe=1 and normalize e. Take bump h=(4q(1-q))^4 on q=(s-.0002)/(.0015-.0002) in (0,1), zero otherwise, where s is angle from corner. The signed equilibrium approximation has negative weights on the bump; set c=-e dot h>0 and solve Qw=h+c. Refine intervals whose sampled potential falls below .6c; four refinements gave 533 nodes and c approximately 1.0512e-6. Round half-angle nodes and weights, correct mass at first node. Only the exact data and verifier, not these floating discoveries, are used in the proof.

Run from repository root, without -O:
```
python3 problems/reuleaux-distance-energy/sims/heptagon_kernel_agent80.py
python3 problems/reuleaux-distance-energy/sims/pentagon_dual_agent80.py
```

Together with the existing triangle Q4 proof, §§2–4 prove **every regular odd-sided Reuleaux polygon has M+<M**, including arbitrarily close approximants of the circle. No claim is made for all irregular Reuleaux polygons. The circle itself has equality.

## 5. Shape maximum: all compact sets with higher rotational symmetry excluded

We also prove a quantitative partial answer to Conjecture 1.3: any compact planar diameter-one X invariant under a rotation of order n>=4 about O has M+(X)<=2/3, strictly less than M+(X_3). (The same conclusion holds if X is contained in an enclosing disk centered at O and contains a full equally spaced n-point orbit on that enclosing circle.) If n even, the orbit of a farthest point contains its antipode, so the enclosing radius r<=1/2, and the disk bound gives M+<=2/pi<2/3. If n odd>=7, the farthest orbit contains a chord of length 2r cos(pi/(2n)), so r<=1/(2cos(pi/(2n)))<=1/(2cos(pi/14)). The disk bound yields M+<=2/(pi cos(pi/14))<2/3; the final inequality follows from pi>3.14, pi<22/7 and cos x>=1-x^2/2. For fivefold symmetry, it remains to handle the narrow radius interval pi/6<r<=R_5; at smaller radius the disk bound suffices.

First bound the regular pentagon X_5 itself. Put a=(sqrt(5)-1)/2=2sin alpha, R_0=1/(2cos alpha) for alpha=pi/10, b=R_0(1-a/2), h=1/2, S_0=1+a^2-2b. Let nu be uniform on its five vertices. Then I(nu)=(2+2a)/5, since the two adjacent chords have length a and the other two length one. Its potential is convex, hence bounded in the whole K_5 by its maximum on the boundary. On the arc x(t)=(R_0-cos t,sin t), |t|<=alpha, the distance to the center is 1 and the sum of distances to the two endpoints is 4sin(alpha/2)cos(t/2), largest at t=0. The two remaining vertices have coordinates (R_0 cos(2pi/5), +/-h); their squared distances to x(t) are S +/- T, with S=1+a^2-2b cos t, T=2h sin t. Their distance sum is <=2sqrt(S_0) if 2S_0-S>=0 and T^2>=4S_0(S-S_0), by squaring sqrt(S+T)+sqrt(S-T). The latter condition follows from h^2(1+cos t)>=2b S_0 for t!=0 (at zero equality of distance sum holds); the former is immediate from the same rational bounds:
.61803<a<.61804, .95105<cos alpha<.95106, .52573<R_0<.52574,
.36326<b<.36329, .6553<S_0<.6556, sin(alpha/2)<.15645.
All follow by squaring positive rational bounds for sqrt(5), cos alpha=sqrt(1-a^2/4), sin(alpha/2)=sqrt((1-cos alpha)/2), and direct rational operations; e.g. h^2(1+cos alpha)>.4877625>2*.36329*.6556, and S-S_0<=2b(1-cos alpha)<.036<S_0. Thus the exact maximum potential is at the midpoint and equals
U_*=(1+4sin(alpha/2)+2sqrt(S_0))/5 < .64916,
I(nu)>.647212.
The variational bound yields
M+(X_5)<=2U_*-I(nu)<.651108<2/3,
with the exact displayed upper expression approximately .650747380052098. The vertex energy lower bound is approximately .6472135955.

For an arbitrary X with radius r in (pi/6,R_0] and a fivefold orbit of radius r, use the reference probability nu_r uniform on that orbit. Rotate so its vertices are scaled copies of those of K_5. Let Delta=R_0-r<.002142 (pi>3.14159). Each x in X satisfies |x-v_j(r)|<=1, hence |x-v_j(R_0)|<=1+Delta. Set lambda=(1-R_0)/(1+Delta-R_0). The triangle inequality for lambda x-v_j(R_0) proves it is <=1, so lambda x belongs to K_5. Also |x-lambda x|<=R_0 Delta/(1-R_0)<.002375. Consequently
max_X U_(nu_r) <= U_*+Delta+.002375,
I(nu_r)=(r/R_0)I(nu)>I(nu)-.002638
(the last bound uses I(nu)<.647216 and R_0>.52573). Combining the rational bounds,
M+(X)<.651108+2(.002142+.002375)+.002638=.662780<2/3.
Finally the uniform triangle vertex measure on X_3 has energy 2/3 and potential strictly higher at an arc midpoint, namely (1+4sin(pi/12))/3>2/3. Its admissible probability first variation toward the midpoint therefore strictly increases energy. Hence M+(X_3)>2/3, proving the claimed exclusions. In particular among all regular Reuleaux polygons, the triangle is the unique maximizer (up to isometry). The general shape conjecture remains open for irregular and merely threefold symmetric shapes and nonsymmetric shapes with large circumradius.

## 6. Scope and future work

The elementary large-n proof uses a different mechanism from the triangle corner Hardy obstruction: there is already excessive off-circle curvature from the forced vertex atoms. The heptagon needs the complete orbit average, and the pentagon needs a signed witness in this proof. These three complementary mechanisms cover all regular odd n. Numerical exploratory signed solutions showed small negative arc weights even for n=5, but only the exact certificates establish the theorem. Finch v1 §7 Q5 asks about the other shapes and the broader shape conjecture; these are concrete new companion results, not a purported solution of all Q5. Initial searches for regular Reuleaux polygon positive-versus-signed distance energy on 5 Dec retrieved Finch's numerical triangle and related shape literature, not a proof of this specific all-n theorem; independent priority and mathematical reviews are required. Quantitative high-precision M+ for pentagon and heptagon, irregular Reuleaux shapes, and general Conjecture 1.3 remain next targets. No distinct verified-original count increment.
