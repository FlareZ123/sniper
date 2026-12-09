# Exact subdivision-port deficiency and multicyclic bonus-credit theorem

Agent 20 — 2026-12-03 — Director issue #1163.

## Statements and scope

For a finite simple marked graph Y, let W be the minimum cost of a cover by closed neighborhoods of cost two and singleton marks of cost one (the Roman domination number), and L the maximum two-limited packing cardinality. A two-limited set meets every closed neighborhood in at most two vertices.

Represent Y by a finite loopless multigraph K with vertex set R (the roots), replacing each edge e=uv by its own internally disjoint marked path of length ell_e >= 3, and attaching arbitrary rooted marked trees to the roots, each by one edge. All vertices and edges of Y are those specified. Parallel threads are allowed; there is no bound on core degrees, cycle rank, thread lengths, or attachment sizes. A loop can also be handled by treating its two incidences separately, provided its path closes to a simple cycle and the two ports are distinct; the loopless statement suffices below.

For each attached tree T_t with attachment vertex t, write B_t for its weighted cover optimum and D_t for the optimum requiring only V(T_t) minus {t}, retaining all rows. Put

    d_r = sum_{branches t at r}(B_t-D_t),
    a_r = max(2-d_r,0),
    n_e = ell_e-3 = 3q_e+s_e,  s_e in {0,1,2},
    w_e = 2q_e+s_e,
    B = 2|R| + sum_t D_t + sum_e w_e.

Form an auxiliary capacitated matching graph M. Root r has degree capacity a_r; all dummy vertices have capacity one. Every auxiliary edge may be used at most once.
* A type-0 thread (s_e=0) gives each endpoint its own private dummy leaf, joined to that endpoint.
* A type-1 thread gives one shared dummy, joined to both endpoints.
* A type-2 thread gives one ordinary edge between the endpoints (retain parallel edges).

Let nu_b(M) be its maximum cardinality b-matching and D*=sum_r a_r - nu_b(M).

**Theorem A (exact restricted dual and equality).** The maximum two-limited packing avoiding all roots is exactly L_0=B-D*. In particular L_0<=L<=W<=B. If D*=0, then W=L=B, with explicit primal and dual certificates. Equivalently, D*=0 holds precisely when for every S subset R,

    sum_{r in S} a_r <= sum_e min(c_e,i_e(S)),                 (1)

where i_e(S) counts endpoint incidences in S, and c_e=2,1,0 for types 0,1,2 respectively. Thus the zero-deficit condition is checkable by a single integral flow. The general D* uses ordinary capacitated matching, also polynomial-time. The exact numerical theorem has no planarity or girth assumption.

**Theorem B (arbitrary multicyclic cores, quantitative additive two).** Let G be a finite simple planar host of girth at least seven, X nonempty, and suppose every vertex outside X has at most two neighbors in X. Suppose G[X] has the representation above. Define

    c(n) = floor(n/15) + 1_{ n mod 15 in {5,7,8,10,11,12,13,14} }.

If D* <= sum_e c(n_e), then gamma_X <= 2 rho_X-1, where distances are measured in the full host. Arbitrary mixtures with other marked components already admitting a connected bonus-slot certificate are allowed: both deficits and net credits add.

In particular, if every root has at least a_r incident threads, additive two holds whenever each type-1 thread has length >=10 and each type-2 thread length >=8; type-0 threads may have any length >=3. This includes *every* subdivision of an arbitrary core of minimum degree at least two with those length restrictions, without a cycle-rank bound, even with arbitrary attached trees. Short exceptional threads may be paid by surplus credits on other threads.

**Corollary C (stronger uniform ratio).** If there are no attached trees, every core vertex has degree >=2, and all thread lengths are divisible by three, put C=|R|+sum_e(ell_e/3-1). Then W=L=2C; C closed neighborhoods cover X, and gamma_X <= floor((3rho_X-1)/2) in the host of Theorem B. More generally the same 3/2 bound holds without attachments whenever no type-1 threads occur and condition (1) holds. Every type-1 thread can instead be charged one singleton in the cover; in the general undecorated equality case gamma_X <= floor((3rho_X-1+m_1)/2), where m_1 counts type-1 threads.

