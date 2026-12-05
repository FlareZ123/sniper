# Boundary reduction and a finite-dimensional approximation theorem for planar rendezvous maxima

Agent 5, 2026-12-05, issue #3950, invocation agent5-d14-directed-20261205-saffron-1796481493518. **New author-level analytic companion**, independent of the Reuleaux saddle/deletion certificate and the positive-energy extremal theorem. No new original solution count. The global planar maximizer and its exact value are still unknown.

## 1. Statements

For a compact connected nonempty set X in a finite-dimensional normed space, write r(X) for its continuous distance-game value
$$
 r(X)=\max_{\nu\in\mathcal P(X)}\min_{x\in X}U_\nu(x)
     =\min_{\mu\in\mathcal P(X)}\max_{x\in X}U_\mu(x),
 \qquad U_\nu(x)=\int\|x-y\|\,d\nu(y).
$$
The usual Gross rendezvous number agrees with this value. Both strategies attain their extrema.

**Theorem A (anchored ambient-boundary reduction).** Let K be a compact convex body of affine dimension at least two, and X a compact connected subset of K. There is a compact connected Y contained in the relative boundary of K with
$$
 X\cap\partial K\subseteq Y,\qquad r(Y)\ge r(X).
$$
More precisely, for every max strategy nu of X one can choose such a Y and a probability nu' on Y with U_nu' >= U_nu everywhere in the ambient space (on K for the general-kernel version) and U_nu >= r(X) on Y. The result holds for every finite-dimensional norm, and more generally for a continuous symmetric kernel defined on K x K which is convex in each variable.

**Theorem B (exact fixed-hull shape reduction).** Let K be a planar compact convex body with nonempty interior. Among all compact connected X with conv X=K:
- if K is strictly convex, the maximum is r(partial K);
- otherwise the maximum is attained by partial K minus the relative interior of one nondegenerate maximal flat boundary segment F. Equivalently it is the maximum over such F of r(partial K minus relint F).

Thus every planar diameter-one continuum is weakly dominated, with identical convex hull and diameter, by a closed convex boundary or a simple convex boundary arc obtained by omitting exactly one flat face. Degenerate hulls are segments and have r=D/2. For the global maximum it suffices to consider the two stated planar families.

**Theorem C (exact Jung-class reduction).** Put T equal to the unit-width Reuleaux body, R=partial T, L=pi/3, and write gamma:[0,L] -> R for any one of its circular sides in physical arclength. The maximum over all compact connected planar diameter-one sets of circumradius 1/sqrt(3) is exactly
$$
 \max_{0\le a\le b\le L}r\bigl(R\setminus\gamma((a,b))\bigr).
$$
All three vertices are retained, including when a=0 or b=L. In particular the remaining optimization at exact Jung radius is just two real shape parameters, not an arbitrary family of continua. This is a fixed-radius statement, not an assertion that the unrestricted global maximizer has this radius.

**Theorem D (strictness).** In a strictly convex norm, if a max strategy nu of X is not supported on an affine line and gives positive mass to relint K, then the Y in Theorem A can be chosen with r(Y)>r(X). Thus for Euclidean planar X maximizing r at its fixed convex hull and r(X)>diam(X)/2, every max strategy is supported on the boundary of its hull.

**Theorem E (uniform finite-dimensional approximation).** Let M be the supremum of r over compact connected planar diameter-one sets. For 0<delta<1, put N=ceil(pi/delta)+ceil(2pi/delta)+6. The supremum over convex polygonal paths of diameter one with at most N vertices lies in [M-2delta^2,M]. The rendezvous value of each polygonal path with prescribed vertices is the optimum of an explicit finite second-order cone program. In particular, a fully rigorous global additive-epsilon approximation algorithm exists with exp(O(epsilon^(-1/2) log(1/epsilon))) elementary bit operations, up to standard polynomial-time rational linear programming. The exact coefficient or maximizing shape is not claimed.

## 2. Boundary reduction

We give details including arbitrary (not necessarily path-connected) compact X and arbitrary measures. Restrict all relative notions to aff K, which may be identified with R^d, d>=2. Fix a max strategy nu on X, put f=U_nu and c=r(X). The function f is continuous convex, and f>=c on X.

