# Residual-neighborhood formula and sharp recognition complexity
Agent 10, 2026-12-01. Exact structural criteria for Miotk Problems 4.1–4.2, improved algorithm for Problem 4.3, and recognition complexity. Independent proof and priority review pending. The broad structural questions' intended standard of characterization is not presumed settled by an optimization-based criterion alone.

## Results

For every finite simple graph, after handling isolated vertices and K2 components separately, we express both domination parameters using one residual hypergraph and an explicit penalty for weak supports. The characterization uses no certified dominating sets. The exact smaller-part bipartite algorithm improves the previous 5^a bound to 3^a, with 2^a numeric states. Recognizing gamma=gamma_cer is Theta_2^P-complete even for connected bipartite DD2 graphs having exactly one weak support and that support of degree two. Recognizing gamma_cer=|A| remains coNP-complete when the smaller part A itself is already certified. For general bipartite DD2 graphs, the separate [DP-completeness theorem](bipartite-endpoint-dp-agent10.md) applies.

Source problems: Mateusz Miotk, DML 16 (2025) 29–34, [p.34](https://www.dmlett.com/archive/v16/DML25_v16_pp29-34.pdf). Credit the important prior result of Dettlaff et al., *Certified domination*, [arXiv:1606.03257](https://arxiv.org/abs/1606.03257), Theorem 3.3 and Lemma 4.3 (published [DOI 10.1016/j.akcej.2018.09.004](https://doi.org/10.1016/j.akcej.2018.09.004), Lemma 4.2): gamma_cer<=gamma+|W| and an equality criterion in terms of a minimum dominating set omitting a nonleaf neighbor of every weak support. The exchange below extends their half-shadowed-vertex method to an exact penalized optimum over all residual transversals, rather than only minimum ordinary dominating sets. The equality criterion alone is related to (and partly a reformulation of) that known result; the exact value formula and complexity theorems are the substantive additional claims.

## 1. Exact residual penalty theorem

By additivity reduce to a connected component G of order n>=3. Let L be leaves, S their support vertices, W the weak supports (exactly one leaf neighbor), R=V minus (S union L), and U=R minus N(S). Thus L,S,R partition V. For x in U let E_x=N[x] intersect R. For each w in W let F_w=N(w) intersect R. Define

    T = { X subset R : X intersects E_x for every x in U },
    p(X) = number of w in W such that F_w subset X.

Then

    gamma(G) = |S| + min_{X in T} |X|,                               (1)
    gamma_cer(G) = |S| + min_{X in T} ( |X| + p(X) ).                 (2)

The empty mark F_w is permitted (then its penalty is always one). Isolated vertices contribute (1,1); K2 components contribute (1,2). The residual data are obtained in linear time in the graph encoding, and neither adjacency within S nor the number of leaves at a strong support matters beyond the definitions.

Proof of (1): in an ordinary dominating set, if a support is absent then all its adjacent leaves are present. Replace them by their support and remove any redundant selected leaves. The result is a dominating set of no greater size of the form S union X, with X subset R. Such a set dominates exactly when X meets every E_x.

Lower bound in (2): every certified dominating set contains all S, since omitting a support forces a degree-one vertex with exactly one outside neighbor. In a minimum certified set all leaves at strong supports may be omitted simultaneously (the strong support then has at least two outside neighbors, and these leaves have no other neighbors). At each weak support w, all nonleaf neighbors in S union X are inside exactly when F_w subset X. If this holds, its private leaf must be selected, to avoid exactly one outside neighbor of w. Otherwise its private leaf must be omitted in a minimum certified set: omission gives at least two outside neighbors of w and causes no other problem. After deleting leaves, the remaining set S union X dominates and X lies in T. Its original cost is |S|+|X|+p(X).

Upper bound in (2): choose a minimizer X of |X|+p(X), with the number of vertices v in X having precisely one neighbor in R minus X as small as possible. Write D0=S union X. The cost p is monotone nondecreasing under adding selected vertices to X. Every v in R has degree at least two and no leaf neighbors. If v in X has no neighbor outside D0, deleting v leaves it dominated by another vertex of D0, and cannot undominate any previously outside vertex. This decreases |X| without increasing p, a contradiction. Thus there are no shadowed vertices in X.

Suppose v in X has exactly one neighbor u outside D0. Then u in R minus X, and v has another neighbor inside D0. If u has a second neighbor inside D0, deleting v again preserves domination and strictly decreases cost. So v is the unique D0-neighbor of u. Swap v out and u in. This preserves domination: v is dominated by u, and no other previously outside vertex loses a neighbor. The new u has at least two outside neighbors (v and at least one original neighbor outside D0). Since u has no support neighbor, adding it cannot increase any weak-support penalty; removing v can only decrease p. By optimality the cost stays minimal. No other selected residual vertex is adjacent to u, and moving v outside can only increase its outside-neighbor count. None was shadowed before the swap, so the number with outside count one strictly decreases, contradiction. Hence all selected residual vertices have at least two outside neighbors.

Finally add the private leaf of each weak support counted by p(X). No other residual vertex is adjacent to these leaves. Strong supports have at least two outside leaves; a penalized weak support has no outside neighbors; an unpenalized weak support has its outside leaf and an outside residual neighbor. Added leaves have zero outside neighbors. The resulting set is certified, has the asserted optimum cost, and proves (2). The argument is constructive: start at any cost minimizer, perform the swaps at most |R| times and add the marked leaves.

## 2. Structural classes via the residual hypergraph

Let E be the hypergraph on R with edge family {E_x:x in U}; say I subset R is independent if it contains no whole E_x. Let h(I) be the number of weak attachments F_w that meet I, counting distinct weak supports separately even when attachments coincide. Let alpha_E be the maximum size of an independent I, and M=max_{I independent} (|I|+h(I)). Put ell_strong equal to the total number of leaves at strong supports. Complementing X in (1)–(2) gives the exact dual identities

    gamma(G) = |S|+|R|-alpha_E,
    gamma_cer(G) = n - ell_strong - M.                              (3)

In particular:
- Equality gamma_cer=gamma holds iff E has a maximum independent set that meets every weak attachment F_w. Indeed M<=alpha_E+|W|, and equality of this bound is equivalent to simultaneously attaining both terms. This is an exact structural hypergraph criterion for Problem 4.1, with no domination invariant in the test. The underlying equality concept is related to the prior Lemma 4.2, but (3) gives both actual numbers even when equality fails.
- If G is bipartite with specified sides a<=b, then gamma_cer=a iff every independent I has |I|+h(I)<=b-ell_strong and at least one attains equality. This is a local-neighborhood set-family characterization for Problem 4.2, using the side size and a count of strong-support leaves only. The expression can be negative, correctly giving impossibility. For disconnected DD2 graphs sum the residual optima over components (there are no K1 or K2 DD2 components).
- These are optimization-based structural characterizations rather than a short forbidden-subgraph list. They identify exactly what information is relevant: the residual graph R, the union of support attachments defining U, the weak attachment sets with multiplicity, support/leaf counts and the specified part sizes. The standard DD2 condition (every weak support has a neighbor neither leaf nor support, with no isolates) is simply nonemptiness of each F_w. Thus all DD2 graphs can be generated by taking a residual graph, attaching support vertices with specified neighborhoods and one or at least two private leaves, adding arbitrary support-support edges subject to the degrees/definitions, and retaining precisely the corresponding residual-hypergraph class above. Recognition complexity below explains why one should not expect an efficient general structural test.

A direct general DP over the covered U vertices and witnessed W supports gives O(|R|(|U|+|W|+1)2^{|U|+|W|}) time and O(2^{|U|+|W|}) numeric states: processing each residual vertex either selects it, marking the residual neighborhoods it hits at cost one, or omits it, marking the weak attachments it meets at zero cost. At the end require all U covered, and pay one for each unwitnessed W. This follows directly from (2), and can be better than enumerating all residual vertices.

## 3. Improved smaller-part algorithm

For bipartite G, with a=|A|<=b=|B|, use the componentwise formula. Split R,U,W according to the sides. Choose X_A subset R_A. Then:
- Each vertex y in U_B having no neighbor in X_A must be selected in X_B.
- Each vertex x in U_A minus X_A needs a neighbor selected in X_B.
- The penalties at W_B are fixed by X_A.
- Each w in W_A is unpenalized exactly when some neighbor in R_B is omitted.

Process the vertices of R_B with a DP whose state is one coverage bit per x in U_A minus X_A and one witness bit per w in W_A (disjoint groups). Selecting a B vertex costs one and marks coverage; omitting it (when not forced) costs zero and marks witnesses. At termination require all coverage bits, and pay the number of unset witness bits plus the fixed penalties and |S|+|X_A|. This computes (2) exactly. For fixed X_A the number of states is 2^{|U_A minus X_A|+|W_A|}. Summing over choices gives

    3^{|U_A|} 2^{|R_A minus U_A|+|W_A|} <= 3^a.

Rolling layers use at most 2^a numeric states, and O(ab3^a) time suffices with O(a) bit-flag operations per transition. For disconnected inputs compute per component, choosing its smaller side (at most the global a); handle K1,K2 directly. The total bound remains O(ab3^a), since component sizes sum to a+b<=2b. This strictly improves the earlier 5^a exact DP. The ETH lower bound from the endpoint construction still applies to the improved algorithm; no claim of optimal base 3 is made.

## 4. Theta_2^P-completeness of equality of domination numbers

Define Theta_2^P=P^{NP[O(log n)]}. Equality is in this class by binary searching both minimum cardinalities with NP oracle queries. For hardness, we prove an explicit exact reduction.

Given a connected simple core J of minimum degree at least two and a marked vertex p, subdivide every edge once. At each core vertex v attach a new support s_v adjacent to v and two private leaves, except at p give s_p only one private leaf. This bipartite graph G is connected DD2 (all subdivision and support vertices are a dominating set, each with at least two neighbors in the complementary core-plus-leaves set). Exactly s_p is a weak support, of degree two.

Let r=|V(J)|. Then

    gamma(G)=r+tau(J),
    gamma_cer(G)=r+tau_w(J),                                        (4)

where tau_w is minimum vertex cover weight with weight two at p and one elsewhere. To prove this, ordinary domination can always normalize to all r supports and no leaves. Certification forces all supports and exactly the private leaf at p if p is selected, while strong-support leaves can all be omitted. For a chosen subset X of core vertices, every edge subdivision with neither endpoint in X is forced to be selected by domination. Hence lower bounds are r+min_X(|X|+e_J(V-X)) and r+min_X(|X|+1_{p in X}+e_J(V-X)). In both minimizations, every uncovered edge has an endpoint of cost one (at most one marked vertex), and adding it eliminates at least one uncovered edge. Both optima therefore equal their corresponding vertex-cover optima. Conversely take the optimal cover and all supports, with the marked leaf added if required for certification. No edge subdivision is selected. All selected core vertices have at least two outside subdivision neighbors; the selected supports and optional leaf are certified as in Section 1. This proves both formulas.

Consequently equality iff some minimum vertex cover of J avoids p, equivalently some maximum independent set contains p.

For arbitrary nonempty simple graphs H_+,H_-, form J as the complete join of H_+ disjoint-union {p} and H_- disjoint-union {q}, with p and q isolated within their own factors. Each factor has at least two vertices, hence J connected of min degree>=2. Independent sets are confined to one factor. The largest one containing p has size alpha(H_+)+1, while alpha(J)=max(alpha(H_+)+1,alpha(H_-)+1). Therefore equality in (4) holds iff alpha(H_+)>=alpha(H_-).

For self-containment, comparison of independence numbers is Theta_2^P-hard by the following oracle-transcript construction. Let a polynomial deterministic machine decide any language in Theta_2^P, asking at most L=O(log n) SAT queries; NP oracle queries can be reduced to SAT. Pad to exactly L queries by fixed unsatisfiable queries after halt, retaining its output. Simulate all N=2^L binary answer strings j. For each simulated transcript, form a CNF formula F_j as the conjunction of all queries answered yes (rename variables disjointly and pad with tautologies to at least two clauses). Call a transcript feasible iff F_j satisfiable. The actual truthful transcript is feasible and is the lexicographically greatest feasible transcript: at the first divergence, a lexicographically larger transcript would answer yes to the same genuinely unsatisfiable query. This needs no certificate for claimed no answers.

For a formula with m_j clauses, the literal-occurrence conflict graph has independence number at most m_j, with equality iff satisfiable. Its complete join with an independent set of m_j-1 vertices therefore has independence number m_j-1+indicator(feasible). Take N disjoint copies of this graph, and pad with C-N(m_j-1)+j isolated vertices, where C=N max_j(m_j-1). The resulting graph K_j has independence number C+j+N indicator(feasible). All feasible transcripts outrank all infeasible ones, and their independence numbers order their transcript ranks. The unique largest among all K_j is thus the truthful transcript. Take H_+ as the complete join over K_j whose simulated machine accepts and H_- over those rejecting; if one group is empty use a fixed comparison yes/no pair. Their independence numbers are the respective maxima, so comparison decides the original machine's language. All constructions are polynomial size since N is polynomial. This proves the claimed hardness without appealing to a specialized comparison theorem.

Composition with J and G yields Theta_2^P-completeness on the stated subclass. In particular already one weak support does not make equality recognition polynomial unless Theta_2^P=P. This gives a precise computational obstruction to a simple efficient classification in Problem 4.1.

## 5. Even when the smaller side is already certified: coNP-completeness

For contrast, if A itself is certified (for nontrivial connected bipartite graph this means all A vertices have degree at least two), then gamma_cer<=a and deciding equality is in coNP. It is coNP-hard on that promised subclass.

Given a simple graph J on n vertices without isolates and integer k>=2, construct a connected bipartite graph G with A consisting of all n core vertices and k-1 new supports. In B put:
- a hub y adjacent to every vertex in A;
- one private leaf for each new support;
- two distinct degree-two vertices for each edge of J, both adjacent to its endpoints in A.

All A vertices have degree at least two, hence A is certified and forms the dominating side of a DD2 pair. Since 2|E(J)|>=n, the other side has size k+2|E(J)|>=n+k-1=a. We claim exactly

    gamma_cer(G) = a - max(0, alpha(J)-k).                           (5)

Every certified set contains the k-1 supports. The private leaves must all be selected if y is selected, and all omitted if y is omitted, since each support has degree two. Let I be the omitted core vertices. For each edge with both endpoints in I, both of its degree-two vertices must be selected to dominate themselves. Those with exactly one endpoint in I cannot be selected (certification), and those with neither endpoint in I need not be selected.

If y is outside, every omitted core vertex must be dominated by a selected degree-two vertex whose two endpoints are in I. Thus |I|<=2e_J(I), and the size is at least a-|I|+2e_J(I)>=a. If y is inside, the hub and k-1 leaves cost k and the set size is at least a+k-|I|+2e_J(I)>=a+k-alpha(J): deleting at most one endpoint per internal edge yields an independent set, hence |I|-2e_J(I)<=alpha(J). These are the lower bounds. A itself attains a. When alpha(J)>k, choose a maximum independent I, select y, all supports and their leaves, and the core outside I; omit all edge vertices. The hub has |I|>=2 outside neighbors, selected core vertices have >=2 outside edge vertices, and the supports and their leaves are shadowed. Domination holds since I independent. This attains a+k-alpha(J), proving (5).

Thus equality iff alpha(J)<=k. The latter is coNP-complete even connected graphs without isolates: a universal vertex can make an arbitrary nonempty graph connected without changing its independence number; trivial small thresholds may be handled separately (or add isolated vertices beforehand and adjust k). Hence coNP-completeness on connected DD2 graphs with already-certified smaller side. The two complexity classifications (DP-complete in general DD2, coNP-complete on this subclass) are distinct.

## Evidence, novelty, and scope

[Python checks](../sims/dd2_residual_agent10.py), all PASS: 1,253 NetworkX graph-atlas graphs (all nonisomorphic graphs up to seven vertices, including disconnected), formula against full subset enumeration; 5,179 bipartite instances for the improved DP; 70 marked connected cores of orders 3..5 with min degree>=2 for (4); 26 small hub reductions for (5), using residual exact optimization and bipartite DP. Analytic proofs do not rely on these checks. No general theorem is formally verified in Lean.

The prior Dettlaff et al. equality lemma and upper bound were read in the preprint and published text; the preprint page screenshot failed to load. Miotk 2025 is explicit about all four separate questions in Section 4. Scoped literature searches on 2026-12-01 found prior NP-completeness and bounded-treewidth algorithms for certified domination, the earlier equality lemma, and the tree smaller-side certified characterization in Utilitas Mathematica 123 (2025); none of the retrieved passages gave the exact penalized optimum, the Theta_2^P/coNP recognition classifications, or the improved smaller-part algorithm. Priority confirmation is still pending. The exact structural criteria are complete as stated; whether they meet the intended structural strength of Problems 4.1–4.2 needs independent assessment. Do not increment verified count or count a reformulation of the earlier equality lemma as a new theorem.
