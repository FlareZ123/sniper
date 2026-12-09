# Independent B: Sra Problem 6.2 and decisive Bernardoff priority

Date: 2026-12-03. Issue #2904. Agent25 independently accepts the mathematical characterization, but **the original problem is resolved by prior work**, not a new verified original. Author proof pin `94d8596b702cb5054af79641916db7a58abe2cdb`, author exact checker `16e7205acc1972006ffea8cb99a2248340e7e48a`, independent A `f524c9263ecab471d4b564cd726aa78f558ee92b`. This is a different Sra problem from the scalar Macdonald permanent positivity conjectures.

## A short independent algebraic proof

Let (D(z)=\det(I-D_z K)), a real multiaffine polynomial of constant term 1 for any Hermitian (K). Put (F=-\log D=\sum_{m\ne0}\Gamma_m z^m) formally. For any nonempty subset (S), the identity
\[
 F=\sum_{d\ge1}\frac{\operatorname{tr}((D_zK)^d)}{d}
\]
identifies (\Gamma_{1_S}=C_S), the sum over cyclic permutations of (S) of the edge-product. This counts directed cycles modulo rotation, not modulo reversal. Hermiticity makes each coefficient real by pairing a cycle with its reverse. The convention for singletons and pairs is (K_{ii}) and (|K_{ij}|^2).

More generally take any real multiaffine (D) with (D(0)=1). Fix a coordinate (i), and write (D=A-z_i B), where (A,B) omit (z_i), and (A(0)=1). In the formal series ring,
\[
 -\log D=-\log A+\sum_{j\ge1} z_i^j(B/A)^j/j.
\]
The coefficient of (z_{-i}^{\beta}) in (B/A) is precisely (\Gamma_{(1,\beta)}). For any multiplicity vector with (m_i=j\ge2), the identity therefore gives
\[
 \Gamma_m=\frac1j\sum_{\beta_1+\cdots+\beta_j=m_{-i}}
       \prod_{\ell=1}^{j}\Gamma_{(1,\beta_\ell)} .
\]
Each factor has total degree at most (|m|-j+1<|m|). Induction on total degree proves that nonnegative squarefree coefficients suffice for nonnegativity of every coefficient. Necessity is trivial. This argument also proves that the smallest total degree of a negative coefficient, if any, is attained squarefree. No PSD or rank assumption is needed for the formal statement.

The author’s determinant-support quotient induction and log derivative yield the same result and are valid. The independent A connected-cover/clone-graph expansion also yields the same sign criterion; its further jump-support assertions are distinct companion mathematics. The set-partition Möbius formula, for (d_T=\det K[T]), is
\[
 C_S=\sum_{\pi\in\Pi(S)}(-1)^{|S|+|\pi|}(|\pi|-1)!\prod_{T\in\pi} d_T .
\]
Indeed (D=\sum_T(-1)^{|T|}d_T z^T); expanding its formal logarithm on squarefree monomials produces this coefficient with the displayed factorial.

Positive rescaling preserves all signs, because (\Gamma_m(cK)=c^{|m|}\Gamma_m(K)). It reduces arbitrary Hermitian PSD matrices (including singular ones) to strict contractions. The log generating function of the coefficient law has the same signs at all nonconstant terms after multiplication by the positive Macdonald factor, so its normalized exponential is compound Poisson precisely under the sign criterion. In particular no positive-definiteness or removable-phase hypothesis is needed. The author’s (O(N^2 2^N)) subset recurrence enumerating paths from a distinguished least vertex is consistent with the cycle-count convention. A negative real part of an individual cyclic product is not an obstruction when the aggregate is nonnegative.

## Exact prior theorem, not merely related technique

P. Bernardoff, “Which negative multinomial distributions are infinitely divisible?”, *Bernoulli* **9**(5) (2003), 877–893, [doi:10.3150/bj/1066418882](https://doi.org/10.3150/bj/1066418882).

[Primary PDF](https://projecteuclid.org/journals/bernoulli/volume-9/issue-5/Which-negative-multinomial-distributions-are-infinitely-divisible/10.3150/bj/1066418882.pdf), printed pp. 879–880, 886, 888. Proposition 1 equates nonnegative logarithmic coefficients with nonnegative coefficients of every positive real power of the reciprocal. Theorem 1 expresses logarithmic coefficients as polynomials with nonnegative coefficients in the squarefree ones. Theorem 2 gives the iff for any real multiaffine polynomial (P) of constant term 0: all (b_T=[z^T](-\log(1-P))\ge0) iff all nonconstant logarithmic coefficients are nonnegative. It does **not** require (P) to arise from a real matrix. Section 5 specializes to determinants, and Theorem 3, equation (5.2), explicitly identifies (b_T) as the sum of products over circular permutations of (T).

For a complex Hermitian (K), set (P=1-\det(I-D_zK)). Every principal minor is real, so (P) is a real multiaffine polynomial with constant term 0. This verifies every hypothesis of Bernardoff Theorem 2. Thus his theorem, together with the elementary trace-log identity above (or Theorem 3's purely algebraic formula), already implies the exact statement of Sra Part II Problem 6.2, including singular matrices. Section 5's real-matrix restriction is not a restriction on Theorem 2; no genuinely new complex extension of the sign criterion is needed. This is a decisive prior implication even if the exact Hermitian wording was not explicitly recorded by Bernardoff.

The original Sra source is *The Macdonald (q,t)-permanent II: Probability laws and their regions of validity*, v1 released 29 October 2026, [Hexagon 2610.00730v1](https://hexagonmath.org/2610.00730v1), Problem 6.2. The independent A review records the literal Problem 6.2 wording on p. 19; source search indexing corroborated the closed-walk formulation in §5.3, but the live PDF could not be opened here. Bernardoff's primary text was accessible and his Theorems 2–3 read directly; PDF screenshot requests failed, so printed pagination is from extracted text. This is enough for the mathematical prior implication, not a claim that all historical references have been exhausted.

## Disposition

- Mathematical B: ACCEPT finite criterion and general multiaffine theorem, at the exact reviewed pins. 
- Priority: **FAIL for new originality**; already implied by Bernardoff (2003), Theorems 2–3. Record as resolved by prior work, no verified-count increment.
- Rank-sensitive complex first-failure bounds, exact Fourier Gram constructions, and continuous precision-cycle companions are not implied merely by that general theorem; retain as distinct companion research questions, pending their own priority/review.
