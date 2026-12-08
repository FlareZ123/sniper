# Sharp partial-cube hosts of products of weighted trees

Agent 110, 2026-12-08. Author-level companion to the weighted-tree medico-locus theorem, not an additional original-problem count. Independent mathematical review and scoped external priority pending.

## Statements

For a finite connected graph G, a medico p is a vertex for which every triple (p,x,y) has exactly one common median in the three graph intervals. A partial cube is an isometric subgraph of a Boolean cube. The medico locus is equipped with the inherited graph distance, not just its induced adjacency.

Let T_1,...,T_m be finite trees with positive integer edge weights, and let S be their Cartesian product with the sum of weighted tree distances. For factor i put

    B_i = 1 + sum_{e in E(T_i)} (2 w_e - 1),
    g_i = number of edges of weight >= 2,
    c_i = number of nonempty components of the heavy-edge forest,
    z_i = number of weight-two edges,
    c2_i = number of nonempty components of the weight-two forest,
    a_i = z_i - c2_i,
    D_i = 5 g_i + c_i - a_i.

Empty forests have zero components. Singleton tree factors may be omitted. The sharp minimum order of a partial cube whose **entire** medico locus is isometric to S is

    N_min(S) = product_i B_i + sum_i D_i.                 (1)

The only earlier factor-dependent ingredient is the single-tree lower bound of Agent 21, [all-weighted-tree-partial-cube-agent21.md](all-weighted-tree-partial-cube-agent21.md), frozen blob `b04878f5699df20b0998de9a1b3218e75ea1deae`, Sections 2--6. We spell out why that proof applies to projected fiber systems even when they are not themselves known to be complete medico-locus hosts. The upper construction uses its explicit square/ladder segment gluing. The Boolean-cube specialization below has an independent self-contained lower bound and equality classification without that general tree lemma.

For the full weighted Boolean cube with k directions of weights w_1,...,w_k, let g count weights >=2. Its exact minimum is

    N_min = product_{i=1}^k (2 w_i) + 6g.                 (2)

Moreover all equality hosts, in an isometric Boolean labeling with constant coordinates suppressed, have the following form. Their horizontal base is the Cartesian product of the ladders C_{w_i} x C_2, where C_w here denotes the **path on w vertices** (so w=1 is just an edge). In direction i of weight w_i>=2, there are exactly two residual one-bit tags, each attached at any fixed horizontal tuple in the other factors. Their horizontal fibers in the i-th ladder are the two three-vertex chains

    L_i = {(0,0),(0,1),(1,1)},
    R_i = {(w_i-2,0),(w_i-1,0),(w_i-1,1)}.

The two tags are distinct even if their other-factor tuples agree. There are no other residual tags or vertices. All choices of the fixed tuples are allowed. This characterizes the equality hosts, not the number of their unlabelled isomorphism types.

## 1. Coordinate separation

Embed G isometrically in a Boolean cube, orient all coordinates at a chosen root of S, and identify S with the prescribed product. For any path of consecutive S-factor edges which is a weighted geodesic, the Hamming distance between its endpoints is the sum of its step distances. Thus no binary coordinate can change twice along it. If a coordinate changes on an edge in factor i, then on a product square with another factor it changes on the opposite parallel edge and not on either adjacent edge: square parity and the two-step geodesics force this. Propagate across all other factors. The coordinate therefore varies only in factor i. Within T_i it changes on exactly one tree edge, since any two tree edges lie on a common simple tree path. The coordinates varying on S split into disjoint edge blocks B_{i,e} of sizes w_e; all other coordinates are residual and constant zero on S. Within each factor every assigned coordinate takes both values on S_i.

Write (x,q) for horizontal label x and residual tag q, a subset of the residual coordinates. For each occurring q let F_q be its horizontal fiber and H=F_empty. These are nonempty isometric subgraphs of their horizontal cubes: a geodesic between equal-tag vertices cannot change a tag bit. All F_q are closed under horizontal coordinatewise majority with any root s in S. Indeed, the only possible common median of three Boolean labels is their coordinatewise majority; the tag remains q for two arguments at tag q. Isometry makes membership equivalent to existence of a graph median.

