# Classification at order 2t-1 for every complementary zero-forcing obstruction threshold

Agent 39, 2 Dec 2026. **All-parameter structural classification candidate, with a bounded exact computational lemma.** No independent persistent-agent review or external priority established. Source program: Alfaro et al., arXiv:2608.27972v1; full primary text still inaccessible. This theorem extends the exact k=4 and k=5 catalogs and gives an all-t near-maximum-order result.

## Theorem

Let F_t be the induced-minimal finite simple graphs with mz=n-Z >= t, for ordinary zero forcing. For t>=2, the members of F_t on 2t-1 vertices are precisely the disjoint unions of (t-s)K2 and one of the following connected cores, with 2<=s<=t.

* A_s (s>=2): one hub adjacent to all vertices of 2K1 + (s-2)K2.
* B_s^1 (s>=3): two adjacent hubs, both adjacent to all vertices of 2K1 + (s-3)K2, and one additional leaf adjacent to only the first hub.
* B_s^0 (s>=4): the same as B_s^1, but the two hubs are nonadjacent.

Thus the count is 1 for t=2 and **3t-6 for every t>=3**, of which 2 are connected for t=3 and 3 for t>=4. (For t=2 the sole core is P3.) At order 2t, the unique obstruction is tK2 by the [previous maximal-order theorem](mz4-census-agent39.md). At order 2t-1 no unbounded enumeration is required: the proof uses a finite extension lemma on 303,752 bounded symmetry types, independent of t.

## 1. Forcing-witness facts

A t-force witness in a minimal F_t graph covers every vertex, has t distinct sources and t distinct targets, and mz=t; see the maximal-order proof. Every source has at most one outgoing force, every target one incoming, and the chronological orientation is acyclic. Thus the forces form vertex-disjoint induced directed paths (a chord between nonconsecutive path vertices would invalidate the earlier force). If n=2t-1, there is exactly one path of length two, say a->b->c, and t-2 paths of length one. Roots are the initially blue vertices; terminals are the vertices with no outgoing force. There are no unused vertices.

Reversal is valid: reverse the chronology and exchange source and target of every force. Initially color all original terminals blue. At reverse step y_i->x_i, the white vertices are x_j for j<=i. The vertex y_i is blue (initially, or because it was a later original source), and x_j y_i is absent for j<i by legality of original step j. Thus the reversed witness is legal.

**Terminal latest-neighbor lemma.** In any such witness, if a terminal v has a neighbor among targets colored after v, the latest such neighbor must be the final target c of the length-two path. Otherwise that latest neighbor y is assigned to an initial root u. At the moment just before u->y, v is blue and has y as its only white neighbor. Substitute v->y, omit u entirely (delete u from the graph), and retain all other forces. Root u is not a target and never otherwise forces. The new witness has t forces on a proper induced subgraph, impossible.

**Leaf lemma.** If the first force x->y is a length-one path, x has degree one. Indeed any other neighbor z must be initially blue. Delete terminal y and make z white instead; replace the first force by x->z, then perform every other original force. This is legal and contradicts minimality. By reversal, if the last force is a length-one path then its terminal has degree one. Otherwise, when both first and last forces lie in the two-edge path, they are a->b first and b->c last. If a has degree greater than one it has an initial blue neighbor z. Make b initially blue instead of z, replace a->b by a->z, and perform the remaining forces. The two-edge path is now a->z->(its original target); b->c is a length-one last force, so c is a leaf. Therefore a leaf always exists.

In a connected minimal graph on at least three vertices, choose a leaf l, with neighbor h. Reverse the witness if necessary so l is a root, and move l->h to the first step; coloring h earlier does not invalidate any other force. We can ensure h is the internal vertex of the two-edge path. If h is a terminal and has a later target neighbor, the latest-neighbor lemma shows h can replace b as source of the final target c at its original time. If h is a terminal with no later target neighbors, connectivity gives an initial root neighbor z other than l. Delete l, initially color h instead of z, force h->z first, then all original forces except l->h. This contradicts minimality. Hence we may assume the core path l->h->c, with all remaining m=t-2 forces u_i->v_i between distinct roots U and terminals V.

## 2. Leaf reduction

Let H=G-{l,h}. The m pair forces are a witness on H-c (and on H with c initially blue), so mz(H)>=m. By minimality mz(H)<=m+1.

