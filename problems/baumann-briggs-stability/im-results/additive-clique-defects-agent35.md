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

For G=complement(H), the conjugate clique union associated with the greedy sequence starting at S satisfies every (n,k,t) condition satisfied by G (the capped-sum argument in the problem README). Its edge count is at least the true constrained minimum, so this also proves the coefficient-one actual-excess conclusion for this class. Unlike the prior one-exception and two-adjacent-exception results, the number of exceptions, their individual list sizes, and the residual clique number are unrestricted. Theorems 4–5 below extend this to certain repeated and overlapping missing lists.

## Theorem 4: a repeated two-label pair, at any maximum anchor

Suppose exactly two exceptions v,w use a given label pair {i,j}, and no other exception uses either label. These two exceptions can be colored, along with anchors i,j and private groups P_i,P_j, using just those two colors at cost at most 2 plus the weight of a witness family supported on P_i union P_j. Hence Theorem 3 extends to arbitrarily many such repeated-pair components mixed with singleton disjoint lists. The two exceptions need not be adjacent.

**Proof.** Write A=N(v) intersect P_i, B=N(v) intersect P_j, C=N(w) intersect P_i, D=N(w) intersect P_j. By maximality of S, A,B are anticomplete, and C,D are anticomplete.

If P_i,P_j are anticomplete, merge their anchors and use the freed color for both private groups as before, giving both exceptions the merged color. The cost is one plus the possible edge vw, at most two.

Otherwise, if there is an edge cb between C and B, use {c,b} as a witness clique for the arbitrary defective set A union D. Indeed c cannot be in A and b cannot be in D, and every vertex of A misses both c (same independent group) and b (A,B anticomplete); every D vertex similarly misses both. Give v color i and w color j, at cost |A|+|D|, entirely covered by the witness. The case of an edge between A and D is symmetric, using colors j,i.

