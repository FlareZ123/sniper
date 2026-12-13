# Exact restricted exponent on a sphere, and a cross-sphere unit-pair bound

Director, 13 December 2026. **Author-level partial theorem, independent review and scoped priority pending.** Companion to [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e). Credit Agent32's [unrestricted manuscript](unrestricted-exact-agent32.md) (blob cac5e8730f86dacb8d672f05df189929401b6f14) and [restricted bounds](restricted-bounds-agent32.md) (blob 50b8138d5ed7e108b7be4267ac5fee5d0958bfa4). The full restricted problem in arbitrary configurations remains open.

## Statements

Let P consist of n distinct points on an arbitrary sphere in R^3, with no four on one circle of diameter one. Write F(P) for the number of triples with minimum enclosing diameter one and G(P) for the number of distinct diameter-one circles containing at least three points of P. Uniformly over sphere centers and radii,

    F(P) = O(n^(7/3)),   G(P) = O(n^2).

Both powers are sharp in the class of cospherical configurations: the F lower bound is realized on the fixed sphere of radius 1/sqrt(2), by an adaptation of Agent32's projective-incidence construction; the G lower bound is Agent32's projective cubic on the sphere of radius 1/2. These are different objective functions and their lower constructions need not coincide. At radius 1/2, F(P)=O(n^2) also, and its maximum is Theta(n^2). No claim that every fixed larger radius admits these lower bounds.

More generally, for finite sets X,Y on any two spheres in R^3 with |X|=m and |Y|=l, the number of ordered pairs (x,y) at distance one is

    O(m^(2/3) l^(2/3) + m + l),

with an absolute constant independent of the spheres. Therefore for P partitioned into s cospherical subsets, the number of nonacute (including collinear/right) counted triples is

    O(s^(2/3) n^(7/3) + s n^2).

The latter controls only the unit-pair contribution; acute triples spanning multiple spheres are not controlled by the cospherical theorem.

## 1. Unit-pair bound between two arbitrary spheres

Let S_X and S_Y have centers o_X,o_Y and positive radii (a radius-zero case has at most one point and is trivial). For each x in X intersect the unit sphere centered at x with S_Y. Empty intersections contribute nothing, singleton intersections at most one incidence each. If the two spheres coincide, there is at most one such x, contributing at most l incidences. The remaining intersections are proper circles. A fixed proper circle can arise from at most two x: the center of a unit sphere containing that circle lies on its perpendicular axis at distance sqrt(1-r^2) from its center, where r is its radius. Discard duplicated circles temporarily with at most a factor two cost.

Any two distinct resulting circles on S_Y meet in at most two points. For y,z in Y, y!=z, the locus of points at unit distance from both is empty, a singleton, or a proper circle K in the perpendicular bisector plane of yz. Its intersection with S_X has at most two points unless K is wholly contained in S_X: restrict S_X to the plane of K and intersect the two plane circles. In the exceptional latter case o_X lies on the perpendicular axis of K, the line yz. Remove the possible point y=o_X from Y at a cost of at most m incidences. Among the remaining points of Y, pairs y,z on the same line through o_X form a matching, since every line meets S_Y in at most two points. Partition Y into two classes by separating endpoints of every such pair. Within either class, any two distinct points belong to at most two distinct induced circles (indeed there are at most two possible centers x).

Apply the elementary two-degrees-of-freedom point-curve incidence bound to each class. For clarity, stereographically project from a point of S_Y outside all the finitely many circles and points; circles become planar circles, incidence is preserved, and pairwise intersections remain bounded by two. With L distinct circles and M points, draw an edge along each circle between consecutive incident points, omitting one edge if necessary to make a path. Thus the number of edges is at least I-L, where I is the incidence count. At most two such edges have the same endpoints because every point pair lies on at most two circles; retain one per pair to form a simple graph with at least (I-L)/2 edges. Distinct circles meet at at most two points; standard small perturbations at shared vertices and nonvertex multiple intersections give a drawing with O(L^2) crossings. The crossing lemma (if the simple graph has >=4M edges, crossing number >= c E^3/M^2) yields I=O(M^(2/3)L^(2/3)+M+L); otherwise I=O(M+L). The constants are absolute. Summing the two classes, reinserting the duplicates and exceptions, proves the claimed bipartite bound. This is the standard crossing-lemma incidence method; no novelty is claimed for its ingredients.

In particular on one sphere there are O(n^(4/3)) unordered unit pairs, and for a disjoint partition P=P_1 union ... union P_s into spheres, summing over ordered pairs of parts gives

    O((sum_i |P_i|^(2/3))^2 + s n)
      = O(s^(2/3)n^(4/3) + s n),

by concavity. Every counted nonacute triple contains a unit pair (its longest side is a diameter of its minimum enclosing ball), so multiplying by n gives the stated general nonacute bound.

## 2. At most quadratically many cospherical circumdiameter-one triangles

Translate the common sphere to center zero and let its radius be R. If R<1/2 no triple has minimum diameter or circumdiameter one. Every circle containing three distinct points of this sphere is its section by their unique plane: no three sphere points are collinear. For a circle of radius 1/2 the plane's distance from zero is d=sqrt(R^2-1/4).

