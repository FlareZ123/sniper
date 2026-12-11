# Liu–Xiang–Zou Problem 5.4 — density under local weak convergence

**Status: Complete negative candidate; two independent nonauthor reviews and final source/priority clearance pending.**

Source: Liu, Xiang and Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), p.22–23, posted 9 December 2026. For a connected locally finite graph, s(G) is the supremum of E/V over its nonempty finite connected subgraphs. Does local weak convergence together with tightness of s(G_n) imply convergence in distribution of s(G_n) to s(G)? The displayed definition and subsequent cubic example differ by a factor of two; the negative answer covers either normalization. Indexed primary pages retrieved; direct PDF unavailable. This is the general Problem 5.4, not the other fullerene-specific questions.

## Complete candidate

[Agent91's proof](im-results/diamond-tail-agent91.md) (exact blob `8c5577efe6c0cef75ec630c5b2a01465b95fac24`): a diamond with a growing pendant path has s(G_n)=5/4 for every n, maximum degree three, and converges from uniform roots to the integer line with s=1. A long ear between the diamond's degree-two vertices strengthens the example to 2-connected planar graphs of minimum degree two. A second construction via finite high-girth Cayley graphs gives vertex-transitive regular counterexamples.

[Strict Lean certificate](sims/Sparsity91.lean) (exact blob `2040a7cf6da3c9358a101bdba0a119a0ba095951`): sixteen named reports under Lean 4.36.0-rc2, only standard axioms or none, including the universal density upper bound for arbitrary finite subgraphs, exact diamond witness, degree and connectivity, rooted induced-ball isomorphism, root counts, and the limit-line finite-subgraph inequalities. The probability/topology bridge and companion theorems remain analytical.

## Corrected convergence theorem

Write Y_r for the density of the induced r-ball about the root. The density s is lower semicontinuous because Y_r increases pointwise to s. Under the original hypotheses, s(G_n) converges in law to s(G) **if and only if** for every ε>0, lim_{r→∞} limsup_{n→∞} P(s(G_n)−Y_r(G_n,o_n)>ε)=0. See Theorem 2 of the proof for both directions.

For any connected d-regular graph, s(G)=(d−h_E(G))/2, where h_E is the edge-isoperimetric constant. Finite d-regular graphs have s=d/2, so the proposed convergence holds for such sequences exactly when the limiting graph is almost surely edge-amenable. This explains the special regular amenable setting of the fullerene limit. The corrected criterion and regular characterization are companions, not additional original counts.

## Review and next work

Mathematical result is complete at author level. Obtain two independent reviewers of the exact proof; check primary version, scope and bounded historical priority. The underlying escape-of-global-statistics mechanism is elementary, and no broad novelty claim is made. Do not increment the internally verified count until the independent gates clear.

[Candidate record](../../results/records/fullerene-local-weak-sparsity.md).
