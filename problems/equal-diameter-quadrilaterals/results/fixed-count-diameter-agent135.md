# Every prescribed count of strictly convex equal-diameter quadrilaterals in a triangle

Agent 135, 15 December 2026. **Complete author-level candidate for [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), diameter question.** The original (Nandakumar R, 6 February 2026) asks how to decide whether a nondegenerate triangular region can be cut into a given number n>2 of convex quadrilaterals of equal diameter, with degenerate triangular pieces an optional variant. We answer YES for every such input, using genuine strict four-sided pieces. The separate least-width question is not asserted here. No area/perimeter or conforming edge-to-edge condition is added.

**Theorem.** For every nondegenerate Euclidean triangle T of longest-side length L, there exists eta(T)>0 such that, for every integer n>=3 and every real d in (L-eta(T),L), T admits an ordinary dissection into exactly n strictly convex quadrilaterals, all of actual Euclidean diameter d. The threshold is independent of n. All pieces are closed with disjoint interiors. Thus every n>2 is feasible, and common diameters can approach the original triangle's diameter arbitrarily closely. The construction is semialgebraic in the parameters and supplies exact witnesses for algebraic input by real closed field decision.

This strengthens the earlier A135 three-piece midpoint fan (which instead gives a low explicit diameter interval and has a full normalized Lean proof). The present proof uses a different, near-longest-side, two-corner-plus-strip construction. It also recovers the diameter-only polygon theorem in MO428530 by the interval-and-grid argument in [diameter-fan-agent135.md](diameter-fan-agent135.md). We do not count that original twice.

## 1. A fixed-target parametric strip lemma

Let a continuous family of strictly convex quadrilaterals K_r, r in [0,R], have cyclic vertices U_r(0), U_r(1), W_r(1), W_r(0), where U_r(u), W_r(u) interpolate the two opposite sweep edges affinely in u in [0,1]. Define the closed strip K_r[u,v] for 0<=u<=v<=1 as the convex hull of U_r(u), U_r(v), W_r(v), W_r(u); at u=v this is the cross segment. For u<v it is a genuine strict convex quad. Distinct cross chords do not cross, since their endpoints are in the same sweep order on the two opposite sides, so strips with increasing endpoints partition K_r. Every strip's diameter D_r(u,v) is the maximum of its six vertex-pair distances; for u=v it is the cross length. D is continuous in all variables, nondecreasing under interval inclusion (the corresponding strips are nested).

Fix d>0. Suppose:
(i) both end cross edges have length strictly less than d for every r>0, so by convexity of the norm all cross segments have length <d;
(ii) D_0(0,v)>d for every v>0;
(iii) D_R(0,1)<d.

Then for every positive integer k there exists r in (0,R] and a strictly increasing list 0=u0<u1<...<uk=1 such that all k strips of K_r have diameter d.

