# Semifield trace-linearized switching

**Status:** partial original-question solution; all characteristic-two prime powers resolved negatively for n>=4, ternary case resolved negatively for n>=5; other odd-characteristic fields not fully resolved here. Independent review and scoped novelty pending. No original verified-problem count increment.

## Original question

X.-D. Hou, F. Ozbudak and Y. Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography 80 (2016), 217–239, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), [DOI](https://doi.org/10.1007/s10623-015-0081-7). Question 3.7 (v1 numbering) asks whether, for n>4, there exists a q-linearized L(x)=sum_(i=0)^(n-1) a_i x^(q^i) over F_(q^n) with at least one a_i!=0 for i>=1 and Tr_(q^n/q)(L(x)/x) nonzero for every x!=0. The source's Theorem 4.1 settles prime q=p negatively at sufficiently large n, n>=(p-1)(p^2-p+4)/2. The remaining original question concerns general prime powers and degrees outside known results.

## Results

- [Uniform characteristic-two exclusion](im-results/even-characteristic-rigidity-agent40.md): exact analytic proof for every q=2^e and n>=4. Uses a carry-free factorization of f^(q-1) and the lowest binary digit plane of alternate cyclic residue representatives.
- [Ternary exclusion](../q-kneser-gonality/im-results/ternary-rank-one-complete-agent40.md): all n>=5; unique coefficient witnesses for sums of two cyclic intervals.
- Related stronger restricted model: [quaternary arbitrary-label rank-diameter-one classification](../q-kneser-gonality/im-results/quaternary-nonlinear-complete-agent40.md). Distinct from the q-linearized source question; the exceptional binary-linear dimension-five class is not F4-linear.

## Next mathematical obligation

Extend the coefficient witness argument to odd prime powers (including q=3^e, e>1), or construct a genuine non-scalar q-linearized example for n>4. A single such example would answer the existence question positively; negative resolution requires all q and n.
