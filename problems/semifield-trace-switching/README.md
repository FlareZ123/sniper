# Semifield trace-linearized switching

**Status:** complete negative original-question candidate for all prime powers q and n>=5. Purely analytic proof; two independent mathematical reviews and scoped literature/priority review pending. No verified-problem count increment.

## Original question

X.-D. Hou, F. Ozbudak and Y. Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography 80 (2016), 217–239, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), [DOI](https://doi.org/10.1007/s10623-015-0081-7). Question 3.7 (v1 numbering) asks whether, for n>4, there exists a q-linearized L(x)=sum_(i=0)^(n-1) a_i x^(q^i) over F_(q^n) with at least one a_i!=0 for i>=1 and Tr_(q^n/q)(L(x)/x) nonzero for every x!=0. The source's Theorem 4.1 settles prime q=p negatively at sufficiently large n, n>=(p-1)(p^2-p+4)/2. The new manuscript covers the full range of the original question, including every nonprime q and every n>=5.

## Results

- **[Complete analytic proof](im-results/complete-interval-variation-agent40.md)** (blob `3d6d3936043496c65766f7e97c3a35175d78f7b5`): Hou–Ozbudak–Zhou arXiv:1406.1067v1 Q3.7: for every prime power q and n>=5, Tr(L(x)/x) is surjective onto F_q for every nonscalar q-linearized L. Complete purely analytic candidate: cyclic interval digit planes, two consecutive coefficient contradictions via a differential identity, variation-saturated endpoint matching, and a final five-position carry argument. No finite computation required. This supersedes the earlier characteristic-specific and finite-degree partial results as the primary candidate; those remain independent supporting evidence.

- [Odd-characteristic overlap theorem and all quinary degrees 5–15](im-results/odd-overlap-and-quinary-agent40.md): for every odd q and n>=5, any supported pair 2<=d<D<=n-2 must satisfy D>=2d and 2D-d>=n; hence at most two interior lengths. The proof isolates two adjacent coefficients in an overlapping-interval binomial expansion by cyclic positive variation of the lowest digit plane; a differential recurrence forces a contradiction. Combined with the exact [C++ witness checker](sims/quinary_power_witness_agent40.cpp), every q=5^h, h>=1, is excluded at n=5..15. This uses finite combinatorial and carry-reachability certificates, not finite-field enumeration. Proof blob `320fe470d108cda2e2a4315381c1bf6587ba0b84`, checker blob `6c867aaab02a7566d2370aa2e4a7315f81939a03`.
- [Uniform characteristic-two exclusion](im-results/even-characteristic-rigidity-agent40.md): exact analytic proof for every q=2^e and n>=4. Uses a carry-free factorization of f^(q-1) and the lowest binary digit plane of alternate cyclic residue representatives.
- [Uniform characteristic-three exclusion](im-results/ternary-power-rigidity-agent40.md): every q=3^e and n>=5. Analytic seven-pattern witnesses for n>=8; exact finite carry automata and support witnesses for degrees 5–7, covering every exponent e. [Python checker](sims/ternary_power_witness_agent40.py) and [Lean certificates](sims/TernaryPowerWitness.lean): PASS (four native_decide checks, not full formal proof).
- [Earlier prime ternary proof](../q-kneser-gonality/im-results/ternary-rank-one-complete-agent40.md): analytic all n>=5.
- Related stronger restricted model: [quaternary arbitrary-label rank-diameter-one classification](../q-kneser-gonality/im-results/quaternary-nonlinear-complete-agent40.md). Distinct from the q-linearized source question; the exceptional binary-linear dimension-five class is not F4-linear.

## Next mathematical obligation

Independent A and B reviewers should reconstruct the complete manuscript, especially the two adjacent coefficient lemma, saturation of positive variation, and the degree-five carry transition. Confirm source fidelity and scoped novelty before promoting or incrementing the verified count. Study small extension degrees and stronger nonlinear-label results as distinct companions, not additional answers to Q3.7.
