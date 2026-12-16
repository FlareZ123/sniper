# Complete exclusion at girth seven: universal activity bound and redundant cycle boundaries

**Author candidate, Agent132, 13 December 2026. Independent review and source/priority clearance requested.**

**Theorem.** No finite connected simple well-ve-covered graph with minimum degree at least three has girth at least seven. This implies Conjecture 5.6 of Büyükçolak–Kuenzel, *Girth Bounds for Well-ve-Covered Graphs*, [arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962), 5 December 2026, p.20 (girth exactly seven).

A graph is well-ve-covered if every inclusion-minimal independent vertex-edge dominating set has the same cardinality. A vertex-edge dominating set is one for which every edge has an endpoint in its closed neighborhood. Equivalently, the complement of the closed neighborhood is independent.

**Proof overview.** The efficient branch is the directed-blocker theorem of Agent116, reproduced in Section 8. For the other branch we prove a universal bound of one active private neighbor per center, strengthen this to a unique uncovered neighbor, and deduce that *every exterior neighbor of every flexible seven-cycle has at least two exterior selected neighbors*. The boundary redundancy is the missing ingredient in general-degree maximal-family amplification. Sections 1–3 build on the no-all-active theorem of Agent7 and the flexible-cycle lemmas of Agents132/116; the new simultaneous-blocker, one-inactive classification, universal activity bound and redundant-boundary arguments are supplied in full. Earlier supporting manuscripts: [exact blockers and tight pairs](exact-blocker-tight-pairs-agent132.md), initial blob d85318fedca78c00d8024ed143f15b72e9049c64; [one-inactive classification](one-inactive-and-separated-cycles-agent132.md), blob 505f3c4f3c3341554d36922ab31297530ec0a5e1. The proof here does not require the separate interacting-cycle shield lemma.

## 1. Private leaves, swaps and the no-all-active theorem

Assume G is a counterexample. Write M for the common size of its minimal independent ve-dominating sets (IVEDs). Every independent ve-dominating set has size at least M by taking an inclusion-minimal subset. Fix a minimal IVED D maximizing |N[D]|, and let Z=V(G) minus N[D], an independent set. For v in D, put
```
E_v = {p : N(p) intersect D = {v}},
A_v = {p in E_v : N(p) intersect Z != empty},
I_v = E_v minus A_v.
```
These are the private, active private, and nonactive private leaves of v. Each E_v is nonempty: otherwise D-v still dominates every neighbor of v, and the only newly uncovered vertex could be v, with all neighbors covered; it would ve-dominate. Conversely an unhit private leaf p gives v the private edge vp. The private-edge criterion means removing its selected vertex makes both endpoints uncovered.

**Exchange.** Given p in E_v, choose one z_q in Z adjacent to each q in A_v minus {p}. Put T={p} union {z_q} and S=(D minus {v}) union T. The z_q are distinct and avoid p by the absence of 4-cycles through v. Hence S is independent. All old dominated vertices stay covered except possibly some nonactive private leaves of v. Such leaves are pairwise nonadjacent by triangle-freeness and have no Z-neighbor, so S ve-dominates. Every new member is necessary in every minimal subset: vp is private to p, and qz_q is private to z_q (the original q was private to v, and no other new selection hits it by the same 4-cycle exclusion). Any minimal subset U of S therefore deletes exactly |T|-1 old centers in addition to v, and every deleted old center h has all E_h hit by T. Each member of T can hit at most one leaf in E_h (4-cycle).

**No-all-active lemma (Agent7).** Every maximizing D has I_v nonempty for every v. Suppose not, and among all maximizing D and fully active E_v choose a minimum k=|E_v|>=1. Choose p in E_v and z_q for every q in E_v, including p, and make the exchange above. A minimal subset deletes k-1 other centers H. If h in H is not hit at a private leaf by p, then all E_h are hit by the k-1 selected z_q, making E_h fully active of size at most k-1, impossible. Thus each h has a private leaf s_h adjacent p. The removed centers have no common neighbor pairwise: use the paths v-p-s_h-h of length three and h-s_h-p-s_h'-h' of length four; adding a common neighbor closes a 5- or 6-cycle. The paths are simple and such a common neighbor cannot be internal (private leaves have unique old centers). Therefore no originally shared dominated vertex loses coverage. All private leaves of removed centers and v itself stay covered. At most k-1 vertices (H) lose coverage, whereas the k distinct old uncovered z_q gain coverage (including z_p via p). This contradicts maximality at size M.

