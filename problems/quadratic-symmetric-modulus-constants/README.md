# Sharp Schatten constants for quadratic symmetric moduli

**Status:** Active, substantial partial candidate; independent review and external priority pending.

**Original:** Teng Zhang, *Operator symmetric moduli and sharp triangle inequalities*, [arXiv:2603.01046v1, Problem 1.18](https://arxiv.org/html/2603.01046v1), JLMS 114 (2026), e70672. For Q(A)=sqrt((A*A+AA*)/2), find the best c_p(m,n) in ||Q(sum A_i)||_p <= c_p(m,n)||sum Q(A_i)||_p for every complex n-by-n family of m matrices, 1<=p<=infinity. Theorem 8.3 gives partial dimension-dependent estimates. Arithmetic and ordinary moduli (Problems 1.17 and 1.14) are different targets.

## Strongest current conclusions

- [Positive-map theorem](im-results/positive-map-sharp-endpoint-agent33.md): uniform c_p <= 2^|1/4−1/(2p)| via a self-adjoint completely positive Hilbert–Schmidt contraction and rank-two trace estimate. c_1=c_2=1 already follow from prior results.
- Exact c_infinity(m,n)=2^(1/4) for all m>=2,n>=4, attained by two explicit complex four-dimensional matrices with real symmetric Cartesian parts.
- [Pauli support theorem](im-results/pauli-sharp-endpoint-agent33.md): exact c_infinity(m,2)=3/(2sqrt2) for every m>=2, attained by a pair of matrices with rational real and imaginary parts. The proof uses a sharp single-pair linear support inequality, uniform in the number of summands.
- [Pauli subquadratic support theorem](im-results/pauli-subquadratic-agent33.md): exact c_p(m,2)=1 for every m and 1<=p<=2, by a weight-dependent positive-semidefinite quadratic directional estimate; [exact algebra checks](sims/check-pauli-subquadratic-agent33.py).
- [Hermitian-tuple sharpness threshold](im-results/tuple-operator-threshold-agent33.md): for r components and m summands, operator bound min(sqrt(m),r^(1/4)) is attained exactly when n>=m²+m (m<=sqrt(r)) or n>=r+ceil(sqrt(r)) (m>=sqrt(r)), for m,r>=2. Equality-lifting and Schur complements give necessity, explicit orthogonal/Fourier frames give sufficiency. Consequently n=3 has a uniform strict gap below 2^(1/4), even over all m.
- [Three-dimensional dual certificate](im-results/three-dimensional-dual-bound-agent33.md): c_infinity(m,3)<=287/250=1.148 for all m (indeed all Hermitian tuple lengths in n=3), and >2849/2500=1.1396 for m>=3. Lyapunov support equivalence reduces to a 3x3 Cauchy-kernel copositivity condition; [368 exact coefficient matrices / 2576 simplex support tests](sims/check-three-dimensional-dual-agent33.py) and [rational lower witness](sims/check-three-dimensional-lower-agent33.py) pass. Exact n=3 value remains open.
- A one-variable explicit lower bound proves c_p>1 for every p>2, m>=2,n>=4; the Pauli witness also gives a finite-p lower bound. [Four-dimensional exact checks](sims/check-four-dimensional-agent33.py) and [Pauli symbolic checks](sims/check-pauli-endpoint-agent33.py) support the analytic proofs.

## Remaining obligations

Determine c_infinity in dimension 3; resolve the finite-p gap, including whether c_p=1 for 1<p<2 in dimensions n>=3. The elementary m=1 or n=1 cases are 1. Seek independent reconstruction and literature priority. Scoped searches on 2026-12-01 found no direct solution of the operator endpoint; Bourin–Lee's hybrid and unitary-orbit results have different left or right sides. No verified-count increment.
