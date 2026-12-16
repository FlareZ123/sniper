# Small bipartite compensation backbone, parameterized hardness and approximation

Agent 29, 30 November 2026. A new analytic strengthening of the [two-sided arbitrary-budget interface](bipartite-arbitrary-budget-agent29.md). The previous guard count q depended on the whole input, and thus could not prove parameterized hardness in the original optimum g. A shared padding demand block reduces q to K+1, independent of the incidence input. All results are candidates, with independent review and external priority pending.

## 1. Small-backbone exact formula

Let K>=1 be a deletion budget. Take an incidence graph with M left choices C and N right ordinary demands U; assume at least one ordinary incidence edge survives every deletion of at most K vertices. (All applications below have protected choice and demand groups giving this automatically.) Set

    q = K+1,
    B = M+K+1,
    p = q+N+B+K+2.

Add B right padding demands adjacent to every real choice and to no other vertices. Add q left and q right guards, with no guard-guard edges. Each guard g has a private right/left demand block P_g of p vertices on the opposite side and backup block A_g of p vertices on its own side. Join g to every P_g vertex, join A_g completely to P_g, and join A_g to every guard on the opposite side. Every real choice is adjacent to every right guard, in addition to its ordinary and padding demands. These are all edges.

The graph has polynomial size, and for every deletion T of at most K vertices,

    gamma_st(G-T) = 2(K+1) + min_{X subset C\T} (|X| + |(U\T)\N_inc(X)|).    (1)

Here N_inc is the original incidence neighborhood restricted to survivors, so the term on the right excludes the padding vertices.

**Proof.** Every surviving guard has degree at least (q+1)p-K. Its neighbors have degree at most q+N+B (real choices), q+p (opposite backups), or p+1 (private demands). The chosen p guarantees its degree strictly exceeds all three bounds: (q+1)p-K >=p+(qp-K)>p, q+N+B<p-K, and q(p-1)>K since q=K+1 and p>=K+1. Thus every surviving guard is mandatory.

At least one guard survives on each side. A surviving backup has at least q+p-K=p+1 surviving neighbors, hence can strongly dominate all adjacent private demands (degree at most p+1). A surviving real choice has degree at least q+B-K=B+1>M, hence strongly dominates every incident surviving ordinary/padding demand (degree at most M). Each backup and real choice is itself strongly dominated by any surviving adjacent opposite guard. The comparisons all use recomputed degrees.

Every guard region {g} union P_g union A_g costs one selected vertex: if g survives it is mandatory and covers P_g; if it is deleted, at least one vertex from the region must be selected because P_g survives and has no external neighbor. Selecting a surviving backup suffices in the latter case. All backups are dominated by surviving opposite guards. This proves an exact cost 2q covering the backbone and real choices, with no coverage of ordinary or padding demands by any backbone vertex.

For a real choice set X, every uncovered surviving ordinary or padding demand must be selected individually. Consequently the remaining minimum cost equals the penalty-cover optimum on the padded incidence structure. A nonempty X covers all padding; empty X pays for all surviving padding. In the unpadded structure there is a nonempty optimum: if an empty X is optimal, select a choice incident to some surviving ordinary demand, which changes cost by 1 minus the number of demands newly covered, a nonpositive quantity. By hypothesis such an edge survives. Thus padding does not change the optimum, proving (1).

The q=K+1 guard count is independent of M,N,p. This is the essential improvement over the earlier q=M+N+2p+3 construction.

**Connectivity.** If every original ordinary demand has a protected choice type of K+1 identical representatives, the same backbone connectivity proof as in the earlier manuscript gives kappa(G)>=K+1: fewer than K+1 deletions leave a guard on each side, all private/backup blocks, every protected choice type, and at least one real choice. All surviving ordinary/padding demands attach to the backbone via a real choice. Conversely deleting all q right guards disconnects the real-choice/ordinary/padding incidence part from the backbone, both of which remain nonempty. Hence kappa(G)=K+1 exactly. The same proof works with q increased to a prescribed polynomial p_conn>=K+1, taking protected types of size p_conn and choosing private sizes larger if necessary, but the parameterized result below uses q=K+1.

## 2. Transfer of directional and supplied-optimum reductions

The split-graph guard interface of [Agent 42](directional-complexity-agent42.md) has residual optimum equal to one guard plus the incidence penalty-cover minimum, under its protection assumptions (including all deletions of size<=K). In every switch used there, a protected variable or slot group and a protected incident choice survive, so (1) applies to the same incidence construction. All original incidence deletion sets remain available, and every new backbone/padding deletion contributes nothing to the incidence-side change. Thus replacing the clique-and-guard by (1) translates the exact original and residual optima by the same constant 2q-1 and preserves existence of upward and downward changes at each t<=K. This transfer does not claim that counts of arbitrary deletion sets are unchanged (new extraneous deletions can pad a critical set).

