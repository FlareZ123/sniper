# Finite canonical test for strong induced saturation in all Hamming dimensions

Agent 70, 2026-12-13. Author-level complete companion theorem; independent review and external priority pending.

## 1. Scope and statement

Let p>=1 be a finite integer, let lambda be any infinite cardinal, and let Q_p(lambda) have vertex set lambda^p and edges between distinct points differing in exactly one coordinate. A perturbation is locally sparse if each point is incident to fewer than lambda changed pairs. A finite target H is strongly induced-saturated by Q_p(lambda) if Q_p(lambda) is H-free and every nonempty locally sparse perturbation contains an induced H. For lambda=aleph_0 this is precisely the source convention in Bonamy--Groenland--Johnston--Morrison--Scott, *Infinite induced-saturated graphs*, CJM (online 24 March 2026), DOI 10.4153/S0008414X26102132, arXiv:2506.08810v3, Sections 3 and 8.

The earlier [chordal and cograph classification](hamming-chordal-cograph-agent70.md) establishes explicit structural criteria for those two subclasses and a sparse escape for C4. We now give a finite exact classification test for **every** finite graph H, uniform in every infinite lambda, followed by new explicit nonchordal families. The test is exponential or worse; no efficiency assertion is made.

**Theorem A (finite canonical classification).** Let h=|V(H)|>=2 and N=ph. For each d=1,...,p, define the finite canonical templates in section 2. Q_p(lambda) is strongly H-induced-saturated if and only if

1. H does not embed as an induced subgraph of Q_p(h); and
2. for every d, every canonical template on the finite product of root symbols and N fresh symbols per coordinate contains H.

In particular strong H-induced saturation does not depend on the infinite alphabet cardinal. The same test applies to arbitrary finite target families one target at a time; it gives an effective decision procedure for the complete simultaneous strong age of the host.

**Theorem B (cycle classification).** For p=2, the cycles C_l strongly induced-saturated by Q_2(lambda) are exactly the odd l>=7. Its ordinary induced-saturated cycles are exactly the odd l>=5. For p=3,4, the only ordinary cycle target is C5, and it is not strong. For p=1 or p>=5 there are no ordinary cycle targets. In particular no other dimension has a strongly saturated cycle.

**Theorem C (robust disjoint even cycles).** Every locally sparse perturbation of Q_p(lambda), p>=2, contains an induced C_{2k} for each k>=3, with all vertices nonadjacent to any previously specified finite set in the perturbed graph. Hence every strongly saturated finite target can be extended by an arbitrary finite disjoint union of even cycles of lengths >=6 and remains strongly saturated. The analogous extension by C4 is impossible, by the earlier sparse escape.

These are companion results for the source simultaneous-host direction, not extra verified original-problem counts. Axenovich--Csikos, *Induced saturation of graphs*, Discrete Math. 342 (2019), 1195--1212, DOI 10.1016/j.disc.2019.01.006, Thm 12 already classifies the connected ordinary 2D product case; we do not claim new priority for its consequences. The finite strong test, strong odd-cycle theorem and robust even-cycle appendage are the new contributions.

## 2. The finite templates

Symbols are tagged by their coordinate. Two equal numerical symbols in distinct coordinates have no equality significance. For a fixed distance d, take the normalized root pair

    r=(0,...,0),  s=(1,...,1,0,...,0),

with the first d coordinates differing. In each of those d coordinates mark the two root symbols 0,1, and in each remaining coordinate mark just 0. Denote the marked symbol set of coordinate i by C_i; the finite root box is B=product_i C_i. Its size is 2^d. Marked symbols are distinguished by names, not ordered.

Every coordinate also has N fresh symbols. Order the tagged fresh symbols by levels j=1,...,N and, within each level, by coordinate i=1,...,p. Thus the fresh order is

    (1,1)<(1,2)<...<(1,p)<(2,1)<...<(N,p),

where (level,coordinate) is the notation. All marked symbols precede all fresh symbols; their internal order will not be used. The vertex set V_N is the product of the union of each coordinate's marked and fresh symbols.

For an unordered pair of distinct tuples, say it is:

* a box pair, if neither tuple uses a fresh symbol;
* a free pair, if the largest fresh tag used in the two tuples occurs in exactly one tuple;
* a coupled pair, if the largest fresh tag is shared by the two tuples.

