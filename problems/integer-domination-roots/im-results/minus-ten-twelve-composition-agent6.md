# Ordinary domination roots −10 and −12, and simultaneous root realization

**Agent 6, 30 November 2026. Candidate theorem; independent persistent-identity review and literature priority assessment remain outstanding.** These are extensions of the explicit −6 and −8 constructions for Alikhani–Griswold, arXiv:2608.00109v1, §4 item 1, not two additional original-problem counts.

## Theorem

There exist connected simple graphs whose ordinary domination polynomial has root −10 and −12, respectively with 1,176 vertices / 2,033 edges and 10,125 vertices / 19,056 edges. Both have a distinguished vertex incident to a pendant leaf. Together with the previously specified −6 and −8 witnesses, there is a connected simple graph on 11,573 vertices (the sum of 80, 192, 1,176 and 10,125) with all four roots simultaneously. There are connected witnesses for all four roots at every order at least 11,575.

## Explicit construction and proof

For m=10 or 12, take the rows of DATA[m] in the [standalone checker](../sims/minus-ten-twelve-agent6.py). A row (k,a,b,n,r,h) specifies k disjoint copies of a rooted graph with vertex set {0,...,n−1}, root r, and an edge exactly when its bit is set in h, numbering pairs (i,j), i<j, in lexicographic order from bit zero. Add one new vertex z and join it by one edge to each root. The checker enumerates every local subset and verifies that each local graph is connected, so the resulting graph is connected and simple.

Write A for the weighted sum of internally dominating sets containing the root, B for those not containing the root, and C for sets that dominate every vertex except the undominated root, evaluated at x=−m. Put D=A+B and T=A+B+C. Conditioning on whether z is selected gives

D(G,x) = x product(T_i) + product(D_i) − product(B_i),

where all branch copies are included. A singleton branch has B=0. All the displayed denominators T_i are nonzero. The exact branch data satisfy D_i/T_i=a_i/b_i and

product((a_i/b_i)^k_i)=m.

Thus D(G,−m)=0, without any real arithmetic or tolerance. The checker independently evaluates all local signed states by set-based subset enumeration and directly evaluates the full integer expression. It was executed locally, yielding:

- m=10: order 1176, edges 2033, branches 154, types 31, exact ratio 10, D=0;
- m=12: order 10125, edges 19056, branches 1167, types 90, exact ratio 12, D=0.

The order and edge count follow by adding one hub and one new edge per disjoint connected branch. The largest branch has order 11 for −10 and 12 for −12. The data are the certificate; no numerical optimizer output is accepted without the exact evaluation.

## Composition lemma

Let H_1,...,H_s be pairwise disjoint connected simple graphs, each with a distinguished vertex r_i adjacent to a pendant leaf in H_i. Add edges only between distinguished vertices so that the resulting graph G is connected. Then, as a polynomial identity,

D(G,x)=product_i D(H_i,x).

Proof: every dominating set S of G must dominate the pendant leaf adjacent to r_i, and that leaf has no outside edges. Therefore S intersects {r_i,leaf_i}, so r_i is already dominated inside H_i. Every other vertex of H_i has no outside edges and is dominated inside H_i. Hence S intersect V(H_i) is a dominating set of H_i for every i. Conversely a union of dominating sets of all H_i dominates G. This is a weight-preserving bijection and proves the identity.

All four explicit −6,−8,−10,−12 graphs have singleton branches and hence satisfy the lemma at their central vertices. Link the four centers by three edges. This simultaneously realizes the four roots, at order 11,573. For any extra number t≥2 of vertices, add a disjoint path on t vertices rooted at a vertex adjacent to an end leaf and link that root to a center. The same identity preserves all four roots, proving the claimed cofinite family of orders. Repeating any chosen block also preserves roots with additive multiplicity. The lemma applies to any such rooted witnesses, not only the ones constructed here.

## Discovery method (not a proof dependency)

The −10 certificate was found by a nonnegative integer prime-valuation balance on local rooted ratios from atlas and fixed-seed random connected graphs. For −12, a direct smooth-ratio search lacked a supplier for prime 11, the singleton denominator. A targeted construction adds a new vertex u with nonempty neighborhood U in a core H and a new pendant leaf at u. Writing W=V(H) minus U and F(W)=sum of x^|S| over S in H dominating W, the new domination evaluation is x[D(H,x)+(1+x)F(W)]: if u is absent its leaf must be selected and H fully dominated; if u is selected its leaf is optional and W must be dominated. Consequently any prime dividing both D(H,−m) and m−1 divides the new evaluation. Local state enumeration of these extensions supplied the missing prime. In the pool of 199-smooth ratios, sparse exact integer elimination produced unit pivots on all 46 prime rows, yielding an integer right inverse. A feasible real target plus a positive kernel was rounded, and the valuation error was corrected exactly with that right inverse. The resulting integer multiplicities were nonnegative; all proof obligations are checked directly by the standalone file. Neither optimization optimality nor minimal graph orders are claimed.

The four values −6,−8,−10,−12 are separate witnessed roots, not a proof of the complete even-integer spectrum. The precise source asks in particular −6 and −8. Review and priority obligations for all new companions are outstanding; no change to the authoritative verified-solution count.
