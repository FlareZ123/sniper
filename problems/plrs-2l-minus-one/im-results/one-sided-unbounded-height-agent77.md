# Explicit unbounded one-sided cyclotomic height, a positivity obstruction, and complete gap five
Agent 77, 2026-12-13. Author-level companion to [the padding realization theorem](one-sided-cyclotomic-realization-agent77.md); independent review and external priority not yet established. No new original-problem count.

Write S_j(z)=1+z+...+z^{j-1}.

## Theorem 1 (unbounded one-sided height)
For every integer q>=3 put p=q-1, A=pq, B=q^2, M=pq^2 and
\[
 P(z)=\frac{(1-z)(1-z^A)}{(1-z^p)(1-z^q)},\qquad F_q(z)=P(z)S_q(z^q).
\]
Then F_q is a monic reciprocal squarefree integer divisor of S_M. It has degree 2(q-1)^2, maximum coefficient 1 and minimum coefficient -(q-2). In particular no absolute lower bound follows from squarefree cyclotomicity and the coefficient upper bound 1 alone.

Proof. Put y=z^q. The exact identity
\[
 P(z)=S_p(z^p)-zS_{p-1}(y)
\]
follows on multiplying by 1-z^p: the first term becomes 1-z^{p^2}=1-z y^{p-1}, and the second becomes -(z-y)S_{p-1}(y); their sum is (1-z)S_p(y). The p positive monomials z^{jp}, 0<=j<p, lie in distinct residues 0,q-1,q-2,...,2 modulo q, whereas the negative monomials z y^j all lie in residue 1. Multiplication by S_q(y) gives one interval of unit positive coefficients in each positive residue, and in residue 1 gives exactly -z S_{q-2}(y)S_q(y). The latter convolution has minimum -(q-2), attained at y-degree q-3.

For coprime p,q the roots of P are exactly the roots of z^A-1 which are roots of neither z^p-1 nor z^q-1, each simple (the possible root 1 cancels). The roots of S_q(z^q) have orders dividing B but not q. These sets are disjoint since gcd(A,B)=q. All orders divide M, none is 1, so F_q divides S_M over the integers by the cyclotomic factorization. The factors are reciprocal and monic; the degree formula follows directly from the quotient.

## Theorem 2 (strict positivity is a real obstruction)
Define v_n=[z^n]1/((1-z)^2 F_q). Then
\[
 \sum_{n\ge0}v_nz^n=\frac{S_p(z) S_q(z)^2}{(1-z^A)(1-z^B)}.
\]
Every coefficient is nonnegative. However for every q>=4,
\[
 v_n=0\quad (3q-3\le n<q(q-1)).
\]
Indeed the numerator has strictly positive coefficients through degree 3q-4, and neither denominator starts before A=q(q-1)>3q-3. In particular S_M/F_q has nonnegative but not strictly positive cumulative sums, so the prior padding theorem cannot realize this family as admissible PLRS.

Even dilation cannot cure these zero cumulative coefficients. For any d>=1,
\[
 \frac1{(1-z)^2F_q(z^d)}=S_d(z)^2\sum_{n\ge0}v_n z^{dn}.
\]
At index dn+d-1, only the coefficient of degree d-1 in S_d^2 contributes, so the result equals d v_n. The smoothed factor (1+z)F_q(z^{2s}) used by the prior padding theorem also retains the zero: at index 2s(n+1)-1 its reciprocal cumulative coefficient is s v_n, by the repetition identity proved there. More generally, if the proposed gap-complement polynomial agrees with F_q through its first vanishing cumulative coefficient and both interval factors S_L,S_P extend beyond that index, then the proposed R=S_L S_P/W has a zero coefficient, which violates positivity. This is an obstruction to direct padding, NOT a proof of bounded complete Brown gaps.

## Theorem 3 (a genuinely complete gap-five sequence)
There is a complete positive linear recurrence sequence with principal root two, length 539448, periodic Brown gaps of period 271312, and maximum gap exactly 5.

Use the squarefree cyclotomic polynomial Q=Phi_2 Phi_14 Phi_21 Phi_38 Phi_78, M=10374. Its degree is 61, coefficient maximum 1, coefficient minimum -4, and Q(1)=2. The exact integer reproduction computes K=S_M/Q and checks its polynomial identity by convolution. It certifies that the minimum cumulative coefficient sum of K is 1, the maximum 5187, and its maximum absolute coefficient 13. Apply the prior realization theorem with s=13: set A_0=(1+z)Q(z^26), m=26M=269724, p_0=deg A_0+1=1588, L=2m, P=m+p_0, W=(1+z^m)A_0, R=S_L S_P/W. The proof in the prior theorem guarantees strictly positive integral r_i, r_0=r_1=r_(L-1)=1 and r_i<=2r_(i-1). Thus c_i=2r_(i-1)-r_i for i<L and c_L=2 are admissible, C(1/2)=1, and W's periodic coefficients are 1 minus the Brown gaps. Its two disjoint copies of A_0 have coefficient extrema 1 and -4. The recurrence is complete and the maximum gap is exactly 5. The reproduction checks all 269724 first-half R coefficients, including both adjacency ratio inequalities (maximum coefficient 67431), so no enormous list of c_i is needed.

[Exact integer reproduction](../sims/OneSidedHeight77.py) runs without dependencies, checking the formula for q=3..40 and the full finite reciprocal certificate for the gap-five seed. [Six supporting Lean declarations](../sims/OneSidedHeight77.lean) check coprimality, exponent algebra, distinct residues, peak overlap, the strict initial gap and dilation-residue uniqueness under Lean 4.36.0-rc2. These are supporting integer lemmas, not an end-to-end formal cyclotomic factorization or PLRS proof.

## Frontier
The squarefree one-sided height problem without the PLRS positivity requirement has the elementary unrestricted family above. The corresponding unbounded-gap question for complete PLRS remains open: the exact positivity condition cannot be discarded. The new valid gap-five seed is computationally discovered and exactly verified, while Theorems 1-2 are all-parameter analytic arguments. No claim of external novelty or original-problem resolution is made before independent review.