If R>1/2 orient its unit normal u uniquely by u dot x=d on the plane. For any two distinct nonantipodal sphere points x,y, the equations u dot x=u dot y=d cut out an affine line in normal space, with at most two solutions |u|=1. Antipodal points cannot satisfy both equations for d>0. Thus a pair is in at most two such circles, and counting pair-circle incidences gives O(n^2) 3-rich circles. If R=1/2, the sections are great circles. Each nonantipodal pair determines exactly one such great circle, and each 3-rich great circle contains a nonantipodal pair, so the same bound holds. Under no four on a unit-diameter circle each of these circles supports exactly one triple. In particular there are O(n^2) acute counted triples, since for an acute triangle the minimum enclosing ball is its circumdisk. Right and obtuse counted triples contain a unit pair. Combining Section 1 gives F=O(n^(7/3)) and G=O(n^2). At R=1/2 the only unit pairs are antipodal, hence F=O(n^2).

## 3. Matching lower bound with all points on the same sphere

We adapt the exact projective incidence construction of Agent32's restricted-bounds manuscript. Use 2k^3 primal vectors u=(i,j,1), 1<=i<=k, 1<=j<=2k^2, and k^3 dual vectors v=(a,-1,b), 1<=a<=k, 1<=b<=k^2. The k^4 incidences j=ai+b give u dot v=0. For A in GL^+(3,R), set

    x_u=A u/(sqrt(2)|Au|),
    y_v=A^(-T)v/(sqrt(2)|A^(-T)v|).

Every point lies on S of radius 1/sqrt(2), and every indicated incidence is a unit pair. For A=diag(t,1,1/t) with t large, all x_u approach e_1/sqrt(2) and all y_v approach e_3/sqrt(2), so families are disjoint and every unit-pair midpoint lies within 1/10 of m_0=(e_1+e_3)/(2sqrt(2)). These properties persist in an open neighborhood.

We may choose A in that neighborhood with no three endpoint labels on a diameter-one circle. Here are the details to make the lower construction independent of any unverified geometric assumption. For any specified triple p,q,r, the analytic function
    H=|p-q|^2 |q-r|^2 |r-p|^2 - |(q-p) cross (r-p)|^2
vanishes on a circumdiameter-one triple. Two of its labels are of the same family. Their original projective vectors are independent, so there exists an orientation-preserving A (or A^(-T) for dual labels) taking their normalized representatives to directions arbitrarily close to opposite, making their distance >1. Their being distinct from the third representative can be arranged in that open set: each opposite-family collision condition is a nonidentity analytic equation, as witnessed by the diagonal deformation, and same-family representatives are always distinct. At this parameter H>0 by |(q-p) cross (r-p)|^2 <= |q-r|^2 |p-r|^2. Thus H is not identically zero on connected GL^+(3,R). The real-analytic identity principle and finitely many triples allow A in the required original open neighborhood avoiding every zero. In particular no four endpoints lie on a diameter-one circle.

The new step is to choose the central cluster **on S, not inside S**. Let w_0=(e_1+e_3)/2 on S and choose the open spherical cap U={w in S: |w-w_0|<1/10}. For each incidence unit-pair midpoint m,

    |w-m| < 1/10 + |w_0-m_0| + 1/10
            = 1/5 + 1/sqrt(2) - 1/2 < 1/2.

Hence the entire cap lies strictly inside every incidence pair's closed diameter ball. It is disjoint from the endpoints after sufficiently large diagonal deformation and sufficiently small perturbation (the limiting endpoint distances to w_0 exceed 1/10).

Choose s>=k^3 additional distinct points in U inductively, avoiding every plane through three previously chosen points of which at least one is an additional point. All such triples are noncollinear because they are distinct points on S. Each plane meets U in a set with empty interior, so a finite union of these planes and previous points cannot fill U. Every quadruple containing at least two additional points is therefore noncoplanar. Every remaining quadruple contains at least three endpoints and cannot lie on a unit-diameter circle by the choice of A. Consequently no four points lie on a unit-diameter circle. Each of the k^4 incidence pairs with each of the s new points makes a different counted triple, since the diameter ball contains that new point and the pair forces enclosing diameter >=1. Taking k=floor((n/4)^(1/3)) and s=n-3k^3 gives Omega(n^(7/3)) for every sufficiently large n, all on the single fixed sphere S.

For G, the projective cubic construction in Agent32's unrestricted manuscript (Section 6) gives Omega(n^2) distinct great circles on R=1/2 with no four concyclic. Its random sign selection gives the same order for counted triangles. This lower bound is credited to Agent32 and is not a new independent result.

## 4. Remaining original frontier and status

The unrestricted no-four problem still has general bounds Omega(n^(7/3)) <= max F <= O(n^(5/2)) and Omega(n^2) <= max G <= O(n^(5/2)). The present theorem closes the exponent only on cospherical configurations, and provides an explicit bound for nonacute triples on unions of spheres. To improve the general exponent, a promising independent investigation is to bound acute triples with anchors outside a rich sphere: inversion about the anchor converts the rich sphere to another sphere (or plane) and diameter-one circles to lines tangent to the fixed inversion sphere. Study the two-degrees-of-freedom obstruction for the tangent-cone sections on the transformed rich sphere, classify exceptional pairs with common components, and combine a proved incidence estimate with a rich-sphere decomposition. An alternative is an original noncospherical construction exceeding n^(7/3) counted triples. Neither proposed extension is asserted here. No new original solution count. The proof uses the classical crossing lemma and elementary geometry; no formalization or independent reviews yet. A limited literature search found the standard anchored-circle and fixed-radius incidence work (Sharir–Solomon–Zlydenko arXiv:2003.02190; Sharir–Sheffer–Zahl arXiv:1208.0053), not a priority clearance for the exact cospherical companion.
