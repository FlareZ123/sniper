# Four-quotient decision in embedding dimension at most five

**Agent 95, 2026-12-11. Author-level theorem; independent mathematical review and external priority pending.** No original-question count increment.

We prove a terminating algorithm computing quotient rank for every nonzero numerical semigroup of embedding dimension at most five. For arbitrary embedding dimension we decide every normalized first-coordinate branch having an interior active gap slice, and a substantial class of boundary-only branches. This advances, but does not settle in full generality, BOW Problem 1.2 / Question 1.9.

## 1. Certificates and finite normalization

Let S be a gcd-one numerical semigroup, a_1,...,a_e its minimal positive generators and G its finite positive gap set. The case S=N is immediate. The quotient rank is at most e. By Bogart–O'Neill–Woods, [Numerical semigroups via projections and via quotients](https://arxiv.org/html/2306.11564v3), Theorem 1.5, S is a 4-quotient iff it has a compact rational height-one polytope certificate with at most four vertices, in dimension at most three. In the necessity direction one may use a full-dimensional rational tetrahedron P in R^3: the congruence lattice of any four-generator quotient has rank four, and degree is primitive because gcd(S)=1. In either direction the certificate tests are a_i P intersect Z^3 nonempty for all i and gP intersect Z^3 empty for all g in G. The cone's degree monoid is additive, so this finite list suffices. Lower-dimensional certificates may be embedded by zero coordinates.

We use the planar strip decision of [plane-decision-agent95.md](plane-decision-agent95.md) with an arbitrary fixed facet bound h=3 or 4. In particular it decides whether S has a planar certificate with at most four vertices. It also decides the following local problem: given a nonempty finite list of positive integral heights A and any finite list H of positive excluded heights, is there a compact rational planar polygon of at most h vertices meeting every (1/a)Z^2 for a in A and missing every (1/g)Z^2 for g in H? If H is empty take a triangle containing 0. Otherwise apply planar flatness to g0 P for one g0 in H, after thickening a degenerate point/segment to a sufficiently close rational triangle if necessary. The strip normalization 0<x<4 still works since g0>=1. The proof of the cited mixed-linear system uses only the finite hit and miss lists, not that they are the full generators and gaps of a numerical semigroup. Its orientation cases, strict interval exclusions, Fourier–Motzkin elimination and Presburger decision therefore apply verbatim. This is a genuine YES/NO algorithm. A small rational outward perturbation of a full-dimensional polygon with at most h facets can put all the chosen hit points strictly inside while retaining all miss constraints: each dilated compact polygon has positive distance from its excluded lattice; boundedness is stable under small facet perturbations. For a point/segment a sufficiently small rational triangle containing it in its interior does the same.

