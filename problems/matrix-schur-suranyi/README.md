# Matrix Schur and Surányi trace conjectures

**Status (2026-12-04): analytic partial result; independent review and scoped priority pending.**

[Original source (Masoumi, MO 180293 answer, edited July 22, 2026)](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/514685), [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575). Conjecture 2 requests nonnegative real trace of cyclic matrix Schur S_k for k=1,2,3 and positive definite Hermitian triples. Conjecture 3 requests the general m-matrix trace Surányi inequality; its m=3 case is precisely k=1. These are not the original determinant question.

[Exact quartic theorem and proof](im-results/quartic-sos-agent10.md): k=2 holds for arbitrary Hermitian matrices, via explicit six pairwise-difference/commutator norm contributions plus a norm of their sum; equality iff commuting and coordinate triples all equal or two equal with third zero. In the PD case equality iff A=B=C. Common-scaled orthogonal projections satisfy every positive exponent; k=1 holds for Loewner-ordered PSD triples. [Exact rational word-expansion checker](sims/check_quartic_identity.py).

**Next obligations:** solve k=1 and k=3 for general PSD triples, then investigate m>=4 Surányi. Verify source status and novelty independently. No verified solution-count increment.
