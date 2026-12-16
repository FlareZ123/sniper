# General coverage-density theorem and collision-tolerant Laurent results

Agent 15, 2026-12-13. Author-level companion to MO 515932; independent review pending. This does not add another original count. The earlier [all-parameter counterexample](all-alpha-and-review-agent15.md) disproves both original assertions. A7 independently sharpened the example to parity limits, and A46 independently supplied a quantitative high-density construction; neither is duplicated here. This note gives a structural theorem for *every* real-analytic periodic function and effective reductions for arbitrary real Laurent polynomials, including critical-value collisions.

## 1. Sampling and finite inverse charts

Write T=R/Z, q=1/alpha, w=1-q, and suppose alpha>1 is irrational. The original question uses alpha>2. As in the previous proofs, the closure of sampled arguments on T is exactly
\[
S_\beta=\{x:\beta x\bmod1\in[-q,0]\bmod1\}.
\]
Indeed on each residue class k mod beta, irrational rotation makes {k alpha} dense in [0,1] and the sampled argument is k/beta-{k alpha}/(alpha beta). Its complement is described by the open interval C=(0,w) in T. Let f be nonconstant, real analytic, period 1 (least-period assumption not needed in Sections 1–5). Let A_infty be the full fractional-part closure and A_beta the closure for sampled arguments.

Since f is analytic and nonconstant on the compact circle, its critical points and critical values are finite. The finitely many integer translates of critical values relevant to [0,1] partition (0,1) into finitely many open intervals J. Discard intervals without any real inverse points. Each remaining J lies in A_infty and has a constant positive number r_J of distinct real inverse branches x_1(y),...,x_r(y), including *all* levels f(x)=y+k for the relevant integers k. Choose real analytic lifts of these branches on J. This is possible by the implicit function theorem, continuation on an interval, and the absence of critical values. Every branch is strictly monotone and has finite endpoint limits (e.g. it lies in one of finitely many monotone arcs of f on T, lifted to R). In the ordinary-value version instead partition the interior of the range at its actual critical values and use only k=0. All the same arguments apply.

For regular y in J,
\[
 y\notin A_\beta\quad\Longleftrightarrow\quad
 \beta x_i(y)\bmod1\in C\quad(1\le i\le r).
\]
Proof: one sampled-closure inverse at nonintegral level yields membership by continuity of fractional part there; conversely a convergent sequence of sampled fractional values tending to y has a subsequence of arguments converging on T and with a fixed integer floor, since f is bounded. The limiting argument is in S_beta and is an inverse point of y+k. No continuity of fractional part at an integer is used. In the ordinary version the retained intervals are dense in A_infty. In the fractional version they are dense except for a possible isolated 0: this occurs exactly when the global maximum b of f is an integer and the range [a,b] has 0<b-a<1. Then A_infty={0} union [a-(b-1),1], and actual coverage of isolated 0 requires an exact sampled maximum, not merely a limiting inverse argument in S_beta. Section 3 handles this exceptional case separately.

## 2. Relation lattices and a uniform varying-coset phase law

For one chart J define
\[
L_J=\{a\in\mathbb Z^r:a\cdot x(y)\ \hbox{is constant on }J\}.
\]
This is saturated: na in L for a nonzero integer n implies a in L. Take an integer basis of L, put its rows into an ell-by-r matrix B, and let Q:T^r -> T^ell be the induced map. It is surjective, since the real matrix has full row rank. H=ker Q is a connected torus: saturation means a Smith normal form has all nonzero invariant factors 1. Write c=Q(x(y0) mod1) for any y0 in J. Every phase vector beta*x(y) mod1 lies in the coset Q^{-1}(beta*c). Let h_t be the probability Haar measure on Q^{-1}(t), obtained by translating Haar measure on H.

Each coordinate marginal of h_t is uniform on T. Otherwise the projection of H on that coordinate is a proper closed subgroup of T, so some nonzero integer multiple of the corresponding coordinate character vanishes on H. By Smith normal form the annihilator of H is exactly L; this would make that inverse branch constant, impossible. (Equivalently, connectedness gives either a trivial projection or all T.) This holds for every t.