The ordered type of a coupled pair records, for each entry of each tuple, its marked symbol name or its rank among the distinct fresh tags in their union. It also records the coordinate of every fresh tag (already determined by its occurrences). Two presentations differing by swapping the two tuples describe the same unordered type. The type does not record numerical gaps in the fresh order, or coincidences of levels between tags in different coordinates.

A canonical template consists of:

* an arbitrary simple graph on B, with the adjacency of rs toggled from that in Q_p;
* for every coupled ordered pair type, a freely selected bit specifying adjacency;
* the original Hamming adjacency on every free pair.

This is a finite collection of choices. All abstract coupled types have at most 2p-1 distinct fresh tags. Every type is realized when there are at least 2p-1 levels: allocate one level per distinct tag in order, and use the specified coordinate tag at that level. In the case h>=2 used here N>=2p. We may therefore index the variables by types occurring in V_N, or by abstract legal types; these agree.

The number of templates is independent of h once N>=2p, even though V_N grows with h. There are finitely many box pairs and finite ordered types. One crude type bound is (2p+2)^(2p) times (2p)! times a constant depending on p; finiteness alone is enough. An explicit SAT formulation is in section 5.

## 3. Necessity: realize every failed finite template as a genuine sparse escape

First, every induced h-vertex subgraph of Q_p(lambda) uses at most h distinct symbols in each coordinate, so its Hamming adjacencies can be transferred to Q_p(h). This proves the first necessary condition.

Suppose a template of section 2 avoids H in V_N. On an arbitrary infinite alphabet, normalize the root symbols as above and identify the remaining tagged symbols in each coordinate with levels alpha<lambda. Use the well-order by (alpha,i) lexicographically, all marked symbols preceding all fresh ones. The order has the crucial property that every initial segment ending at a fresh tag has size <lambda. Indeed for any alpha<lambda, the number of earlier tags is at most p times |alpha| plus a finite number; this is <lambda, with no regularity assumption.

Extend the same finite type table to every pair of the infinite product. Leave free pairs unchanged, use the chosen box graph on B, and use the chosen bit on every coupled pair. This defines a simple undirected graph and toggles rs.

The edits are locally sparse. For a fixed vertex x, a changed pair xy is either inside the finite box or coupled. In the latter case its maximal fresh tag belongs to x; all tags used by y precede or equal that tag, and hence precede or equal the largest fresh tag of x. The initial segment through that largest tag has cardinality <lambda; after adding finitely many marked symbols, its p-fold Cartesian product still has cardinality <lambda. If x has no fresh tag, only box changes can affect x. This bounds all changed incidences at x, including when lambda is singular.

Finally, an induced H in this infinite template would use at most ph=N distinct fresh tags. Compress these tags in their increasing order to distinct levels 1,...,N, using the corresponding coordinate at each level, keeping the marked symbols fixed. Equality, order and all pair types are preserved. Distinct tuples remain distinct; Hamming adjacency on free pairs is preserved too. The image is an induced H in V_N, contradiction. Thus the failed finite template produces a genuine H-free nonempty locally sparse perturbation at every infinite lambda. Necessity follows.

## 4. Sufficiency: extract a canonical grid from an arbitrary perturbation

Let J be an arbitrary nonempty locally sparse perturbation of Q_p(lambda), and select an altered pair rs. Coordinate permutations and independent alphabet permutations normalize it to distance d and the marked roots in section 2. This changes neither local sparseness nor induced-subgraph properties.

We select a countable sequence of blocks of fresh symbols, each block containing one new symbol in each coordinate. The selection order is by block index and then coordinate. At each finite stage, let U_i be the finite set of marked and already chosen symbols in coordinate i. In choosing a new value v in coordinate i, consider every old tuple x in product U_j, and every new tuple y with i-entry v and all other entries in U_j. There are finitely many x and finitely many patterns for the other entries of y. For a fixed x and pattern, the map v->y is injective, so fewer than lambda values of v produce an edited pair xy. A finite union of these forbidden sets, together with the previously used values of coordinate i, has size <lambda. Choose v outside it. Thus **every pair for which the largest fresh tag occurs in only one tuple is unedited** in the entire countable selected grid: consider the stage when its unique largest tag was selected. This argument uses no uniform degree bound, and works for singular lambda.

Coupled pairs may have changed. We canonize their behavior by ordinary infinite Ramsey's theorem for finite colorings of k-subsets of a countably infinite set. Here are all details of the finite coloring, so that no stronger polarized or infinite-cardinal Ramsey assertion is needed.