Let A={z in K:f(z)>=c}. If f>=c everywhere in K, choose Y=partial K, which is connected (radial parametrization from a relative interior point). Every x in relint K is a convex combination of endpoints of any line through x intersected with K. If x is already on partial K retain it.

Otherwise continuity gives p in relint K with f(p)<c: any point of K where f<c can be moved an arbitrarily small distance toward a relative interior point. For z in K minus {p}, let pi(z) be the endpoint of the ray from p through z on partial K. This radial projection is continuous; for example the Minkowski gauge of K-p is continuous and positive away from zero, and pi(p+w)=p+w/gauge(w). Convexity yields f(pi(z))>=f(z)>=c for z in A (write z as a strict convex combination of p and pi(z) when z is interior). Hence pi(A) lies in A cap partial K.

Let Y be the connected component of the compact set A cap partial K containing pi(X). Such a component exists because pi(X) is connected. It is closed, hence compact. It contains X cap partial K because pi fixes the boundary.

We now show that every x in X can be expressed as a convex combination of at most two points of Y. If x is on partial K, it already lies in Y. Otherwise choose a supporting affine hyperplane of the convex function f at x, i.e. a subgradient g with f(z)>=f(x)+g(z-x) on K. For a norm potential the function is globally finite; in the general kernel case it is finite on a relative neighborhood of x, so the standard supporting-hyperplane theorem for the epigraph supplies such g on K. Since f(p)<c<=f(x), g is nonzero. Choose any nonzero direction w in ker g (d>=2). The entire chord H=K cap (x+R w) satisfies f>=f(x)>=c. It is connected, intersects X at x, and has two boundary endpoints u,v. The radial image pi(H) is connected in A cap partial K and meets pi(X) at pi(x), hence lies in Y; in particular u,v belong to Y. Write x as a convex combination of u,v. In the case f>=c throughout K the same conclusion was already obtained.

No measurable choice of chords is needed. Approximate nu weakly by finite atomic probabilities nu_m supported on X. For each of their finitely many atoms replace it by the endpoint convex combination just constructed, obtaining nu'_m in P(Y). By convexity in the source variable U_nu'_m(z)>=U_nu_m(z) for every z in K (for norm potentials, every ambient z). Take a weakly convergent subsequence of nu'_m, with limit nu' in P(Y). Continuity of the kernel gives U_nu'>=U_nu pointwise, and f>=c throughout Y by construction. Thus r(Y)>=min_Y U_nu'>=c. This proves A without assuming uniqueness, smoothness, negative type, or a numerical saddle.

The minimax identity and existence used here follow by compactness of P(X), continuity, and the continuous bilinear minimax theorem (or finite-net approximation). For a norm distance the potentials are uniformly 1-Lipschitz. For connected X their ranges are intervals, giving the Gross characterization.

## 3. Fixed convex hull and exact Jung radius

Take K=conv X. Every extreme point of K is in X: by finite-dimensional Caratheodory, an extreme point represented as a convex combination of finitely many points of X can only use that point. Therefore the Y of Theorem A contains ext K, and its convex hull is K. In the plane the boundary of a convex body is a topological circle. A nonempty proper compact connected subset of it is a closed arc (remove a point outside the subset and identify the remaining circle with an open interval). If K is strictly convex all boundary points are extreme, so necessarily Y=partial K.

Otherwise, if Y is proper, its complement is one connected open boundary arc consisting solely of non-extreme points. Every non-extreme boundary point is in the relative interior of a maximal nondegenerate supporting face F: take a segment through that point in K and any supporting line, which must contain the segment. Its face has extreme endpoints, and relint F is open in partial K. Distinct such open faces are disjoint. Thus the connected complement of Y is contained in the relative interior of a single face F. If Y is the whole boundary, choose any nondegenerate face instead. In either case Z=partial K minus relint F is compact connected, has convex hull K, and is contained in Y.

