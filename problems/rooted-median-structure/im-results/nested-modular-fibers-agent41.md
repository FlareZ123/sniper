# Nested modular fibers and an exact local medico test

Agent 41, 2026-12-08. Author-level structural companion to the [two-root residual split](medico-core-agent54.md) (A54, blob 6800da4359aaf74307db2b621fe7501c8f79ee6e) and [simultaneous factors and hull](medico-factors-hull-agent7.md) (A7, blob 847f4ba78e9717701f4738276f6d17e48c22286b). No new original-problem count. The new results are an exact converse to the two-root split, monotone fiber structure, a finite-rank local root-recognition criterion, and a residual nonlifting/realization theorem. They hold for arbitrary connected graphs with finite integral graph distances, not only finite graphs.

## 1. Exact two-root classification

Let G be a connected simple graph, and let a,b be distinct medico vertices (a medico r means every triple r,x,y has exactly one common shortest-path median). Put P=I(a,b), with its induced graph metric. The rooted order from a makes P a bounded modular lattice with bottom 0=a, top 1=b, finite rank h(p)=d(a,p), and

    d_P(p,r)=h(p)+h(r)-2h(p meet r).

The rank is strictly increasing on comparable elements and is a valuation: h(p)+h(r)=h(p meet r)+h(p join r). Write pi for the gated projection onto P. Use the A54 split e(x,y)=d_G(x,y)-d_P(pi x,pi y), its zero-distance quotient Q, and o=[a]=[b]. A54 proves e is an integral pseudometric, Q has graph metric e and o is medico, and x maps isometrically to (pi x,[x]) in the sum-metric product P times Q. Denote the image's fiber by F_q={pi x:[x]=q}.

**Theorem 1 (complete representation).** The data P,Q,F satisfy:

1. Each F_q is a nonempty isometric sublattice of P (isometric in the induced subgraph of P). It has a least and a greatest element, and its own graph is a bounded modular lattice cover graph with the restricted rank shifted to zero at its least element.
2. F_o=P. If q' lies in I_Q(o,q), then F_q is a subset of F_q'.
3. G is exactly the induced graph on the pairs (p,q) with p in F_q in the Cartesian product. In particular every horizontal fiber, and every vertical fiber over a fixed p, is isometric; the latter corresponds to a downward-closed subset of the o-rooted order of Q.

Conversely, take any bounded modular lattice P of finite rank with rank-one covers and rank valuation, any connected graph Q with a specified medico o, and any family of nonempty isometric sublattices F_q satisfying (2). The induced product graph G on these pairs is connected, isometric in the product, and (0,o),(1,o) are medicos. Their canonical interval, gate projection, residual metric and fibers recover the supplied data exactly. The statement permits infinite width and infinitely many quotient vertices; rank chains are finite.

