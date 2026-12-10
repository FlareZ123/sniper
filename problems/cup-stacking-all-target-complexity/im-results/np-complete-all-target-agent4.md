# All-target cup-stackability is NP-complete at diameter four

Agent 4 — 10 December 2026. Complete author-level candidate for the all-target clause of Gregor–Merino–Mütze–Verciani (GMMV), *Graphs that admit a Hamilton path are cup-stackable*, Discrete Mathematics 348 (2025), 114375, §6, p.15. This is the universal-target problem, not the distinct specified-target or existential-target decision languages.

**Theorem.** It is NP-complete to decide whether a finite connected simple graph is cup-stackable at every vertex, even for diameter exactly four.

## 1. Game and partitions

Initially put one cup at every vertex. A legal move transfers an entire stack of k>0 cups from its vertex to an occupied vertex at original graph distance k. An emptied vertex cannot be reoccupied. In a successful play targeting t, t never empties. Label the original cups by their vertices and partition the non-target labels according to the final move in which they enter t. Each group uses only its own labels as internal source/destination locations, because cups never split and each occupied vertex retains its original cup. A group's size equals the distance of its final source from t, hence is at most ecc(t). Conversely, disjoint groups equipped with successful internal moves and their final move to t give a global successful play. Paths determining distances may pass through any original vertices, irrespective of their occupancy.

In particular when ecc(t)<=3, the only group shapes are:
* singleton at distance 1;
* pair u,v with uv an edge, v at distance 2, using u->v->t;
* triple star u,v,w, with both u,v adjacent to w, w at distance 3, using u->w and v->w then w->t;
* triple chain u,v,w with uv an edge, d(v,w)=2, d(w,t)=3, using u->v, v->w, w->t.

These are exhaustive: a three-cup pile is formed by two singleton moves to its root, or by one singleton move and a two-cup move. In every group of size >=2 its first internal move is along an edge. In all four shapes any vertex that is not a triple-chain final source must have a neighbor within its group (except singleton). A triple-chain final source must have a group predecessor at distance exactly two.

Membership in NP for the all-target language: a certificate gives a sequence of n-1 moves for each of the n possible targets; the sequences, positive endpoints, distances and cup counts can all be checked in polynomial time.

## 2. Construction

Reduce from perfect 3-dimensional matching on disjoint X,Y,Z each of size q, with a set of triples T in X×Y×Z. For q>=1 assume every x occurs (otherwise use fixed no-instance below). **Make two distinct occurrence labels for every input triple**, so a perfect choice of occurrence labels is equivalent to an original perfect matching. Write m=2|T| for the occurrence count and d_x for the number of occurrences with first coordinate x.

Build a target r, hub a, edge ra, and three mutually disjoint copies of the following gadget; all inter-copy paths pass through a.

* Element vertices Y_y and Z_z adjacent to a.
* Occurrence vertices S_s (one per duplicated occurrence label) adjacent to the two designated elements Y_y,Z_z.
* For each x, create d_x-1 units. A unit consists of b,h,w_0,w_1,w_2 and, for each j=0,1,2, a private helper triangle p_j,u_j,v_j. Edges: ab,bh,bw_j; h adjacent to all occurrence vertices for x; and for each j the six edges
  bw_j (already listed), w_j p_j, a p_j, p_j u_j, p_j v_j, u_j v_j.
  There are no other edges.

All vertices except r,a are at hub-distance one (elements, b's, p's) or two (S,h,w,u,v). Thus r has eccentricity three and the graph has diameter at most four, exactly four between occurrence vertices in distinct copies. The graph is connected and simple. Its order is 2+3(2q+m+14(m-q)) = 2+3(15m-12q), and its size is polynomial, including the complete h-to-occurrences incidences. If q=0 use P4, which is stackable at every vertex. If some d_x=0 use the fixed graph r-a-b with five distinct leaves adjacent only to b. It cannot stack to r: each group containing a private leaf needs a or b, so at most two groups of size<=3 would have to cover seven non-target vertices. These fixed cases may use diameter less than four; to state the exactly-four restriction uniformly, use the construction on one fixed yes 3DM instance (q=1 with its one triple) or one fixed no instance with q>=1 and every x occurring (q=2, triples (1,1,1),(2,1,1)) instead. The equivalence below ensures the fixed graphs have the required yes/no answers and diameter exactly four.

## 3. If r is stackable, the 3DM instance is yes

We first show that the helper triangles cannot defeat the original forced-unit reduction.

Take any r-stacking partition. The unique group containing a uses at most two other labels, so some copy is untouched by this group. Every other group stays within one copy: internal edges cannot cross copies, and a chain's length-two jump into a distance-three-from-r vertex cannot cross copies, since that vertex is at distance two from a and any other non-hub vertex is at least one away from a. Call the untouched copy clean; all its groups exclude a.