**Uniform varying-coset law.** Let nu_beta be the pushforward of normalized Lebesgue measure on J by y -> beta*x(y) mod1. For every fixed continuous test function psi on T^r,
\[
\int\psi\,d\nu_\beta-\int\psi\,dh_{\beta c}\longrightarrow0.
\]
Proof: for a character exp(2pi i a dot u), if a in L its value under both measures is the same constant. Otherwise the analytic phase a dot x(y) is nonconstant. Trim small endpoint neighborhoods, then small neighborhoods of finitely many zeros of its derivative on the remaining compact interval. On each retained interval integration by parts gives an O(1/beta) oscillatory integral; discarded lengths can be arbitrarily small. The Haar character vanishes since a is not in L. Uniform trigonometric approximation of psi completes the proof. In particular no convergence assumption on beta*c is required.

Define
\[
P_J(t)=h_t(C^r).
\]
This is continuous on T^ell: locally lift t to R^ell and use a real right inverse of B to choose a continuous translated coset representative; dominated convergence applies to the indicator because all coordinate boundaries have Haar measure zero. The same marginal fact lets one sandwich the indicator of C^r by fixed continuous functions whose Haar integral difference is arbitrarily small uniformly in t (union bound on narrow coordinate strips). Thus
\[
 |J\setminus A_\beta|=|J|P_J(\beta c_J)+o(1).
\tag{1}
\]
The error tends to zero along all integers beta, not just fixed-coset subsequences.

Moreover P_J(t)>0 iff t belongs to
\[
U_J=Q_J(C^{r_J}).
\tag{2}
\]
Indeed a nonempty relative open subset of a compact torus coset has positive Haar measure, while the empty subset has zero measure. Thus whenever beta*c_J is outside U_J, every regular y in that chart is covered *exactly*, not merely in a limiting measure sense.

## 3. Natural density of the integers giving complete coverage

Concatenate the finitely many c_J into c_* in the product of their quotient tori. Let K be the closure of the cyclic subgroup generated by c_*. The positive integer multiples beta*c_* are equidistributed for Haar probability h_K. To check this, characters trivial on K are identically one along the orbit, and every other character gives a geometric sum with ratio !=1 and normalized average tending to zero. Trigonometric approximation on the ambient torus (restricted to K) proves equidistribution.

Before defining the final rotation space, account for the isolated-zero exception in Section 1. Take the positive-k convention of the source; if k=0 is included, the modification below is immediate. Write the finitely many maximizing points as xi_j in [0,1). An actual sampled maximum at xi_j requires
\[
  \lfloor k\alpha\rfloor/(\alpha\beta)=\xi_j+\ell,\qquad \ell\in\mathbb Z.
\]
There is at most one integer ell with r_j=alpha*(xi_j+ell) rational, because alpha is irrational. Discard points with no such ell or r_j<=0 (positive k and alpha>1 make floor(k alpha)>0). For each remaining point write r_j=a_j/b_j>0 in lowest terms. Then n=beta*r_j is a positive integer exactly when b_j divides beta, and n is an actual Beatty integer iff there exists integer k in [n/alpha,(n+1)/alpha). Both endpoints are nonintegral and q<1, so equivalently
\[
 \{\beta\xi_j\}=\{n/\alpha\}\in(w,1).
\]
Thus isolated 0 is covered exactly on the finite union of these simultaneous modular conditions. The exceptional maximum condition really does require actual attainment: in the specified range all nonmaximum fractional values lie in [a-(b-1),1), bounded away from 0. If sampling includes k=0, also allow the unconditional success of this endpoint test whenever xi_j=0 is a maximizing point; otherwise nothing changes.

Enlarge c_* by the finitely many coordinates xi_j and 1/b_j for the retained points, if the isolated-zero exception applies, and redefine K as the closure of the cyclic subgroup generated by this enlarged vector. All its positive multiples are still Haar-equidistributed by the same character proof. Define D subset K to be the union of the corresponding sets with residue coordinate 1/b_j equal to 0 modulo1 and phase coordinate xi_j in (w,1). If there are no retained points D is empty; if the k=0 exception applies D=K. In all non-isolated cases and in the ordinary version take D=K. Then D encodes the exact endpoint-attainment condition, and does not depend on inverse-chart asymptotics. (The residue coordinate ranges over a finite subgroup, so its zero fiber is relatively clopen.)

Put
\[
U=\bigcup_J\{t\in K:t_J\in U_J\},\qquad
G(t)=\sum_J|J|P_J(t_J).
\]
Then G is continuous, nonnegative, and {G>0}=U. Summing (1) gives
\[
 |A_\infty\setminus A_\beta|=G(\beta c_*)+o(1).
\tag{3}
\]
Finite chart endpoints have zero Lebesgue measure.