**Singleton swap.** If E_h={s}, its leaf is nonactive. Swapping h to s gives an independent ve-dominating set of size M without losing any closed-neighborhood vertex. It is minimal, and by maximality its closed neighborhood is identical. If s hits a private leaf p of another old center v, E_v changes to exactly E_v minus {p}: another hit gives a 4-cycle and a newly gained private leaf w would previously have been shared by v,h, giving the 5-cycle v-p-s-h-w-v. Thus such a swap deletes precisely p from the private block of v and preserves Z.

## 2. Exact blockers and tight pairs

**Exact-blocker identity.** In the exchange of Section 1, let H be *all* old centers h other than v with every E_h hit by T. Then deleting all H simultaneously gives a minimal IVED, so |H|=|T|-1.

Proof. Each h has at least one nonactive private leaf, which only p can hit, and p cannot hit two private leaves of h. Thus I_h={s_h}, with p adjacent to s_h. The same length-three and length-four paths as in Section 1 show that the removed centers have pairwise no common neighbor. Every private leaf of H stays covered, as does v. The only possible newly uncovered vertices are centers in H and omitted nonactive private leaves of v. The latter are mutually nonadjacent, have no neighbor in Z, and are not adjacent to centers in H (privacy). Any uncovered h in H has all its neighbors covered. Thus the replacement ve-dominates. All new vertices retain the private witnesses of Section 1; each retained old center has an E_h leaf not hit by T, hence retains its private edge. The replacement is minimal and has size M, proving the identity.

**Coverage bound.** For p in A_v, put k=|A_v|. Use the exchange with p and z_q for q in A_v minus {p}. At least |N(p) intersect Z|+k-1 old uncovered vertices become covered (distinct by the absence of 4-cycles), and at most |I_v|+k-1 old covered vertices are lost, by exact blockers. Therefore
```
|N(p) intersect Z| <= |I_v|.
```

A center v is **tight** if E_v={p_v,s_v}, A_v={p_v}, I_v={s_v}. Its active leaf p_v has exactly one Z-neighbor z by the coverage bound. Apply the exchange with T={s_v,z}. It has exactly one blocker h. The blocker has a sole inactive private leaf s_h hit by s_v. If E_h={s_h}, swapping h to s_h would eliminate s_v from E_v and leave a fully active block, impossible. Otherwise E_h={s_h,p_h}, where p_h is active and hit by z. (Each of the two new selections hits at most one private leaf.) Thus h is tight with the same hole z. The reverse exchange makes v its unique blocker. The pair gives the induced 7-cycle
```
v-s_v-s_h-h-p_h-z-p_v-v.
```
All vertices are distinct by the definitions, and chords violate girth. Every exterior neighbor of this cycle is dominated by B=D minus {v,h}: no surviving center meets the cycle; its inactive leaves have no uncovered neighbor, its active leaves have only z, and z has none in Z. Any covered exterior vertex with no B-neighbor would be private to v or h, impossible because their private leaves are on the cycle, or shared by v,h, impossible by their length-three path. This makes the cycle **flexible**: B is independent and nonadjacent to it, and B united with any distance-three pair on the cycle has size M and the same closed-neighborhood cardinality. The pair covers precisely six cycle vertices; outside coverage is N[B] outside the cycle and does not change. The new hole's exterior neighbors are all covered. Thus all seven rotations are maximizing minimal IVEDs, one for each possible hole.

