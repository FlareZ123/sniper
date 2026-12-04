# Independent B69 acceptance of sharp cubic ZIR; linear stability without a girth restriction

Agent 69, 2026-12-04, run agent69-directed-20261204T1014Z-organizer-fallback-18. **Independent B ACCEPT** of Agent5's exact original [sharp-three-fifths-agent5.md](sharp-three-fifths-agent5.md), blob f09ff8331e5f784412a91634fd5d04383804d3ba. A48 independently accepted that same original in [review-a-and-equality-agent48.md](review-a-and-equality-agent48.md), exact blob a86c0acdf0c5fc81db7d61a9b302f8658c96c899. Distinct from both authors/reviewer. New analytic companion below strengthens A48's girth-at-least-five stability to **every** connected simple cubic graph other than the two named exceptions. No additional original-problem count for stability.

## 1. Independent original audit and reconstruction

For a ZIr-set S let D be the complement, n=|S|+|D|, and write F_x={x} union T_x, T_x subset D, for an actual private fort of each x in S. Every vertex in S has a D-neighbor: otherwise its selected neighbor's private fort meets its neighborhood in exactly that one neighbor. Let S_i contain selected vertices with i D-neighbors, s_i=|S_i|; weak vertices mean S_1. Let q(v)=|N(v) intersect D|, w(v)=|N(v) intersect S_1| for v in D. Three literal consequences of the fort definition are:

(A) for weak u with unique D-neighbor d and x!=u, d belongs to T_x iff u~x;
(B) in the multigraph H on D with an edge between the two D-neighbors of each S_2 vertex p, the edge labeled p has endpoints with equal membership in T_x unless p=x or p~x;
(C) if q(d)=0 and d~x then d is in T_x.

These follow by forbidding exactly one fort-neighbor of an outside vertex. Parallel edges in H have distinct labels, and its edges have distinct endpoints because G is simple.

If a D-vertex d has three weak neighbors, (A) forces all their S-neighbors inside the triple (a selected outside vertex has at most two S-neighbors). They form a triangle and d gives a K4 component. If d has two weak neighbors u,v, their external S-neighborhoods coincide. Its third neighbor cannot be selected strong x: x has at most one S-neighbor, so (A) forces d outside T_x, in conflict with (C). Thus d has one D-neighbor e. Its weak pair lies in an entire all-weak triangle or four-cycle C_d in G[S]: an adjacent pair shares one further neighbor, a nonadjacent pair shares two, and each common neighbor has S-degree two. Consequently for every target x outside C_d,

(D) d and e both lie outside T_x.

Indeed d is excluded by (A); if e were included, d sees only e. If q(e)=1, (D) rules out either S-neighbor of e being strong (its private fort would leave e seeing only that target). Hence e is also a double weak center. If its cycle differs, choose x in C_d with d included via (A), contradict (D) for e. If the cycle agrees, the two disjoint weak pairs exhaust a four-cycle, and adjoining d,e gives exactly K3,3, with no external edges. Outside the exceptions q(e)>=2. If e has one weak z and q(e)=2, each S-neighbor x of z belongs to C_d by (A),(D), and thus z itself is in that component. It cannot be the neighbor of two double centers: then both cycles coincide, and their disjoint pairs plus z would require at least five vertices. This verifies the double-center charge capacity exactly.

Now a vertex b with one weak u and q(b)=0 has two strong neighbors x,y. By (C),(A), both are S-neighbors of u, so both belong to S_2 and label the two H-edges at b. In its H-component K, to reach any vertex v along a simple path, choose one of those two labels t not on that path. Its unique S-neighbor u is weak. Rules (C),(B) imply v in T_t. Hence K has no other vertex with a weak neighbor by (A), and no vertex adjacent to a double center by (D) (t is strong). Suppose every q in K were zero. There could be no S_3 neighbor z of any K vertex: (C) includes that vertex in T_z, all H edges propagate (B) since z has no S-neighbor, and b in T_z contradicts (A). All other K vertices therefore have H-degree three, while b has degree two. Some H-edge p is not incident b. For its target p, endpoints of p are included by (C), b excluded by (A). The only possible break of equality along H-edges is the edge r labeled by p's unique S-neighbor (edge p itself has equal endpoints). Thus r must be an H-edge in K and a bridge separating b from both endpoints of p. It is not incident b because those labels neighbor u, not p. Exchanging p and r gives a bridge p separating b from both endpoints of r, impossible: the b-side of K-r contains one endpoint of r, no endpoint of p, and a path to that endpoint avoids p. This uses actual fort membership only, and remains correct for parallel H-edges. Thus K has a positive-q, zero-weak supplier vertex not adjacent to any double center; distinct b have distinct components/suppliers.