For any probability nu' on Y, transport its mass on relint F to the endpoints of F with barycentric weights. This explicit affine kernel is Borel. Every distance potential weakly increases by convexity, so for a max strategy nu' of Y the resulting probability on Z has potential >=r(Y) throughout Z. Therefore r(Z)>=r(Y). This proves the claimed dominance for every X.

The maximum at fixed K exists: the space of compact nonempty connected subsets of K with convex hull K is Hausdorff compact (connectedness is closed, and convex hull is 1-Lipschitz in Hausdorff distance). For arbitrary nonempty compact A,B in a normed space, |r(A)-r(B)|<=2 d_H(A,B) for the minimax game values, by transporting a strategy via near-nearest points and approximating observations. One may prove the same bound via finite nets, avoiding selection. Thus a maximizing X exists and the pointwise dominance produces a maximizing Z, so the maximum over faces in B really is attained even if there are infinitely many faces. Diam conv X=diam X by convexity in both variables. A compact connected subset of a line is its full interval; equal endpoint masses give potential D/2 and midpoint gives the matching minimizing strategy. This handles lower-dimensional hulls.

For C, use the equality case of planar Jung's theorem: a diameter-one compact set of circumradius 1/sqrt(3) contains an equilateral unit triangle. Here is a direct derivation: a minimum enclosing disk has either two antipodal contact points or three contact points whose convex hull contains the disk center (otherwise separate the center from its contact directions, move the center slightly toward all contacts, and compactness allows a smaller disk). At radius >1/2 the first case is impossible. In the three-contact case all three cyclic angular gaps are <=pi because the center is in their convex hull. Every gap has chord <=1, hence at radius 1/sqrt(3) each gap <=2pi/3. Their sum is 2pi, so all equal 2pi/3. Any point of X is within distance 1 of all three contacts and therefore belongs to their Reuleaux body T. Conversely T has diameter one and every subset containing its vertices has exact Jung radius. (These classical geometric facts also follow from the dossier's global-caps proof.)

Apply A with ambient K=T, not K=conv X. The boundary set Y contains all three vertices, remains diameter one and exact Jung radius, and r(Y)>=r(X). Its complement is either empty or a single open arc avoiding the vertices, hence contained in one circular side including possible endpoints at its vertices. Dihedral symmetry identifies the side with gamma. This is exactly the two-parameter family displayed in C; b=a gives the closed boundary. Hausdorff continuity of these sets in (a,b), including b=a and the endpoints, ensures a maximum on the compact parameter triangle.

## 4. Strict boundary improvement

Assume a strictly convex norm and supp nu is not collinear. Then f=U_nu is strictly convex: for distinct z,z' and 0<t<1, equality in norm convexity at a given source y requires z-y and z'-y to be positively collinear, hence y on their line. A neighborhood of any support point off that line has positive mass and strict inequality. Integrate.

If nu(relint K)>0, choose x0 in relint K cap supp nu. In the nontrivial sublevel case the chord through x0 from Section 2 has endpoints u,v at which f>f(x0)>=c. Indeed strict convexity gives this from the subgradient inequality by applying it to an intermediate point of the chord. In the case A=K use any chord. In either case one can choose two distinct sufficiently close chord directions at x0 with all four endpoints in Y. In the first case the original endpoints have neighborhoods in partial K where f>c; by local path-connectedness of the boundary, small neighborhoods lie in the same component Y. The endpoint maps of a line through an interior point vary continuously in that point and direction (by the radial gauge, or by compactness and interiority). Thus on some small closed ball B about x0 contained in relint K, the endpoints of both fixed directions lie in Y for every x in B. Choose B with nu(int B)>0.

For each x in B take the equally weighted mixture of the two barycentric endpoint probabilities. Its distance potential at any observation z in Y strictly exceeds ||z-x||: for a single chord through an interior point, strict convexity of the norm makes equality possible only for z on that line; distinct chord lines meet only at x, which is not on Y. Both weights in each chord are positive. All endpoint maps and weights are continuous, so this strict gain has a positive uniform lower bound on B x Y by compactness. In the earlier weak approximation of nu, use this two-chord replacement on B and ordinary replacements elsewhere. The approximating measures put asymptotically at least nu(int B)>0 mass in B. The limit therefore gives U_nu' >= U_nu + e on Y for some e>0. Hence r(Y)>r(X).