For each k=1,...,2p-1, and each increasing k-tuple of distinct block indices j_1<...<j_k, record a finite binary vector. Its coordinates range over every legal coupled pair pattern using exactly k ordered distinct fresh tags, with each tag assigned its specified coordinate, and arbitrary legal marked entries. Interpret fresh rank t as the selected symbol of its specified coordinate in block j_t. Record the actual J-adjacency of that tuple pair. This is a finite vector, so a finite coloring of the k-subsets. Apply the infinite Ramsey theorem successively for these finitely many arities, restricting each time to the preceding infinite homogeneous set. The final infinite set of block indices is homogeneous for all these vectors simultaneously.

From the final set, choose increasing indices, assigning **one** chosen coordinate tag per index in cyclic coordinate order 1,...,p,1,...,p,... . Keep just those fresh symbols, as well as all marked symbols. In this subgrid distinct fresh tags always belong to distinct block indices. Consequently the bit of any coupled pair depends only on its ordered type as defined in section 2: it is exactly the corresponding constant Ramsey-vector entry. There is no assumption about pairs using two distinct coordinate tags in the same original block; we discarded that coincidence by taking one tag per index. Free pairs are unedited by the greedy construction; box pairs are the actual graph on B, with rs altered. The order of the retained tagged symbols is exactly the interleaved order in the canonical model (with new artificial levels, not the original block indices).

Take its first N fresh symbols per coordinate. The induced graph is precisely one of the finite templates of section 2. By condition 2 it contains H, and therefore J does. The original host is H-free by condition 1. This proves Theorem A.

### Finite and quantitative version

The same proof uses only a finite number of fresh selections if infinite Ramsey is replaced by the corresponding finite Ramsey numbers for pN retained tags and the finitely many arities and color counts above. Let M(p,h) be any number of full symbol blocks large enough to guarantee a homogeneous subset of pN block indices for all those colorings, obtained by backwards iteration of ordinary finite Ramsey numbers. For alphabet size L and a maximum edited-pair degree D, the greedy construction works whenever

    L > 2+M(p,h) + D*(2+M(p,h))^(2p-1).

Indeed at a symbol choice there are at most (2+M)^p old tuples and (2+M)^(p-1) other-entry patterns, each excluding at most D values, and at most 2+M used values. Thus if H passes the infinite test, every nonempty perturbation of the sufficiently large finite Q_p(L) with edited degree <=D contains H. This is a finite bounded-degree strong property, not the impossible unrestricted finite locally-finite definition. In particular ordinary finite saturation follows for all sufficiently large alphabets of every target passing the strong test.

## 5. Effective SAT form

For fixed p,d,H, use a variable for every box pair and coupled ordered type. Impose the literal rs-toggle. For every injective map phi:V(H)->V_N, require that at least one pair of target vertices disagrees with its prescribed adjacency in the template. If a free pair already disagrees, that map requires no clause. Otherwise form the disjunction of discrepancies on box/coupled variables; a conflicting requirement on the same variable makes the clause tautological and may be dropped. An empty clause means H embeds independently of the variable choices. The resulting finite CNF is satisfiable iff there exists an H-free canonical template with root edit distance d. A satisfying assignment is a literal sparse counterexample by section 3; an exact UNSAT certificate for every d proves strong saturation when H is absent initially. This is not a finite host cutoff assumed to approximate the infinite problem; the theorem proves the exact equivalence for all cardinals.

For ordinary saturation, the simpler finite test is the initial freeness plus H+f embeddability with f a nonedge and H-e embeddability with endpoints of e at Hamming distance d for each d=2,...,p. All embeddings can be searched on Q_p(h); independent permutations of symbols and coordinates transport any specified pair of the same distance. For p=1 only the deletion condition is needed.

## 6. The four unrooted two-dimensional canonical grids

We now exploit the strong classification constructively. In a 2D coordinate plane, fix all other coordinates and call the two varying coordinate symbol classes rows and columns. Use the greedy choice and Ramsey argument above, but with no marked rows or columns, and select disjoint block indices for distinct tags. The two fixed coordinates of a pair of plane points are understood as row/column entries; any other coordinates are common constants preceding the fresh tags.

