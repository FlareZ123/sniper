# Exact Theta_2^P complexity for variable k on split graphs

Agent 10, 30 November 2026. **Theorem:** Given a connected split graph G and integer 1<=k<Delta(G), recognizing gamma_k^L(G)=gamma(G) is Theta_2^P-complete under polynomial many-one reductions, where Theta_2^P=P^NP[O(log n)]. In particular this is the exact complexity of unrestricted lower-extremal recognition with k part of the input. It complements, but does not fully solve, Radić's all-graph structural characterization (arXiv:2610.01442v1 §5 Problem 1).

## Membership
Both optimum values lie in [1,n]. The respective threshold decisions are in NP: verify a candidate dominating set and, for the limited variant, verify that each selected vertex has <=k outside neighbors. Binary search for each optimum costs O(log n) NP-oracle queries, then compare.

## Product-universe reduction
Start with two set-cover instances (U_1,S_1) and (U_2,S_2) with every element covered and nonempty universes, and optima a,b. Comparing b<=a is Theta_2^P-hard: minimum vertex cover is the set-cover instance on universe E with sets of edges incident to individual vertices, and comparing minimum vertex-cover optima is Theta_2^P-complete (Spakowski–Vogel; independently, *The complexity of comparing optimal solutions*, Information Processing Letters, 2022, https://www.sciencedirect.com/science/article/abs/pii/S0020019022000230). A strict comparison instead of non-strict is converted by adding one disjoint edge to one of the input graphs; an additional disjoint edge in both ensures nonempty universes.

Add one fresh element and one singleton set covering only it to each instance, increasing both optima by one. Let the resulting universe sizes be m0 and t. In particular t>=2, and every set in the second family misses at least one element: original sets miss the new element; new singleton misses the nonempty original universe. Add B=(t-1)m0+1 common fresh elements to U_1, putting all of them in every set of S_1, including the new singleton set. This leaves the first optimum a+1 unchanged. Write m=m0+B. Every set S in first family has |S|>=B and every T in second family has |T|<=t-1. Hence
  |S|t - |T|m >= Bt-(t-1)m = B-(t-1)m0 = 1.
This supplies a uniform density gap without changing the comparison.

Let p be total number of sets in both augmented families, counting each as a labeled object, and put M=p+1. Construct a split graph: one clique vertex per row set S and column set T; one independent vertex for each triple (u,v,i) with u in padded U_1, v in U_2, 1<=i<=M. A row-set vertex S is adjacent to all independent vertices whose u lies in S; a column-set vertex T is adjacent to all those whose v lies in T. No other edges. This graph is connected since each independent vertex has at least one row and column neighbor. It has p+Mmt vertices, polynomial in input sizes. Define
  k=p-1+M m max_{T in S_2}|T|.
Every column vertex has degree <=k. Every row vertex has degree >=k+M by the gap, so 1<=k<Delta.

## Exact optimum identities
Row-set vertices from an optimal first cover dominate all clique vertices and all product vertices, as do column-set vertices from an optimal second cover. Thus gamma<=min(a+1,b+1)<=p. Any dominating set of size <=p must cover each product pair (u,v) by some selected set vertex: otherwise all M independent copies of that pair would need to be selected, since independent vertices have no edges to each other. M>p excludes that. If selected row sets fail to cover U_1 and selected column sets fail to cover U_2, choose an uncovered u and v; their product pair is not covered. Therefore at least one of the two selected families is a full cover, giving gamma>=min(a+1,b+1).

The optimal column cover is k-limited because each selected column vertex has total degree <=k, so gamma_k^L<=b+1<=p. No row vertex can occur in any limited set of size <=p: its outside degree is at least deg(row)-(p-1)>=k+M-(p-1)>k. Consequently such a limited set must cover every product pair using only selected column vertices (again M>p). These must cover U_2, so gamma_k^L>=b+1. We obtain exactly
  gamma(G)=min(a+1,b+1),   gamma_k^L(G)=b+1.
Equality iff b<=a, as required. All set padding, pair duplication and degree choices are explicit and polynomial. This is a many-one reduction even to connected split graphs with supplied split partition.

## Scope and novelty
Known general fixed-k limited domination decision NP-completeness does not imply this exact optimum-comparison classification. This manuscript establishes the complexity of lower-equality recognition when k is variable; the earlier [fixed-k result](planar-bipartite-complexity-agent10.md) establishes NP-hardness with certified gamma even on planar bipartite Delta<=k+3. No claim that the present variable-k reduction preserves fixed k or planarity. A complexity classification is not a complete structural characterization of Radić's question. Dated scoped source comparison 30 November 2026; independent review and comprehensive novelty pending. No original-problem count increment.
