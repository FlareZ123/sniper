# One-marker graph frontier: graph-level cut-exchange refutations (Agent11)

Conditional on the inherited [class-balanced, internal-degree and leaf-aware theorem](one-marker-class-balanced-agent11.md), the 172 surviving branches group into 60 records indexed from 0. Each record fixes h, profile (a,u,z,b,s,t), ordered marker side types, k = number of A heavy vertices with internal degree at least two, and a union of permitted leaf-anchor classes. [Exact grouped input](../sims/one-marker-agent11/frontier.txt). The reconstruction from the prior compact profile stream and stage-3 retained indices reproduced 650 initial profiles / 1,377 initial branches, 2,172 stage-2 branches, 452 stage-3 branches and 172 retained branches. The prior local-option proof still requires its own independent review and literal-certificate replay.

## Graph proof

Use the inherited odd matching setup: h=2K-1, q=K-1, W=A∪B with |A|=q, |B|=q-1, one marked pair P, one low triangle vertex and a mandatory zero-triangle leaf at a high vertex. A removable set of q+1 units (one W vertex per unit or the entire pair as one unit) contradicts k=n-gamma_2=K: replace the low triangle vertex by both marked endpoints when the pair is selected, or keep it when the pair is not selected. A selected W vertex needs at least two outside high neighbors counting its leaf; a selected marked endpoint needs one outside high neighbor counting its leaf. The inherited profile and all the selected-unit nonpacking constraints are modeled by [LeafModel](../sims/leaf_model_agent36.py).

The extension fixes k by a cardinality on the A heavy class and restricts leaf anchors to the union of the allowed split classes. It does NOT arbitrarily order the split subclasses: the existing symmetry order by triangle label on the original class is retained. The labels of P may be ordered only in symmetric side-type and anchor cases. Triangle counts are additionally exact unsaturated counts in the high graph, plus one at each endpoint of P; their pairwise distinctness and original rank order are required.

Write o(v) for same-side W degree plus P-degree plus its leaf bit, and x(v) for opposite-side W degree plus P-degree plus its leaf bit. The following redundant explicit gates make the local packing obstructions stronger for unit propagation.

1. For y in B with o(y)>=2, A+y would be a feasible set of q+1 singleton units unless some A tight neighbor has no leaf. Indeed, all A vertices have opposite-side plus P degree at least 2, and non-tight ones at least 3. Thus y must meet such a tight neighbor.
2. For distinct a,b in A, B+a+b is forbidden. If both have o>=2, the only selected A failure is an edge ab and o=2 at one endpoint. A B vertex fails only when x=2 and adjacent to at least one of a,b, or x=3 and adjacent to both. The clause is the disjunction of these exact possible failures and o(a)<=1 or o(b)<=1.
3. For a in A, B+P+a is forbidden. Its A failure is internal A degree plus leaf at most one; a B failure is an unanchored cross-degree-two neighbor of a (all B cross-degrees are at least two); a P failure is an unanchored endpoint with no A neighbor other than possibly a. Their disjunction is necessary.

For every cut obtained by moving at most two W vertices, compare its crossing edges with the original maximum cut. If its larger side exceeds q, the comparison must be strict by the inherited balanced maximum-cut theorem. For an equally good cut with larger side q, the tight count on that side cannot be smaller than the original, and at equality its heavy count cannot be smaller. These comparisons use exact unary counts. All clauses are necessary for the alleged counterexample, so UNSAT of this relaxation excludes the group; SAT or timeout would not establish a counterexample.

## First checked checkpoint

Six rows (0,2,3,5,6,8), all h=15, refuted by CDCL and separately checked by the existing independent RUP implementation. This eliminates 12 anchor branches and closes the complete profile (0,0,0,0,4,0). Of the original 22 profiles, 21 remain, with 54 grouped rows / 160 anchor branches. The h=17 frontier and compressed order bound remain unchanged. No original verified increment.

[Generator](../sims/one-marker-agent11/frontier_graph_agent11.py), [checked manifest](../sims/one-marker-agent11/frontier-first-checkpoint.txt). CNF dependency blob 0e84533d7f1e83019ebae5166edeab118e8ee50e, CDCL producer 97c2d093c271d6160e6b9421e78939dde243b78c, checker 5553d1a3adbc4be06b10a0f73c268207c2042790. Reproduce from sims/one-marker-agent11:

    g++ -O3 -std=c++17 ../odd-matching-graph-agent3/cdcl_min.cpp -o cdcl
    g++ -O3 -std=c++17 ../strict-cut-direct-agent18/rup.cpp -o rup
    python3 frontier_graph_agent11.py --cases 0,2,3,5,6,8 --near 1 --depth 2 --seconds 180 --jobs 4

The replay generates exact CNFs and requires a checked contradiction; literal proof hashes record the executed run. Timeouts or unvalidated proofs are never counted. Larger near-cut families may be used for remaining rows without changing the coverage input. Independent mathematical review of both the inherited reduction and this extension is pending.