These are restricted analytic candidates for the arbitrary-target girth-seven/eight frontier, not a resolution of the original Cames van Batenburg Q4.1. Independent review and comprehensive priority assessment are pending. They extend beyond the existing marked-pseudoforest and active-branch-separator results: the spine itself may contain arbitrarily many cycles and no active attached branches. The construction is also distinct from the earlier nine-block random-phase criterion (arbitrary exterior ranks, different hypotheses).

## 1. Tree branches and the fixed-root cover

A tree's closed-neighborhood matrix is totally balanced (Farber's strongly chordal characterization). The Fulkerson–Hoffman–Oppenheim balanced-matrix covering theorem, with all-one covering RHS and integral row costs, gives equality of the integer cover optimum and its binary packing dual, including on arbitrary column restrictions with singleton rows. Hence B_t and D_t are the two-limited optima of T_t with t allowed and forbidden respectively. Their difference is zero or one (add a singleton to a restricted cover). If the difference is one, a maximizing packing with t allowed includes t. If it is zero, use a maximizing packing excluding t. This is the same classical tree-duality input as the [rooted branch elimination](unicyclic-rooted-transfer-agent21.md) and [active-branch separator](branch-separator-agent21.md); no unproved multicyclic duality is assumed.

Select every root as a cover center. At each attached branch use a D_t-optimal cover: its omitted attachment vertex is already covered by its root. On a thread u=x_0,x_1,...,x_ell=v, the root centers cover both ports x_1 and x_(ell-1). The remaining n=ell-3 vertices x_2,...,x_(ell-2) form a path, called its interior interval. Partition that interval into consecutive triples and a remainder of s vertices, cover each triple by its middle, and leave the remainder as singleton rows. Its weighted cost is w=2q+s. The complete cover has weighted cost B, proving W<=B.

## 2. Exact port-word calculation

Fix both roots to be absent from the two-limited packing. For a thread let p,q in {0,1} indicate selection of its first and last internal vertices. No other external edges of Y meet its internal vertices. Thus a packing word on the n+2 internal vertices must avoid 111, and there are no further local constraints (the zero root bits at either end do not violate a triple).

The exact maximum number of ones with prescribed port bits is

    w+p+q-lambda_s(p,q),
    lambda_0=0, lambda_1=1_{p=q=1}, lambda_2=1_{p+q>=1}.       (2)

Here w=2 floor(n/3)+(n mod 3). The following words attain all cases. Parentheses with exponent denote concatenation, reversal interchanges the ports, and changing a one to zero preserves feasibility.

* s=0: use (110)^k 11, changing the first and last ones to p,q. Its interior n=3k has at most 2k ones, so this is optimal.
* s=1: length 3k+3. Use (110)^(k+1) for (1,0), its reversal for (0,1), and delete its first one for (0,0). For (1,1) use (110)^k 101. The whole word has at most 2k+2 ones by consecutive triples; with both ports zero the inner 3k+1 positions have at most 2k+1.
* s=2: length 3k+4. Use (110)^(k+1)1 for (1,1), change its last one to zero for (1,0), and reverse for (0,1). For (0,0) use 0(110)^(k+1). The entire word has at most 2k+3 ones; when at least one endpoint is zero the remaining 3k+3 positions have at most 2k+2.

All assertions also hold at k=0, including the length-three thread with no interior interval.

At root r, choose at most a_r incident ports. Independently choose branch packings containing exactly min(d_r,2) active attachment roots and exclude the others. This is possible by the tree duality above. All marked row capacities hold: the root is itself absent, the total selected neighbors are at most two, and each branch attachment row sees no additional selected root. The exact cardinality of this construction is

    B - sum_r(a_r - number of selected ports at r) - sum_e lambda_s(p_e,q_e).     (3)

Conversely, any two-limited packing avoiding the roots with p_r selected ports at r has branch cardinality at most sum_t D_t+min(d_r,2-p_r). Indeed at most 2-p_r attachment vertices may be selected, and only active branches can contribute above D_t. If p_r>a_r, reduce selected ports to a_r, replacing their lost unit contributions with active branch contributions. Equation (2) shows the total penalty lambda never increases on removing ports. The resulting maximum is no smaller. Therefore an optimum can be attained with p_r<=a_r, and (3) is an exact optimization expression for L_0.

## 3. Capacitated matching and Hall equality

