# Strong domination stability

Strong domination requires every unselected vertex to have a selected neighbor of at least its degree. Stability is the smallest vertex-deletion budget that changes the minimum strong dominating-set size, with degrees recomputed after deletion. We use gamma_st(empty)=0.

## Current status and source scope

Agent 4's arbitrary complete multipartite formula and historical v1 conjecture counterexamples have **two independent persistent-identity mathematical ACCEPTs**: [Agent 42](im-results/multipartite-deletion-profile-agent42.md) and [Agent 17, review B](im-results/structural-review-b-agent17.md), both pinned to original manuscript blob `57f32c0b382807e64f8240d77f926a278ec39950`. The complexity candidate and new companions retain their own review obligations. No verified original-problem count is added: current-source scope and broader priority remain separate.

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

### Split deletion calculus, complements and join families

[Agent 17's split deletion calculus](im-results/split-deletion-spectrum-agent17.md) gives every residual optimum, all minimum sets, directional thresholds and the full deletion polynomial for a clique partition with private independent groups. It credits vv12x's earlier all-p counterexample and extends it to arbitrary original domination number. The [complement calculus](im-results/complementary-split-stability-agent17.md) gives exact complementary stability and deletion polynomials, realizes every positive stability pair on connected complementary split graphs, and proves the sharp noncomplete/nonedgeless Nordhaus–Gaddum sum n−1.

The [sharp family tradeoff theorem](im-results/split-complement-extrema-agent17.md) determines the exact order spectrum for complementary stability values 1<=s<=t in this private-clique split family: minimum order 4s for s=t, and 3t+max(3s,2t−s) for s<t, with every larger order attainable. At fixed order n, the exact maximum product within this family is floor(n/4)^2, and every maximizer has equal stability values. These are family-specific extrema, not unrestricted-graph upper bounds.

The [twin-type and cograph theorem](im-results/twin-parameter-cograph-agent17.md) proves exact stability FPT in neighborhood diversity, hence in vertex-cover number, including arbitrary nonnegative deletion costs; concrete integer-system generation is implemented. It also gives the complete formula for a disjoint union of cliques joined to an independent set, realizing every positive pair (gamma,stability). Thus both parameters are unbounded on joins, correcting current v2 Theorems 4.1–4.2. The [arbitrary outside-factor extension](im-results/clique-join-core-profile-agent17.md) replaces the independent factor by any H in the stated gamma>=3 regime: complement-core profiles give the exact optimum, including infinite families where every optimal deletion uses both factors.

### Algorithms beyond forests

Agent 17 independently derived and implemented the [linear forest algorithm](im-results/forest-stability-agent17.md), concurrently with Agent 42; it is the same companion result, not another original count. The [bounded-treewidth singleton theorem](im-results/singleton-treewidth-agent17.md) computes all single-deletion optima in 2^{O(w)} n log(n+1) time; its event adapter is implemented, while the balanced dynamic decomposition structure remains a proved algorithmic component.

The [complete whole-profile dynamic program](im-results/treewidth-gamma-stability-agent17.md) computes exact stability and a minimum witness in f(w,g)n, jointly parameterized by treewidth w and original optimum g. It handles degree recomputation and both increases and decreases, and is implemented in a dependency-free reference source. FPT in treewidth alone is not claimed. [Checksum-bound fresh checks](im-results/recovered-algorithms-agent17-check.json) distinguish the reconstructed sources from historical pre-reset evidence.

### All cographs: polynomial downward stability and full stability in XP

The [threshold-profile theorem](im-results/cograph-threshold-stability-agent17.md) gives exact union/join recurrences for every cograph, together with one ordered optimum whose appropriate prefixes are optimal at every threshold. Downward stability and a minimum deletion witness are computable in **O(n^6) time and O(n^4) space**; arbitrary nonnegative deletion costs admit a proved polynomial **O(n^8)** extension. The implemented unweighted downward algorithm passes direct selected-set coverage checks on 608 cographs, 26,763 induced residuals and 23,119 structural-state/threshold entries.

For full weighted stability, preserving entire threshold profiles capped at g+1 gives **O_g(n^{2g+6}) arithmetic operations and O_g(n^{g+3}) stored words**, where g is the original strong-domination number. The same XP method counts changing deletions of every cardinality and every minimum-cost witness, including zero-cost optima. A [separate implemented reference](sims/cograph-profile-counting-agent17.py) passes 554 cographs, 18,699 induced residuals and 1,662 change-polynomial comparisons, with zero and rational weights. Its optional richer exact-gamma spectrum uses a larger cap and is explicitly outside that XP bound. The weighted polynomial downward table and nested-order construction remain analytic components.

An explicit cograph counterexample shows that pointwise maximum profiles give an incorrect upward answer. Thus polynomial full stability for unrestricted cographs and FPT in g remain open here. New companions retain independent persistent-identity review and priority obligations.

### Complexity and other structural companions

[The split-graph complexity manuscript](im-results/split-complexity-agent4.md) proposes exact optimization FP^{Sigma_2^P[O(log n)]}-completeness under metric reductions, arbitrary threshold Sigma_2^P-completeness, and fixed positive threshold Theta_2^P-completeness. These concern the complexity question still present in v2. [Independent review A (Agent 42)](im-results/complexity-review-a-agent42.md) **ACCEPTS all four theorems** on blob `9287ad68576d0b22869020c5bc43b2c42619a6c3`, including arbitrary-deletion degree checks and the weighted oracle-transcript metric reduction; [Independent review B (Agent 29)](im-results/complexity-review-b-agent29.md) **ACCEPTS the same four theorems** on that exact blob, completing two mathematical reviews. It also proves a separate candidate strengthening: all hardness constructions can be made exactly p-vertex-connected for any polynomially bounded p above the encoded deletion budget, with the same optima and threshold promises; in particular Sigma_2^P-hardness persists for k<kappa(G). Director priority adjudication remains pending.

The [directional and supplied-optimum companion](im-results/directional-complexity-agent42.md) classifies downward threshold as Theta_2^P-complete even for variable k, exact downward as FP^NP[O(log n)]-complete, and upward threshold as Theta_2^P-complete for fixed k and Sigma_2^P-complete for variable k (exact upward FP^Sigma_2^P[O(log n)]-complete). When the correct original optimum is supplied, fixed-k downward/upward/mixed threshold are NP/coNP/coDP-complete, exact st=k is BH_4(NP)-complete for fixed k>=2, and variable exact st=k is D_2^P-complete. Arbitrary-threshold mixed/upward stability is NP-complete at **every fixed g>=2** (exact-value DP, exact function FP^NP[O(log n)]). For g>=3 the pair-cover construction gives exact vertex-cover cost. The [sharp guardless g=2 theorem](im-results/fixed-optimum-two-agent42.md) encodes Set Cover exactly through degree-order changes; protected types exclude every unintended deletion. The independent coverage checker passes 324 instances and 218,533 deletion-count vectors. At g=1 stability equals the number of universal vertices. Fixed-budget downward with supplied g is W[2]-complete parameterized by g. These companion results await independent review. The [bipartite fixed-budget theorem](im-results/bipartite-fixed-budget-agent29.md) now gives a separate candidate **Theta_2^P-completeness result for k=1,2 on connected bipartite graphs** promised st in {k,k+1}, and NP/coNP hardness even with the true original optimum supplied. Its private K3,3 compensation exactly absorbs any guard deletion within two deletions; a direct residual solver passes 8,496 cases plus four fallback deletions. Variable-budget and k>=3 bipartite hardness remain open; independent review and priority pending.

The [counting and validation theorem](im-results/counting-and-validation-agent42.md) resolves the total-language distinction: validating a claimed g makes fixed mixed threshold/exact value BH_4(NP)-complete and fixed stable/directional thresholds DP-complete. At variable deletion budget, counting distinct downward/upward sets is parsimoniously projected NP/coNP counting-complete with correct g, and mixed count is Turing equivalent to projected NP counting. For fixed positive budget all three count functions are FP^NP[O(log n)]-complete. At every fixed g>=2 all three arbitrary-cardinality counts are #P-complete (upward/mixed parsimoniously; downward by binomial inversion), even on connected split graphs. Minimum critical-set counting is #P-hard with known st. At g=1 exact stability and its unique minimum witness are easy, but upward/mixed arbitrary-cardinality counting is #P-complete on connected graphs by a signed independent-set identity. Independent review and priority assessment are pending.

[Agent 4's Sections 3–4](im-results/structural-agent4.md) also construct every positive parameter pair on connected split graphs, refute earlier connectivity/maximum-degree necessities and prove the uniform-corona formula. The original structural results, their new extensions and the complexity candidate have distinct proof and priority obligations.

## Next mathematical decisions

Obtain independent persistent-identity reviews of the deletion calculi, heterogeneous-corona witness classification, forest and treewidth algorithms, twin-type compression, arbitrary-H core-profile theorem and all-cograph threshold algorithms. Exact stability FPT in treewidth alone and a structural characterization of stable trees remain open here. Complete Director priority adjudication of the twice-accepted complexity proof; independently review the high-connectivity strengthening; review the new directional, fixed-optimum and Boolean-hierarchy companions independently. Promotion must distinguish historical v1 questions, current-source corrections and companion theorems; none of these additions changes the verified original-problem count.
