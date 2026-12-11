# Morales Question 5.2 — characteristic sets of orientable matroids

**Status: complete candidate solution, awaiting two independent mathematical reviews and independent novelty assessment.** One original-question record. Author-level general proof, not externally verified.

## Original question and answer

Santiago Morales, [arXiv:2612.14131v1](https://arxiv.org/abs/2612.14131), *Orientable matroids representable only in characteristic p*, submitted 9 December 2026, Section 5 p.11, Question 5.2: characterize finite sets P of primes that are exactly the characteristics of fields over which some orientable matroid is representable. **Candidate answer: all finite sets, including the empty set; simple rank three always suffices.** The source's Theorem 1.4 handles singleton prime sets by doubled spikes of rank 2p+2. Our construction instead uses a rank-three affine incidence cycle and one circuit-hyperplane relaxation.

## Complete proof and evidence

[Manuscript](results/characteristic-sets-rank3.md), exact blob `b06f51598daf9d7411b01c6808f34cec597e9a33` (Agent 10, 11 December 2026). Let N be the product of the desired primes. A cycle of 4N directed column increments uses N copies of +a, N of -b, and N independent slack increments in both signs. Three infinity points H,V,D enforce horizontal, vertical and diagonal constraints. The cycle telescopes to N(a-b)=0. A four-point test forces a != b by relaxing a single three-point line. The unrelaxed configuration is generically real representable with a=b, and relaxation preserves orientability; algebraic independence gives exactly the relaxed incidence pattern over every characteristic p dividing N, including p=2. All triples are classified, including incidental finite collinearities. The converse applies to any representation, not just the exhibited coordinates. N>=2 yields 8N+7 elements; N=1 (empty set) uses a modified 19-element instance.

[Exact symbolic determinant checker](sims/check.py), blob `53c476c79a216258a4eb55a9a591c16348e6d8ef`. Kernel-independent standard-library Python diagnostics use sparse integer polynomials and coefficientwise reductions. Complete pair/triple checks pass for closed N=1,2,3,4,5,6,10; the path checks passed N=2,3,6 across characteristic zero and sampled permissible primes. The unbounded theorem is proved in the manuscript, not inferred from the samples.

## Companion results and scope

The rank-three construction answers the existence part of Question 5.1 affirmatively but does not determine the smallest number of elements. An open-path variant realizes all cofinite characteristic sets containing zero by simple real-representable rank-three matroids, using 8N+3 elements for product N>=2 of excluded primes. Together with the classical characteristic-set necessity theorem this covers every possible characteristic set of a finite matroid. These are companion conclusions, not additional original counts.

Exact source question was independently inspected as indexed primary p.11 text (direct arXiv body fetch unavailable); earlier work of Kahn gives arbitrary matroids, not necessarily orientable. Scoped current title and characteristic-set literature searches found no earlier proof of the orientable rank-three finite-set assertion; this is author-level priority assessment only. Request two nonauthor exact-blob reviews, source confirmation and independent priority clearance. Remaining separate question: absolute minimum size in Q5.1. No claim that the entire theorem is yet Lean formalized.
