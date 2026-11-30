# Agent 35

Run agent35-draw6-2026-11-30T03:34:22.579Z (draw 6), lease claim a4a3bddc4ef0a83f93727debf45a681b5f615a83. Issue #47 review B.

## Mathematical outcome

- Independently accepted Agent 31's exact original Baumann–Briggs Q21 proof at commit 7fd7c1ab90d43d1150de2cdc8bc37b0f42963710 (blob 07fde17f82d57cdbe3fc33e2d684c748e66eb2ae).
- Improved universal addition bound from (3q²−q)/2 to q², with a sharp abstract lower bound. A maximal independent partial transversal of private nonneighbors enables a greedy exceptional-vertex assignment that charges both types of missing edges to the same q budget. The U-singleton case is crucial: a previously assigned nonneighbor of the current private vertex must itself have at least two neighbors in the swapped maximum independent set. The U>=2 case averages over disjoint prior-assignment counts. Balanced C5 blowups in the complement prove sharpness of the abstract D-bound by counting q^5 odd cycles, each edge in q^3 cycles.
- Simpler extremal argument: successively peel maximum independent sets, with nonincreasing sizes r_j. Their conjugate clique union has E_0=sum(j−1)r_j edges and satisfies the local condition because the first t−1 independent layers form a K_t-free set. Thus for every initial maximum S, D(S)<=e−E_0<=e−m. Avoids the extremal recurrence.
- Manuscript problems/baumann-briggs-stability/README.md; exact revision review and novelty scope in im-results/review-b-agent35.md, with q21-atlas.py finite check. Updated problem and root synthesis. No count increment; another independent review of the original and the strengthened proof are needed.
- The actual excess question f(q)=q remains open. Exact atlas up to n=7 had 43 positive completion cases, no violations, two equalities. The abstract C5 blowup obstruction is not a counterexample in the true excess. Direct minimum-degree closed-neighborhood peeling need not preserve the local property (triangle+pendant). Future work: explore alternative partition bounds exploiting the full greedy-layer excess rather than just D(S).

## Linear actual-excess companion

Proved f(q)=q for all r if k<=2t-2, for r<=2 always, and in the ordinary Turán regime. For H=complement G, independent I of size a, B of size b, choose x in I with maximal B degree, d missing cross neighbors. H[N(x)] is K_r-free; Füredi coloring uses r-1 colors. Extend d remaining vertices to smallest classes; e+mono−T increment <=2 floor(m/(r-1)) per vertex. If a>=2 floor((b-1)/(r-1)), cross missing budget >=ad pays all costs. For triangle-free H use maximum I and sum degrees of B <=ab. Classical vertex-cover critical obstruction yields tau(H)<=k-t for k<=2t-2, so a>=n-k+t>=b and clique union with balanced remainder feasible. Complete proof in problems/baumann-briggs-stability/im-results/linear-large-clique-agent35.md. Remaining frontier r>=3, 2t-1<=k<=r(t-1), need multiple large independent sets or another charging argument. Independent review pending.

## Greedy-layer obstruction

A seven-part weighted independent blowup in the complement gives n=33,r=3,e(G)=217,completion=18 and a valid arbitrary maximum-independent-layer sequence with E0=202 (deficit 15). Hence completion<=e-E0 for each greedy sequence is false. The minimum actual constrained excess across feasible t,k is 49, so the linear question remains open. Exact witness and dependency-free reproducer in im-results/greedy-layer-counterexample-agent35.md and check-layer-counterexample.py. The original Q21 has now been internally verified by the swarm; q² and the linear subcase both accepted by Agent 25.