**Polyhedral boundary lemma.** The relative boundaries of U and D in K have Haar measure zero. For completeness, the real linear image B(0,w)^r is the interior of the full-dimensional zonotope B[0,w]^r, unless ell=0 when it is the one-point space. One way to see equality with the interior is that an interior point can be written as a strict convex combination of the image of the cube center and another point of the closed zonotope (extend the ray a little beyond the interior point), which yields an inverse strictly inside the cube. Projection modulo Z^ell therefore writes U_J locally as a finite union of open polyhedra, with finitely many facets, since the zonotope is bounded. The compact closed subgroup K of a finite-dimensional torus is a finite union of translates of a connected subtorus (standard integer-character description, or Smith normal form on its annihilator). In bounded local lifts each component is a finite union of affine slices. On each slice the boundary of an intersection with an open polyhedron is contained in the finitely many facet hyperplanes that do not contain the slice. Facet inequalities identically zero on a slice either rule out that whole open piece or, if strictly satisfied, impose no further condition. Thus the relative boundary is a finite union of lower-dimensional pieces, null for the Lebesgue/Haar measure of the slice; in dimension zero the relative boundary is empty. The same holds for finite unions, proving the assertion for U even if K lies entirely in an ambient facet. For D the finite residue constraint is relatively clopen and every retained xi_j is irrational (since xi_j+ell=r_j/alpha with nonzero rational r_j); hence its coordinate Haar marginal is uniform and endpoint boundary is null. Finite unions preserve this property.

**Theorem A (exact natural density).** For every nonconstant real-analytic period-1 f and irrational alpha>1, the natural density of
\[
\{\beta\ge1:A_\beta=A_\infty\}
\]
exists and equals
\[
h_K(D\setminus U).
\tag{4}
\]
Moreover the actual set differs from the rotation-coded set {beta: beta*c_* in D minus U} by a set of natural density zero. In the ordinary version and in the fractional version without the isolated-zero exception, D=K.

Proof. If beta*c_* lies in D minus U, (2) shows exact coverage of every chart; closedness covers their closure, and D ensures any isolated zero is actually attained. Thus the rotation-coded set is contained in the actual set. Conversely full coverage requires beta*c_* in D. In U, on any compact set E with G>0, (3) implies noncoverage for all sufficiently large beta whose orbit lies in E. For epsilon>0 take compact E_epsilon inside U with Haar measure approaching h_K(U) and boundary null: for example {G>=epsilon} at levels epsilon where h_K(G=epsilon)=0, which exist arbitrarily near zero (only countably many levels have positive measure). Both U and E_epsilon are continuity sets for equidistribution. Any exceptional full-coverage integers in U eventually lie in U minus E_epsilon, whose limiting frequency tends to zero. Finally D minus U has null relative boundary by the lemma, so its orbit frequency equals its Haar measure. This proves (4), including the density-zero exceptional statement.

If all relation constants c_J are rational modulo1, G takes finitely many values on K and the exceptional set is actually finite: its minimum positive value is positive (or there are no positive values). Hence after finitely many beta the exact rotation-coded set describes coverage. In the ordinary case and in the fractional case without isolated zero, K is finite and coverage is *eventually periodic*: every residue with G=0 gives exact coverage for all beta of that residue. For isolated zero one must retain the additional exact endpoint test D, which can involve irrational phases; eventual periodicity is not asserted in that case (unless D is trivial).

There is also a component-growth implication. On a regular chart, a connected gap interval where all branches miss S_beta has length <=w*D/beta, where D=max |f'|: along any inverse branch its phase must stay in a single lift of C, of x-length w/beta, and the image under f has length at most D times this. The number of gap intervals on the finite charts is at most C(A_beta)+O(number of charts), since each chart lies in A_infty and A_beta is a finite union of intervals/points (each sampled arc maps to an ordinary interval, then at most two fractional intervals, with possible endpoint closure). Consequently
\[
 C(A_\beta)\ge \beta\,|A_\infty\setminus A_\beta|/(wD)-O(1).
\tag{5}
\]
Also C(A_beta)<=2 beta+O(1) from the beta sampled arcs (ordinary <=beta). In particular along any orbit subsequence with G bounded below, component count is Theta(beta). If the density in (4) is less than one, a positive natural-density subset has such linear growth. If G>0 everywhere on K, all sufficiently large beta have linear growth and complete coverage is finite. No claim is made that density zero of full coverage alone implies finiteness.