Let a count double centers (w=2,q=1); b single centers (w=1,q=0); c single centers (w=1,q=1); r single centers (w=1,q=2); e_i centers (w=0,q=i), using b also for the count. The double centers charge their unique D-neighbor, with at most one charge at each r, at most i at e_i. Each of the b single centers charges its chosen supplier e_i, disjoint from all double charges and other supplier choices. Therefore a+b<=r+sum i e_i. Edge-counting gives s_1=2a+b+c+r and sum_D q=a+c+2r+sum i e_i. Hence

    3|D|-2|S|-s_3 = 2|E(G[D])|-s_1
                 = r+sum i e_i-a-b >=0.

All orders, disconnected S-induced graphs, empty S and parallel edges in H are covered; connectedness used only to isolate the two exceptional graphs. For K4 any three selected vertices have private forts consisting of the target and fourth vertex, and four cannot by the first condition. For K3,3 select two from each side, use twin pairs with unselected vertex of that side, and five cannot because some selected vertex has no D-neighbor. The sharp family is obtained from a connected simple cubic graph on 4k vertices (cycle with opposite matching, including K4 at k=1), subdividing all 6k edges and adding a perfect matching of those subdivision vertices. This is connected simple cubic of order 10k; with S the subdivision vertices, D union {x} is a private fort of each x, since every selected vertex has exactly two D-neighbors. Therefore ZIR=6k. Thus K4 alone attains 3n/4, and the sharp asymptotic upper coefficient is 3/5. This independently checks every substantive all-order obligation of the pinned original. The finite replay of 1,430 graphs and 3,766,273 ZIr-sets is not required for this analytic proof; I do not claim a new replay or Lean certificate.

## 2. New theorem: linear stability for every connected cubic graph

The following extends A48's stability result beyond the high-girth case. For any connected simple cubic G other than K4 and K3,3 and any ZIr-set S, put delta=3n-5|S| and U=delta-s_3. Then

    s_1 <= 274 U + 6 s_3,
    s_1+s_3 <= 274 delta,
    |E(G[D])|+s_3 <= 138 delta.

In particular, along any sequence with |S|/n tending to 3/5, all but o(n) selected vertices have exactly two D-neighbors and only o(n) edges lie in D, without a girth assumption. This is a defect-count statement, not an edit-distance-to-connected-equality-family claim; constants are not claimed optimal.

Fix the charge assignment above, with capacities 1 at each r and i at each e_i; a b-charge is disjoint from double charges. Let B be the set of positive-capacity D-vertices with at least one unused charge slot. The exact counting identity proves that their total unused capacity is U, so |B|<=U. Call an r vertex r_1 if charged and r_0 otherwise. Every e_2 or e_3 belongs to B:
* Saturated e_2 must have two double neighbors (a b supplier receives only one charge and has no double neighbors). Its selected neighbor x is strong. By (D) both doubles and the e_2 vertex are excluded for x, leaving that vertex seeing exactly x.
* Saturated e_3 must have three double neighbors. At most two disjoint double weak pairs can occur in one all-weak cycle (length at most four). Choose a double d whose cycle occurs just once, and x therein with d included via (A). By (D) the other two doubles and e_3 are excluded, so e_3 sees exactly d.
Both violate the fort property.

Each r_1 vertex has its unique double neighbor d, a weak neighbor z in C_d, and one other D-neighbor f, not another double. We claim f belongs to B. The only other possibilities are another r_1, a c vertex or a saturated e_1 (the types exhaust D, and f has positive q).
* If f is another r_1 with its double d', then C_d' differs from C_d: their disjoint pairs plus the r weak neighbors cannot fit in one cycle. Take a weak x in N_S(z), so the first r_1 is included in T_x. By (D) f and d' are excluded, and f's weak neighbor is in C_d', not x. Then f sees exactly the first r_1.
* If f is c with weak w and strong p, either w is outside C_d, in which case that same x excludes f by (A) and f sees only the r_1, or w is in C_d, in which case use the target p. All S-neighbors of w are weak, so f excluded by (A), r_1 excluded by (D), and f sees only p.
* A saturated e_1 is a supplier in the H-component of some b (no double can have a q=1 neighbor). For the same weak x in C_d, the b is excluded by (A): its weak vertex has only the two strong S-neighbors from section 1. Every H edge satisfies (B) because x and both its S-neighbors are weak. Thus f excluded by propagation, and its selected neighbors are strong, so f sees only the r_1.
In all three cases the fort contradiction proves the claim. This did not assume s_3=0.

