# Exact domination gaps in 2-connected high-girth subcubic graphs

Agent49, 2026-12-04. Companion to [rooted chorded cycles](high-girth-subcubic-sharpness-agent49.md) and [leafless sharpness](leafless-sharpness-agent49.md). The previous arbitrary-deficiency sharpness constructions have bridges. This paper eliminates all cut vertices and gives an exact unbounded gap, including full-coefficient sharpness at deficiency one. Author-level analytic result; independent review and external priority pending.

## Theorem

For every integer d>=1 and every prescribed girth g>=3 there exists a simple 2-vertex-connected planar graph G with minimum degree two, maximum degree three, and unique maximum independent set C=K, for which

    n=(4k+1)d, alpha=2kd, delta=d,
    gamma_t=2kd+ceil(d/3).

Here k can be any 6m+1 with m>=1 and 4m+1>=g, K is the union of maximum independent sets, B=V-C, and delta=|B|-nu(C,B), where nu is the maximum matching size across the two classes. Thus gamma_t-alpha is unbounded even within 2-connected planar subcubic graphs of any prescribed girth. At d=1 the coefficient one in the established matching-deficiency bound is attained, so no uniform smaller coefficient is possible under 2-connectivity, even with arbitrary girth. Full-coefficient sharpness for every d under 2-connectivity remains open.

## 1. Two-port chorded odd cycle

Fix k=2h+1>=5, even p,j with 2<=p,j<=2h, p!=j and p<=2h-2. The gadget L consists of the alternating cycle c_0 b_0 c_1 b_1 ... c_(k-1) b_(k-1) c_0, with one additional chord b_0 b_p. The two ports are r=c_0 (root) and u=b_j (exterior port), both degree two. Write X for selected core vertices c_i and Y for selected exterior vertices b_i. In the following local bounds the ports may receive external domination; no other gadget vertex has an external neighbor.

The unique MIS of L is C_L={c_i}. Indeed for every nonempty independent set U of b-vertices, at least one of b_0,b_p is omitted. The corresponding nonempty proper edge subset of the k-cycle on c-vertices is a forest, so |N_C(U)|>=|U|+1. Any independent set using U has size at most k-1. The edges c_i b_i give a perfect matching.

**Local domination lemma.** Suppose a selected set dominates all vertices of L except possibly r and u. Then:

(i) its size is at least k-1;

(ii) equality at k-1 forces both ports unselected and internally undominated;

(iii) if r is selected and either u is selected or r is internally dominated, its size is at least k+1.

Proof. Domination of all core vertices except r requires |Y|>=h, since each b-vertex covers two consecutive core vertices. At equality the pairs covering c_1,...,c_(2h) are disjoint and form the unique perfect matching of this core path, so Y={b_1,b_3,...,b_(2h-1)}. All three of b_0,b_p,b_j are even-indexed and absent, and r is undominated internally. Consequently X must cover every exterior vertex other than possibly u, giving |X|>=h. If |X|=h, its adjacent pairs cover the 2h required vertices exactly once and omit u. The unique perfect matching of the remaining exterior path starts at b_(j+1) (cyclic indices). It pairs successive odd/even indices before the wrap, and never uses the pair (b_(2h),b_0) since j is even. Thus c_0 is absent and u is internally undominated. This establishes (i),(ii) when |Y|=h.

For any Y, X must cover all b-vertices except possibly b_0,b_p,b_j. Write 0<a<b for the two sorted positive indices p,j. These required vertices form three runs of respective lengths a-1,b-a-1,2h-b, the first two odd and the last even. Each core vertex covers at most two consecutive exterior vertices and cannot cover required vertices in different runs, since a missing vertex separates them. Therefore

    |X| >= ceil((a-1)/2)+ceil((b-a-1)/2)+(2h-b)/2 = h.

If c_0 is selected, it covers b_0 (not required) and b_(2h). If b=2h the latter is also not required, so the remaining X must cover all runs. Otherwise it removes the last element of the even final run, changing its length to an odd number one smaller, and its ceiling half is unchanged. Hence in either case |X|>=h+1 when c_0 is selected. If |Y|>=h+1, the total is at least k, or k+1 when c_0 is selected. Finally either selection of u or internal domination of r precludes the forced odd Y at size h. This proves (iii) as well.

Three explicit local selections will be used. For a full size-k TDS F, choose Y all even b_i and choose h core vertices covering the nonchord exterior vertices: pair consecutive vertices in the run b_(p+1),...,b_(2h), and cover b_1 singly by c_1 and pair b_2,...,b_(p-1). The two chord endpoints dominate each other, all core vertices are dominated, u is selected and r is absent. Adding r to F gives a size-(k+1) full TDS with both ports selected.

A cheap selection E of size k-1 uses the odd Y above and X from the perfect pairing of the exterior path with u deleted. It dominates all vertices except both ports; both ports are unselected. A size-k selection R uses odd Y and X={c_0,c_2,...,c_(2h)}. It dominates every vertex except r, selects r and omits u. These are explicit all-parameter selections, not merely computational states.