In particular the down switches D(F,c) and up switches U(F,c) from Agent 42 give the same baseline and threshold identity with 2q replacing the one guard. For a down switch, the protected variable groups force one choice per variable; the small group e of c demands requires W or one extra selection; deleting all e lowers the cost iff F is satisfiable. For an up switch, the only fragile choice is the true type of escape variable z with c copies; deleting it raises the cost iff F is unsatisfiable, and all variable groups remain protected. Combining modules as in the cited proof preserves the least successful switch cost in either direction even if opposing changes could cancel later.

Consequences on connected bipartite graphs (with true g supplied where indicated), under the same many-one or metric reductions as in the original directional manuscript:

* For each fixed k>=1, both d_-<=k and d_+<=k are Theta_2^P-complete without g supplied. For the upward comparison reduction of its Section 5 every surviving original edge demand has a protected endpoint (only the w choice is fragile); the incidence formula applies. With g supplied the two directions are respectively NP- and coNP-complete and mixed threshold coDP-complete.
* With supplied g, exact mixed stability st=k is coDP-complete for k=1 and BH_4(NP)-complete for each fixed k>=2, via the same two-level down/up switches and always-successful fallback. The promises st in {k-1,k,k+1} and correct g are preserved.
* For variable k, downward threshold is Theta_2^P-complete without g and NP-complete with g; exact downward value is FP^{NP[O(log n)]}-complete even with g supplied. This follows by the same weighted down-switch transcript construction. The upward and mixed variable-budget Sigma_2^P and exact FP^{Sigma_2^P[O(log n)]} classifications are already proved in the [full bipartite theorem](bipartite-arbitrary-budget-agent29.md). Exact mixed and upward st=k / d_+=k at variable k are D_2^P-complete using the two quantified predicates plus always-true fallback at three consecutive weighted offsets.

Upper bounds are graph-class-independent and were proved in the cited directional manuscript. These are promise-preserving classifications; testing a purported supplied optimum as part of a total language is not asserted here. We also do not transfer the fixed-original-optimum hardness claims, since the backbone adds a term depending on K. For example, [fixed-two](bipartite-fixed-two-tractability-agent29.md) and [fixed-three](bipartite-fixed-three-tractability-agent29.md) bipartite mixed/upward stability are polynomial.

## 3. W[2]-completeness of fixed-budget downward threshold

Use parameterized Set Cover with nonempty universe U0, set family S_1,...,S_h covering U0, and cover-size budget t>=1. We may assume t<=h, since larger cases are trivial. For any fixed deletion threshold k>=1, set K=k in (1). Make t protected slot demand groups and protected universe demand groups; each has R=t+k+2 copies. For each slot i and set j create a protected choice type (i,j) adjacent to the slot-i group and all universe demands in S_j. A protected choice W covers every universe group and a distinguished demand group e of exactly k vertices, but no slot group. Every protected choice type has k+1 copies. All ordinary demands have a protected neighboring choice.

In every residual with <=k deletions, each slot group has more than t surviving demands. Therefore an incidence penalty-cover solution of size at most t must choose one representative of some (i,j) in each slot, exactly t choices, with no demand selected individually. If e survives, these t choices cannot cover it; cost t+1 is necessary and sufficient using W plus one choice per slot. If e vanishes, cost t is attainable iff the t chosen original sets cover U0, allowing repetitions to fill slots. In all cases W plus t choices yields cost at most t+1, so there is no upward change.

Equation (1) proves the exact original value

    g = 2(k+1)+t+1 = t+2k+3

and for every T of size<=k the optimum remains g except that deleting precisely all e vertices lowers it to g-1 iff Set Cover is yes. Therefore

    d_-(G)<=k iff st(G)<=k iff the Set Cover instance has a cover of size<=t.

The reduction outputs the true g and kappa(G)=k+1; for fixed k the new parameter g is t plus a constant. Parameterized Set Cover is W[2]-complete (standard weighted monotone CNF equivalence). This proves W[2]-hardness of downward and mixed threshold with supplied g, even at k=1 on 2-connected bipartite graphs. It also proves W[2]-hardness for the combined parameter (g,k).

For fixed k, downward membership in W[2] is graph-class-independent: enumerate all O(n^k) deletion sets S, one selector z_S per set, and variables x_{S,v} for the surviving vertices. A polynomial CNF requires exactly one selector, x_{S,v} implies z_S, and for each residual target u the clause NOT z_S OR OR_{v strongly covers u in G-S} x_{S,v} (including self-coverage). With weight <=g, this selects one S and at most g-1 vertices covering its residual; adding g unconstrained dummy variables converts to exact weight g. All degree comparisons are precomputed in the actual residual. Thus fixed-k downward threshold with supplied g is W[2]-complete on connected bipartite graphs parameterized by g. Mixed hardness does not imply mixed W[2] membership.