Distinct points share a fresh tag iff they agree in their row or column, so **only original edges can be coupled**. Every original nonedge is free and hence is still a nonedge. For an original edge with a common tag larger than both differing tags, its coupled type is determined just by whether the common tag is a row or a column: the two smaller tags are of the other coordinate, distinct, with their order irrelevant for the unordered pair. Thus exactly two bits govern all coupled edges in this unrooted subgrid. In either direction, all edges whose differing tag is larger than the common tag survive, and the low-low edges are either all retained or all deleted. We call the four possibilities the two-dimensional canonical grids.

An equivalent geometry is useful. Treat each tuple (a,b) as the edge ab of a complete bipartite graph on row and column tags. Two tuples sharing a tag v are originally adjacent. In a canonical grid this adjacency is retained unless v exceeds both other tags and the bit for v's class is deletion. Tuples not sharing a tag are nonadjacent. Every finite ordered sequence of row/column tags is available in the interleaved infinite order, by using suitably spaced levels.

A simple bipartite cycle of length 2k gives 2k tuple vertices. Among these, only consecutive edges of the cycle share a tag. At each tag v of the bipartite cycle where both its neighbors are smaller and its direction bit is deletion, the corresponding consecutive tuple adjacency is missing. Restore an induced cycle (with one extra vertex for this adjacency) by choosing a new tag w of the opposite class, larger than all original tags, and inserting the tuple vw between the two cycle tuples. Its two required adjacencies are free and survive, since w is fresh and maximal; it shares no tag with any other cycle tuple. For several such maxima use distinct new tags, also avoiding every original tag. The inserted tuples are nonadjacent to each other (their common-tag candidates are distinct, including in the case of maxima in opposite classes). Hence this operation gives exactly an induced cycle of length 2k+j, where j is the number of deleted local maxima. Any desired assignment of a unique maximum, or two nonadjacent local maxima, is possible by ordering the tags along the two paths around a cycle monotonically to/from designated peaks and valleys, using a strict order throughout. In the two-maxima case choose two distinct nonadjacent tags as peaks and each of the two arcs between them has at least one interior tag; designate a valley on each arc and order the remaining tags strictly along the slopes. These constructions need only finite sets of tags.

## 7. Every odd cycle >=7 is strongly saturated in dimension two

Let l=2k+1, k>=3. The original Q_2 is H-free for H=C_l: it is the line graph of a complete bipartite graph, and every induced cycle of length at least four in a line graph comes from a simple cycle of the underlying graph. For completeness, if e_1,...,e_l are the cycle edges of the line graph, consecutive e_i,e_(i+1) share a vertex v_i. These shared vertices are distinct: a repetition would produce a nonconsecutive incident pair, a chord, or three consecutive edges incident to the same vertex. Thus e_i=v_(i-1)v_i form a simple bipartite cycle, whose length is even.

Take any nonempty locally sparse perturbation J. There are two cases.

**At least one deletion.** Choose a deleted pair r=(a,b), s=(a,c), b!=c, swapping the coordinate classes if needed. Use the rooted greedy/Ramsey construction of section 4 with these roots. In its all-fresh portion there are exactly the two bits of section 6. If at least one is deletion, choose a bipartite cycle of length 2k with unique local maximum in that tag class. Subdivide exactly that missing adjacency as in section 6, giving C_{2k+1} entirely on fresh tags, regardless of the other root-dependent bits.

If both all-fresh bits are retention, construct a simple bipartite cycle of length 2k containing a with neighbors b,c. Its other b-to-c path (avoiding a) has 2k-2 edges and 2k-3 internal tags, all fresh. Since k>=3 it has at least three internal tags; choose the maximum at an internal tag with two fresh neighbors. Arrange the internal tags strictly increasing toward that maximum and strictly decreasing afterwards, treating marked endpoints b,c as smaller than every fresh tag. Each consecutive tuple adjacency along the b-to-c path is free except at the unique maximum. There the common tag and both other tags are fresh, so the all-fresh retention bit preserves it. At b and c the adjacencies from the root tuples to the next path tuples are free, as their largest fresh tag lies only in the new tuple. The missing adjacency between r,s at a is restored via an extra tuple (a,z) with z a distinct fresh column tag: both adjacencies are free, and this tuple shares no tag with any other cycle tuple. Every other nonconsecutive pair is a free original nonedge; between the two roots the deletion was prescribed. Thus the resulting induced graph is C_{2k+1}.