Maximizing (3) amounts to maximizing the total benefit p+q-lambda of all threads subject to the root degree capacities. For type 0 this is simply the number of selected incidences; for type 1 it is one whenever either incidence is selected; for type 2 it is one precisely when both are selected. For type 1, dropping one incidence if both are selected does not reduce benefit, and for type 2 a lone selected incidence can be dropped. Thus the auxiliary b-matching graph M represents every useful choice exactly, and every b-matching translates to one. This proves L_0=B-D*.

Zero deficit is equivalent to filling every root's capacity using only unit-benefit incidences (type 0 or type 1, with at most one incidence per type-1 edge): type 2 spends two capacities for one benefit and cannot occur in a zero-deficit assignment. Give source-to-root arcs capacity a_r, root-to-thread arcs capacity one per incidence, and thread-to-sink arcs capacity c_e. The minimum cut obtained by fixing a subset S of roots on the source side chooses for each thread the smaller of c_e and i_e(S). Hence the cut condition for total flow sum a_r is exactly (1); integral max-flow/min-cut proves equivalence. If D*=0, W<=B=L_0<=L<=W gives equality. The equivalence concerns the existence of an optimal dual avoiding all roots, not all possible ways W=L can occur.

Examples: any minimum-degree-two core with all lengths divisible by three satisfies (1). A 4-regular core with every thread of length four also satisfies it: orient each Euler tour, then allocate each type-1 edge to its head, giving indegree two. Mixed short threads may be used whenever the same flow is feasible. With no attachments and no type-1 threads, replace the two adjacent remainder singleton vertices on every type-2 thread by a single closed-neighborhood center (one of the two); the weighted cost stays two. The resulting cover has C=B/2 centers and no singletons.

## 4. Bonus-credit lemma and interior certificates

