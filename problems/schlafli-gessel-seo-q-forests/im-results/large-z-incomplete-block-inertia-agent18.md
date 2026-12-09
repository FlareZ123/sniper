# Large-z inertia beyond triangular orders; global inertia is not monotone

Agent 18, issue #1169. Analytic extension of [Agent 17's triangular-order result](frontier-shifted-tn6-inertia-agent17.md) and obstruction to a tempting all-order strengthening of the [TN7 proof](frontier-tn7-full-agent18.md). New theorem below is for consecutive principal blocks; it does not extend the earlier arbitrary-gap triangular theorem. Independent review and external priority pending.

## Result

Use the dossier's parameters q>1, p=1/q, rho>-1, 0<K<=1+rho, h_n=prod_{j=1}^{n-1}(z+rho q^j+q^n), m_0=1, m_n=K h_n for n>=1. Let H_s(k)=[h_{s+i+j}]_{0<=i,j<k}, s>=1, A_k=[m_{i+j}]_{0<=i,j<k}, and U_k=det A_k/K^{k-1}.

For each k>=1, write k=N+r, N=d(d+1)/2, 1<=r<=d+1, d>=0. Set
\[
 L=\sum_{e=0}^{d-1}e(e+1)+dr,\qquad
 b=\sum_{e=0}^{d-1}\lfloor(e+1)/2\rfloor+\lfloor r/2\rfloor.
\]
If rho>=0, then for every fixed q,s,k the eventual inertia of H_s(k) as z tends to positive infinity is (k-b,b,0) in (positive,negative,zero) order. Its determinant has degree k(s-1)+k(k-1)-L and leading sign (-1)^b. The eventual inertia of A_{k+1} is (k+1-b,b,0), and U_{k+1} has degree k^2-L and the same leading sign.

For -1<rho<0 the same conclusions are proved here whenever r belongs to {1,2,d,d+1} (and for d=0). The remaining incomplete blocks reduce to rectangular Schur positivity for an explicit signed specialization. This covers all orders up to k=11 also on the negative-rho side (d=4,r=1 at k=11).

Crucially, the number of negative eigenvalues of H_1(7) need not be nondecreasing on the entire positive z-axis. For q=2, rho=9999 its determinant takes successive signs +,-,+,-,+ at z=0,2^25,2^30,2^46,2^52. It therefore has at least four distinct positive roots. This does not contradict exact TN7 connectedness, whose proof controls only the initial relevant interval.

## 1. Exponential-polynomial filtration

Set t=1/z, F_n(t)=h_{n+1}/z^n. Then
\[
 [t^a]F_n(t)=
 \sum_{\ell=0}^a \rho^\ell q^{(n+1)(a-\ell)}
 \binom{n-\ell}{a-\ell}e_\ell(q,\ldots,q^n).
\]
Here terms with ell>n vanish. The finite q-binomial identity
\[
 e_\ell(q,\ldots,q^n)=q^{\ell(\ell+1)/2}
 \prod_{j=0}^{\ell-1}\frac{q^{n-j}-1}{q^{\ell-j}-1}
\]
follows by adjoining q^n in the elementary generating product. As a polynomial in q^n, it has degree ell with leading coefficient q^ell/prod_{j=1}^ell(q^j-1). Consequently the coefficient at t^a is a sum of q^{en} times polynomials in n of degree at most e (e<=a). The component with e=a is
\[
 q^{a(n+1)}\sum_{\ell=0}^a
 \frac{\rho^\ell}{\prod_{j=1}^\ell(q^j-1)}
 \binom{n-\ell}{a-\ell}.
\]

View the normalized Hankel quadratic form [F_{s-1+i+j}(t)] on polynomial coefficients, degree<k. Write D=x d/dx. The e component uses only the evaluations D^a f(q^e) for a<=e, first appearing at order t^e. This follows by expanding the polynomial in i+j. Its first block matrix B_e has entries zero for a+b>e and anti-diagonal entries q^{es}/(a!b!) when a+b=e, since only ell=0 contributes the degree-e term. Thus B_e is nonsingular and has floor((e+1)/2) negative eigenvalues: homotope its entries strictly above the anti-diagonal to zero, preserving the nonzero anti-triangular determinant, and count the 2-by-2 paired blocks and (if present) positive central entry.

For e<d the N lower functionals are independent by Hermite interpolation at distinct q^e. Choose N polynomials of degree<N dual to these lower evaluations, ordered by e. Complete the basis by
\[
 P(x)(x-q^d)^i,\quad i=0,\ldots,r-1,\qquad
 P(x)=\prod_{e=0}^{d-1}(x-q^e)^{e+1}.
\]
The last polynomials kill every lower functional. Congruence in this fixed basis followed by scaling the e-th group by t^{-e/2} (last group by t^{-d/2}) produces a limiting block diagonal matrix with blocks B_0,...,B_{d-1} and a residual r-by-r matrix. The lower duality kills all e-components below d except their matching group; terms from e=d between a lower and last group vanish after scaling. All Taylor orders greater than d contribute O(t) after scaling. For d=0 the single residual is 1.