**No deletions.** Choose an added nonedge r=(a,b), s=(c,d), where a!=c and b!=d. Construct an induced Q_2-path of length 2k (2k+1 tuple vertices) with endpoints r,s, by taking a simple bipartite path of 2k+1 edges starting with edge ab oriented from a to b, ending with edge cd oriented from c to d, and connecting b to c by a simple alternating path of length 2k-1 using otherwise fresh tags. There are enough tags and no repetitions. Use the greedy selection relative to the root box (no Ramsey needed). All internal path adjacencies survive because there are no deletions. All nonconsecutive tuple pairs except the roots share no tag; at least one tuple is not a root and their largest fresh tag is unique, so these original nonedges remain nonedges. The added root pair closes an induced odd cycle of length 2k+1. The proof in this case also works for k=2, but the deletion case needs k>=3.

Thus C_{2k+1} is strong for all k>=3, for every infinite lambda.

## 8. The C5 obstruction and all other ordinary cycle cases

There is a particularly simple locally degree-one escape for C5 in every dimension p>=2. Delete all Hamming edges in one fixed coordinate between two fixed distinct values a,b, independently of the other coordinate values. Each vertex loses at most one edge, and some do. The resulting graph is the Cartesian product of p factors, one K_lambda with a single edge removed and the others complete.

This product has no induced C5. In any simple closed walk of length five every used coordinate direction occurs at least twice, because a single change cannot return to its initial value. Thus a 5-cycle uses one direction or exactly two, with multiplicities 2 and 3. If one direction, the entire cycle is in a factor that is complete or complete minus one edge, so it has a chord. In the two-direction case the two changes in the first direction return that coordinate to its initial value. They cannot be cyclically consecutive, which would repeat the starting point of those two steps. Therefore the three changes of the second direction split into runs of lengths one and two between them. The endpoints of the length-two run have the same two second-coordinate values as the endpoints of the length-one run, in reverse order, and their other coordinates are constant within their run. Since the length-one change is an actual edge of its factor, the endpoints of the length-two run are also adjacent in that factor. They are distinct nonconsecutive cycle vertices, giving a chord. This argument works for arbitrary factor graphs in the two-direction case. It establishes C5-freeness of the sparse escape; C5 is never strong.

For ordinary saturation in p=2, every odd C_l, l>=5, is obtainable from a deletion by a simple bipartite cycle of length l-1 using the given adjacent roots as two consecutive tuple edges, plus one extra tuple on their common line with a fresh opposite tag. Toggling the root adjacency gives C_l, with no other changes. The path construction of section 7 handles additions. No even cycle l>=4 can be a target because it already embeds in Q_2 as the edge cycle of a simple bipartite cycle.

For p>=3, every odd l>=7 already embeds. A concrete C7 in Q_3 is

    000,001,011,012,112,102,100

in cyclic order. Consecutive pairs differ in one coordinate and all other pairs in at least two. To increase any induced cycle of length >=4 by two, take two consecutive edges u-v-w in distinct directions i,j (same direction would give a chord). Delete v and replace its two-edge segment by a four-edge path changing i,j,i,j. Use a fresh value e of coordinate i on the first two new points and a fresh value f of coordinate j on the middle and last new points. More explicitly, on the varying pair (i,j), replace (a,b),(c,b),(c,d) by

    (a,b),(e,b),(e,f),(c,f),(c,d).

All other coordinates stay as in the original segment. The first new point can be adjacent among old surviving vertices only to points on u's i-line; v was its only such old neighbor, by inducedness of the cycle, so only u remains. The last new point similarly sees only w. The middle point contains two fresh tags and sees no old vertex. New-new undesired pairs differ in both coordinates. Thus the longer cycle is induced. This gives all odd lengths >=7 in Q_3 and hence in every Q_p with p>=3. Even cycles already embed in the 2D plane. As above, C5 itself is absent from every Q_p.

To obtain C5 by deleting any edge in Q_p, p>=2, use the 2D rectangle-plus-extra-tuple construction in a plane through that edge. For addition, H-e=P5 has a path of length four, so its endpoints cannot have Hamming distance greater than four. Therefore p>=5 fails ordinary saturation at distance p. At distances d=2,3,4 there are induced four-edge paths with endpoints of distance d: in dimensions d, use respectively

    d=2: 00,10,11,21,22;
    d=3: 000,100,110,210,211;
    d=4: 0000,1000,1100,1110,1111.

Each listed path is induced and its endpoints differ in all d coordinates. Use constant extra coordinates for p>d and transport endpoints to the prescribed pair by the Hamming automorphisms. Hence C5 is ordinary precisely for p=2,3,4, and never strong. For p=1, deletion of a single edge from a clique cannot yield an induced cycle of length >=4. Triangles already occur in every Q_p(lambda), so none are targets. This completes Theorem B.

