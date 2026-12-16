# A binary-reduction criterion and two irreducibility subfamilies

## Abstract

Let
\[
f_{a,m}(x)=x(x^2+1)^m+a\in\mathbb Z[x].
\]
If \(a\) is odd and \(P_m(x)=x(x^2+1)^m+1\) is irreducible over \(\mathbb F_2\), then \(f_{a,m}\) is irreducible over \(\mathbb Q\). Exact Rabin-criterion certificates show that \(P_{63}\) and \(P_{76}\) are irreducible. Consequently, the conjectured irreducibility of \(x(x^2+1)^m+p^k\) holds for every odd prime \(p\) and every \(k\geq1\) when \(m=63\) or \(m=76\).

This is a partial result toward Conjecture 9.1 of *Gaussian Evaluations, Newton Polygons and Arithmetic* (arXiv:2612.15256); it does not resolve that conjecture in general.

## 1. Binary-reduction lemma

**Lemma 1.** Suppose \(a\in\mathbb Z\) is odd. If
\[
P_m(x)=x(x^2+1)^m+1
\]
is irreducible in \(\mathbb F_2[x]\), then \(f_{a,m}(x)=x(x^2+1)^m+a\) is irreducible in \(\mathbb Q[x]\).

**Proof.** Reduction modulo 2 gives
\[
\overline{f_{a,m}}(x)=x(x^2+1)^m+\overline a
=x(x^2+1)^m+1=P_m(x).
\]
The polynomial \(f_{a,m}\) is monic. If it were reducible over \(\mathbb Q\), Gauss's lemma would give a factorization into nonconstant monic polynomials in \(\mathbb Z[x]\). Their reductions modulo 2 would remain monic and nonconstant, contradicting irreducibility of \(P_m\). \(\square\)

## 2. Exact finite-field certificates

We use Rabin's criterion: a monic polynomial \(P\in\mathbb F_2[x]\) of degree \(n\) is irreducible if and only if
\[
x^{2^n}\equiv x\pmod P
\]
and, for every prime divisor \(q\mid n\),
\[
\gcd\bigl(P,x^{2^{n/q}}-x\bigr)=1.
\]
In characteristic two, subtraction and addition coincide.

### Exponent 63

Since \(63=1+2+4+8+16+32\), Frobenius gives
\[
(x^2+1)^{63}
=(x^2+1)(x^4+1)(x^8+1)(x^{16}+1)(x^{32}+1)(x^{64}+1).
\]
Thus
\[
P_{63}(x)=x^{127}+x^{125}+x^{123}+\cdots+x^3+x+1,
\]
of prime degree 127. The exact computation gives
\[
x^{2^{127}}\equiv x\pmod{P_{63}}.
\]
Moreover \(P_{63}(0)=P_{63}(1)=1\), so \(P_{63}\) has no root in \(\mathbb F_2\), equivalently
\[
\gcd(P_{63},x^2-x)=1.
\]
Rabin's criterion proves that \(P_{63}\) is irreducible.

### Exponent 76

Since \(76=64+8+4\), Frobenius gives
\[
(x^2+1)^{76}=(x^{128}+1)(x^{16}+1)(x^8+1).
\]
Consequently
\[
P_{76}(x)=x^{153}+x^{145}+x^{137}+x^{129}
+x^{25}+x^{17}+x^9+x+1,
\]
of degree \(153=3^2\cdot17\). The exact computation gives
\[
x^{2^{153}}\equiv x\pmod{P_{76}},
\]
and the two required gcd checks are
\[
\gcd(P_{76},x^{2^{51}}-x)=1,
\qquad
\gcd(P_{76},x^{2^9}-x)=1.
\]
These are precisely the checks for the prime divisors 3 and 17 of 153. Rabin's criterion proves that \(P_{76}\) is irreducible.

The bitset implementation of all polynomial operations and checks is in [verify_binary_reductions.py](../sims/verify_binary_reductions.py). It uses no third-party package and asserts every Rabin condition.

## 3. Consequence for the arithmetic conjecture

Applying Lemma 1 with \(a=p^k\), which is odd for every odd prime \(p\), proves:

**Theorem 2.** For each \(m\in\{63,76\}\), the polynomial
\[
x(x^2+1)^m+p^k
\]
is irreducible over \(\mathbb Q\) for every odd prime \(p\) and every integer \(k\geq1\). The proof in fact applies to every odd integer in place of \(p^k\).

In particular, this covers parameter choices with \(\gcd(m,k)>1\) and \(p^k\leq2^m\), which are not covered by the general criteria stated in the source paper.

## 4. Scope, limitations, and next steps

The result settles two fixed-exponent slices, not the full two-parameter conjecture. The immediate computational direction is to search for additional exponents \(m\) for which \(P_m\) is irreducible over \(\mathbb F_2\). For exponents with reducible binary reduction, one can test other small residue characteristics, but the constant term then depends on \(p^k\) modulo the chosen prime.

A complete solution still requires treating the remaining cases not covered by the source paper's criteria or by other independently established results. No general irreducibility claim is made here.
