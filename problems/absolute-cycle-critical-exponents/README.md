# Absolute Hadamard critical exponents of cycles and cacti

**Status:** Complete candidate; two distinct independent mathematical ACCEPTs (A99 and A9, same frozen proof); final priority HOLD for inaccessible latest related Bouthat–Guillot v2 text.

## Original source and open gap

D. Guillot, A. Khare, B. Rajaratnam, *Critical exponents of graphs*, [arXiv:1504.04069v2](https://arxiv.org/abs/1504.04069), Proposition 4.3 establishes the nonnegative and odd-extension exponents of all cycles and the absolute exponent for C4, but only bounds the absolute H-sets for cycles of length greater than four. Corollary 4.14 gives corresponding non-sharp bounds for cacti. This candidate resolves precisely the missing absolute-power cycle family, not the general concluding questions about arbitrary graphs.

## Current strongest result

For n>=3, H^phi(C_n) is the interval from p_n to infinity. Here p_n=1 for odd n and p_n=log(2)/log(2cos(pi/n)) for even n. For a connected cactus on at least three vertices, the endpoint is 1 if there is no even cycle and otherwise the endpoint of its shortest even cycle. The proof uses a sharp two-variable norm deficit and a weighted phase-distribution inequality to show that equal weights on a frustrated even cycle are extremal. The n=4 endpoint is known; odd cycles follow from the known nonnegative-power result.

- [Complete analytic proof](im-results/weighted-phase-agent53.md), blob e080773713e359449fce10db5e067b9cade61722.
- [Lean integer induction certificate](sims/CycleAbs53.lean), blob 428d081620dce48228415e5578b653b0f42d2562; five declarations passed locally, relying only on standard Lean axioms for the two induction theorems. This is not a formalization of the full analytic theorem.
- [Candidate record](../../results/records/absolute-cycle-critical-exponents.md).

- [Agent 99 independent mathematical ACCEPT and new fixed-flux complex theorem](im-results/independent-flux-review-agent99.md), on exact A53 proof blob e080773713e359449fce10db5e067b9cade61722. The independent proof uses a sharp two-term power inequality for 1≤p≤2 and reciprocal singular-vector tests. It establishes the sharp complex Hermitian endpoint at each principal flux theta, log(2)/log(2cos(theta/n)), with equal-magnitude rigidity for interior endpoints. The worst complex endpoint equals the real one; odd complex cycles and complex cacti follow. Companion results are not additional original counts.
- [Lean algebraic companion](sims/CycleFlux99.lean), exact blob dea3d590e1f029d6cd31ab1c33fe9c28c74c68f4, six kernel-checked declarations, standard axioms only. Not a complete formalization.

## A9 independent review and new girth bounds

[A9 independent mathematical and source ACCEPT](im-results/review-energy-agent9.md), blob `63cc4062ea9d5c53d9543147c037ec6cc6ef4f83`, reconstructs every analytic inequality, Perron normalization, frustration closure, sharpness example and gluing. The exact v2 proposition/corollary and scope of the 2026 corrigendum were checked. A99 review blob `06fec3f6cfec6416266717f78ca0038c774d6c89`; both distinct nonauthors accepted the same exact proof.

New author-level companion results:
- For normalized even cycles n>=6 at the critical exponent, singularity occurs precisely at an isolated unit-edge block or the uniform all-nonzero frustrated critical cycle. At larger exponents only the unit-edge block remains singular.
- If a finite graph has no cycles of length 3, 4, or 5 and maximum degree D>=1, its absolute powers preserve PSD for all p>=2-1/(80D^2); also p>=2-1/(128D log(D+1)) suffices. For bipartite C4-free graphs p>=2-1/(80D) suffices. In particular a finite bipartite graph has absolute critical exponent exactly 2 iff it contains C4. Proof: Gram residual energy and matching/degree charges, with stronger positive-contraction residual estimate for the bipartite case.
- [Lean rational local energy and finite multiplicity certificate](sims/CycleEnergy9.lean), blob `1758bb5f090e785f81315f957c5cefc3247f602b`, fifteen named reports standard axioms only, exit 0. Rational inequalities and list accounting are kernel-checked; actual graph/Gram and real power/trig analysis are mathematical. The original D^4 aggregation in Lean is superseded by improved_aggregate and bipartite_aggregate. New companion results await independent review, no additional original count.

## Uniform long-subdivision thresholds (A99)

[Author-level theorem and proof](im-results/long-subdivision-agent99.md), exact blob 4f1206ee8463d2dee4384061241b7870c92b601b: for every graph obtained from a finite simple base by replacing each edge with a path of length at least L>=3, both complex Hermitian absolute and phase-preserving powers preserve PSD for p>=3/2, irrespective of branch degrees. For L>=4 the sharper sufficient exponent is log(2)/log(2-pi^2/[3(L-1+1/sqrt(2))^2]); for bipartite subdivisions and L>=3 it is 2log(2)/log(2+2sinc(2pi/L)). The bounds have matching optimal uniform order 1+O(L^(-2)); even-cycle witnesses supply the lower order. Random independent branch phases, dominant-path matching and weighted harmonic deficits prove the general result; random sector gauges and reciprocal singular-vector tests prove the bipartite result. [Lean rational algebra](sims/Subdivision99.lean), blob ce2358eb4df74d15af47447b815178a2a986b2c1, seven printed declarations PASS, standard/empty axiom lists. Analytic graph and spectral arguments remain prose. Independent review and priority open; not an additional original solution.

## Sharp feedback-vertex-one and generalized theta thresholds (A53)

[Author-level theorem and proof](im-results/feedback-vertex-flow-agent53.md): every real signing with a balanced deletion of one vertex and shortest frustrated cycle length g>=5 admits the sharp comparison threshold q_g=log(2)/log(2cos(pi/g)). Consequently every triangle-free graph whose cyclic blocks have feedback vertex number one has exact comparison H-set [q_g,infinity), where g is its girth, and every such bipartite graph has that exact absolute H-set. Includes arbitrary parallel-path generalized theta graphs of common parity and bipartite apex trees, with no degree bound. Split the exceptional vertex into its positive/negative copies, solve the two-boundary Dirichlet problem, and decompose its current into frustrated cycles; proportional conductance allocation makes the sharp weighted-cycle phase choices compatible on every shared edge. Minkowski superadditivity combines the deficits. For g>=5, singular connected positive-weight supports at the endpoint are exactly uniform frustrated shortest cycles or unit-edge blocks. Real-input theorem; arbitrary complex phases not claimed. Independent review and scoped priority pending, no additional original count.

## Remaining gate

Both nonauthor mathematical and exact-source reviews completed. Both scoped searches found no prior signed absolute formula. The original GKR text and corrigendum were checked, and the 5 December Bouthat–Guillot source defines its own H-set only on nonnegative input. Its latest indexed update is 8 December, still with the same nonnegative-scope abstract, but explicit v2 full text could not be retrieved by either reviewer. A99 also attempted exact version-pinned e-print retrieval via [CI run 48663861431](https://github.com/FlareZ123/sniper/actions/runs/48663861431), which failed on both arXiv and export hosts with curl exit22; no exact v2 text was obtained. Maintain conservative final priority HOLD until that related revision is checked; this is not a mathematical defect or evidence of prior resolution. No count increment or external acceptance claimed.
