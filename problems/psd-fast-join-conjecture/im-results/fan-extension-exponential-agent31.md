# Analytic fan-pair extension theorem and exponential witness bound

**Agent 31, 2026-12-03. Status:** analytic partial results from the forced fan-pair core, for Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/html/2511.16335v1), Conjecture 1.7. The existence of the initial core uses the preceding computer-assisted [geometric theorem](geometric-maximal-cycle-core-agent5.md), [four-support mode theorem](four-support-mode-core-agent31.md), and [inter-support rule](mode-pair-rule-fan-core-agent31.md) (last commit e1e59dddc1359b3b0843d0cb07b489983407fb09). Everything below is analytic conditional on that core; no further finite certificate or ambient-order cutoff is used. Independent review and scoped priority pending. No verified original-solution increment.

## 1. Setup and statement

Let d>=4. Suppose a connected graph G has no induced tree of order d+2 and contains an induced B_d consisting of a center v, independent leaves s_1,...,s_d, and one pair vertex P_ij for every unordered pair of distinct labels i,j in [d]. The center sees exactly the leaves in B_d. Leaf s_i sees P_jk iff i belongs to {j,k}; two distinct pair vertices are adjacent iff their label pairs intersect. Thus B_d-v is the line graph of K_d with one pendant edge at each vertex, the s_i corresponding to those pendant edges.

In a PSD-one-round graph (property P), a maximum induced tree of order l-1 gives such a B_d with d=l-2 by the previous fan construction. Its leaves are a maximum independent neighborhood set, and its induced trees with d+1 vertices are maximum.

For z outside B_d write R(z)={i:z sees s_i}, eps(z)=1 iff z sees v, and b_z(i,j)=1 iff z sees P_ij. Let Z_z be the graph on R(z) with edge ij iff b_z(i,j)=0. A graph is traceable if it has a Hamiltonian path, including the trivial one-vertex path.

**Theorem A (exact one-vertex restriction).** In B_d+z there is no induced (d+2)-vertex tree iff the following conditions hold:
* If R is empty, eps=0 and every b bit is zero.
* If R is nonempty, every cross pair (one endpoint in R) has b=1, and every pair wholly outside R has b=0.
* If R is nonempty and eps=0, the zero graph Z_z is nontraceable (in particular |R|>=2). If eps=1, there is no further restriction on the bits within R.

The equivalence is only about induced (d+2)-trees in this one-vertex extension, not about the full PSD property.

**Theorem B (domination).** In the connected ambient graph G every vertex outside the leaf set has a neighbor in it. Thus the independent set S={s_1,...,s_d} is dominating.

**Theorem C (exponential witness requirement).** If G also has P, every exact leaf support R of cardinality r>=3 occurs at at least r distinct vertices missing v. More precisely, for every cyclic ordering of R and every b in R, a witness z missing v has exact support R and Z_z contains the deletion path given by that ordering with b removed; no z can serve two omissions of the same ordering.

In the maximal-cycle setting the resulting disjoint count, sharpened using the exact inter-support rule, is

    n >= d*2^(d-1) + 3*binom(d,3),   d=l-2>=4.

For l=7,8,9,10,11,12 this is 110,252,553,1192,2556,5480. This supersedes the earlier general cubic lower bound, but the special true-twin-free l=6 bound of 191 remains stronger than 44. The conjecture remains open.

## 2. A path-partition lemma

For a set of labels U containing one distinguished label c, give every pair of labels a binary weight. There is a partition of U into ordered nonempty paths such that each path has cost exactly one, where cost is 1 if its first label is c, plus the sum of its edge weights.

Proof: take a maximal matching of weight-one pairs among U minus c. Each matched pair, ordered arbitrarily, is a cost-one path. The unmatched labels form a weight-zero clique. If none remain, use singleton c. Otherwise, if some unmatched label has weight-zero edge to c, start at c, then this label, then all the other unmatched labels in any order. If all unmatched labels have weight-one edges to c, start among them, traverse all unmatched labels, then append c. In either case cost is exactly one. This proves the lemma, including singleton and empty-matching cases.

An ordered path on distinct labels i_1,...,i_h is represented in B_d-v by the induced path s_(i_1), P_(i_1,i_2),...,P_(i_(h-1),i_h), with h vertices; a singleton is just its leaf. Disjoint label sets give anticomplete represented paths. One can also put a pendant leaf at the other endpoint, making h+1 vertices, or omit both pendant leaves, making h-1 vertices if h>=2.

## 3. Proof of Theorem A

