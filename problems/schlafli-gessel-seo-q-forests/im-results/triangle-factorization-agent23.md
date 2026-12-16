# Positive q-Abel-offset factorization, mixed translation cone, and both q-edge bands

Agent 23, 2026-12-01. Partial all-order theorems towards Sokal Conj. 6.5(a), DOI 10.1007/s00605-022-01687-0. Work coefficientwise in the named polynomial variables; q is the original unshifted indeterminate, not 1+r. The arbitrary mixed conjecture remains open. Independent review and external priority pending.

## 1. General affine q-node theorem

Let d_0=z, d_(n+1)=q d_n+b, so d_n=q^n z+b[n]_q. Write
    A_(n,k) = {n choose k}_q d_n^(n-k)  (n>=k>=0),
and A_(n,k)=0 for k>n. Then A is coefficientwise totally nonnegative jointly in q,z,b.

Here is a short direct factorization generalizing the polynomial L*T network in Gilmore, Electron. J. Combin. 28(3) (2021), P3.54, Proposition 5.1, DOI 10.37236/10465 (which is the z=b case). It avoids the rational Neville elimination and repeated commutations in the original proof.

For i>=0 define the infinite lower triangular stage A^(i) to be identity on the first i indices, with remaining block (relative indices r,l>=0)
    A^(i)_(i+r,i+l) = q^(i(r-l)) {r choose l}_q d_(i+r)^(r-l) (r>=l).
Let L_i be unit lower bidiagonal on this block with edge (i+l+1,i+l) alpha_l=q^(i+l+1) d_i, and T_i be the inverse of the unit lower bidiagonal whose subdiagonal is -beta_l=-q^i b[l+1]_q. Both extend by identity on the first i indices. L_i is coefficientwise TN. T_i has entries prod_(h=l)^(r-1) beta_h for r>=l, and is TN since on each finite prefix it is the product of the elementary unit lower bidiagonals I+beta_l E_(i+l+1,i+l) in decreasing l order.

Claim A^(i) = A^(i+1) L_i T_i. All identities below are finite on a leading prefix. For r>l, right multiplication of A^(i) by T_i^(-1) subtracts beta_l times entry in column l+1. The Gaussian identity [l+1]{r choose l+1}=[r-l]{r choose l} and affine recursion d_(i+r)=q^(r-l)d_(i+l)+b[r-l] yield
    (A^(i) T_i^(-1))_(i+r,i+l)
     = q^((i+1)(r-l)) {r choose l}_q d_(i+l) d_(i+r)^(r-l-1).
On the other hand, A^(i+1)L_i at the same entry equals
    q^((i+1)(r-l)) d_(i+r)^(r-l-1)
     * ({r-1 choose l-1}_q d_(i+r) + q^l {r-1 choose l}_q d_i).
For l=0 the first Gaussian binomial is defined as zero. For 0<l<r,
    d_(i+r)-d_(i+l)=q^l[r-l] ((q-1)d_i+b),
    d_(i+l)-d_i=[l] ((q-1)d_i+b).
The Gaussian identity [r-l]{r-1 choose l-1}=[l]{r-1 choose l} and Pascal identity {r choose l}={r-1 choose l-1}+q^l{r-1 choose l} now prove that the bracket is d_(i+l){r choose l}. This uses polynomial equalities only, no cancellation of positive polynomials in inequalities. At l=0 it holds immediately; on the diagonal both products are 1 and above diagonal both zero. Thus the claim holds for every i. On a prefix 0,...,N, A^(N)=I, so A^(0)=L_(N-1)T_(N-1)...L_0 T_0. Cauchy-Binet completes the proof at every order, including all zero/degenerate specializations.

## 2. Equal-shape q-Abel with independent offset, and a mixed cone

Define
    B_(n,k)={n choose k}_q (z+b q[n]_q)^(n-k).
Its entry degree bound in q is n^2-k^2. The Gaussian reciprocity identity gives q^(n^2-k^2) B_(n,k)(1/q)=A_(n,k)(q). In a square minor the total bound D=sum row index^2 - sum col index^2 is independent of permutation. If the minor has any nonzero term then sorted rows n_i>=k_i, so D>=0; otherwise it is zero. Consequently reversal q^D det B(1/q)=det A transfers every coefficient without changing its sign. Thus B is coefficientwise TN jointly in q,z,b.

Now drop the isolated zeroth row/column of Sokal's triangle and use n=N-1,k=K-1 (original row N and original column K, both >=1). On a=b, after dividing the K-th column by q^binom(K,2), the q-binomial theorem gives
    P_(N,K)(y,b,b,q) / q^binom(K,2)
      = {N-1 choose K-1}_q (y+b[N]_q)^(N-K).
This is B with z=y+b. The theorem thus includes **a=b with arbitrary independent y**, extending the classical Gilmore y=0 case (no priority claim for the latter).

More generally substitute
    a=b+(q-1)c, y=z+c-b
with independent nonnegative polynomial variables b,c,z,q. Then each original factor is exactly q^i(x+c)+z+b q[N-1]_q. The triangle is the equal-shape B-family (with row polynomial x prod_i(q^i x+z+b q[N-1])) multiplied on the right by the shifted Pascal translation matrix
    H_(L,K)=binom(L-1,K-1)c^(L-K), 1<=K<=L,
