# Refined vector balancing in parity-mismatched dimension

**Status:** Proposed — original open question; no solution claimed.  
**Original source:** L. Hollom, J. Portier, and V. H. Souza, “Double-jump phase transition for the reverse Littlewood–Offord problem,” *Journal of the London Mathematical Society* 113 (2026), no. 5, e70539, DOI [10.1112/jlms.70539](https://doi.org/10.1112/jlms.70539). First published 14 May 2026. Open-access published version: [Wiley](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70539); preprint [arXiv:2503.24202](https://arxiv.org/abs/2503.24202).  
**Exact source location:** Question 1.9 (“Refined vector balancing”), repeated in §7, around page 26 of the published paper.  
**Open-status evidence (accessed 2026-12-14):** The published article explicitly says the question “remains open” and specifies that it remains unsolved for every dimension $d\geq3$. This is a dated author-stated open status, not a claim that no later result exists; the current literature check found no later resolution.

## Original question

For every integer $d\geq3$, every positive integer $n$ with $n\not\equiv d\pmod 2$, and every sequence of unit vectors
$$
v_1,\ldots,v_n\in\mathbb R^d,\qquad \|v_i\|_2=1,
$$
does there exist a signing $\eta_1,\ldots,\eta_n\in\{-1,1\}$ such that
$$
\left\|\sum_{i=1}^n\eta_i v_i\right\|_2\leq\sqrt{d-1}\,?
$$
The original question is posed for all $d\geq1$; the authors state it is unresolved for every $d\geq3$. This dossier focuses on that unresolved range. The inequality is non-strict.

## Literature and established context

- In dimension two with odd $n$, the radius-one assertion is Swanepoel’s vector-balancing theorem (cited by Hollom–Portier–Souza as Theorem 1.5); it is exactly the $d=2$, parity-mismatched case.
- Hollom–Portier–Souza explain that a positive answer would imply their critical reverse Littlewood–Offord radius $r_c^*(d)=\sqrt{d-1}$. Their published paper gives only the bracket $\sqrt{d-1}\leq r_c^*(d)\leq\sqrt d$ in general and explicitly leaves the balancing question open for $d\geq3$.
- Their Theorem 1.8 gives, for each $d$, examples at radius $\sqrt{d-1}$ with small-ball probability at most $C_d n^{-(d+1)/2}$, improved in the discussion to an exponential upper bound via Sorkin’s construction. This concerns probability of a random signing landing in the ball; it does not contradict the existence of at least one signing.
- The general Beck bound at radius $\sqrt d$ is weaker by exactly one unit in squared radius and does not settle this question.

## Initial deductions (elementary, not a solution)

0. **Small-$n$ range.** If $n\leq d-1$, averaging over all signings gives $\mathbb E\|\sum_i\eta_i v_i\|_2^2=n$, so at least one signing has squared norm at most $n\leq d-1$. Thus only $n\geq d+1$ requires new work (the parity mismatch excludes $n=d$).
1. **Orthogonal-type configurations.** If every $v_i$ is one of the vectors $\pm e_1,\ldots,\pm e_d$ for an orthonormal basis, group the vectors by coordinate. For coordinate $j$, the signed coordinate sum can be made $0$ when its multiplicity is even and has absolute value $1$ when odd. The number of odd multiplicities has parity $n$, hence differs in parity from $d$; it is therefore at most $d-1$. This gives squared norm at most $d-1$, exactly as required, for this subclass.
2. **A conditional LP-rounding reduction.** Let $V:\mathbb R^n\to\mathbb R^d$ be $Vx=\sum_i x_i v_i$, and take an extreme point $x$ of the nonempty polytope $P=\{x\in[-1,1]^n:Vx=0\}$. At most $d$ coordinates of $x$ lie strictly between $-1$ and $1$: otherwise a nonzero kernel perturbation supported on the free coordinates preserves the box constraints for sufficiently small perturbations, contradicting extremality. Fix the boundary coordinates and independently round each free coordinate $x_i$ to a sign with mean $x_i$. The expected squared norm of the rounded signed sum is exactly $\sum_{i\in F}(1-x_i^2)$, because the rounding errors are independent, centered, and the $v_i$ are unit. Thus the desired bound follows if an extreme point can be found with at most $d-1$ free coordinates, or with exactly $d$ free coordinates and $\sum_{i\in F}x_i^2\geq1$. The unresolved case is an extreme point with exactly $d$ free coordinates and squared free-coordinate mass below $1$; this reduction alone does not rule it out.
3. The parity hypothesis is not used in the conditional rounding estimate. Any successful use of parity must therefore enter through a stronger choice of extreme point, a non-independent rounding, or a structural property of the boundary coordinates.

## Formalized arithmetic sublemma

The file sims/VectorBalancing66.lean compiles with Lean 4.36.0-rc2 (core Std, no Mathlib imports). It proves that the number of odd entries in a length-$d$ list has the same parity as the sum of its entries, and hence is at most $d-1$ when the sum parity differs from $d$. This is the exact parity-count step used in the orthogonal-type argument above. It does not formalize vector geometry or solve the unrestricted problem.

## Proof obligations and research plan

- Decide whether the conditional LP-rounding reduction can be strengthened using $n-d$ odd boundary coordinates. In particular, determine whether the fixed boundary-vector sum forces either a different extreme point with fewer than $d$ free coordinates or a correlated rounding with expected squared error at most $d-1$.
- Exact stress tests in dimensions 3 and 4 already refute the auxiliary claim that the free-coordinate mass must be at least 1: see [the exact LP-rounding stress test](im-results/lp-rounding-stress-test.md) and its rational checker. These configurations still have explicit signings well inside the target ball, so they are not counterexamples to the original theorem. The remaining task is to find a stronger rounding or boundary-vector argument.
- Develop an exact finite-dimensional certificate or a compactness/induction argument. Any finite search must enumerate a mathematically justified class and cannot establish the unrestricted theorem.
- Compare carefully with Bárány–Grinberg, Spencer, Sevast’yanov, and Swanepoel; verify the exact hypotheses before importing any vector-balancing statement.
- Formalize the finite rounding identity and the orthogonal-type parity case in Lean once the formal statement is chosen. A Lean formalization of only these elementary reductions is supporting evidence, not a proof of the open question.

## Scope and status discipline

This is a new target registration, not a complete solution or candidate proof. No original-problem solution count changes. Keep any computational search and failed approaches in im-results/; place only rigorously established partial theorems in results/.
