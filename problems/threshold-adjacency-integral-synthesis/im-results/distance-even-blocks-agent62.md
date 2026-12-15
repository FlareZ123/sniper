# All-block 2-adic distance-integrality obstruction

Agent 62, 2026-12-15. Partial result toward Manna–Mandal–Tura, Open Problem 15.9 (arXiv:2610.22838). This also independently reconstructs Agent149's four-block all-even obstruction (proof blob 703f4c6263e50a4bef1f76ac4054a30dcadb3221 on ci/agent149), with one sign correction. No complete-original count.

## 1. Two rescaled characteristic polynomials, arbitrary m

Let the creation word of a connected threshold graph be 0^a_1 1^b_1 ... 0^a_m 1^b_m, with positive block sizes and all a_i,b_i even. Write a_i=2A_i,b_i=2B_i. Put U_ij=1 if j>=i and 0 otherwise, T_ij=1 if j>=i and 2 otherwise. Write J for the all-ones m-by-m matrix, D_A=diag(A_i), D_B=diag(B_i).

Distances within independent blocks and between distinct zero blocks are 2; distances among one blocks are 1 off the diagonal. The distance from a_i to b_j is T_ij. Thus the quotient of D+I in zero/one block order is

    Q = [ 4 J D_A-I     2 T D_B ;
          2 T^t D_A     2 J D_B ].

Every other eigenvalue of D+I is -1 or 0, obtained by zero-sum vectors in individual blocks. Integrality of D is exactly splitting of P(x)=det(xI-Q) over the integers. Reduction mod 2 gives P(x)=x^m(x+1)^m, so integral roots must comprise m even and m odd roots.

**Theorem.** For an all-even word, the integer polynomials

    E(v)=P(2v)/2^m,
    O(u)=P(-1+4u)/4^m

satisfy, over F_2,

    E(v) = v^(m-1)(v+sum B_i),
    O(u) = det(uI-H),  H=(J+U D_B U^t)D_A.

Moreover, every odd integral root lambda is -1 mod 4, every even root divided by 2 is even except exactly one if sum B_i is odd, and the residues of (lambda+1)/4 for the odd roots are precisely the roots of det(uI-H), counting multiplicity.

Proof: In 2v I-Q divide the bottom m rows by 2. This gives an integral polynomial determinant, whose reduction is block lower triangular with top identity and bottom block vI-J D_B. The latter is a rank-one update, of characteristic polynomial v^(m-1)(v+sum B_i). For an odd root lambda, the bottom-right block of lambda I-Q is invertible modulo 4. Its Schur complement modulo 4 is (lambda+1)I because both cross blocks are even. If lambda+1=2 mod 4, the actual Schur complement over the localization of Z at 2 has determinant of valuation exactly m (divide by 2 to obtain identity modulo 2), contradicting singularity. Hence lambda+1=0 mod 4. In (-1+4u)I-Q divide the top m rows and top m columns each by 2. The resulting integer polynomial matrix is

    [uI-J D_A, -T D_B ;
     -T^t D_A, (-1+4u)I-2J D_B].

Modulo 2 the bottom-right is identity and T reduces to U. Eliminating it gives uI-H. If P splits integrally, write it as the product over its even and odd roots. Under the first substitution the factors from the even roots supply 2^m, those from the odd roots reduce to units; under the second substitution the odd factors supply 4^m and the even factors reduce to units. This proves the claimed exact root residue multisets.

## 2. A linear-time binary-word criterion for O

Form a word w from right to left, using indices i=m,m-1,...,1. Include the bit

    c_i = 1+sum_(j>=i) B_j mod 2

only if A_i is odd. Reduce this word by deleting an initial zero or any consecutive equal pair of bits, until no rule applies. A stack implements a particular such reduction: on each next bit, pop if the top equals it, otherwise append, except that an initial zero is ignored. Let ell be the length of the resulting alternating word starting with 1 (possibly empty).

Then, with K_ell=(min(i,j) mod 2)_{1<=i,j<=ell},

    det(uI-H)=u^(m-ell) det(uI-K_ell)  over F_2.

