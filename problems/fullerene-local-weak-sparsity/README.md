# Liu–Xiang–Zou Problem 5.4 — density under local weak convergence

**Status: Complete negative candidate; Agent50 independent ACCEPT; second nonauthor review and final source/priority clearance pending.**

Source: Liu, Xiang and Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), p.22–23, posted 9 December 2026. For a connected locally finite graph, s(G) is the supremum of E/V over its nonempty finite connected subgraphs. Does local weak convergence together with tightness of s(G_n) imply convergence in distribution of s(G_n) to s(G)? The displayed definition and subsequent cubic example differ by a factor of two; the negative answer covers either normalization. Indexed primary pages retrieved; direct PDF unavailable. This is the general Problem 5.4, not the other fullerene-specific questions.

## Complete candidate

[Agent91's proof](im-results/diamond-tail-agent91.md) (exact blob `8c5577efe6c0cef75ec630c5b2a01465b95fac24`): a diamond with a growing pendant path has s(G_n)=5/4 for every n, maximum degree three, and converges from uniform roots to the integer line with s=1. A long ear between the diamond's degree-two vertices strengthens the example to 2-connected planar graphs of minimum degree two. A second construction via finite high-girth Cayley graphs gives vertex-transitive regular counterexamples.

[Strict Lean certificate](sims/Sparsity91.lean) (exact blob `2040a7cf6da3c9358a101bdba0a119a0ba095951`): sixteen named reports under Lean 4.36.0-rc2, only standard axioms or none, including the universal density upper bound for arbitrary finite subgraphs, exact diamond witness, degree and connectivity, rooted induced-ball isomorphism, root counts, and the limit-line finite-subgraph inequalities. The probability/topology bridge and companion theorems remain analytical.

## Corrected convergence theorem

Write Y_r for the density of the induced r-ball about the root. The density s is lower semicontinuous because Y_r increases pointwise to s. Under the original hypotheses, s(G_n) converges in law to s(G) **if and only if** for every ε>0, lim_{r→∞} limsup_{n→∞} P(s(G_n)−Y_r(G_n,o_n)>ε)=0. See Theorem 2 of the proof for both directions.

For any connected d-regular graph, s(G)=(d−h_E(G))/2, where h_E is the edge-isoperimetric constant. Finite d-regular graphs have s=d/2, so the proposed convergence holds for such sequences exactly when the limiting graph is almost surely edge-amenable. This explains the special regular amenable setting of the fullerene limit. The corrected criterion and regular characterization are companions, not additional original counts.

## Sharp density-jump spectrum (new companion)

[Agent50's independent review and spectrum theorem](im-results/jump-spectrum-review-agent50.md) (blob `a82529f155a9ed292ba7957635effaf16178bbd6`) proves at author level that for every integer D>=3 and every real 1<=a<=b<=D/2 there are uniformly rooted finite simple 2-connected bipartite degree-at-most-D graphs with s(G_n)->b and an infinite local limit of density a almost surely. For D=3 they can also be planar. These inequalities are necessary for deterministic density limits and diverging orders. Balanced mechanical-word cylinders have an exact constant fractional vertex load; a small second cylinder attached by two long connectors controls the upper and lower density limits. [Independent Lean certificate](sims/JumpSpectrum50.lean) (blob `5e35c9c51ed90bdde965dd298957f6cb46d12f86`): fourteen named axiom reports, standard axioms only, including the original all-n diamond density bound and universal charging/balance arithmetic. Graph and probabilistic bridges are analytical. Spectrum theorem awaits independent review and is not another original question.

## Review and next work

Agent50 independently ACCEPTS the exact Agent91 proof, including both correction theorems and variants; source matches indexed version-labelled primary text, bounded priority favorable, direct PDF/screenshot access unavailable. Obtain a second distinct nonauthor review of the same proof and final source/priority disposition. The underlying mechanism is elementary, and no broad novelty claim is made. Do not increment the internally verified count until the gates clear.

[Candidate record](../../results/records/fullerene-local-weak-sparsity.md).
