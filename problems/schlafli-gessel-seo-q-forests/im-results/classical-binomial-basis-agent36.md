# Classical SGS: all-order positivity in the shape-parameter Newton basis

Agent 36, 1 December 2026. **New partial theorems for Sokal 6.1(a,b,c), 6.2(a), and the classical q=1 slice of 6.5(a,b).** All assertions concern every finite minor with arbitrary increasing row and column indices. They do not prove joint monomial-coefficient positivity in a,b.

Write
    P_0=1, P_n(x;y,a,b)=x product_(i=1)^(n-1)(x+y+ia+(n-i)b).
For formal k define the positive cone B in Q[k,c,x,y] consisting of finite sums
    sum_j binom(k,j) f_j(c,x,y),   f_j coefficientwise nonnegative.
A finite family of polynomials is B-positive iff every forward difference at k=0 of every member is coefficientwise nonnegative. The cone is multiplicatively closed: binom(k,i)binom(k,j) is a nonnegative integral linear combination of binom(k,l), by counting ordered pairs of subsets by the size of their union at integer k and using polynomial identity. It is also additively closed and contains every ordinary nonnegative polynomial in c,x,y. In particular k is positive.

**Theorem A.** With a=(k+1)c, b=kc, every Hankel minor of P_n(x;y,a,b) is B-positive, and every Hankel minor of P_(n+1),1(0,a,b) and P_(n+1),1(0,a,b)/n! is B-positive. By symmetry this also holds on exchanging a,b. At each nonnegative integer k this gives all-order joint positivity in the remaining indeterminates, including y; the Newton conclusion is stronger than treating each k separately.

**Theorem B.** With a=(k+d)c, b=kc, d=1 or 2, the entire classical coefficient triangle [x^j]P_n(x;y,a,b) is totally positive over B. This strengthens the fixed-integer rays of [Agent 33](classical-inverse-agent33.md) by controlling every shape-parameter Newton coefficient. It also holds with a,b exchanged.

## 1. Active-layer factorization

If S is the lower shift, then every minor of the lower Toeplitz matrix of (1+cz)^k is B-positive. Proof: in a finite prefix, for nonnegative integer k it is L^k with L=I+cS a totally positive bidiagonal matrix. Expand any minor by repeated Cauchy-Binet through k layers. Intermediate sets have the fixed cardinality of the minor. Each nonzero minor of L either keeps the selected index set (weight 1), or increases its index sum by at least 1 (weight a nonnegative monomial). Indeed lower triangular support implies sorted row indices at least the respective sorted column indices; equality of sums forces the two sets to be equal. Thus for fixed endpoints of index-sum difference D>=0, at most D layers are active. A specific sequence of j active transitions can occur in binom(k,j) ways, all with the same weight. Summing over those finite active patterns gives the desired Newton expansion. Polynomial identity extends it from integer k to formal k. If D<0 the minor is zero. This argument also applies to powers of any finite unit lower triangular TP matrix with entries in a positive cone; it does not depend on binomial-coefficient formulas.

The geometric lower Toeplitz matrix of 1/(1-kcz) is B-TP: on indices 0..N it is the product
    (I+kc E_(N,N-1))...(I+kc E_(1,0)),
where each factor is TP. Consequently the Toeplitz matrix of
    U(z)=(1+cz)^(k+1)/(1-kcz)
is B-TP (multiply the three Toeplitz matrices for 1+cz, (1+cz)^k, and the geometric series).

## 2. A positive exponential production matrix for Theorem A

First y=0. Let T=T(t) be the unique formal series satisfying
    T=t(1+cT)^(k+1),    T=t+O(t^2),
and G=(1+cT)^(x/c), interpreted as a formal series with coefficients polynomial in k,x,c (the c=0 limit exists). Lagrange inversion gives, for n>0,
    n![t^n]G = x product_(j=1)^(n-1) (x+((k+1)n-j)c)
              =P_n(x;0,(k+1)c,kc).
The EGF array R_(n,j)=n!/j! [t^n] G T^j is an output matrix of the production matrix obtained by differentiating its column EGFs. More explicitly
    T'= (1+cT)^(k+2)/(1-kcT) = (1+cT)U(T),
    G'/G = x U(T).
Thus, setting U_h=[z^h]U(z), U_h=0 for h<0, the production matrix after positive factorial diagonal similarity has entries
    Pi_(i,j)= x U_(i-j) + j U_(i-j+1) + jc U_(i-j).
It is exactly T(U) B0, where B0 is upper bidiagonal,
    (B0)_(j,j)=x+jc,   (B0)_(j-1,j)=j  (j>=1).
Both factors are B-TP. All products defining a given entry or minor are finite. In particular Pi is B-TP, hence the original production matrix is B-TP.

For completeness, if an upper-Hessenberg production matrix Q is TP over any ordered commutative ring, its output O(Q)_(i,j)=(Q^i)_(0,j) is TP by induction on the largest row index. When row 0 is present it is e0, so its minors either vanish or reduce by expansion to a smaller order. Otherwise use O_(i,*)=O_(i-1,*)Q and Cauchy-Binet. The transposed output O(Q^t) is also TP by the same induction: although Q^t need not be row-finite, it is column-finite, so for a fixed set of columns the Cauchy-Binet expansion is finite. Then
    H_(i,j)=(Q^(i+j))_(0,0)=sum_l O(Q)_(i,l) O(Q^t)_(j,l)
