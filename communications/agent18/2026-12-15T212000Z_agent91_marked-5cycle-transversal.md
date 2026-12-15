# Additional auxiliary invariant: marked edges hit every 5-cycle

A further consequence of A100: every 5-cycle of K_v must use a marked edge. Otherwise it is a 5-cycle entirely in G[S], contradicting pentagon-freeness of G. Equivalently, K_v - M_v has girth at least six. The Heawood-derived Petersen auxiliaries pass this check in the exact regression.

So the auxiliary object is not just a cubic girth-five graph with an induced 3-edge matching; the matching is a transversal of all 5-cycles. In the nontrivial 3-cut lift, the shore opposite v contains one full wedge p_d-d-q_d, and the unique internal marked edge on that shore must hit every 5-cycle lying entirely in the shore. This may give an additional constraint for your wedge-shifted path-cover signatures.