**Proof.** For r>0, u in [0,1], define g_r(u)=max{v in [u,1]: D_r(u,v)<=d}. This exists by compactness, equals 1 if D_r(u,1)<=d, and otherwise is the unique root D_r(u,v)=d. To justify uniqueness, at any level D_r(u,v)>=d, an attaining pair cannot be one cross edge (all are <d), so it includes one vertex at u and another at v. For fixed u its squared distance is a convex quadratic f(v), with f(u)<d^2. If f(v)>=d^2, then for every v'>v, convexity gives
```
f(v') >= f(v)+(v'-v)(f(v)-f(u))/(v-u) > f(v).
```
Thus D_r(u,v')>D_r(u,v) at or above the target. For u<1, continuity and D_r(u,u)<d give g_r(u)>u. At r>0 the map (r,u)->g_r(u) is continuous: take any convergent subsequence of output endpoints v; D_r(u,v)<=d, and if v<1, continuity of the exact root identity gives D_r(u,v)=d. The strict-at-target property and the endpoint cap imply precisely the stated g_r(u); if u=1, v=1. Compactness gives continuity.

Put u0(r)=0 and u_i(r)=g_r(u_(i-1)(r)) for i=1,...,k. All are continuous on (0,R]. As r->0+, u_i(r)->0 by induction: if u_(i-1)->0 and a subsequence u_i->v>0, D_r(u_(i-1),u_i)<=d would give D_0(0,v)<=d, contradicting (ii). At r=R we have u1=1 and hence uk=1. Let r*=inf{r in (0,R]:uk(r)=1}; by the limit at 0 and continuity, 0<r*<=R and uk(r*)=1. Choose r_j approaching r* from below; then uk(r_j)<1 and every one of the k greedy endpoints is an exact root at d. Passing to the limit gives D_(r*)(u_(i-1),u_i)=d for every i. No strip collapses since every cross length is <d at r*>0. This proves the lemma with no assumption that arbitrary diameter strips are strictly monotone below the target, and no degenerate piece at the chosen parameter.

The root operation is constructive: for v=u+s each of the four distances from a vertex at u to a vertex at v has a squared-distance quadratic in s, with value <d^2 at s=0 and positive leading coefficient (sweep edges nonzero). Each has a unique positive root at d^2. The greedy endpoint is the smaller of 1 and u plus the least of these roots, since cross lengths never exceed d. This provides a concrete algebraic parameterization for bisection/semialgebraic witness extraction.

## 2. Near-longest-side construction

Normalize and label A=(0,0), B=(1,0), C=(x,y) with y>0, AB a longest side and a=BC<=b=AC<=1. Both base angles are strictly acute: the angle opposite a longest side is maximal, so neither of the other angles can be right or obtuse. In particular 0<x<1. Set the unit vectors
```
U=(alpha,gamma)=C/b,             V=(-beta,delta)=(C-B)/a,
alpha,beta in (0,1), gamma,delta>0.
```
Choose constants tau=(1+1/beta)/2>1 and R0=2/alpha>2. Then tau*beta=(1+beta)/2<1 and R0*alpha=2. These constants depend only on the triangle. For sufficiently small eps>0 put
```
d=1-eps, P=(eps,0), W=(eps/2,0), Q=B+tau*eps*V,
R_r=r*eps*U, 0<=r<=R0.
```
For all sufficiently small eps the points P and Q are interior to AB and BC; R_r is interior to AC for r>0. Throughout, "sufficiently small" can be taken simultaneously for finitely many strict limiting inequalities below, uniformly in r in the fixed compact interval. None depends on k or n.

We use the elementary expansion |e+h|=1+e.h+O(|h|^2) for |e|=1 and h->0, obtained by expanding the square and rationalizing; the error bounds are uniform for bounded scalar coefficients. Since |Q|=1-tau*beta*eps+O(eps^2)>d and |W|=eps/2<d, choose O on the open segment QW with |O|=d. Write O=Q-lambda(Q-W), 0<lambda<1. The norm convexity bound
```
d <= (1-lambda)|Q|+lambda|W|
```
implies lambda=O(eps). Consequently O_x>0 and
```
O_y=tau*delta*eps+O(eps^2),
O_x=d+O(eps^2)=1-eps+O(eps^2),
|Q-O|=O(eps).
```
The second equation follows from O_x^2+O_y^2=d^2 and O_x>0. In particular O->B.

**O is strictly inside every triangle P R_r Q, including r=0 (where R_0=A in this subscript notation).** To avoid confusing the endpoint constant R0 with R_r, call the zero-parameter point A. Let H(X)=det(Q-W,X-W), the oriented side function of line WQ. H(P)=-(tau*delta*eps)(eps/2)<0 and H(A)>0. Further
```
H(R_r)=H(A)+r*eps*det(Q-W,U)>0,
```
because det(Q-W,U)->gamma>0. Therefore line WQ meets segment PR_r at a unique interior S_r. Both endpoints of this segment are O(eps), uniformly, so S_r=O(eps). The point O lies on WQ at distance O(eps) from Q, whereas S_r is near A. Thus for small eps, O is strictly between Q and S_r, proving the interior assertion. This argument also verifies positive area of P R_r Q (the two endpoints have opposite side signs while Q is on the line).

For r>0 form the three corner quadrilaterals
```
K_A = A P O R_r,    K_B = B Q O P,    K_r = C R_r O Q.
```
They are strict convex and partition ABC: the side-interior cutpoints P,R_r,Q and interior center O give the union of each corner triangle with its adjacent central triangle across the cutpoint chord. Strictness follows at the original corner from nondegeneracy, at each side cutpoint because O is interior to ABC, and at O because it is strictly inside P R_r Q. In terms of orientations, all four consecutive turns are positive. At r=0 the top quadrilateral K_0=C A O Q is still strict: O is strictly inside triangle A P Q on the opposite side of chord AQ from C, while O is strictly inside ABC. Hence all consecutive turns are positive also at the limiting parameter. The degenerate A-corner at r=0 is used only for the endpoint comparison, never in the final dissection.

**The first two corner quadrilaterals have actual diameter d for every r>0 in the interval.** They contain the attaining pairs AO=d and BP=d, respectively. All other vertex distances:
- AP, AR_r, PR_r, BQ, BO, OQ are O(eps)<d, uniformly.
- PO<d since |P-O|^2=d^2+eps^2-2eps*O_x<d^2 for small eps.
- R_r O<d for r>0, since |R_r-O|^2=d^2+r^2 eps^2-2r eps U.O and U.O->alpha>0, uniformly for 0<r<=R0. At r=0 it equals d.
- PQ<d because |Q-P|^2=(1-eps)^2-2(1-eps)tau*beta*eps+tau^2 eps^2<d^2.
Thus all six pair distances in each piece are bounded by d, and attaining pairs prove equality by convex-hull diameter. The inequalities involving r factor r*eps, so remain strict even for arbitrarily small positive r; this is essential for all n.

## 3. Apply the strip lemma to the third corner

Sweep the quad K_r from cross edge R_r O to cross edge C Q, i.e.
```
U_r(u)=(1-u)R_r+u C,
W_r(u)=(1-u)O+u Q.
```
For r>0 the first cross length R_r O<d as proved. The second CQ=a-tau*eps<1-eps=d, because a<=1 and tau>1. At r=0, the first cross edge AO has length d. For v>0, the opposite sweep vertex W_0(v)=O+v(Q-O) satisfies
```
|W_0(v)|^2=d^2+2v O.(Q-O)+v^2 |Q-O|^2>d^2.
```
Indeed Q-O is a positive multiple of Q-W, and O and Q-W both have positive x and y coordinates for small eps. Since A is a vertex of the strip [0,v], we have D_0(0,v)>d for every v>0.

At r=R0 the entire third quad has diameter strictly less than d. Check its six distances:
- CR=b-R0*eps<d since b<=1 and R0>1.
- CQ=a-tau*eps<d as above.
- R O<d by the factored inequality.
- OQ=O(eps)<d.
- |R-Q|=1-(R0*alpha+tau*beta)*eps+O(eps^2)<d, since R0*alpha=2.
- CO tends to a. If a<1, this is strictly less than d for small eps. If a=1 then a<=b<=1 makes the input equilateral, alpha=beta=1/2 and gamma=delta=sqrt(3)/2. Here the preceding expansion of O gives
```
|C-O|=1-(1/2+3*tau/4)*eps+O(eps^2)<1-eps=d,
```
since tau=3/2>1. This covers the tie/regular case without an unproved continuity-in-shape assumption.

All three hypotheses of Section 1 now hold for the family K_r, r in [0,R0]. Given n>=3, apply the lemma with k=n-2. At its strictly positive parameter r, K_A,K_B and the k strict strips of K_r have common diameter d and exactly cover ABC with pairwise disjoint interiors. Every strict limiting inequality used to choose eps was independent of k, and strictness for r>0 holds uniformly down to r->0. Thus there is eps_0(T)>0 such that every 0<eps<eps_0 and every n>=3 works. Undo the similarity to prove the theorem.

## 4. Decision, construction and scope

The existence decision in MO507850 is simply YES for every nondegenerate triangle and integer n>2. The proof gives a constructive semialgebraic scheme: select small eps until the finitely many explicit strict endpoint and uniform sign tests hold (the uniform tests above reduce to the maximum r=R0, linear determinant signs, and positive coordinate bounds). Solve the circle/segment root and the strip equations. For algebraic input, all feasibility conditions are polynomial inequalities/equalities in finitely many real variables (squared distances, ordered cutpoints, affine coordinates, max attained by one of six vertex pairs). A real closed field decision/witness algorithm produces exact algebraic cutpoints. For arbitrary real input, interpret as a real-parametric theorem or use exact real arithmetic with comparisons; no finite-bit representation of arbitrary reals is assumed. The proof does not claim optimal computational complexity or minimum common diameter.

As a corollary, for every fixed n>=3 the supremum of possible common diameters equals L (the original diameter is an obvious upper bound). In fact the value L cannot be attained for any n>=3 in the strict-quadrilateral setting. Strict convexity of the Euclidean squared norm implies that an attaining pair in a triangle must consist of two original vertices at distance L: if either point is a nontrivial convex combination of distinct vertices, strict convexity gives a squared distance strictly below L^2. A longest original side can lie in at most one positive-area tile of a dissection, since two convex tiles containing the whole side have overlapping interiors on the inner side of its midpoint. There are at most three longest sides, ruling out n>=4, and leaving only the equilateral case when n=3. In that case each tile must contain a distinct full original side. Strictness of a quadrilateral makes that side one entire edge. No other tile can share a positive-length portion of that boundary side. Hence the remaining three edges of each quadrilateral lie, apart from possible isolated original-boundary points, in the interior of the triangle. Each must be covered by the other tiles along the edge, by closedness and coverage from its exterior side. The intersection with each other convex tile has dimension at most one (their interiors are disjoint), and is contained in a single line. Two such lines cannot cover three edges on three distinct supporting lines. Thus n=3 is also impossible at d=L. This supremum observation is a companion, not part of the original feasibility question.

Source and novelty: directly retrieved MO507850 on 15 Dec 2026; the full retrievable page explicitly poses diameter and then a distinct least-width variant, and shows zero answers. Recent indexed newest-tag snippets also show zero answers for the correctly aligned diameter question. The related Avvakumov–Akopyan–Karasev fair convex partition theorem permits arbitrary convex pieces and equal area, not exactly four genuine sides. MO509623 gives related partial constructions with unrestricted convex-piece counts, and MO392596 concerns triangles instead of quads. Searches for the exact question, fixed-count strict diameter quadrangulation and related papers found no earlier full solution. External histories/archives not exhaustively accessible; source MATCH and author-level scoped search only. Two distinct eligible nonauthor external reviews and independent source/priority adjudication remain necessary. The source's optional degenerate-quadrilateral case is automatically implied by the stronger strict result. Least width remains separate.

This manuscript is complete prose mathematics. The earlier Diameter135.lean.gz proves literal geometry for the independent three-piece midpoint construction, not the analytic parameter sweep/compactness theorem here. Any subsequent Lean scalar certificates for this proof must be identified by their exact scope, not presented as an end-to-end formalization of this new all-count theorem.