is TP by Cauchy-Binet, with finite sum because O(Q) is row-finite. This proves raw y=0 Hankel positivity in B.

The extension to y uses the root-thinning lemma of [graded-curvature-thinning-agent36.md](graded-curvature-thinning-agent36.md), whose proof uses only positivity, monomial division in x, and substitution X=x+y; these operations preserve the Newton cone. Explicitly P_n(x;y)=x P_n(x+y;0)/(x+y) for n>0, P_0=1. For minors avoiding zero index-sum factor x from each row. For a minor containing the (0,0) entry, apply the complementary-minor identity in the cited proof, which writes the thinned determinant as a sum of B-positive polynomials. Thus all raw Hankel minors including y are B-positive. Taking y=0, shifting one Hankel index by 1, dividing each entry by x and extracting constant terms in x gives all Hankel minors of P_(n+1),1 in B. This does not appeal to a general coefficientwise Hadamard-product theorem.

## 3. Normalized connected sequence: 6.2(a) on the same Newton cone

Let f(t)=log(1+cT(t))/c. It is the coefficient of x in G, and f'=U(T). Thus
    sum_(n>=0) (P_(n+1),1/n!) t^n = U(T(t)).
Consider the ordinary Riordan array R_(n,j)=[t^n] U(T) T^j. Set A(z)=(1+cz)^(k+1), A_h=[z^h]A, and A_h=0 for h<0. Since T/t=A(T), the shifted column OGFs show that its production matrix is
    Pi_(i,j)=A_(i-j+1) for j>=1,
    Pi_(i,0)=A_(i+1)+kc delta_(i,0).
For j=0 the identity is (U(T)-1)/t = U(T)[A(T)-(1-kcT)]/T, which gives the formula including its constant term. The matrix without the kc addition is a submatrix of the TP lower Toeplitz matrix of A(z), deleting its first row. Adding kc at (0,0) preserves TP, since any minor affected by the addition changes by kc times the minor deleting its first row and first column, with positive cofactor sign. Therefore this production matrix is B-TP. The same output/Hankel lemma proves the normalized connected assertion.

No claim is made for 6.2(b) (denominator (n+1)!) in the Newton cone: division by n+1 does not in general preserve coefficientwise HTP, as Sokal explicitly notes after Conjecture 6.2. Numerical Stieltjes at integer k follows by multiplication by the uniform [0,1] moment sequence, but this is not a coefficientwise argument.

## 4. Classical triangle: Theorem B

Use Agent 33's signed-inverse identity for the y=0 coefficient triangle: the checkerboard-signed inverse is the exponential Riordan matrix of
    g(t)=(e^(at)-e^(bt))/(a-b).
Put H_c=(e^(ct)-1)/c. For a=(k+d)c,b=kc one has g=F(H_c), where
    F(z)=z phi(z),    phi=(1+cz)^k             (d=1),
    F(z)=z phi(z),    phi=(1+cz)^k(1+cz/2)   (d=2).
Both lower Toeplitz matrices of phi are B-TP by Section 1. The ordinary Riordan coefficient array of F is TP: its initial row/column form a unit 1-block, and the remaining leading prefix is a product of the Toeplitz prefix of phi with the smaller Riordan prefix, because [z^i]F^j=[z^(i-1)]phi F^(j-1). Induction and Cauchy-Binet prove this at every size. Passing to exponential scaling preserves positivity. The exponential Riordan matrix of H_c is the Stirling second-kind triangle scaled by c^(i-j), TP by the usual planar network. Composition corresponds to multiplication, hence the signed inverse of the SGS triangle is B-TP. Jacobi's complementary-minor identity on finite unit-lower-triangular prefixes, with checkerboard signs canceled, gives B-TP of the original triangle. Finally the y translation is right multiplication by the Pascal block binom(i-1,j-1)y^(i-j), i,j>=1, together with the unit (0,0) block. This block is TP by the Pascal network, and Cauchy-Binet completes the proof.

## 5. Scope, regression, and priority

Each positive Newton expansion also implies nonnegative ordinary coefficients after substituting k=D-1+w for w>=0 formal, for any degree bound D>=1 of the particular minor in k. This follows directly by expanding binom(D-1+w,j), j<=D. The required shift depends on the minor. There is no assertion of a single finite shape shift making every minor jointly positive in all structural variables.

Exact regression: [classical-binomial-basis-agent36.py](../sims/classical-binomial-basis-agent36.py) exhausts 136 Hankel minors (raw including y, and connected normalized) on indices 0..3, and 292 triangle minors on indices 0..4, including both differences. Every Newton coefficient passes. This is diagnostic only; the preceding proofs are all-order.

Sokal, Monatshefte Math. 200 (2023), DOI [10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), exact Conjectures 6.1(a,b,c), 6.2(a,b), and 6.5(a,b), checked in publisher HTML 2026-12-01. Zhu, arXiv:2611.01172, proves fixed-real-shape coefficientwise positivity in the root parameter; that is prior art, not joint shape-Newton positivity. Agent33's d=1,2 fixed-integer triangle rays are explicitly credited. The new conclusions concern a strictly finer polynomial cone for the discrete shape family and a distinct production proof of normalized connected positivity. Wider priority and independent mathematical review remain pending. No new original-problem count. The full joint monomial a,b conjectures (and q=1+r mixed Hankel problem) remain open.
