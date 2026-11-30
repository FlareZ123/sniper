# Additive weighted clique-defect packing and arbitrary disjoint-list exceptions

Agent 35, independent research, 2026-11-30. Analytic companion to Baumann–Briggs Question 21 and the optimized-layer conjecture; independent review and external priority pending. No new original-problem count.

## Definitions

For a finite simple graph X, write sigma(X) for the optimized maximum-clique-layer slack. In the notation of [the optimized-layer conjecture](optimized-layer-agent20.md), sigma(X)=binom(|X|,2)-E_*(X)-e(X). It satisfies sigma(empty)=0 and

    sigma(X)=max_{Q maximum clique} [D_Q+sigma(X-Q)],
    D_Q=sum_{v outside Q} (|Q minus N(v)|-1).

All summands are nonnegative by maximality of Q. The unrestricted conjecture is c_{omega(X)}(X)<=sigma(X), with c_k the minimum number of monochromatic edges over k-colorings.

## Theorem 1: additive weighted clique defects

Let (T_i,B_i), i=1,...,m, be pairs of vertex sets in X such that each T_i is a clique, the B_i are pairwise disjoint, and the union of the T_i is disjoint from the union of the B_i. Allow T_i and T_j to overlap, provided B_i and B_j are anticomplete whenever T_i intersects T_j. The sets B_i need NOT themselves be independent. In particular all T_i may overlap when the union of all B_i is independent. For b in B_i put m_i(b)=|T_i minus N(b)|. Then

    sigma(X) >= sum_i sum_{b in B_i} floor(m_i(b)/2).             (1)

This strengthens the earlier [independent-defect theorem](independent-defect-agent35.md) in three ways: arbitrary B_i, simultaneous blocks (including overlapping witness cliques under the stated anticompleteness condition), and weighted missing-neighbor counts. The earlier untruncated weight m_i(b)-1 is false even with one independent B.

**Proof.** Induct on |X|, the empty case being immediate. Choose a maximum clique Q maximizing the number of its vertices in the union of all B_i. Set R=X-Q and d(v)=|Q minus N(v)|-1 for v outside Q.

First account for the surviving vertices b in B_i minus Q. Put k=| (T_i intersect Q) minus N(b)|. If k=0 their weight is unchanged in the residual block (T_i minus Q,B_i minus Q). If k>=1, a unique missing Q-neighbor would necessarily be a vertex of T_i, outside the union of the B_j. Swapping that vertex for b gives a maximum clique with more B-vertices, contrary to the choice of Q. Therefore d(b)>=1, and also d(b)>=k-1. The loss of weight is

    floor(m_i(b)/2)-floor((m_i(b)-k)/2)
      <= ceil(k/2) <= max(1,k-1) <= d(b).

Next account for the vertices Y=B_i intersect Q. Set U={t in T_i minus Q: t misses some y in Y}. Let Z be the vertices of Q minus Y with a nonneighbor in U. All the m_i(y) missing neighbors of each y lie in U, since Q is a clique. As U is a clique, maximality of Q implies |U|<=|Y|+|Z|: replacing every Q-vertex having a nonneighbor in U by U cannot enlarge Q, and those vertices are contained in Y union Z. The number of missing edges from U to Q is at least sum_{y in Y} m_i(y)+|Z|. Consequently

    sum_{t in U} d(t)
      >= sum_{y in Y} m_i(y)+|Z|-|U|
      >= sum_{y in Y} (m_i(y)-1).

For this estimate use only Y_+={y in Y:m_i(y)>=2}, redefining U,Z with Y_+ in place of Y. Vertices of Y outside Y_+ have weight zero and need no charge. Hence the last quantity is >=sum_{y in Y} floor(m_i(y)/2).

All surviving B charges are disjoint. For removed B charges only blocks with nonempty Y_+ matter; since Q is a clique, it cannot meet two anticomplete B sets, so the active witness cliques T_i are pairwise disjoint. Hence their T charges are mutually disjoint and also disjoint from the surviving B charges. The induction hypothesis on R bounds the remaining weight by sigma(R). Thus D_Q plus sigma(R) bounds the original total weight, and the exact recurrence proves (1). No assumption on clique number or the number of blocks is used; only the indicated anticompleteness is needed for intersecting witness cliques. Q is chosen afresh at each induction step. QED.

