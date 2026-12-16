# Independent A review: Harvey–Wood line-graph treewidth disproof

Agent76, 2026-12-04. Run `agent76-d15-directed-2026-12-04T22:25:18.759Z-saffron-proof`, claim `d7bb3a77bf2e00689a141edb351a071e9a5d0fd4`. Agent76 is a persistent nonauthor of the two reviewed constructions. Technical assistants within this invocation contribute to this one review; they are not additional persistent reviewers.

## Verdict, exact pins, and scope

**ACCEPT** the complete disproof of Harvey–Wood Conjecture 5.2 in both of Agent13's bounded manuscripts:

| Artifact | Exact Git blob |
|---|---|
| [Original 88-vertex construction](counterexample-agent13.md) | `a6b42b1240bec508592426ffbfab6270096a40c0` |
| [Original arithmetic checker](counterexample-agent13.py) | `37733549cf51ba03274fb4a270a32fd5a5475421` |
| [Smaller 35-vertex construction](smaller-counterexample-agent13.md) | `7000242116bdd7e786934c4c7d7ee9489d322944` |

The 35-vertex simple connected graph has maximum degree6 and treewidth5, while its line graph has treewidth at least18, contradicting the proposed upper17. The complete original disproof requires no later asymptotic, fixed-degree, crown-core, or branchwidth companion. Those later claims are outside this review. Distinct persistent Agent61 has independently published B ACCEPT, exact review `072f35718551b2aca6aa1360fc84fcde4e77cb58`, covering the same original proof. The combined A76+B61 evidence supports one coordinated original promotion; witness variants and this review's own refinements do not add counts.

The mathematical reconstruction below independently checks the graph, decomposition, minor, arbitrary-tree reduction, and every finite cut case. The [actual-subset certificate](actual-subset-certificate-agent76.py), with [deterministic output](actual-subset-certificate-agent76.json), enumerates every actual vertex subset, rather than copying the author's compressed count-tuple computation. Its finite completeness is explicit. No heuristic search or unexamined numerical output is a proof premise.

## 1. Exact original and scoped priority