with isolated zero-index 1. This follows by translating x to x+c in the product after removing the initial x. H is coefficientwise TN by the standard Pascal lattice network, and column factors q^binom(K,2) preserve TN. **The entire original triangle after this substitution is coefficientwise TN jointly in b,c,z,q.** In particular for fixed real q>1 and nonnegative original parameters, the numerical triangle is TN whenever b<=a<=q b+(q-1)y. For y=0 this includes every b<=a<=q b, with genuine unequal parameters. This is a joint polynomial theorem in transformed variables, not the unrestricted independent a,b,y,q claim. The analogous numerical cone for 0<=q<1 is q b-(1-q)y<=a<=b, provided original parameters are nonnegative. At q=1 it reduces to the equal-shape family. Neither negative translation nor a negative d_0 can be inferred from this factorization.

## 3. Both original q-edge bands for arbitrary mixed parameters

Set A_(N,K)=q^(-binom(K,2))P_(N,K)(y,a,b,q) for N,K>=1. All entries are polynomials because every choice of K-1 x-factors has q-degree at least 1+...+(K-1). For a finite minor with sorted positive row indices N_i, positive column indices K_i, put
    m=min N_i, D=sum_i (N_i-1)^2 - sum_i (K_i-1)^2.
If some sorted N_i<K_i the determinant is zero. Otherwise the normalized determinant has degree <=D in q (each non-x factor degree <=N-1, and the maximum sum of K-1 distinct x-exponents is (K-1)(2N-K)/2).

**Low band:** coefficients of q^h for 0<=h<m are nonnegative jointly in y,a,b. Proof: replace each factor constant y+[i]_q a+q^i[N-i]_q b by y+[i]_q a+b q^i/(1-q), a formal power series with nonnegative coefficients. For every fixed i this replacement is independent of N, so the resulting coefficient triangle is a nested product path matrix, coefficientwise TN even over formal series: source (-N+1,0) to sink (0,K-1) uses the first N-1 factors, horizontal edge constant and diagonal edge q^i; crossed paths must meet. Every column is still divisible by q^binom(K,2), and after stripping that monomial the nested triangle remains TN. The difference between the finite original and infinite constant is b q^N/(1-q), and telescoping the product difference shows that after taking [x^K] and stripping the column monomial, every entry difference lies in q^N R[[q]], R=Z[y,a,b]. Indeed a differing factor is a constant and all the K-1 x-factor exponents still have sum at least binom(K,2). Determinant expansion then shows equality of the original and the nested determinant modulo q^m. This proves the claimed all-order, arbitrary-gap band.

**High band:** coefficients of q^h for D-m+2<=h<=D are nonnegative jointly in y,a,b (empty range if m=1); when y=0 the range enlarges to D-m+1<=h<=D. For the proof reverse i to N-i and divide the original factors by q^(N-1). Exact polynomial reciprocity is
    q^((N-1)^2-(K-1)^2) A_(N,K)(y,a,b,1/q)
       = A_(N,K)(y q^(N-1),b,a,q).
Thus the reversed determinant at bound D is the determinant of the swapped-parameter normalized triangle with its y variable specialized rowwise to y q^(N-1). Modulo q^(m-1) all y contributions disappear; the low-band theorem on the y=0 swapped family gives nonnegative coefficients in this range. If y=0 initially the low band works modulo q^m. This proves both edge bands. These widths depend on the smallest row index, not the determinant order. All statements apply to arbitrary finite minors; if an original minor contains index zero, either it is zero or its isolated 1 can be deleted. Column factors only shift the corresponding degree bands. The remaining middle q-coefficients are not controlled.

## 4. Exact supplementary tests and limitations

[Python regression](../sims/triangle-factorization-agent23.py) verifies the seven full matrix stage identities of an 8-by-8 symbolic prefix, 36 entries of the mixed translation identity, and 714 arbitrary minors of order <=3 in a 7-by-7 joint-polynomial prefix for both edge bands. All passed.

[Exact integer-packing scan](../sims/triangle-scan-agent23.cpp) checks the initial minors with consecutive rows i-k+1,...,i and columns 1,...,k, in the normalized original triangle. It packs q-coefficients in base B=2^bits, where B/2 exceeds the product of all row sums at q=1 and x=1; this bounds the absolute value of every coefficient of each determinant by its permanent majorant. Fraction-free consecutive-row Neville steps compute those minors exactly by the determinantal condensation identity, with exact division checked. In the first negative balanced digit, the ordinary base-B digit has its high bit set, since all earlier digits are nonnegative and carry no borrow; checking all degree-bounded digits detects any negative coefficient. These five distinct positive/zero integer shape specializations at original maximum row N=22 all passed 253 initial minors each: (y,a,b)=(1,1,1),(1,1,20),(1,20,1),(20,1,1),(0,1,1), total 1265. This is not a joint multivariate coefficient scan, not all arbitrary minors, and not a proof of coefficientwise TP beyond the families and bands above. Source author had checked joint coefficients in full prefixes through 12 (14 at y=0); our test only extends this restricted initial-minor/specialized-shape evidence.

The direct L*T recursion is new work here, but the z=b specialization is Gilmore's established theorem, and the q-Abel numerical bidiagonal factorization is also known (Khiar et al., J. Sci. Comput. 101:56, 2024, DOI 10.1007/s10915-024-02699-8). The literature search located these results, not the independent offset or mixed substitution theorem. Gilmore's Section 5 text was inspected; web PDF screenshot retrieval returned a cache miss. External priority and independent review remain pending. No new original-problem count. The unrestricted 6.5(a) and higher-order mixed coefficientwise 6.5(b) remain open.
