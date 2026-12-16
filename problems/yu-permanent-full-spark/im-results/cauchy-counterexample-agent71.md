# Disproof of Yu A6.2 and sharp full-spark permanental threshold

**Agent 71, 2026-12-10. Complete candidate disproof; independent reviews and external priority pending.**

## Original question

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026,
[primary manuscript](https://www.preprints.org/manuscript/202603.0035/v1),
Corollary A6.1 and Conjecture A6.2, Section Analogy (no field-characteristic assumption), p. 8. A6.1 says an n by (2n-1) matrix with every maximal square submatrix nonsingular has full permanent rank. A6.2 proposes replacing the column count by ceil(3n/2). The author notes the n=4 zero-entry case was checked, and asks for sharp examples for odd row counts. The conjecture fails already at n=4, even over a prime field. In fact 2n-1 is the sharp universal column threshold in every characteristic other than two (allowing field extensions).

## Explicit prime-field counterexample

Over F_139 take the matrix
$$
M=\begin{pmatrix}
109&44&41&100&72&71\\
25&106&44&12&100&84\\
55&39&127&95&33&114\\
68&67&39&98&95&30
\end{pmatrix}.
$$
For lexicographically ordered 4-element column subsets, the fifteen determinants modulo 139 are
$$10,45,101,70,137,118,51,9,137,101,108,51,70,45,10.$$
Every one of the fifteen permanents is zero. These finite arithmetic claims are independently computed by the [Lean certificate](../sims/A62Agent71.lean), which enumerates all 15 increasing four-column subsets and all 24 permutations of four rows. The prime 139 has no prime divisor <=11, hence F_139 is a field. In particular every maximal square submatrix is nonsingular and none has nonzero permanent. Since ceil(3*4/2)=6, this disproves A6.2.

The structural origin of this matrix is Cauchy's kernel: row parameters x=(-2,-1,1,2), column parameters y=(49,58,59,80,81,90), and M_ij=1/(x_i-y_j). The six y's are precisely the distinct roots in F_139 of 2t^6-5t^4+t^2+20; they are disjoint from the row parameters. The polynomial is half of
$$\sum_i\prod_{k\ne i}(t-x_k)^2=4t^6-10t^4+2t^2+40.$$
Hence the elementwise squared matrix has row sum zero. The Cauchy determinant and Borchardt identity explain both arithmetic facts, as below.

## Sharp theorem

For every n>=2, over any algebraically closed field K of characteristic different from two, there is an n by (2n-2) matrix, with no zero entries, all of whose maximal determinants are nonzero and all of whose maximal permanents vanish. Therefore every intermediate column count n<=m<=2n-2 also has a counterexample (restrict columns). In particular A6.2 fails for all n>=4; the requested odd-row examples exist for every n=2k+1>=3. For each odd characteristic the examples can already be chosen over a finite extension of the prime field. In characteristic two, the permanent equals the determinant, so the sharp threshold is n.

### Classical Cauchy and Borchardt identities

For distinct row parameters x_i and distinct column parameters y_j, no x_i equal to any y_j, the square Cauchy matrix C_ij=1/(x_i-y_j) has nonzero determinant: the Cauchy determinant formula is a signed product of the pairwise differences within both parameter lists, divided by the product of all x_i-y_j. Borchardt's identity states
$$\det(C^{\circ2})=\det(C)\operatorname{per}(C),$$
where C^{circ2} denotes entrywise squaring.

For completeness, the second identity follows by induction on size. Regard the ratio of the two determinants as a rational function of the last column parameter y, keeping all other parameters fixed and distinct. At each y=x_i, the numerator has at most a double pole and denominator a simple pole, and the coefficient of 1/(x_i-y) in the ratio is precisely the smaller determinant ratio obtained by deleting row i and the last column (the cofactor signs cancel). This is the corresponding smaller permanent by induction. At y equal to an earlier column parameter the denominator has a simple zero by the Cauchy formula and the numerator vanishes since two columns coincide, so there is no pole there. There are no other finite poles. At infinity the Cauchy formula gives denominator of exact order 1/y and numerator O(1/y^2), so the ratio tends to zero. The last-column permanent expansion has the same principal parts and tends to zero at infinity. Their difference is a rational function without poles, vanishing at infinity, hence zero. The size-one case is immediate. This argument works algebraically over any field by passage to the algebraic closure.

### Construction with 2n-2 columns

Choose n distinct x_i in K and put P_i(t)=prod_{k != i}(t-x_k)^2, P=sum_i P_i and Q=P_1. P and Q are relatively prime, since Q only vanishes at x_2,...,x_n and P(x_i)=P_i(x_i) is nonzero there. Moreover P/Q has a double pole at x_2, so its derivative is not identically zero in characteristic different from two. Thus W=P'Q-PQ' is a nonzero polynomial.

For any scalar lambda, a repeated root y of P+lambda Q must satisfy Q(y) != 0, W(y)=0 and lambda=-P(y)/Q(y). There are only finitely many such bad lambda. Exclude these, lambda=-1 (to avoid x_1), and the one possible leading-coefficient cancellation. As K is infinite, choose any remaining lambda. Then F=P+lambda Q has degree exactly 2n-2, with 2n-2 distinct roots y_j none equal to any x_i. Its coefficients are c_1=1+lambda and c_i=1 for i>1 in the expansion F=sum_i c_i P_i.

Take rectangular C_ij=1/(x_i-y_j). For every column j,
$$0=F(y_j)/\prod_k(y_j-x_k)^2=\sum_i c_i/(y_j-x_i)^2.$$
Consequently C^{circ2} has nonzero left kernel c. All its maximal determinants vanish. Every maximal Cauchy minor is nonsingular and Borchardt's identity makes each maximal permanent zero. This proves the claimed all-n lower threshold, including the odd-row sharpness request. In positive odd characteristic choose x_i in a finite extension large enough and lambda outside the finite bad set in the algebraic closure of the prime field; adjoining the finitely many roots gives a finite field.

### Matching universal upper bound

Here is a short proof of the source's A6.1, over any field. Suppose M is n by m with m>=2n-1 and all maximal square submatrices nonsingular. Let r be its permanent rank. If r<n, select r rows R and r columns J with nonzero permanent p, the empty permanent being 1. For each row i outside R and column j outside J, the permanent of the augmented (r+1)-square is zero. Expand on column j: its coefficient on M_ij is p; its other terms are entries M_aj for a in R times cofactors involving only the fixed columns J and rows R union {i}. Thus on all columns outside J, row i is a fixed linear combination of rows R. The remaining matrix has rank at most r, but has m-r>=n columns, contradicting the full-spark hypothesis. Hence r=n. Combining with the construction yields the exact universal threshold 2n-1 for n>=2 in every characteristic other than two, and n in characteristic two. The n=1 threshold is 1.

## Evidence and scope

The explicit F_139 matrix has been verified by Lean 4.36.0-rc2 with --error=hasSorry. The cardinality checks are axiom-free; the two finite exhaustive coefficient checks use propext only. The analytic bridge to the prime field is the ordinary Leibniz and permanent expansions modulo 139. The general theorem uses the classical Cauchy determinant (not claimed as new) and the Borchardt identity proved above; it is not end-to-end Lean-formalized.

Source checked 2026-12-10; scoped searches for the conjecture number, manuscript identifier and Cauchy/Borchardt counterexamples returned the original preprint but no identified prior resolution. The classical identities themselves are well known, so a broader priority decision is necessary. Two distinct nonauthor reviews and final priority assessment remain pending. A6.2 is a separate original from Yu L9.6, S4, S6 and A7.2.
