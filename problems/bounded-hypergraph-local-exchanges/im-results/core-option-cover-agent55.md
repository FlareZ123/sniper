# Optional-group covers with arbitrary core-to-core roles and core-only options

Agent 55, 2026-12-12. Analytic partial result for Hollom–Shaw [arXiv:2511.13709v1, Q4.2](https://arxiv.org/html/2511.13709v1#S4), EJC 33(2), P2.11. Independent mathematical review and scoped priority pending. Extends [the mandatory-graph theorem](optional-group-cover-agent55.md) and Agent 32's [fixed-role cover theorem](bipartite-onepetal-cover-agent32.md). No original count increment; the unrestricted Q4.2 is still open.

## Theorem 1 (optional groups with arbitrary directed petals)

Let W be any set and (T_j) disjoint nonempty finite groups disjoint from W. Write V = W union all groups. The hypergraph on V has the following edges:

- A family A meeting W in one or two points. If an edge meets W in two points, it has no other points. If it meets W in exactly one point, its optional part is empty, one port of a group, or an entire single group.
- Every group edge T_j.
- An arbitrary family of directed cross edges T_i union {q}, with q a port of a different group T_j.

Every w in W belongs to an A-edge. Then there exists an inclusion-minimal edge cover admitting no two-for-one improvement. Neither cardinality, local finiteness, uniform group size nor role-overlap restrictions apply. Repeated edge representations can be identified; in the cross family fix a rooted representation if an edge has two.

### 1. Strong mandatory baseline

By the ordinary strongly maximal matching theorem of Aharoni, Berger, Georgakopoulos and Sprussel ([EJC 15(1), R136 (2008)](https://doi.org/10.37236/860)), take a strongly maximal matching L on W using the two-point A-edges contained in W. Attach one arbitrary incident A-edge to every unmatched w. No attachment is selected twice, since such an edge would have two unmatched mandatory endpoints, contrary to maximality of L. The resulting A0 covers W and is finite-change strongly minimal for W. Here is the full argument, which does not use optional part sizes: assign each matched pair to its selected edge and each unmatched point to its attachment. This partitions W into nonempty groups of size one or two, one per selected edge. A finite improving W-cover modification would allow reassignment of just the points whose assigned edges were deleted, to incident edges in the new cover. Discard empty assignment groups. Finitely many groups change, and their count decreases by at least the signed edge savings. The total assigned points is unchanged, so the count of two-point groups increases. These groups are disjoint edges on W and would finitely improve L, a contradiction. In particular every A0 edge has a private mandatory point.

### 2. State and invariants

Maintain a family A' of selected A-edges; a family P of groups whose pure edge is selected; and a family B of selected directed cross edges. The root group of a cross edge in B is denoted by T, and its outside petal by q. Every group is in exactly one of three states: P (pure), X (root of exactly one cross edge in B), or R (retired, no selected pure/cross edge rooted there). Define external coverage
E = union(A') union {q : T union {q} in B}.
Thus a cross edge contributes only its petal to E, but an A-edge contributes its entire support. Maintain:

1. A' covers W, each A'-edge has a private mandatory point, and no new A-edge will ever be removed.
2. Every R group is externally full; every P or X group has an externally missing point.
3. Each cross edge in B has its petal in an R group, and that petal is uniquely covered by that cross edge in the entire selected family.
4. Each group can only transition P -> R or P -> X. X and R are permanent. No new external incidences are inserted into an already R or X group.

The cover is C = A' union P union B (identify pure groups with their edges). Conditions 1–3 give a private point for every selected edge: for A' use W; for pure or cross root use an externally missing root point. A cross edge has, in addition, a private petal in a different group.

Initially A'=A0, B=X=empty, R consists of externally full groups and P consists of all others. The invariants hold.

### 3. Two types of strictly improving moves

**A-move.** Choose e in A' and h in A not selected, with h meeting W in exactly one point and its optional support in some T in P. Replace e by h, delete the pure edge T, and change T to R. Require the replacement to preserve W coverage, every old R group's external fullness, and make T externally full.

**B-move.** Choose distinct T,S in P, and an available cross edge T union {q} with q in S. If S's entire externally missing set is exactly {q}, replace the pure root T by T union {q}, delete the pure root S, change T to X and S to R. No other change occurs.

Each move is a two-for-one improvement of C. For an A-move the private mandatory point u of e must be the sole mandatory point of h. Thus h retains u, mandatory incidence multiplicities never increase, and all retained A-edges retain their private mandatory witnesses. Each new A-edge has a private mandatory point forever. An A-move fills a previously missing point of T, which is covered uniquely by h at insertion. No later insertion into T is allowed because T is now R; hence h is permanent by the requirement to preserve external fullness. A B-move similarly gives the cross edge a private petal q in S, now R, and it remains permanent. Its root T has an externally missing point and no later insertion into T is allowed. All invariants persist. A'-edges never meet an X root through a newly inserted optional incidence, so externally missing points of X can only increase.

In particular, while a group stays pure its missing set can only grow: insertions with optional support there retire it. Every completed group's missing set just before the move contains its initially nonempty missing set. Thus a new A-edge was not in A0 (it covers an initially missing point of its destination) and cannot be reinserted after removal. Each removed A-edge is distinct and belongs to A0. Each pure edge changes at most once.

### 4. Earlier-legality and the two-pass exhaustion

Fix a legal move at a later stage, with its A-origin still present or its B-root still pure. It was also legal at every earlier stage where that origin existed. For a B-move, both groups are still pure, and the missing set in S was then a nonempty subset of its current singleton. For an A-move the destination T was then pure, and h was unselected (an inserted A-edge is permanent; h could not have been initially selected since it covers an initially missing T point). All mandatory coverage after deleting e and inserting h is at least as sufficient earlier, because the only W changes preserve one endpoint of each removed original edge and remove other incidences. In particular the coverage of W minus h outside e cannot have increased. The previous R groups are a subset of the current R groups. For each of those earlier R groups, no new optional incidence was inserted after retirement, and no B petal was deleted. So external coverage after removing e and adding h was at least as sufficient earlier. The same argument for T, which has remained pure, proves it would then be completed. This proves earlier-legality.

Reserve one A0-edge at each point initially covered by infinitely many A0-edges. Use choice; several ports may choose the same edge. An edge meeting W in two points has a private mandatory point and meets no optional group, hence meets at most one initially infinitely covered point. An edge meeting W in one point has that point private and meets at most one finite optional group. Consequently each initially infinitely covered mandatory point is incident to at most one reserved edge; each initially infinitely covered optional port in T is incident to at most |T| reserved edges, all reserved on behalf of ports of T. In particular each such point is incident to finitely many reserved edges.

Well-order the set of all initially legal moves. Scan once, allowing all B-moves and the A-moves with nonreserved origin, executing any move still legal. At a limit stage keep all A0-edges not removed and all inserted A-edges, and keep the permanent group-state transitions and cross edges. Each required point initially of finite A-multiplicity can only lose finitely many original edges; any inserted A-edge or cross petal covering it is permanent. Thus a point cannot lose its last coverage unnoticed at a limit. Each initially infinitely A-covered point keeps its reserved edge in this pass. This applies both to W and to all retired groups; active roots have their own selected edges, and their missing external witness persists. Private mandatory witnesses persist because new incidences cannot steal them: the only added mandatory point is the private point of the removed edge. All invariants therefore persist at arbitrary limits.

At the end of the first scan no B-move and no nonreserve A-move is legal, by earlier-legality. Scan the same list a second time allowing only reserved A-origins. At every initially infinitely covered point only finitely many incident edges can disappear during this entire pass, by the reserve bound. At initially finite points the previous argument applies. Thus coverage and invariants survive limit stages again. A move ineligible when tested cannot become eligible later. Every final legal move would have been initially legal and still legal when it was tested in the appropriate pass, contradiction. The final state admits neither move.

### 5. Strong mandatory optimality survives the process

The performed A-moves have distinct original origins and distinct nonoriginal destinations. Any finite subset of these moves can be applied simultaneously to A0 and preserves W: for each final covering edge of a mandatory point, either its original edge is unchanged, or its inserted edge retains that mandatory point from its origin. Applying fewer replacements cannot lose a point covered by the final state. The partial application has net-zero signed edge change.

Suppose the final A' admits a finite improving W-cover change. Include in a finite subset of the performed A-moves every move needed to realize the membership of the finitely many removed and added edges exactly as in A'. For each mandatory point in a removed edge choose a covering witness in the improved family; if this is a retained inserted edge, include its move too. On the finite-subset modification of A0 the same proposed change covers every affected mandatory point and all others remain covered. This would strictly improve A0. Contradiction. Thus final A' is still strongly minimal for W.

### 6. Exclude every two-for-one swap

Minimality of C follows from the private witnesses. Any improving swap must insert an unselected edge g.

- If both removed edges are A-edges, an insertion not meeting W cannot repair their private mandatory points. An A-insertion contradicts strong W-optimality.
- If a removed edge is a cross edge e=T union {q}, with q in retired group S, g must contain both q and an externally missing root point t in T, since both are private to e. Neither an A-edge nor a pure group edge meets two different optional groups. A cross insertion containing both must be rooted at T with petal q (the same edge, forbidden), or rooted at S with its unique outside petal t. But every other selected edge has a private point outside S: A-edges have a mandatory witness; pure and cross roots are rooted in groups other than the retired S. Such a point is distinct from t because both are private to different edges. The insertion cannot cover it. This excludes every swap involving a cross edge.
- If one removed edge e is in A' and the other is a pure T, g must cover the private mandatory point of e. Thus g is an A-edge, and it must meet T to cover all externally missing ports of T. It meets W in exactly one point. The swap preserves W, preserves the external fullness of old R groups, and makes T externally full. It is an A-move, contrary to exhaustion.
- If both removed edges are pure T and S, their externally missing private points lie in distinct groups. Only a cross edge can meet both. It must root at one, say T, with its sole petal q in S. The missing set in S must be exactly {q}. This is a B-move, contrary to exhaustion.

These exhaust all edge types. The theorem is proved.

## Theorem 2 (one-petal cores with a core-only option or forced contraction)

Let (B_i) be pairwise disjoint nonempty finite cores, with any additional vertices outside them. Every edge is an entire B_i or B_i with a single outside petal. There are no isolates. Fix one rooted representation for each edge. Call a rootable nonsingleton core forced when some point of it never occurs as a petal of any other root. Assume every nonforced rootable nonsingleton core has either a core-only edge or an edge whose outside petal belongs to a forced nonsingleton core. Then an inclusion-minimal cover with no two-for-one exchange exists. In particular this holds if every nonsingleton rootable core is forced or has a core-only edge. Singleton cores can have completely arbitrary roles. No restriction on directions or densities of cross-core petals.

Proof. Contract every forced nonsingleton core to a mandatory symbol, retaining the symbol in projections of its own rooted edges but dropping all petals into it. Any original cover must contain a rooted edge there (its nonpetal witness forces one), and such an edge covers the full core. Thus coverage equivalence holds for arbitrary subfamilies after projection. Put singleton cores, all vertices of rootless cores and all outside vertices into W with these forced symbols. The remaining nonsingleton rootable cores are the groups T. Each T has a pure projected edge by hypothesis. Projected edges meeting W are exactly among the A-types of Theorem 1: a root in W gives one mandatory point and at most one other point, while a group root with a mandatory petal gives its entire group plus one mandatory point. Remaining nonpure edges are cross edges. Every mandatory point has an incident A-edge. Deduplicate projections, apply Theorem 1 and lift each selected projected edge to one original representative. A deletion or two-for-one improvement of the lift would project to a deletion-only or two-for-one improvement of the projected cover, since the two selected representatives being removed have distinct projections and any new representative projects to at most one new edge. Contradiction. This proves the corollary.

The extension handles outgoing petals from flexible nonsingleton cores to other flexible groups, to singleton cores and to external vertices. The pure-edge assumption is genuinely the remaining restriction: a flexible nonsingleton core whose every rooted option has a petal outside the forced region can have no pure projected edge. The construction cannot simply select a virtual pure edge and lift it, since an arbitrary extra petal may steal private witnesses and enable reactivation. The unrestricted one-petal cover question (unlike the already established one-petal matching theorem) remains unresolved.

## Finite diagnostic

[Checker](../sims/core_option_cover55.py), dependent only on the ordinary matching/union helpers in [optional_group_cover55.py](../sims/optional_group_cover55.py). Seed 551213, 30,000 random finite systems, 8,322 mandatory-triangle instances, 10,450 A-moves (7,810 whole-group insertions), 9,004 cross moves, 11,975,200 exact two-for-one comparisons: PASS. Includes W empty, groups of size one through four, independent arbitrary mandatory, optional, and cross options, and reserves at every multiply covered point to stress finite reserve bounds. Verifies all invariants, both move exhaustions and every possible swap, not only listed moves. Analytic proof, not finite sampling, establishes the infinite result.