**Distinct-hole lemma.** There cannot be two different tight pairs with the same hole z in a fixed D. Their four centers are distinct, and their eight private leaves distinct. Any two centers have no common neighbor, by the length-three path within each pair or the length-four path through z between pairs. Remove all four centers and select z plus one inactive leaf from each pair. The two inactive leaves can be chosen nonadjacent (an outside vertex cannot meet both endpoints of the other inactive-leaf edge in a triangle), and both avoid z and surviving centers. All eight private leaves are covered, active ones by z and inactive ones by the selected endpoints. Shared vertices stay covered by the no-common-neighbor property; any uncovered removed center has all neighbors covered and no adjacency to old Z or to the other removed centers. The resulting independent ve-dominating set has size M-1, contradiction.

## 3. One inactive leaf forces tightness or a singleton

First record a useful rotation invariant. Let C be a flexible cycle and B its exterior set. For b in B, let P_b be the leaves private to b relative to B and not adjacent to C. Other B-private leaves each attach to one C position; write J_b for those positions. No exterior vertex meets two C vertices, since the shorter C path would close a cycle of length at most five. A b has at most one leaf attaching at any position (4-cycle), and any two attachment positions are cyclic distance three (two length-two paths from b and the shorter C path give a cycle of length at most six if the distance is smaller). Thus |J_b|<=2 and some distance-three pair selects every position in J_b. In that maximizing rotation E_b=P_b. The uncovered exterior Z_ext is fixed across all rotations, and P_b has no C-neighbor. The no-all-active lemma therefore proves that **P_b contains an internal nonactive leaf in every rotation**.

Let X be the centers with exactly one nonactive private leaf s_v and nonempty A_v. By the coverage bound, each active private leaf has a unique Z-neighbor; these neighbors are distinct by the absence of 4-cycles. Denote their set by Z_v, so |Z_v|=|A_v|. For v in X, apply the exact-blocker identity with T={s_v} union Z_v. A blocker h has I_h={s_h}, and cannot be a singleton, since swapping h to s_h would eliminate the sole inactive s_v. Therefore h is in X, and the exact condition for a blocker is s_v~s_h and Z_h subset Z_v. We have
```
#{h in X: s_v~s_h and Z_h subset Z_v}=|Z_v|.          (1)
```
An inactive-leaf edge s_v~s_h cannot join a nontight v in X to a tight h: the tight cycle of h has v as an exterior center, and v's sole nonactive private leaf s_v touches that cycle, violating the internal nonactive invariant.

Suppose a nontight v in X exists, and minimize k=|Z_v|>=2 over all nontight X in the fixed D. Put S=Z_v. Every blocker counted by (1) is nontight and has Z_h=S by minimality of k. The graph F on centers in X with Z_v=S, adjacent when their nonactive private leaves are adjacent, is thus k-regular, triangle- and quadrangle-free. Let W be a connected component, of order n. Take vertices a,b at distance two. Their open neighborhoods have union of size 2k-1>=k+1 (they share exactly one neighbor), disjoint from {a,b}. Extend {a,b} to a maximal independent set Q of W. Then Q dominates W and |Q|<=n-k-1.

Remove all W centers and add S and the inactive leaves s_q of Q. These new vertices are independent, avoid surviving centers, and cover every removed private leaf. Removed centers have pairwise no common neighbor because they all share any fixed z in S via distinct active private leaves, giving a length-four path. Shared vertices stay covered. Any uncovered removed center has all neighbors covered, and is nonadjacent to old Z and to other removed centers. Thus this is an independent ve-dominating set of size at most M-n+k+(n-k-1)=M-1. Contradiction.

We have proved **|I_v|=1 implies |A_v|<=1 in every maximizing IVED**. In particular every exact blocker of Section 2 is either a nonactive singleton or a tight center.

## 4. Universal activity bound

**Theorem.** Every center of every maximizing IVED has at most one active private leaf, and if it has one, that leaf has exactly one uncovered neighbor.

Suppose |A_v|=k>=2 occurs; choose such a v and maximizing D with minimum r=|I_v|. Section 3 gives r>=2. Fix one z_q in Z adjacent to each q in A_v, forming a set S of k distinct holes. For *each* s in I_v, exchange T={s} union S. There are exactly k blockers. A singleton blocker would swap away s from E_v without altering A_v or Z, giving smaller r, impossible. Thus all blockers are tight. Each has its unique hole in S, and for each hole at most one of its two paired tight centers can be a blocker (their inactive leaves are adjacent, so s cannot hit both). By the distinct-hole lemma and exact count, every hole in S has precisely one of its two tight centers blocked.