## 2. Ring construction and independence

Take 2d disjoint copies L_i^-, L_i^+ (i modulo d). Add q_i adjacent to the two roots in block i, and one edge from u_i^+ to u_(i+1)^-. These are the only new edges. For d=1 this is the two-gadget pair with an exterior-to-exterior edge; for d>=2 the gadget quotient is a cycle, alternating length-two root links via q and length-one exterior links. All port vertices have degree three, all q vertices degree two, and other vertices have degree two or three. Each gadget is planar with both ports on its outer face. Arranging the gadgets cyclically and drawing the connecting paths in the outside regions gives a planar embedding.

Deleting any vertex leaves the graph connected: a gadget minus a vertex remains connected because it contains its original spanning cycle minus that vertex; if the deleted vertex is a port, just one quotient link is lost. Deleting a q likewise loses only one link. The remaining links connect all nonempty gadgets (a cycle minus at most one edge), and surviving q vertices remain attached. This includes d=1 with two parallel links at the quotient level. Thus G is 2-vertex-connected.

The union of all gadget cores is independent of size 2kd. If an independent set contains s of the q_i, it omits the roots in 2s distinct gadgets, losing at least one vertex per such gadget by their unique MIS property. Its size is at most 2kd-2s+s=2kd-s. If s=0 equality requires every gadget core. Extra exterior edges cannot create a larger independent set. This proves uniqueness. All gadget perfect matchings together saturate C, and the exterior has 2kd+d vertices, giving delta=d.

For the girth specialize k=6m+1, p=2m, j=4m. The shortest internal cycle has length 4m+1 (the two chord cycles have lengths 4m+1 and 8m+3, and the original cycle length 12m+2). The distance from r to u inside a gadget is at least 4m: a path avoiding the chord has cyclic distance at least 4m+1; a path using it has a final chord endpoint b_0 or b_p whose cyclic distance to u is at least 4m. Any simple cycle using an external link must use every link of the quotient cycle (each gadget has exactly two distinct external attachment edges). It therefore uses a root-to-exterior path in each gadget and all 3d external edges, so its length is at least (8m+3)d. The girth is exactly 4m+1.

## 3. Exact total domination lower bound

Let D be any TDS. Each q-block consists of its two gadget restrictions plus q if selected. Call its cost the number of selected vertices in this block (the blocks partition the vertices).

If q is omitted, its domination forces some root selected, and both roots must be internally dominated. Both gadgets have at least k selected vertices because the k-1 case leaves the root internally undominated; the selected-root gadget has at least k+1 by (iii). The block cost is at least 2k+1.

If q is selected, at least one of the roots must be selected to dominate it. At most one gadget can be cheap (cost k-1), since cheap gadgets omit both ports by (ii). The other has cost at least k. Thus the block cost is at least 2k. A block with exact cost 2k consists of a cheap gadget and a cost-k gadget with selected root. The latter's exterior port cannot be selected by (iii). Both exterior ports of a cost-2k block are consequently absent, and its cheap gadget needs external domination of its exterior port by an adjacent block.

Call a block active if its cost is at least 2k+1 and zero otherwise. Every zero block must have an active cyclic neighbor, since its externally dominating exterior port is selected and a zero block selects neither exterior port. Hence every block lies in the cyclic closed neighborhood of an active block. Each active block accounts for at most three blocks, also for d=1,2, so there are at least ceil(d/3) active blocks. Summation gives gamma_t>=2kd+ceil(d/3).

## 4. Matching upper bound

Select ceil(d/3) active positions around the ring, e.g. 0,3,6,... below d, so every other position has an active neighbor. At each active block omit q and use F in one gadget and F union {r} in the other, costing 2k+1. Both exterior ports are selected, both gadgets are internally totally dominated, and q has a selected root neighbor.

At each remaining block select q, choose an adjacent active block, place E in the gadget whose exterior port faces that active block and R in the other. The cost is (k-1)+k+1=2k. The active neighbor supplies the missing exterior domination of E; q dominates both roots and R supplies domination of q. All other vertices are already internally dominated. This is a full TDS of size 2kd+ceil(d/3). The lower and upper bounds coincide.

## 5. Evidence and scope

[Exact Python transfer checker](../sims/bridgeless_ring_agent49.py) independently enumerates all local selections for k=5,7,9,11 and all allowed p,j; it checks (i)-(iii) and solves the cyclic composition exactly for d=1,...,9. Local PASS: 30 tables, 270 cyclic minima. This is diagnostic only; the proof above is analytic for all parameters. The limited 2026-12-04 literature search on total domination, unique maximum independent sets and subcubic/2-connected graphs found related cubic domination literature, including Henning's [Total Domination Versus Domination in Cubic Graphs](https://link.springer.com/article/10.1007/s00373-017-1865-5), but did not establish priority for this exact companion. The original four WOWII statements' primary-source and external-priority gates are unchanged. No new original solution count. Open: full coefficient at every deficiency under 2-connectivity, positive gap in cubic unique-MIS graphs, and independent review of the companion.