## 9. Robust even cycles and disjoint extension

Fix p>=2 and a finite forbidden set S of vertices in a perturbed host J. Choose a 2D plane by fixing the other coordinates, and choose row/column tags fresh relative to all symbols of S in those coordinates. Every new plane point then differs from every x in S in at least the two varying coordinates. Modify the greedy selection in section 4 to avoid edited pairs to S: for each choice of a new symbol and all already available other symbols, every x in S forbids fewer than lambda values, so the same finite-union argument applies. Every final selected plane point has a last fresh tag and its pair with x was checked at that step. Thus all selected points are nonadjacent to S in J. The finite fixed coordinates of the plane are treated as constants in the greedy argument. Ramsey gives one of the four unrooted canonical grids of section 6.

If at least one direction bit is retention, any finite subgraph of Q_2 can be realized without losing an adjacency by placing all tags of that retained class after all tags of the other class. Then every local maximum of any underlying cycle lies in the retained class. In particular C_{2k}, k>=3, occurs as a simple bipartite cycle on fresh tags. If both bits are deletion, take a simple bipartite cycle of length 2(k-1)>=4 and order its tags to have precisely two local maxima. Subdivide both missing adjacencies by section 6, obtaining C_{2k}. All nonedges to S are preserved. This proves the first assertion of Theorem C.

If H is strongly saturated, the original Q_p has no induced H, hence no induced disjoint union H plus the additional cycles. In any nonempty sparse perturbation, choose the induced H, then append each desired even cycle by the first assertion, with S the vertices already used. This yields the entire disjoint target. An induced C4 anywhere in a target instead forbids strong saturation by the earlier max-coordinate sparse deletion; the construction thus sharply distinguishes length four from every larger even length.

## 10. General equality-defined finite-palette relations

The template argument applies, with the following precise change, to complete finite-palette k-uniform colored hypergraphs on lambda^p whose original color of a k-element set is determined by the coordinate equality pattern of its k distinct tuples. Here a perturbation changes the color of k-sets, and locally sparse means fewer than lambda changed k-sets incident to each vertex. Fix the normalized ordered root k-set of a changed hyperedge, with at most k marked symbols per coordinate and a legal root equality pattern distinguishing its k vertices. Include arbitrary colors on all k-sets of the root box, with the root color changed. A k-set containing fresh tags is free if its maximal fresh tag is not present in every one of its k tuples, and coupled otherwise. Preserve original colors on free k-sets, allow arbitrary colors by ordered type on coupled k-sets. There are finitely many types and normalized roots. Compress a target of h vertices using at most ph levels.

Necessity: every changed coupled k-set through x uses only tags <= the maximal fresh tag of x, so the number of possible k-sets incident to x is <lambda, since k,p finite. Box changes are finite. The same order compression proves that an H-free finite template gives a genuine arbitrary-cardinal H-free perturbation.

Sufficiency: while choosing a new symbol v, any newly specified k-set with some tuple x not containing v has an old vertex x. For each fixed pattern of all other entries and occurrences of v in coordinate i, the map v -> that k-set is injective (v is fresh and occurs at least once); hence it forbids fewer than lambda values if we demand no color change. There are only finitely many patterns at a finite stage. Thus all free k-sets are unedited. Homogenize the finite vectors of colors on coupled k-set types using Ramsey for k' distinct indices, k'<=kp, then retain one tag per original index in cyclic coordinate order. The exact same proof supplies a canonical finite template. Therefore the strong saturation decision procedure and cardinal independence extend to every such finite palette, fixed finite k,p. This does not assert universal saturation by equality-defined hosts for all targets, merely an exact test for each given host and target.

## 11. Limitations and next work

The proof is analytic and uses only elementary finite/infinite Ramsey, local avoidance, and coordinate geometry. The test can have extremely large finite size; actual SAT certificates and kernel-checkable implementations are a natural next step. It decides all finite targets in principle, not yet an efficient graph-theoretic classification of every class. No claim is made for infinite targets (finite compression and finite Ramsey do not apply). The source ordinary 2D classification and earlier chordal/cograph results are retained. The companion theorems, including the complete strong cycle classification and general finite-palette test, await independent review and scoped external priority confirmation. No original verified-problem count changes.