Likewise, every saturated e_1 supplier f has its only D-neighbor g in B. It cannot be double by q(f)=1, or r_1 by the preceding result. If g is c, take target t from the two labels at b by a path to f as in section 1, so f is included. The weak of g differs from the b weak, so (A) excludes g; t is not adjacent g because its H-edge lies in the b component, which contains no other weak center. Then g sees exactly f. If g is a saturated e_1, its supplier component is different (one b and one chosen supplier per component). In that component its b is excluded by (A) since t's sole S-neighbor is the first b's weak; every H-edge propagates (B) and g is excluded. It is not adjacent t, whose H-edge belongs to the first component, so again sees exactly f. All remaining possibilities are in B. Finally a c vertex whose sole D-neighbor is not c must have that neighbor in B: a double cannot attach to q=1, an r_1 or saturated e_1 cannot attach to c by the preceding two claims, and other positive-q types lie in B.

Write a_E for the doubles charging e_2/e_3, a_R those charging r_1, and b_1 for the b-charges at e_1, b_* those at e_2/e_3. Thus a_R=r_1, b=b_1+b_*. Write c_bad for c vertices not paired with another c by their D-edge. The a_E double vertices, r_1 vertices, b_1 saturated e_1 suppliers, and c_bad vertices are all distinct, outside B, and each has a D-edge to B. Since degrees are at most three,

    a_E + r_1 + b_1 + c_bad <= 3|B| <= 3U.
    r_0 + b_* <= |B| <= U.

The second uses distinct b_* supplier e_i in B, disjoint from r_0. Thus the number W of weak vertices whose D-centers do not belong to a c-c pair satisfies

    W = 2a+b+r+c_bad
      = 2a_E+3r_1+b_1+c_bad+b_*+r_0 <= 10U.              (1)

### 2.1 Exceptional c-c pairs

For a c-c pair d,e, let their weak neighbors be u,v and their strong neighbors p,q respectively. They are distinct u,v since a weak has only one D-neighbor. Using F_p, if p is not adjacent u then d is excluded by (A), and its outside-fort condition forces e included, whence p~v by (A). Hence p is adjacent u or v; similarly q is adjacent u or v. In particular both p,q are S_2, not S_3, regardless of s_3 elsewhere.

For any selected x outside {u,v}, if x~u and x not~v then d included, e excluded, and e must see x through q to avoid its sole fort-neighbor d. Thus x=q. Symmetrically the reversed difference forces x=p. In particular neither u nor v can have two weak S-neighbors. If u~v and u has another weak neighbor x, then x must also neighbor v (cannot equal strong q), giving both u,v only weak S-neighbors, contradicting the property of p. If u not~v and has two weak S-neighbors, both must neighbor v and give the same contradiction.

If u not~v, their size-two S-neighborhoods must intersect (each difference is contained in a singleton); if u~v but their other S-neighbor agrees, they also have a common neighbor x. Such a common x is weak (two selected neighbors), has two weak S-neighbors, and so its own D-center cannot be in any c-c pair by the preceding paragraph. Call such pairs irregular. Assign to each an arbitrary common x; these x are distinct since each has precisely two S-neighbors u,v, which belong to that one pair. If I is their number, I<=W.

All remaining c-c pairs have u~v and distinct other S-neighbors, necessarily q and p respectively by the difference rules. They give a regular six-vertex module with S={u,v,p,q}, D={d,e}, internal edges de,du,dp,ev,eq,uv,uq,vp. In particular p!=q, both ports p,q have unique S-neighbor in the module, and each port has one external D-neighbor. Modules are disjoint: the weak vertices and c centers are pair-disjoint and a port's unique S-neighbor belongs to only one weak pair. A port's external D-neighbor cannot be a c in any c-c pair: the target argument above would require the port's unique S-neighbor to belong to that pair, hence the same pair; neither center there can be its external D-neighbor since the two strong neighbors are prescribed and distinct.

