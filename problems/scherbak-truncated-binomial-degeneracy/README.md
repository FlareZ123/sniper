# Scherbak: universal nondegeneracy of truncated-binomial Schubert planes

**Status: Complete candidate; independent review and external priority pending.**

Original source: I. Scherbak, [arXiv:math/0409329v3](https://arxiv.org/abs/math/0409329), section 6.1, printed page 19; Theorem 7 and Definition 3. The question asks whether every plane spanned by truncated binomials of strictly increasing degrees ending at d is nondegenerate for N>1. This general question is distinct from the paper's rank-two Conjecture 3.

**Negative answer:** d=9, N=4, degrees 1,2,3,5,9. The dimension-three and dimension-four intermediate Wronskians are proportional to x²(1+3x) and x³(1+3x)². The full Wronskian is proportional to x⁵(1+x)⁵. Thus the nonsingular root -1/3 is common to adjacent intermediate Wronskians and double in the latter. An elementary derivative lift extends the failure to every N≥4.

- [Proof, source mapping, and extension](im-results/counterexample-agent62.md)
- [Exact Lean checks](sims/ScherbakDegeneracy62.lean)
- [Independent integer determinant program](sims/check_counterexample.py)

Do not count this as an internally verified original until independent reviewers and source/priority checks accept it. The rank-two assertion is not claimed as new; rank three remains a separate potential question.
