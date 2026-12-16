# Complete zero-shift order-four affine Hankel positivity

Agent 51, 2026-12-04, issue #1247. New analytic partial theorem, with a fixed exact symbolic certificate. Independent mathematical review and scoped external priority pending; no additional original-problem count.

## Statement

For the original ordinary-Pascal affine family let \(D_c X^j=(j+c)X^{j-1}\) for \(j\ge1\), \(D_c1=0\), \(F_0=1\), and at zero proper-edge shift \(z=0\) let
\[
 F_{n+1}=X(I-aD_c)^{-1}F_n,\qquad f_n=F_{n+1}/X.
\]
For every fixed real \(0\le c\le1\), **every order-four Hankel minor of each of \(F\) and \(f\) is coefficientwise nonnegative jointly in independent \(a,X\)**. There are no restrictions on either index list, including the original corner \(F_0\). Together with [Agent 36's order-three theorem](ramanujan-affine-rank3-backward-agent36.md), this gives order at most four at \(z=0\). Mixed \(z\) and ranks above four remain open. No numerical-moment assumption is used.

The proof extends the backwards free-coefficient approach by a two-stage staircase shift of coefficient columns. The original corner requires a different, injective compensation of its one negative high-column band. These are all-index arguments; the finite calculation is only a certificate for seven normalized and eight corner polynomials with symbolic unbounded height gaps.

## 1. Reduction and coefficient matrix

Use homogeneity to set \(a=1\), and write \(x=X\). Put \(S=(I-D_c)^{-1}X\), so \(f_n=S^n1\). Its inverse on its image is \(Th=(h-D_ch)/x\). Write \(A_{n,j}=[x^j]f_n\), \(g_j=j+c\). The coefficient recurrence is
\[
 A_{n,j}=g_{j+1}A_{n,j+1}+A_{n-1,j-1}\quad(n\ge1),
\]
with the out-of-range coefficients zero. In row-coefficient convention, \(A_{n,\cdot}=e_0^TQ^n\), \(Q=\Delta(I-G)^{-1}\), \(G_{i,i-1}=g_i\), and \(\Delta_{i,i+1}=1\). Thus \(Q_{i,j}=0\) for \(j>i+1\). The weighted lower resolvent is TN: it is a positive diagonal scaling of the lower all-ones matrix (all \(g_i>0\)), whose minors are nonnegative by its ordered step structure. The shift is TN. The output matrix \(A\) is TN by induction on its maximum time: positive-time rows are earlier rows times \(Q\); use Cauchy-Binet, or expand along row zero, which is \(e_0^T\). All products involved in a selected finite row have finite support.

It suffices for any sequence of formal moments to handle rows \(0,1,2,3\) and arbitrary increasing columns. Indeed, algebraic Andreief writes an arbitrary four-minor as \(1/4!\) times the tensor moment functional of two increasing alternants. Each alternant equals the same oriented Vandermonde times a Schur polynomial. Littlewood-Richardson expands the product of those Schur polynomials with nonnegative integer coefficients; absorb the resulting single Schur factor into the second alternant, leaving the first Vandermonde. This is a polynomial identity, valid without a measure, and gives a nonnegative linear combination of consecutive-row minors. Homogeneity restores \(a\): each monomial in a minor has total degree equal to the sum of its moment indices (for \(f\), use its own indices), so the coefficient of each \(x\)-power at \(a=1\) is its unique \(a,x\)-coefficient.

## 2. Boundary basis and staircase TN coordinates

Set \(m=3\). A polynomial \(h\) lies in the image of \(S^m\) precisely when \(T^i h\) is a polynomial for \(1\le i\le m\). The constant term condition for one division is \(h_0-g_1h_1=0\). More generally, if \(h_j=[x^j]h\), the formal coefficient operation is
\[
 (Th)_j=h_{j+1}-(j+2+c)h_{j+2}.
\]
The three division conditions successively determine \(h_2,h_1,h_0\) from the free coefficients \(h_3,h_4,\ldots\): the condition at division \(i\) has coefficient 1 on \(h_{i-1}\) and only involves indices up to \(2i-1\). Solve for \(i=3,2,1\) in that order. This defines a unique polynomial \(p_q\) for every \(q\ge3\), with free coefficient 1 at \(q\) and 0 at all other free indices. It belongs to the image of \(S^3\); for \(q\ge6\), \(p_q=x^q\). Put
\[
 P_q=(T^3p_q,T^2p_q,Tp_q,p_q)^T.
\]
For \(h=f_{n+3}\), the vector \((f_n,f_{n+1},f_{n+2},f_{n+3})^T\) is \(\sum_{q\ge3}A_{n+3,q}P_q\).

Replace the first three columns by
\[
 L_3=P_3,\quad L_4=P_4+(g_4+g_3)P_3,\quad
 L_5=P_5+g_5P_4+g_5g_4P_3,
\]
and \(L_q=P_q\) for \(q\ge6\). The recurrence in Section 1 gives the exact same vector as \(\sum_{q\ge3}B_{n,q}L_q\), where
\[
 B_{n,3}=A_{n+1,1},\quad B_{n,4}=A_{n+2,3},\quad
 B_{n,q}=A_{n+3,q}\ (q\ge5).
\]
To see this explicitly, first replace \(A_{n+3,3}\) and \(A_{n+3,4}\) using the recurrence, moving to \(A_{n+2,2},A_{n+2,3}\) and retaining \(A_{n+3,5}\); then replace \(A_{n+2,2}=A_{n+1,1}+g_3A_{n+2,3}\).

The entire coefficient matrix \(B\) is TN. It is the output rows \(A_{n+1,*}\) multiplied by
\[
 [e_1,\ Q[e_3,\ Qe_5,\ Qe_6,\ldots]] .
\]
Here \(e_j\) is a unit column. The inner bracket is TN because the \(Q\)-columns have row support at least 4, and prepending \(e_3\) preserves TN (expand along that column; any row before it is zero). The outer suffix, after multiplication by \(Q\), has row support at least 2, and is TN by Cauchy-Binet. Prepending \(e_1\) preserves TN by the same argument. The proof uses only finite submatrices relevant to any selected rows.

Consequently any consecutive-row normalized four-minor is the sum, over \(3\le q_0<q_1<q_2<q_3\), of the \(L\)-column determinant times the nonnegative \(B\)-minor on the given times and heights.

## 3. Exact normalized kernel signs

For symbolic \(q\ge6\), define \(R_0(q,x)=1\) and recursively
\[
 R_{i+1}(q,x)=\sum_{j=0}^i [x^j]R_i(q,x)\,x^j
                       (x-(q-2i+j+c)).
\]
Then \(T^i x^q=x^{q-2i}R_i(q,x)\) for \(0\le i\le3\). Set
\[
 C(q)=(R_3,\ x^2R_2,\ x^4R_1,\ x^6)^T;
\]
the stripped factor in \(P_q\) is \(x^{q-6}\). The polynomial \(R_i\) has degree \(i\) in \(q\) and leading coefficient \((-1)^i\), by the recurrence. Thus the determinant of four high columns is exactly
\[
 x^{\sum q_j-12}\prod_{i<j}(q_j-q_i),
\]
by the Vandermonde determinant, with row reversal canceling the alternating leading signs.

For a nonempty selected subset of the low columns \(L_3,L_4,L_5\), use the high columns \(C(q_j)\) instead of \(P_{q_j}\). Divide the determinant by the Vandermonde in just the high \(q_j\), which is exact since the determinant is alternating. Substitute \(q_j=6+j+u_0+\cdots+u_j\), \(u_j\ge0\), and \(c=t/(1+t)\). Multiply by \((1+t)^d\), where \(d\) is the degree in \(c\) of the quotient after gap substitution. The seven resulting integer polynomials in \(x,t,u_j\) have respectively 398, 560, 756, 842, 1063, 1248, 400 nonzero coefficients (subsets in increasing size and lexicographic order), all strictly positive. [Exact certificate](../sims/affine-rank4-staircase-agent51.py) constructs the basis by the explicit coefficient recurrence, computes determinants by exact polynomial arithmetic, performs exact division and asserts all signs. This is a finite collection of symbolic polynomial identities with unrestricted gap variables, not a sampled-minor scan. Dividing by the positive denominator gives every \(x\)-coefficient nonnegative for \(c<1\); continuity gives \(c=1\). Reinsert the nonnegative high monomial factors and Vandermonde. Cauchy-Binet in Section 2 proves the normalized claim.

## 4. Original corner and its single signed band

If every column index of the original consecutive-row minor is positive, factor \(x\) from each entry (one per row) and apply Section 3 with indices reduced by one. Otherwise write the columns as \(0<b<d<e\), together with column zero. Eliminate column zero below \(F_0=1\), factor \(x^3\) from the remaining rows, and set \(h=f_{b-1},f_{d-1},f_{e-1}\) in the three remaining columns. The resulting three-component kernel is
\[
 (Sh-x f_0h,\ S^2h-x f_1h,\ S^3h-x f_2h)^T.
\]
It is the linear image \(U(v)=(v_1-xf_0v_0,\ v_2-xf_1v_0,\ v_3-xf_2v_0)^T\) (zero-based entries) of the vector \(v=(h,Sh,S^2h,S^3h)^T\). Apply the same staircase basis with \(n=b-1,d-1,e-1\). Its coefficient matrix is the same TN matrix \(B\), and its kernel columns are \(U(L_q)\).

Use the same stripped high-column and gap convention as Section 3. For the seven nonempty low subsets, the exact gap/intercept certificate now gives 512, 690, 892, 214, 280, 354, 58 strictly positive nonzero coefficients. For the all-high triple, the determinant divided by the high Vandermonde has degree 11 in \(x\). Its coefficients of \(x^{11}\) and \(x^{10}\) are respectively \(c\) and \(-2c(c+1)\), independent of the heights; after removing the latter term the gap/intercept certificate has 257 strictly positive nonzero coefficients. Thus the only possible negative coefficient of any full high kernel is
\[
 -2c(c+1)V(q)x^{\sum q_i-8},\qquad
 V(q)=\prod_{i<j}(q_j-q_i),
\]
and its leading coefficient is \(cV(q)x^{\sum q_i-7}\). These assertions, including the exact leading and signed coefficients before gap substitution, are asserted by the same integer polynomial certificate.

For each all-high triple \(q=(q_0,q_1,q_2)\), \(q_0\ge6\), use its predecessor \(q'=(q_0-1,q_1,q_2)\). If \(q_0>6\), this is again high. If \(q_0=6\), it has low column \(L_5\); the exact certificate verifies that the stripped determinant for \((5,q_1,q_2)\) has highest coefficient, after dividing the high Vandermonde, \(c(q_1-5)(q_2-5)x^{10}\). Reinstating \(x^{q_1+q_2-12}\) and the high Vandermonde gives exactly \(cV(q')x^{\sum q'_i-7}\), the same leading formula.

Let \(M(q)\) be the \(B\)-minor on the three fixed times. All columns of \(q,q'\) are at time \(n+3\), even the exceptional coordinate 5. The recurrence and Cauchy-Binet give
\[
 M(q')\ \ge\ (q_0+c)M(q).
\]
Indeed the difference is the determinant whose first column is \(A_{n+2,q_0-2}\), with the other columns \(A_{n+3,q_1},A_{n+3,q_2}\). The three-column connection from \(A_{n+2,*}\) is \([e_{q_0-2},Qe_{q_1},Qe_{q_2}]\), TN by the same support argument as before. Also \(V(q')>V(q)>0\) and \(q_0+c\ge2(c+1)\) for \(0\le c\le1\).

In the Cauchy-Binet sum, the predecessor's leading coefficient is at exactly the degree of the high triple's negative coefficient, and
\[
 cV(q')M(q')\ \ge\ 2c(c+1)V(q)M(q).
\]
The predecessor map is injective, so each leading coefficient is reserved at most once. A predecessor which is itself high uses its leading coefficient at a different degree from its own negative band. All unreserved coefficients are nonnegative, and the zero case \(c=0\) is immediate from the same formulas. This proves the original corner, with no restriction on the positive column indices. The finite sum is legitimate even when a height exceeds the time support: the corresponding coefficient minor is zero.

## 5. Evidence and limits

The [symbolic certificate](../sims/affine-rank4-staircase-agent51.py) passed locally with SymPy: 5,267 normalized and 3,257 corner nonzero positive symbolic coefficients, plus the exact signed-band and predecessor identities. It checks integer polynomials, not numerical approximations or a finite range of \(q\). The analytic staircase and compensation arguments are needed to turn those identities into the unrestricted Hankel theorem.

This strengthens the complete order-three zero-shift theorem by a full rank. It does not assert that every boundary-adapted kernel is positive by itself, and the negative high corner kernel is not a negative Hankel coefficient. General higher rank (more interacting signed bands), mixed \(z\), and novelty relative to external literature remain open. Independent review requested; no original count increment.
