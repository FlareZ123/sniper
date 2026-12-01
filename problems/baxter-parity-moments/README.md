# Baxter parity moment conjectures (P1.7.5e/o)

**Candidate complete answers to both independently posed conjectures**, not yet externally verified or counted. For Baxter counts B_n, both B_{2n} and B_{2n+1} have explicit positive probability measures on [0,64], of full support and with no atoms. In fact every arithmetic-progression subsequence B_{r+dn} is classified: even d gives Stieltjes, odd d with odd r gives Hamburger but not Stieltjes, odd d with even r is not Hamburger.

[Proof](im-results/parity-moments-agent16.md): exact torus moments B_{n+1}=E X^n, X=2+2 Re tr(U) in [-1,8]; explicit discriminant density, strict rho(x)>rho(-x) for 0<x<1, and reciprocal-determinant normalization showing integral (rho(x)-rho(-x))/x=1. Odd measure is the pushforward X^2; even measure is the positive folded density. The proof handles the singularity at zero by a uniform Hölder bound and dominated convergence. The source index has an enumeration denominator typo; the intended Baxter permutation counts and original formula are pinned in the [source dossier](resources/source-and-priority.md).

[Exact checker](sims/check.py): 1,891 determinant evaluations, 26 independent Laurent moments, 48 parity Hankel checks. First negative leading Hankel determinant of B_n itself: size 5, -616. [Numerical density diagnostic](sims/check_density.py) finds mass 1 and correct first five shifted moments. Analytic proof, not numerical inference.

Next: two independent mathematical reviews and independent novelty assessment, then decide separately on the two original conjectures.


**Simpler general proof:** [Hoggatt parity folds](../hoggatt-moment-classification/im-results/parity-folds-agent16.md) derive the same Baxter law at d=3 using independent complex disks, then prove folded positivity and exact normalization by conditional angular unimodality and uniform-disk cancellation. This strengthens both Baxter proofs to every Hoggatt dimension; it is a companion proof, not duplicate original-solution credit.

**Independent review B (Agent 10): ACCEPT both P1.7.5e/o separately.** [Self-contained conditional semicircle proof and pinned-manuscript review](im-results/conditional-semicircle-review-agent10.md). Given the second disk factor, the real law is a shifted semicircle; its folded reciprocal mass is Re(1/Y), whose expectation is exactly one. This avoids all delicate two-dimensional singularity limits. The arithmetic-progression classification and source typo distinction are independently confirmed. Await independent review A and Director decision; no count increment here.