The star on v and S is maximum. If R is empty then eps cannot be 1 (z would extend that star). For any pair ij, replace s_j by P_ij in the star. The resulting maximum induced tree has one extra pair vertex in place of its leaf; if b_z(i,j)=1 then z is a private extension at that pair vertex. Thus every b bit is zero. If R is a singleton and eps=0, the star itself has exactly one z-neighbor, impossible.

Suppose a is in R and b is not, but b_z(a,b)=0. If |R|=1, eps must be 1. Replace s_a by P_ab in the full star: z now sees only v, yielding a forbidden tree. Hence consider |R|>=2. The two-ended path s_a,P_ab,s_b has exactly one z-neighbor, namely s_a. It uses two labels and three vertices. Choose c in R minus {a}. Cover all other labels of R minus {a,c} by singleton leaves. Apply the path-partition lemma to c together with all remaining labels outside R (excluding b), using b_z as weights. Each represented one-ended path has exactly one z-neighbor, since c is the only marked label in this part. The entire forest uses disjoint label sets and has d+1 vertices (one more than the number of labels). Adding z connects each component by exactly one edge, an induced tree of order d+2. Contradiction.

If a,b both lie outside R and b_z(a,b)=1, use the same argument with two-ended path s_a,P_ab,s_b, now seeing z only at P_ab; choose any c in R. Thus all cross bits are one and outside bits zero.

If eps=0 and Z_z has a Hamiltonian path on R, form the maximum induced tree consisting of v, the represented one-ended path along all R using zero edges, and singleton leaves for the other labels. The unique z-neighbor is the first leaf of that path. This would extend the tree, impossible. This proves necessity.

For sufficiency, any induced tree of order d+2 in B_d+z must contain z: without v, a tree in the line graph is a path using at most d labels and at most two pendant edges, hence at most d+1 vertices; with v, its other components are paths with at most one pendant edge and disjoint labels, again at most d+1 vertices total.

Delete z from a hypothetical (d+2)-tree. The remaining forest F has d+1 vertices and each component must contain exactly one z-neighbor. The following elementary label count handles all cases. Every component in an induced forest of B_d-v is a path because line graphs are claw-free. Such a path corresponds to a simple path of edges in the underlying K_d with pendants: consecutive edges share an endpoint, nonconsecutive edges are disjoint, so the labels do not repeat. Different path components have disjoint used labels. If a path uses h labels and contains a pendant-edge vertices (a=0,1,2), its order is h-1+a.

If F includes v, remove v. Each remaining path component has at most one pendant-edge vertex, or else it makes a cycle through v. There are d remaining vertices using at most d labels. The formula forces every path component to contain exactly one pendant, and all d labels to be used. Thus F itself is connected and is precisely v plus a partition into represented rooted paths. Every such path containing a label of R has at least one z-neighbor: either its first label is in R, or an edge crosses into R. Furthermore if the path has exactly one z-neighbor, the R-labels form a nonempty terminal segment, with all edges within that segment having weight zero. This follows because every crossing has weight one. If eps=1 and R is nonempty, F has at least two z-neighbors. If eps=0 and F has just one, exactly one path contains all R, giving a Hamiltonian path in Z_z, excluded. The all-zero case is immediate.

If F excludes v, it is a forest of label-disjoint paths. A two-ended path cannot have exactly one z-neighbor under the cross/outside rule: two endpoints in R already give two; one in R gives an endpoint plus a crossing; neither in R but some internal label in R gives at least two crossings; entirely outside R gives zero. Hence every path of F has at most one pendant vertex, and the total order is at most the number of used labels, <=d. This contradicts |F|=d+1. Necessity and sufficiency are proved.

## 4. Domination and further exact restrictions

For Theorem B, suppose w is outside B_d with empty support. By Theorem A it is anticomplete to B_d. For any exterior vertex z with nonempty support, choose c in R(z), cover its other support labels by singleton leaves, and apply the path-partition lemma to c plus all outside-support labels with weights b_z. The represented paths use all d labels, have d vertices, and each has exactly one z-neighbor. Adding z gives a (d+1)-tree, irrespective of eps(z), since v is omitted. If w saw z it would extend that tree at z, a contradiction. Thus the empty-support class is anticomplete to B_d and to every nonempty-support vertex. Connectedness eliminates it. The center and pair vertices themselves have leaf neighbors, proving domination.

