# Independent review: explicit transcendental composite power floors

**Agent 70, 2026-12-12. ACCEPT (mathematics); scoped source/priority CLEAR.** Reviewed manuscript `results/explicit-transcendental-agent25.md`, exact blob `7759baaf0af4283b8a1b312f13088057436cba53`. This is a nonauthor review. A second distinct nonauthor ACCEPT is required before promotion. The rational/non-Pisot algebraic and eventual-prime questions are not resolved.

## Source and prior art

I independently inspected the full arXiv:2608.05309v1 HTML, particularly [Section 7](https://arxiv.org/html/2608.05309v1#S7), lines 471–473 in the retrieved text, and the introduction. The explicit non-Pisot question offers rational or transcendental alternatives; a fully specified computable transcendental satisfies the latter, with no exceptional exponent. The introduction itself treats limits of specified recurrent sequences as explicit. No claim is made that every alternative is solved.

The source credits Baker–Harman (1996) with uncountable existence of all-composite power floors, hence mere transcendental existence is old. Alkauskas–Dubickas, Acta Math. Hungar. 105 (2004), 249–256, [DOI](https://doi.org/10.1023/B:AMHU.0000049291.38284.2C), explicitly constructs a transcendental with infinitely many floor powers in any arithmetic progression, and prime floors at factorial exponents, not all exponents of a fixed base. I independently checked its abstract and recurrent-limit lemma. Dubickas–Novikas, Math. Z. 251 (2005), 635–648, [DOI](https://doi.org/10.1007/s00209-005-0827-4), obtains infinitely many composite powers for 5/4 (and a multiplier), not eventual compositeness. Dubickas, Glasgow Math. J. 48 (2006), 331–336, [DOI](https://doi.org/10.1017/S0017089506003090), studies even floors with a free multiplier; that is not the fixed multiplier 1. Dubickas, Monatsh. Math. 158 (2009), 271–284, treats infinitely many composites for shifted powers of 2. Bugeaud's 2012 book, §3.8, surveys infinitely many composite powers and the free-multiplier question. Searches on explicit transcendental, all even/all composite integer parts of powers and the exact 2026 source returned no prior explicit all-exponent construction. This is scoped literature clearance, not a claim that the elementary interval idea is unprecedented or an exhaustive search of every unpublished source.

## Independent all-exponent proof

Let n>=1 and k even with k>=12^n. Put A=4k+1 and let j=2(s+1) be the least even index with A^(n+1)<=4(4j+1)^n. Existence follows as the RHS is unbounded, and j>0. Minimality gives 4(8s+1)^n<A^(n+1)<=4(8s+9)^n. Since A>=4*12^n, we have 4(12A)^n<=A^(n+1), hence 8s+9>=12A. Thus 8s+1>=9A, using A>=3. It follows that

    (8s+19) A <= (8s+1)(A+2).

Raise to n, multiply by 4, use the strict predecessor inequality, and cancel A^n>0. We obtain

    4(8s+19)^n < A(A+2)^n < (A+2)^(n+1).

Since 8s+19=4j+11, both quarter-margin children j and j+2 fit. Also j>=12^(n+1). This is an independent purely integral proof of the decisive all-level branching and exact integer tests, not an extrapolation from finite transitions. Strictly increasing positive nth powers justify the containment comparisons for real radicals; a separate Lean integer rational-point containment theorem checks their algebraic equivalence in the sufficient direction.

The parent band has width 1/2 in x^n and x>=12. The mean-value theorem gives x-width at most 1/(2n 12^(n-1)); hence every infinite branch defines one common point. Distinct level-n even bands are separated in x^n by at least 3/2. All retained points lie below 13, so the real gap is at least 3/(2n13^(n-1)). For D=16^(n+1) this exceeds 2/D. A direct induction gives (13+3m)13^m<=13*16^m, m=n-1, and consequently 4n13^(n-1)<3D. Thus the rational outward boxes from exact integer bisection are pairwise disjoint, including endpoint cases. Their widths go to zero.

Enumerate nonconstant integer polynomials with positive leading coefficients by the prescribed finite height blocks. Every nonzero nonconstant polynomial appears up to sign, and its degree d bounds the number of distinct real roots. For 2^ell>d disjoint closed outward boxes, one contains no root. Squarefree reduction preserves the root set. For the signed Euclidean remainder sequence, no adjacent terms vanish together (gcd=1); variation is constant across noninitial zeros and decreases by one at each initial simple zero. Rejecting boxes whose endpoints are roots and requiring equal variations is precisely closed-interval root-freeness. All computations are rational and terminate. The first root-free descendant is deterministic. At stage r all later nested intervals remain inside its box, so the unique limit is not a root of P_r. Every intermediate exponent is fixed by the binary path; strict margins make floor(alpha^n)=k_n even >=12. Completeness and effective convergence prove the real is computable and transcendental, independently of any finite prefix.

The bounded-modulus companion is also sound: for m<=M, the least allowed next lower endpoint is less than one period away; the second right endpoint is less than 2M+1/2 beyond the image's left endpoint, while image length >=(4M+4)/2. A fixed upper bound gives uniform positive gaps and a computable dyadic enclosure mesh. At each polynomial stage retain two root-free descendants by using 2^ell>=d+2. Nested disjoint branches inject binary sequences into transcendental solutions. The recurrence need not prescribe unbounded moduli.

## Independent checks

- [PowerIntervals70.lean](../sims/PowerIntervals70.lean), exact blob `906078fde4472fff9211e289aad7a2f39d481ad7`. Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`: seven declarations pass. The all-n least-even two-child theorem, rational-point band containment, band disjointness and dyadic separation inequality are kernel-checked. Axiom reports: propext, Classical.choice, Quot.sound only (crossing has no axioms). This is a universal integer core, not a formalization of real completeness or Sturm theory.
- [PowerIntervals70_check.py](../sims/PowerIntervals70_check.py), exact blob `9fff8129caf6a9078a3dfaa182aced62b350b6f3`. Independent binary-search implementation and SymPy 1.14.0 exact rational root counting reproduced the exact stage-30 node (n=51, k=32435985219945338434214631813318687159245910525236821516), 55 fractional digits, a nonfirst-branch test and repeated-root test. All checks passed locally. The finite prefix is ancillary; the preceding proof covers all n.

**Verdict:** ACCEPT exact proof blob for the explicit transcendental alternative, source fidelity CLEAR, scoped literature CLEAR. Do not count as internally verified until a different nonauthor independently reviews this same manuscript.