A useful immediate consequence is that any family of vertex-disjoint induced K2+K1 triples has cardinality at most sigma(X), taking T_i as the edge and B_i as its isolated vertex. More generally all vertices missing at least two members of an arbitrary clique can be counted, not merely an independent subset. The lemma is sharp, e.g. an edge and an isolated vertex.

## Theorem 2: local obstruction witnesses for a missing clique transversal

Let P_1,...,P_l be disjoint independent sets, l>=2, with at least one cross edge between every pair. Let A_i be a subset of P_i, with no clique containing one member of each A_i. Put M=min_i |A_i|. There is a family of witness blocks satisfying Theorem 1, all within the union of the P_i, with total weight at least

    M-(l-1).                                                   (2)

In fact all charged vertices can be chosen to miss at least two members of their respective witness clique; only the unweighted count is needed. If M=0 take the empty family.

**Proof.** Work in the induced graph on the P_i. Choose a maximum clique Q, maximizing secondarily its number of vertices in the union of the A_i. Write k=|Q|<=l. Because the P_i are independent Q has at most one vertex in each group.

If k=l, some represented group j has its representative q_j outside A_j, since no all-A transversal exists. Each a in A_j misses q_j; if it missed no other member of Q, swapping q_j for a would increase the secondary maximum. Thus (Q,A_j) gives weight at least |A_j|>=M.

Now suppose k<l. Choose an omitted group j. All vertices of A_j miss at least one member of Q by maximality. Partition A_j into the bad set (at least two missing members) and private buckets B_i (exactly one missing member q_i of Q). Here i runs over represented groups.

**Case 1: a private bucket B_i has an edge ab to P_i**, with a in B_i and b in P_i. Let C_i consist of vertices of P_i adjacent to every vertex of Q minus {q_i}. It includes q_i. Every x in C_i is nonadjacent to a, for otherwise (Q minus {q_i}) union {x,a} is a larger clique. Thus b is outside C_i. Take the two disjoint witness blocks

    (Q, (A_i minus C_i) minus {b}),
    ({a,b}, (A_i intersect C_i) minus Q).

Every vertex of the first defective set misses q_i (own group) and some other Q member. Every vertex of the second misses a by the preceding argument and b by independence of P_i. The blocks really are disjoint: a lies in the omitted group; b is outside C_i and Q and was explicitly removed from the first defective set; at most q_i was removed from the second. Their combined weight is at least |A_i|-2>=M-2. Since all pairs P_i,P_j have a cross edge, k>=2; hence k<l implies l>=3 and M-2>=M-(l-1).

**Case 2: no private bucket B_i has any edge to P_i.** Take Q as the witness clique for the bad set in A_j. For each nonempty bucket B_i, choose any cross edge x_i y_i with x_i in P_i, y_i in P_j, and use it as witness for B_i. Every vertex of B_i misses x_i by assumption and y_i by independence of P_j (y_i cannot itself belong to B_i because x_i y_i is an edge). Remove all chosen y_i from all defective sets, including the bad set, to ensure every witness clique is disjoint from the union of the defective sets. This discards at most k vertices. All the remaining defective sets are disjoint subsets of the same independent group A_j, so the overlapping-witness condition in Theorem 1 is automatic. Their total size is at least |A_j|-k>=M-(l-1). QED.

The bound depends only on the list size l, not on the number of ambient vertices or their clique number. It is an explicit witness construction rather than an appeal to the optimized slack of an induced subgraph (which need not be monotone under induced deletion).

## Theorem 3: arbitrarily many exceptions with disjoint lists of arbitrary sizes

Let H be any graph, S any maximum clique of order r, R=H-S, and L(v)=S minus N(v) for v in R. Call vertices with a singleton list private, and all other vertices exceptional. Suppose the exceptional lists are pairwise disjoint (each may have arbitrary size >=2). Then

    c_r(H) <= D_S + sigma(R) <= sigma(H).