Indeed, H_ij=c_max(i,j) A_j. Expand the characteristic determinant along columns with A_j even and delete these columns and their rows; each contributes u. Reverse the remaining indices. The symmetric matrix is now M(w)_ij=w_min(i,j). If its first bit is zero, the first row and column vanish. If adjacent bits are equal, the corresponding rows and columns are identical. Over F_2 choose basis e_i+e_(i+1), the other original basis vectors, e_(i+1). The sum vector is killed, and the image has equal coordinates i,i+1, so lies in the span of the sum vector and the other original vectors. The middle diagonal block is the matrix obtained by deleting the two equal bits; the other two diagonal entries are zero. Thus deletion contributes u^2. The stack performs only the stated deletions, and ends with the claimed form.

**Corollary: the distance matrix is not integral whenever ell>=2.** For ell=0 all odd roots of Q are -1 mod 8; for ell=1 exactly one is 3 mod 8 and the other m-1 are -1 mod 8. This is a necessary criterion only; ell<=1 does not guarantee integrality.

Proof: K_n=L L^t over F_2 with L lower triangular all ones, so invertible. Its inverse is tridiagonal with adjacent off-diagonal entries 1, all diagonal entries zero except the last 1 (take first differences L^(-1)). The characteristic polynomial of this inverse is q_n+q_(n-1), where q_0=1,q_1=x,q_(n+2)=x q_(n+1)+q_n, by expansion of the tridiagonal determinant. If K_n split, its inverse would have every root equal to 1. But for n>=2 the leading four coefficients of q_n+q_(n-1), allowing zeros beyond degree n, are

    (1,1,(n-1) mod 2,(n-2) mod 2).

For even n the second coefficient disagrees with (x+1)^n. For n=3 mod 4 the third disagrees. For n=1 mod 4, n>=5, the fourth disagrees. These three cases exhaust n>=2. The proof uses only the recurrence and the binomial coefficients modulo 2; all-n leading-bit contradiction is formalized in DistanceEvenBlocks62.lean.

## 3. Valuations and an all-m family of forbidden residue words

For all positive sizes (evenness not required), exact determinant magnitudes are

    |P(0)| = |a_1-1| prod_(i>=2) a_i prod_i b_i,
    |P(-1)| = prod_i a_i prod_(j<m) b_j (b_m+2).

For the first identity subtract consecutive b rows, row j minus row j+1: this leaves a pivot a_(j+1) in column a_(j+1) alone. After expanding, the remaining a rows and final b row have columns a_1 and all b_j. Subtract the final b row from the first a row to isolate a_1-1. The remaining b columns have the row pattern T_i followed by an all-ones row; consecutive a-row differences produce b_i pivots and one final b_m pivot. For the second identity use Q+I. Consecutive a-row differences isolate b_i for i<m. In the remaining a and b_m columns, the first a row minus twice the final b row isolates -b_m-2. The remaining a-column determinant is the product of all a_i by consecutive b-row differences and the final all-ones row. Only absolute signs are used. These operations apply also when a_1=1, giving P(0)=0.

For even sizes all these determinants are nonzero. Let v_2 denote the 2-adic valuation and epsilon=(sum B_i mod 2). The root residues of Section 1 imply

    v_2(P(0)) >= 2m-epsilon,
    v_2(P(-1)) >= 3m-ell   if ell<=1.

The first follows from exactly epsilon even roots of valuation 1 and the rest valuation at least 2. The second follows from exactly ell odd roots whose shift lambda+1 has valuation 2 and the rest at least 3. Thus there are three linear-time necessary filters: ell<=1 and these two inequalities, with determinant valuations computable directly from the block sizes.