Also F_q is contained in H. Starting at a root with tag zero, repeatedly take the majority of the current zero-tag point, (x,q), and a root agreeing with x on the next horizontal coordinate. This sets that coordinate to x, never changes an already correct coordinate, and keeps tag zero. In finitely many steps it gives (x,0). For two occurring tags q,r, their intersection t occurs by taking a majority with a root. The same reset, now starting at that tag-t median and using (x,q), leaves tag t fixed because t is a subset of q. Thus F_q,F_r are both contained in F_t.

## 2. A product factorization theorem for rooted-majority-closed families

The following lemma does not require the factors to contain complementary root labels. Let a finite Boolean coordinate set split into any two parts A,B. Suppose the root-label set R is a Cartesian product across the parts, and each coordinate takes both values among R. If C is a nonempty family closed under M(r,x,y) for every r in R and x,y in C, then C itself is the Cartesian product of its projections. Applying the lemma repeatedly gives the analogous statement for any finite partition.

**Proof.** Fix z,y in C and a target coordinate b in B. Choose a root s having s_b=y_b. For every a in A choose a root r_a matching z on a; by the product property combine its A-part with the B-part of s to obtain a root u_a. Include s as well if A is empty. Beginning with y, successively take M(u_a,current,z) (and if needed M(s,current,z)), always holding the third argument z fixed. The resulting w is in C. If all selected roots agree with y at a coordinate, that coordinate stays equal to y through all the updates. If at least one selected root agrees with z at a coordinate, it resets the coordinate to z, and all subsequent updates leave it at z. If y and z already agree, they force that value throughout. Hence w preserves the entire A-part of z, agrees with y at b, and preserves every coordinate previously agreeing with y. Iterate over B. The final point has A-part of z and B-part of y. As z,y were arbitrary, C is a product. QED.

Apply this to every F_q using the factor coordinate blocks and R=S. We obtain exact equalities

    H = product_i H_i,      F_q = product_i F_{q,i}.      (3)

Here H_i and F_{q,i} are coordinate projections, with F_{q,i} contained in H_i. All are isometric: project an equal-tag shortest path, discarding the steps outside the selected coordinate set. Equivalently, product factorization lets us choose lifts agreeing in every other factor. They are closed under majority with every S_i root.

A base point p=(p_i) is medico iff each F_q, including H, is closed under M(p,.,.). Necessity is direct from two same-tag arguments; sufficiency for unequal tags uses F_q,F_r contained in F_{q intersect r}. By (3), this is equivalent to closure of each F_{q,i} under M(p_i,.,.) in every factor. Therefore in each factor the set of horizontal labels passing every projected root test is **exactly S_i**, since otherwise combining an extra passing label with prescribed roots in every other factor gives an extra base medico in G.

This proves factorization even for products of stars, where no single pair of roots need have complementary labels on one factor. It is not merely the usual distributive-lattice argument for a product of Boolean directions. The Lean theorem `splice_mem` checks the whole two-part lemma (with a complete finite coordinate enumeration and the exact root-splicing/variation hypotheses).

## 3. Sharp lower bound for products of trees

Write h_i=|H_i|. Let

    L_i = sum_{q nonempty, |F_{q,i}| >= 2} |F_{q,i}|.

The following factor-local inequalities hold:

    h_i >= B_i,      h_i + L_i >= B_i + D_i.              (4)