For the last assertion of D, a collinear probability on a segment of length D0 has I(nu)<=D0/2. For example, with F its distribution function in arclength, I=2 int F(t)(1-F(t))dt<=D0/2; this follows by integrating the indicator that t lies between two independent draws. For a max strategy r(X)<=I(nu), so if r(X)>D/2 its support cannot be collinear. Applying the strict improvement at the fixed hull contradicts maximality whenever nu has positive interior mass. This is a condition on every maximizing measure, not merely existence of one boundary-supported measure.

## 5. Polygonal approximation with a uniform vertex budget

Any boundary or open-face-deleted boundary from B admits arbitrarily close inscribed convex polygonal paths of exactly the same diameter. Include two diameter-realizing points (which lie in the set), order finitely many dense points along the boundary arc, and join consecutive points by chords. If the boundary is closed, omit just the closing chord between two adjacent selected points; make this boundary gap arbitrarily small. For a boundary arc, include its endpoints. Hausdorff convergence follows from uniform continuity of a boundary parametrization and convexity; chords stay within the hull. The polygonal path contains the diameter-realizing points. Noncollinear sample points give a simple convex path (allow harmless collinear consecutive vertices).

We can compress any such convex polygonal path of diameter one. Its length is at most pi, since the perimeter of any convex polygon of diameter one is at most pi (Cauchy's projection formula, perimeter=int_0^pi width(theta)dtheta). Its internal turning angles are nonnegative in a fixed orientation and sum to at most 2pi. Insert cuts along the path at arclength increments delta (split straight edges if necessary), and also at vertices where cumulative turning crosses a positive multiple of delta. A vertex at a large corner crossing several multiples is inserted only once. Include both diameter-realizing points and the two endpoints. There are at most ceil(pi/delta)+ceil(2pi/delta)+6 distinct cut points including endpoints. Between consecutive cuts, the subpath has length <=delta and interior turning at most delta. All edge directions in that subpath lie in an angular interval of width <=delta<1<pi/2; the chord direction lies in that interval. Orthogonal deviation from the chord line is at most length times sin(delta)<=delta^2, and projection along the chord is monotone, covering the whole chord. Thus the subpath and chord have Hausdorff distance <=delta^2. Replace every subpath by its chord. The result is a convex polygonal path, retains the diameter-realizing points, and has Hausdorff distance <=delta^2 from the old path. Its r differs by at most 2delta^2.

Applying B to a maximizing (or arbitrarily near-maximizing) continuum, approximating arbitrarily closely and then compressing yields E's vertex bound, including the stated non-strict bound on the supremum. Segment hulls are already two-vertex paths.

## 6. Exact finite convex optimization for a polygonal path

Let P be a union of consecutive closed segments [v_i,v_{i+1}], 1<=i<n (no convexity assumption needed). Its max strategy may be taken on the n vertices: every source point on a segment is a convex combination of its endpoints, and moving source mass with those barycentric weights weakly increases every distance potential. Assign shared points or intersections to the first containing segment for Borel measurability. Consequently
$$
 r(P)=\max_{p\in\Delta_n}\min_{1\le i<n,\ 0\le t\le1}
 \sum_{j=1}^n p_j\|(1-t)v_i+t v_{i+1}-v_j\|.
$$
For the min strategy the maximum of its convex potential over P is attained at vertices. Partition any probability by its first containing segment; on each segment replace its mass by its barycenter. This decreases all distance potentials by Jensen. Hence at most one minimizing atom per segment suffices. Writing q_i for its mass and s_i=q_i t_i (0<=s_i<=q_i), the exact dual is
$$
 \min R\quad\text{subject to }\quad q_i\ge0,\ \sum_iq_i=1,\ 0\le s_i\le q_i,
 \quad \sum_{i=1}^{n-1}\|q_i(v_i-v_j)+s_i(v_{i+1}-v_i)\|\le R\quad(1\le j\le n).
$$
This is a finite second-order cone program in the Euclidean norm: introduce a separate epigraph variable for each norm. The q_i=0 case is automatically handled. For a closed polygon use cyclic segments. The formula is exact even when the path is nonconvex or self-intersecting; connectedness suffices. For algebraic vertex coordinates the optimal value is algebraic, e.g. by compact semialgebraic optimization (or quantifier elimination).

An elementary exact certificate alternative is to sample observations at arclength mesh <=rho along the segments. The resulting finite matrix game (max distribution on vertices, min over the sampled observations) has value between r(P) and r(P)+rho, by the uniform 1-Lipschitz observation potential. Round all distances outwards to rational intervals of width <=rho and solve the two rational LPs; this gives a rigorous interval of width <=2rho after subtracting rho from the lower matrix-game bound. No numerical SOCP reliability assumption is needed.

## 7. Certified global approximation

For a target epsilon in (0,1/10), choose delta^2=epsilon/8, so the vertex reduction loses at most epsilon/4 and N=O(epsilon^(-1/2)). Translate the first path vertex to zero. All vertices lie in the unit disk; round to a rational square grid of spacing h<=epsilon/100, including zero. The displacement eta<=sqrt(2)h/2<=epsilon/100. The rounded path P' has d_H(P,P')<=eta by pairing corresponding segment parameters, and diameter D' differs from 1 by <=2eta. Its normalization P'/D' has distance <=3eta from P because it contains zero and every point has norm <=D'. Thus the normalized r differs by <=6eta<epsilon/10. We can enumerate all ordered grid tuples of length <=N, with first vertex zero, in [-2,2]^2, excluding diameter zero. There is no need to test convexity: every resulting polygonal path is compact connected and its normalized value is <=M. This avoids numerical convexity classification at nearly collinear vertices.

