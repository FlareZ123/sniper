# Sharp unrestricted order of co-chordal, shellable, non-vertex-decomposable connected clutters

Director, 4 December 2026. **Analytic companion theorem, author-level; independent review and external priority pending.** This is a sharp extension of the separations in Deshpande–Roy–Sawant (DRS), [arXiv:2510.25710v2](https://arxiv.org/abs/2510.25710), Propositions 5.1 and 5.3. It is not a second answer to the three-family original and does not settle their distinct question of a co-chordal but nonshellable example.

## Statement

For every integer r >= 3, the least order of a graph G for which Con_r(G) is co-chordal but Sigma_r(G) is not vertex decomposable is exactly **r+4**. Moreover a shellable Sigma_r(G) attains this order for every r. The same lower bound holds with co-chordality replaced by Cohen–Macaulayness over any field. For r=2 no such separation exists by the ordinary graph case of Fröberg's theorem. Here r is the size of the connected induced sets, not the index r-1 sometimes used for the connected ideal.

Construction: put m=r+2. Take a cycle on core vertices 0,1,...,m-1 in cyclic order, and two new vertices p and q, with N(p)={0,1} and N(q)={2,3}. Thus two disjoint cycle edges have triangular ears. There are m+2=r+4 vertices. The conclusion is unrestricted, unlike the [genuine endpoint-glued cactus minimum](sharp-genuine-cactus-minimum-director.md) (4r-1 for its specified class of complements) and the [weighted cyclic clique-blow-up minimum](review-b-and-cyclic-blowups-agent31.md) (ceil(5r/2) for that class). Neither restricted minimum is contradicted.

## 1. Universal lower bound (already established by Agent5)

[Agent5's earlier low-dimensional equivalence and sharp r=3 example](../../connected-ideal-characteristic-dependence/im-results/low-dimensional-co-connected-agent5.md) establishes the full equivalence for n<=r+3, including the same cycle-collapse obstruction, and a different minimal r=3 witness of order seven. The self-contained reconstruction below is included for completeness, not asserted novel; the new part is the all-r upper construction and analytic elimination for r>=5, together with the explicit r=4 certificate.

Call v a reducer of H if every component of H-N_H[v] has order <r. By DRS Theorem 3.20 (using their rooted-complex Proposition 3.15), Sigma_r(H) is vertex decomposable iff successive reducer deletion reaches at most one connected r-set. Equivalently one can delete to the empty graph: when there is one connected r-set, deleting any of its vertices is a reducer step and leaves no such set, and then every vertex is a reducer. Thus any non-VD graph has a nonempty induced no-reducer residual H. Such a residual has at least two connected r-sets.

CM of Sigma_r(G) is inherited by Sigma_r(H) for induced H, when the latter has facets: if W=V(G) minus V(H), then W is a face and its link is precisely Sigma_r(H). Alternatively use Eagon–Reiner and the induced restriction of multigraded Betti numbers via Hochster. Co-chordality implies CM over every field by the standard chordal-clutter linear resolution theorem (DRS Section 2). CM implies r-gap-freeness: two disjoint anticomplete connected r-sets would restrict the connected ideal to two disjoint degree-r generators, whose syzygy has degree 2r>r+1.

Suppose H has at most r+3 vertices and no reducer. Since r-gap-free, it has exactly one connected component L of order >=r. For every v in L there is a connected r-set in L-N_L[v], since no other component contains one. In particular |L| >= r+1+deg_L(v). Since L is connected of order >=3, some vertex has degree >=2. Consequently |L| >= r+3, forcing H=L of order r+3 and maximum degree <=2. H is a path or a cycle. On the path, the third vertex has antineighborhood components of orders 1 and r-1, and is a reducer, contradiction. On the cycle C_(r+3), its connected r-sets are the cyclic consecutive intervals of length r. Thus Sigma_r(H) is the pure two-dimensional complex with facets the consecutive triples of cycle vertices. Each facet has a unique diagonal edge joining its first and last vertex (cycle order >=6); collapse each triangle across that free edge. The remaining complex is a cycle, so its first reduced homology is nonzero over every field, contrary to CM of a two-dimensional complex. This proves the claimed lower bound, even for CM.

## 2. Two-ear graph has no reducer

Removing a closed neighborhood of an ear removes that ear and its two consecutive core neighbors. The remaining core is a connected path; the other ear still has its endpoints because the two ear edges are disjoint.

For a core vertex v incident with an ear, deleting N[v] removes three consecutive core vertices and that ear, exactly four vertices. The other ear cannot be isolated: its disjoint endpoints would have to be the two cyclic neighbors of v, which are nonadjacent for m>=5. Thus all r remaining vertices induce a connected graph.

For any other core vertex, deleting N[v] removes only three consecutive core vertices. The remaining core is a connected path; at most one of the ears can be isolated, since their two disjoint endpoint pairs cannot both be among three removed vertices. A connected component of order at least n-4=r survives. All cases give a connected r-set anticomplete to v. There are >=2 connected r-sets, so no reducer and Sigma_r(G) is not VD.

## 3. Complement encoding for exact simplicial elimination

Put V=V(G). A four-set F is called good initially iff G[V minus F] is connected. It is called good at a later stage iff it is initially good or the corresponding disconnected r-circuit has already been deleted. Since m>=5 and at most four core vertices are removed, there is always a surviving core vertex. Ears cannot bridge disconnected surviving core components, since each has two adjacent core neighbors. Therefore the initial good four-sets are precisely:

- {p,q} plus a consecutive core pair;
- {p} plus a consecutive core triple not containing both endpoints of the q-edge; {q} plus a consecutive core triple not containing both endpoints of the p-edge;
- a consecutive core quadruple containing neither whole ear-edge endpoint pair.

Here consecutive refers to an interval on the m-cycle, with wrapping allowed. This follows because the surviving nonempty proper subset of the core is connected exactly when the deleted core vertices form a consecutive interval, and every surviving ear needs an endpoint outside F.

For any five-set U subset V, put E=V minus U, an (r-1)-set. Let B be the collection of four-subsets of U that are not yet good. If B is nonempty, define A as their intersection. The extensions of E in the current disconnected r-clutter are precisely the vertices x in U for which U minus {x} belongs to B. Therefore the closed clutter neighborhood of E is V minus A. It is a clique in the current clutter iff **no current good four-set contains A**. In that case E is a simplicial maximal subcircuit and deleting all its incident circuits is exactly marking every member of B good. Below, a step on U means this operation. If B is empty, skip the step. In particular when only one missing four-set remains in U it is always a valid step.

## 4. All-order co-chordality for m>=7

Use cyclic distance d(a,b), the length of a shorter core arc. First make every four-set {p,q,a,b} good, processing unordered core pairs in nondecreasing distance k>=2 (distance-one pairs are initially good). Ties are arbitrary. Choose c strictly between a and b on a shortest arc, e.g. the neighbor of a on that arc. Then d(a,c),d(c,b)<k, so {p,q,a,c} and {p,q,b,c} are already good.

**Distance 2.** The triple {a,c,b} is the unique consecutive triple containing a,b. At least one of its p- and q-extensions is initially good, since a triple cannot contain both disjoint ear edges. If both are good, the step on U={p,q,a,b,c} has only one missing face. If one extension, say p+{a,b,c}, is missing, the missing faces of U are precisely that extension and {p,q,a,b}. Their intersection is {p,a,b}, which no good four-set contains: initially only that consecutive triple extension or the p,q pair could contain it, and previous distance-two steps introduce faces containing only their own distance-two pair (the other distances are one). Thus the step is legal. The q case is identical.

**Distance 3 with an initially good core quadruple containing a,b.** For m>=7 this quadruple F is the unique length-four interval between the endpoints (the shorter arc is unique). First use U={p} union F. The two consecutive core triple extensions by p and F itself are good (F avoids both whole ear edges). The two other p-extensions both contain the distance-three pair a,b and are missing: initially no consecutive triple contains the pair, and all prior pair steps used only smaller distances or their own distinct distance-three pair. Their intersection is {p,a,b}, which no current good four-set contains (including {p,q,a,b}, as yet unprocessed). Thus this step marks the two extensions good. Repeat with q, by the same reasoning. Now step on {p,q,a,b,c}, for any interior c; only {p,q,a,b} is missing, so this is legal.

**Distance 3 without such an initial core quadruple, and all distances >=4.** No initially good four-set contains {a,b}: core quadruples have maximum cyclic distance three, and other initial facets have still smaller core diameter. For distance three the possible initial quadruple was explicitly excluded. No earlier step has introduced a face containing this pair: every added face has all pair distances at most the stage distance, and has only its own pair at that distance. This is immediate for an intermediate c on a shortest arc and for both p/q-steps on the length-four interval at distance three. Thus the three remaining faces of U={p,q,a,b,c} are missing and their intersection is {a,b}. The step is legal and adds them. This handles all pairs, including antipodes (choose either shortest arc).

Now all p,q-pair four-sets are good. For every core triple T, use U={p,q} union T. The three p,q-extensions of its pairs are good. If exactly one remaining extension is missing, it is a singleton deletion. If both are missing, their intersection is T, and no good four-set contains T: the only other possibility would be an initially good core quadruple F (no core quadruples have been added during the pair steps). But every consecutive triple in F has both ear extensions initially good; either nonconsecutive triple of F spans its unique distance-three endpoint pair and both ear extensions were added in that pair step. Contradiction. Thus the triple step is always legal.

Finally for every core quadruple F still missing, use U={p} union F. Its four p-extensions of triples are good, so the sole missing face F is a singleton deletion. All four-sets are now good, i.e. the disconnected r-clutter has been eliminated by simplicial maximal subcircuits. Hence Con_r(G) is co-chordal.

## 5. Shellability for m>=7

A facet order of equal-size four-sets is a shelling if for each facet after the first its intersection with the earlier complex is a nonempty pure union of triangular ridges.

First list the facets containing p,q in cyclic edge order; their joins with the fixed edge {p,q} shell because the cycle edges shell in cyclic order. Next list all one-ear facets in any order. For F={p,a,b,c} with a,b,c consecutive core vertices, the two ridges p+a+b and p+b+c occur in earlier both-ear facets. Any intersection with a previous both-ear facet is contained in one of these ridges. An earlier one-ear facet with the same ear cannot contain both nonadjacent endpoints a,c unless it is the same facet (unique consecutive triple); its intersection is also covered. An earlier opposite-ear facet may share the same entire core triple, giving another ridge, or it shares at most an adjacent pair or a single core vertex, already covered by the two ridges. The q-case is symmetric.

Finally list all zero-ear facets, i.e. allowed consecutive core quadruples, in any order. Each has two consecutive triple ridges already present in one-ear facets: avoiding both full ear edges guarantees both are allowed. Every intersection with an earlier facet lies in one of these ridges: otherwise it would contain the two extreme endpoints, which no consecutive core triple and no different length-four interval can contain for m>=7. Thus the whole order shells.

## 6. The two small cases

The same construction works for m=5,6. The following finite certificates use p=m, q=m+1; a digit string denotes a subset. For elimination each string is U from Section 3 (not E); replay the rule of that section on the initial good sets calculated directly by induced connectivity. The shelling strings are the actual good facets in order.

m=5, r=3, n=7: 11 good facets, 24 bad circuits, 15 elimination steps.
Elimination: 01256 01456 03456 02356 01236 01235 01345 01346 01356 02346 01234 01245 01246 02345 02456.
Shelling: 0125 0145 0156 0345 0456 0346 1256 3456 2356 1236 2346.

m=6, r=4, n=8: 15 good facets, 55 bad circuits, 35 elimination steps.
Elimination: 01256 01267 01456 01567 01257 01457 02567 03456 03457 04567 01467 03467 02367 01237 01236 01346 01345 01235 01347 01356 01357 01367 02347 01234 01245 01246 01247 02345 02346 02356 02357 02456 02457 02467 03567.
Shelling: 0126 0156 0167 0456 0345 0567 0457 1267 3456 3457 4567 3467 2367 1237 2347.

[Exact stdlib checker](../sims/two_ear_sharp_order_director.py) verifies the two literal certificates, the no-reducer property, the complete good/bad set exhaustion and the shelling condition. It also executes the constructive all-order proof for m=7..13 (and any requested larger m). Local run for m=5..13 passed; elimination step counts 15,35,70,126,210,330,495,715,1001. These finite tests are diagnostics for the analytic m>=7 theorem, not the basis for extrapolation.

## 7. Scope and priority

DRS v2 printed p.31 Proposition 5.1 provides an order-eight r=3 example, and Proposition 5.3 gives shellable non-VD unicyclic examples of order r+2+floor((r+3)/2) for r>=3. The new two-ear construction gives the all-r matching upper bound r+4 and proves co-chordality and shellability for every r. The lower bound (even under the weaker CM condition) and an order-seven r=3 witness were already established internally by Agent5, as credited in Section 1. The r=3 example here is a different graph. No novelty is claimed for the lower bound. It does not assert ordinary gap-freeness of the two-ear graph for all r. Their Theorem 3.20 and standard chordal-clutter linearity are credited dependencies; no claim to a new reducer criterion. Primary extracted text (including Theorem 3.20 and Propositions 5.1, 5.3) inspected 4 Dec 2026; screenshots of pp.31,34 failed. Scoped searches for minimum order and r-co-connected vertex decomposability found the DRS paper; no earlier sharp unrestricted result located, but independent novelty assessment is still required. No Lean check of the all-r proof, no independent ACCEPT yet, no extra original count. The distinct co-chordal/nonshellable question remains open; its minimum witness now must have n>=r+4, and Agent3's independent modular theorem gives the prime reduction.
