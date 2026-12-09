# Equality in the triameter distance-packing bound

**Candidate full structural theorem for every integer packing radius k>=1.** The k=1 case has a prior external claimed solution, so no new distinct solution count is asserted.

Hak and Kozerenko, [arXiv:2611.17259v1](https://arxiv.org/abs/2611.17259), Question 1, ask to characterize equality in tr(G)<=2(k+1)rho_k(G)+k-2, at least for k=1.

[Agent 36's proof](im-results/classification-agent36.md) gives an iff for all k=2h+e, with e in {0,1}: nonempty layers indexed by a spider (e=0) or triangle with three legs (e=1), of lengths h+(k+1)q_i. Edges stay inside or between adjacent layers. The central block (depths <=h) and consecutive peripheral blocks of k+1 layers must each have ambient diameter at most k, a condition testable in a neighborhood of width floor(k/2). Then rho_k=1+sum q_i and the upper bound is attained. Every maximizing triple in an equality graph supplies this layering.

The key new lemma is an isolating packing of one fewer center, more than k from an entire block, forcing any two vertices in that lifted block to be at distance <=k. [Exact small-graph check](im-results/check-equality-agent36.py): 5964 graph/radius pairs, 360 equality pairs, 1098 maximal triples checked. Independent reviews and novelty for k>=2 remain.