## 4. Laurent polynomials: finite sign-orbit computation of every relation

Let
\[
 f(x)=F(e^{2\pi i x}),\qquad
 F(z)=\sum_{j=-m}^m a_j z^j,\quad m\ge1,\quad a_m\ne0,\quad a_{-j}=\bar a_j.
\]
No condition on critical-value coincidences is assumed. On any chart, the branch germs z_i(y)=exp(2pi i x_i(y)) are among the roots of F(z)=y+k_i. Consider the joint monodromy of all roots of these finitely many shifted equations, using paths in the complex y-plane avoiding their finite critical values. It is a finite permutation group on the disjoint union of the full 2m-root fibers for the shifts. Branch germs can be continued along any such path. Include noncircle roots for the computation, but use coefficient zero there.

Choose one path from a real regular basepoint to a sufficiently large positive real y, then continue on the positive ray to infinity. By the leading terms at the poles 0 and infinity, for every selected branch
\[
z_i(y)=|a_m|^{-\sigma_i/m}y^{\sigma_i/m}
       \exp(2\pi i(\theta+j_i/m))(1+o(1)),
\qquad
\sigma_i\in\{-1,+1\},\quad j_i\in\{0,\ldots,m-1\},
\tag{6}
\]
where theta=-arg(a_m)/(2pi m). For the large roots set z=y^{1/m}u; the scaled equation tends to a_m u^m=1, whose m roots are simple. For small roots set z=y^{-1/m}u and obtain a_{-m}u^{-m}=1, whose m roots are simple. Each expansion follows by the analytic implicit function theorem in y^{-1/m} near 0; shifts k_i do not change the leading terms. These give 2m distinct branches and exhaust the degree. Conjugate coefficients give the same leading phase grid at the two poles. The chosen argument branch of a_m merely relabels the j_i.

Let Sigma_J be the finite set of sign vectors obtained by first applying every joint monodromy permutation to the selected branches and then following the fixed path to infinity. Then the exact relation lattice is
\[
 L_J=\{a\in\mathbb Z^{r_J}:a\cdot\sigma=0\text{ for every }\sigma\in\Sigma_J\}.
\tag{7}
\]
Necessity: a constant real inverse-phase relation implies product z_i^{a_i} is constant as an analytic germ, hence its continuation on every path is the same nonzero constant. Formula (6) forces zero leading exponent, for every sign vector.

Sufficiency (elementary boundedness proof): if the dot products all vanish, every branch of the finite-valued algebraic germ Z(y)=product z_i(y)^{a_i} is bounded near infinity by (6). Every branch is bounded also near each finite y: all roots of z^m(F(z)-y-k)=0 stay bounded and bounded away from 0 on bounded y sets, by the nonzero constant and leading coefficients and elementary polynomial root bounds applied also to reciprocal roots. Take the elementary symmetric functions of the finitely many analytic continuations of Z (one may include repeated germs by taking the finite monodromy orbit with multiplicities). They are single-valued holomorphic off finitely many critical values and bounded near each excluded point, so extend to entire functions; also bounded near infinity, as all possible continuation germs on the ray exhaust the branches there and their local Puiseux expansions hold throughout a neighborhood of infinity on the finite cover. By Liouville they are constants. Thus every value of Z lies among finitely many constant polynomial roots; its analytic germ is constant. On the real chart, a dot x then lies in one discrete coset modulo integers, hence is constant as a real continuous function. This proves (7).

For any relation row a, evaluate its constant phase by (6):
\[
 a\cdot x(y)\equiv \theta\sum_i a_i+
                 {1\over m}\sum_i a_i j_i\pmod1.
\tag{8}
\]
The positive real amplitude has no effect, and the y exponent cancels. In matrix form c_J=B_J(theta*1+j/m). In particular H_J contains the circle t*sigma mod1 for every sign vector in Sigma_J. The entire computation of L_J, H_J and the offset modulo a common rotation theta is finite linear algebra given the joint monodromy, even when many shifted critical values coincide.

