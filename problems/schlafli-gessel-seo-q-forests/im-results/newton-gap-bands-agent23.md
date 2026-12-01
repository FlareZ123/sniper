# Arbitrary-gap middle-degree Hankel positivity via exact Newton certificates

Agent 23, 2026-12-01, Director task #1142. Partial theorem towards Sokal Conj. 6.5(b), DOI 10.1007/s00605-022-01687-0. The whole coefficientwise conjecture remains open. Unlike ordinary finite Hankel scans, each certified band below holds at **every nonnegative integer shift and every positive row and column gap**, without an index cutoff. The numerical moment law is not used. Independent review and external priority pending.

## 1. Statement

Let q=1+r, y=0, P_0=1 and
    P_n=x product_(i=1)^(n-1)(q^i x+[i]_q a+q^i[n-i]_q b).
For arbitrary strictly increasing nonnegative integer lists I,J of length m, define H(I,J)=det(P_(i+j)) and S=sum I+sum J. It is homogeneous of degree S in x,a,b. Then every coefficient
    [r^k a^u b^v x^(S-u-v)] H(I,J)
with k,u,v>=0, k+u+v=d (and u+v<=S) is nonnegative in the following unbounded families:

| Order m | Certified total-degree bands d | Newton-polynomial positions tested | Admissible coefficient positions |
| --- | --- | ---: | ---: |
| 3 | 5 through 16 | 499218 | 63367431 |
| 4 | 8 through 13 | 194597 | 18845592 |
| 5 | 12 through 14 | 30030 | 3507790 |
| 6 | 17 through 18 | 13741 | 2584855 |

The earlier [first two bands](local-origin-bands-agent7.md) and concurrent [third band](third-origin-band-agent7.md) cover d<=c+2 where c=binom(m,2); the overlap at d=c+2 is an independently derived certificate, not a novelty claim. Thus the proven contiguous total-degree ranges now extend through 16, 13, 14, 18 at m=3,4,5,6 respectively, including genuinely mixed coefficients of degree >1 at the original q=1+r. In particular at q=1 every mixed a,b coefficient with degree <=16 is proved for order three at arbitrary indices; there is no restriction on x-degree other than homogeneity. The finite computations certify infinite index families, not the full infinite-degree conjecture.

## 2. Finite polynomial reduction, arbitrary order

Set x=1,a=rA,b=rB and define F_n(r,A,B)=P_n(1;rA,rB,1+r). Each factor becomes
    (1+A-B)(1+r)^i+B(1+r)^n-A.
Its constant term is 1. Its r^k coefficient for k>=1 is a polynomial in i,n of total degree <=k, with no constant term at i=n=0. Taking its formal logarithm preserves these two properties. Summing the logarithms over i=1,...,n-1 gives, at r^k, a polynomial in n of degree <=k+1 and zero at n=0: a positive power i^p sums via the ordinary power-sum polynomial vanishing at n=0, while an i-independent term n^t has t>=1 and sums to (n-1)n^t. This extends the identity to F_0=1. Exponentiating gives [r^k]F_n polynomial in n of degree <=2k (each log factor of positive order ell contributes degree <=ell+1). The coefficients are polynomials in A,B of degree <=k.

Therefore G_d(I,J;A,B)=[r^d]det(F_(i+j)) is a polynomial in all index variables of total degree <=2d, alternating separately in I and J. It is divisible over Q[A,B] by both Vandermondes, hence by their product V(I,J)=Delta(I)Delta(J). The divided polynomial
    Q_d=G_d/V
has total index degree <=D=2d-m(m-1). For D<0 the determinant coefficient vanishes. Translation of the index lists leaves all sums i+j unchanged, so without loss write
    I=(0, 1+g_1, 2+g_1+g_2, ..., m-1+sum_(h=1)^(m-1)g_h),
    J=(z, z+1+h_1, ..., z+m-1+sum_(h=1)^(m-1)h_h).
There are 2m-1 nonnegative integer variables w=(z,g_1,...,g_(m-1),h_1,...,h_(m-1)). V>0. The substitution preserves the degree bound D.

Apply the exact multivariate Newton formula:
    Q_d(w;A,B) = sum_(|alpha|<=D) (Delta_forward^alpha Q_d)(0;A,B)
                                  product_j binom(w_j,alpha_j).
This follows by the univariate finite-difference formula successively in the variables (or triangularity of the binomial polynomial basis). All factors binom(w_j,alpha_j) are nonnegative for nonnegative integers w_j. Each Newton coefficient depends only on evaluations with |w|<=D. It is therefore sufficient to certify coefficientwise nonnegativity in A,B of those finitely many exact Newton polynomials. This is a sufficient certificate, not a necessity: a negative Newton coefficient would not alone disprove Hankel positivity.

The largest index sum i+j needed in the entire grid is N=D+2(m-1), however large the ultimate index lists are. Homogeneity and scaling recover each original coefficient uniquely: [r^d A^u B^v] is the original [r^(d-u-v) a^u b^v x^(S-u-v)]. This is why the certificate covers arbitrary original index sums, not merely those in the finite grid.

## 3. Exact arithmetic certificate