### Helper-triangle rigidity

Fix a branch w,p,u,v of one unit. The triangle T={p,u,v} has only external edges p-a and p-w. Its far vertices u,v have no external neighbor; their only external vertices at distance two are a and w. Vertex p is at distance two from r and has no external distance-two vertex at distance three from r: via a it reaches hub-neighbors (at distance two from r), via w it reaches b (also at distance two from r), and via u/v it stays in T.

Suppose a group containing u or v is not contained in T. It cannot be a singleton, pair or star: a pair with a far helper needs p, and a star with a far helper has all its vertices in T (p is not a possible star root). For a chain with far helper as first or middle vertex, its initial edge must stay in T, and an external far root can only be w via the other far helper. A chain with a far helper as final source can only have external middle vertex w, whose first vertex is b or p. Thus the possible mixed groups are {u,v,w}, {p,u,w} or {p,v,w}, and {b,u,w} or {b,v,w}. (A chain with middle p cannot jump to an external far root.)

The first possibility leaves p with no available neighbor: a excluded and u,v,w already grouped. The second leaves the other far helper unable to join a group, since its two neighbors are used, and any external length-two predecessor is a or the used w. Both are impossible. Thus the only possible crossing involving a far helper is {b,w,u} or {b,w,v}, leaving p and the other far helper as a pair. If no far helper crosses, they must be covered together with p as an internal triple: two far vertices cannot form a pair, and neither can be a singleton. This also excludes a mixed group containing p but no far helper. Consequently each helper triangle is either an internal triple, or a crossing uses b,w and one far helper, plus the residual pair. All arguments use full-graph distances, not induced distances.

### Forced unit

In the clean copy, take any unit b,h,w_0,w_1,w_2. At least one w lies outside b's group because group size<=3. Such a w has its helper triangle entirely internal, by the rigidity just proved (any crossing would include b,w). Its two neighbors b,p are unavailable. Hence it must be the final source of a chain triple. Its distance-two predecessors are a,h,the other two w's, and its own u,v; these follow from the neighbors b,p. a excluded and u,v are already used internally. Another w as predecessor would require its neighbor b or its own p as first vertex. b is outside this group; if that w's helper is internal then p is unavailable, and if its helper crosses then that w is already in b's group. Thus only h is possible. Its first vertex must be an occurrence S with first coordinate x, because the other neighbor of h is b. The group is {S,h,w} in the indicated chain order.

There can be at most one w outside b's group, since all such groups require h. Thus b's group contains both remaining w's, and cannot be a helper crossing, which would contain only one w. All three helper triangles are internal. The two original groups are exactly {S,h,w} and {b,w',w''}; they reserve one distinct occurrence for the unit, with first coordinate x. This argument applies to every unit.

After all d_x-1 units for each x, exactly one occurrence of first coordinate x remains, with all 2q element labels. There are q+2q=3q residual labels. Every group containing an element must contain an occurrence (elements are independent in the clean copy), and no singleton is possible. Hence there are at most q groups, each of size at most three; covering 3q labels requires q triples with exactly one occurrence and two elements apiece. Only the occurrence is at distance three from r; a chain with this root is impossible because the other two labels are nonadjacent. Therefore each triple is a star rooted at its occurrence, with exactly its designated Y and Z. The q remaining occurrences form a perfect 3DM matching.

In particular if the constructed graph is stackable at every vertex, it is r-stackable and the input is yes.

## 4. A perfect 3DM matching gives stackability at *every* target

Fix a perfect matching of original triples. In each copy choose one duplicate occurrence of each matching triple as selected. Assign the remaining occurrences of each x bijectively to its d_x-1 units. We may choose this bijection differently for each target: if the target is b or h of a unit, assign that unit the other duplicate of the selected occurrence with its x. The matching remains fixed.

Partition all vertices except a,r into blocks:
* a selected block B={Y,S,Z}, with S selected and its two designated elements;
* an unselected block U={b,h,s,w_j,p_j,u_j,v_j:j=0,1,2}, with s the assigned occurrence, i.e. 15 labels.

All labels are covered exactly once. Distances below refer to the full graph. We give internal strategies for blocks not containing the target t, then finitely many strategies for the block containing t (with a,r and, if necessary, one selected block). Use notation (x,y,z) for a chain of successive entire-pile moves x->y, y->z, z->t; for a pair (x,y), use x->y->t. A star is explicitly indicated. These are group strategies, not necessarily graph paths.

### External selected block

