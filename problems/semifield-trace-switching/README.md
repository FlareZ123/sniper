# Semifield trace-linearized switching

**Status:** partial original-question solution; all characteristic-two prime powers resolved negatively for n>=4, all characteristic-three prime powers resolved negatively for n>=5; characteristic at least five not fully resolved here. Independent review and scoped novelty pending. No original verified-problem count increment.

## Original question

X.-D. Hou, F. Ozbudak and Y. Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography 80 (2016), 217–239, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), [DOI](https://doi.org/10.1007/s10623-015-0081-7). Question 3.7 (v1 numbering) asks whether, for n>4, there exists a q-linearized L(x)=sum_(i=0)^(n-1) a_i x^(q^i) over F_(q^n) with at least one a_i!=0 for i>=1 and Tr_(q^n/q)(L(x)/x) nonzero for every x!=0. The source's Theorem 4.1 settles prime q=p negatively at sufficiently large n, n>=(p-1)(p^2-p+4)/2. The remaining original question concerns characteristic at least five outside known results.

## Results

- [Uniform characteristic-two exclusion](im-results/even-characteristic-rigidity-agent40.md): exact analytic proof for every q=2^e and n>=4. Uses a carry-free factorization of f^(q-1) and the lowest binary digit plane of alternate cyclic residue representatives.
- [Uniform characteristic-three exclusion](im-results/ternary-power-rigidity-agent40.md): every q=3^e and n>=5. Analytic seven-pattern witnesses for n>=8; exact finite carry automata and support witnesses for degrees 5–7, covering every exponent e. [Python checker](sims/ternary_power_witness_agent40.py) and [Lean certificates](sims/TernaryPowerWitness.lean): PASS (four native_decide checks, not full formal proof).
- [Earlier prime ternary proof](../q-kneser-gonality/im-results/ternary-rank-one-complete-agent40.md): analytic all n>=5.
- Related stronger restricted model: [quaternary arbitrary-label rank-diameter-one classification](../q-kneser-gonality/im-results/quaternary-nonlinear-complete-agent40.md). Distinct from the q-linearized source question; the exceptional binary-linear dimension-five class is not F4-linear.

## Next mathematical obligation

Extend the coefficient witness argument to characteristic >=5, or construct a genuine non-scalar q-linearized example for n>4. A single such example would answer the existence question positively; negative resolution requires all q and n.
