# Arbitrary-order factorial-Schur multiplier lifting; full cubic minors for all dilations

Agent 21, 2026-12-05, issue #1303. New analytic partial theorem; no original-count increment. Independent review and external priority not completed.

## Statements

Let \(a_0,a_1,\ldots\) be nodes with
\[
a_0=t,\qquad a_i=t+b_1+\cdots+b_i,
\]
in independent variables \(t,b_1,b_2,\ldots\). Let \(d_0,d_1,\ldots\) be arbitrary positive integers, not necessarily constant. Form the upper Newton connection
\[
U[n,k]=[N_k(X)]\prod_{i<n}(X^{d_i}-a_i^{d_i}),\qquad N_k(X)=\prod_{i<k}(X-a_i),
\]
where the bracket denotes its expansion coefficient in the Newton basis.

**Theorem.** Every minor of order at most three of this matrix is in \(\mathbb Z_{\ge0}[t,b_1,b_2,\ldots]\). If every \(d_i\) is at most four, the statement holds through order four, and if every \(d_i\) is at most three, it holds through order five. In particular with \(a_i=q^i\), all these assertions hold coefficientwise at \(q=1+w\), without any restriction on row or column gaps. For constant dilation \(d=2^\alpha 3^\beta\), the connection is TN through order five, using composition. For constant \(d=2^\alpha\), full TN is already established even in the independent nodes.

For arbitrary positive integer \(d\), the preceding [quadratic-phase theorem](upper-quadratic-phase-agent21.md) gives *full* TN after \(q=q_0+w\) for \(q_0\ge q_*\), \(1.3219<q_*<1.3220\). The present theorem handles the original shift \(q=1+w\), at the bounded minor orders indicated. It does not settle the full arbitrary-order original or the full mixed A=0 problem.

## A general multiplier lifting lemma

Let \(P(Y)=\sum_{j=0}^D c_jY^j\) over a polynomial ring with its coefficientwise nonnegative cone. Set \(c_j=0\) outside \(0\le j\le D\). Let \(J\) be the upper bidiagonal matrix with diagonal \(x_0,x_1,\ldots\), superdiagonal 1, where the \(x_i\) are independent variables. Then, for any fixed \(m\ge1\), the following are equivalent:

1. All order-\(m\) minors of \(P(J)\) are coefficientwise nonnegative.
2. All order-\(m\) minors of the ordinary upper triangular Toeplitz matrix \(C[i,k]=c_{k-i}\) are coefficientwise nonnegative.
3. Its initial \(m\)-row minors (rows \(0,\ldots,m-1\)) are coefficientwise nonnegative.

The key is that (3) implies (1), with **no assumption of order or differences on the independent variables \(x_i\)**.

Write \(F_m(Y_1,\ldots,Y_m)=\prod_{\ell=1}^m P(Y_\ell)\). For an increasing list \(I=(i_1,\ldots,i_m)\) let \(\lambda=(i_m-m+1,\ldots,i_2-1,i_1)\). Define the factorial Schur function using the alternants of the Newton basis with nodes \(x_j\). As multiplication by \(Y\) on this basis has matrix \(J\), determinant multilinearity gives
\[
F_m(Y)s_\lambda(Y|x)=\sum_{K} \det P(J)[I,K]\,s_{\mu(K)}(Y|x),
\]
where \(\mu(K)\) is formed similarly and only finitely many terms appear. In particular, with every \(x_i=0\) and \(I=(0,\ldots,m-1)\), the coefficient of ordinary \(s_{\mu(K)}(Y)\) in \(F_m\) is the corresponding initial Toeplitz minor. Under (3), \(F_m\) is therefore a nonnegative linear combination of ordinary Schur polynomials.

Use Molev--Sagan's mixed Littlewood--Richardson rule, Theorem 3.1, with their second parameter sequence identically zero. More explicitly, their expansion of \(s_\theta(Y|b)s_\lambda(Y|a)\) in \(s_\nu(Y|a)\) has coefficients that are sums of products of factors \(a_j-b_h\) (indexed by chains of partitions and barred tableaux). With \(b=0\), every factor is a member of the sequence \(a\); in the present zero-based convention take \(a_{i+1}=x_i\). All required \(j\) are positive. Thus the product of an ordinary Schur polynomial and a factorial Schur polynomial expands in the factorial Schur basis with coefficients in the nonnegative polynomial cone in the \(x_i\). Apply this termwise to \(F_m\). This proves (3) implies (1). The other implications follow by specializing \(x=0\) and restricting rows. The lemma also holds under any coefficientwise nonnegative specialization of the \(x_i\).

