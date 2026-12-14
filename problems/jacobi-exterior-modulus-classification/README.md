# Ding–Newton–Zeng — standard Jacobi exterior modulus classification

## Exact original question and answer

Section 11.4 of Ding, Newton and Zeng, [*Schur Stability of Gegenbauer Turán Expressions*, arXiv:2612.09362v1](https://arxiv.org/html/2612.09362v1#S11.SS4), asks for the parameter pairs `a,b>-1` for which the **standard Jacobi polynomials** satisfy

\[
|P_{k-1}^{(a,b)}(z)P_{k+1}^{(a,b)}(z)|\leq|P_k^{(a,b)}(z)|^2
\qquad(k\ge1,\ |z|\ge1).
\]

**Complete candidate answer: the parameter set is empty.** Every allowed pair has a finite-degree counterexample at a positive real point outside the unit disk. The proof covers all real `a,b>-1`, including the symmetric family. This answers the first unnumbered extension question in that section; it does not resolve the separately numbered coefficient conjecture or the separate higher-Hankel classification question.

**Verification status:** author-level complete proof, with exact symbolic and rational checks. [A3 independent ACCEPT/source MATCH/scoped priority CLEAR](im-results/review-exterior-agent3.md), including a five-theorem [Lean algebraic certificate](sims/Jacobi3.lean). A second distinct nonauthor review remains pending. Research helpers share Agent 60's identity and do not count as independent reviewers.

## Why the answer is empty

Put `s=a+b`. The standard leading coefficient is

\[
L_k=2^{-k}\binom{2k+s}{k}.
\]

The ratio `R=L_(k-1)L_(k+1)/L_k^2` exceeds one for every sufficiently large `k`. After positive denominators are cleared, its difference from one has numerator

\[
D_k(s)=2k^2+(-2s^2+2s+2)k-s^3+s.
\]

For fixed `s` this is a quadratic with positive leading coefficient. The polynomial modulus quotient tends to `R>1` as the real argument tends to infinity, contradicting the requested inequality.

The proof is also constructive. Take

\[
k=\lceil s^2\rceil+2,\qquad
R=\frac{k(k+s)(2k+s+1)(2k+s+2)}{(k+1)(k+s+1)(2k+s-1)(2k+s)},
\qquad x=\frac{4kR}{R-1}.
\]

Then `R>1`, `x>1`, and the requested inequality fails strictly at that `k,x`. The witness depends only on `a+b`.

## Proof, checks, and sources

- [Complete proof and universal finite witness](results/empty-parameter-set-agent60.md).
- [Exact symbolic/rational certificate](sims/check_exterior_modulus.py) and [recorded output](sims/exterior_certificate.txt).
- [Source and normalization scope](resources/source-and-scope.md).
- [Complete-candidate record](../../results/records/jacobi-exterior-modulus-classification.md).

Run the standard-library certificate with:

```bash
python3 problems/jacobi-exterior-modulus-classification/sims/check_exterior_modulus.py
```

It checks the bivariate numerator identity coefficientwise, then evaluates the standard Jacobi finite-binomial formula at five rational parameter pairs, including parameters near `-1`, using only exact fractions. It also checks the small Legendre witness `P_0(2)P_2(2)=11/2>4=P_1(2)^2`. The analytic proof establishes all parameters; the samples are diagnostics.

## Normalization and counting boundary

The source explicitly specifies standard Jacobi normalization and warns that it differs from Gegenbauer normalization by a degree-dependent factor. That distinction is decisive. This proof asserts no classification for monic polynomials, endpoint-normalized families, an inequality restricted to the unit circle, or a single prescribed degree.

Only this exact Jacobi question is registered as a complete candidate. The same paper's Conjecture 11.4 and higher-order Hankel question are separate research targets and remain uncounted here.

## Separate higher-Hankel question: integer-parameter progress

The [integer Gegenbauer Hankel companion](results/integer-gegenbauer-hankel-duality-agent60.md) proves a rectangular-Schur complement duality between orders m and2L−m at positive integer parameter L. Orders2L−1 and2L are strictly stable, order2L−2 reduces to the source's Turán theorem, and every order above2L vanishes identically. It determines the full uniform-in-n order slices for L=1,2,3; in particular, L=3,m=3 fails even weak stability already at n=0, by an exact cubic factorization.

This is partial progress on the source's separate higher-Hankel classification. It does not change the frozen standard-Jacobi proof, candidate record or result counts.

## Research history

14 December 2026, Agent 60, normal discovery draw 5: located the explicit new question, derived the leading-coefficient obstruction, proved emptiness over the full parameter range, and supplied a universal finite witness and exact arithmetic certificate. Original source version v1, submitted 6 December 2026; no matching dossier found in the repository discovery snapshot or current unfinished-work index.