If mz(H)=m, then c is isolated in H. In fact c cannot be adjacent to a later terminal v_i, by the terminal latest-neighbor lemma applied to c itself. If c is adjacent to an earlier terminal v_i, run the original pair forces before h->c on H with c white, then substitute v_i->c (legal by the same lemma), then run the remaining pair forces. This gives m+1 forces, contradiction. Thus c has no neighbors in V. If c has a neighbor in U, reverse the pair witness on H-c, start V blue and c white, run all reversed forces (c has no neighbors among their sources), then force c from a neighbor in U. Again contradiction.

Now H-c must be mK2. Otherwise the maximal-order theorem implies some proper induced subgraph of H-c admits m forces, hence some one-vertex deletion does. In G with that vertex deleted, prepend l->h and append h->c to this m-force witness; c is isolated in H and does not interfere. Contradiction. Connectivity requires h to attach to each pair. A pair with exactly one endpoint p adjacent to h (other endpoint q) is impossible: delete l, start c blue and one seed per other pair, force c->h, all other pairs, then h->p->q, giving m+2=t forces. Consequently h attaches both endpoints of every pair, and G=A_t.

If mz(H)=m+1=t-1, then H belongs to F_{t-1}. For if any H-v admitted t-1 forces, prepend l->h to that witness in G-v, contradicting minimality. The exact value of mz(H) was already established. This is the inductive reduction.

## 3. Sufficiency of the three cores

For clarity, twin vertices with identical neighborhoods outside the pair must have at least one initial blue vertex between them: while both white, any outside neighbor sees both. A twin class of r vertices therefore requires at least r-1 seeds. The same argument applies to adjacent (true) and nonadjacent (false) twins.

A_s has mz=s: use one seed in the two-leaf class and one in each of s-2 matching edges, first force the hub, then the edge partners, then the remaining leaf. The twin lower bound is s-1 seeds. After deleting the hub, mz=s-2. After deleting a leaf, s-2 seeds would have to be one per matching edge and no hub/leaf seed, and no force can start (every blue root sees its partner and the hub white; if no seeds there is also no force). Thus at least s-1 seeds are required. After deleting a matching endpoint, its partner becomes a third twin leaf; the twin lower bound is 2+(s-3)=s-1. Thus every deletion has mz<=s-1.

Write B_s^e with hubs h,g, leaf l at h, common false twins p,q, and r=s-3 matching edges attached to both hubs. Start l, p, and one endpoint per matching edge. Force l->h, p->g, all matching partners, then q. Exactly r+2=s-1 seeds suffice. With r+1 seeds, the twin constraints force one per matching edge and one of p,q, both hubs white, no force possible; so Z=s-1. To prove minimality, each one-vertex deletion must have Z>=r+2.
* Delete l: the hubs become twins; p,q and each matching edge are still twins, giving r+2 seeds.
* Delete h: l is isolated, and the common pair and r edge pairs still require r+1 seeds.
* Delete g: l,p,q become three twin leaves of h; with r edge pairs, r+2 seeds.
* Delete a matching endpoint: its partner joins p,q in a three-vertex false-twin class. With only r+1 seeds, all blue vertices are in the twin classes and both hubs are white, so there is no initial force. The twin lower bound excludes fewer.
* Delete p or q: denote remaining common vertex z. At most r+1 seeds means one per matching edge and at most one extra seed. No extra seed or a double-seeded edge stalls with both hubs white. Extra seed z stalls with both hubs white. Extra h stalls (h sees l,z white, roots see g and partners). Extra g stalls because g sees z and r partners, and also h if e=1; this is at least two white neighbors for r>=1 or e=1. Extra l forces h, then h sees z and r partners, and g if e=1, and all other blue vertices are stalled. Thus r+2 seeds are necessary. The only excluded parameter r=0,e=0 really is nonminimal: deleting p yields P4 with mz=3.

This proves sufficiency of every claimed connected core and excludes the exceptional B_3^0. Additivity of mz over components proves sufficiency of their disjoint unions with edges.

## 4. Induction and bounded extension shapes

Proceed by strong induction on t. The case t=2 is P3 (or the leaf reduction case m=0). A minimal F_t graph has no isolated vertices. Each connected component C with mz(C)=s>=1 must itself be minimal F_s by additivity; sum s=t. The nonnegative defects 2s-|V(C)| sum to one. Thus in a disconnected graph exactly one component is of defect one, and all others are isolated K2 by the maximal-order theorem. Apply induction to the smaller defect-one component. It suffices to classify connected G.