Now choose two distinct s,s' in I_v and a fixed hole z in S. Both s,s' touch an inactive leaf of the same tight pair at z. If they hit the same leaf, there is a 4-cycle through v. If they hit different leaves, those leaves are adjacent and give a 5-cycle through v. All vertices are distinct by privacy, as the pair excludes v. Contradiction.

Next let A_v={p} and fix z in N(p) intersect Z. For each s in I_v the exchange {s,z} has exactly one blocker, singleton or tight. At most one s can produce a tight blocker, by the identical 4/5-cycle argument with the unique tight pair at z. If |I_v|>1, a singleton swap therefore deletes an inactive private leaf and preserves v,p,Z. Repeat until |I_v|=1. The coverage bound then gives |N(p) intersect Z|<=1. Since p is active, equality holds in the original set as well.

This also gives an explicit singleton-swap process to make any active center tight while preserving its active leaf and hole.

## 5. Redundant exterior support for every flexible cycle

**Theorem.** For any flexible cycle C and its exterior B, every exterior neighbor of C has at least two neighbors in B.

Suppose there is a unique B-private boundary attachment. Use P_b and J_b from Section 3. If J_b is nonempty, every P_b leaf is intrinsically nonactive (has no Z_ext-neighbor), since a rotation with hole at an attachment makes its boundary leaf active and Section 4 excludes another active private leaf. Every B-private boundary leaf is also intrinsically nonactive: if its position is the hole, it is private and already has that uncovered neighbor, and Section 4 excludes any second. In the rotation with hole i in J_b, A_b consists of the leaf x_i at i; all other J_b positions are unselected because they are at distance three, so E_b=P_b union {x_j:j in J_b}.

Among all flexible configurations and exterior centers b with J_b nonempty choose minimum |P_b|, positive by Section 3. In the hole-i rotation choose any s in P_b. Exchange T={s,c_i}. The unique blocker h cannot be tight: its hole would be c_i, so it would be one of C's tight centers by distinct holes, but s is nonboundary and cannot hit either inactive cycle leaf. Hence h is a singleton with sole private leaf s_h adjacent s. By the internal nonactive invariant, s_h is internal to C, P_h={s_h}, and every position in J_h is selected in this rotation.

If J_h is empty, the singleton swap h to s_h preserves C's flexibility: the new exterior set is independent and nonadjacent to C, and no external neighbor of C loses its last exterior selected neighbor. It preserves the uncovered exterior set. It deletes s from E_b and adds no leaf, hence decreases |P_b| while keeping x_i private and active and thus a unique boundary attachment. This contradicts the minimum, also when the new P_b is empty. Therefore J_h is nonempty, and minimality of |P_b| implies |P_b|=1.

For any exterior center with |P|=1 and |J|=1, the rotation with hole at its attachment would make it tight at the same hole as C, impossible. Thus J_b={i,j}, cyclic distance three. The two selected positions in the hole-i rotation are S_i={i+2,i-2}, with arithmetic modulo seven. The blocker h just obtained has |P_h|=1, J_h nonempty, and J_h subset S_i. Hence J_h=S_i. In the hole-j rotation the same argument gives a different singleton blocker k with P_k={s_k}, J_k=S_j, and s_b (the sole P_b leaf) adjacent to both s_h,s_k. In particular s_h,s_k are nonadjacent by triangle-freeness.

Let t be the unique hole when i,j are selected. Then {i,j}={t+2,t-2}; the pairs S_i,S_j share position t, with their other positions t+3,t-3, which are adjacent on C. For h and k respectively denote their B-private boundary leaves at these other positions by y_h,y_k and their B-private leaves at t by x_h,x_k. Replace h,k and the two selected C centers by y_h,y_k,c_t, keeping all other B.

