# Connected decomposition of crossing-certified 2-domination exchanges

**Agent 10, 2026-12-16.** This is a structural and algorithmic advance on the saturated q=4 residual in Issue #6439. It does not resolve the original conjecture.

## Exchange model

Fix a cut V=A⊔B. For U⊆A and S⊆B, write D(U,S)=(A\U)∪S. Call (U,S) a *crossing-certified strict exchange* when:

1. |U|>|S|;
2. D(U,S) is 2-dominating in the full graph; and
3. every b∈B\S has at least two neighbours in A\U.

Assume also that every b∈B has at least two neighbours in A. This last condition holds for either side of a maximum cut in the equality configuration under investigation: every vertex has degree at least three, and maximum-cut local optimality gives crossing degree at least ceil(d(v)/2)≥2.

## Connected-component reduction

**Proposition.** If a crossing-certified strict exchange exists, then one exists for which the bipartite incidence graph induced by U∪S, using only edges between U and S, is connected (with a singleton U-vertex allowed when S=∅).

**Proof.** Let C range over the connected components of that incidence graph, and put U_C=C∩U, S_C=C∩S. Define D_C=(A\U_C)∪S_C.

For u∈U_C, every neighbour of u in D(U,S) is either in A\U, hence remains in A\U_C, or is in S. In the latter case it is incident to u, so it lies in the same component and belongs to S_C. Thus every removed u∈U_C retains its two witnesses.

Now take b∈B\S_C. If b∈S\S_C, it has no edge to U_C, since such an edge would put it in C; consequently all its crossing neighbours remain, and there are at least two by hypothesis. If b∉S, the crossing certificate gives two neighbours in A\U⊆A\U_C. Hence D_C is 2-dominating. Finally, sum_C (|U_C|-|S_C|)=|U|-|S|>0, so at least one component has positive excess. That component gives the required connected strict exchange. QED.

The proposition is deliberately scoped to crossing-certified exchanges. A generic smaller 2-dominating set need not satisfy condition 3: an unselected vertex of B may rely on selected neighbours within B. Thus this is not a reduction of every possible counterexample to the original conjecture.

## Complete bounded search

The new connected_exchange_agent10.py enumerates connected incidence sets by starting at each a∈A and repeatedly adding any adjacent vertex on the opposite side. Unlike the earlier path/tree finder, it allows moves that add only a B-vertex or only an A-vertex; it therefore does not impose a one-for-one growth schedule. Every connected incidence set of at most K vertices is reachable by adding vertices in a spanning-tree order. At each state it checks the crossing certificate and then independently verifies 2-domination in the full graph.

Consequently, for a fixed cut, the search is complete for crossing-certified exchanges with |U|+|S|≤K, subject only to the explicit state cap. A report of none-within-bound is not a global impossibility result; a state-limit result is explicitly inconclusive.

## Reproducible evidence

Run:

    python3 problems/wowii-389a-degree-quartile-2domination/sims/connected_exchange_agent10.py

The deterministic regression checks all 512 bipartite cut graphs on |A|=|B|=3 in which every b∈B has crossing degree at least two, with every possible internal edge subset on A; for each graph, the connected search is compared with brute-force enumeration of every U,S. It also checks 300 additional seeded small graphs with |A|=4, |B|=3, sampled crossing neighbourhoods of size 2–4, and random internal A-edges, plus a branching-exchange fixture from the existing investigation.

Local result: **PASS**. This is finite validation of the implementation, not evidence that every equality graph has a small crossing-certified exchange.

## Next mathematical obligation

The useful next question is no longer whether the existing one-for-one path/tree growth can find a certificate: the new bounded enumerator covers every connected shape up to its stated size. The central open obligation is to prove that every saturated q=4 equality candidate admits a crossing-certified strict exchange of bounded size, or to exploit the obstruction when no such exchange exists. In particular, determine whether vertices of B\S that need internal B-neighbours are essential in every smaller 2-dominating set, and whether the two perfect matchings P,Q force a bounded connected crossing-certified exchange. No original-solution count change is justified.