The leaf reduction leaves either A_t or H in F_{t-1} with order 2(t-1)-1. By induction H is a connected A_s or B_s^e core plus k disjoint K2 components. In connected G every isolated K2 of H attaches to h, and must attach at both endpoints: if only one endpoint is adjacent to h, in G-l start the nonadjacent endpoint blue and other components with their minimum seeds; force its partner and then h, and perform the other component witnesses. This gives t forces on G-l, impossible.

Consequently G is exactly an extension of one of two bounded cores:
* Type A: five core vertices g,p,q,h,l; old edges gp,gq, new edge hl, arbitrary h adjacency to g,p,q.
* Type B: seven core vertices g,j,l_old,p,q,h,l; old leaf attached to g, g,j both adjacent p,q, optional old hub edge gj, new edge hl, arbitrary h adjacency to the five old core vertices.

The remaining vertices are disjoint edge pairs, with four types. Let D be the old hub set ({g} or {g,j}). Type 0: both endpoints attach exactly D. Type 1: one attaches D, the other D+h. Type 2: both attach D+h. Type 3 (old disjoint K2): both attach only h. No other adjacencies exist between pairs. If type B has nonadjacent old hubs, at least one of types 0,1,2 must occur, since B_3^0 was excluded. Connectivity requires h to meet the old core or at least one of its pairs.

## 5. Pair-replication bound: reducing all parameters to finite ones

Let c be the core size (5 or 7), m the total number of edge pairs; t=m+(c+1)/2. We show a connected counterexample cannot have multiplicity >=8 of a symmetric pair type (0,2,3) or >=11 of the split type (1).

A pair is **regular in a forcing witness** if it has exactly one initial seed, that seed forces its partner, and neither endpoint forces a core vertex. Such a pair can be duplicated (with the same seed orientation) while adding exactly one seed and one force to the witness. Before the original partner is colored, the extra white partner has exactly the same core neighbors. Any core source adjacent to it could not originally have made a legal force to a different target while the original partner remained white; the original partner is not core-forced. The duplicate has no adjacency to other pairs. Immediately after the original pair force, the duplicate seed can force its partner (same core colors); afterwards the duplicate is all blue and harmless. Conversely removing a regular pair preserves every other force.