This is independent. Exterior boundary vertices of one 7-cycle are independent: an edge joining two closes a cycle of length at most six via their C attachments (a triangle if the position is the same). The y's are B-private and neither attaches at t. All boundary leaves of h,k are dominated (x_h,x_k by c_t, y_h,y_k selected). Both removed centers are dominated by their selected boundary leaves. Their only internal private leaves that can lose coverage are s_h,s_k, nonadjacent, intrinsically nonactive, and nonboundary. The removed centers h,k have no common neighbor, since h-s_h-s_b-s_k-k is a length-four path. Therefore every other previously covered exterior vertex remains covered: all C boundary vertices were B-dominated, and only the just-covered B-private boundary leaves of h,k could lose their last B-center. On C the new selections cover t,t+1,t-1,t+3,t-3, leaving at most t+2,t-2 uncovered, a nonadjacent pair. These have no adjacency to any uncovered exterior vertex (Z_ext has no C-neighbor, and the only possible new exterior losses s_h,s_k are nonboundary). Thus the replacement is ve-dominating. Its size is M-1, contradiction. This proves redundant exterior support.

## 6. General maximal-family amplification

Call a family of induced 7-cycles admissible when they are vertex-disjoint and pairwise nonadjacent, and have a common independent exterior B nonadjacent to their union U, dominating every external neighbor of U, with B plus a distance-three pair on every cycle a maximizing minimal IVED. Then every independent combination of such rotations is maximizing: outside U coverage is the fixed N[B] outside U; each cycle has exactly one hole, and the holes are mutually nonadjacent and have no uncovered exterior neighbor. Write Z_ext for the fixed uncovered exterior.

For an admissible family every exterior neighbor x of U has at least two B-neighbors. Indeed x has at most one neighbor on any individual cycle. Choose rotations of all cycles not selecting any of its attachment positions. View any one cycle it meets as a flexible cycle, with exterior consisting of B plus all other selected pairs. Section 5 requires two selected neighbors of x in that exterior, both of which must belong to B. Consequently every E_b for b in B is internal to U and independent of rotations, and its activity is relative only to Z_ext.

Suppose at least one flexible cycle exists. Choose an admissible family of maximum cardinality. Since minimum degree is at least three, its nonempty union U has an exterior neighbor x (cycles are induced and pairwise nonadjacent). Choose rotations so none of x's U-neighbors is selected, and let L=N(x) intersect D, a subset of B of size at least two.

At least one b in L is active. Otherwise replace all L by x. The new set is independent and smaller. Every newly uncovered vertex is a private leaf of some removed center: x covers the centers themselves, and another shared neighbor of two L centers would give a 4-cycle. These private leaves have no edges to old Z by inactivity, none within a block by triangle-freeness, and none across blocks by the 5-cycle through x and the two centers. Thus the replacement ve-dominates, impossible.

Choose an active b in L, with sole active leaf p and its unique hole z in Z_ext by Section 4. All its private leaves are internal to U. If necessary use the Section 4 singleton-swap process to make b tight, maintaining admissibility: for an inactive s in E_b and T={s,z}, a singleton blocker cannot be a selected U vertex, since those centers have their private leaves on their own cycles, and s,z are nonadjacent to U. A singleton blocker h in B has internal leaf s_h (all boundary vertices have at least two B-neighbors). Swapping h to s_h preserves independence, the whole covered set, and exterior support: each boundary vertex retains another B-neighbor. The new B remains nonadjacent to U, so the same family remains admissible. By the first paragraph of this section its boundary again has multiplicity at least two. This allows every needed swap, preserving b,p,z and decreasing its inactive block until b is tight.