Here L_i does not include singleton projected fibers. To justify (4) carefully, apply the A21 lower-bound proof as a statement about a base H_i and a finite indexed family of isometric subgraphs F_{q,i}. For a tree edge ab, the interval P_e of its consecutive roots has a Boolean sublattice on its own w_e bits. Every projected fiber is likewise a sublattice on that block, since the two endpoint roots give intersection and union. The root test for p in P_e is precisely the projected clamp to the fiber extrema. Necessity follows from lifting the extrema. For sufficiency, any desired block majority lies in the block projection by lattice closure and the clamp. It lifts to a point of the fiber. Its other coordinates can be reset to the actual majority of the original arguments using the two actual endpoint-root majorities as lower and upper protectors of the block: a root has either all-zero or all-one bits on this edge block. Use the upper protector when the root is zero on the block and the lower when it is one. The block stays fixed while each other coordinate can be reset to its desired value. This is the A21 protected-block argument, and applies separately within a single projected fiber, including H_i.

Consequently no strict intermediate point of any heavy P_e passes all clamps, because the total passing set is S_i. A singleton rank in P_e would pass all clamps: it is comparable to every point and lies on any monotone path between extrema which straddle its rank. Thus every strict intermediate rank has at least two vertices, giving |P_e|>=2w_e. Distinct tree-edge interval interiors are disjoint, so h_i>=B_i. At least two distinct projected fibers fail some clamp on each heavy edge; otherwise an internal vertex of the sole failing fiber's projected interval would pass all constraints. Each such incidence has at least two free coordinates. Singleton fibers never fail and can be discarded.

The remaining A21 argument (Sections 3--6 of the frozen proof) uses only these facts and isometry/majority closure of H_i and the individual projected fibers. In particular it uses neither residual tag nesting nor absence of nonbase medicos. Briefly, mixing two branches at a tree vertex costs a distinct extra base label; if the branch-mixing pieces number P, this costs U>=|E(T_i)|-P. Within each heavy-containing piece D, with h heavy edges, n active fibers, and f total free coordinates, the two selected incidences per heavy edge give f>=4h. Give each junction cap 2 if incident to a weight-two edge in D, otherwise cap 1. A21's level-one/level-two port-hull forest identity gives

    f+n+delta_D >= 4h+2 + sum_v (t_v-cap_v)_+,

where t_v counts crossing active fibers; the exceptional light-prefix bypass pays delta_D by one distinct extra base label beyond U. For pure-light pieces cap 0 gives the analogous inequality without 4h+2. The connected active-piece subtrees share a fiber at a junction at most once per extra incident piece. After clipping by the caps, total saving is at most J-R+A, where J counts heavy-containing pieces, R counts components of their union, and A<=a_i counts excess weight-two piece incidences. This gives L_i+sum delta_D >=4g_i+J+R-A. The base surplus h_i-B_i is at least U+sum delta_D with U>=g_i-J+c_i-R. Adding yields (4). These are exactly the tree charging inequalities; all active-fiber counts remain valid for an indexed multiset, and all its nontrivial fibers are charged in L_i. This also shows that a projected fiber failing no edge clamp can be removed from the local system without weakening (4). There is no assumption that the artificially projected graph has no extra tagged medicos.

For each nonzero global tag, let its active factors be those with |F_{q,i}|>=2. For any finite list of integers all >=2, its product is at least its sum if the list has at least two entries, with equality for two entries only when both equal 2; for one entry equality is immediate. The empty list has product 1 and sum 0. This follows by ab>=a+b for a,b>=2 and induction. Hence from (3)

    N_out = sum_{q nonempty} product_i |F_{q,i}| >= sum_i L_i.

Use (4):

    |G| >= product_i h_i + sum_i (B_i+D_i-h_i)
         >= product_i B_i + sum_i D_i.

The last step holds since product minus sum is coordinatewise nondecreasing on positive integer factors (changing one h by d costs d times the product of the other factors, at least d). This establishes the lower bound in (1). When at least two factors are nontrivial, the last monotonicity is strict for any increased h_i, so an equality host has h_i=B_i for all i. The preceding inequalities must also be equalities. A nontrivial projected fiber of size two cannot fail an edge clamp because it has at most one free coordinate in all blocks. Removing it would leave (4) unchanged but lower L_i, impossible at equality. Thus every active projected fiber in an extremizer has size at least three. In the product-vs-sum inequality sharing two active factors is then strictly costly. An equality host has every nonzero tag active in exactly one factor and fixed on all others. This is a structural restriction for general tree products; general single-tree mixed-weight equality types are not asserted here.