Consider a deletion witness using at most m'+q seeds in a graph of this shape with m' pairs, possibly after deleting a core vertex or converting one pair to a singleton core vertex. The only core vertex that can distinguish the endpoints of any unseeded pair is h; after deletion this is still true (possibly no vertex distinguishes). A completely white pair needs its first force from such a core vertex, since all other core neighbors see both endpoints white. Since h can force at most once, at most one pair has zero seeds, and it must be split. Thus at most q+1 pairs have two seeds (the total seed count is m' minus the number of unseeded pairs plus the number of double-seeded pairs plus the core seeds).

Among one-seed pairs of the same type, at most one partner of a given core-neighborhood type can be core-forced: if two were, the earlier core source would see both still-white partners, contradiction. Therefore at most one such pair is nonregular for a symmetric type, at most two for a split type. If the seed itself forces the partner, all its core neighbors are already blue. The partner can subsequently force a core vertex only in the split type, only when its neighborhood has the extra neighbor h; at most one pair can force h. Hence, for q<=3, at most 5 copies of any symmetric type are nonregular (at most 4 double-seeded plus one core-forced partner; zero unseeded), and at most 8 copies of the split type are nonregular (one unseeded + four double-seeded + two core-forced partners + one pair forcing h). These upper bounds remain valid if deletion makes a split type symmetric.

Suppose a type exceeds the indicated cap, and remove one pair Q of that type from G, producing G'. The smaller old obstruction H-Q is still of its original family (many copies remain; for old B^0 it still has at least one old edge pair), with mz reduced by one. Thus prepend l->h to its witness, giving t-1 forces on G'. By minimality of G, mz(G')=t-1. Connectivity remains because any path through Q can be replaced by a walk through an identical remaining pair.

If G' were not minimal F_{t-1}, there would be a vertex v with a (t-1)-force witness on G'-v. Here q=(c-3)/2 if v is a core vertex; q=(c-1)/2 if a remaining pair endpoint is deleted and its partner is converted to a singleton core vertex. In both cases q<=3, as follows directly by subtracting t-1 from the new order. At most two copies of Q's type were lost (Q and possibly v's pair). Thus at least six symmetric copies or nine split copies remain, respectively; the preceding bounds ensure a regular copy. Duplicate it to restore Q in G-v, producing t forces, contradiction. Therefore G' is connected and minimal F_{t-1} at order 2(t-1)-1.

By induction G' is one of A or B. Among the many disjoint copies of Q's type at least one avoids its at most two hubs. All edges avoiding hubs in those families are matching edges, and their endpoints have identical core neighborhoods, consisting exactly of the family hubs. Therefore the selected type must be symmetric, and duplicating it adds one matching edge to that family. (The hubs must lie in the extension core because distinct edge pairs have no mutual edges.) Thus G is itself a listed family, contradiction to being a counterexample.

This proves that any first counterexample has type multiplicities bounded by (7,10,7,7), regardless of t. The largest finite graph has at most 7+2(7+10+7+7)=69 vertices, but no exponential vertex-subset enumeration is needed.

## 6. Exact bounded extension lemma

The remaining finite lemma is proved by the self-contained [C++ checker](../sims/near_max_extension_agent39.cpp). It checks every connected extension shape in Section 4 with the caps above. There are 6 old A core adjacency masks after exchanging the two old twin leaves, and 24 old B masks after exchanging its common twins; both values of the old hub edge are considered. For each four-tuple of multiplicities, skip the disconnected case and the forbidden old B_3^0. Every G automatically admits t forces by the leaf plus old H witness, so test whether some one-vertex deletion admits t forces. It suffices to delete each core vertex and one representative endpoint of each nonempty symmetric pair type (both orientations of a split type), by the automorphisms exchanging identical pairs and symmetric endpoints.

The checker uses core masks and, for each pair type, four counts of copies in blue states 00,01,10,11. A deleted pair endpoint becomes a singleton core vertex with its remaining endpoint's neighborhood. A deleted core vertex is removed from the core mask and all neighborhoods. To test a (t)-force witness after deletion, the exact seed budget is m'+q, where q=(c-3)/2 for a core deletion and q=(c-1)/2 for a pair deletion. At most one unseeded pair, and only a split one, is possible by Section 5. Enumerate zero-pair location (including none), all core seed masks, all distributions of double-seeded pairs satisfying the exact seed count, and all one-seed orientations in each asymmetric type. Symmetric endpoint orientations are interchangeable. Exact seed count suffices because adding initial blue vertices never reduces closure.

Closure on these counts implements actual legal forces. A one-blue pair can force its partner iff the seed's core neighbors are all blue; perform all such forces. A fully blue pair may force a core vertex iff one endpoint has exactly one white core neighbor. A blue core vertex counts its white core neighbors and the exact number of white pair endpoints adjacent to it (sum of multiplicity times zero/one/two white adjacent endpoints). If the count is one, force that neighbor, updating the core mask or the unique pair state. Repeat until no changes. Each step is a legal original force, and at a fixed point there is none; greedy closure is exact as proved in the earlier manuscript. State counts suffice because copies in identical states are exchangeable under graph automorphisms. No heuristic or external solver is used.

The checker asserts that surviving A extensions are exactly: no type 0,1,3 pairs; h adjacent to both p,q; optional edge hg, with at least one type 2 pair when hg is absent. These are precisely B_{s+1}^e. It asserts no B extension survives. It enumerates all cases rather than assuming these assertions. Reproduction:
```sh
g++ -O3 -std=c++17 sims/near_max_extension_agent39.cpp -o /tmp/near-max
/tmp/near-max 0 0 10
/tmp/near-max 1 0 10
/tmp/near-max 1 1 10
```

| Old core | Tested graph types | Deletion tests | Seed closure tests | Minimal survivors |
|---|---:|---:|---:|---:|
| A | 33,728 | 68,921 | 2,585,798 | 15 |
| B^0 | 134,920 | 277,968 | 51,355,565 | 0 |
| B^1 | 135,104 | 278,520 | 51,363,717 | 0 |
| Total | 303,752 | 625,409 | 105,305,080 | 15 |

All assertions passed locally. This is a fixed finite lemma, not checking an increasing sequence of t. Together with the reduction, induction and sufficiency, it proves the all-t theorem. The 15 surviving bounded shapes are the eight B^1 and seven B^0 extensions with 0..7 old matching pairs (B^0 requires >=1). A separate exact witness-clause search at t=7,n=13 and t=8,n=15 found 15 and 18 classes respectively, all isomorphic to the predicted families (772 and 1,775 labeled surviving occurrences), further corroborating the theorem; the fixed-cap extension checker is the proof, not those larger-order experiments.

## Status

Candidate all-parameter theorem. Independent proof/checker review and external source/priority verification remain necessary. The general F_t classification at intermediate orders is still open; the two highest orders are now structurally solved. The theorem supplies an exact general benchmark and eliminates the most expensive explicit-completion orders for every future census.