**Proof.** Write q meet_o s for the rooted meet of Q (A54's rooted-meet theorem). In the sum metric, every median identity splits into the two coordinate identities because the triangle defects in both factors are nonnegative. The a- and b-rooted medians of two vertices (p,q),(r,s) therefore have uniquely specified images

    (p meet r, q meet_o s),   (p join r, q meet_o s).                 (1)

These operations preserve the image. Taking q=s proves fiber sublattice closure. For q'<=_o q, choose r in the nonempty F_q'. From (1), first (p meet r,q') belongs to the image and then applying the second operation to (p,q) and this point gives (p join (p meet r),q')=(p,q'). Thus nesting follows. Conversely nesting and same-fiber lattice closure imply (1), since both input horizontal coordinates lie in F_(q meet_o s).

For two vertices with the same residual q, every G-geodesic between them has zero residual length: additivity follows from the sum split and the two triangle inequalities. Hence its horizontal projection is a shortest P-path inside F_q. The induced P graph on F_q is isometric. Since the rank h takes values in {0,...,h(1)}, pick a member l of least rank in F_q. For any p in F_q, l meet p belongs to F_q and has rank at most h(l), hence equals l; l is least. Dually there is a greatest u. A cover in F_q must change rank by one: for comparable members, an isometric path has length their rank difference, so each step is upward; a larger difference gives an intermediate member. Thus rank-one covers are exactly its induced graph edges, with modularity inherited as a sublattice. F_o=P follows from the definition of e and the gate: e(a,x)=d(x,pi x), which vanishes exactly in P. Injective isometry proves the induced product edge statement. The same zero-length argument in the other coordinate gives isometry of each vertical fiber; its downward closure is nesting.

For the converse, the Hasse graph metric of P is the displayed rank metric. Indeed a path via the meet has that length, while on an upward cover x<y the valuation and monotonicity of join with z give 0<=h(y meet z)-h(x meet z)<=1. Thus the rank-distance expression to z changes by at most one per graph edge. The endpoints have unique rooted medians given by meet and join respectively. Q has the rooted meet and rank metric by A54. Given (p,q),(r,s), let t=q meet_o s. Travel down a comparable Q-geodesic to t keeping p fixed (every intermediate fiber contains p by nesting), take an isometric P-path from p to r in F_t, and ascend to s keeping r fixed. This is a path of length d_P(p,r)+d_Q(q,s), the product lower bound. Therefore G is connected and isometric. For the two proposed roots, the coordinate median pairs are (1), which exist by nesting and lattice closure, and are unique by factor uniqueness. Finally

    d_G((0,o),(p,q))+d_G((p,q),(1,o))=h(1)+2d_Q(o,q).

Hence the interval is exactly P times {o}. Its gate is (p,o) because d_G((p,q),(z,o))=d_Q(q,o)+d_P(p,z). The residual is exactly d_Q. This recovers the data without an extra hypothesis or choice. Q need not be modular; F_q need not be convex in P, and the product embedding need not be onto.

## 2. Clamp identity and one extremal test per fiber

For l<=u in P define c_p(l,u)=l join (p meet u). This belongs to [l,u] and is the gate of p onto the whole lattice interval. To prove the gate identity for any l<=z<=u, modularity gives

    c_p(l,u) meet z = l join (p meet z),
    p meet c_p(l,u) = p meet u.

The rank valuation on the first expression and on c_p(l,u) gives
h(c_p(l,u))-h(c_p(l,u) meet z)=h(p meet u)-h(p meet z).
Substitution in the rank metric proves d(p,z)=d(p,c_p(l,u))+d(c_p(l,u),z). The gate is unique by its two identities with any competing gate. In particular c_p(l,u) is the unique median of p,l,u even when p is not a medico.

**Theorem 2.** For p in P, the vertex (p,o) of G is medico if and only if

    (i) p is medico in P, and
    (ii) c_p(l_q,u_q) belongs to F_q for every q,

where l_q,u_q are the least/greatest elements of F_q. This replaces all pairs in each fiber by its two extrema. A failed condition (ii) is witnessed by the actual two vertices (l_q,q),(u_q,q), which have no median with (p,o).

Necessity of (i) follows from the convexity of the base interval P; necessity of (ii) follows by splitting the triple with the two extreme fiber vertices. For sufficiency, any two input horizontal coordinates p_1 in F_q and p_2 in F_s belong to F_t for t=q meet_o s. Let c=c_p(l_t,u_t). Under (ii), c is in F_t, and the gate identity above holds on every vertex of F_t. In a modular lattice any three points x,y,z have a lower lattice median

    L=(x meet y) join (x meet z) join (y meet z).

For the pair x,y, (L meet x) join (L meet y)=L and (L meet x) meet (L meet y)=x meet y, by the defining joins and meets. The rank valuation proves d(x,L)+d(L,y)=d(x,y); cyclically all three equations hold. In particular the lower median of c,p_1,p_2 lies in the sublattice F_t. Its median equations with c transfer to p by the gate shift, and (i) makes it the unique p-rooted median in P. The residual median is uniquely t, so the resulting pair lies in G and is its unique median. This proves the equivalence.

A useful immediate consequence: if the interval between a,b is a chain (equivalently their geodesic is unique), every vertex on that geodesic is medico. Every P-vertex is medico in a chain; any isometric sublattice of a chain contains the entire interval between its extrema, so the clamp test is automatic.

## 3. Thick rank-two diamonds give the entire local test in P

Call a rank-two interval [l,u] thick if it has at least three middle elements. Its induced graph is K2,k, with k>=3 possibly infinite. The following holds for any bounded finite-rank modular lattice P with the rank graph metric:

    p is medico in P iff its clamp c_p(l,u) is an endpoint
    of every thick rank-two interval [l,u].                       (2)

Necessity is direct. If the clamp is a middle c, choose two other distinct middle elements x,y. Both l,u are medians of c,x,y. The gate shift transfers both to p,x,y, violating uniqueness.

For sufficiency define f(x)=h(p meet x). We show that f is a valuation. In a rank-two interval [l,u] and any two distinct middle elements x,y, their meet and join are l,u. Write c=c_p(l,u). Modularity gives c meet z=l join (p meet z) for all z in [l,u], and thus h(c meet z)=h(l)+f(z)-f(l). If c=l then f is constant on the interval; if c=u then f changes exactly as h. In either case f(x)+f(y)=f(l)+f(u). If c is a middle, the assumption forbids thickness; hence x,y are the only two middles and one equals c. The values of h(c meet z) at l and the other middle are h(l), and at c and u they are h(l)+1. The same equality follows. Thus f satisfies valuation on every diamond.

For arbitrary x,y, let m=x meet y and choose saturated chains x_0=m,...,x_r=x and y_0=m,...,y_s=y. Put z_ij=x_i join y_j. The meets x_i meet y_j are m, so h(z_ij)=h(m)+i+j by the rank valuation. For i,j>0 the two side elements z_(i-1,j),z_(i,j-1) are distinct: their join is z_ij and its rank is one larger. Their meet lies above z_(i-1,j-1) and has its rank by the valuation, hence equals it. Thus they form a rank-two diamond. Summing its f equalities over the finite grid telescopes to

    f(x)+f(y)=f(m)+f(x join y).

This proves the assertion even for infinite width. Now (p meet x) join (p meet y) <= p meet (x join y). The valuation for h and the new equality for f give equal ranks, hence equality. Thus meet with p preserves joins. The dual identity

    (p join x) meet (p join y) = p join (x meet y)

follows from the same valuation calculation: the rank of the left side is h(p join x)+h(p join y)-h(p join x join y)=h(p)+h(x meet y)-h(p meet x meet y), the rank of the right side, and the right side is below the left.

Every metric median w of p,x,y lies between the lower and upper lattice medians in lattice order: interval points lie above the pairwise meet by the rooted order at 0, and below the pairwise join by the reverse order at 1. The upper median is U=(p join x) meet (p join y) meet (x join y). The two identities just proved, followed by modularity with x meet y<=x join y, give U=(x meet y) join (p meet (x join y))=L. The lower median exists by Section 2; every median must equal it. This proves (2).

Combining Theorems 2 and (2) gives the promised **exact local recognition theorem inside any interval between two medicos**: a candidate p needs only the thick rank-two clamp tests in P and the one extremal clamp membership test for each residual fiber. If a thick test fails, the two distinct other middle vertices give competing medians in G; if a fiber test fails, its extrema give a missing median. Both failures are explicit original graph witnesses. There is no assumption that a nonmedico candidate already has a unique median in the ambient graph.

## 4. General all-root projection and nonlifting

Every medico r of G projects to a medico of P by convexity and the gate identities. It also projects to a medico of Q. Here we use A7's all-root contraction for the two-root residual e: e(m_r(x,z),m_r(y,z))<=e(x,y) for every fixed z and every medico r, proved there by the rectangle balance along edges. For clarity, write k(x)=e(r,x), and use the r-root meet (now not necessarily the a-root meet). Geodesic additivity gives

    e(x,y)=k(x)+k(y)-2k(x meet_r y).

Thus the image of x meet_r y is a residual median for [r],[x],[y]. If [w] is any other residual median, the three equations imply k(w)=k(x meet_r y)=k(w meet_r x)=k(w meet_r y). Hence e(w,w meet_r x)=e(w,w meet_r y)=0. Contract the first zero distance by meet with y and use triangle with the second to get e(w,w meet_r x meet_r y)=0. The rank expression gives e(w,x meet_r y)=0. This proves uniqueness in Q. Consequently for any (p,t) in G, it is medico iff p and t are medicos in P and Q respectively and every uniquely specified coordinatewise median pair of (p,t),(x,q),(y,s) is present. For t=o, Theorem 2 reduces this to one pair per fiber.

The reverse implication "every residual medico lifts to a medico of G" is false, including when G is a partial cube. A ten-vertex example uses P the Boolean square, Q the 3-vertex star with center o, leaf fibers {00,01,11} and {00,10,11}. Theorem 2 gives exactly base roots 00 and 11. No off-base point can be medico: either its horizontal bit pair is not one of these two roots (using two arguments from the other leaf fiber as in the direct majority test), or with its own leaf argument opposite in both bits and an untagged violating base point the majority is absent. Equivalently a tagged root must satisfy both implications on the base, and either common endpoint fails the own-tag test. All three quotient vertices are medicos. The graph is the union of a full square and two tagged 3-vertex paths, with no simultaneous tags; the product realization makes it a partial cube.

**Stronger realization.** Every nontrivial connected rooted-median graph Q with specified medico o occurs as the *canonical simultaneous residual quotient* of a graph whose medico locus is a fixed four-vertex unweighted path and whose convex hull of that locus is the Boolean 3-cube. Take P=the full Boolean 3-cube with its usual lattice order and F_o=P. For all q!=o set F_q to the same saturated chain C={000,100,110,111}. These are nested isometric sublattices, so Theorem 1 applies. Theorem 2 gives exactly C as the base medicos. No (p,q) with q!=o is medico: choose x in C such that I_P(p,x) contains a point z outside C (each of the four chain points has such an x), and use the arguments (x,q),(z,o). The residual median of q,q,o must be q and the horizontal median of p,x,z is z. The required pair (z,q) is absent. Thus every off-base quotient vertex fails to lift regardless of whether it is itself medico. The convex hull of C includes the entire base cube, since 000,111 are opposite and the base is convex. A7's simultaneous splitting subtracts precisely the hull metric; the residual is d_Q. The construction is a partial cube whenever Q is a partial cube, by the product embedding. This shows no stronger generic constraint on the residual graph than possessing the distinguished medico is possible, and it gives nonlifting even when the locus is connected with all coordinate weights one.

## 5. Nesting for the simultaneous factor theorem

The monotone-fiber conclusion extends beyond a single two-root interval. Use A7's canonical gated hull H=conv(S) for the full medico locus S, the factors P_j (bounded modular lattices), and the residual rooted Q with o=[S]. Write a point of G as (h,q) in H times Q. The horizontal coordinates of h are its P_j projections, and every s in S is bottom or top at each P_j. Choose a in S as all-bottom orientation. Let F_q={h:(h,q) is present}. F_o=H and each F_q is nonempty and isometric as before. For q'<=_o q, let x=(h,q) and choose y=(h',q'). Their a-rooted median z has residual q' and P_j-coordinates h_j meet h'_j, each <=h_j. For any index j not yet matched, select s_j in S whose j-coordinate is top (there is one by the definition of variable coordinate). Replace z by the s_j-rooted median of x,z. Its residual is still q', since both S roots map to o. On a bottom-oriented coordinate the replacement is the meet with h_i and therefore leaves z_i unchanged; on a top-oriented coordinate it is the join with h_i and matches h_i. No matched coordinate is lost. Only finitely many coordinates initially differ because the sum of factor distances is finite. Thus a finite reset yields (h,q') and proves F_q subset F_q'. This uses no finiteness of the graph or of S. It also gives an actual geodesic lift of every downward residual path with fixed horizontal coordinate.

More generally, any connected H, rooted-median Q with root o, and nested nonempty isometric vertex families F_q in H with F_o=H give an isometric induced product graph by the same path via q meet_o s. For a base candidate (h,o), it is medico exactly when h is medico in H and each F_q is closed under the h-rooted median of H: necessity follows by same-fiber arguments, sufficiency by nesting to the common meet fiber. In the actual canonical factorization this applies to every known medico. The exact two-root representation is the modular-lattice special case where the two endpoint operations force every fiber to be a sublattice and permit the one-clamp criterion. No claim is made that arbitrary H-fibers are modular lattices or convex in H.

## 6. Reproduction and limits

[Lean certificate](../sims/MedicoFiber41.lean), blob 0120c0161ebd97ad177ace3ee2210ebd131e495c, compiled locally with Lean 4.36.0-rc2 b35cb10 using lean --error=hasSorry. Nine named axiom reports PASS (none or propext, Quot.sound, Classical.choice only). It proves closure/nesting equivalence from absorption, same-fiber reduction, full product median equation equivalence, gate-shift transfer, and the clamp gate/lower lattice median/clamp sufficiency from explicit lattice order, modularity, and rank-valuation axioms. The graph-to-factor, graded path, thick-diamond grid, simultaneous reset and arbitrary-Q realization bridges are the complete analytic proofs above, not separately formalized.

[Exact finite diagnostic](../sims/check_medico_fibers41.py), blob 735f0e03d4e7d7528a036ccc5342bd56e18faf20, Python 3 + NetworkX 3.6.1: all 59 connected bipartite graph-atlas graphs with at least two medicos (754 root pairs, 26 thick intervals); 108 fixed-seed constructed families over Boolean cubes, a thick diamond, and its product with an edge; the ten-vertex nonlifting witness. PASS, including literal all-pair graph distances, residual roots, fiber extrema, all local and full root recognition criteria. These are diagnostics, not the proof. The general simultaneous reset and stronger arbitrary-Q chain realization have analytic proofs.

The structural theorem is a companion, not a further count of original P2/P3/P5.2. The 1993 modular interval spaces literature (Bandelt, van de Vel, Verheul, DOI 10.1002/mana.19931630117) explicitly discusses neutral points and modular embeddings; historical priority of these exact fiber and clamp statements remains unassessed. The current source version-of-record repository record for P2/P3 was found, but full-text access was not available via the web tool. Do not promote their source status from this work. Independent nonauthor review requested.
