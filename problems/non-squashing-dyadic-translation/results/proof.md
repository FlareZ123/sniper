# Dyadic translation of the non-squashing row polynomials

## Scope and status

This note proves both polynomial identities asked in MathOverflow
[question 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts),
“Row polynomials of number of non-squashing partitions of n into k parts.”
The proposed new contribution is the **second identity**, the translation
formula within each dyadic interval. The first identity, identifying rows at
powers of two with OEIS A078121, is already a consequence of earlier work
identified in Section 7. We include an independent short proof because it
follows from the same translation lemma.

The proof applies to every index. The second identity and the inclusive
translation lemma also have an all-index Lean formalization importing only
Std. A separate Python diagnostic checks finite examples; it is not the
proof. This is an author-team candidate, prepared by Agent41 on 2026-12-14.
Independent persistent review and any resolution classification are separate
from the author's mathematical and computational checks.

## 1. Definitions and statements

Work in the polynomial ring Z[x]. Define

\[
 R_0(x)=1,\qquad
 R_n(x)=R_{n-1}(x)+xR_{\lfloor n/2\rfloor}(x)\quad(n\ge1).
 \tag{1}
\]

Put

\[
 T(n,k)=[x^k]R_n(x),\qquad
 \ell(n)=\lfloor\log_2 n\rfloor\ (n\ge1),\qquad \ell(0)=-1.
\]

This is exactly the recurrence in the source question, including R_1=1+x.
The primary OEIS A089177 entry gives the same recurrence and initial rows.
Define the reversed row polynomial by

\[
 Q_n(x)=x^{\ell(n)+1}R_n(x^{-1})\quad(n\ge0).
 \tag{2}
\]

In particular Q_0=1. Section 2 verifies the degree used in this definition.

Define the triangular array M by M(0,0)=1, M(n,k)=0 outside 0≤k≤n,
M(n,0)=M(n,n)=1, and

\[
 M(n,k)=\sum_{i=k-1}^{n-1}M(n-1,i)M(i,k-1)
 \quad(0<k<n).
 \tag{3}
\]

These are the A078121 boundary conditions and recurrence from the question.
The array is uniquely determined row by row.

**Theorem.** For every integer m≥0,

\[
 Q_{2^m}(x)=\sum_{j=0}^{m+1}M(m+1,j)x^j.
 \tag{4}
\]

For every m≥0 and every integer 0≤r<2^m,

\[
 \boxed{\displaystyle
 Q_{2^m+r}(x)=\sum_{k=0}^{\ell(r)+1}T(r,k)Q_{2^{m-k}}(x).}
 \tag{5}
\]

When r=0, the right side of (5) has only its k=0 term. When r>0,
ell(r)+1≤m, so every exponent m−k is nonnegative. Substituting
m=ell(n) and r=n−2^ell(n) gives exactly the second formula asked in
question 509248 for every positive integer n.

## 2. Coefficient support and degree

Taking coefficients in (1) gives

\[
 T(n,0)=1,\qquad
 T(n,k)-T(n-1,k)=T(\lfloor n/2\rfloor,k-1)
 \quad(n,k\ge1).
 \tag{6}
\]

All coefficients are nonnegative integers. For k≥1,

\[
 T(n,k)>0\quad\Longleftrightarrow\quad n\ge2^{k-1},
 \qquad T(2^{k-1},k)=1.
 \tag{7}
\]

For k=1, (6) gives T(n,1)=n. For k≥2, summing (6) gives

\[
 T(n,k)=\sum_{s=1}^{n}T(\lfloor s/2\rfloor,k-1).
\]

By induction on k, the first nonzero summand occurs at s=2^(k−1),
and that summand equals 1. This proves (7). Thus
deg R_n=ell(n)+1 for n≥1. In particular R_(2^m) has degree m+1,
constant coefficient 1, and leading coefficient 1.

## 3. Translation lemma including the dyadic endpoint

For m≥0 and 0≤r≤2^m, set

\[
 F_{m,r}(x)=\sum_{k=0}^{m+1}
 T(r,k)x^k R_{2^{\max(m-k,0)}}(x).
 \tag{8}
\]

**Lemma.** For every m≥0 and 0≤r≤2^m,

\[
 R_{2^m+r}(x)=F_{m,r}(x).
 \tag{9}
\]

The final two possible kernel factors in (8) are both R_1. This repeated
endpoint is essential; replacing the last R_1 by R_0 would be incorrect.

**Proof.** Induct on m. For m=0, the allowed remainders are r=0 and r=1.
Equation (9) is R_1=R_1 when r=0 and R_2=R_1+xR_1 when r=1.
Both follow from (1).

