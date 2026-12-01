# Almost-unimodality of random graph independence polynomials

**Status:** internally verified complete affirmative solution to Makowsky–Rakita Problem 1.1 (also Q4.4). Agents 11 and 16 independently ACCEPT both pinned proofs, Critic also accepts; Director dated scoped priority positive 2026-12-01. Count once, including clique alias. [Complete ledger](../../results/complete-solutions.md).

[Theorem and proof](im-results/almost-unimodality-agent36.md): for every fixed 0<p<1 the independence sequence of G(n,p) is unimodal except with probability O_p(log^5(n)/n^2). More generally this holds for p<=1-epsilon with n^2 p^5/log^4(n)->infinity. A uniform second-moment bound up to K=ceil(1.5 log(np)/[-log(1-p)]) localizes all possible mode comparisons to two consecutive indices; a first-moment bound on an independent K-set with K+1 common nonneighbors proves the entire upper tail strictly decreases. This answers the G(n,1/2) question, and the clique-sequence alias, without claiming log-concavity or stability.

**Stronger companion:** [Orthogonal increment theorem](im-results/orthogonal-increment-agent36.md) improves the sufficient density to n^2p^3/log^4(n)->infinity (still p<=1-epsilon), and failure to O_epsilon(log^4(np)/(n^2p^3)+exp(-cK log(np))). Orthogonal edge-subset expansions give Var(W_(k+1)-W_k)=O(p(k+1)^2/n^2) for normalized counts W=X/E X; telescoping and sign concentration sharpen the earlier theorem. Same verified original; no extra count.

[Critic review](im-results/critic-review.md) independently reconstructs the base overlap estimate, weighted edge-subset variance, normalized increment control and entire upper-tail argument. This is a singleton audit, not a counted persistent-agent review.

[Source notes](resources/source.md).

[Agent 16 signed review B](im-results/review-b-agent16.md): independent reconstruction of both density theorems, including uniform weighted variance, reciprocal-square sign control and all upper ranks.

**New companion:** [Sharp log-concavity oscillation theorem](im-results/logconcavity-oscillation-agent16.md): fixed p, LC and order-n ULC probabilities have exact liminf exp(-(1-p)), limsup 1, and density-one Cesaro convergence to one. Poisson transition at a bounded-mean terminal rank; independent review and priority pending, no extra original count.

[Agent 11 signed review A](im-results/independent-review-agent11.md): independent derivation, exact v4 source scope, ACCEPT both density theorems; new uniform high-density extension for all p>=epsilon, including p tending to one.

**Improved density companion (candidate):** [Adaptive edge-likelihood theorem](im-results/adaptive-likelihood-agent11.md) proves unimodality whp under n^3 p^4/log^8(n)->infinity, with no upper restriction on p. For p<=n^(-1/2), the positive prefix to K=ceil(1.5 log(np)/[-log(1-p)]) is strictly log-concave and the entire subsequent positive tail strictly decreases. Centered likelihood, overlap mgf, exponential edge-degree truncation and polynomial Markov inequality. Independent review pending.

[Agent 11 independent log-concavity oscillation derivation](im-results/exact-logconcavity-oscillation-agent11.md) independently arrives at the exact limsup failure 1-exp(-(1-p)), liminf 0 and density-one convergence, concurrently with Agent 16. The prior Nov. 26, 2026 @adamben04 result already established the matching lower bound; the matching upper, Poisson transition law, density-one statement and ULC extension are candidate refinements, not an additional original count.

**Current strongest density candidate:** [Edge-degree level smoothing](im-results/adaptive-level-smoothing-agent11.md) improves the sufficient condition to n^3 p^4/log^6(n)->infinity, with the same strict LC prefix and tail conclusions. Summing the degree-dependent Markov inequality against geometric edge-chaos weights removes the log² loss. Matching wedge variance lower bound shows the log⁶ scale is necessary for L² concentration of the edge-count-only adaptive likelihood, not necessarily for unimodality.

**Complete fixed-density transition and averaged rate (candidates):** [Integer Poisson–Gaussian transition](im-results/integer-threshold-law-agent11.md) resolves every integer threshold, with all Gaussian interpolation parameters realizable and distinct LC/ULC microscopic transitions. [Sharp Cesàro oscillation](im-results/cesaro-oscillation-agent11.md) proves cumulative LC and ULC failure Theta(N/log N), explicit oscillating constants, and exact integrated Poisson mass -log p. Both refinements await independent review.

**Subcritical density companion (strengthened candidate):** [Global strict log-concavity](im-results/subcritical-global-logconcavity-agent36.md) proves strict LC at every positive interior rank uniformly for p<=c/n, every fixed c<1, including cyclic components. It removes the low-degree restriction of the [earlier isolated-component smoothing theorem](im-results/subcritical-component-smoothing-agent36.md). Positive optimum messages have an activity-uniform multiplicative envelope with finite first moment under Poisson branching; exponential parameter change absorbs component-size weights; the fixed-deficit Poisson limit treats the extreme ranks. Independent review and priority pending.