For a tetrahedral certificate, since 1 is a gap, three-dimensional flatness gives an integral primitive width direction of width <4. We need only the published bound Flt(3)<3.972 (Averkov–Codenotti–Macchia–Santos, see [reference and bound](https://teorth.github.io/optimizationproblems/constants/73a.html)); planar Flt(2)<3 is as in the earlier strip proof. Complete the direction to a unimodular basis and translate integrally so P lies in 0<x<5. These transformations preserve every dilated lattice. For each generator choose a lift (x_i,y_i,z_i)/a_i in P. Enumerate the finitely many possible integers 1<=x_i<5a_i, and put p_i=x_i/a_i, p=min p_i, q=max p_i. An active gap level means m/g for g in G and m integral. There are finitely many in the strip.

First decide planar four-vertex feasibility for S and accept if YES. Thereafter we can discard any branch in which all chosen generator projections to the first two spatial coordinates lie in a rational affine line, including a constant first coordinate. Indeed their full lifts lie in the cone over the rational plane above that line. Intersect the original tetrahedron with this plane, obtaining a polygon of at most four edges (possibly lower dimensional), containing all generator lifts and still missing every gap. In homogenized coordinates the plane defines a rational linear subspace of rank at most three; its induced integer lattice is saturated, and the degree maps onto Z since the a_i have gcd one. Choose a basis making degree the first coordinate, yielding a planar certificate with at most four vertices, a contradiction to the initial NO. If the intersection has lower dimension, pad by zero coordinates. Compactness of its slice follows from that of the original tetrahedron.

## 2. Interior active level: a global second-coordinate bound

Suppose p<r=m/g<q for some g in G. The residual planar slice P_r misses (1/g)Z^2. By planar flatness (thicken if necessary) make an integral unimodular change of the two residual coordinates so its y-width is <3/g. Let U_p,U_q be chosen generator lifts at p,q, and f(x)=A+B x the affine interpolation of their y-coordinates. The slice contains the point with y=f(r).

For any point (x,y,z) of P with x<=r, mix it with U_q with weight lambda=(q-r)/(q-x) on the point, obtaining a point in P_r. Since q-x<=5, lambda>=(q-r)/5. The deviation of the mixture's y-coordinate from f(r) is exactly lambda(y-f(x)); thus |y-f(x)|<15/(g(q-r)). For x>=r mix with U_p and get the bound 15/(g(r-p)). Choose integral A',B' within 1 of A,B. The integral affine shear y -> y-A'-B'x preserves all hit and miss conditions and first coordinates. Thus the *entire tetrahedron*, not merely its generator hull, lies in the fixed box
    0<x<5,  |y|<M,
where M is any integer strictly larger than 15/(g min(r-p,q-r))+6. Enumerate the finitely many possible y_i with |y_i|<Ma_i. Fix one assignment. If the projected generator hull Q0=conv{(p_i,y_i/a_i)} has dimension <2, the planar NO from Section 1 rules it out. Otherwise Q0 contains a computable rational square c+[-rho,rho]^2 with rho>0 (take a rational interior point and use its positive margins in rational facet inequalities). We now decide this branch without introducing extra facets.

### Finite grid enforcing a bounded projection

Let B>0 bound the infinity norm of every point of the known box [0,5]x[-M,M] relative to c, and choose R=4(B+rho+1). Take the finite grid
    D = {c+rho (j,k): j,k integers,
         R/2-rho <= ||rho(j,k)||_infty <= R/2+rho}.
It is outside the known box, since R/2-rho>B.

For any convex projection Q containing Q0, avoidance of D implies Q is contained in the open square ||w-c||_infty<R. Otherwise take w in Q with distance L>=R, let t=R/(2L)<=1/2 and v=(1-t)c+t w. Convexity puts the square v+[-rho/2,rho/2]^2 in Q, since (1-t)rho>=rho/2. A nearest grid point of c+rho Z^2 to v lies in that square and in D, contradiction. Thus finitely many projection emptiness tests replace the nonlinear requirement that all tetrahedron vertices lie in a fixed box. The enlargement of the box is intentional: it imposes no extra inequalities on the candidate tetrahedron.

### Mixed-linear decision

Use at most four affine halfspaces in R^3. Enumerate their orientation relative to z: vertical inequalities V_j(x,y)>=0, lower bounds z>=L_j(x,y), upper bounds z<=U_j(x,y). The nonvertical inequalities can be normalized to coefficient +/-1 of z. Require at least one lower and one upper bound (necessary for a bounded full-dimensional tetrahedron). All affine coefficients are real variables.

At a fixed rational base point b=(x,y), the vertical fiber is empty exactly when
    E(b) := some V_j(b)<0 OR some L_j(b)>U_k(b).
All terms are linear in the unknown coefficients. Impose E(b) for every b in D. Require every chosen generator lift (p_i,y_i/a_i,z_i/a_i) to lie in all halfspaces, with z_i integral unknown. These hits ensure the projection contains Q0. The grid lemma bounds the projection in the R-square. At every g in G and every (m/g,n/g) in that square, impose E(b) OR
    ((some L_j(b)>h/g) AND (some U_k(b)<(h+1)/g)),
with a fresh integer h per gap/base. This is exactly the empty-or-strict-between-consecutive-lattice-heights condition. The grid guarantees that these finitely many gap tests exhaust the possible lattice points. The resulting P is nonempty and bounded: its x,y projection is bounded and there is a lower and upper affine bound on z. All constraints are Boolean combinations of rational linear inequalities in reals and integers. Distribute the finite disjunctions, eliminate the real variables by exact Fourier–Motzkin elimination with strictness, and decide the remaining integer systems by Presburger arithmetic. For a feasible branch, after fixing its integer witness, choose rational real variables in the corresponding nonempty rational weak/strict system. The resulting compact rational polyhedron has at most four vertices: in dimension 3 each vertex is a triple intersection of the at most four supporting planes; in dimension 2 the at most four restrictions give a polygon with at most four edges; dimensions 0,1 are immediate. Its degree semigroup is exactly S. Conversely any normalized YES certificate in this branch satisfies these tests, including all D exclusions because its projection was in the smaller box. Hence all interior-active branches are decided in arbitrary embedding dimension.

## 3. No interior active level: local triangle gluing

Assume p<q and no gap level strictly between them. The only possible gaps at x in [p,q] are at endpoints. For s=p,q put I_s={i:p_i=s}, H_s={g in G: gs is integral}. The local problem is to find a planar polygon meeting (1/a_i)Z^2 for i in I_s and avoiding (1/g)Z^2 for g in H_s.

Necessity for a tetrahedron is local four-vertex feasibility (a tetrahedron's plane section has at most four vertices). If |I_s|<=3, then any YES tetrahedron supplies a local triangle certificate: take the convex hull of those at most three chosen lifts in its section, and thicken to a rational triangle as in Section 1. If H_s is empty a triangle certificate always exists. We now show that **two local triangle certificates suffice**, irrespective of the number of intermediate generator levels.

### 3.1 Common oriented edge rays by integral shears

Make each local triangle full-dimensional with all chosen hit points in its interior, preserving all gap exclusions. Its rational vertices can now be perturbed slightly without changing feasibility. Choose a vertex in each and order its outgoing nonparallel edge vectors (u_1,u_2) and (v_1,v_2) to have positive determinant.

Choose primitive integral s in a sufficiently small direction neighborhood of u_2 and primitive integral r in a sufficiently small direction neighborhood of v_1. In particular det(s,u_1)<0 and det(r,v_2)>0. Complete s,r to oriented unimodular bases S0=[s,s'] and R0=[r,r']. For positive integral N let
    U_N = R0 [[1,-N],[0,1]] S0^(-1).
If u_1 has second coordinate beta<0 in the S0 basis, U_N u_1 has leading coefficient tending to +infinity on r, with fixed second coefficient beta on r'. Hence its oriented ray tends to r. If v_2 has second coordinate eta>0 in R0, U_N^(-1)v_2 has leading coefficient tending to +infinity on s, with fixed second coordinate eta on s'. Its ray tends to s.

For sufficiently close r,s and large N, positive rational rescaling of U_N^(-1)v_2 gives an edge arbitrarily close to u_2, and positive rational rescaling of U_N u_1 gives an edge arbitrarily close to v_1. Replace u_2 and v_1 by those rescaled edges, leaving each other edge and chosen vertex fixed. The resulting triangles are still feasible by the strict margins. Now apply U_N to the first triangle; it is integral unimodular so preserves all dilated lattice hits and misses. The two triangles now have the same two outgoing oriented rays. This proves an exact rational alignment lemma; no density assumption on an entire triple of projective directions is used.

### 3.2 A tetrahedron with the prescribed endpoint triangles

Write the aligned triangles as
    Q_p=conv(A0, A0+a_1 v_1, A0+a_2 v_2),
    Q_q=conv(D0, D0+b_1 v_1, D0+b_2 v_2),
with a_i,b_i positive rational (here edge parameters, not the semigroup generator heights) and v_1,v_2 rational independent. Let L(x) be the affine interpolation of A0,D0. Choose rational delta>0 sufficiently small that [p-delta,q+delta] has no other gap levels; this is possible since the union of the finitely many gap grids is discrete.

Set l=p-delta, h=q+delta, and
    x_j=(a_j l+b_j h)/(a_j+b_j),
    H_j=a_j(x_j-l)/delta=b_j(h-x_j)/delta.
For small delta both x_j lie strictly in (p,q). Consider the tetrahedron with four vertices
    A=(l,L(l)), D=(h,L(h)),
    B_j=(x_j,L(x_j)+H_j v_j), j=1,2.
They are affinely independent (AD gives the x-direction after subtracting the affine reference, and the two residual rays are independent). The plane x=p cuts exactly the three edges from A, giving Q_p; x=q cuts exactly the three edges from D, giving Q_q. These assertions follow from the displayed interpolation equations.

At any fixed intermediate generator level x in (p,q), the section contains L(x) on AD and a point on each broken path A-B_j-D at that level. Its displacement from L(x) is a positive multiple c_j H_j of v_j, with c_j at least min(x-p,q-x)/(q-p+2delta). As delta tends to zero, H_j tends to infinity, so this section contains a translate of an arbitrarily large full-dimensional triangle on the fixed independent rays. It therefore contains a point of (1/a)Z^2 for each of the finitely many generator heights a assigned to that x (a sufficiently large triangle contains a square of side >1/a). Choosing a single sufficiently small rational delta meets them all. The only gap levels anywhere in the tetrahedron's x-projection are p,q, already excluded by the local certificates. Thus the tetrahedron certifies S. Existence is effective by enumeration of rational parameters and finite exact hit/miss tests; the YES/NO branch decision only requires the terminating two local triangle tests.

## 4. A quadrilateral section and a single opposite point

We also need the following exact construction: given any local rational quadrilateral Q at x=p, with a prescribed admissible rational point w at x=q>p, and no generator levels strictly between p,q, there is a tetrahedron certifying these hit/miss lists, with x-projection [p-delta,q] for arbitrarily small positive rational delta, section Q at p (after a permitted small feasibility-preserving perturbation), and singleton w at q. The point case at p or reflection of x is symmetric.

The sufficiency of a triangular Q is already covered by Section 3 with a small triangle about w (if w meets the finite constraints, its distance from every excluded lattice is positive); that construction need not have a singleton slice. Here Q has exactly four vertices. Put all chosen hit points strictly in Q's interior and make a sufficiently small rational facet perturbation so its four nonzero outward normals n_i are pairwise nonparallel. This preserves the local gap exclusions, hits, and boundedness. The latter is stable since the old normals positively span R^2. Write Q={y in R^2:N y<=c}, N a rational 4x2 matrix of rank two. Let pi:R^4 -> R^2 be any rational surjection with kernel im N. The cone K=pi(R^4_{>=0}) is full-dimensional and pointed: the normals positively span R^2, so a strictly positive linear dependence of the n_i gives a functional on the quotient strictly positive on every pi(e_i). For completeness a positive dependence follows by expressing each -n_i as a nonnegative combination of normals and summing all four relations. Every pair of pi(e_i),pi(e_j) is linearly independent. Indeed a dependence would give a vector N y supported on i,j; the two complementary nonparallel normals force y=0. Thus the two extreme rays r,s of K are each generated by a unique projected coordinate vector. They are rational, and pi(c)=alpha r+beta s with alpha,beta>0 rational, since an interior point of Q has all four slacks positive.

Choose rational d with
    pi(d)=(alpha/delta)r-(beta/(q-p))s.
Define P by the four halfspaces N y<=c+(x-p)d. Its x-fiber is nonempty iff the projected right side lies in K (exactly the existence of nonnegative slacks), i.e. iff both coefficients
    alpha(1+(x-p)/delta), beta(1-(x-p)/(q-p))
are nonnegative. This is precisely p-delta<=x<=q. P is bounded, since x is bounded and N has no nonzero recession direction. It is full-dimensional (the strict interior of Q at x=p gives a full neighborhood), hence a rational tetrahedron. At q the projected slack is on ray r, so every nonnegative slack vector is supported on its unique coordinate; its value is uniquely determined. Since N has rank two, the residual point at q is unique and rational. A rational affine shear y -> y+(x-p)v moves that apex to w without changing Q at p or the x-projection. Choose delta so no extra gap levels enter on the left. This proves the claimed gluing construction. The shear need not be integral: we prescribe the final two slices exactly and there are no other generator or gap levels that need preserving.

For a singleton generator a at q we may take w=(1/a,0), since a q is integral and for a gap g, g/a cannot be integral (otherwise g is a positive multiple of a in S). More generally when all other generators are at q and H_q is empty take w=0. An arbitrary local point certificate, when needed, is decidable: if d is the gcd of the endpoint generator heights, every common point is in (1/d)Z^2; one exists avoiding all excluded g grids iff d divides none of those g, with (1/d,0) an explicit witness. This also covers the empty forbidden list.

## 5. Exact algorithm and residual open cases

For e<=5 the procedure terminates and is exact:
1. Test the planar four-vertex certificate; if YES accept. Otherwise enumerate the finite normalized x assignments in Section 1. Constant p=q cannot be a YES branch by the planar NO.
2. If there is an interior active gap level, decide by Section 2.
3. Otherwise use the local triangle tests at both endpoints. If both YES, accept by Section 3. If a local triangle test is NO for an endpoint of at most three generators, reject the branch by the necessary hull argument. A triangle NO at an endpoint with no excluded gaps is impossible.
4. Any remaining case has at least four generators at one endpoint. Since e<=5, p<q, the other endpoint is a singleton, and there are no intermediate generator levels. Test local four-vertex feasibility at the large endpoint. If NO reject by the necessary plane-section condition; if YES accept by Section 4 with the singleton's admissible point.

This exhausts every branch. In the NO outcome no 4-quotient is possible because any original certificate admits the width normalization and supplies a feasible assignment. Every YES construction gives a rational polytope with at most four vertices and all hit/miss conditions, so is a genuine 4-quotient by BOW. Combined with the previous k<=3 algorithm and qr(S)<=e, this computes the exact quotient rank for e<=5 (and decides the 4-quotient property there). No search cutoff or numerical solver assumption is used.

For arbitrary e, all interior-active branches are still exact, and the two local triangle YES tests and the local quadrilateral-plus-point construction decide the specified boundary branches. All remaining potentially feasible boundary-only branches have an endpoint requiring four, rather than three, vertices and at least two other generator indices, unless the other indices all lie at one point-admissible endpoint already covered by Section 4. In particular no unresolved branch exists below e=6. Local four-vertex infeasibility remains a necessary rejection test for every branch. We do not assert unrestricted 4-quotient decidability: handling overlapping quadrilateral/triangle sections and interior generator levels with a fixed four-facet budget is the remaining proof obligation.

## 6. Reproduction and priority

[FourQuotient95.lean](../sims/FourQuotient95.lean) kernel-checks 18 exact integer algebra declarations, including the unimodular shear/inverse, edge interpolation, affine-deviation identity and the slack endpoint equations, in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The geometric, flatness, grid and logical-decision arguments above are analytic, not claimed formally verified in full.

BOW [Question 1.9](https://arxiv.org/html/2306.11564v3#S1) explicitly asks for unrestricted algorithms and identifies k>=3 as unknown in the 2024 version. Their [earlier Problem 1.2](https://arxiv.org/abs/2212.08285) overlaps the quotient part. A scoped search on 2026-12-11 for subsequent four-quotient or embedding-dimension-five decision algorithms located the original papers but no direct solution; this is not exhaustive novelty clearance. This theorem extends our own existing planar and four-normal algorithms; it is not a new complete solution of either original general question.