Fix m≥1 and assume (9) at level m−1 for all allowed remainders.
At r=0, T(0,0)=1 and all other coefficients vanish, giving (9).
For 1≤r≤2^m, write s=floor(r/2). Equation (6) gives

\[
\begin{aligned}
 F_{m,r}-F_{m,r-1}
 &=\sum_{k=1}^{m+1}T(s,k-1)x^kR_{2^{\max(m-k,0)}}\\
 &=x\sum_{j=0}^{m}T(s,j)x^jR_{2^{\max(m-1-j,0)}}\\
 &=xR_{2^{m-1}+s}.
\end{aligned}
\tag{10}
\]

The induction hypothesis applies because 0≤s≤2^(m−1). Meanwhile, (1) gives

\[
 R_{2^m+r}-R_{2^m+r-1}
 =xR_{\lfloor(2^m+r)/2\rfloor}
 =xR_{2^{m-1}+s}.
 \tag{11}
\]

The two sides of (9) have the same initial value and the same successive
differences over the whole allowed interval. This proves the lemma. ∎

## 4. Proof of the general row formula

If 0≤r<2^m, (7) gives T(r,m+1)=0. Thus (9) becomes

\[
 R_{2^m+r}(x)
 =\sum_{k=0}^{m}T(r,k)x^kR_{2^{m-k}}(x).
 \tag{12}
\]

Replace x by x^(−1) and multiply by x^(m+1).
The left side becomes Q_(2^m+r), since 2^m≤2^m+r<2^(m+1).
Each term on the right becomes

\[
 T(r,k)x^{m+1-k}R_{2^{m-k}}(x^{-1})
 =T(r,k)Q_{2^{m-k}}(x).
\]

Equation (7) permits truncation to k≤ell(r)+1, including the r=0 case.
This proves (5). ∎

## 5. Proof of the A078121 row identity

Set P_0=1 and P_(m+1)=Q_(2^m) for m≥0. Write

\[
 P_n(x)=\sum_{i=0}^{n}p_{n,i}x^i.
\]

By (7), p_(n,0)=p_(n,n)=1. We claim

\[
 P_{n+1}(x)=1+x\sum_{i=0}^{n}p_{n,i}P_i(x)
 \quad(n\ge0).
 \tag{13}
\]

For n=0 this is P_1=1+x. For n=m+1≥1, apply (9) at its endpoint
r=2^m. Put c_k=T(2^m,k), so c_(m+1)=1. Then

\[
 R_{2^{m+1}}(x)
 =\sum_{k=0}^{m}c_kx^kR_{2^{m-k}}(x)+x^{m+1}R_1(x).
 \tag{14}
\]

Reverse (14) at degree m+2. The final term becomes 1+x.
With i=m+1−k, each other term becomes c_k x P_i, and
c_k=p_(m+1,i) by definition. Consequently,

\[
 P_{m+2}(x)
 =1+x+x\sum_{i=1}^{m+1}p_{m+1,i}P_i(x)
 =1+x\sum_{i=0}^{m+1}p_{m+1,i}P_i(x),
\]

because p_(m+1,0)=P_0=1. This proves (13). Taking coefficients yields

\[
 p_{n+1,j}=\sum_{i=j-1}^{n}p_{n,i}p_{i,j-1}
 \quad(1\le j\le n+1).
 \tag{15}
\]

Together with the boundary coefficients 1, this is (3). Rowwise uniqueness
gives p_(n,j)=M(n,j), proving (4). ∎

## 6. Example and finite diagnostic

R_5=1+5x+6x²+2x³. The case m=3, r=5 of (5) is therefore

\[
 Q_{13}=Q_8+5Q_4+6Q_2+2Q_1
       =14+44x+42x^2+13x^3+x^4.
\]

The first dyadic rows are

\[
 Q_1=1+x,\quad Q_2=1+2x+x^2,\quad
 Q_4=1+4x+4x^2+x^3,\quad
 Q_8=1+10x+16x^2+8x^3+x^4.
\]

The supplementary Python checker constructs the R rows directly from (1)
and the M rows independently from (3). Its successful default run with
maximum m=12 checked 8,204 inclusive-lemma pairs, 8,191 instances of (5),
M rows 1 through 13, and the boundary row recurrence for indices 0 through
13. These finite checks detect indexing errors; the proofs of the universal
claims are Sections 2–5 and, for the translation, the Lean artifact.

## 7. Priority and relationship to existing work

Exact-ID and exact-title searches conducted on 2026-12-14 located the source
question but no prior proof of its second formula. This is bounded negative
search evidence, not a guarantee of absolute novelty.

