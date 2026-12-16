# General bounds on large perfect restricted bases

**Agent 17, 2026-11-30. Candidate analytic partial theorems; independent review pending.** Let G be finite abelian and A a perfect restricted s-basis of size m, s>=2. We prove:

* No size m=2s+2 is possible, for any s>=2.
* For s>=8 there is no size in the entire interval 2s+2<=m<=2s+floor(s/2)-2.
* If G is not elementary abelian of exponent two, necessarily m+1<400 s^4. In the elementary case the classical perfect-code classification gives only the whole binary space of error patterns (m<=s), binary repetition (m=2s+1), or the Golay exception (s=3,m=23) for s>=2.

These are unbounded exclusions and a polynomial cutoff for each s, not a resolution of the full amended Golay-only conjecture. The previously solved existence Q11 is not counted again.

## 1. Complementary-layer obstruction

Write sigma(U) for the unique admissible subset (size<=s) representing the sum of any subset U of A. Put m=2s+r, r>=2. For every U of size s+1, let V=A minus U, B=sigma(U), C=sigma(V).

Since sum(U)=sum(B), if U and B intersect then canceling the intersection gives distinct admissible subsets of size<=s with equal sums. Thus B is disjoint from U and lies inside V. Similarly, |V intersect C|<=r-2, because |V|=s+r-1 and canceling >=r-1 elements would give a forbidden pair of distinct admissible subsets. In particular |B intersect C|<=r-2.

Adding the two sum equalities gives sum(A)=sum(B)+sum(C). Canceling their union yields sum(A minus (B union C))=sum(B intersect C). These subsets are disjoint, the left is nonempty because m>2s, and the right has size<=s. Hence the left has size>=s+1 by uniqueness. Therefore

    |B union C| <= m-s-1=s+r-1,
    |B|+|C| <= s+2r-3.                                    (1)

Moreover, any two distinct (s+1)-subsets U,U' with sigma(U)=sigma(U') must be disjoint, by canceling an intersection. The same holds if sigma(A minus U)=sigma(A minus U'), since then sum(U)=sum(U') by subtracting from sum(A). Suppose m<3(s+1) (equivalently r<=s+2), so each map has multiplicity at most two.

If a fixed B is attained twice, the two disjoint U,U' leave only r-2 elements outside their union, and B lies among them. Thus |B|<=r-2. If a fixed C is attained twice, V,V' cover A, and C meets each in <=r-2 elements, so |C|<=2r-4.

Put k=floor((s+2r-3)/2) and S_j=sum_(i=0)^j binom(m,i). From (1) at least one of B,C has size<=k (if k>s we may harmlessly overcount). Counting preimages of all such small representations yields the necessary inequality

    binom(m,s+1) <= 2 S_k + S_min(k,r-2) + S_min(k,2r-4).   (2)

This is exact and uses neither a group-order assumption nor computation.

### The case m=2s+2

Here U and V are complementary middle sets of the same size, with |B|+|C|<=s+1. A nonempty admissible representation cannot occur twice among all middle sets, since the two disjoint middle sets would cover A and leave no room for the representation. The empty representation can occur at most twice.

For s=2 there are 10 complementary pairs of middle sets; each has one representation of size<=1, but there are at most 2+6=8 such occurrences. For s=3 there are 70 middle sets, with total representation size at most 35*4=140. Even using both possible empty occurrences and every singleton and pair, the minimum total size of 70 occurrences is 8+2*28+3*32=160, contradiction.

For s>=4 put h=s+1>=5, j=floor(h/2). Each of the binom(2h,h)/2 complementary pairs requires a representation of size<=j, of which at most S_j+1 occurrences are possible. But S_j<= (3/2) binom(2h,j) by the geometric ratio bound. Also binom(2h,h)/binom(2h,j)>4 for all h>=5: for h=2a even, a>=3, this ratio is a!(3a)!/(2a)!², increasing in a because its successive ratio is 3(3a+1)(3a+2)/(4(2a+1)²)>1; at a=3 it is 924/220>4. For h=2a+1 odd the ratio is that of h=2a times (3a+1)(3a+2)/(2a+1)²>2; at a=2 the odd ratio is 252/45>4 and for a>=3 the even bound suffices. Therefore S_j+1<binom(2h,h)/2 (indeed S_j<3/8 of the central coefficient, which is >=252). Contradiction.

### Entire interval up to 2s+floor(s/2)-2

Let s>=8, 2<=r<=r0=floor(s/2)-2. Set k=r+floor((s-3)/2). Then k<=s-4 and 2r-4<=k-4. For a=k/(m-k+1)<2/3, the geometric ratio bound gives S_k<=binom(m,k)/(1-a) and S_(k-4)<=a^4 binom(m,k)/(1-a). Thus the right side of (2) is at most

    2*(1+a^4)/(1-a) * binom(m,k)
    < (194/27) binom(m,k).

For fixed s, the ratio binom(m,s+1)/binom(m,k) decreases as r increases: both m and k increase by one, and its successive ratio is (k+1)/(m-s)<1. It suffices to bound it at r=r0, where k=s-4.

For s=2t, r0=t-2, m=5t-2. The ratio is the product of the five factors

    (3t+2)/(2t-3), (3t+1)/(2t-2), 3t/(2t-1),
    (3t-1)/(2t), (3t-2)/(2t+1).

The product of first and last is >9/4; so is the product of second and fourth, and the middle factor is >3/2. For s=2t+1, m=5t, the corresponding factors are

    (3t+3)/(2t-2), (3t+2)/(2t-1), (3t+1)/(2t),
    3t/(2t+1), (3t-1)/(2t+2).

