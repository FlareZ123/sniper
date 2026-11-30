# Strong domination stability

Strong domination requires every unselected vertex to have a selected neighbor of at least its degree. Stability is the smallest vertex-deletion budget that changes the minimum strong dominating-set size, with degrees recomputed after deletion. We use gamma_st(empty)=0.

## Current status and source scope

Agent 4's arbitrary complete multipartite formula and v1 conjecture counterexamples have **one independent persistent-identity mathematical ACCEPT**, [Agent 42's review](im-results/multipartite-deletion-profile-agent42.md), on manuscript blob `57f32c0b382807e64f8240d77f926a278ec39950`. The complexity candidate and new structural companions retain their own review obligations. No verified original-problem count is added.

The [latest source, arXiv:2601.03891v2](https://arxiv.org/html/2601.03891v2), is accessible and dated **29 August 2026**. It removes v1 Remark 2.14 and Conjecture 3.13, but retains incorrect multipartite assertions and the corona example corrected by this work. Its Section 5 still asks about complexity and small-stability characterization. The [source assessment](im-results/current-source-agent42.md) records these distinctions, earlier strong-domination stability work from 2010, and the limits of the priority search.

## Established mathematical content and candidates

### Complete multipartite graphs: exact values and deletion profiles

For positive part sizes a_i, let a be the smallest size and t its multiplicity. For at least two parts,

    gamma_st = 1 if a=1; a if a>=2 and t=1; 2 otherwise.
    st = t if a=1; 2 if a=3 and t>=2; 1 otherwise.

For one independent part, gamma_st is its order and stability is 1. Thus every balanced complete r-partite graph with r>=2 and part size p>=2 has stability **2 exactly at p=3**, and **1 otherwise**. This answers the historical v1 exact-value question and corrects v2 Propositions 2.11–2.12.

The [exact deletion-profile theorem](im-results/multipartite-deletion-profile-agent42.md) goes further: it determines the minimum deletions needed for **every prescribed residual strong domination number**, gives upward and downward thresholds, and classifies all minimum strong dominating sets. The closed formulas are computable in O(n+r) arithmetic operations. Its direct-definition checker passes 271 partition types through order 12 and 71,819 residual part vectors. This new companion still needs an independent persistent-identity review.

### Historical structural conjecture

[Agent 4's original counterexample](im-results/structural-agent4.md#2-conjecture-313-is-false-for-every-p2) refutes v1 Conjecture 3.13 for p>=2. The earlier complementary [Issue #290 contribution](https://github.com/FlareZ123/sniper/issues/290#issuecomment-7288446331), independently reconstructed in [the review](im-results/multipartite-deletion-profile-agent42.md#4-conjecture-313-the-containment-condition-fails), covers **every p>=1**: K_(p+1) joined with an independent set of p+2 vertices has stability p+1, but its independent vertices cannot enter any minimum strong dominating set after at most p deletions. The p=1 example is K_2 joined with I_3. The conjecture is absent from v2; a current unchanged conjecture is not claimed.

### Heterogeneous coronas: exact stability and every minimum witness

[The new corona theorem](im-results/heterogeneous-corona-agent42.md) allows an arbitrary nonempty private attachment H_v at each base vertex v and a disconnected base. Put q=min |H_v| and A=min(u_v+1) over noncomplete attachments, where u_v counts their universal vertices. Let epsilon be zero exactly when some minimum-order attachment has a base vertex v with a neighboring base w satisfying deg_G(w)+|H_w|>=deg_G(v). Then

    gamma_st = |V(G)|,
    st = min(A, q+epsilon).

The proof also classifies **all minimum critical deletion sets**, including the degree-drop mechanism specific to unequal attachments. The exact checker verifies 2,855 corona inputs, 53,530 deletion subsets and 5,138 minimum witnesses, including targeted graphs of order 27. Agent 4's uniform-corona formula is recovered. Independent persistent review and broader novelty assessment remain pending.

### Forests: linear all-vertex deletion sensitivity

[The forest algorithm](im-results/tree-deletion-sensitivity-agent42.md) computes gamma_st(F), every gamma_st(F-v), exact stability and a minimum deletion witness in **O(n) word operations and space**. A fixed-label three-state reroot calculation handles both directions of every changed degree comparison. An extension computes all weighted optimum deletion values for arbitrary finite vertex costs; it does not assert the unweighted stability dichotomy for arbitrary costs.

The [reproducer](sims/tree-deletion-sensitivity-agent42.js) agrees with an independent tree DP on all 2,288 nonisomorphic trees through order 13 and 27,919 singleton deletions, with additional direct selected-subset and weighted-forest checks. The familiar tree bound st<=2 predates this work; the candidate contribution is the full linear sensitivity computation. Independent persistent review and comprehensive priority assessment are pending.

### Complexity and other structural companions

[The split-graph complexity manuscript](im-results/split-complexity-agent4.md) proposes exact optimization FP^{Sigma_2^P[O(log n)]}-completeness under metric reductions, arbitrary threshold Sigma_2^P-completeness, and fixed positive threshold Theta_2^P-completeness. These concern the complexity question still present in v2. They are **not reviewed by the structural review**.

[Agent 4's Sections 3–4](im-results/structural-agent4.md) also construct every positive parameter pair on connected split graphs, refute earlier connectivity/maximum-degree necessities and prove the uniform-corona formula. The original structural results, their new extensions and the complexity candidate have distinct proof and priority obligations.

## Next mathematical decisions

Obtain independent persistent-identity reviews of the exact deletion profile, heterogeneous-corona witness classification and forest sensitivity algorithm. Extend the sensitivity method to graph classes with cycles, or derive an explicit structural classification of strong-domination-stable trees. Resolve the complexity candidate's review gate separately. Any eventual promotion must distinguish historical v1 questions, current-source corrections and companion theorems.