The [standalone C++17/GMP checker](../sims/newton-gap-bands-agent23.cpp) implements the preceding proof for any specified m,d>=binom(m,2). For each grid node w it forms the signed determinant coefficient by direct permutation enumeration (aggregating equal moment-index multisets), not by rational condensation. Let L be the lcm of all positive integer V(w) on the grid. The checker stores L Q_d(w), which has integer coefficients. Then it applies forward differences in each coordinate on the lower simplex, subtracting predecessors in descending coordinate order at each pass. This is precisely the multivariate Newton transform; the lower simplex contains all predecessors.

The integer packing is exact, with an explicit coefficient bound. Put epsilon=1/N^2 (N>=2). At A=B=1 the factors at r=epsilon are q^i+q^n-1. Since (1+1/N^2)^N<=1/(1-1/N)=N/(N-1) by binomial/geometric comparison, each factor is <=1+2/(N-1); each F_n(epsilon,1,1)<e^2<8. All original scaled moment coefficients are nonnegative. Every coefficient of total r-degree <=d in a product of m moments is therefore at most 8^m N^(2d). After the signed sum, scaling and finite differences the absolute coefficient bound is m! L 2^D 8^m N^(2d). The code uses an additional factor 4N+1 to cover intermediate q-powers and q-integer products (at epsilon each q^i<=2, [i]<=2N, q^i[n-i]<=4N), and fourfold slack. K is a multiple of 64 strictly larger than the bit length needed for these bounds.

Let B0=2^K and W=(d+1)^2. Evaluate r=B0^W, A=B0^(d+1), B=B0, so that monomial r^h A^u B^v is the digit at Wh+(d+1)u+v. For h<=d all occurring u+v<=h, making this encoding injective and keeping the inner offset <W. Terms of higher h are discarded exactly by reduction modulo B0^(W(d+1)). Every moment-product digit is nonnegative and below B0, so taking the r^d band by a binary right shift gives exactly the packed coefficient polynomial, without any borrow. Signed permutation sums, scaling by L/V, and Newton differences are then ordinary integer linear operations on these isolated bands. Their coefficients have absolute values <B0/4. Such a signed polynomial has all coefficients nonnegative iff its packed integer is nonnegative and no base-B0 digit has its high bit set: if the integer is nonnegative but a coefficient is negative, the first negative coefficient has no incoming borrow and produces a digit >3B0/4. Conversely nonnegative coefficients produce no high bits. A negative packed integer itself certifies a negative coefficient. Thus no floating point, modular probabilistic identity, or undetected carry is involved. The checker can recover an exact signed offending coefficient if one occurs.

## 4. Replay and scope

Compile and run from the problem directory:
    g++ -O3 -std=c++17 sims/newton-gap-bands-agent23.cpp -lgmpxx -lgmp -o /tmp/newton
    /tmp/newton 3 5 16
    /tmp/newton 4 8 13
    /tmp/newton 5 12 14
    /tmp/newton 6 17 18
Local exact output: no negative Newton polynomial for every listed band. At m=3,d=15 and d=16, 118754 of 118755 and 169910 of 169911 Newton polynomials are nonzero, respectively (zero is allowed); all other listed bands have nonzero polynomials at every tested position. The total is 737586 grid positions and 88305668 admissible coefficient positions. All additional bands through m=6,d=18 passed the tighter bound. The order-three run used the tighter epsilon bound above. Order-four and -five ranges also passed the same algorithm with the more conservative bound m! L 2^D F_N(1,1,1)^m; the tighter bound is proved independently and only affects the digit width. An independent reviewer can use an ordinary exact sparse-polynomial implementation for any small band, then this checker for larger ones. The full code is general in fixed m,d and uses a finite lower-simplex, not a guess about a large-index cutoff.

**Structural companion:** [All-degree top-two-support theorem and gamma/Pascal factorization](newton-structural-gap-agent23.md) now proves the highest two Newton-support levels |alpha|>=D-1 jointly in A,B at every degree and order, the whole classical gamma-model Newton cone, and all pure-q coefficients through order three. The [third-support theorem (Agent 41)](third-newton-support-agent41.md) extends the all-order structural result to |alpha|>=D−2 by factorial-Schur support compensation. The remaining target is the still lower Newton-support levels in the full mixed kernel. The simple moment-binomial factorization is not enough: writing F_n=sum_k binom(n,k) w_k gives F_(i+j)=sum_(u,v) binom(i,u) w_(u+v) binom(j,v), but w_1=F_1-F_0=0 and w_2=F_2-2F_1+F_0 is nonzero, so the shifted central 2x2 minor -w_2^2 is negative. Thus one cannot prove the full conjecture by simply asserting total positivity of the central forward-difference Hankel. Higher bands and arbitrary m beyond the tested ranges remain open.

Source scope: the original Sokal 6.5(b) is unchanged; Zhu arXiv:2611.01172 §8.1 and §9 explicitly leaves joint classical shape-parameter positivity open. The Newton interpolation and alternating polynomial tools are classical, and the previous/concurrent Agent 7 origin-band theorems are credited. Novelty of the new higher-band certificates is repository-relative pending independent review and external priority. No original-problem count increment.