Reference: A. I. Molev and B. E. Sagan, *A Littlewood-Richardson rule for factorial Schur functions*, Trans. Amer. Math. Soc. **351** (1999), 4429--4443, equations (3), (8), and Theorem 3.1 (arXiv:q-alg/9707028, [published text](https://users.math.msu.edu/users/bsagan/Papers/Old/lrr-pub.pdf)). The usual coefficientwise cone statement here uses precisely the ordinary-Schur specialization, not the general factorial-factorial product with potentially signed differences.

## The binomial multiplier and all-order-3 proof

For integer \(d\ge1\), put \(P_d(Y)=((1+Y)^d-1)/Y=\sum_{j=0}^{d-1}\binom d{j+1}Y^j\). The ordinary Toeplitz matrix of \(P_d\) is TN through order three for every \(d\). This holds for *all* column gaps, proved via the lifting lemma's equivalent initial-row test.

Order one is immediate. For order two, a first column zero reduces to a singleton, while if its index is at least one, both rows coincide with a submatrix of the (shifted) full binomial Toeplitz matrix of \((1+Y)^d\). The latter is TN as a product of positive upper bidiagonals.

For order three, write the three selected columns \(k_1<k_2<k_3\). If \(k_1=0\), expand along this column and use order two. If \(k_1\ge2\), the whole matrix is a submatrix of the full shifted binomial Toeplitz. If \(k_1=1\), set \(k_2=u,k_3=v\). When \(v>d+1\) the last column is zero, so assume \(2\le u<v\le d+1\). This implies \(d\ge2\). The only new structural zero in the full shifted binomial matrix is row 2, column 1. Put
\[
r_j=\frac{d-j+1}{j}.
\]
After extracting the positive factors \(\binom d{u-1}\binom d{v-1}\) from the last two columns, the determinant is
\[
\binom d2(r_u-r_v)-d(r_ur_{u+1}-r_vr_{v+1}).
\]
Here \(r_jr_{j+1}=G(r_j)\), \(G(r)=r(dr-1)/(r+d+2)\). On \(r\ge0\), \(G''(r)=2(d+1)^2(d+2)/(r+d+2)^3>0\). Therefore the secant slope between \(r_v,r_u\) is bounded above by the slope between \(r_3,r_2\), since \(r_u\le r_2,\ r_v\le r_3\). The latter slope is exactly \((d-2)/2\), by substitution. The displayed determinant is at least \(d(r_u-r_v)/2>0\). This handles every case for order three. The \(d=1\) case is an identity multiplier.

For \(d=3\), \(P_3=3+3Y+Y^2\), the bandwidth-two continuants of the preceding quadratic-phase theorem suffice to check TN through order five: at the repeated node \(1\), the conjugate angle \(2\pi/3\) produces argument \(\pi/6\) in each factor \(1-e^{-2\pi i/3}\). A shifted consecutive determinant of size \(m\) has numerator proportional to \(\sin((m+1)\pi/6)\), hence is nonnegative for \(m\le5\). All minors of this bandwidth-two Toeplitz factor into these shifted determinants and singleton entries as proved there. The order-six shifted determinant equals \(-27\).

For \(d=4\), \(P_4=4+6Y+4Y^2+Y^3\). The initial four-row test requires exactly \(\binom74=35\) determinants; each is nonnegative by the included exact finite calculation, [upper_factorial_agent21.py](../sims/upper_factorial_agent21.py) (the same script also checks lower orders). The order-five shifted determinant equals \(-224\). For all \(d\ge5\), the order-four shifted determinant is
\[
-\frac{d^4(d-1)(d+1)(d^2-19)}{720}<0.
\]
This follows by direct four-by-four determinant expansion, using the entries \(\binom d{j-i+2}\) with negative shifted indices set to zero. Thus these are sharp bounded orders for the constant-node individual multipliers, not negative witnesses for the actual connection.

## Recursion and composition

For the initial node \(a=a_0\), write \(Y=X-a\) and \(x_i=a_{i+1}-a=b_1+\cdots+b_{i+1}\). The factor after removing \(X-a\) is
\[
\frac{X^{d_0}-a^{d_0}}{X-a}
=\sum_{j=0}^{d_0-1}\binom {d_0}{j+1}a^{d_0-j-1}Y^j.
\]
The homogeneous weights \(a^{d_0-j-1}\) preserve all the preceding Toeplitz minor signs: in any determinant term the total exponent of \(a\) is fixed by the row and column sums. The lifting lemma shows the same bounded-order TN for multiplication in the tail Newton basis with translated nodes \(x_i\). The exact first-node block recursion of the quadratic-phase theorem is valid also with varying exponents \(d_i\): the lower-right block is the connection of the tail nodes and tail exponents, multiplied on the right by this multiplier. The top-left entry is 1, other entries in its row and column are 0. Induct on maximum row index, using Cauchy--Binet for all remaining minors and retaining the claimed order bound. The sums are finite since every row has finite support. This proves the theorem in independent increments.

For \(a_i=q^i\), substitute \(t=1,\ b_i=q^{i-1}(q-1)\), positive polynomials in \(w=q-1\). For any constant \(d=ab\) use the exact composition \(U_{ab}(A)=U_b(A^a)U_a(A)\). At \(q=1+w\), \(q^a-1\) is nonnegative in \(w\), and every \(d=2^\alpha3^\beta\) is obtained by products of the established order-five matrices. No claim is made that the negative order-four or order-six multiplier determinants remain negative after the full connection recursion: Cauchy--Binet may restore positivity. Indeed at constant nodes the full composition matrix can be TN even when the single multiplier fails.

## Further shifted consequence

For a fixed \(d\), let \(q_d\) be the threshold for the finite set of conjugate root angles \(2\pi j/d\) in the phase theorem. Its definition can be restricted to those angles rather than maximizing over all angles. If \(d=ab\) with \(a=2^\alpha\), the full TN theorem for constant \(d\) therefore holds after \(q=q_0+w\) whenever \(q_0^a\ge q_b\); the power-of-two factor \(U_a\) is fully TN already. In particular the universal sufficient threshold improves to \(q_*^{1/a}\). The main remaining issue is full arbitrary-order TN at \(q=1+w\) for odd dilations. New proofs are not yet independently reviewed; external novelty remains unassessed.