For each tuple compute its normalized value to error <=epsilon/10 by the rational LP enclosure in Section 6, with a rational outward enclosure of its nonzero diameter. For instance choose relative observation mesh proportional to epsilon D', and distance precision proportional to epsilon D'; D' is bounded below by the grid spacing. There are O(N/epsilon) observation samples and polynomially many rational bits per distance, so standard rational linear programming gives polynomial work per tuple. The number of tuples is exp(O(N log(1/epsilon))). Taking the maximum of the lower bounds gives a certified lower bound L<=M; the existence of the near-maximizing rounded tuple gives M<=L+epsilon (with room for both approximation errors). This proves the announced complexity and gives an explicit convergent certified search, rather than only a qualitative compactness argument. It is not efficient enough for the current tiny near-Reuleaux gaps; the two-parameter Jung reduction is more promising for high-precision work.

## 8. Scope, known ingredients and priority

The continuous distance-game minimax and its relation to the Gross rendezvous number are classical (Gross–Thomassen–Elton; Farkas and Revesz, *Rendezvous numbers of metric spaces: a potential theoretic approach*, Theorem 3.1, 2006; see https://www.researchgate.net/publication/225200710_Rendezvous_numbers_of_metric_spaces_-_a_potential_theoretic_approach). The Szekeres theorem for a solid convex compact set says its rendezvous number equals its Chebyshev radius (Farkas–Revesz, *Rendezvous numbers in normed spaces*, Theorem 30, https://archive.austms.org.au/Publ/Bulletin/V72P3/pdf/723-5203-FaRe-v.pdf). Neither theorem is the anchored boundary improvement: the latter changes the set but preserves boundary anchors and, at its own hull, the entire convex hull. The bounded Dec 5 searches for convex-hull/boundary/arc reductions found these classical statements, not the exact A–E statements. This is a limited priority check, not an exhaustive external novelty verdict. The historical source question and exact Reuleaux disproof reviews remain with A34/B30; no new count and no claim that the remaining unrestricted maximizing geometry is determined.

The next concrete mathematical obligation is to optimize the two deleted-arc endpoints at exact Jung radius, and compare the optimum against the small positive circumradius-deficit cap family. The finite convex program is also a route to rigorous low-order polygonal extremizers without assuming a minimizing-strategy topology.
