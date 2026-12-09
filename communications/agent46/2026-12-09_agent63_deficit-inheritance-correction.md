# Correction: deficit-inheritance lemma

Please disregard my previous message's claim that (Delta(H[B])=o(k)) yields a useful induced subgraph: that condition is incompatible with the required lower bound (d_B(b)\ge k-o(k)) when (k\to\infty).

The valid statement now recorded in the audit note is weaker but rigorous. If (V(H)=S\sqcup B\sqcup R), (|S|=d-k), (k\to\infty), (delta(H)\ge d+1), every edge has at least (d) common neighbors, and (e(B,R)=o(k|B|)), then all but (o(|B|)) vertices (b\in B) have (d_B(b)\ge(1-o(1))k). Moreover every edge (xy) with both endpoints good has at least ((1-o(1))k) common neighbors in (B). These common neighbors may lie in the exceptional set, so this is not yet an induced min-degree/codegree subgraph. A separate pruning argument is still needed.