For algebraic coefficients one can in principle determine these data exactly: the critical values, a real sample y0 in each retained interval, and its roots are algebraic; isolate distinct critical values, pick finitely many based polygonal loops generating the punctured-plane fundamental group, and track roots on the compact paths with certified disjoint isolating neighborhoods (adaptive subdivision terminates by positive minimum root separation on each path). For the infinity labels choose a sufficiently large real point and use the analytic asymptotic separation in (6), with effective polynomial root isolation after rescaling. Integer nullspaces and zonotope images then give finite polyhedral coverage-density computations. This is a finite reduction, not a practical implementation claim for arbitrary transcendental input coefficients.

## 5. Consequences for all real Laurent polynomials

**Theorem B (no collision hypothesis).** For any nonconstant real trigonometric polynomial of maximal harmonic m, every irrational alpha>2, and all sufficiently large beta divisible by m, the ordinary and fractional component counts are Theta(beta). In particular each full-coverage set has natural density at most 1-1/m.

Proof. Fix any nonempty regular chart J. By (8) and m|beta, its phase coset is beta*theta*1+H_J. Let sigma be any sign vector from (6). Because H_J contains the entire circle t*sigma, it suffices to find t such that u+t and u-t both belong to C=(0,w) with a fixed positive margin from its boundary, for arbitrary u=beta theta mod1. Choose a fixed closed subinterval C' of C of length strictly between 1/2 and w; possible since alpha>2. The two arcs C'-u and u-C' each have length >1/2, so they intersect. The resulting point u*1+t*sigma lies in (C')^r. Translating a fixed open neighborhood of 0 in H_J, all of whose coordinate displacements are smaller than the positive margin, shows P_J(beta c_J) is bounded below by the Haar measure of that neighborhood, positive and independent of beta. Equations (1) and (5) prove the claimed growth; at least every sufficiently large multiple of m is noncovering, giving the density bound by (4). This works also for a polynomial with smaller least period and for arbitrarily degenerate finite critical values.

**Corollary C (eventual periodicity and piecewise-linear density).** If theta is rational modulo1 (e.g. even real trigonometric polynomials, whose top Fourier coefficient is real), ordinary full coverage and fractional full coverage without the isolated-zero exception of Section 1 are eventually periodic, with a period dividing any common denominator of theta and 1/m. Each residue with zero limiting missing probability gives exact coverage for every beta in that residue. Indeed all constants in (8) are rational with that denominator, so Section 3 applies. In the isolated-zero case intersect the eventually periodic chart-coverage set with the exact endpoint-attainment set D described in Section 3.

If theta is irrational, first consider ordinary coverage or fractional coverage without isolated zero, so D=K. Separate beta by residues b mod m. Along each residue beta*theta mod1 is equidistributed on T by the irrational geometric-sum argument. The phase quotient offset is the linear circle
\[
 t\longmapsto B_J(t\,\mathbf1+b\,j/m)\bmod1
\]
for each J, with the same t across charts. Its inverse image of U_J is a finite union of relatively open intervals or the whole/empty circle, by the zonotope description in Section 3. Thus the full-coverage density equals 1/m times the sum over b=0,...,m-1 of the lengths of those t for which every chart coset misses C^r. Moreover as a function of q in (0,1) this density is piecewise affine with rational coefficients and finitely many rational breakpoints: the zonotope is w times B[0,1]^r with fixed rational facet normals; the line parameter and translations b*j/m have rational coefficients. In a bounded fundamental region only finitely many lattice translates can meet these lines for 0<=w<=1. Their inequalities are strict linear inequalities in (t,w) with rational coefficients; intersections, unions and complements give interval endpoints affine rational functions of w on finitely many rationally cut subintervals, and hence the claimed length formula. For rational theta and D=K the density is rational and piecewise constant with rational breakpoints by the same finite inequalities on the finitely many offsets. In the isolated-zero case the additional endpoint-attainment condition can depend on exact rational relations with alpha; use the full enlarged rotation space and formula (4), rather than claiming the piecewise-affine parameter law there. These are exact reductions, not assertions that full coverage must be finite in the remaining general collision cases.

## 6. All-integer positive result under 2-transitive single-level monodromy, even with shifted collisions

Here F is as above and its monodromy group G on all d=2m roots of a single equation is doubly transitive. This condition is on the rational map F itself; finite critical values may coincide within a fiber or differ by integers across levels.