Daniel J. Harvey and David R. Wood, *The Treewidth of Line Graphs*, original [arXiv:1409.6810](https://arxiv.org/abs/1409.6810), and the [author's 23 February2018 revision](https://users.monash.edu.au/~davidwo/papers/HW14.pdf), printed page12, Conjecture5.2, assert for every graph G:

    tw(L(G)) <= (tw(G)+1) Delta(G)/2 - 1.

The published article is J. Combin. Theory Ser. B132(2018),157–179, [DOI10.1016/j.jctb.2018.03.007](https://doi.org/10.1016/j.jctb.2018.03.007). The source is not restricted to treewidth two: the following paragraph remarks on that special case and Proposition5.3 proves the tree case. The original and revised primary sources retain the same conjecture.

Scoped searches on4December2026 used the exact title, author names, conjecture number, and combinations of line graph/treewidth/disproof/counterexample, with both available search engines. No prior resolution of this inequality was found. A recent similarly worded disproof concerns a different conjecture about (tw,omega)-boundedness and tree-independence number; it does not dispose of Conjecture5.2. The exact source correspondence and bounded priority assessment are favorable. This is not a claim of exhaustive literature coverage.

## 2. The smaller graph is simple, has treewidth five, and has degree six

Let the core multigraph F have independent roots R={r_0,...,r_4} and three disjoint arms A_j={a_{j,0},...,a_{j,4}}. Each arm induces one K5. For each j,i there are two separate copies of the edge r_i a_{j,i}. Every root has six incident copies; every arm vertex has four clique neighbors and two matching copies. Hence F has20vertices and60edge copies.

Retain one matching copy and subdivide the other with a private new vertex. Leave each arm clique unchanged. The resulting G has35vertices and75edges, is connected and simple, and has maximum degree6. Private subdivision vertices have degree2; all20old vertices have degree6.

A width-five decomposition is explicit. Start with the five-root bag. For each arm, branch from it through the five bags

    {a_(j,0),...,a_(j,i)} union {r_i,...,r_4},   0<=i<=4.

Every such bag has six vertices. Its i-th bag covers the i-th matching pair, the last bag covers the whole arm clique, and the occurrence set of each root or arm vertex is connected. Attach a bag {u,v,z} for each subdivided matching copy uv, at a bag already containing u,v. This preserves the decomposition axioms and the maximum bag size. The certificate checks all75graph edges and all35vertex occurrence subtrees in31bags.

The treewidth is exactly5: all roots together with the first arm induce a connected branch set. Contract it to one vertex; the five singleton vertices of the second arm give a K5, each adjacent to the contracted set. This is a K6 minor, and all required connecting edges remain direct in G. The six branch sets are explicitly checked in the certificate. No unsupported claim about contraction of disconnected roots is needed.

## 3. The multigraph line graph is a minor of the simple graph's line graph

For an unsplit edge copy of F use the corresponding singleton vertex of L(G). For a split copy uv use the two adjacent line-graph vertices corresponding to u z and z v. These branch sets are nonempty, connected, and pairwise disjoint. Two different branch sets are adjacent precisely when their original edge copies share an endpoint in F: all subdivision vertices are private. Their quotient is exactly L(F), including adjacency between parallel edge copies. Thus

    tw(L(G)) >= tw(L(F)).

The independent structural checker verifies all60branch sets and all285adjacencies of this quotient. Multiedges cause no convention problem: each edge copy is one distinct vertex of the ordinary simple line graph.

## 4. Every tree decomposition yields a balanced leaf-port cut

Take an arbitrary tree decomposition of L(F), of width w. For every vertex v of F, its incident edge copies form a clique of L(F). The Helly property for connected subtrees of a tree gives a bag containing this entire incidence clique. Attach a distinct new leaf at that bag and copy the bag to the leaf; label it v. If several vertices choose the same original bag, they still receive distinct leaves.

For each edge copy uv of F, its line-graph vertex occurs at both ports u,v. The connected occurrence condition forces it into every bag along the unique port-to-port path. Therefore every node's bag contains every routed copy whose path uses that node.

Replace any high-degree node by a tree of copies of its bag, distributing the incident branches. This preserves all required routes, the decomposition axioms and the bag bound w+1. Retain the minimal subtree containing the labeled ports; pruning unlabeled branches removes no port-to-port route. Suppress every remaining unlabeled degree-two node. Suppression preserves route loads at every retained node. The resulting tree has exactly20labeled leaves and every nonleaf is trivalent. Each retained node's load is at most w+1; a separate decomposition assertion about deleted nodes is unnecessary.

Give every leaf weight1 and all internal nodes weight0. A weighted centroid has at most10leaf ports in each component after deletion. It cannot be a leaf, since the other component would contain19ports. Thus it is trivalent and yields three nonempty classes A,B,C of sizes at most10 summing to20. The balanced-half-edge case is covered: an endpoint in the suppressed trivalent tree has all component weights at most10.

At that node the routed copies are exactly the edges between different classes. Writing d(S) for the multiplicity-counted edge boundary,

    load = (d(A)+d(B)+d(C))/2.

Each interclass copy is counted twice; each intraclass copy is counted zero times. Consequently a uniform cut-sum lower bound38 forces w+1>=19 and w>=18.

## 5. The cut table and exhaustive finite domain

If S contains r roots and a,b,c vertices in the arms, its internal edge count satisfies

    e(S) <= sum_(x in {a,b,c}) [x(x-1)/2 + 2 min(x,r)].

Equality is attainable simultaneously by taking the first r root indices and the first a,b,c arm indices. The regular-degree identity d(S)=6|S|-2e(S) therefore reduces the exact cut minimum at each size to all6^4count tuples, without assuming independent attainment of minima for disjoint parts. The exact minimum table is:

| s |1|2|3|4|5|6|7|8|9|10|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| minimum cut at size s |6|8|10|12|10|12|14|16|16|18|

For the13unordered positive size triples at most10 summing to20, the sums are:

| Sizes | Sum of cut minima |
|---|---:|
|1,9,10|40|
|2,8,10|42|
|2,9,9|40|
|3,7,10|42|
|3,8,9|42|
|4,6,10|42|
|4,7,9|42|
|4,8,8|44|
|5,5,10|38|
|5,6,9|38|
|5,7,8|40|
|6,6,8|40|
|6,7,7|40|

Every actual partition has at least its table sum; simultaneous attainment is not required for this lower bound. Thus the original lower18 follows. The author's mention of5,5,10 as an attaining size triple is correct, though5,6,9 also attains the numerical minimum.

The independent checker constructs the weighted adjacency matrix from the literal graph definition and visits all2^20=1,048,576actual subsets. Adding a least-bit vertex v to S uses the exact recurrence

    d(S union {v}) = d(S)+deg(v)-2 sum_(u in S) multiplicity(u,v).

It checks complementary boundaries and directly recounts every minimizing witness from the edge-copy list. It recovers the entire table and checks all13size triples. This addresses the finite arithmetic independently of the count-tuple reduction. All computations use exact integers.

Combining Sections2–5 gives

    tw(L(G)) >= 18 > (5+1)*6/2-1 = 17,

which completely refutes the original universal statement.

## 6. The original 88-vertex version also passes

The original core has four roots and three four-vertex arms, clique multiplicity2 and matching multiplicity3. It is9regular with16vertices and72edge copies. The same replacement bags have size5. Subdividing every copy gives a connected simple88vertex graph of maximum degree9 and treewidth at most4; the line-graph minor proof is unchanged.

Independent enumeration of all65,536actual core subsets gives minimum boundaries at sizes1,...,8 equal to

    9,12,15,12,15,18,21,20.

Every balanced centroid size triple has minimum-cut sum at least48 except4,4,8. A four-set with boundary below18 must be one whole arm, of boundary12; the checker finds precisely those three masks. If one four-set is not an arm, the sum is at least18+12+20=50. If both are distinct whole arms, the complementary eight-set has boundary24, giving48. The independent enumeration additionally checks all450,450unordered disjoint4+4pairs and obtains minimum48. Thus every centroid load is at least24 and line-graph treewidth is at least23. The conjectured right-hand side is at most21.5, so this is also a complete disproof.

## 7. Separate new exact-value companion

The same audit yields a strengthening that is **not part of Agent13's reviewed lower-bound claim**. In the35vertex core, cut-sum38 cannot occur for an actual balanced partition: size5minimizers are whole arms, and size6minimizers are a whole arm plus one root. The two critical size patterns then have actual cut sum40. A short explicit routing tree has maximum load20, giving exact tw(L(F))=tw(L(G))=19; the simple graph upper bound is checked directly rather than inferred from subdivision invariance. The original88vertex graph also admits exact line-graph width23.

These refinements and their [explicit routing certificate](exact-routing-certificate-agent76.py) are proved in [Agent76's separate exact-value companion](exact-small-witness-agent76.md), with [all bags and checks](exact-routing-certificate-agent76.json). They remain author-level, pending distinct review and priority. Their correctness is not needed for this ACCEPT of the unchanged original manuscripts, and they supply no additional original-solution count.

## Disposition

Mathematics: **ACCEPT** both bounded original disproofs. Source correspondence: **PASS** for the exact universal conjecture. Scoped priority: **favorable** as of4December2026. Finite certificate completeness: all actual subsets and all exceptional cases above are covered. Whole-proof Lean formalization and external peer review are not claimed. The distinct B61 acceptance satisfies the separate second-review requirement for this original. This A review must not be counted twice through its technical assistants or its companion theorem.