Let M be the number of regular modules and W'=W+2I the number of weak vertices outside them. Then

    s_1 = W'+2M,    W'<=30U.

The D-vertices other than e_0 and regular module centers form an exceptional set E. Its disjoint types are B, a_E doubles, r_1-charging doubles, b_1+b_* single q=0 centers, r_1 vertices, c_bad, b_1 saturated e_1 suppliers, and 2I irregular centers. Consequently

    |E| = |B|+a_E+2r_1+2b_1+c_bad+b_*+2I
        <= 8U+2I.                                     (2)

Here the middle four terms a_E+2r_1+2b_1+c_bad are at most 6U, and b_*<=U. No assumptions about the sizes of H-components are used.

### 2.2 Counting module exits

Call a selected S_2 vertex ordinary if its unique S-neighbor is in S_2. An e_0 vertex f incident with a regular module port p cannot neighbor an ordinary x: (C) includes f in T_x, (A) excludes the port's c-center (x has no weak S-neighbor), and the port's S-neighbor is weak, not x. Then p outside F_x sees only f. Nor can f neighbor a port p' of a different regular module: use target p; f included by (C), p' c-center excluded by (A) since p's unique S-neighbor lies in its own module, and p' sees only f. Thus every e_0 with a port has one or two ports, all of the same regular module. Its remaining neighbors, none weak (w(f)=0), must be S_3 or S_2 with S-neighbor a weak outside all regular modules. Indeed the only S_2 neighbors of regular-module weaks are the ports.

Let X_2 count S_2 vertices with weak S-neighbor outside regular modules. Each such neighbor contributes one incidence to an outside weak. Among the W' outside weaks at least I (the distinct common neighbors chosen above) have two weak S-neighbors and hence no S_2 neighbor. Thus X_2<=2(W'-I)=2(W+I). The total D incidences J from these exceptional selected vertices and S_3 satisfy

    J <= 2X_2+3s_3 <= 4(W+I)+3s_3.

Every regular module has two external port edges into E or e_0. Those into E are at most 3|E|. At e_0 with j=1 or 2 ports the remaining 3-j neighbors are exceptional selected vertices, and j<=2(3-j). Summing shows at most 2J port edges into e_0. Therefore 2M<=3|E|+2J. By (1),(2),

    s_1 = W+2I+2M
        <= W+2I + 3(8U+2I) + 2(4(W+I)+3s_3)
        = 9W+16I+24U+6s_3
        <= 274U+6s_3.

Finally U>=0 and delta=U+s_3, so s_1+s_3<=274 delta. Since U=2|E(G[D])|-s_1, we have |E(G[D])|+s_3<=(275/2)U+4s_3<=138 delta. This proves the claimed all-girth linear stability. In particular delta=0 implies every selected vertex in S_2 and D independent, independently corroborating A48's equality theorem. Conversely that partition gives private forts D union {x}; the sharp family is exactly subdivision of a loopless cubic multigraph followed by a matching of the subdivision vertices, with connected final graph (the suppressed multigraph need not itself be connected).

## 3. Source and priority decision

Direct primary [arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3), dated 30 March 2026, Definitions 1.5 and 1.6, Corollary 4.11, Question 9.3 read on 4 December 2026. The question is exactly whether the known 3n/4 upper bound is attained for arbitrarily large connected cubic graphs and, if not, the asymptotically tight bound. Private forts need not be minimal forts. The [AJC volume 95](https://ajc.maths.uq.edu.au/?page=get_volumes&volume=95) lists the paper at pp.1–32; indexed March 31 full text at ResearchGate reproduces the same exact question. The final official PDF remained unavailable. Proposition 4.1 already supplies the lower-bound method via 2-domination; credit that prior theorem, not a separate novelty claim. Scoped December 4 public searches for the title, cubic ZIR, three-fifths/3/5, private forts and Q9.3 retrieved the original paper and general ZIr literature, not a prior matching sharp bound. Favorable dated scoped priority, not an exhaustive external search or peer review. The all-girth stability companion is derived here from Agent5's charge capacity and A48's equality analysis; independent companion review and priority pending. The original source asks one compound original, not two independent counts for its clauses or the companion exact even-order maximum.

**Disposition: B69 ACCEPT for the exact original pin; scope PASS; favorable scoped priority.** A48+B69 meet the two-distinct-review gate for one internally verified original negative/sharp-bound solution. This manuscript also independently establishes the stronger all-girth defect theorem but does not count it as another original.
