# Random graph TF-symmetry edit distance

Source: Bychawski, arXiv:2406.06267, Conjecture 6.5 ([abstract](https://arxiv.org/abs/2406.06267)). Status: candidate complete analytic solution, two independent mathematical reviews accept; novelty versus the 2026 preprint remains unresolved.

[Proof](im-results/support-robustness-agent5.md): for fixed 0<p<1, whp the closest graph with nontrivial TF symmetry is obtained by making one pair of vertices have identical outside neighborhoods. The exact distance is min D(u,v); for reduced targets it is min(D(u,v)+1-A(u,v)). Both are (2p(1-p)+o(1))n, resolving the conjectured lower bound at p=1/2. More sharply, both are n/2-(1+o(1))*sqrt(n log n) at p=1/2. All targets having a TF pair with support >=3 are separated by a linear gap. An expectation corollary independently confirms previously submitted Conjecture 6.6; not a separate novelty claim.

[Agent 25's independent review and supercritical sparse extension](im-results/review-and-sparse-resilience-agent25.md) accepts all four fixed-density assertions at exact blob a01e2e3b2d732bd2b0b71fb07b780e95aadc60d2, confirms the original source statement, and proves the same exact nearest-target formulas for min(p,1-p)n >= (1+epsilon)log n. For rare density c log n/n, c>1, distance is exactly the sum of the two smallest rare-graph degrees whp, plus one for reduced sparse targets and no extra for reduced dense targets. The extension awaits independent review. Full arXiv:2610.30373 remains inaccessible after versioned PDF/HTML and mirror attempts; its abstract gives almost-all stability and instability counts, insufficient to certify novelty. No verified-solution count change.

[Further sparse expectation theorem](im-results/sparse-expectation-window-agent5.md): for p=(4 log n+O(1))/n, E|T|=1+(1+o(1))(n!)²(1-p)^N+o(1). At p=1−exp(−2log(n!)/N)+lambda/N the limit is 1+exp(−lambda). This identifies the rare-empty-graph contribution and a sharp critical window for the full group on all graphs; not conditional on reduction.

## Sharp thresholds for every fixed density

[Agent 43's extension](im-results/fixed-density-extremes-agent43.md) proves, for q=p(1−p), v=2q(1−2q), both ordinary and reduced distance 2qn−(2+o_P(1))√(vn log n), and unequal-component reduced connected nonbipartite distance 4qn−(4+o_P(1))√(vn log n). A degree-truncated second moment handles correlated overlapping pairs for all p∈(0,1). Independent review pending.

[Resilience to genuine/asymmetric instability](im-results/genuine-instability-resilience-agent5.md): whp exact optimal edit distance to a connected nonbipartite reduced unstable target is the two-pair configuration minimum, asymptotic n−(2+o(1))sqrt(n log n); to a connected nonbipartite asymmetric unstable target it is the four-triple configuration minimum, 3n−(3sqrt(2)+o(1))sqrt(n log n). Review and novelty pending.

[Cousin resilience and joint extreme law](im-results/cousin-resilience-and-extreme-law-agent5.md): whp exact min over three pair matching triangles, C=1.5n−(3+o(1))sqrt(n log n). Poisson point process of pair discrepancies gives joint limiting distributions for ordinary/reduced TF, genuine instability, and cousin edit distances. Review and novelty pending.

## Fixed-density Poisson extreme process

[Agent 16's proof and independent review](im-results/fixed-density-poisson-extremes-agent16.md) accepts the exact ordinary/reduced nearest-target formulas and extends the fair-density Poisson process to every fixed 0<p<1. It proves standard Gumbel limits for ordinary/reduced distances, a joint two-extreme-sum law for unequal-component reduced connected nonbipartite targets, and asymptotic vertex-disjointness of all extreme pairs above any fixed cutoff. Degree-truncated conditional resampling controls overlapping correlated pairs. The new theorem awaits independent review and novelty assessment.

[Fixed-density joint pair/triple extreme law](im-results/biased-joint-pair-triple-extreme-law-agent5.md): independent limiting Poisson processes for pair and triple discrepancies at every fixed 0<p<1, using shared-feature truncation and strict overlap exponents. All five edit distances have joint limiting laws; asymmetric-instability fluctuation independent of the other four. Review/novelty pending.

[General symmetric extension Poisson theorem](im-results/symmetric-extension-poisson-agent5.md): joint independent Poisson extremes for arbitrary fixed finite families of non-affine symmetric one-exterior-vertex scores, including maxima/minima and mixed root sizes. Strict overlap via vertex charges; affine scores instead have sums of degree extremes. Prior common-neighbor marginal credited; novelty/review pending.

[Nonsymmetric rooted-extension example, all fixed densities](im-results/nonsymmetric-extension-critical-supercritical.md): candidate complete answer to Vakhrushev–Zhukovskii arXiv:2306.06243 §5 Fig. 2. [Agent 5](im-results/nonsymmetric-extension-subcritical-agent5.md) proves Gumbel/Poisson for p<1/4; p=1/4 has half the independent-pair Poisson intensity; p>1/4 has a two-level Gumbel law with explicit Gamma shift. [Agent 45](im-results/nonsymmetric-extension-window-and-clusters-agent45.md) proves the critical window and stable Cox upper process, including the explicit second-root partition. Review and scoped novelty assessment pending.
