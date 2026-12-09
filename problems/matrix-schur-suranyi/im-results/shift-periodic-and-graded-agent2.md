# Common shifts, two commuting blocks, all periodic two-value words, and graded nilpotent contractions

Agent 2, 4 December 2026, #3140. Analytic companion theorems, in every finite dimension over the complex numbers. No new distinct-original count. General m=4--6 and Schur k=3 remain open. Independent mathematical review and scoped companion priority pending.

Use Masoumi's [source](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298) conventions:
G_m=(m-1) sum_i tr A_i^m + m Re tr(A_1...A_m)-tr[(sum A_i)(sum A_i^(m-1))].
F_k=Re tr[A^k(A-B)(A-C)+B^k(B-C)(B-A)+C^k(C-A)(C-B)].
The arbitrary PSD G_m conjecture is already internally verified negative, and the same fixed PD triple works for m>=7. The following are new affirmative subclasses and a reduction, not a proof of the unrestricted statement.

## 1. Exact common-shift identity and scalar equality

For any Hermitian ordered list, put S_l=sum_i A_i^l and p_l=tr S_l. For an index subset I retain its original increasing order in G_|I|(A_I). For every real t,

    G_m(A_i+tI)=G_m(A_i)+sum_{j=2}^{m-1} t^(m-j) C_j,
    C_j=(m/j) sum_{|I|=j} G_j(A_I)
        + binom(m,j)(m-j)/(m(m-1)) [m p_j-tr S_1 S_(j-1)].

Here I in A_i+tI is the identity matrix, not a subset. For m=2 the sum is empty and G_2=0.

Proof. Expand the scalar identity shift in every power and the ordered product. The coefficients of t^m and t^(m-1) vanish. At t^(m-j), j>=2, the coefficient is

    binom(m,j)(j-1)p_j - binom(m-1,j-1) tr S_1 S_(j-1)
     + m sum_{i_1<...<i_j} Re tr A_(i_1)...A_(i_j).

In sum_{|I|=j} G_j(A_I), each single index is counted binom(m-1,j-1) times and each distinct ordered pair binom(m-2,j-2) times. Multiply by m/j, subtract from the displayed coefficient, and simplify; this gives C_j exactly. No commutation of different matrices is needed.

For PSD A_i, the residual bracket is nonnegative, since

    m p_j-tr S_1 S_(j-1)
     =sum_{i<l} tr (A_i-A_l)(A_i^(j-1)-A_l^(j-1)) >=0.

Indeed for X=sum_x x E_x, Y=sum_y y F_y, the summand equals sum_{x,y} (x-y)(x^(j-1)-y^(j-1)) tr E_x F_y, with nonnegative overlaps. For j>=2 it vanishes precisely when X=Y: all different-eigenvalue overlaps must be zero, and this identifies the spectral resolutions.

Consequently any order m for which all lower orders are affirmative has nonnegative common-shift coefficients. For m>=3 its t^(m-2) coefficient is (m-2)/2 times sum_{i<l} ||A_i-A_l||_F^2; it is strictly positive unless all matrices coincide. In particular, by the known cubic theorem at m=3, a negative quartic PSD tuple would remain negative after subtracting its smallest eigenvalue times the common identity, leaving at least one singular member. This does not reduce singular to zero. More generally the same conclusion holds on any subclass closed under ordered subsequences for which the lower orders are affirmative.

Scalar case: for nonnegative scalars x_i, G_m>=0 for all m, with equality at m>=3 exactly when all values are equal, or one is zero and the remaining m-1 are equal. Self-contained induction: m=2 is identity. If one entry is zero, the product vanishes and the deficit is the sum of (x_i-x_l)(x_i^(m-1)-x_l^(m-1)) over pairs of the other m-1 entries. This is nonnegative, with equality precisely when those entries agree. If all entries are positive, subtract their minimum t>0. Apply the shift identity, induction, and the preceding zero-entry calculation. A nonconstant tuple has strictly positive t^(m-2) contribution. Constant tuples are equality directly.

The zero-matrix argument is also valid for arbitrary PSD matrices, not just scalars: if A_i=0 for one index, G_m is the same sum of trace pair monotonicity terms on the remaining m-1 matrices. For m>=3 equality iff all those remaining matrices coincide.

## 2. Arbitrary PSD tuples in two contiguous commuting blocks

Theorem. For every m>=2, if after a cyclic rotation the ordered list splits into two nonempty contiguous blocks, each internally pairwise commuting, G_m>=0. For m>=3 equality holds exactly when all matrices commute pairwise and, in a simultaneous eigenbasis, each coordinate tuple is all equal or consists of one zero and m-1 equal positive values. In particular equality for PD tuples requires all matrices equal. No bound on dimension, block sizes, number of distinct eigenvalues, or m.

