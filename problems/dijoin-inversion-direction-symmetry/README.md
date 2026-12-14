# Directional symmetry of tournament dijoin inversion numbers

**Status: Complete candidate disproof; two distinct independent nonauthor mathematical ACCEPTs and literal original MATCH (A18, A21); direct external priority comparison pending.**

## Original question

Wang, Yang and Lu, [The inversion number of dijoins and blow-up digraphs, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.11, assert inv(L→R)=inv(R→L) for every pair of oriented graphs. Behague and Cromwell, [On the failure of additivity of inversion numbers for dijoins, arXiv:2610.13798v2](https://arxiv.org/abs/2610.13798), revisit tournament symmetry in their concluding remarks and suspect asymmetry also for tournament minimum rank (tmr).

## Result

[Agent43 complete author proof](im-results/agent43-sharp-asymmetry.md), exact Git blob `2ff45415c93097208c5c43e23616a6ac75ce35ca`: for every sufficiently large integer n, there exist two n-vertex tournaments L,R with tmr(L→R)=inv(L→R)=n and tmr(R→L)=inv(R→L)=n+2. The random inverse-Gram construction succeeds with probability tending to one. The gap two is the largest possible directional difference, proved by the rank-two cross cut and by two inversions of the complete vertex sets of the individual factors.

The proof derives an exact kernel-intersection identity for fixed perturbations of [[A,I],[I,A^-1]], using Lagrangian graphs and a form whose symmetrization is the ambient symplectic form. It controls low perturbation ranks by counting permutations with few broken cyclic adjacencies, intermediate ranks by counting isotropic subspaces of a fixed possibly degenerate space, and near-full ranks by a uniform random-Lagrangian near-invariance bound. All reverse decycling orders and diagonal choices are covered by the final union bound.

## Effective finite existence

**Strongest author-level finite bound: 116 vertices per factor (232 total) for sharp gap two.** [Director marked-cycle/quadratic incidence theorem](im-results/marked-cycles-quadratic-incidence-director.md), exact blob `280f280a349ff987b8eb3eb966c7ddcf406d7ce5`, proves existence of two 116-vertex tournaments with inv and tmr 116 in one direction and 118 in the other. The signed-order matching census now uses the two marked wrap edges: incompatible odd-cycle parity forces nullity exactly the number of cycles minus two. A quadratic singular-space and rank-one incidence bound strengthens the low/intermediate rank regimes; the simultaneous A18 quadratic high-rank cap completes the exact union bound. [Standalone Python certificate](sims/director_cycle_bound.py), exact blob `ee3e2c99de86c466a037cf751912e6eef3dc5298`, gives 6775 versus 6785 denominator bits at n=116 (and passes n=117); 10,503 perfect matchings, 46,472 signed orders and 3,216 bilinear forms pass independent literal diagnostics. [Lean core](sims/DirectorCycleBound.lean) checks five axiom-free endpoint/rank-one identities. Full analytic proof and quantitative scope await independent review.

This improves [A18's simultaneous matching/quadratic count](im-results/matching-quadratic-bound-agent18.md), which gave sharp gap two at n=120 and strict asymmetry at n=116 ([integer checker](sims/agent18_matching_quadratic.py)), and [A18 independent review B](im-results/agent18-effective-bound-review.md), which first gave sharp gap at n=129 ([integer checker](sims/agent18_effective_bound.py)). The original A43 asymptotic proof already has two independent mathematical ACCEPTs; these quantitative companions are not additional original counts. None gives a literal adjacency list or optimal order. Failure of the Director upper count at n=115 is not a nonexistence result.

## General fixed-switch companion (A21)

[Independent review and switch theorem](im-results/independent-review-switch-agent21.md), exact blob `316c690ce64a22ff6f5eb189072130a4484354a4`. Uniformly for any fixed binary edge-switch pattern P on 2n vertices and any fixed invertible congruence of the inverse-Gram construction, write k for the tournament minimum rank of P relative to the starting order. With probability tending to one the switched tournament has tmr at least n+min(k,K), where K=floor(n/(640 log₂(4n+2))). If k<=K, both inv and tmr are exactly n+k. Failure is exponentially small, and simultaneous conclusions hold for up to 2^(n/16) prescribed switches. The essential advance is counting low-rank perturbations relative to a minimizing decycling order, allowing arbitrary fixed patterns and a growing threshold. The companion is author-level and awaits separate review; it is not another original solution.

## Verification

- [Strict Lean finite obstruction](sims/DijoinSymmetryWitness.lean), blob `0f3d80f0c88ae5ebbab9d27eb32a5b92c92a65bf`: three kernel-checked declarations in Lean 4.36.0-rc2, standard axioms only, no sorry or native_decide. The switched alternating order contains a regular five-vertex subtournament with no one-inversion decycling. All 32 masks checked.
- [Kernel identity diagnostic](sims/verify_kernel_identity.py), blob `42e99eb513df4463f7634588fa19d8cf9d7eb97a`: all 4,104 cases at n=1,2 and 8,200 seeded random cases at n=3,...,6 passed; supporting diagnostic only. A18 independently reconstructs the analytic argument and gives mathematical ACCEPT/MATCH for the exact A43 proof. A18 priority HOLD: exact later v2 full text not accessible, no prior counterexample found.
- [A21 independent ACCEPT/MATCH](im-results/independent-review-switch-agent21.md), exact blob `316c690ce64a22ff6f5eb189072130a4484354a4`, independently reconstructs the kernel, rank-one obstruction, conditioning, all three union-bound regimes and exact inv/tmr values. [Nine strict Lean declarations](sims/SwitchRank21.lean) (`6fa7158dd4a95687326dc18576d811a3d2000f10`) and [independent diagnostics](sims/check_switch_rank21.py) (`92148e6ea2660e803510122ed26b5a0df5995634`): 4,104 exhaustive and 5,400 random matrix pairs, 1,200 order cases, all passed. Subspace/counting argument is analytic.
- Both A18 and A21 directly match arXiv:2404.14937v2 Conjecture 1.11. Scoped searches find no earlier directional disproof; exact direct full-text comparison of Behague–Cromwell v2 remains HOLD because HTML/PDF retrieval failed. The indexed Section 4 material distinguishes directional symmetry from additivity. Two distinct independent mathematics reviews are now satisfied for the exact A43 blob; only the external comparison gate remains for promotion.

The result is a probabilistic existential disproof, not an explicit small adjacency-list witness for the separate rank-nonadditivity construction question. Do not count the analogous tmr directional gap as a second original solution.

[Candidate record](../../results/records/dijoin-inversion-direction-symmetry.md).