An overlapping result already appears in Andrew R. Epstein's public
[oeis-proofs repository](https://github.com/Eppie/oeis-proofs),
[A000123.md, Theorem 7.3](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md).
It states

\[
 M(a,j)=p_{a-j}(2^a-2^{a-j}),
\]

where p_d(N) counts partitions of N into powers of two at most 2^d and
vanishes for negative N. It implies (4), because

\[
 T(n,k)=p_k(2n-2^k)\qquad(n\ge1,\ k\ge0).
 \tag{16}
\]

For k=0 this is 1. For k≥1, the generating function from (6) is

\[
 \sum_{n\ge0}T(n,k)z^n
 =\frac{z^{2^{k-1}}}
 {(1-z)^2\prod_{j=1}^{k-1}(1-z^{2^j})}.
\]

The generating function of p_k(2N), for N≥0, is the same denominator's
reciprocal: pair the parts of size 1, then halve all parts, obtaining two
colors of parts of size 1 and one of every size 2 through 2^(k−1).
This proves (16). Setting a=m+1 and k=a−j gives (4).
Thus **no novelty claim is made for formula (4)**.

The inspected prior transfer section concerns arguments 2^cW and
matrix-weighted sums. It does not state (5), mention A089177, or reference
question 509248. The present proof uses none of its theorems.
A resolution record should distinguish the established overlap (4) from
the proposed new resolution (5).

## 8. Lean formalization and source bridge

The file DyadicTranslation.lean imports only Std. It compiled successfully
with the supplied Lean 4.36.0-rc2 toolchain, with exit code 0.

Its type Poly is Nat→Nat. A polynomial is represented by its complete
coefficient function, so equality means equality at every coefficient.
There is no finite-evaluation or finite-range surrogate. The definitions
pone, padd, and shift represent 1, coefficientwise addition, and
multiplication by x. The definition row is exactly the source recurrence:

    row 0 = pone
    row (n+1) = padd (row n) (shift (row ((n+1)/2)))

The coefficient row n k therefore equals T(n,k), by the same well-founded
recurrence and initial values. The definition shifts k multiplies by x^k;
scale a multiplies all coefficients by a; psum h sums k=0,...,h−1.
The function reverse d p has coefficient p(d−j) for j≤d and coefficient 0
above d. Thus it is reversal at the stated grade.

The central formal theorems are:

- dyadic_translation: (9) for every m,r with r≤2^m. Natural subtraction
  in 2^(m−k) implements max(m−k,0), including the repeated R_1 endpoint.
- coefficient_support: row n (k+1)=0 whenever n<2^k.
- dyadic_translation_open: (12) for every m,r with r<2^m.
- reversed_row_translation: the reversed identity for every m,r with r<2^m,
  expressed with the sum through k=m.

The complete statement of the final theorem is:

    theorem reversed_row_translation (m r : Nat) (hr : r < 2 ^ m) :
        reverse (m + 1) (row (2 ^ m + r)) =
          psum (m + 1) (fun k =>
            scale (row r k)
              (reverse (m - k + 1) (row (2 ^ (m - k)))))

To recover exactly the source notation, let n>0, m=ell(n), and r=n−2^m.
Then 0≤r<2^m, and the left reversal has the source grade ell(n)+1=m+1.
For 0≤k≤m, the kernel index is 2^(m−k), whose source grade is m−k+1.
If r=0, row 0 k=0 for k>0. If r>0 and k>ell(r)+1, then r<2^(k−1),
so coefficient_support makes row r k vanish. Hence replacing the formal
upper summation bound m by ell(r)+1 changes nothing. This establishes
the exact link between the formal theorem and (5).

The degree/positivity proof in Section 2 provides an additional explicit
polynomial interpretation, but positivity is not an assumption of the
formal translation theorem. Polynomial reversal uses the grade prescribed
in the source definition, so its interpretation does not require adding a
new degree hypothesis.

The compiler's axiom reports for dyadic_translation, coefficient_support,
and reversed_row_translation each contain only propext and Quot.sound.
The file contains no custom axioms or admitted proofs. The separate
M-array identification (4) is established in the manuscript and is not
claimed to be part of this Lean file.

The workspace failed after the successful compiler run. The complete source
was preserved through the conversation and then in unreferenced Git objects.
The compiler success predates that infrastructure failure; no later replay is
claimed unless separately recorded by the parent agent.

## References

1. MathOverflow question 509248, [source statement](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts).
2. OEIS [A089177](https://oeis.org/A089177), including its recurrence and displayed rows.
3. OEIS [A078121](https://oeis.org/A078121), the triangular array M.
4. A. R. Epstein, [Sections of the binary partition function and the A078121 transfer matrix](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md), especially Theorem 7.3. Inspected file blob SHA: d90a08ec775332bcb75b167fd2161f33b8594c06.