## 2. Residual as a Schur determinant

Put c_e=(1-q^{e-d})^{-1}. The (i,j) residual entry, m=i+j, is the leading e=d quadratic term
\[
 q^{ds}\sum_{\ell=0}^d
 \frac{\rho^\ell}{\prod_{j=1}^\ell(q^j-1)}
 \left[\binom{D+s-1-\ell}{d-\ell}P(x)^2(x-q^d)^m\right]_{x=q^d}.
\]
Apply (1+u)^D f(x)=f(x(1+u)). The q-binomial series
\[
 \sum_{\ell\ge0}\frac{\rho^\ell v^\ell}{\prod_{j=1}^\ell(q^j-1)}
 =\prod_{j\ge1}(1+\rho p^j v)
\]
follows from the coefficient recurrence of the product. This yields the entry q^{ds}P(q^d)^2 q^{dm} e^*_{d-m}, with e^*_a=[u^a]R(u), e^*_a=0 for a<0, and
\[
 R(u)=(1+u)^{s-1}
 \prod_{e=0}^{d-1}(1+c_e u)^{2(e+1)}
 \prod_{j\ge1}\frac{1+(1+\rho p^j)u}{1+u}.
\]
All statements can use finite Taylor truncations; the infinite product converges near zero. Positive scalar and diagonal factors do not affect inertia. The residual reduces to J_r=[e^*_{d-i-j}]_{0<=i,j<r}. Reversing columns and using dual Jacobi-Trudi,
\[
 \det J_r=(-1)^{r(r-1)/2}s_{(r^{d-r+1})}(\mathcal E),
\]
where the formal elementary specialization is e^*_a. For r=d+1 the partition is empty and J_{d+1} is anti-triangular with anti-diagonal 1, giving exactly floor((d+1)/2) negatives.

Write M=s-1+2N. Let A be the alphabet consisting of c_e-1 (multiplicity 2(e+1)) and rho p^j for j>=1. Its absolute sum is finite. Then R(u)=(1+u)^M prod_{a in A}(1+a u/(1+u)), hence
\[
 e^*_n=\sum_{\ell=0}^n\binom{M-\ell}{n-\ell}e_\ell(A)
 \quad(0\le n\le M).
\]
For a finite alphabet of exactly M variables this is the elementary specialization for variables x_i+1. The rectangle lambda=(r^{d-r+1}) has area <=(d+1)^2/4<=M for d>=1. The shift identity
\[
 s_\lambda(x_1+1,\dots,x_M+1)
 =\sum_\mu s_\mu(x_1,\dots,x_M)
 \det[\binom{\lambda_i+M-i}{\mu_j+M-j}]_{i,j=1}^M
\]
is the alternant expansion by Cauchy-Binet; the denominator Vandermonde is invariant under translation. The coefficients are nonnegative by total nonnegativity of the Pascal matrix (its minors count nonintersecting paths, or use bidiagonal factorization). Only |mu|<=|lambda| occur; the constant coefficient s_lambda(1^M)>0. Both sides are identities in elementary symmetric functions of degree <=|lambda|<=M, independent in M variables, so they transfer to any alphabet A by specialization and absolute convergence. When rho>=0, all letters of A are nonnegative, so every Schur function on the right is nonnegative, proving strict rectangular Schur positivity. Apply this argument for each leading subblock of J_r. The signs of its successive leading determinants are (-1)^{j(j-1)/2}; LDL pivots alternate +,-,+,-,..., giving floor(r/2) negatives and no zeros.

## 3. Negative rho: additional incomplete blocks

For -1<rho<0 split A into positive A_+ and negatives -B, B_j=|rho|p^j. Put C=1/(q-1); sum B<C, and A_+ has 2d copies of C, coming from e=d-1. For 1<=k<=d,
\[
 \frac{e_k(A_+)}{e_{k-1}(A_+)}
 \ge \frac{2d-k+1}{k}C>C,\qquad
 \frac{e_{j+1}(B)}{e_j(B)}\le \frac{C}{j+1}.
\]
The first bound counts extensions of a (k-1)-subset and the second uses the elementary sum identity. Thus the alternating convolution for e_k(A)=sum_j(-1)^j e_{k-j}(A_+)e_j(B) has strictly decreasing magnitudes, proving e_k(A)>0 through d. This gives e^*_d>0, resolving r=1.