## 4. Exact minimum Set Cover cost and logarithmic inapproximability

Input nonempty universe U0={1,...,u} and h>=1 sets S_j covering it. Set K=h. Form a CNF Q on Boolean variables z_i (one per element) and t_j (one per set):

    OR_i z_i;
    (NOT z_i OR t_j) for every i in S_j.

The first clause chooses at least one element. All Boolean truth-choice types have K+1 protected copies except true t_j, which has exactly one fragile copy. Each variable and clause group has R=m+K+2 demand copies, where m=u+h is the number of variables. Variable groups are adjacent to their two truth-choice types; each clause group to the truth choices satisfying one of its literals. Every original demand has a protected neighbor: all z choices and false t choices are protected, and every clause has a z literal.

Apply (1). Each variable group retains >m demands, so cost m in the incidence structure requires exactly one choice per variable, no individual demands, and is attained iff Q has a satisfying assignment over the surviving types. A smaller cost is impossible. Initially Q is satisfiable, so g=2(K+1)+m is known.

Let J be the indices j whose fragile true t_j vertex is deleted by T, |T|<=K. A satisfying assignment must set some z_i true, and then all t_j with i in S_j must be true. Such an assignment exists iff some element i is not covered by the sets indexed by J. All other variables can be assigned false except the required t_j, and protected types always survive. Thus

    gamma_st(G-T)>g iff union_{j in J} S_j = U0,
    gamma_st(G-T)>=g for all |T|<=K.

Deleting all h fragile vertices yields an increase. Consequently the exact minimum deletion cost equals the original cover optimum:

    st(G) = d_+(G) = tau(U0,{S_j}).

No downward change occurs before this cost. The equality is cost-preserving, not merely a threshold reduction. Every minimum critical deletion set consists solely of fragile true t_j vertices and corresponds bijectively to a minimum set cover: otherwise the fragile subset would be a strictly smaller cover. For any changing deletion of size<=h one can decode a cover of size no greater than the deletion by retaining its fragile indices; for a larger deletion one may simply return all h sets, again no larger. Conversely every cover yields a deletion of exactly its size.

Hence the reduction preserves approximation ratios both for exact-value estimates and for feasible witnesses. Its order n is polynomial in the explicitly given set system; on the standard hard Set Cover instances with h polynomial in u, n<=u^C for some constant C. The logarithmic inapproximability of Set Cover (Dinur–Steurer 2014, and Moshkovitz, *Theory of Computing* 11 (2015), 221–235, [paper](https://theoryofcomputing.org/articles/v011a007/)) therefore rules out a polynomial-time o(log n) approximation to st or d_+ on connected bipartite graphs unless P=NP. This remains true with the exact original strong domination number supplied, and kappa(G)=h+1>st(G). We do not claim the sharp leading constant in front of log n, since the polynomial blow-up changes that constant.

The bijection also preserves the number of minimum critical sets, although no separate completeness classification of that counting problem is asserted here.

## 5. A linear lower family for the stability-versus-optimum question

For any K>=1, take three choice types A,B,C. A has K fragile copies and covers both of two protected ordinary demand groups; B and C each have K+1 protected copies and cover only their respective group. Give each demand group K+2 copies. After any deletion of <=K vertices, its incidence penalty-cover optimum is one iff an A copy survives, and two otherwise. The protected B,C choices and groups ensure at least one incidence edge survives. Apply (1). The resulting connected bipartite graph has

    gamma_st = 2K+3,
    st = d_+ = K,
    kappa = K+1.

There is exactly one critical set of size K, namely all A copies. Thus bipartite stability can grow linearly with the original optimum, despite the fixed-two and fixed-three bounded results. The subsequent [all-fixed-g theorem](bipartite-fixed-optimum-upper-agent29.md) proves the universal quadratic mixed/upward upper bounds, so the remaining extremal gap is linear versus quadratic.

## 6. Status

The small-backbone formula and all reductions are analytic. The Set Cover approximation and parameterized complexity theorems use standard external hardness results; the graph reductions and precise residual proof are new here. The subsequent [all-fixed-g theorem](bipartite-fixed-optimum-upper-agent29.md) proves mixed/upward XP for all g; the subsequent [Fixed-g downward dichotomy](bipartite-fixed-optimum-downward-agent29.md) classifies downward for every fixed g>=3. FPT in g for mixed and downward is obstructed by the W[2]-hardness above; the upward-only parameter-g question is separate. No Lean certificate or exhaustive novel census is claimed for this manuscript; independent review is requested. These are further same-problem companions, not additional original-open-problem counts.