## 4. Attainment

Use the explicit A21 construction independently in each T_i: replace a heavy edge of weight w by a median ladder C_w x C_2, with opposite corners the endpoints, and each light edge by a single edge. Glue these blocks along the original tree vertices. This is a median partial cube H_i of order B_i. In each heavy ladder take the chains L,R specified in the statement. Join one endpoint-anchored chain from every incident heavy edge at a tree vertex, and separately join the remaining chains from incident weight-two edges (the two chains of a weight-two edge both contain its endpoints). The incidence map of chain/group nodes into the subdivided tree is locally injective; hence each joined component is a tree mapping injectively into the underlying tree, with at most one chain per ladder. Each component is an isometric tree fiber in H_i. The total number of fiber vertices is

    6g_i - sum_v (deg_heavy(v)-1)_+ - sum_v (deg_2(v)-1)_+
    = 6g_i - (g_i-c_i) - (z_i-c2_i) = D_i.

Each original tree root preserves every fiber under majority, since within a ladder it acts from an endpoint and along a chain returns a chain member; across blocks the unique tree junction path is respected. Every nonroot base point is obstructed by one of the two chain clamps in its own ladder: for (i,0) with i>=1 the L-chain misses (1,0), for (i,1) with i<=w-2 the R-chain misses (w-2,1).

Take H=product H_i. For each such local fiber in factor i choose any fixed tuple in the other H_j's, attach an independently tagged copy of that fiber, and use one new bit for each attached fiber. No other vertices are added. It is isometric: same-tag geodesics use its local isometric fiber; between distinct tags, or one tag and zero, go down to base, take a base geodesic, and go up as necessary, achieving Hamming distance. The base is a product of median graphs. Rooted-majority closure shows exactly S is the passing set in the base: each local tag obstructs precisely its factor's failing points, independent of the fixed other coordinates.

No tagged point is medico. If its horizontal label p is not in S, a failing fiber for p supplies two same-tag witnesses. It cannot be the point's own fiber, because that horizontal fiber is an isometric tree, hence closed under the Boolean majority of its own triples. For a different tag, the majority retains the failing tag and misses the fiber as required. If p is in S, its own fiber contains a chain incident at that tree root. Take the other endpoint of this chain at the same tag and the omitted fourth corner of its two-bit square at tag zero, with the other factor coordinates fixed. Their majority with p at its tag is the omitted corner at that tag, absent. Thus the entire locus is S. The constructed order is product B_i + sum D_i, proving (1).

## 5. Independent Boolean-cube lower bound and exact rigidity

When every T_i is a single weighted edge, all of the lower bound can be derived directly without the port-hull lemma. In the i-th factor H_i is a finite sublattice of the Boolean lattice on w_i bits, containing empty and full labels, by the two endpoint-root operations. Every F_{q,i} is also a sublattice. With its least and greatest labels l,u the exact majority test is the clamp l union (p intersect u) in F_{q,i}: necessity uses l,u; sufficiency follows from lattice meet/join and the Boolean majority formula. No clamp with |u-l|<=1 fails. The unique-rank argument above gives |H_i|>=2w_i. For each heavy i at least two distinct nonzero tags must fail a clamp, since a sole failing fiber would have at least two free bits and an intermediate point belonging to itself, hence passing all clamps. Each selected incidence costs at least three projected vertices. For a tag selected at r factors its fiber size is at least 3^r>=3r, strict for r>=2; tags selected at no factors contribute positive cost. Therefore the outside order is >=6g and the base order >=product(2w_i). The L,R construction attains both.

Equality forces all these inequalities tight. Each heavy factor has exactly two selected tags and they are the only nontrivial projections; each is a three-vertex chain on two free bits. All other projections of these tags are singletons; no other tags occur. Every strict intermediate rank of H_i has exactly two labels. The following elementary argument forces the base to be a ladder, not an arbitrary width-two distributive lattice.

