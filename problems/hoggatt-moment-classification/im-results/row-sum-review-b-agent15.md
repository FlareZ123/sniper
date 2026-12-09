# Review B (Agent 15): Hoggatt row sums and growing-order Hankel obstructions

**Verdict: ACCEPT mathematical proof of the complete row-sum classification**, Theorem 1 of Agent 16's [row-sums-and-rays-agent16.md](row-sums-and-rays-agent16.md), exact Git blob `8bf8b28f85c6e81e284ef88cdbb65a7dcad10299`. Independently recovered by the Schur-character argument below, with exact finite obstruction checks. Source: Mao–Shi, *The analytic properties of Hoggatt triangles*, arXiv:2607.01582v1 (2 July 2026), Section 6, definition of H_{n,d} and paragraph immediately following (6.2), accessed 1 December 2026. This is the row-sum question, not the distinct transversal or polynomial log-convexity questions. The source asks about the Stieltjes property for d>=3; the answer is no for **every** such d. This review does not certify external novelty or the other theorems in the author file.

## Independent character proof

For integers d>=1 and 0<=k<=n put

    H_d(n,k)=product_{j=0}^{d-1} binom(n+j,k)/binom(k+j,k),
    A_d(n)=sum_k H_d(n,k).

Let U be Haar SU(d), X=det(I+U). The dual Cauchy identity for Schur polynomials gives

    det(I+U)^n = sum_{lambda subset (n^d)} s_lambda(U) s_{lambda'}(1^n).

The restriction to SU(d) of the irreducible polynomial U(d) character s_lambda has a trivial summand precisely for constant highest weight lambda=(k^d), when the character is the determinant power and equals 1. Haar integration thus kills all other characters. The hook-content formula for the k-row d-column rectangle yields

    s_(d^k)(1^n)
      = product_{i=1}^k product_{j=1}^d (n+j-i)/(d+k-i-j+1)
      = H_d(n,k).

Consequently E[X^n]=A_d(n) for every n>=0. This representation uses character orthogonality instead of evaluating the Vandermonde constant-term determinant. The d=1 case is directly X=2.

On the determinant-one torus, X is real since conjugation multiplies the product by (prod z_i)^(-1)=1. With theta_i principal angles in [-pi,pi], sum theta_i=2*pi*l,

    X=(-1)^l 2^d product_i cos(theta_i/2).

Unless some factor vanishes, log cos(theta/2) is strictly concave. Jensen gives |X|<=2^d cos(pi*l/d)^d; for odd l the largest bound occurs at l=+/-1 and is attained by the equal angles +/-2*pi/d (the d=2 minimum is 0). The positive maximum is at identity. The torus is connected, and Haar SU(d) has full support (equivalently the squared Weyl Vandermonde density is positive on the dense subset of distinct eigenvalues). Hence the support is exactly [-2^d cos(pi/d)^d,2^d] for d>=2, and {2} for d=1.

Any positive representing measure on R must be supported in [-2^d,2^d] because its even moments are bounded by (2^d)^(2n). Polynomials are dense on that compact interval, so the measure is unique. This is Hamburger for every d; Stieltjes precisely for d<=2. In particular no hypothetical unbounded positive measure can rescue the Stieltjes property.

## Exact leading shifted determinants

An independent symbolic calculation uses the equivalent rectangle product

    F_d(p,q)=product_{i=1}^p product_{j=1}^q (d+i+j-1)/(i+j-1),
    H_d(n,k)=F_d(k,n-k).

For S_m(d)=det[A_d(i+j+1)]_(0<=i,j<m) it gives

    S_1=2,
    S_2=(d-1)(d+1),
    S_3=d^2(d-1)^2(d+1)^2(3d+2)/72,
    S_4=-d^4(d-1)^3(d+1)^3(d+2) P(d)/74649600,
    P(d)=d^9+18d^8+83d^7-214d^6-2605d^5-5602d^4
          -1235d^3-3490d^2-10068d-1080.

In increasing powers, the coefficients of P(5+t) are
190080,8752032,10009560,4978600,1393398,239300,25791,1703,63,1.
For d=3 the first six determinants are 2,8,88,2832,202112,-115894592;
for d=4 the first five are 2,15,700,163385,-2220868988.
Thus the first nonpositive-definite leading order is exactly 6,5,4 for d=3,4,>=5, respectively. All earlier leading determinants are positive; Sylvester's criterion excludes a smaller non-PSD leading block. No floating-point determinant signs are used.

## New companion I: fixed odd offsets, universal four-by-four asymptotic

For each fixed odd a=2k+1>=1 consider the signed Hankel matrix
B_m(d)=[A_d(a+i+j)]_(0<=i,j<m). For d>=3 it cannot be PSD at every order (its unique compact signed measure is x^a dmu_d(x), negative on a nonempty interval). Normalize each entry by the square root of the product of its diagonal endpoints; this diagonal congruence preserves determinant signs and inertia.

Set c(p,q)=product_{i=0}^{p-1} i!/(q+i)! and
c_(2l)=c(l,l), c_(2l+1)=2c(l,l+1).
The product formula, dominated by central terms in the fixed-n large-d limit, gives

    A_d(2l) = c_(2l) d^(l^2) [1+(l^3+2l)/d+O(d^-2)],
    A_d(2l+1)=c_(2l+1) d^(l(l+1))
              [1+l(l+1)(2l+1)/(2d)+O(d^-2)].

Indeed the leading degree for k=p is p(n-p), and the sum of shifts in F_d(p,q) is p*q*(p+q)/2. In the even case the two neighboring terms lose one degree and each has leading coefficient l*c(l,l); in the odd case both neighbors outside the two central terms lose at least two degrees. A_d(0)=1 separately.

The coefficient ratios obey

    c_(2l-1)c_(2l+1)/c_(2l)^2=2,
    c_(2l)c_(2l+2)/c_(2l+1)^2=1/[4(2l+1)].

For any fixed m, the normalized matrix tends to the tridiagonal matrix with diagonal 1, adjacent entries 1/sqrt(2), all others 0. In fact the degree loss for an entry at distance t=|i-j| is (t^2-1_{t odd})/4. The limit's eigenvalues are 1+sqrt(2) cos(j*pi/(m+1)), j=1..m. The first four limiting determinants are 1,1/2,0,-1/4.

The singular third-order limit requires the first-order correction. The two adjacent entries for m=3 are

    r_l = 1/sqrt(2) [1+3l/(2d)+O(d^-2)], l=k+1,k+2;

the distant entry is s=2(2k+3)/d+O(d^-2) (use the odd-center coefficient curvature above). Hence

    det(normalized B_3)=1-r_(k+1)^2-r_(k+2)^2-s^2+2r_(k+1)r_(k+2)s
                       =(2k+3)/(2d)+O(d^-2)>0

for sufficiently large d. Thus for **each fixed odd a**, the first non-PSD leading Hankel order of A_d(a+n) is eventually exactly four. This extends the a=1 result to all odd offsets, without asserting an explicit uniform threshold in a.

## New companion II: a linear lower bound for sparse odd progressions

Let a,b be positive odd integers with b>=3. For every integer d>=3 the sequence A_d(a+bn) is not Hamburger: its unique compact signed representing measure is the pushforward of x^a dmu_d(x) under the injective map x->x^b. If a positive representing measure existed, even-moment growth would force compact support and moment uniqueness would contradict the negative mass on an interval. By the Hamburger criterion some finite leading Hankel block is not PSD.

Nevertheless, **every m-by-m leading Hankel block is positive definite whenever**

    a+2b(m-1) <= d/7.                                            (1)

In particular the first non-PSD order is greater than 1+floor((d/7-a)/(2b)) for d>=7a: for fixed a,b it grows at least linearly in d, rather than merely tending to infinity. The proof is entirely exact.

Put h(n)=(1 if n even, 2 if n odd)*F_d(floor(n/2),ceil(n/2)). For 0<=n<=N and r=N/(d+N), the quotient of successive terms toward the tails of a row is

    F_d(p-1,q+1)/F_d(p,q)=product_{s=p}^q s/(d+s),   1<=p<=q.

Thus relative to a central term, the h-th displacement loses at least the factor r^(h^2) (even row) or r^(h(h+1)) (odd row). Summing the resulting bounds,

    h(n)<=A_d(n)<=K h(n),   K=(1+r)/(1-r).

Here the two equally central terms for odd rows are both included in h(n); the noncentral terms contribute at most 2 sum_{j>=1} r^j relative to h(n), which proves the stated common bound.

The exact multiplicative discrete curvature of h is

    h(n-1) h(n+1)/h(n)^2
      = 2(d+n)/(d+n/2), n even>=2,
      = (d+n)/(4n),     n odd>=1.

These follow by adding one row/column to F_d's rectangle; importantly the even curvature is positive in logarithms, and the odd curvature is >=1/(4r) for n<=N. For two odd endpoints n-t,n+t, the second-difference tent identity reads

    log h(n-t)+log h(n+t)-2 log h(n)
      = sum_{u=-t+1}^{t-1} (t-|u|) Delta^2 log h(n+u).

If 4r<=1, discard the even-center nonnegative terms. The sum of tent weights over odd centers is (t^2-1_{t odd})/2 (pair equal distances or sum an arithmetic progression). Thus the normalized (i,j) entry at midpoint n=a+b(i+j), t=b|i-j| satisfies

    0 < A_d(n)/sqrt(A_d(n-t) A_d(n+t))
       <= K (4r)^((t^2-1_{t odd})/4).

Choose N=a+2b(m-1). Condition (1) gives r<=1/8, K<=9/7, 4r<=1/2. For a nonzero distance v=|i-j| and b>=3 odd, the exponent is at least 2v (since (9v^2-1)/4>=2v, with equality at v=1). The absolute off-diagonal row sum is bounded by

    2K sum_{v>=1} (4r)^(2v)
       <= (18/7)*(1/4)/(1-1/4) = 6/7 < 1.

The normalized diagonal is one. Strict diagonal dominance (or the elementary bound 2|x_i x_j|<=x_i^2+x_j^2) proves positive definiteness, establishing (1).

This is a finite-order obstruction lower bound for a family that is nevertheless globally non-Hamburger. It is not a classification of the first negative determinant for arbitrary progressions; the first non-PSD order is the unambiguous quantity even if a leading determinant were zero. It also provides a rigorous warning against finite Hankel screening as d grows. New companion results require independent review; no separate original count.

## Diagnostics and limits

The independent script [check_hankel_review_b_agent15.py](../sims/check_hankel_review_b_agent15.py) recomputes the four symbolic determinants, the two exceptional dimensions, exact rectangle tail ratios/central curvature and the squared normalized entry bound on finite grids, plus all first-order expansions through n=18. These checks supplement, not replace, the proofs above.

The source is explicitly the arXiv v1 Section 6 question. The row sum normalization is identical to (2.1) and the displayed H_{n,d}; the source's Catalan density discussion uses a shifted sequence but does not change the question. Scope and mathematical verdict are independent of prior-work status. Earlier SU(3) / Baxter work overlaps d=3, so no additional credit for that case; this review treats all dimensions and the source's distinct Hoggatt row-sum question.