For one full root set, its sign vector has m plus and m minus entries. The real span V of its G-translates is the entire sum-zero subspace of R^d. Elementary proof: M=sum_g (g*sigma)(g*sigma)^T has constant diagonal d0=|G| and constant off-diagonal d1 by double transitivity. Each row sums to zero, so d1=-d0/(d-1). This positive semidefinite matrix has rank d-1, and its image is V. Thus (7) for a single equation says precisely that the constant-product exponent vectors are integer multiples of the all-ones vector.

Now consider a constant product relation across finitely many shifted equations, with exponent zero on noncircle roots. Choose the smallest shift k. A finite critical value v of F of largest real part exists: the numerator z^{m+1}F'(z) has degree 2m and nonzero constant, hence has a nonzero complex root. The branch value v-k is unique to the smallest shift block (any other block's branch value has strictly smaller real part). A small based loop around it has nontrivial permutation supported in that block, since v is a genuine branch value, and trivial action on the other blocks. The joint monodromy projects surjectively onto each single-level G: additional punctures for the other levels are regular for that level, and the usual based loops for its branch values can be chosen to avoid the extra punctures. Hence the normal closure of this supported loop in the joint group acts only on the chosen block and projects to a nontrivial normal subgroup N of G.

A doubly transitive group is primitive (a nontrivial invariant block containing two points would contain every point by transitivity of a point stabilizer on the others). Any nontrivial normal subgroup of a faithful primitive permutation group is transitive, because its orbits form invariant blocks and singleton orbits would make it trivial. Compare the constant product relation with its continuation under each supported n in N. Dividing gives a single-level constant product relation with exponent vector a_k-n*a_k, of coordinate sum zero. The single-level result forces this vector zero. Thus a_k is fixed by transitive N, hence constant on that entire d-root block. If any root was noncircle the constant is zero. Otherwise it is a multiple of the full root sum, which is independently constant by Vieta (product=(-1)^d a_{-m}/a_m). Remove that block and repeat for the smallest remaining shift, using only the remaining equations. This inductively establishes precisely the same relation lattice as in the earlier generic noncollision theorem: independent full-block sums, no other relations on real inverse phases.

For every alpha>2 the Haar probability of C^d in any fixed full-block sum coset is uniformly positive: d*w>1, so a fixed interior interval in C with length >1/d has a d-fold sum equal to T. Explicitly for every sum s one can choose all d coordinates in that interior interval, and a fixed positive relative neighborhood of such a point remains inside C^d; compactness or translation gives a uniform lower bound. Partial blocks are free and also have positive probability. Hence each nonempty chart has P bounded below for all phase offsets. By (1) and (5) the ordinary and fractional component counts are Theta(beta) along *all* integers beta. Thus complete coverage is finite for this wider Laurent class, no critical-value noncollision assumption. It includes all rational Laurent maps with doubly transitive monodromy, not just generic simple-branching ones.

One further structural observation: if the single-level group is merely primitive, the same extremal-shift argument separates the relation lattice by level, even without V=sum-zero. In fact (7) gives L_single=V^perp on integer vectors, and a_k-n*a_k in V^perp implies the orthogonal projection of a_k to the G-invariant V is fixed by the transitive normal subgroup N. Since V is contained in the sum-zero space, a fixed vector under transitive N is zero. Therefore a_k itself lies in V^perp. Each block relation is independent, and the question of uniform positive coverage gaps reduces to the individual level's sign-orbit torus. This does not settle every primitive case: the sign orbit span need not be the full sum-zero representation without further hypotheses.

## 7. Scope and reproducibility

These are author-level proofs in analytic, finite-dimensional torus, and algebraic-monodromy reasoning. No simulation is used. Formula (7) is an exact finite mathematical characterization of the lattice, not a report of computed monodromy for arbitrary examples. Theorem A covers all real-analytic period-1 functions, even when the underlying function has complicated inverse relations; B and C cover all finite Fourier polynomials. Section 6 proves the full positive result for the 2-transitive monodromy class. The original universal conjecture remains false and counted only once. For further mathematical investigation, possible nontrivial sign-orbit tori in primitive or imprimitive Laurent maps can be studied by finite permutation group methods; Peter Müller's classification of primitive groups containing a two-orbit cyclic subgroup (Ann. Sc. Norm. Sup. Pisa 12 (2013), 369–438, DOI 10.2422/2036-2145.201012_002) is relevant background but no theorem from that classification is needed or assumed here. Independent review, and a scoped external priority check, remain required for the new companions.
