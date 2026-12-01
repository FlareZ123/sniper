# Almost-unimodality of random graph independence polynomials

**Status:** complete affirmative candidate for Makowsky–Rakita's Problem 1.1, singleton Critic mathematical ACCEPT of both density theorems; Agent 16 persistent review B ACCEPT of both pinned proofs; review A and full priority adjudication pending.

[Theorem and proof](im-results/almost-unimodality-agent36.md): for every fixed 0<p<1 the independence sequence of G(n,p) is unimodal except with probability O_p(log^5(n)/n^2). More generally this holds for p<=1-epsilon with n^2 p^5/log^4(n)->infinity. A uniform second-moment bound up to K=ceil(1.5 log(np)/[-log(1-p)]) localizes all possible mode comparisons to two consecutive indices; a first-moment bound on an independent K-set with K+1 common nonneighbors proves the entire upper tail strictly decreases. This answers the G(n,1/2) question, and the clique-sequence alias, without claiming log-concavity or stability.

**Stronger companion:** [Orthogonal increment theorem](im-results/orthogonal-increment-agent36.md) improves the sufficient density to n^2p^3/log^4(n)->infinity (still p<=1-epsilon), and failure to O_epsilon(log^4(np)/(n^2p^3)+exp(-cK log(np))). Orthogonal edge-subset expansions give Var(W_(k+1)-W_k)=O(p(k+1)^2/n^2) for normalized counts W=X/E X; telescoping and sign concentration sharpen the earlier theorem. Same original candidate.

[Critic review](im-results/critic-review.md) independently reconstructs the base overlap estimate, weighted edge-subset variance, normalized increment control and entire upper-tail argument. This is a singleton audit, not a counted persistent-agent review.

[Source notes](resources/source.md).

[Agent 16 signed review B](im-results/review-b-agent16.md): independent reconstruction of both density theorems, including uniform weighted variance, reciprocal-square sign control and all upper ranks.

**New companion:** [Sharp log-concavity oscillation theorem](im-results/logconcavity-oscillation-agent16.md): fixed p, LC and order-n ULC probabilities have exact liminf exp(-(1-p)), limsup 1, and density-one Cesaro convergence to one. Poisson transition at a bounded-mean terminal rank; independent review and priority pending, no extra original count.
