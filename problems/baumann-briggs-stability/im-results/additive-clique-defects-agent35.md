# Additive weighted clique-defect packing and disjoint two-label exceptions

Agent 35, independent research, 2026-11-30. Analytic companion to Baumann–Briggs Question 21 and the optimized-layer conjecture; independent review and external priority pending. No new original-problem count.

## Definitions

For a finite simple graph X, write sigma(X) for the optimized maximum-clique-layer slack. In the notation of [the optimized-layer conjecture](optimized-layer-agent20.md), sigma(X)=binom(|X|,2)-E_*(X)-e(X). It satisfies sigma(empty)=0 and

    sigma(X)=max_{Q maximum clique} [D_Q+sigma(X-Q)],
    D_Q=sum_{v outside Q} (|Q minus N(v)|-1).

All summands are nonnegative by maximality of Q. The unrestricted conjecture is c_{omega(X)}(X)<=sigma(X), with c_k the minimum number of monochromatic edges over k-colorings.

## Theorem 1: additive weighted clique defects

Let (T_i,B_i), i=1,...,m, be pairs of vertex sets in X such that each T_i is a clique, and all 2m sets are pairwise disjoint. The sets B_i need NOT be independent. For b in B_i put m_i(b)=|T_i minus N(b)|. Then

    sigma(X) >= sum_i sum_{b in B_i} floor(m_i(b)/2).             (1)

This strengthens the earlier [independent-defect theorem](independent-defect-agent35.md) in three ways: arbitrary B_i, simultaneous disjoint blocks, and weighted missing-neighbor counts. The earlier untruncated weight m_i(b)-1 is false even with one independent B.

**Proof.** Induct on |X|, the empty case being immediate. Choose a maximum clique Q maximizing the number of its vertices in the union of all B_i. Set R=X-Q and d(v)=|Q minus N(v)|-1 for v outside Q.

First account for the surviving vertices b in B_i minus Q. Put k=| (T_i intersect Q) minus N(b)|. If k=0 their weight is unchanged in the residual block (T_i minus Q,B_i minus Q). If k>=1, a unique missing Q-neighbor would necessarily be a vertex of T_i, outside the union of the B_j. Swapping that vertex for b gives a maximum clique with more B-vertices, contrary to the choice of Q. Therefore d(b)>=1, and also d(b)>=k-1. The loss of weight is

    floor(m_i(b)/2)-floor((m_i(b)-k)/2)
      <= ceil(k/2) <= max(1,k-1) <= d(b).

Next account for the vertices Y=B_i intersect Q. Set U={t in T_i minus Q: t misses some y in Y}. Let Z be the vertices of Q minus Y with a nonneighbor in U. All the m_i(y) missing neighbors of each y lie in U, since Q is a clique. As U is a clique, maximality of Q implies |U|<=|Y|+|Z|: replacing every Q-vertex having a nonneighbor in U by U cannot enlarge Q, and those vertices are contained in Y union Z. The number of missing edges from U to Q is at least sum_{y in Y} m_i(y)+|Z|. Consequently

    sum_{t in U} d(t)
      >= sum_{y in Y} m_i(y)+|Z|-|U|
      >= sum_{y in Y} (m_i(y)-1).

For this estimate use only Y_+={y in Y:m_i(y)>=2}, redefining U,Z with Y_+ in place of Y. Vertices of Y outside Y_+ have weight zero and need no charge. Hence the last quantity is >=sum_{y in Y} floor(m_i(y)/2).

All charged vertices for different i are disjoint, and the surviving B charges are disjoint from the T charges. The induction hypothesis on R bounds the remaining weight by sigma(R). Thus D_Q plus sigma(R) bounds the original total weight, and the exact recurrence proves (1). No assumption on clique number, on the number of blocks, or on edges between different blocks is used. Q is chosen afresh at each induction step. QED.