We may now assume U=A union C and V=B union D are anticomplete. If U has a cross edge xy to P_j and V a cross edge x'y' to P_i (x,x' in P_i and y,y' in P_j, with x in U and y' in V), then y is outside V and x' outside U. Use the two disjoint witness blocks

    ({x,y}, V minus {y'}), ({x',y'}, U minus {x}).

They have weight |U|+|V|-2. Assign v color i,w color j, at cost |A|+|D|<=|U|+|V|.

If V is anticomplete to all of P_i but U has a cross edge to P_j, that edge witnesses all of V. Give both exceptions color j. For every y in V adjacent to both exceptions, move y from its private color j to color i: this creates exactly one anchor conflict and no other conflict with private vertices (V is independent and anticomplete to P_i). Vertices adjacent to just one exception retain color j, costing one each. The total is |V| plus the possible edge vw, covered by the witness and the two-unit allowance. The case U anticomplete to P_j is symmetric. If both have no cross edge, any cross edge of P_i,P_j avoids U,V and witnesses their union; the same coloring works.

All operations stay within the pair's palette, and all witness supports lie in its private groups. Thus this component can be combined with any other component using disjoint labels by Theorem 1. QED.

## Theorem 5: overlapping two-label lists of multiplicity at most two

Let S be a maximum clique of H minimizing the sum of degrees of its vertices among all maximum cliques. Equivalently S maximizes D_S, since its size is fixed. Suppose every exception has exactly two missing labels, and each anchor label belongs to at most two exceptional lists. Then

    c_r(H) <= D_S + sigma(H-S) <= sigma(H).

This is a new overlapping-list regime: the exception-label multigraph may contain arbitrary paths and cycles as well as parallel pairs.

**Proof.** Put b=|E|=D_S, and for a private vertex p in P_i write m(p) for its number of missing edges to other private groups. Replacing anchor i by p gives another maximum clique. Minimal degree sum implies deg(p)>=deg(i). Both degrees agree on the other anchors and on the absence of neighbors within P_i (apart from the anchor itself, also a nonneighbor). Comparing their neighbors in the other private groups and in E gives

    m(p) <= |N(p) intersect E| - |{v in E:i not in L(v)}|
         <= |{v in E:i in L(v), p adjacent to v}| <= 2.        (3)

For each exception v with list {i,j}, put A_{v,i}=N(v) intersect P_i and A_{v,j}=N(v) intersect P_j. These two sets are anticomplete. If both nonempty, (3) bounds each size by two: any member of one side misses the entire opposite side. Call an exception zero if the smaller size is zero; light if the smaller size is one; and heavy if both sizes equal two.

The multigraph with labels as vertices and exceptions as edges has maximum degree two. Each parallel pair is an entire isolated component; handle it by Theorem 4, with a two-unit allowance and witnesses on its own private labels. Now consider the simple remaining components.

If v is heavy and w shares label i with v, then w must have a different other label k. Every p in A_{v,i} misses both members of A_{v,j}; thus (3) forces p adjacent to w and all its missing cross edges are already used on P_j. Any q in A_{w,k} would be another missing cross neighbor of p, because the two neighbor sets for w are anticomplete. Hence A_{w,k} is empty. In particular w is zero, with its zero option at k, not i. Thus no heavy edge touches another nonzero edge.

For a heavy edge with a cross edge between its private groups, assign either label, costing two, and use the two-label rectangle witness from Theorem 3, of weight at least two. Such heavy edges use disjoint pairs of labels. If its private groups are anticomplete, merge the anchors and color the union of private groups with the freed color as before, costing one. The neighboring zero exceptions use their other labels, so this merge causes no further conflict.

For a light edge with sizes 1 and 2, assign the size-one label i. Its unique neighbor p in that group misses both vertices of the other group, so by exactly the same saturation argument as above any other edge at i must be zero. Thus this forced choice reserves a label not incident to any other nonzero edge. The remaining light edges have sizes 1 and 1 and form a simple graph of maximum degree two, disjoint from all already reserved labels. Orient each path towards one end and each cycle cyclically, assigning each edge to its head label. This gives distinct labels at cost one per light edge. Heavy labels and forced light labels cannot collide with them.

Finally assign each zero edge to any zero label. No merged heavy label is a zero choice, as proved above. A monochromatic exception-exception edge among simple components must now involve a zero exception. Each zero exception can collide with at most one other exception (label incidence at most two), so the total additional cost is at most the number of zero exceptions. The cost in the simple components is therefore at most their number of exceptions plus the number of nonmerged heavy edges. The witness weights for the latter are at least twice that number. Their support is disjoint from every parallel component and from every other heavy pair, so all these witnesses and the Theorem 4 witness families satisfy Theorem 1 simultaneously. The parallel allowances are exactly their numbers of exceptions. Summing proves the theorem.

The degree-minimizing anchor hypothesis is essential to (3); we do not claim that every maximum anchor has bounded private cross-defect degree. The theorem needs one such minimum-degree-sum maximum clique satisfying the incidence condition, not that every maximum clique does. QED.

## Computational corroboration and remaining frontier

The [exact checker](additive-clique-defects-agent35.py) enumerates every possible clique T and positive-weight subset B disjoint from it, maximizes the weighted score for each block support, and uses subset packing DP over all disjoint supports. A separate maximum-clique recurrence computes sigma. All 1,252 nonempty graph-atlas graphs (42,901 possible positive-weight supports counted across graphs) and 1,000 seeded random graphs of orders 8–11 (313,011 supports) passed. This is corroboration, not a proof or a priority certification. A second [constructive witness checker](disjoint-list-witness-agent35.py) generated 12,000 seeded random multipartite instances with 2–6 groups and arbitrary subsets, of which 1,973 satisfied the pairwise-cross-edge/no-transversal hypotheses; every constructed family passed all clique, disjointness, anticompleteness, and weight checks.

A [constructive coloring checker](overlap-pairs-agent35.py) also checked 250 qualifying minimum-degree maximum anchors from the graph atlas (151 with at least two exceptions) and 1,465 qualifying anchors from 12,000 seeded random graphs (369 with at least two exceptions). These samples did not exercise the heavy-witness branches; the analytic proof covers them. The program checks the degree inequality, orientation, coloring cost and any constructed witnesses.

Two tempting stronger recurrences failed: a fixed-edge marginal c_2(J)<=c_2(J-{u,v})+number of vertices missing both endpoints is false on the triangle-free graph with edges 09,04,08,01,02,16,25,36,38,37,39,46,45,47,58 for edge 04 (2>0+1); and replacing maximum matching by arbitrary maximal matching in the triangle-free optimized-layer inequality is false on edges 07,01,16,14,13,27,24,37,48,45,57,56,78, where a maximal matching of size 2 gives bound 1 but c_2=2. These are route obstructions, not counterexamples to the optimized conjecture.

### Obstruction to a stronger one-step recurrence

The tempting recurrence
`c_r(H) <= max_{Q: |Q|=r}(D_Q+c_r(H-Q))`
is false, even when every residual still has clique number r. Let H be a join of an independent h-set with the independent blow-up of C5 having m vertices per cycle part, where m>=h>=2. Then r=3. In a minimum monochromatic-edge coloring of any independent blow-up, each twin part may be assumed monochromatic: fixing all other colors, its cost is linear in the counts receiving each color, so transferring all vertices to a minimizing color cannot increase it, and processing the parts once suffices.

If the hub color appears on a cycle part, the cost is at least hm; otherwise the cycle uses only two colors and some cycle edge costs m^2>=hm. Giving one cycle part the hub color and two-coloring the remaining four-vertex path attains hm. Every maximum clique consists of one hub vertex and two adjacent cycle representatives. The residual has hub size h-1, two cycle parts of size m-1 and three of size m; the same reasoning gives c_3(H-Q)=(h-1)(m-1) by choosing one reduced cycle part to share the hub color, since every cycle-edge product is >=(m-1)^2. Only the m vertices of the cycle part opposite the selected edge miss two clique vertices, so D_Q=m. Consequently every Q has D_Q+c_3(H-Q)=hm-h+1<hm=c_3(H). The gap h-1 is unbounded, not repairable by choosing a better maximum clique. At h=m=2 exact subset DP also gives c_3=4, sigma=5 and all one-step bounds 3. This does not refute the optimized-slack conjecture: the actual residual slack may exceed its optimal coloring cost.

Next: higher label multiplicity, overlapping lists of size greater than two, and arbitrary repeated pairs. The local repeated-pair argument does not require the degree-minimizing anchor, whereas the path/cycle argument does. Theorem 1 allows overlapping witness cliques under anticompleteness of the associated defective sets, but does not license charging a shared defective vertex repeatedly.