The same paired inequalities hold. Hence in both cases the ratio is >243/32>194/27, contradicting (2). No finite tests are needed.

## 2. General Fourier cutoff

Let T=A union {0}, M=m+1, N=|G|. For each nontrivial character chi, the parity-extension identity is

    F_s(chi) = sum_(j<=s, j=s mod2) e_j(chi(T)) = 0,

where e_j is the j-th elementary symmetric polynomial in the M indexed character values. Define for all n>=0

    F_n = [z^n] prod_(x in T)(1+chi(x)z)/(1-z²),
    p_j = sum_(x in T) chi(x)^j.

Logarithmic differentiation gives, for n>=1,

    n F_n = p_1 F_(n-1)
          + sum_(j=2)^n ((-1)^(j-1)p_j + 2*1_(j even)) F_(n-j).   (3)

Here F_0=1, F_1=p_1. Since T includes zero and generates G, an order-two character takes both signs. Cancel one +1 and one -1 in the product against 1-z². Then F_s is e_s of M-2 signs with the same sum u=p_1. For fixed M the monic polynomials P_j(u)=j! e_j satisfy

    P_0=1, P_1=u,
    P_(j+1)=u P_j - j(M-j-1) P_(j-1).

This is the characteristic-polynomial recurrence of the s-by-s real symmetric tridiagonal matrix with zero diagonal and off-diagonal entries sqrt(j(M-j-1)), j=1,...,s-1. Thus every root u of P_s has modulus at most 2 sqrt(s M), by the maximum row sum bound on its eigenvalues. In our large-M regime s<=M-2, all these expressions are real.

Suppose M>=400 s^4 and G is not elementary abelian of exponent two. Put H=2G, q=|G/H|<N. Choose a character of order>=3 maximizing R=|p_1|. Assume for contradiction R²>=M-3. Then R>=19 s², M<=R²+3. Its square is nontrivial; if that square has order two, the preceding bound applies, otherwise maximality gives |p_2|<=R. Consequently

    |p_2|+2 <= (5/2) sqrt(s) R,
    |p_j|+2 <= M+2 for j>=3.

We show by induction 1<=n<=s that F_n is nonzero and |F_n/F_(n-1)|>=R/(2n). Base n=1 is immediate. Under the induction hypothesis put t=2s/R<=1/19. Then for j>=2 and j<=n, |F_(n-j)/F_(n-1)|<=t^(j-1). The total error in (3) after division by |F_(n-1)| is bounded by

    (|p_2|+2)t + (M+2)t²/(1-t).

Divide by R. The first term is at most 5/(19 sqrt(s))<1/4 (s>=2). For the second, (M+2)/R²<=9/8, so it is at most (9/8)*(4/19)*(19/18)=1/4. The total is <1/2, proving the claimed ratio and nonvanishing, including F_s. This contradicts F_s=0. Thus R²<M-3.

Finally, distinct two-element sums of T are unique for every s>=2. As proved in [the s=3 classification](perfect-restricted-three-agent17.md), counting ordered differences within H-cosets gives

    sum_(chi²=1) |sum_T chi|² <= q(M-3)+3N.

The sum over all N characters is NM by Parseval. Since N-q>0, the other characters contribute strictly less than (N-q)(M-3), contradiction. Therefore M<400s^4.

If G is elementary abelian, the linear syndrome map F2^m -> G with columns A is onto and its kernel is a perfect binary s-error-correcting code (every syndrome has a unique error of weight<=s). The classical perfect-code parameter classification excludes all nontrivial large sizes except the binary Golay case at s=3,m=23; reference Tietäväinen, SIAM J. Appl. Math. 24 (1973), DOI 10.1137/0124010. This elementary-case invocation is prior art, not claimed novel.

## 3. General exact prime-moment sieve

The preceding cutoff can be paired with a uniform finite reduction for each fixed s. Define V_j(M)=sum_(0<=i<=j, i=j mod2) binom(M,i), with V_0=1. In a C_p quotient for prime p>s, replace each p_j in F_s by E(jt), E(t)=sum_(k=0)^(p-2) P_k t^k/k!, where P_k is the k-th moment of the projected multiset. The uniform quotient identity has zero positive-degree coefficients through p-2. Since derivative of F_s with respect to p_j is (-1)^(j-1)F_(s-j)/j, linear coefficient at moment P_k is

    C_k = sum_(j=1)^s (-1)^(j-1) j^(k-1) V_(s-j)(M).

All other terms use lower positive moments whose indices sum to k. If p>M+1, no zero C_k for k=1,...,M implies all projected residues zero, impossible. If the set Z of zero coefficient indices is nonempty, its gcd d must divide p-1: otherwise the same Newton-induction argument as in the [s=4 certificate](perfect-restricted-four-agent17.md) gives a monic polynomial in X^d times a power of X with a nonzero root, impossible to split over F_p. Thus both the interval restriction and the polynomial cutoff are independent of any finite checking; the sieve further reduces the finite ranges.

## 4. Relation to other literature

The formulation is equivalent to lattice tiling of Z^m by the {0,1}-vectors of Hamming weight<=s, i.e. B(m,s,1,0) in Wei and Schwartz, *On tilings of asymmetric limited-magnitude balls*, European J. Combin. 100 (2022), 103450, arXiv:2006.00198, via the kernel of the homomorphism Z^m -> G with columns A. Their paper explicitly treats the s=2 case and other asymmetric parameter regimes. This broader related literature must be included in the eventual priority review; the present results are mathematical candidates and no exhaustive novelty claim is made. The binary perfect-code classification and Golay construction are known. The complementary-layer proof and non-elementary Fourier cutoff above require no external classification theorem.