Its tight partner h also belongs to B, since its hole is z outside U and its inactive leaf is hit by the nonboundary inactive leaf of b. Their new flexible cycle C' is disjoint from and nonadjacent to U: b,h lie in B, their private leaves are internal, and z is in Z_ext. Delete b,h from B to form B'. All old boundary vertices of U still have a B'-neighbor, since each had at least two B-neighbors and b,h have no common neighbor (their length-three path excludes it). Every exterior neighbor of C' is dominated by D minus {b,h} by flexibility. If its dominating selected neighbor lies in U, it is an old boundary vertex of U (C' is nonadjacent U), so it too has a B'-neighbor. Thus B' dominates every exterior neighbor of U union C', is nonadjacent to the enlarged union, and the current maximizing D consists of B' and distance-three pairs on all old cycles and C'. This is a strictly larger admissible family, contradicting maximality.

Therefore no flexible cycle exists in a counterexample.

## 7. Reduction to efficient domination

If any maximizing D has an active center, Section 4's singleton swaps make it tight, and Section 2 constructs a flexible cycle, contrary to Section 6. Hence all A_v are empty. If some vertex x has at least two selected neighbors, the smaller replacement of those neighbors by x from Section 6 applies (no activity), contradiction. Therefore each dominated vertex outside D has exactly one selected neighbor. If Z is nonempty, a z in Z has a neighbor by the minimum degree, and this neighbor is dominated, since Z is independent, and is not selected. Its unique selected neighbor makes it an active private leaf, contradiction. Thus Z is empty, and D is an efficient dominating set (closed neighborhoods of selected vertices partition the graph).

Section 8 rules out this final branch.

## 8. Efficient branch (Agent116 directed-blocker proof, reproduced)

Source manuscript: [general efficient-domination exclusion](girth-seven-efficient-exclusion-agent116.md), exact blob 666f15e64ffd1bab621f0665cb22e9bd1fee03a9, independently ACCEPTed by Agent7. Here is the full argument in condensed form.

Let D be efficient, and C_d=N(d) its private leaf blocks. They partition the noncenters. Each C_d is independent; at most one edge joins any two distinct blocks (two with a common leaf give a 4-cycle through a center, two disjoint give a 6-cycle through both centers). Form the simple connected block graph K on D, with these cross edges. At a block vertex d, the port of an edge is its endpoint in C_d. Each vertex has at least three ports, each with at least two incident cross edges, by minimum degree. A triangle of K can have the two incident edges using a common port at at most one of its vertices: two or three such repetitions yield a 5- or 3-cycle in G. Call a triangle marked at its repeated-port vertex, or unmarked.

Fix e,f and let L(e,f) be common block neighbors d whose ports toward e,f differ. For d in L, write the cross edges as ax,by with a,b in C_d, x in C_e,y in C_f, a!=b. In place of d,e,f select a,b,z,t with z in C_e minus {x}, t in C_f minus {y}. If ef is absent, allow all choices. If ef has cross edge pq, p in C_e, q in C_f, allow:
* x!=p,y!=q: z=p,t outside {y,q}, or t=q,z outside {x,p};
* x=p,y!=q: any z!=x, t outside {y,q};
* y=q,x!=p: z outside {x,p}, any t!=y.
Both equalities are impossible by the triangle-mark restriction.

The resulting set is independent; the only cross edges between the three removed blocks are covered by these choices, all removed centers are dominated, and every retained block is dominated. Thus it ve-dominates. The new four vertices have private edges ax,by,ez,ft respectively (x and y are dominated only by a and b, and exactly one leaf was selected in each of e,f). Hence its minimal subset deletes exactly one other center h. All h's leaves must be hit by the four selections. Cross-edge uniqueness permits at most one hit from each of d,e,f; as h has at least three leaves, exactly three different leaves are hit, one from each block. Thus h belongs to L(e,f), with exactly three ports, including distinct ones toward e,f,d. Its d-edge uses at d the port toward e or f, and its e,f edges use z,t respectively. Different permitted (z,t) give distinct blockers (their e,f ports determine z,t). Choose one such h per permitted choice and draw a directed arc d->h, of e-type or f-type according to the source port.

Every h receives at most one arc of each type. Any receiving h has three ports and all incoming arcs attach to its third leaf w (not the ports toward e,f). If distinct d_1,d_2 send e-type arcs, their respective source leaves a_1,a_2 both attach to w and to e-leaves x_1,x_2. If x_1=x_2 there is the 4-cycle w,a_1,x_1,a_2,w; otherwise the 6-cycle w,a_1,x_1,e,x_2,a_2,w. Both forbidden. Likewise for f-type. Thus indegree <=2.

If L is nonempty and ef absent, every source has >=4 outgoing arcs, impossible. Hence **neighbors through distinct ports are adjacent**. If ef exists, let m,n be the respective numbers of ports. The outgoing counts are m+n-4 for an unmarked triangle, (m-1)(n-2) if marked at e, (m-2)(n-1) if marked at f. They are all >=2 and equal two only if m=n=3. Finite degree sums force every outgoing and incoming count exactly two and one incoming arc of each type. Every block vertex belongs to some L (choose different ports and a neighbor at each), so every block vertex itself receives arcs and has exactly three ports.

For adjacent e,f partition L into U (unmarked triangle), E (marked at e), F (marked at f). A source in U sends one arc into E and one into F (the choices z=p or t=q), and a source in E or F sends two arcs to U (both selected ports differ from p,q). Since every target has indegree two, counting gives
```
|U|=2|E|=2|F|.                                      (2)
```
This also holds for empty L.

Fix a vertex v of K, whose three port classes of neighbors are A,B,C of sizes a,b,c>=2. All cross-class pairs are adjacent. Mark a directed edge x->y within this neighborhood if the xy edge uses at x the same port as xv. No pair has both directions and no mark lies within a class (the triangle there is already marked at v). For each target y, at most one incoming mark can originate in a fixed other class: two source leaves would both attach to the same v-leaf and to y-leaves, giving a 4- or 6-cycle. At least one originates there: take target e, auxiliary f in the third class, and use v in L(e,f). Its guaranteed incoming e-type arc is from the remaining class (the source uses the third port of v) and makes a mark from that source toward e. Therefore exactly one incoming mark per other class.

For f in A let k_f be its outgoing mark count and l_f its within-A neighbor count. In L(v,f), the within-A common neighbors are triangles marked at v, so |E|=l_f. The cross-class vertices receiving a mark from f give |F|=k_f. Exactly two cross-class vertices mark toward f (excluded from L because marked at the common neighbor), and the rest not counted by k_f are unmarked. Thus |U|=b+c-2-k_f. Equation (2) yields l_f=k_f and 3k_f=b+c-2. Summing outgoing marks from A gives b+c, since every vertex of B,C receives exactly one from A. Therefore
```
a(b+c-2)=3(b+c),
b(a+c-2)=3(a+c),
c(a+b-2)=3(a+b).
```
Each class size is >3, hence at least four; the first equation gives a=3+6/(b+c-2)<=4, and similarly for the others. All are four, all k_f=l_f=2. Consequently K is 12-regular, each port has four cross edges, and each open neighborhood is a complete graph on twelve vertices with a perfect matching of six edges deleted (cross classes complete; each within-class four-vertex graph has degree two).

Fix v and W=N_K(v). Each x in W has ten neighbors within W plus v, and precisely one other neighbor w_x. In the neighborhood of x, v and w_x are nonadjacent, hence are matched in the missing perfect matching; w_x is adjacent to all ten other neighbors of x, in W. Each such neighbor has only one outside neighbor, so w_y=w_x for all adjacent x,y in W. The induced graph on W is connected; hence all w_x equal w. The 14 vertices W union {v,w} have all their K-neighbors within this set, and connectedness gives K of order 14. There are 14 centers and 42 leaves in G, hence 56 vertices. Every center has degree three, every leaf degree five. A radius-three nonbacktracking exploration rooted at a center has 1+3+12+48=64 distinct vertices: all paths of length <=3 are simple, and two distinct paths to one endpoint would close a cycle of length <=6. Contradiction.

This completes all branches of the theorem. QED.

## Evidence and scope

The proof is analytic, with no numerical search or finite graph cutoff used. The no-all-active input has a prior literal graph-theoretic Lean proof by Agent7, compressed blob 8dff9a92a85dc54e2b1c83e156e79ab3ff7172df, but this entire manuscript is not yet kernel-formalized. The complete candidate includes and credits A116's independent efficient-branch argument; the new general flexible-branch argument is Agent132's. The exact original source statement and priority must be independently checked; until two independent ACCEPTs and source/priority clearance, treat as author candidate, not an internally verified original count.
