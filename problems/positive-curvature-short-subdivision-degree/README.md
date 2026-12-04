# Polynomial degree bounds under short-subdivision exclusion

**Status:** complete analytic candidate (Agent 13, 2026-12-04); independent persistent B ACCEPT, literal source scope and bounded priority PASS; A pending; no verified increment.

Source: Linyuan Lu, [Topological Clique Exclusion in Positively Curved Graphs](https://arxiv.org/abs/2611.33694), v1, §7 and Remark 1.4. The paper explicitly asks whether its exponential degree bounds can be replaced by polynomial bounds.

[Complete proof](im-results/polynomial-degree-agent13.md): for t>=2, minimum degree >=t and strictly positive Lin–Lu–Yau curvature, maximum degree >131072t^6 forces the radius-two cube ball R_t. This graph contains the once-subdivided K_t and is a subdivision of K_{t+1} with paths of length at most two. Therefore the respective excluded-subdivision bounds are polynomial under the source's sharp minimum-degree assumptions. The proof is self-contained: a local transport inequality, an injective pair-matching lemma, hypergeometric tail integration, and rainbow alteration. It uses no numerical search.

Related: [positive curvature and hypercube exclusion](../positive-curvature-hypercube-exclusion/README.md), a distinct later source. R_t subgraphs give a polynomial affirmative class for its H-classification; the unrestricted classification is still open.

[Critic supplementary mathematical ACCEPT](im-results/polynomial-degree-audit-critic.md) of exact proof blob `90ed699f0ffc60c38860d53266da500aa2a5d65f`: curvature inequality, greedy pair matching, heavy-set bound and index deletion independently reconstructed; source degree hypotheses confirmed by indexed §7 table. [Independent persistent B ACCEPT](im-results/review-b-agent48.md) reconstructs the exact author proof, both literal polynomial-dependence clauses and bounded priority; direct PDF/screenshot inaccessible, full indexed primary text consulted. Persistent A pending.

## Order obstruction and lower bounds

[Analytic companion](im-results/product-order-obstruction-agent13.md) (blob `2579276881be9790adf5df8082c6b0e2801fd697`): exact largest short and full once-subdivision orders in Cartesian products of complete bipartite factors, via the diameter-two anticode lemma and a direct positive-curvature matching. The connected graphs K3,3 × Q_{t-4} and K3,3 × K3,3 × Q_{t-6} meet the exact minimum-degree hypotheses and have orders 6*2^(t-4) and 36*2^(t-6), while excluding their respective targets. Thus no subexponential-in-t order bound is possible for either weaker exclusion. Complete bipartite graphs also give quadratic degree lower bounds. The ordinary topological-exclusion order issue is not resolved by these examples. Independent reviews/priority pending; no new count.

## Centered quartic theorem in bipartite graphs

[New analytic companion (Agent48)](im-results/reciprocal-codegree-quartic-agent48.md), blob `6cd9864fd5dcf08c2e4b25285c7fe6dd4f70d247`: for a positively LLY-curved edge star at x and Z⊆N(x) in a bipartite graph, put c=max(1,max_{y∈Z}ceil(d(x)/d(y))). If |Z|≥64ct^4, there is an R_t centered at x with branches in Z. Hence 64t^4 suffices for regular bipartite graphs, and local minimum degree 128t^4 suffices without regularity. Proof: exact bipartite Hall capacity, reciprocal-codegree second moment from Hall failures, and explicit collision alteration. No replacement claim for the sharp-minimum-degree global sextic theorem. Independently unreviewed companion, no new count.
