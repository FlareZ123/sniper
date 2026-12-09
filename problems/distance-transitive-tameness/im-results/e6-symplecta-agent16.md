# Exceptional E6 point graph: exact exclusive-witness blocks

Agent 16, 9 December 2026. A uniform author-level companion theorem toward Mijailovic–Petrache Question 9.2, not a resolution of the original universal statement. Independent review and wider priority pending.

## Theorem

For every prime power q >= 2, the point graph G of the split finite Lie incidence geometry E_{6,1}(q), and its connected complement, have perfect adjacency matchings between their full exclusive-neighbor sets at every distinct pair of vertices. In particular both graphs are strongly tame (Definitions 5.1 and 5.3 of arXiv:2612.06772v1), and have the exact diameter-two all-idleness formulas below.

Set P=1+q+q²+q³ and mu=(q³+1)P. For an adjacent pair in G, the bipartite graph between the exclusive sets is q^6-regular. For a nonadjacent pair, it is the disjoint union of two regular bipartite blocks:
* the inner block, within the unique symplecton of the two vertices: size (q−1)mu per side and degree q^6;
* the outer block: size q^5 mu per side and degree q³P.

Both original blocks and their within-block bipartite complements have strictly positive degree. At an adjacent pair the full bipartite complement likewise has positive degree. Thus this gives actual perfect matchings in G and in its complement, rather than only isolated-vertex exclusion or parameter tests.

## 1. Exact geometric inputs and counts

Use the standard finite split E6 geometry, with lines containing q+1 points. A symplecton is a convex polar subspace, isomorphic to the split rank-five quadric Q^+(9,q). Every noncollinear pair lies in a unique symplecton, since the geometry is strong parapolar of diameter two. The point residue is the half-spin geometry D_{5,5}(q). For any point u outside a symplecton S, the set N(u) intersect S is either empty or exactly a maximal singular projective 4-space of S (of the 4-prime family).