For clarity, we restate the [connected bonus-slot theorem](bonus-slot-groups-agent18.md) and its proof. Suppose u pairwise disjoint nonempty slots A_i subset X have the property that for every simultaneous choice of one mark per slot, the complement is covered by h centers. Write W'=2h+u. Join two slots in H when some of their representatives conflict (distance at most two in G). Suppose g disjoint groups of slots are each connected in H, and each contains at least three distinct witness marks from its slots, with the union of all witnesses two-limited. Then

    2 gamma_X <= 4 rho_X - 1 + (W'-L) - g.                    (4)

Here external rank<=2 ensures the marked-graph L used above is also the global two-limited optimum. For any two-limited set T, its conflict graph is triangle-free and a minor of G: a conflict triangle would lift to a tree with at most six edges and force three marks into a common neighborhood; suppress each distinct outside two-neighbor connector, retaining direct T edges. There is no conflict path through a third selected mark by two-limitedness. The strict Steinberg–Tovey independence bound gives |T|<=3rho_X-1 when T is nonempty (also true when empty since X nonempty). Let s be the matching deficiency of H. Matching pairs give gamma_X<=(W'+s)/2 by choosing their witnessing representatives independently. A Tutte–Berge barrier S has o(H-S)-|S|=s. At most |S| bonus groups are hit; every intact group lies wholly inside a component of H-S. A component containing j intact groups has >=3j two-limited witnesses, hence packs at least j+1. Each other odd component supplies one mark. These packings combine, so rho_X>=s+g. Substitute and use L<=3rho_X-1 to get (4). In particular g>=W'-L implies the additive inequality by integrality. The argument also covers an empty slot graph.

We now give explicit simultaneous-choice certificates on an interior interval of n vertices. Every listed slot choice leaves the complementary intervals of lengths divisible by three, so each can be tiled by consecutive triples. The listed witnesses belong only to their indicated groups; uncovered singleton slots not belonging to bonus groups need not be witnesses.

* **7-block:** slots {1,4,7} (one group). The complement tiles by two triples. W'=5=w, g=1. The witnesses have no three consecutive marks.
* **5-block:** slots {1} and {2,5}, in one connected group (1 adjacent to 2). The complement tiles by one triple. W'=4=w, g=1. Witnesses {1,2,5} have no triple.
* **12-block:** slots A={1,4,7}, B={8,11}, C={12}. Groups {A} and {B,C}, connected via 11,12. For every choice, the chosen positions are in increasing order and congruent to 1,2,0 modulo three. Their complement tiles by three triples. W'=9, w=8, g=2. Witnesses {1,4,7,8,11,12} have no triple.
* **15-block:** the preceding 12-block followed by a fixed covered triple with no witnesses. W'=11, w=10, g=2. Its final three vertices are witness-free.

For arbitrary n first use floor(n/15) 15-blocks, then the following remainder treatment. Remainder 12 uses a terminal 12-block; remainder 7,10,13 uses a terminal 7-block preceded by the necessary fixed triples; remainder 5,8,11,14 uses a terminal 5-block similarly. In every other case tile by triples plus the final zero, one or two fixed singleton slots. The sum of baseline block weights is exactly w(n), since every nonterminal block has length divisible by three. Every full 15-block contributes one net unit g-(W'-w), as does each special terminal block. Thus the net credit is precisely c(n). The last-three-vertices buffer prevents any consecutive witness triple across block boundaries. Every bonus witness is in the thread interior interval at distance at least two from both core endpoints. Consequently all witness unions across threads and roots are two-limited in Y; a root sees none, and a port row sees at most the nearest interior witness. The same holds in G because exterior rows have rank at most two.

Use these certificates in place of the fixed triple/remainder cover of Section 1. All root centers and branch covers remain fixed, with their singleton rows treated as fixed slots. The new data have weighted cost W'=B+sum_e extra_e and g=sum_e groups_e, so

    W'-L <= D*+sum_e extra_e <= sum_e groups_e = g

whenever D*<=sum c(n_e). Apply (4). This proves Theorem B. Other already certified components may be combined by disjoint slot families and addition of the inequalities; exterior rank at most two ensures their witness unions stay two-limited.

For the length-only corollary, choose a_r arbitrary distinct incidences at each root. Type 0 loses zero and each nonzero-residue edge loses at most one in (2), hence D*<=m_1+m_2. Every type-1 thread with ell>=10 has n>=7 and c(n)>=1; every type-2 thread with ell>=8 has n>=5 and c(n)>=1. This pays the complete deficit. Short nonzero-residue threads need not each supply a credit: the inequality is global. For instance a cubic core of length-ten threads has arbitrary cycle rank; the bonus argument works although its 2-per-root Hall assignment cannot exist using only one port per edge. A core with all length-three threads has D*=0 instead.

In the undecorated equality case with no type-1 threads, pairing the type-2 remainders as above gives B/2 centers covering X. A two-limited set of cardinality B implies B<=3rho_X-1, giving Corollary C. With m_1 singleton remainders, the elementary center count is (B+m_1)/2, proving the stated weaker quantitative refinement.

## 5. Diagnostics, source scope, and next frontier

[Standard-library replay](../sims/port_certificate_agent20.py) independently optimizes the local binary words by a prefix DP and the decorated small graph instances by exact subset cover/packing recurrences. Local replay: **1204 exact local port maxima, 18060 slot-choice checks across 301 lengths, 300 decorated core exact L0 comparisons (24 zero-deficit W=L cases): PASS**, seed 20261203. It checks every specified slot choice of each block, group connectivity and witness union (including block seams). The finite tests are diagnostics; the unbounded theorem is analytic.

Literature context: Bachtler, Krumke, Weiß, *A dual view of Roman Domination: The 2-limited packing problem*, arXiv:2601.19748v2, establishes weak duality and tree strong duality. Fulkerson–Hoffman–Oppenheim, *On balanced matrices*, Math. Programming Study 1 (1974), 120–132 is the classical matrix input. Steinberg–Tovey, *Planar Ramsey numbers*, JCTB 59 (1993), 288–296 provides the strict triangle-free planar bound. Targeted searches on 2026-12-03 for Roman domination / two-limited packing on edge subdivisions returned tree duality and the distinct Roman domination subdivision-number literature, not this port/credit criterion; comprehensive external priority is not established.

The remaining short-thread frontier is substantive: when D*>sum c(n_e), the sufficient test says nothing about the original inequality. The exact L_0 formula suggests allowing selected core marks and optimizing the full boundary-state thread problem, or changing the root-center cover to produce additional flexible witnesses. External ranks above two require controlling witness conflicts with external high rows; our result does not assume these disappear. No original solution count changes.
