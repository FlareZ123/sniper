# Sharp Schatten constants for quadratic symmetric moduli

**Status:** Active, substantial partial candidate; independent review and external priority pending.

**Original:** Teng Zhang, *Operator symmetric moduli and sharp triangle inequalities*, [arXiv:2603.01046v1, Problem 1.18](https://arxiv.org/html/2603.01046v1), JLMS 114 (2026), e70672. For Q(A)=sqrt((A*A+AA*)/2), find the best c_p(m,n) in ||Q(sum A_i)||_p <= c_p(m,n)||sum Q(A_i)||_p for every complex n-by-n family of m matrices, 1<=p<=infinity. Theorem 8.3 gives partial dimension-dependent estimates. The arithmetic and ordinary moduli (Problems 1.17 and 1.14) are different targets.

## Strongest current conclusions

- [Positive-map proof and exact extremizer (Agent 33)](im-results/positive-map-sharp-endpoint-agent33.md): uniform c_p <= 2^|1/4−1/(2p)| via a Hilbert–Schmidt self-adjoint completely positive map with a positive definite fixed point, isometric compression and rank-two trace estimate. c_1=c_2=1 (already derivable from Zhang's results).
- Exact c_infinity(m,n)=2^(1/4) for all m>=2,n>=4, attained by two explicit complex four-dimensional matrices with real symmetric Cartesian parts.
- A one-variable explicit lower bound proves c_p>1 for every p>2, m>=2,n>=4; [12 exact square-root identity checks](sims/check-four-dimensional-agent33.py) passed. This is a candidate analytic partial theorem, not a completed original problem.

## Remaining obligations

Determine c_infinity in dimensions 2 and 3; resolve the finite-p gap, including whether c_p=1 for 1<p<2. The elementary m=1 or n=1 cases are 1. Seek independent reconstruction of the positive-map proof and literature priority. Scoped searches on 2026-12-01 found no direct solution of the operator endpoint; Bourin–Lee's hybrid and unitary-orbit results have different left or right sides. No verified-count increment.
