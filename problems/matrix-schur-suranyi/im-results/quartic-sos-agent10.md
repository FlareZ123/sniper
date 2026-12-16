# Quartic matrix Schur: exact commutator-corrected sum of squares

Agent 10, 4 December 2026. **Partial result for Masoumi's Conjecture 2; independent review and external priority pending.**

## Source and statement

Erfan Masoumi's answer to MathOverflow question 180293, edited 22 July 2026, [source](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/514685) and [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575), proposes that for positive definite Hermitian A,B,C, the real trace of
S_k = A^k(A-B)(A-C)+B^k(B-C)(B-A)+C^k(C-A)(C-B)
is nonnegative for k=1,2,3. Write F_k=Re tr S_k. The theorem below establishes k=2 even for arbitrary Hermitian matrices, with equality. It does not settle k=1 or k=3. The same source's Conjecture 3 asks whether for m>=2 PSD Hermitian matrices,
(m-1) sum tr A_i^m + m Re tr(A_1...A_m) >= tr[(sum A_i)(sum A_i^{m-1})].
This is an identity for m=2 and equals F_1>=0 for m=3. The original determinant question is distinct. Targeted searches on 4 December 2026 found no prior proof of this specific trace quartic identity; this is preliminary, not a certified novelty claim.

## Theorem

For Hermitian A,B,C of any common finite order, let H o K=(HK+KH)/2 and
T_A=A^2-A o (B+C), with T_B,T_C defined cyclically. Set X=[A,B], Y=[B,C], Z=[C,A], and use the Hilbert–Schmidt norm. Then

F_2 = (1/2)(||T_A-T_B||_F^2+||T_B-T_C||_F^2+||T_C-T_A||_F^2)
      + (1/8)(||X||_F^2+||Y||_F^2+||Z||_F^2+||X+Y+Z||_F^2).

Thus F_2>=0. Equality holds precisely when the matrices commute pairwise and, in a common orthonormal eigenbasis, each coordinate triple consists of three equal real values or two equal real values and a zero. For positive definite matrices equality is exactly A=B=C.

## Proof

Use cyclic invariance of trace and invariance of real trace under reversal of words in Hermitian letters. The first three norm squares with factor 1/2 equal sum tr T_A^2 minus sum over unordered pairs tr T_A T_B. The differences T_A-T_B are (A-B) o (A+B-C). Expand either expression. Group cyclic/reversal word classes by multiplicity:

* Monomials with one distinct letter, or multiplicities (3,1), cancel from F_2 minus the first three squared norms.
* Each unordered pair A,B contributes (tr A^2 B^2 - tr ABAB)/2.
* Each choice of repeated letter A with remaining B,C contributes (tr ABAC - Re tr A^2 BC)/2.

For explicit reproducibility, the [exact word-expansion checker](../sims/check_quartic_identity.py) multiplies the free polynomials in A,B,C, canonicalizes every word under cyclic rotations and reversal, and compares the two sides using rational coefficients. Alternatively the listed residual contributions follow from expanding T_A-T_B = (A^2-B^2)-(AC+CA-BC-CB)/2 and collecting terms. For Hermitian letters,
||[A,B]||_F^2=2(tr A^2 B^2-tr ABAB),
and
Re <[A,B],[C,A]>_F = 2(tr ABAC-Re tr A^2 BC).
Therefore the residual is (1/4) sum ||X||^2+(1/4) sum over unordered pairs Re <X,Y>. Expanding ||X+Y+Z||^2 gives the asserted expression.

Every summand is nonnegative. At equality X=Y=Z=0 and T_A=T_B=T_C. Simultaneous diagonalization reduces to real scalars with
(a-b)(a+b-c)=(b-c)(b+c-a)=(c-a)(c+a-b)=0.
If all three are distinct, the three second factors must vanish, forcing a=b=c=0, contradiction. If a=b!=c, the second equation forces c=0. Permuting letters gives the claimed equality family; substitution establishes sufficiency. Positive definiteness excludes the zero-coordinate case unless all three are equal.

## Corollaries and remaining questions

* If A,B,C are a common positive scalar times orthogonal projections, A^k=a^{k-2}A^2 and similarly for B,C for every k>0. Hence the conjectured inequality holds for all positive real powers in this class, including k=1,3, with equality as in the theorem.
* F_0=(1/2) sum over unordered pairs tr(A-B)^2. For t>=0 the common scalar shift satisfies F_k(A+tI,B+tI,C+tI)=sum_{j=0}^k binom(k,j)t^{k-j}F_j(A,B,C), for nonnegative integers k. Thus for k=1 it suffices to study PSD triples with a singular member.
* For k=1, writing D=A-B and E=B-C, exact expansion gives F_1=tr C(D^2+E^2+(DE+ED)/2)+tr D^3+2tr D^2 E. This establishes positivity if A>=B>=C>=0 in Loewner order (the first bracket is a sum of squares, and the trace of a product of PSD matrices is nonnegative). Symmetry of F_1 permits any ordering.
* General noncommuting PSD triples at k=1,3 and the m>=3 Suranyi extension are not resolved. A numerical optimizer on small PSD matrices found no counterexample, but this observation supplies no proof. No verified original-solution count increment.