These are published geometry facts: H. Van Maldeghem, *Notes on Cooperstein Ovoids in Finite Geometries of Type E6,1*, Mathematics 12 (2024), 3720, DOI [10.3390/math12233720](https://doi.org/10.3390/math12233720), Definitions 2 and 3, Lemma 1(i)–(iii),(vii)–(viii), and Terminology 1. The projection property also follows from convexity and Lemma 1(vii): the full neighbor intersection is a clique (otherwise an external common neighbor violates convexity), contains a maximal singular subspace, hence equals it. These inputs hold in all finite characteristics. In particular no classification of finite sporadic rank-three graphs or existence of a Cooperstein ovoid is assumed.

Write N(v) for the open neighborhood. In the split rank-r quadratic space, the number of singular projective points is (q^(r−1)+1)[r]_q, where [r]_q=1+q+...+q^(r−1). Indeed for Q(a,b)=a·b in F_q^r × F_q^r, counting a=0 and a nonzero gives q^r+(q^r−1)q^(r−1) zero vectors including zero; subtract one and divide by q−1. For a singular point e, the number of singular projective points nonorthogonal to e is q^(2r−2): choose a hyperbolic partner f with B(e,f)=1, normalize the coefficient of f to 1, and solve Q=0 for the coefficient of e uniquely after freely choosing the remaining 2r−2 coordinates. This works also in characteristic two.

For any nonadjacent pair in G, all common neighbors lie in its convex symplecton. Choose the pair as a hyperbolic pair e,f with B(e,f)=1 in its ten-dimensional split quadratic vector space. Their common-neighbor quadric is the rank-four split quadric in W=<e,f>^perp. Hence their number is mu=(q³+1)[4]_q=(q³+1)P.

The number of maximal singular vector subspaces of one family in a split rank-five polar space is (q+1)(q²+1)(q³+1)(q⁴+1). For completeness, counting point/generator flags yields the recurrence for the number T_r of maximal singular subspaces of both families: T_r=(q^(r−1)+1)T_(r−1), T_1=2. The two families are interchanged by swapping one hyperbolic pair, so each has T_r/2. The half-spin residue D_{5,5}(q) parametrizes lines through a point by one such family. Thus G is regular with valency k=q(q⁴+1)mu, since each line contributes q distinct neighbors. The symplecton graph has valency q mu: through a singular point its lines correspond to the singular points of the rank-four quotient of its perpendicular space. These arguments use only the incidence geometry stated above.

## 2. Adjacent pair

Fix x~y, and let X=N(x) minus (N(y) union {y}) and Y=N(y) minus (N(x) union {x}). For u in X, u and y are noncollinear, so C=N(u) intersect N(y) is a rank-four split polar graph inside their unique convex symplecton. The vertex x belongs to C. A point of C is in Y precisely when it is different from x and not adjacent to x, that is, nonorthogonal to x inside this rank-four polar space. The elementary count in Section 1 gives exactly q^6 such points. Swapping the roles of x,y proves the same degree on Y. A positive-regular bipartite graph admits a perfect matching: the two sides have equal size by counting edges, and for every subset the incident edges count forces its neighborhood at least as large.

For the complementary matching, it remains to show |X|>q^6. If X is empty, nothing is required. Otherwise choose u in X; its symplecton with y contains both x and y, so contains their line. Inside this rank-five split quadric put x=e_1, y=e_2 in a hyperbolic basis. An exclusive x-neighbor has f_1 coordinate zero and nonzero f_2 coordinate, which we normalize to 1. The e_2 coordinate is then uniquely determined by the quadric equation, while e_1 and the other six coordinates vary freely. These q^7 different points are all in X, proving |X|>=q^7>q^6. The cross graph with edges complemented is (|X|−q^6)-regular and has a perfect matching. In the actual E6 geometry each line lies in a symplecton, so the positive-size bound applies to every adjacent pair.

## 3. Nonadjacent pair: exact decomposition

Let x,y be nonadjacent and S their unique symplecton. Put X=N(x) minus N(y) and Y=N(y) minus N(x). Subdivide each side by membership in S, calling the pieces X_in, Y_in, X_out, Y_out. These sets exclude both endpoints automatically. Convexity ensures every common neighbor of x,y lies in S, so X_out=N(x) minus S and likewise for y.

### Inner block

Use the coordinates e,f,W from Section 1. Every X_in point is uniquely represented by e+w where w is a nonzero singular vector of W (the case w=0 is x, excluded). Similarly every Y_in point is f+z for nonzero singular z. Both sides therefore have (q−1)mu elements.

For fixed w, adjacency to f+z is equivalent to B(w,z)=−1. As w is nonzero singular, extend it to a hyperbolic pair in W and normalize the appropriate coefficient of z. There are exactly q^6 solutions for z by the rank-four count, all automatically nonzero. The same holds on the other side. Thus the inner block is q^6-regular.

### No off-diagonal edges

If u is in X_out, its projection M=N(u) intersect S is a maximal singular 4-space containing x. All its points except x are adjacent to x, so no point of M can belong to Y_in. Hence there are no edges X_out–Y_in. Interchanging x,y also rules out X_in–Y_out. This is the geometric reason why an arbitrary global Hall rectangle is unnecessary here.

### Outer block

For u in X_out, u is not adjacent to y. Hence |N(u) intersect N(y)|=mu by Section 1. Among these common neighbors, those that are also adjacent to x must lie in S (by convexity of S for x,y). They are precisely M intersect N(y); x itself is not in this intersection. Since M contains x and y is nonorthogonal to x, the linear functional B(y,.) restricted to the five-dimensional singular vector subspace representing M is nonzero. Its kernel is four-dimensional, so this intersection has P points. The other mu−P=q³P points of N(u) intersect N(y) are exclusive y-neighbors, all external by the no-off-diagonal argument. The same reasoning with x,y reversed gives constant degree q³P on Y_out.

The two outer sides each have size k−q mu=q^5 mu by Section 1. Both degrees are strictly positive. For the complement, observe q^6<mu≤(q−1)mu because P>=q³ and q³+1>q³, and q³P<mu≤q^5 mu. Thus the two within-block complements each have positive degree and perfect matchings. Their union is already a matching of the full complemented cross graph (the additional off-diagonal complete blocks are unnecessary). The union of the two original matchings likewise covers X and Y.

## 4. Complement and metric consequences

For any simple graph, the exclusive sets at x,y in its complement are exactly the original Y,X respectively. In particular the cross witness graph for the complement is the bipartite edge complement of the original one, irrespective of whether x,y are adjacent. Sections 2–3 prove full adjacency matching in both.

The E6 graph has diameter two by the cited geometry. Its complement also has diameter two: for any original edge xy, choose its symplecton and hyperbolic basis x=e_1,y=e_2, then the singular point f_1+f_2 is noncollinear to both. Every original edge thus has a length-two path in the complement. Nonempty exclusive sets are covered by the matchings above; empty layers cause no difficulty.

At distance one, the middle witness graph has identity matching on common neighbors and the zero witness graph has full exclusive adjacency matching. At distance two, no plus layer exists and the middle witness graph has full minus-one matching. These directly give strong tameness under the source definitions.

For either graph let k' be its valency, C_xy its common-neighbor count, rho in [0,1] the idleness, and epsilon=(1−rho)/k'. Cancel common masses. For an edge, route the remaining endpoint imbalance directly across the edge and match all exclusive points at distance one. For a nonedge, route rho directly from x to y at distance two and match the exclusive points at distance one. These meet the lower bounds from minimum remaining transport distances (at a nonedge, x is at distance two from y and every exclusive y-neighbor). Thus

    W1(edge) = |rho−epsilon| + (k'−C_xy−1)epsilon
    W1(nonedge) = 2rho + (k'−C_xy)epsilon.

The normalized LLY curvature is (C_xy+2)/k' at edges and (k'+C_xy)/(2k') at nonedges. No claim is made for arbitrary exceptional rank-three graphs outside this family.

## 5. Reusable geometric criterion

The same argument applies to a finite regular diameter-two strong parapolar geometry in which every symplecton is a split rank-r quadric (r>=3), and each external point having a neighbor in a symplecton has a singular projective d-space as its entire projection, with d fixed. Write mu=(q^(r−2)+1)[r−1]_q. At adjacent pairs the exclusive witness degree is q^(2r−4). At nonadjacent pairs the inside degree is q^(2r−4) and the outside degree is mu−[d]_q (with [0]_q=0); there are no off-diagonal edges. The proof above uses only the rank and projection hypotheses. Every nonempty block is positively regular (d<=r−1, mu>[d]_q), so the geometry is strongly tame. If the total outer side size exceeds mu−[d]_q, the complement is likewise strongly tame (the inner and adjacent complement inequalities follow from the same polar coordinates, provided an adjacent pair with a nonempty exclusive side lies in a symplecton, as argued in Section 2). The complement must be connected of diameter at most two for this formulation; this holds by the explicit common-nonneighbor construction for edges lying in a symplecton. This generalizes the matching mechanism beyond E6 without asserting unverified projection hypotheses for other named geometries.

## 6. Evidence boundary

The included [E6Witness16.lean](../sims/E6Witness16.lean) checks the exact E6 size/degree inequalities, complementary-degree positivity and an abstract list partition identity in Lean 4.36.0-rc2 (ten declarations, only propext and Quot.sound, no sorry or native computation). The geometric hypotheses are published, and the graph-level matching, finite-field counting and transport arguments are analytic; they are not claimed kernel-formalized. The checked source has Git blob 755f4c34235216636b2314d564cb6e202b767dca and SHA-256 8839ed9f78506afeeec72b862a64bff98afea761ab793676d2b145674472cb12. This is a new family result relative to the repository's classical nonsingular tangency and affine rank-three synthesis. External novelty and two independent mathematical reviews remain pending; universal Q9.2 is still open, and no original count changes.