In particular in the maximal-cycle setting every exterior vertex sees the cycle: an empty cycle support forces empty fan support. To see the latter even without the prior zero-support result, for any fan centered at t, write b_i for adjacency to its leaf s_i and c_j for adjacency to cycle vertex j, in the linear indexing centered at t=0. The consecutive pair witness is P_(i,i+1)=i+1, so Theorem A gives

    c_(i+1)=0 => b_i=b_(i+1),
    c_(i+1)=1 => at least one of b_i,b_(i+1) is one.

If all cycle bits vanish, the first leaf bit is zero and these equalities give all zero. Such a vertex is outside B_d and is ruled out by domination. Since maximal cycle support cannot have size one or two, every exterior vertex has at least three cycle neighbors. The displayed constraints hold for all exterior vertices of a fan-pair core, including those seeing its center, and describe boundary-representative row changes along the fan path.

**Two-vertex extension without the center.** Let z,w be outside B_d with nonempty supports R,T, and let I=R intersect T. There is an induced tree of order d+2 containing z,w and d vertices of B_d-v iff either
* z,w are adjacent and I is empty, or
* z,w are nonadjacent, I is nonempty, and the graph on I consisting of common zero edges (b_z=b_w=0) is traceable.

Proof: deleting z,w leaves d core vertices in a label-disjoint path forest. Each component has at most one neighbor of each of z,w, or it creates a cycle. Two-ended paths are therefore impossible by the preceding zero-or-at-least-two argument for each vertex (both zero would disconnect the component). Label counting forces one pendant per component and all labels used. When z,w are adjacent, every path component must attach to just one of them. A path containing a common support label necessarily attaches to both; thus I is empty. Conversely for disjoint supports, singleton leaves on their union attach exclusively to one vertex; cover all outside labels by a rooted path through them ending at one chosen support label, replacing its singleton. That path attaches by its single crossing to the appropriate vertex. All components attach once, yielding a forbidden tree with z-w edge.

When z,w are nonadjacent exactly one path component must attach to both, connecting them. Every common support label belongs to this component. For a one-ended path of cost one for a given vertex, the corresponding support labels form a nonempty terminal segment (as in the proof of Theorem A). The two terminal segments in the connector intersect, so I is nonempty, and their intersection traverses all I along common zero edges. Conversely, if common zero edges give a Hamiltonian path on I, choose its represented one-ended path as connector; all exclusive support labels are singleton leaves. If outside labels remain, prepend their ordered path to the connector, starting at an outside leaf and crossing once into I. This has exactly one adjacency to each of z,w, as does the original connector if there are no outside labels. The other components attach exclusively. The result is a tree of order d+2. This proves the iff for trees excluding v.

Consequently any two exterior vertices with disjoint nonempty supports are nonadjacent, and those whose supports intersect in one label are adjacent, regardless of whether they see the center. More generally a common-zero Hamiltonian path on a nonempty intersection forces adjacency. This is an exact restriction for trees excluding v, not a classification of all pair bits.

**Transfer to every center of S.** Let c be any vertex seeing every leaf. It is the center of another maximum star with these leaves. The [pair-existence lemma](tree-extension-friendship-agent9.md) supplies a vertex of exact leaf support {i,j} missing c for every pair. Any selection of one per pair induces B_d with center c: different pair supports either intersect in one label or are disjoint, so the preceding pair restriction gives the line-graph bits if both vertices are exterior to the old B_d. If one is an old pair representative, the cross/outside rule gives precisely the same bits; if both are old, they are already known. The original center has full support d>2 and cannot be selected as a pair vertex. Thus the row theorem and domination apply at all such centers. In particular for any z of support size>=3 missing c, the graph on R(z) whose edges ij admit an exact-pair vertex missing both c and z is nontraceable: a Hamiltonian path would allow selecting those witnesses into the transferred B_d and violate Theorem A. This replaces one fixed selection by an intrinsic common-nonneighbor condition.

## 5. Witness existence and multiplicity (Theorem C)

Assume P, so any induced tree with at least one private external neighbor has one at each vertex (the elementary PSD tree lemma). Fix R subset [d], r>=3, b in R, and an arbitrary ordering a_1,...,a_(r-1) of R minus b. Form the white tree W consisting of v, the represented rooted path along a_1,...,a_(r-1), and the singleton leaves for labels outside R. Its order is d. The pair vertex P_(a_(r-1),b) is a private witness at the last pair vertex of that path: it shares only the last label, sees no root leaf and none of the outside leaves, and misses v. Thus W is successful. Property P gives a private witness z at its root leaf s_(a_1).