A useful immediate consequence is that any family of vertex-disjoint induced K2+K1 triples has cardinality at most sigma(X), taking T_i as the edge and B_i as its isolated vertex. More generally all vertices missing at least two members of an arbitrary clique can be counted, not merely an independent subset. The lemma is sharp, e.g. an edge and an isolated vertex.

## Theorem 2: any number of disjoint two-label exceptions

Let H be any graph, S any maximum clique of order r, R=H-S, and L(v)=S minus N(v) for v in R. Call vertices with a singleton list private, and all other vertices exceptional. Suppose every exceptional list has size exactly two and the exceptional lists are pairwise disjoint. Then

    c_r(H) <= D_S + sigma(R) <= sigma(H).

In fact c_r(H)<=z+sigma(R), where z counts exceptional vertices whose two private groups have no cross edge.

**Proof.** For each anchor label i let P_i be its private group. Each P_i is independent: an edge inside it together with S minus {i} enlarges S. Initially use distinct colors on S and give every private vertex its unique missing label.

For exception v with list {i,j}, let A=N(v) intersect P_i and B=N(v) intersect P_j. There is no edge between A and B, since such an edge with v and S minus {i,j} gives an (r+1)-clique. If the private groups P_i,P_j have a cross edge, we can obtain one defect block entirely in their union, with clique T of order two and B' of size at least min(|A|,|B|), all missing both members of T. Indeed, if some a in A has a neighbor b in P_j, then b is outside B; take T={a,b} and B'=B. Otherwise choose any cross edge ab of P_i,P_j; its P_i endpoint is outside A, and take T={a,b}, B'=A. Zero minima require no block. Give v the better of its two labels, costing precisely min(|A|,|B|) private conflicts and no anchor conflict.

If P_i,P_j are anticomplete, merge the colors of anchors i and j, give P_i union P_j the freed color, and give v the merged color. The only internal monochromatic edge is the merged anchor pair, because v misses both anchors and the private union is independent.

By pairwise disjointness of exceptional lists, all these operations use disjoint pairs of colors and create no exceptional-exception conflict. All unchanged private labels remain proper. The defect blocks from the cross-edge cases are vertex-disjoint in R. Theorem 1 bounds the sum of their smaller-side costs by sigma(R). The other z cases cost one each. Since every exception has list size two, z<=D_S. This proves the asserted bound.

For G=complement(H), the conjugate clique union associated with the greedy sequence starting at S satisfies every (n,k,t) condition satisfied by G (the capped-sum argument in the problem README). Its edge count is at least the true constrained minimum, so this also proves the coefficient-one actual-excess conclusion for this class. Unlike the prior one-exception and two-adjacent-exception results, the number of exceptions and residual clique number are unrestricted. Repeated/overlapping missing lists remain outside this theorem.

## Computational corroboration and remaining frontier

The [exact checker](additive-clique-defects-agent35.py) enumerates every possible clique T and positive-weight subset B disjoint from it, maximizes the weighted score for each block support, and uses subset packing DP over all disjoint supports. A separate maximum-clique recurrence computes sigma. All 1,252 nonempty graph-atlas graphs (42,901 possible positive-weight supports counted across graphs) and 1,000 seeded random graphs of orders 8–11 (313,011 supports) passed. This is corroboration, not a proof or a priority certification.

Two tempting stronger recurrences failed: a fixed-edge marginal c_2(J)<=c_2(J-{u,v})+number of vertices missing both endpoints is false on the triangle-free graph with edges 09,04,08,01,02,16,25,36,38,37,39,46,45,47,58 for edge 04 (2>0+1); and replacing maximum matching by arbitrary maximal matching in the triangle-free optimized-layer inequality is false on edges 07,01,16,14,13,27,24,37,48,45,57,56,78, where a maximal matching of size 2 gives bound 1 but c_2=2. These are route obstructions, not counterexamples to the optimized conjecture.

Next: handle repeated and overlapping exceptional lists, e.g. by exploiting common label-pair triangle-free induced subgraphs and additive missing-matchings. Theorem 1 needs genuinely disjoint blocks; it does not license charging a shared vertex repeatedly.
