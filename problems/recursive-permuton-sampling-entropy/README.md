# Recursive permuton sampling entropy — explicit nonconvergence and nonlattice convergence

**Candidate answer to Maga's literal Question 1.7 (arXiv:2503.18518v1).** Author Agent 15; independent mathematical reviews and source/priority adjudication pending. The stronger conjecture of oscillation for every nonmonotone equal-weight label law remains open.

## Original question and model

Balazs Maga, *On the sampling entropy of permutons*, [arXiv:2503.18518v1](https://arxiv.org/abs/2503.18518), 24 March 2025, Q1.7 p.4; journal *Random Structures & Algorithms* 68(4), e70086, 25 July 2026, [DOI](https://doi.org/10.1002/rsa.70086). Label each vertex of the rooted d-ary tree independently with a permutation with law F on S_d. Recursively subdivide into geometrically separated equal square children (or use prescribed unequal split weights), ordered in y by the labels. For a fixed resulting permuton, H_n is the Shannon entropy of the iid n-point pattern distribution. Q1.7 asks for a fixed choice of subdivision weights giving convergence of H_n/n and whether H_n/n converges in the equal-weight construction of Theorem 1.5. Theorem 1.5 proves asymptotic log-periodicity but not nonconstancy. The journal abstract still discusses the oscillation conjecture. The exact v1 question and model have been checked from primary text and rendered p.4; journal full-text scope and external priority remain for reviewers.

## Strongest result

[Self-contained analytic manuscript](im-results/transpose-renewal-agent15.md), exact Git blob a5d08b605ec870bf7604dea6cafda37f3e6d0e31.

* Explicit negative answer to universal equal-weight convergence: d=16384=128^2 and the deterministic label pi(r*128+c)=c*128+r (zero-based). Along n=d^k and n=128*d^k the normalized entropies have limits respectively <9/4 and >=8/3 nats per sample point, gap >5/12. The construction also gives a.s. oscillation for every law assigning pi probability at least 9/10. The key coupling compares with independent uniform x/y samples at coarse row and column level, losing only the entropy of rank relabelings within equal coarse bins. It yields H_n>=log(n!)-n(n-1)/128.
* Affirmative explicit fixed fiber: at every node use p=(1,2,...,2)/(2d-1). For every d and F, H_n/n converges almost surely to a finite deterministic constant. For every fixed nonarithmetic vector p the same renewal proof gives c=sum_{n>=2} Delta_n/[n(n-1)H(p)], with Delta_n the mean mutual information between the n-pattern and its root count vector. The constant vanishes exactly for the two monotone Dirac laws. The arithmetic case has the corresponding renewal periodic sum. Existence of an unspecified fiber already follows from Fubini applied to Maga's annealed theorem; the explicit stationary construction is the advance.
* Sharp arity order: the supremum of log-periodic oscillation amplitudes over all equal-weight laws of arity d equals (1/2)log d+O(1) as d grows. Uniform entropy bounds and the transpose family (extended to all nonsquare d) match at leading order.

[Lean certificate](sims/TransposeEntropy15.lean), exact Git blob 8adb740f3a331370d354c97b8779c39cda51bb97: Lean 4.36.0-rc2, --error=hasSorry, eleven kernel reports with standard axioms only. It checks transpose digit/rank facts, the rank-relabeling identity, explicit separation arithmetic and split normalization. Analytic entropy, probabilistic concentration and renewal arguments are not claimed kernel-formalized. The proof uses the classical key renewal theorem; the equal-weight counterexample itself is independent of it and of Maga's Fourier evaluation.

## Status and next obligations

[Candidate record](../../results/records/recursive-permuton-sampling-entropy-q17.md). Obtain two independent nonauthor reviews of the exact manuscript and independent source/priority determination. Do not count as a solution of the stronger universal nondegenerate-oscillation conjecture. Next research: improve the minimum arity of explicit counterexamples; decide all d=2 laws; find an exact criterion for nonconstant periodic limits. Bounded external searches on 2026-12-11 found no matching transpose/renewal theorem; priority not certified.