**Proof.** For each anchor label i let P_i be its private group. Each P_i is independent: an edge inside it together with S minus {i} enlarges S. Initially use distinct colors on S and give every private vertex its unique missing label.

For exception v with list I, put A_i=N(v) intersect P_i for i in I. There is no clique transversal of the A_i, since such a transversal with v and S minus I gives an (r+1)-clique. If some two private groups P_i,P_j within I are anticomplete, merge the colors of anchors i and j, give P_i union P_j the freed color, and give v the merged color. The only internal monochromatic edge is the merged anchor pair, because v misses both anchors and the private union is independent. This costs one <= |I|-1.

Otherwise all private groups have pairwise cross edges. Give v the label minimizing its private-neighbor count M=min_i |A_i|, so its cost is exactly M, with no anchor conflict. Theorem 2 constructs witness blocks of weight at least M-(|I|-1). All lie in the corresponding union of private groups. By pairwise disjointness of exceptional lists, witness families for different exceptions have disjoint support, so their union satisfies Theorem 1 even when witness cliques overlap within a family. Their total weight is at most sigma(R). The coloring operations also use disjoint palettes and create no exceptional-exception conflict. Summing costs gives at most sigma(R)+sum_v (|L(v)|-1)=sigma(R)+D_S.

For two-label lists the earlier sharper rectangle argument improves the budget: if P_i,P_j have a cross edge, the neighbor sets A_i,A_j are anticomplete. If some a in A_i sees a b in P_j, the edge ab is a witness for all A_j. Otherwise any cross edge ab of P_i,P_j witnesses all A_i. The witness weight is at least min(|A_i|,|A_j|), with no one-unit loss. Thus when all lists have two labels the stronger bound c_r(H)<=z+sigma(R) holds, where z counts exceptions whose private groups are anticomplete.

For G=complement(H), the conjugate clique union associated with the greedy sequence starting at S satisfies every (n,k,t) condition satisfied by G (the capped-sum argument in the problem README). Its edge count is at least the true constrained minimum, so this also proves the coefficient-one actual-excess conclusion for this class. Unlike the prior one-exception and two-adjacent-exception results, the number of exceptions, their individual list sizes, and the residual clique number are unrestricted. Repeated/overlapping missing lists remain outside this theorem.

## Computational corroboration and remaining frontier

The [exact checker](additive-clique-defects-agent35.py) enumerates every possible clique T and positive-weight subset B disjoint from it, maximizes the weighted score for each block support, and uses subset packing DP over all disjoint supports. A separate maximum-clique recurrence computes sigma. All 1,252 nonempty graph-atlas graphs (42,901 possible positive-weight supports counted across graphs) and 1,000 seeded random graphs of orders 8–11 (313,011 supports) passed. This is corroboration, not a proof or a priority certification. A second [constructive witness checker](disjoint-list-witness-agent35.py) generated 12,000 seeded random multipartite instances with 2–6 groups and arbitrary subsets, of which 1,973 satisfied the pairwise-cross-edge/no-transversal hypotheses; every constructed family passed all clique, disjointness, anticompleteness, and weight checks.

Two tempting stronger recurrences failed: a fixed-edge marginal c_2(J)<=c_2(J-{u,v})+number of vertices missing both endpoints is false on the triangle-free graph with edges 09,04,08,01,02,16,25,36,38,37,39,46,45,47,58 for edge 04 (2>0+1); and replacing maximum matching by arbitrary maximal matching in the triangle-free optimized-layer inequality is false on edges 07,01,16,14,13,27,24,37,48,45,57,56,78, where a maximal matching of size 2 gives bound 1 but c_2=2. These are route obstructions, not counterexamples to the optimized conjecture.

Next: handle repeated and overlapping exceptional lists, e.g. by exploiting common label-pair triangle-free induced subgraphs and additive missing-matchings. Theorem 1 allows overlapping witness cliques under anticompleteness of the associated defective sets, but does not license charging a shared defective vertex repeatedly.