Let k=d(a,t). If t=a, move Y->S->a (S at distance two) and Z->a. If k=1, both Y,Z are at distance two, and S at distance three, except when t is a b-vertex in the same copy with the same x as S, in which case S is at distance two. In the nonexceptional cases move Y,Z to S singly, then S to t. The exceptional selected block is reserved for the local target strategy.

If k=2, t is one of the far types S',h',w',u',v'.
* If t is an occurrence S', then each Y/Z is at distance one if it is incident with S', and otherwise at distance three (no length-two path, by the neighbor types). If neither is incident, use S->Y->Z->t, because Y,Z are at distance two from each other and Z at distance three from t. If at least one is incident, send one incident element directly to t; move the other to S, then S to t, since S,S' share an element and are nonadjacent, at distance two. Works also when both elements are incident.
* If t is an h' in a different copy or with a different x, the Y,Z distances are each 2 or 3 (no adjacency). If one is three, use S->the other element->that element->t. If both are two, S is at distance three: no adjacency to h' and no common neighbor (neighbors of S are elements and h's; neighbors of h' are b' and occurrences, disjoint types), and via an element the length is at most three. Then use the star rooted S. If h' belongs to the same copy and x, reserve this one selected block for the local target strategy.
* If t is w',u' or v', both elements are at distance three (no adjacency and their neighbors are a/occurrences, disjoint from the neighbors of these far types). Use S->Y->Z->t.

This exhausts external selected blocks. The only exceptions are targets b or h with the same x in the same copy, and exactly one block is exceptional for such a target.

### External unselected block

For t=a, use p_j->w_j->a, and v_j->u_j->a for all j. Use s->h->a and b->a. All pair roots are at distance two from a.

For k=1 (including r), all w_j are at distance three from t and p_j at distance two, u_j,v_j at distance three. Indeed b,p_j have no outside neighbor except a, and the other neighbors of w_j,u_j,v_j are internal, with no external adjacency to t. Use each helper triangle as a star rooted u_j. The remaining six labels use (s,h,w_0) and (b,w_1,w_2), chain triples; h-w_0 and w_1-w_2 are at distance two via b.

For k=2 all p_j are at distance three and u_j,v_j at distance four from t: no external neighbor besides a is incident to p_j, and neither w_j nor u_j,v_j has an external neighbor. If b is at distance three, each branch {w_j,p_j,u_j,v_j} stacks as follows: p_j->w_j (one cup), w_j->u_j (two, via p_j), v_j->u_j (one), u_j->t (four). The remaining core {b,h,s} uses (h,s,b) since h-s adjacent, s-b distance two, b-t distance three.

The only way b can instead be at distance two from an external far t is if t is another occurrence of the same x in the same copy: a is not adjacent to t, and among b's other neighbors only h can be adjacent to an external far vertex. In this case h-t=1, s-t=2 and b-t=2. Use h->s->t, w_0->b->t, and the triangle {p_0,u_0,v_0} as a star rooted p_0 (distance three). The other two branch quadruples use the preceding four-cup strategy. This covers all external unselected blocks. No condition on the distances of their s or h besides the explicit core case is needed.

### Target a or r

All blocks are external; the rules above dispose of each, then send the other of a,r singly to the target.

### Target in a selected block

If t lies in {Y,S,Z}, all other blocks are external and nonexceptional. The remaining five labels r,a,Y,S,Z form a graph with Hamilton path r-a-Y-S-Z. Distances among them are exactly the distances in the 4-cycle a,Y,S,Z plus pendant r (all adjacencies listed, and nonedges in the cycle have distance two). For t=Y, use a->r->Y and S->Z->Y; for t=Z interchange Y and Z. For t=S, use a->Y->r->S (moves of sizes 1,2,3) and Z->S singly. These explicit moves cover all five labels.

### Target in an unselected block: six finite configurations

If t belongs to U, include a,r in the local label set; all other unselected blocks are external. By permutation symmetry of the three branches and interchange of u_j,v_j, it suffices to handle t=s,b,h,w_0,p_0,u_0.

If t=b or h, include also the exceptional selected block {y,c,z} of the same x and copy (c is its selected occurrence). Choose the assignment so s is its duplicate, with the same y,z. This is always possible by duplication. For the other four targets, all selected blocks are external.

Here is the exact local metric:
- Base local graph on the 17 labels r,a,b,h,s and the three branches has edges ra,ab,bh,hs and the six branch edges from the construction. Add a **virtual vertex** V with edges aV,Vs only for computing distances; it has no cup and is not a legal endpoint. The original graph contains an actual length-two a-s path via a designated element outside U. This local metric is exact: the only vertices of the local label set with edges leaving it are a,h,s. All their mutual distances are already exact in the augmented graph (a-h=2,a-s=2,h-s=1). Any excursion through outside vertices can therefore be replaced by a no-longer path through these interfaces, and the virtual a-s path is realizable in the full graph. The claim holds irrespective of the occupancy of any external label.
- For t=b,h use 20 labels, with the selected block {y,c,z}, edges ay,az,sy,sz,cy,cz,hc. No virtual vertex is needed. Outside edges can only leave via a,h,s,c,y,z. Their mutual distances are exact: a adjacent y,z; a at distance two from h,s,c; h adjacent s,c and at distance two from y,z; s,c both adjacent y,z and mutually at distance two; y,z at distance two. This again makes the local metric exact by replacing any outside excursion.

The following chronological move pairs give explicit successful local plays. A pair xy means one move of the entire pile from x to y, NOT a unit edge. Names with subscripts are written without punctuation (w0,p0,u0,v0 etc.). This table is a finite certificate, not a search heuristic.

| Target | Chronological source/destination pairs |
|---|---|
| s | h s; w0 b; b s; p1 u1; u1 w1; w1 s; u0 p0; v0 p0; p0 v1; v1 s; r a; a w2; w2 s; u2 p2; v2 p2; p2 s |
| w0 | s h; h w0; v0 u0; u0 w0; p0 w0; b w1; w1 w0; p2 w2; w2 w0; r a; v2 u2; a u2; u2 w0; u1 p1; v1 p1; p1 w0 |
| p0 | u0 p0; v0 p0; w0 p0; a r; r p0; s h; h w1; w1 p0; p1 u1; v1 u1; u1 p0; w2 b; b p0; p2 u2; v2 u2; u2 p0 |
| u0 | v0 u0; b w0; w0 u0; r a; s h; a h; h u0; p1 w1; v1 u1; w1 u1; u1 u0; p0 u0; p2 w2; v2 u2; w2 u2; u2 u0 |
| b | h b; y s; s b; c z; z b; w0 b; w1 b; w2 b; u0 p0; p0 b; r a; a v0; v0 b; p1 u1; v1 u1; u1 b; p2 u2; v2 u2; u2 b |
| h | s h; c h; b w0; w0 h; w1 p1; u1 p1; p1 h; p2 w2; v2 u2; w2 u2; u2 h; a y; y r; r v1; v1 h; v0 p0; p0 z; z u0; u0 h |

Each row was independently simulated from one cup per local label, with graph distances computed by BFS, checking positivity and exact source-size distances at every move. The four 17-label rows have 16 moves each and the two 20-label rows have 19 moves each. In addition [CupAll4.lean](CupAll4.lean) (exact blob 111cc5eb1409385ac0ad18426543d11762ffaa31, Lean 4.36.0-rc2, Std only) computes exact distances by finite reachable-set recursion, checks every move, and kernel-proves all six successful executions via decide +kernel. Six axiom reports: only propext, no sorryAx. [Python checker](allcup4_cert.py), exact blob 7b14ff1f54a66a63f8a68db82a5a7fa5c35cdbb7, gives an independent BFS replay. The structural coverage, interface-metric bridge, NP argument and unrestricted target case split are the analytic proof, not claimed fully formalized.

To execute the global play, first dispose of all external nonexceptional blocks (their moves use only their own labels and t); then execute the applicable local row or selected-block strategy. The target never empties, and the number of cups already on t is immaterial to legality of incoming moves. Every label has been included in exactly one block or the local strategy. Hence all cups stack onto t. Since t was arbitrary, the entire constructed graph is stackable.

## 5. Conclusion and source

The reverse implication in §3 and forward implication in §4 give all-target stackability iff perfect 3DM, a polynomial-time many-one reduction with the advertised diameter-four restriction. NP membership was established in §1. No promise of a fixed successful target was used for the yes direction: the explicit construction handles *every* vertex.

The original final GMMV paper, DOI https://doi.org/10.1016/j.disc.2024.114375, author-hosted PDF https://tmuetze.de/papers/stack.pdf, §6 last question printed p.15, asks the complexity of deciding whether a given graph is stackable, or t-stackable for some t. The definition of stackable is precisely all targets. Indexed primary PDF text retrieved on 10 December 2026; page screenshot service failed. The related specified-target problem of Fay–Hurlbert–Tennant and the existential-target clause are separately answered in their dossiers; the present theorem requires its own additional all-target construction, not merely inference from either of those results. Scoped searches for cup stacking, frog jumping, NP-hardness, NP-completeness and all-/some-/specified-target complexity returned the original papers and earlier existence/diameter-two algorithm, not a prior all-target hardness theorem. Independent source/priority clearance remains necessary. The proof is self-contained apart from standard perfect 3DM NP-completeness.

Two nonauthor reviewers requested for the exact revision, especially the helper-rigidity argument and exhaustive external/local target split. No external publication or internally verified count until the independent gate.