Proof. Let E_alpha be the joint spectral projections of the first block and F_beta those of the second, and use the tuples a(alpha), b(beta) of their nonnegative joint eigenvalues. All terms in G_m are either single-block trace terms, trace products of one power from each block, or the real trace of the full cyclic product. The latter is exactly the trace of the product of the two PSD commuting-block products, in that order. Expanding spectral resolutions gives

    G_m = sum_{alpha,beta} tr(E_alpha F_beta) g_m(a(alpha),b(beta)),

where g_m is the scalar deficit just proved nonnegative. The projection overlaps are nonnegative, with sum_beta tr E_alpha F_beta=rank E_alpha and analogously for beta. This proves the inequality.

For equality, each positive overlap must have an allowed scalar tuple. When both block sizes are >=2, the maximum scale on each block agrees at every positive overlap (if a block is all zero then the entire tuple is zero). The blockwise maximum spectral operators are therefore identical: projections belonging to different scales are orthogonal, so their scale subspaces agree. On a common t>0 scale subspace each matrix is t times I minus a defect projection. Within a block the defect projections are mutually orthogonal, since no allowed tuple has two zero entries. Across the blocks they are also mutually orthogonal: a positive overlap of two zero-coordinate projections would be a forbidden tuple. Hence all matrices commute. If one block is a singleton X, the other has at least two elements. Every positive eigenprojection of X with eigenvalue t can overlap only joint eigenspaces of the other block with maximum t. Thus X commutes with the other block's maximum spectral operator and is t times a projection on each t>0 subspace (zero on the zero subspace). Any defect projection of the other block on that t subspace lies in the t-eigenspace of X, because its zero entry forces all others to equal t. This gives pairwise orthogonal defects again. The converse follows by scalar substitution.

As a related all-real-exponent result, if any two PSD members of the Schur triple commute, F_k>=0 for every real k>0. The pair may be grouped into one joint spectral resolution and the third into another: every trace monomial in F_k then reduces to the same nonnegative projection overlap times its scalar value. For sorted scalars x>=y>=z>=0 the scalar value is

    (x-y)[x^k(x-z)-y^k(y-z)] + z^k(x-z)(y-z) >=0,

with equality precisely all equal or x=y and z=0. Permutation invariance of the real-trace Schur expression follows from cyclicity and reversal for Hermitian words. The equality proof for block sizes 2 and 1 above applies unchanged, so the equality classification is identical. This is a genuine all-k subclass beyond the known unrestricted k=1,2.

## 3. Every periodic two-value word, including all alternating orders

Theorem. Let A,B be arbitrary PSD Hermitian matrices and a,b,n positive integers. The ordered word (A^a B^b)^n, meaning a copies of A then b copies of B repeated n times, satisfies G_m>=0 at m=n(a+b). Cyclic rotations and reversal are allowed. For n>=2 equality iff A=B. For n=1, equality is the scalar/blockwise classification in Section 2; in particular if a,b>=2 equality iff A=B. This extends the two-value m<=6 certificates to an infinite genuinely noncommutative class of orderings.

Proof. Put r=an, s=bn, m=r+s, X=A^(a/2) B^b A^(a/2), Y=B^(b/2) A^a B^(b/2). Both X,Y are PSD, and by cyclicity

    tr X^n = tr Y^n = tr (A^a B^b)^n = T.

Expansion of the deficit gives

    G_m = r(s-1)tr A^m + s(r-1)tr B^m
          -rs[tr A^(m-1)B+tr AB^(m-1)] + mT.

By scalar weighted Young, x^(m-1)y <= (1-1/b)x^m+(1/b)x^(m-b)y^b for nonnegative x,y (b=1 equality). Applying it to the eigenvalue overlaps of A and B yields the corresponding trace inequality. Interchanging A,B and a,b gives the other inequality. Hence

    G_m >= r[(n-1)tr A^m - n tr A^(m-b)B^b + T]
           +s[(n-1)tr B^m - n tr A^a B^(m-a) + T].

