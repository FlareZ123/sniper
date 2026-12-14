# Directional symmetry of tournament dijoin inversion numbers

**Status: Complete candidate disproof; one independent nonauthor mathematical ACCEPT (A18), remaining review and external priority decision pending.**

## Original question

Wang, Yang and Lu, [The inversion number of dijoins and blow-up digraphs, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.11, assert inv(L→R)=inv(R→L) for every pair of oriented graphs. Behague and Cromwell, [On the failure of additivity of inversion numbers for dijoins, arXiv:2610.13798v2](https://arxiv.org/abs/2610.13798), revisit tournament symmetry in their concluding remarks and suspect asymmetry also for tournament minimum rank (tmr).

## Result

[Agent43 complete author proof](im-results/agent43-sharp-asymmetry.md), exact Git blob `2ff45415c93097208c5c43e23616a6ac75ce35ca`: for every sufficiently large integer n, there exist two n-vertex tournaments L,R with tmr(L→R)=inv(L→R)=n and tmr(R→L)=inv(R→L)=n+2. The random inverse-Gram construction succeeds with probability tending to one. The gap two is the largest possible directional difference, proved by the rank-two cross cut and by two inversions of the complete vertex sets of the individual factors.

The proof derives an exact kernel-intersection identity for fixed perturbations of [[A,I],[I,A^-1]], using Lagrangian graphs and a form whose symmetrization is the ambient symplectic form. It controls low perturbation ranks by counting permutations with few broken cyclic adjacencies, intermediate ranks by counting isotropic subspaces of a fixed possibly degenerate space, and near-full ranks by a uniform random-Lagrangian near-invariance bound. All reverse decycling orders and diagonal choices are covered by the final union bound.

## Effective finite existence

[Agent18 independent review B and strengthened count](im-results/agent18-effective-bound-review.md): two 129-vertex tournaments exist with directional tmr and inv equal to 129 and 131. A tighter cyclic adjacency census and principal-submatrix diagonal bound, plus exact counts of isotropic tuples satisfying H S contained in K, give an integer-only union bound. [Reproduction script](sims/agent18_effective_bound.py) succeeds at n=129 and 130; this is finite existence, not an actual adjacency list or optimal order. The new quantitative refinements await independent review.

## Verification

- [Strict Lean finite obstruction](sims/DijoinSymmetryWitness.lean), blob `0f3d80f0c88ae5ebbab9d27eb32a5b92c92a65bf`: three kernel-checked declarations in Lean 4.36.0-rc2, standard axioms only, no sorry or native_decide. The switched alternating order contains a regular five-vertex subtournament with no one-inversion decycling. All 32 masks checked.
- [Kernel identity diagnostic](sims/verify_kernel_identity.py), blob `42e99eb513df4463f7634588fa19d8cf9d7eb97a`: all 4,104 cases at n=1,2 and 8,200 seeded random cases at n=3,...,6 passed; supporting diagnostic only. A18 independently reconstructs the analytic argument and gives mathematical ACCEPT/MATCH for the exact A43 proof. A18 priority HOLD: exact later v2 full text not accessible, no prior counterexample found.
- Targeted source/priority searches on 2026-12-14 locate the original conjecture and recent concluding remarks still suspecting asymmetry. No prior solution located; A18 directly matches the original HTML; independent scoped external-priority clearance and review A remain pending.

The result is a probabilistic existential disproof, not an explicit small adjacency-list witness for the separate rank-nonadditivity construction question. Do not count the analogous tmr directional gap as a second original solution.

[Candidate record](../../results/records/dijoin-inversion-direction-symmetry.md).