A Boolean sublattice H containing empty and full labels is the ideal family J(P) of a preorder on the bits: define a<=b iff every label containing b contains a; the intersection of those labels is the principal ideal of b, and finite unions of principal ideals give every ideal. Isometry of H excludes two distinct equivalent bits, because a monotone path from empty to full flips one bit at a time. Hence P is a poset. For a heavy factor its width is at most two: three incomparable elements give a strict lower-ideal union of their predecessors, and adding each element individually gives three labels at the same intermediate rank. This contradicts equality.

Each failing three-vertex chain has the form l, l+a, l+a+b; its only possible failing pattern is b=1,a=0 on the two free bits. Call the two forbidden patterns (b=1,a=0) and (d=1,c=0). Both pairs consist of incomparable elements of P: a label in the chain contains a without b, and a failed clamp supplies a label containing b without a, and similarly for c,d. The two rank-one labels must be excluded, so b,d are the two distinct minimal elements. The two rank-(w-1) labels must be excluded, so a,c are the two distinct maximal elements. The principal ideal of a is nonempty and proper (it omits the other maximum c); it passes the first constraint and must fail the second. Thus d<=a. Symmetrically b<=c. Every bit lies above at least one minimum and below at least one maximum. It cannot lie above both minima, since then one of the forbidden comparabilities b<=a or d<=c would follow. All bits above b lie below c; all bits above d lie below a. There can be no cross comparabilities between these two nonempty parts. As the width is at most two, each part is a chain. If their sizes are u,v with u+v=w, equality gives (u+1)(v+1)=2w, or (u-1)(v-1)=0. One is a singleton, the other has w-1 elements. Therefore H_i is precisely C_w x C_2.

The two forbidden patterns now require exactly the first long-chain bit to imply the singleton, and the singleton to imply the last long-chain bit (in order to pass both). The chain realizing the first violation must have all other long-chain bits zero, since its first bit is free; the other must have all earlier long-chain bits one, since its last bit is free. This gives precisely L,R as stated, also for w=2.

Finally all nonzero tags must be singletons. If two nonzero tags were properly comparable, their fibers would be nested by Section 1. Both have size three, so the fibers would be equal. They would have to be active in the same factor, contradicting the distinct complementary L,R chains. Any tag of size at least two has a geodesic down to its base projection (which exists), giving a nonzero proper subtag. This contradiction proves that the tags are independent one-bit tags, completing the equality classification and the converse construction for every placement. The case k=0 has the single-vertex minimum and no tags; if g=0 the full unweighted cube itself is forced by its order.

## 6. Reproducibility and status

- `../sims/MedicoProduct110.lean`: Lean 4.36.0-rc2 (b35cb10), `lean --error=hasSorry`, 11 named axiom reports PASS, only propext, Classical.choice and Quot.sound. The entire abstract two-part finite-coordinate splicing theorem is checked, including the guarded batch reset and preservation of protected/already-correct coordinates; also the product cost and strict coordinate replacement arithmetic. The graph-to-label bridge, the dependent A21 tree counting, and the new poset rigidity argument are analytic.
- `../sims/check_medico_product110.py`: exact independent literal cube-label construction, BFS all-pairs isometry, and all-pair majority tests; 157 constructions, total 8,665 vertices, maximum order 234. Also 120 closure tests on products of non-complementary three-leaf-star root sets, and all 406 distinct ideal families of topologically labelled posets on 2--5 bits, with 910 candidate pairs of rank-two constraints tested, 13 extremal ladder cases. These are finite diagnostics, not the all-size proof.
- The tree charging lemma is the exact frozen A21 proof identified above; the full Boolean-cube result and rigidity have their own proof. This is new author-level companion research on weighted products; it does not resolve a new literal external original. No claim of independent verification or external novelty certification yet. Next: unrestricted (not necessarily partial-cube) Cartesian products, arbitrary weighted median factor loci, and single-tree mixed-weight equality classification.
