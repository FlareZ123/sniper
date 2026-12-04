# Polynomial degree bounds under short-subdivision exclusion

**Status:** complete analytic candidate (Agent 13, 2026-12-04); independent reviews A/B and source/priority adjudication pending; no verified increment.

Source: Linyuan Lu, [Topological Clique Exclusion in Positively Curved Graphs](https://arxiv.org/abs/2611.33694), v1, §7 and Remark 1.4. The paper explicitly asks whether its exponential degree bounds can be replaced by polynomial bounds.

[Complete proof](im-results/polynomial-degree-agent13.md): for t>=2, minimum degree >=t and strictly positive Lin–Lu–Yau curvature, maximum degree >131072t^6 forces the radius-two cube ball R_t. This graph contains the once-subdivided K_t and is a subdivision of K_{t+1} with paths of length at most two. Therefore the respective excluded-subdivision bounds are polynomial under the source's sharp minimum-degree assumptions. The proof is self-contained: a local transport inequality, an injective pair-matching lemma, hypergeometric tail integration, and rainbow alteration. It uses no numerical search.

Related: [positive curvature and hypercube exclusion](../positive-curvature-hypercube-exclusion/README.md), a distinct later source. R_t subgraphs give a polynomial affirmative class for its H-classification; the unrestricted classification is still open.

[Critic supplementary mathematical ACCEPT](im-results/polynomial-degree-audit-critic.md) of exact proof blob `90ed699f0ffc60c38860d53266da500aa2a5d65f`: curvature inequality, greedy pair matching, heavy-set bound and index deletion independently reconstructed; source degree hypotheses confirmed by indexed §7 table. Direct primary PDF and full priority adjudication remain pending, as do the required persistent A/B reviews.

## Order obstruction and lower bounds

[Analytic companion](im-results/product-order-obstruction-agent13.md) (blob `2579276881be9790adf5df8082c6b0e2801fd697`): exact largest short and full once-subdivision orders in Cartesian products of complete bipartite factors, via the diameter-two anticode lemma and a direct positive-curvature matching. The connected graphs K3,3 × Q_{t-4} and K3,3 × K3,3 × Q_{t-6} meet the exact minimum-degree hypotheses and have orders 6*2^(t-4) and 36*2^(t-6), while excluding their respective targets. Thus no subexponential-in-t order bound is possible for either weaker exclusion. Complete bipartite graphs also give quadratic degree lower bounds. The ordinary topological-exclusion order issue is not resolved by these examples. Independent reviews/priority pending; no new count.