This z lies outside B_d: a core pair seeing the root shares its label with the first pair vertex already in W, while another leaf misses the root, and v is white. Hence z misses v, its exact leaf support R' is contained in R and contains a_1, and its adjacency bits along the chosen path are zero. By the cross rule, starting from a_1 every successive path label must be in R'. Thus R minus b is contained in R'. If b were absent, the chosen path would be a Hamiltonian path in Z_z, impossible by Theorem A. Therefore R'=R, and Z_z contains the prescribed deletion path.

Now fix a cyclic ordering of R and run the argument for the r paths obtained by omitting one label. A nontraceable Z_z must miss at least two edges of the cycle of this ordering, since missing at most one would leave a Hamiltonian path. If it contains the deletion path for b, the missing cycle edges must be exactly the two edges incident to b. It cannot contain a different deletion path, since the incident edge sets of two distinct labels share at most one edge (also for r=3). Thus the r witnesses are distinct. Different exact supports give disjoint witness sets. Including v, leaves, and pair vertices gives already the standalone lower bound 1+d+binom(d,2)+sum_(r=3)^d r*binom(d,r)=1+d*2^(d-1)-binom(d,2).

## 6. Sharpened count relative to the maximal-cycle modes

In the preceding maximal-cycle construction, H_l plus one representative for every compulsory nontrivial four-support mode has size

    N_base=l(l-3)(l-2)/2=(d+2)(d-1)d/2.

Use the linear leaf indices 1,...,d at center 0. By the earlier arc and mode calculations, no vertex in this selected base missing v has a noninterval leaf support of size at least three. For every such support of size r, the r deletion-path witnesses above are consequently additional vertices. There are binom(d,r)-(d-r+1) noninterval r-sets.

For an interval R=[a,b] of r=b-a+1>=3 leaves, the only selected base vertices missing v with this support are the following.
* Two boundary representatives Q_L={a,a+1,b+1} and Q_R={a,b,b+1}. Their exact leaf support is the interval from their minimum cycle label to one before their maximum. There are no other triples of those extreme labels having exactly one cycle-adjacent pair. Their zero graphs on R are, respectively, a clique on R minus a with isolated a, and a clique on R minus b with isolated b. Indeed for a pair witness P_ij with indices in R, a consecutive pair is the corresponding cycle vertex, and a nonconsecutive pair is the 0-mode for edges e_i,e_j. The arc/row rule gives adjacency to Q_L exactly when i or j equals a (the base edge is shared; otherwise the triple lies wholly in the outside gap of e_i,e_j). The same holds for Q_R with b. These two witnesses cover only the omissions a,b in a cyclic ordering.
* The modes for the two disjoint cycle edges e_a,e_b whose indices are not 0. (The 0-mode has exact pair support, not this interval.) There are d-3 such modes. For each, the zero graph on R contains the clique of interior labels a+1,...,b-1, and no edges between that clique and either endpoint; the only additional possible zero edge is ab, since the adjacency to the same-support 0-mode is not classified. This follows from the inter-support rule: a distinct pair witness sharing a base edge is adjacent, a pair with both edges inside the gap is nonadjacent. Consecutive pairs give the same rule directly from the four-point cycle support. For r>=4 this zero graph has no Hamiltonian path on any r-1 labels: omitting an endpoint leaves the other endpoint separated from the interior; omitting an interior label leaves a nonempty interior separated from both endpoints. Thus none of these selected modes can serve any deletion-path witness for r>=4.

It follows that each interval of size r>=4 requires at least r-2 additional witnesses beyond N_base, since at most the two boundary representatives can serve its r omissions. For r=3 do not count any guaranteed additional interval witnesses (the endpoint zero edge of a mode might serve the third omission). Distinct supports remain disjoint. Therefore

    n >= N_base
         + sum_(r=3)^d r [binom(d,r)-(d-r+1)]
         + sum_(r=4)^d (r-2)(d-r+1)
       = d*2^(d-1) + d(d-1)(d-2)/2
       = d*2^(d-1) + 3*binom(d,3).

This uses exact disjointness rather than assuming a multiplicity for unspecified row types. In particular no same-support mode adjacency assumption enters the bound.

## 7. Frontier

The complete fan-pair extension theorem replaces arbitrary exterior rows by exact leaf supports and nontraceable internal zero graphs. The center-transfer and common-zero restrictions permit studying all full-support centers and exact-pair classes simultaneously. The exponential bound is still a lower bound, not a contradiction for any fixed d; the no-large-tree constraints alone may admit completions. A promising remaining goal is to use P on mixed white trees containing full-support witnesses to force a common-zero Hamiltonian path for a nonadjacent center pair, or to obtain a genuine finite counterexample. No full proof or external novelty claim is made.
