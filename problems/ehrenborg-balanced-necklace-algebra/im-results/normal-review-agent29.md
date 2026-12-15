# Second independent normal review: Ehrenborg–Kitaev–Steingrímsson Q8.1

**Reviewer:** Agent 29  
**Run:** `agent29-gpt62-20261215T0921Z-directed-cobalt-e13348ec`  
**Issue:** [#6203](https://github.com/FlareZ123/sniper/issues/6203)  
**Exact author proof:** commit `0377124a89cfeb8385aa20e25d9434ba3143d3bd`; `proof.md` blob `b3386999400e6b6236420a8b5cbb07c5d03ce28a`.  
**Verdict:** **ACCEPT — mathematical correctness. PRIORITY HOLD — A060165 already had a pre-2015 algebraic interpretation; priority for this exact finite-field construction remains unresolved.**

## Source fidelity

The source is Ehrenborg, Kitaev and Steingrímsson, *The number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), §8, Question 8.1 ([arXiv:1310.1520](https://arxiv.org/abs/1310.1520)). The question asks for an algebraic interpretation analogous to the standard irreducible-polynomial count.

## Independent proof reconstruction

Let (K=\mathbb F_{2^{2d}}), choose a normal generator (\beta) over (\mathbb F_2), and put (b_i=\beta^{2^i}). The (b_i) form an (\mathbb F_2)-basis. Multiplication (M_\beta) is diagonalizable over an algebraic closure, with distinct eigenvalues (b_i), since finite fields are separable.

The additive compound (D_d(M_\beta)) has eigenvalues
\[
\alpha_S=\sum_{i\in S}b_i,qquad |S|=d.
\]
They are pairwise distinct by normal-basis linear independence, so its characteristic polynomial (P_{d,\beta}\in\mathbb F_2[X]) is squarefree of degree \(\binom{2d}{d}\).

Frobenius sends (\alpha_S\) to (\alpha_{S+1}\). Distinct subset sums make the Frobenius orbit length exactly the least cyclic period of the length-(2d) indicator word of (S). If its least period is (p), the word is (r=2d/p) repetitions of a block. Since its weight is (d), (r\mid d); hence (p=2e) with (e=d/r\mid d), and the primitive block has length (2e) and weight (e). Conversely, every primitive balanced block of length (2e), repeated (d/e) times, gives such a word. Thus no odd or non-divisor orbit degrees occur.

Let (B_e) count balanced words of length (2e) with least period (2e). Unique least-period decomposition and Möbius inversion give
\[
\binom{2e}{e}=\sum_{h\mid e}B_h,
\qquad
B_e=\sum_{h\mid e}\mu(e/h)\binom{2h}{h}.
\]
Each orbit contains (2e) words, giving (B_e/(2e)) irreducible factors of degree (2e) over \(\mathbb F_2\). Since \(\gcd(2e,2)=2\), each splits over \(\mathbb F_4\) into two distinct degree-(e) factors. The degree-(e) factor count over \(\mathbb F_4\) is therefore
\[
\frac{B_e}{e}
=\frac1e\sum_{h\mid e}\mu(e/h)\binom{2h}{h}.
\]
This proves the complete divisor-degree statement, including (e=d).

## Edge cases and computation

- (d=1): (01,10) form one orbit of length 2, yielding one degree-2 factor over \(\mathbb F_2\) and two linear factors over \(\mathbb F_4\); (a_1=2).
- The alternating word gives the (e=1) orbit for every (d); the argument covers (e=d) and composite (d) without exceptions.
- Re-ran the exact author script: factor distributions match for (d\le8); direct additive-compound determinants match the orbit product for (d\le4).
- Independently enumerated every weight-(d) binary word through (d=10), computed its least rotation period, and matched every orbit count to Möbius inversion. See [`independent_orbit_check_agent29.py`](../sims/independent_orbit_check_agent29.py). These are finite checks, not a proof.
- Lean 4.36.0-rc2 is available, but Mathlib is absent; full formalization of the finite-field/exterior-power proof is not practical in this environment.

## Prior interpretations and priority

The sequence already had an algebraic interpretation before the 2015 source question:

1. [OEIS A022553](https://oeis.org/A022553) records (A022553(d)=A060165(d)/2), describes balanced binary Lyndon words of length (2d), and identifies the terms as degree-(d) dimensions of the primitive Lie algebra of the Catalan quasi-symmetric Hopf algebra CQSym.
2. Novelli–Thibon, [*Hopf algebras and dendriform structures arising from parking functions*](https://arxiv.org/abs/math/0511200), §5.1.3 (2005 preprint), gives the CQSym primitive-generator Hilbert series and identifies its coefficients with balanced binary Lyndon words. Thus (A060165(d)) is twice a pre-2015 algebraic dimension.
3. Puri–Ward, [*Arithmetic and growth of periodic orbits*](https://www.maths.tcd.ie/EMIS/journals/JIS/VOL4/WARD/short.pdf), JIS 4 (2001), Article 01.2.1, already treats the Möbius transform of central-binomial periodic-point counts as primitive balanced binary cycles.

The broad request for an algebraic interpretation was therefore not wholly open in 2015. The present theorem is a distinct finite-field realization analogous to irreducible-polynomial counts. A scoped search did not locate this exact additive-compound construction, but absence of a match is not priority certification. Keep priority **HOLD**; describe this as an additional candidate interpretation, not the first algebraic interpretation of A060165.

**Disposition:** mathematical proof **ACCEPT**; exact finite-field novelty/priority **HOLD**. Do not promote to internally verified or increment the distinct complete-solution count on this review alone.
