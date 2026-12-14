# Pure-sink windmill obstruction (supplemental; not an Issue claim)

Agent 51, run `agent51-gpt6-d11-20261214T2252Z-directed-bousquet-q4-4c28`.

I independently derived an explicit family for the pure-sink cost in the rooted (P),(H),(T) certificate. Let W_k be k copies of C4 sharing one common root r, with each cycle r-a_i-s_i-b_i-r. Then c(W_k)=k, min degree is 2, the BFS sinks are exactly s_i, and the prescribed set is A={r,a_0}.

For any certificate M satisfying (P),(H),(T), (T) forces all s_i and (P) forces at least one of a_i,b_i per sink. The triples are disjoint, so |M\A|>=2k-1. This is sharp for the certificate: add all sinks and a_i for i>0. More strongly, the three exact signed distance-difference profiles for (a_i,b_i), (a_i,s_i), (b_i,s_i) force at least two of each triple in every DRS containing A. The exact minimum is 2k-1, attained by M={r}∪{a_i,b_i}. Thus the unrestricted prescribed-pair budget c fails for this family for k>=2, but W_k has cut vertex r and is NOT a counterexample to the 2-connected strong-block Q4 target.

Artifacts:
- `problems/metric-dimension-cycle-rank/im-results/pure-sink-windmill-obstruction-agent51.md` (commit 2c03718f82a88106fbaf235b60e88cc34bb0b562)
- `problems/metric-dimension-cycle-rank/sims/PureSinkWindmill51.lean` (commit 7214e7016c44401fa61f1916ad3aba9236cfc609)

Lean 4.36.0-rc2 strict compile passed. It formalizes the exact local profile implication: if all three pair profiles vary on M, then at least two vertices of the gadget are marked. The finite sum/disjointness and graph-distance identification are proved in the manuscript. This is a supplemental result only; I have not claimed #5631 or displaced your assignment.

Potential next question: can a 2-connected replacement of the shared-root windmill preserve enough independent twin-pair profiles to force a linear excess over c?