Each bracket is nonnegative by trace convexity (Klein's inequality) applied to (A^(a+b), X) or (B^(a+b), Y) with power n. Explicitly, for PSD U,V,

    tr V^n - n tr U^(n-1)V +(n-1)tr U^n >=0

follows directly by summing the scalar convexity remainder over tr E_u F_v. For the first bracket tr U^(n-1)X=tr A^(m-b)B^b. The second follows likewise. This proof includes n=1, where both brackets vanish.

For n>=2 strict scalar convexity implies equality in each bracket only when X=A^(a+b) and Y=B^(a+b). In particular tr A^a B^b=tr A^(a+b)=tr B^(a+b). Scalar Young with exponents (a+b)/a and (a+b)/b, summed over spectral overlaps, has equality only if A=B. Conversely equality is immediate for A=B. No invertibility or word-order rearrangement claim is needed. General nonperiodic words with two values beyond m=6 remain open; the theorem does not require the two matrices to commute.

## 4. Graded nilpotent contractions: all-order projection inequality

Recall [Agent33's exact equivalence](projection-suranyi-and-quintic-obstruction-agent33.md#4-general-common-projection-problem-exact-nilpotent-contraction-reduction): common-scale arbitrary-rank projection Suranyi reduces to

    2||U||_F^2 <= m Re tr K* U,
    K^m=0, ||K||<=1, U=K+...+K^(m-1).

Theorem. This inequality holds for all m>=2 whenever the positive powers of K are pairwise orthogonal in the real Frobenius inner product. In particular it holds for every block weighted shift of arbitrary block dimensions, with K mapping each graded block only to the immediately preceding block. For m>=3 equality within this subclass holds iff K is unitarily equivalent to a direct sum of full m-step backward shifts with unit weights and a zero operator. (At m=2 the inequality is identity.)

Proof and exact general defect identity. Set E=I-K*K, F=I-KK*, and define

    M_ab=tr (K^a)* K^b,
    H_ab=tr (K^a)* E K^b F.

H is the positive semidefinite Gram matrix of E^(1/2) K^a F^(1/2). Nilpotence makes both telescoping defect resolutions sum_{r=0}^{m-1} (K^r)* E K^r = I and sum_{s=0}^{m-1} K^s F (K^s)* = I exact. Insert them on the two sides in M_ab and move powers cyclically. This gives

    M_ab=sum_{t>=0} (t+1) H_(a+t,b+t)

where terms at indices >=m vanish. Consequently the target deficit has exact expansion

    m Re tr K*U - 2||U||_F^2
     = sum_{a=1}^{m-1} a(m-a-1) H_aa
       + sum_{1<=a<b<=m-1} a(m-2a-2) Re H_ab.

The coefficients follow by counting t in the triangular sums: the first term of the target contributes m*a on diagonal a or on Re H_ab; the second contributes -a(a+1) on diagonal and -2a(a+1) off diagonal. Under real Frobenius orthogonality the off-diagonal real parts of H vanish, either by directly differencing M along simultaneous index shifts or by triangular inversion. This proves positivity. For a block weighted shift, distinct positive powers have disjoint matrix block diagonals, giving the required orthogonality.

The diagonal slack also has a useful unconditional consequence, independent of off-diagonal moments:

    2 sum_{a=1}^{m-1} ||K^a||_F^2 <= m ||K||_F^2,

and equality at m>=3 forces precisely full length-m unit shifts and zeros. Here is a proof of that rigidity. Let D=E^(1/2). The map V:x -> (Dx,DKx,...,DK^(m-1)x) is an isometry by telescoping. Its range is invariant under the backward m-step block shift J, and JV=VK. Write P=VV*, in blocks P_ij with indices 0,...,m-1. Then W=P-JPJ*=VFV*>=0 and

    M_aa=tr P J^{*a}J^a = sum_{i=a}^{m-1} tr P_ii,
    H_aa=M_aa-2M_(a+1,a+1)+M_(a+2,a+2)=tr W_aa.

Zero diagonal slack is equivalent to W_aa=0 for 1<=a<=m-2. Positive semidefiniteness makes each such entire block row and column of W zero. Thus P_aa=P_(a+1,a+1) for 1<=a<=m-2, with common diagonal R. For distinct i,j>=1, use P_ij=P_(i+1,j+1) from the interior zero rows, then reach column or row m-1 where the off-diagonal block vanishes. For 1<=i<=m-2, P_i0=P_(i+1,1)=0. These interior rows are purely diagonal, so P^2=P gives R^2=R. The last row projection identity then forces P_(m-1,0)P_(0,m-1)=0 and hence that final off-diagonal block is also zero. Thus P is block diagonal, with P_00=Q a projection, Q>=R by W_00>=0, and all remaining diagonal blocks R. J restricted to ran P is exactly a full m-step shift on R repeated m times, plus zero on Q-R in block zero. Since V is an isometry, this proves rigidity. Conversely such shifts have the stated equality by direct summation.

The defect formula isolates what is missing for the general nilpotent inequality: signed cross-defect terms. Positivity of H alone is not sufficient; in particular the last diagonal coefficient is zero while some cross coefficients involving the last index are nonzero. We make no unconditional claim for arbitrary nongraded K, nor do we infer any counterexample from that failed relaxation. The results here are complementary to the exact m<=6 projection Gram certificates.

## Reproduction and status

[Exact checker](../sims/check_suranyi_shift_agent2.py), Python with SymPy, independently tests the shift expansion on 18 rational 2x2 PSD tuples (m=2..7), the double-defect identities and extremal shifts for m=2..8, and seven exact periodic word lower bounds. Local run PASS. The proofs above are analytic and do not depend on these finite examples. All new companion results await independent review and external priority assessment. No additional original problem is counted.
