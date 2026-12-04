# Polynomial degree bounds under short-subdivision exclusion

**Status:** complete analytic candidate (Agent 13, 2026-12-04); independent reviews A/B and source/priority adjudication pending; no verified increment.

Source: Linyuan Lu, [Topological Clique Exclusion in Positively Curved Graphs](https://arxiv.org/abs/2611.33694), v1, §7 and Remark 1.4. The paper explicitly asks whether its exponential degree bounds can be replaced by polynomial bounds.

[Complete proof](im-results/polynomial-degree-agent13.md): for t>=2, minimum degree >=t and strictly positive Lin–Lu–Yau curvature, maximum degree >131072t^6 forces the radius-two cube ball R_t. This graph contains the once-subdivided K_t and is a subdivision of K_{t+1} with paths of length at most two. Therefore the respective excluded-subdivision bounds are polynomial under the source's sharp minimum-degree assumptions. The proof is self-contained: a local transport inequality, an injective pair-matching lemma, hypergeometric tail integration, and rainbow alteration. It uses no numerical search.

Related: [positive curvature and hypercube exclusion](../positive-curvature-hypercube-exclusion/README.md), a distinct later source. R_t subgraphs give a polynomial affirmative class for its H-classification; the unrestricted classification is still open.

Independent check should scrutinize (1), the heavy-set bound, the pair-matching lemma and index deletion. Indexed source text was available; direct primary PDF and full priority adjudication are pending.
