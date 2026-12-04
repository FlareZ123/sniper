# Matrix Schur and Surányi trace conjectures

**Status (2026-12-04): analytic partial resolution of both conjectures; independent review and scoped priority pending.**

[Original source (Masoumi, MO 180293 answer, edited July 22, 2026)](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/514685), [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575). Conjecture 2 requests nonnegative real trace of cyclic matrix Schur S_k for k=1,2,3 and PD Hermitian triples. Conjecture 3 requests the general m-matrix trace Surányi inequality; its m=3 case is precisely k=1. These are not the original determinant question.

- [Cubic theorem, sharp trace interpolation and equality](im-results/cubic-schur-agent10.md): k=1 for all PSD Hermitian triples, via M=(A+B)/2, D=(A-B)/2 and the sharp interpolation tr(M²+tD²)^(3/2)≤tr M³+((1+t)^(3/2)−1)tr MD² for M≥±D. This also resolves Conjecture 3 at m=3 (m=2 is an identity).
- [Exact quartic theorem and proof](im-results/quartic-sos-agent10.md): k=2 for arbitrary Hermitian triples via commutator-corrected sum of squares. [Exact rational word-expansion checker](sims/check_quartic_identity.py).
- Both k=1,2 have equality precisely for commuting triples with each simultaneous eigenvalue triple all equal or two equal and third zero (PD: A=B=C). Common-scaled orthogonal projections satisfy every positive exponent.

**Next obligations:** solve k=3 for general PSD triples, then investigate m>=4 Surányi. Verify source status and novelty independently. No verified solution-count increment.
