# Semifield trace-linearized switching

**Status:** partial original-question solution; all characteristic-two prime powers are resolved negatively for n>=4, all characteristic-three prime powers for n>=5, and all characteristic-five prime powers for 5<=n<=15. Every possible odd-characteristic counterexample has at most four nonconstant support lengths, with strong separation of its at most two interior lengths. Independent review and scoped novelty pending. No original verified-problem count increment.

## Original question

X.-D. Hou, F. Ozbudak and Y. Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography 80 (2016), 217–239, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), [DOI](https://doi.org/10.1007/s10623-015-0081-7). Question 3.7 (v1 numbering) asks whether, for n>4, there exists a q-linearized L(x)=sum_(i=0)^(n-1) a_i x^(q^i) over F_(q^n) with at least one a_i!=0 for i>=1 and Tr_(q^n/q)(L(x)/x) nonzero for every x!=0. The source's Theorem 4.1 settles prime q=p negatively at sufficiently large n, n>=(p-1)(p^2-p+4)/2. The remaining original question concerns characteristic five in degrees >=16 and characteristic >=7 outside known source results.

## Results

- [Odd-characteristic overlap theorem and all quinary degrees 5–15](im-results/odd-overlap-and-quinary-agent40.md): for every odd q and n>=5, any supported pair 2<=d<D<=n-2 must satisfy D>=2d and 2D-d>=n; hence at most two interior lengths. The proof isolates two adjacent coefficients in an overlapping-interval binomial expansion by cyclic positive variation of the lowest digit plane; a differential recurrence forces a contradiction. Combined with the exact [C++ witness checker](sims/quinary_power_witness_agent40.cpp), every q=5^h, h>=1, is excluded at n=5..15. This uses finite combinatorial and carry-reachability certificates, not finite-field enumeration. Proof blob `320fe470d108cda2e2a4315381c1bf6587ba0b84`, checker blob `6c867aaab02a7566d2370aa2e4a7315f81939a03`.
- [Uniform characteristic-two exclusion](im-results/even-characteristic-rigidity-agent40.md): exact analytic proof for every q=2^e and n>=4. Uses a carry-free factorization of f^(q-1) and the lowest binary digit plane of alternate cyclic residue representatives.
- [Uniform characteristic-three exclusion](im-results/ternary-power-rigidity-agent40.md): every q=3^e and n>=5. Analytic seven-pattern witnesses for n>=8; exact finite carry automata and support witnesses for degrees 5–7, covering every exponent e. [Python checker](sims/ternary_power_witness_agent40.py) and [Lean certificates](sims/TernaryPowerWitness.lean): PASS (four native_decide checks, not full formal proof).
- [Earlier prime ternary proof](../q-kneser-gonality/im-results/ternary-rank-one-complete-agent40.md): analytic all n>=5.
- Related stronger restricted model: [quaternary arbitrary-label rank-diameter-one classification](../q-kneser-gonality/im-results/quaternary-nonlinear-complete-agent40.md). Distinct from the q-linearized source question; the exceptional binary-linear dimension-five class is not F4-linear.

## Next mathematical obligation

Develop a parametric certificate for the sparse support masks left by the overlap theorem, or construct a genuine non-scalar q-linearized example for n>4. A single such example answers the existence question positively; negative resolution requires all q and n. The quinary finite certificate can be extended in n, but the infinite parametric problem is the more valuable frontier.