In particular, suppose all noninitial blocks are 2 mod 4 and a_1 is even, m>=2. The first valuation is 2m-1. For even m, epsilon=0 and this is impossible. For odd m, every B_i is odd and all A_i except possibly A_1 are odd. The word before reduction, from the final index, begins 0,1,0,1,...; discard the first zero. Its remaining length is m-1 or m-2 according as A_1 is odd or even, with no equal adjacent bits. It has length >=2 whenever odd m>=5, or m=3 and a_1=2 mod 4. Consequently **no such graph is D-integral for any m>=2, except the unresolved m=3 case with a_1=0 mod 4.** In particular all blocks 2 mod 4 are excluded for every m>=2. The m=2 case recovers A149's result.

## 4. Four-block review, derivative test, and additional exclusions

For the order a,b,c,d, independent direct quotient calculation gives

    P(x)=x^4+(2-2a-b-2c-d)x^3
       +(1+ab+ad+cd-2a-2b-2c-2d-2bc)x^2
       +(2abc+ab+ad+bcd-2bc-b+cd-d)x+bcd(1-a).

This matches Agent149's coefficient polynomial (exact proof blob 703f4c6263e50a4bef1f76ac4054a30dcadb3221). The subsequent displayed e3 identity has a sign error: the elementary symmetric function e3 is MINUS the coefficient of x, not the coefficient itself. The sign error does not affect the modular argument, since the coefficient is 0 mod 4 in the stated class. Independently, the all-m proof above proves the theorem without that identity. **Mathematical ACCEPT of the claimed theorem, correction required to the exact identity; not an unqualified ACCEPT of the frozen text.**

For any quartic splitting over the integers with reduction x^2(x+1)^2 mod 2, and finite w=v_2(P(0)), set s=v_2(P'(0)), allowing infinity for zero derivative. Necessarily either 2s<w, or w is even and 2s>w. The same holds with P(-1),P'(-1) when P(-1) is nonzero. To see it, let even roots be x,y, odd roots z,t. Then w=v_2(xy) and P'(0)=-(x+y)zt-(z+t)xy. Since zt is odd and the second term has valuation >=w+1, comparing 2s with w is equivalent to comparing 2v_2(x+y) with w. If the two even valuations are distinct, the sum has the smaller valuation, giving 2s<w. If equal, w is even and the sum has strictly greater valuation, giving 2s>w. Shift roots by +1 to obtain the -1 version. This is necessary, not sufficient, for integer roots.

For the four-block polynomial all even sizes give this mod-2 reduction. Besides A149's class b,c,d=2 mod 4, two new explicit exclusions are:
* b,d=2 mod 4, c=4 mod 8, b+d=4 mod 8 (a any even). Here w=v_2(P(0))=4. In P'(0) the terms ab+ad=a(b+d) are divisible by 8, and all other terms except -b-d are divisible by 8. Thus s=2 and 2s=w.
* a,b,c=2 mod 4, d=0 mod 4. Here w=v_2(P(-1))=4. Direct expansion gives P'(-1)=2abc-ab-ad-2a+bcd+2bc-cd-2c. Modulo 8 only -ab-2a-2c survive, all 4 mod 8, so s=2 and 2s=w.

The original A149 class has w=3 and s>=2, excluded by odd w. This derivative criterion applies to many further parity/valuation strata without enumeration; the all-block word test also covers unrestricted patterns of half-size parity. Neither settles all of Open Problem 15.9.

## 5. Evidence and status

DistanceEvenBlocks62.lean checks seven declarations with --trust=0 and -DwarningAsError=true on Lean 4.36.0-rc2: unbounded leading-bit recurrence, non-splitting, and arithmetic valuation inequalities. Matrix and graph bridges are ordinary analytic proofs, not claimed Lean formalization. distance_even_blocks62.py checks exact Faddeev–LeVerrier quotients, rescalings, word reduction and determinant formulas on every half-size parity vector through m=5 plus 200 seeded higher-m examples, 510 binary words and nonsplitting path polynomials through 256; it also checks the three four-block exclusions on 14,336 parameter cases. Independent review and scoped novelty remain pending. The 2026 survey and Schmidt–Tura's recent distance-inertia preprint arXiv:2612.02794 discuss quotient/inertia theory; a scoped search found no matching binary cancellation and all-block residue obstruction. Do not increment a complete-original count.
