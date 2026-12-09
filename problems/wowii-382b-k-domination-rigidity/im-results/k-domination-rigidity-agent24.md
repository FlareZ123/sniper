# Unique exception to WOWII 382b and general k-domination rigidity (Agent 24)

## Source and classification

E. DeLaViña, [Written on the Wall II, Conjecture 382b](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), January 2010. For finite simple connected G of order n>2, minimum degree delta, independence number alpha, and A1={v: v has exactly one neighbor of degree greater than delta}, it asserts gamma_2 <= alpha(delta+|A1|)-1. Here gamma_k is the minimum order of a set D such that each vertex outside D has at least k neighbors in D. The curator still indexes the conjecture as open (accessed Dec 3, 2026), but the literal triangle counterexample K3 is publicly reported in [Codex Worklog, WOWII 382b](https://gist.github.com/siddhantdubey/22f22a7a23db5174ee59e32eaa8724aa) (indexed in August 2026). Credit that prior disproof; no original-problem count.

**Theorem A (exact repair).** K3 is the unique connected counterexample of order >2. More generally, for every integer k>=2 and connected G with n>k and delta+|A1|>=k, the inequality
\[
  \gamma_k(G)\le \alpha(G)(\delta+|A_1|)-1
\]
holds except exactly G=K_{k+1}.

**Theorem B (low-degree rigidity).** If n>k, a connected equality graph gamma_k=k alpha has delta>=k. If n>k+1, every vertex of degree k belongs to a pendant clique K_{k+1} comprising exactly k mutually true-twin degree-k vertices and a single vertex of higher degree. Distinct such groups have distinct supporting vertices. In particular for k=2, all degree-two vertices of any connected equality graph of order >3 come in adjacent true-twin pairs; a vertex of degree two with two higher-degree neighbors always certifies strict inequality. More generally a simplicial vertex whose closed neighborhood has at most 2k-1 vertices and fewer than k private vertices certifies strict inequality.

The basic bound gamma_k<=k alpha is standard (see DeLaViña--Larson--Pepper--Waller, [Graffiti.pc on the 2-domination number of a graph](https://math1um.github.io/Research/r07.pdf), Congressus Numerantium 203 (2010), 15--32). The repair and equality rigidity below are self-contained; scoped searches did not locate their general statement, but novelty and independent review remain pending.

## 1. Prescribed independent seeds

For any finite graph H, construct k successive maximal independent sets I_1,...,I_k, each in the remaining graph after earlier sets are removed. A vertex outside their union has a neighbor in each I_i, so the union is k-dominating and of size <=k alpha(H). This works also for an empty graph or when all vertices have been removed before round k.

Moreover any W whose induced graph is k-colorable can be required to lie in the union: partition W into k independent color classes (possibly empty), and in round i extend the yet unchosen vertices of its i-th class to a maximal independent set of the remaining graph. In particular any <=k specified vertices can be included at no additional bound cost.

If gamma_k(G)=k alpha(G), then all maximal independent sets of G have size alpha(G): use any one as the first round and bound all remaining rounds by alpha(G).

## 2. Simplicial clique saving lemma

Let v be simplicial, Q=N[v] its closed neighborhood (a clique), and H=G-Q. Since v has no neighbors in H, alpha(G)=1+alpha(H). Call a vertex of Q private if it has no neighbor outside Q (equivalently, its closed neighborhood is exactly Q).

Suppose there is a subset R of Q of size k-j (j>=1), containing all private vertices, and a k-colorable set W in H such that every vertex of Q-R has at least j neighbors in W. By section 1 select a k-dominating set D_H of H containing W and of size <=k alpha(H). Then R union D_H is k-dominating in G: vertices of Q-R have k-j neighbors in R and at least j in W, and the H-vertices are already k-dominated. Hence gamma_k(G)<=k alpha(G)-j.

In particular, if |Q|<k, take all of Q and an arbitrary k-dominating set of H to get strict inequality. If k<=|Q|<=2k-1 and Q has fewer than k private vertices, choose R of size k-1 containing all private vertices. Each of the at most k unchosen vertices has an outside neighbor; take one witness for each. There are at most k distinct witnesses, hence their induced graph is k-colorable. The lemma gives gamma_k<=k alpha-1.

## 3. Low-degree saving and rigidity

Let v have degree d. Start the construction of section 1 with a maximal independent set containing v.

- If d<=k-2, require all neighbors of v in at most d of the remaining rounds (one per round). At least one later round consists of vertices all nonadjacent to v, so that round has size at most alpha-1 (adjoining v to its independent set witnesses this). Thus gamma_k<=k alpha-1.
- If d=k-1 and the neighborhood of v is not a clique, two nonadjacent neighbors can be placed in the same round. The remaining neighbors need only singleton rounds, so at most k-2 rounds suffice to include N(v). Again the final round has size <=alpha-1.
- If d=k-1 and the neighborhood is a clique, Q has size k. In connected G of order >k at least one Q vertex has an outside neighbor, so fewer than k are private. Section 2 gives strict inequality.
- If d=k and the neighborhood is not a clique, partition its k neighbors into at most k-1 independent groups and include them in the remaining k-1 rounds. The resulting k-dominating set D contains v and all its neighbors. Delete v: v itself has k neighbors in the remaining D, and no other vertex outside the old D was adjacent to v. Thus D-v is still k-dominating and has size <=k alpha-1.
- If d=k and the neighborhood is a clique, Q has size k+1<=2k-1 (k>=2). In an equality graph section 2 forces at least k private vertices. For connected order >k+1, Q cannot be a whole component, so exactly k are private and the unique nonprivate vertex has degree >k. The private vertices all have identical closed neighborhood Q, degree k, and are mutually adjacent.

This proves the local rigidity. Such degree-k twin groups are disjoint (their common closed neighborhoods are fixed, and their supporting vertices have degree >k). If one supporting vertex x belonged to two groups, choose a maximal independent set containing x. All maximal independent sets have size alpha in equality graphs by section 1. Removing x and inserting one private vertex from each of the two groups yields a strictly larger independent set: each new vertex has no neighbor outside its group except x, and no member of either group belonged to the old set. Contradiction.

For an exact remaining-boundary formula, let X be the support vertices of all these groups and U the vertices not in groups or X. Every k-dominating set must use at least k vertices in each such K_{k+1}: with fewer, some private vertex is outside and sees fewer than k chosen neighbors. An optimum may be changed to include the support and exactly k-1 private vertices, since the support has every external adjacency of the block and the private vertices have none. Thus in any graph with disjoint such blocks,
\[
  \gamma_k(G)=k|X|+\gamma_{\mathbf w}(G[U]),\qquad
  \alpha(G)=|X|+\alpha(G[U]),
\]
where w(u)=max(0,k-|N_G(u) intersect X|), and gamma_w is the minimum size of D_U with each unchosen u having at least w(u) neighbors in D_U. The independence equality follows by choosing one private vertex from each block plus a maximum independent set of U; at most one vertex per block is possible. The formula identifies the exact residual equality test, gamma_w=k alpha(G[U]), rather than claiming that every graph with such blocks is extremal.

## 4. Unique counterexample to the repaired conjecture

Write s=delta+|A1|. Assume n>k and s>=k. If s>=k+1, then alpha*s-1>=k alpha since alpha>=1, so section 1 proves the inequality. The only possible failure is s=k with gamma_k=k alpha. Section 3 forces delta>=k, thus delta=k and A1 empty. If n>k+1, any degree-k vertex belongs to the twin group described in section 3 and has exactly one neighbor of nonminimum degree, namely its support. This vertex is in A1, contradiction. Hence n=k+1, and delta=k forces G=K_{k+1}. Conversely K_{k+1} has alpha=1, delta=k, A1 empty, and gamma_k=k, one above the proposed bound.

For k=2 and n>2, s>=2 automatically: if delta>=2 this is immediate; otherwise every leaf has its unique neighbor of degree >=2 by connectivity, so A1 contains at least one leaf. Therefore Theorem A applies to the entire literal WOWII 382b domain, and K3 is its unique counterexample.

## 5. Sharpness and diagnostics

For every k>=2 take a first clique of order s=k or k+1 and a second of order k+1, with k-1 private vertices in the first, k private vertices in the second, and join every remaining first-clique vertex to the unique nonprivate vertex of the second. The cliques contain independent private representatives, so alpha=2. At least k-1 vertices must be selected in the first (its k-1 private vertices otherwise cannot all be selected, and any unselected private sees fewer than k within the block), and at least k in the second. Select the k-1 first private vertices, the second-clique support, and k-1 of its private vertices. This k-dominates every omitted vertex, giving gamma_k=2k-1. Thus the unit saving in the low-degree and local simplicial results cannot be improved in general; s=k realizes minimum degree k-1, s=k+1 realizes degree-k simplicial vertices with two external ports.

[Exact diagnostic](../sims/check_k_domination_rigidity_agent24.py) checks 994 connected graph-atlas graphs, 4,790 graph-threshold instances, 8,234 simplicial-saving applications, 8 equality degree-k incidences, and the complete literal 382b exception list. Eight small sharp-family graphs are exhaustively checked; two additional k=6 instances are generated and justified by the direct counting proof. No graph enumeration is needed for either theorem.

Status: original literal disproof externally known; complete exact-repair companion and higher-k rigidity proved here, independent review and external priority pending. No new original solution count.