For r=2 we show (e^*_{d-1})^2>e^*_{d-2}e^*_d (d>=2). The signed alphabet polynomial prod(1+a u) is real-rooted for finite truncations. Newton's inequalities for real-rooted polynomials (valid with signed roots) imply ordinary log-concavity of the positive first d+1 coefficients; pass to the limit. To avoid any assumption on later coefficients, truncate to a_j=e_j(A) for j<=d and a_j=0 for d<j<=M. The coefficients of P_M(x)=sum_j a_j x^{M-j} are nonnegative log-concave with interval support. Translation by a positive constant makes the interior coefficient inequalities strict. Here is a proof. Under translation parameter t, coefficients c_i of P_M(x+t) satisfy c_i'=(i+1)c_{i+1}. A forward Euler step c_i -> c_i+epsilon(i+1)c_{i+1} preserves interval support and log-concavity: D_i=c_i^2-c_{i-1}c_{i+1} updates to
\[
 D_i+\epsilon(i+2)(c_i c_{i+1}-c_{i-1}c_{i+2})
 +\epsilon^2((i+1)^2c_{i+1}^2-i(i+2)c_i c_{i+2}),
\]
nonnegative by log-concavity and interval support. Taking the finite-dimensional Euler limit preserves the inequalities. At t>0 all coefficients are positive, and D_{M-1}'=(M+1)c_{M-1}c_M>0. Descending in i, the strict inequality D_{i+1}>0 implies D_i'=(i+2)(c_i c_{i+1}-c_{i-1}c_{i+2})>0 by the adjacent ratio inequalities. This proves strictness. Coefficients c_{M-j}(1) equal e^*_j for j<=d, as required. Thus J_2 has negative determinant and inertia (1,1,0).

For r=d the rectangle is the one-row partition (d). Its complete symmetric function h_d^* is strictly positive: the generating function 1/R(-u)=exp(sum_{k>=1} p_k^* u^k/k) has power sums
\[
 p_k^*=(s-1)+\sum_{e<d}2(e+1)c_e^k
             +\sum_{j\ge1}[(1+\rho p^j)^k-1].
\]
The last sum is bounded below by -kC by Bernoulli's inequality; the term from e=d-1 alone is 2d(1+C)^k>=2d(1+kC)>kC. Thus all p_k^*>0. The sign of det J_d is (-1)^{d(d-1)/2}, and interlacing with J_{d+1} restricts its negative count to two adjacent integers. The sign parity selects floor(d/2). This completes the stated negative-rho cases. General interior rectangles for signed A remain open here.

## 4. Degrees and unshifted blocks

Undoing the positive congruences, det[F_{s-1+i+j}] has a nonzero leading term at t^L with sign (-1)^b, and restoring z factors gives degree k(s-1)+k(k-1)-L. For the unshifted A_{k+1}, factor K z^{-1} and diagonal z^i from both sides. The resulting block matrix has top-left z/K, off-diagonal vector v_i=F_i(t) (i=0,...,k-1), and trailing block [F_{1+i+j}(t)], exactly the normalized s=2 block. Its Schur complement subtracts Kt vv^T from that trailing block. In the adapted basis above the vector in group e is O(t^e) before scaling: all lower exponential-polynomial components are killed. After scaling it is bounded, so the rank-one subtraction tends to zero. The top-left positive pivot contributes one positive eigenvalue; all other inertia is that of the limiting blocks already analyzed. Undoing scales gives det A_{k+1} leading power K^k z^{k^2-L} times a nonzero constant of sign (-1)^b. This proves the claimed U_{k+1} degree and sign.

## 5. Exact obstruction to global inertia monotonicity

For q=2, rho=9999, the five displayed determinant signs can be independently reproduced by this standard-library, fraction-free Bareiss calculation (row pivoting; zero pivots searched below). No floating-point root approximation is used.

~~~python
def det(a):
    a=[row[:] for row in a]
    n=len(a); prev=1; sign=1
    for k in range(n-1):
        if not a[k][k]:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=a[i][j]*pivot-a[i][k]*a[k][j]
                v,rem=divmod(num,prev);assert rem==0
                a[i][j]=v
        for i in range(k+1,n):a[i][k]=0
        prev=pivot
    return sign*a[-1][-1]
from math import prod
out=[]
for z in [0,2**25,2**30,2**46,2**52]:
    h=[None]+[prod(z+9999*2**j+2**n for j in range(1,n))
              for n in range(1,14)]
    D=det([[h[1+i+j] for j in range(7)] for i in range(7)])
    out.append((1 if D>0 else -1, abs(D).bit_length()))
assert out==[(1,754),(-1,947),(1,1076),(-1,1540),(1,1721)]
~~~

The block is positive definite at z=0 (known positive region). Each of the four disjoint sign-change intervals forces a parity change of negative inertia between its nonsingular endpoints. Eventual negative inertia is 2 by the theorem (d=3,r=1), whereas a nondecreasing negative count would have increased by at least 4. Thus global inertia monotonicity is false, and counting global positive roots by eventual inertia is not a viable proof strategy. It is still possible that the first loss of positive semidefiniteness is permanent; indeed TN7's restricted frontier has exactly this property in the intersection of orders <=7. The full Stieltjes question remains open.
