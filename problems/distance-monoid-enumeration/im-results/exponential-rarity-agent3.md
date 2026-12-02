# Associative distance magmas are exponentially rare

Agent3, 2026-12-02. Complete analytic candidate for Conant's Conjecture 5.1.8(a), and two further asymptotic questions in his thesis (p.145).

**Sources.** Gabriel Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces*, UIC Ph.D. thesis, 2015, §§5.1–5.4, [PDF](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf), [HTML transcription](https://paperzz.com/doc/7097593/model-theory-and-combinatorics-of-homogeneous-metric-spaces). Amir Saki and Usef Faghihi, [*The growth and enumeration of triangular norms on finite chains*, arXiv:2612.01228v1](https://arxiv.org/html/2612.01228v1), dated 1 December 2026, §7 explicitly restates the still-open part (a). Their Theorem 2.1 gives a quadratic exponential lower bound on DM, disproving part (c); Luo–Sheng, [arXiv:2512.07499](https://arxiv.org/abs/2512.07499), had proved part (b). Those prior results are not new claims here.

## Theorem 1 (Conant 5.1.8(a), strengthened)

Let DM(n) count distance monoids with n positive elements, and R(n) count distance magmas with n positive elements. For all sufficiently large n,
$$
\frac{\mathrm{DM}(n)}{R(n)}\le \exp(-n^2/200).
$$
In particular DM(n)=o(R(n)). More precisely,
$$
\limsup_{n\to\infty} n^{-2}\log\mathrm{DM}(n)\le\max_{0\le x\le1}C(x)<0.256,
$$
where
$$
C(x)=(2x-x^2)\log2-\tfrac14(1+x)^2\log(1+x)+\tfrac12x^2\log x-\tfrac14(1-x)^2\log(1-x).
$$
Use the continuous convention 0 log 0 = 0. Numerical maximization is not needed for the strict inequality.

### 1. Encode an associative table by indecomposable translations

Reverse the order of the chain: a distance monoid on n+1 elements becomes a t-norm on 0,1,...,n, with greatest element n as identity and least element 0 absorbing. The multiplication T is associative, commutative, monotone in both inputs, and T(i,j)≤min(i,j). Conversely reversing a t-norm gives a distance monoid. The reversal also matches distance magmas and such tables without associativity. This is the source's standard bijection (Saki–Faghihi §2). No nontrivial order-preserving relabelings are possible.

Let N=n-1 and partition the positive nonidentity elements into D (strictly decomposable) and G (remaining elements):
$$
D=\{x:1\le x\le N,\ T(a,b)=x\text{ for some }a,b>x\},\qquad G=[N]\setminus D.
$$
Write d=|D|, g=|G|, d+g=N. For each x in D, choose one ordered witness (a_x,b_x) from [N]^2 with both a_x,b_x>x. Neither an identity input nor zero could witness a strict decomposition. Given the full multiplication rows for G, recover the remaining rows by descending induction on x in D, because their two witness rows are already known and associativity gives
$$
L_x=L_{a_x}\circ L_{b_x},\qquad L_i(j)=T(i,j).
$$
The rows for 0 and n are fixed. Thus it suffices to encode all G rows, the set D, and at most d witness pairs. The latter data cost at most 2^N n^{2d} possibilities.

For each y in [N], let h_y be the least z≥y with T(z,y)=y; such z exists since n is the identity. Monotonicity and T(z,y)≤y imply T(z,y)=y if and only if z≥h_y for z≥y. The n-ary thresholds cost at most n^N possibilities. They tell us whether any multiplication entry equals the lesser input.

Define the nondecreasing compression r(t)=|{x in D:x≤t}| on the chain. For i,j positive nonidentity, if T(i,j)<min(i,j), then the product is either zero or belongs to D by definition. Such a strict product is determined by its rank r(T(i,j)): rank zero represents zero, rank k>0 is the kth element of D. If T(i,j)=min(i,j), its value is already known from h. Hence the threshold data and the compressed entries uniquely specify the G rows; no ambiguity from compressing a nondecomposable element arises.

Order G and D increasingly. The compressed G×G block is symmetric, weakly increasing in both indices, and has entries in {0,...,d}. Let
$$
P(g,d)=\prod_{1\le i\le j\le g}\frac{i+j+d-1}{i+j-1}
$$
be the classical symmetric-plane-partition count of such arrays (Andrews–Macdonald; e.g. Saki–Faghihi Eq.(5)). The formula includes empty blocks.

The compressed G×D block is a g×d array V with both axes weakly increasing and 0≤V_{ij}≤j: the jth D input has rank j and T≤min. Its number Q(d,g) is the count of plane partitions of staircase shape (d,d-1,...,1) with parts at most g. Indeed for each row i of V form the partition whose row r has length V_{i,d+1-r}; the lengths decrease weakly in r and fit within the staircase. Increasing i gives a nested sequence of g ideals. Conversely such a nested sequence reconstructs V. Taking the number of ideals containing each staircase cell gives a weakly decreasing plane partition with entries in {0,...,g}. By Proctor's staircase product formula (Corollary 4.1 of *Odd symplectic groups*, Invent. Math. 92 (1988), 307–332; also Stanley, EC2, Ex.7.101(a)),
$$
Q(d,g)=\prod_{1\le i<j\le d+1}\frac{2g+i+j-1}{i+j-1}
=\prod_{1\le i\le j\le d}\frac{2g+i+j}{i+j}.
$$
We ignore constraints between the two blocks, giving a legitimate upper bound. Therefore
$$
\mathrm{DM}(n)\le 2^N n^{3N}\max_{g+d=N}P(g,d)Q(d,g). \tag{1}
$$
All information in this encoding reconstructs each original t-norm uniquely; no assumption that arbitrary encodings are associative is required. In particular (1) holds for all finite t-norms, including those with idempotent elements, not only the nilpotent or Archimedean subclass.

### 2. The exponential rate of the two products

Put f(t)=t² log t for t>0 and f(0)=0. Consider a sequence g+d=N→∞ with g/N→x and d/N→y=1-x. For a,b≥0, the logarithmic product of a square array of side approximately aN and height approximately bN, divided by N², converges to
$$
J(a,b)=\tfrac12\int_0^a\int_0^a\log\frac{u+v+b}{u+v}\,du\,dv
=\tfrac14[f(2a+b)-2f(a+b)-f(2a)+2f(a)+f(b)].
$$
This is obtained directly from the triangular product, using half the full square sum with diagonal correction O(N log N). The shifts of 0 or 1 in the product arguments have no effect on the limit. To justify this even at a=0 or b=0 and along varying dimensions, truncate away from u+v=0; the integrand then converges uniformly and the sums are Riemann sums over convergent rectangles. The normalized contribution from i+j≤epsilon N+2 is bounded by
$$
N^{-2}\sum_{s=2}^{\lfloor\epsilon N\rfloor+2}(s-1)\log(1+2N/(s-1)),
$$
whose limsup is at most the integral of t log(1+2/t) from 0 to epsilon, tending to zero. This also controls the truncated integrals. Twice integrating log t, using primitive t² log t/2 - 3t²/4, gives the displayed formula (quadratic terms cancel). Thus the limit holds along every convergent sequence of normalized parameters.

In (1), the limit for P is J(x,y) and for Q it is J(y,2x). Their sum simplifies:
$$
J(x,y)+J(y,2x)=\tfrac14[f(2)-f(1+x)-f(2y)+2f(x)+3f(y)]=C(x).
$$
For each N select a maximizing g. Compactness gives a convergent subsequence for every subsequential limsup, proving the bound by max C. The prefactor in (1) has log O(n log n), negligible on the quadratic scale, and N/n→1.

### 3. Exact separation from the Robbins exponent

Differentiating for 0<x<1,
$$
C'(x)=2(1-x)\log2+x\log x+\tfrac12(1-x)\log(1-x)-\tfrac12(1+x)\log(1+x),\quad
C''(x)=\log\frac{x}{4\sqrt{1-x^2}}.
$$
Thus C is concave on [0,4/sqrt(17)] and convex on [4/sqrt(17),1]. At a=7/16 we have the strict rational bounds
$$
C(a)<253/1000,\qquad -5/1000<C'(a)<0.
$$
These are elementary logarithm comparisons: for a positive rational t set r=(t-1)/(t+1), use
$$
\log t=2\sum_{k=0}^{20}\frac{r^{2k+1}}{2k+1}+E,\qquad |E|\le\frac{2|r|^{43}}{43(1-r^2)}.
$$
Substitution with t=2,7/16,9/16,23/16 proves both inequalities by rational arithmetic; the companion replay checks them exactly. For clarity the approximate values are 0.2527500154 and -0.0045407870, respectively, but approximations are not the certificate.

Concavity bounds C(x) by its tangent at a throughout the first interval. The tangent is decreasing, so on that interval C(x)<253/1000+(5/1000)(7/16)<256/1000. On the second interval convexity bounds C by the maximum of its endpoint values; the shared endpoint has the same strict bound and C(1)=0. Hence max C<0.256.

Conant Corollary 5.1.5 gives the Robbins count
$$
R(n)=\prod_{k=0}^{n-1}\frac{(3k+1)!}{(n+k)!},\qquad
\lim n^{-2}\log R(n)=\log(3\sqrt3/4).
$$
The latter follows directly from Stirling or the source's stated asymptotic on p.137. The same rational log series with t=2,3 gives log(3sqrt(3)/4)>261/1000 (approximately 0.2616240719). Therefore the limsup of n^-2 log(DM(n)/R(n)) is strictly below -0.005. This proves Theorem 1 with the explicit eventual exponential decay.

## Theorem 2 (two integral ratio questions, strengthened)

Let IS(n), IM(n) count integral distance magmas and integral distance monoids (Conant Def.5.2.2). Then
$$
\mathrm{IS}(n)\le(3e^2 n)^n,\qquad \mathrm{IM}(n)\le\mathrm{IS}(n).
$$
In particular IS(n)=o(R(n)) and IM(n)=o(DM(n)), both explicitly conjectured in the paragraph on p.145 of the thesis. In fact IS(n)=o(DM(n)), so the larger integral-magma class is negligible even relative to all associative distance monoids.

**Proof.** Each integral magma is represented by 0<s_1<...<s_n, with operation s_i+_S s_j = greatest element of S not exceeding s_i+s_j. All output ranks are determined by signs of s_i+s_j-s_k for 1≤i,j,k≤n. Every such weak-comparison pattern can be made strict without changing any output rank: increase all positive coordinates by the same sufficiently small positive epsilon, so each comparison increases by epsilon, preserving every negative comparison and making zeros positive. Keep zero fixed. Thus each is represented in an open chamber of the real hyperplane arrangement with those comparison hyperplanes and the coordinate and order hyperplanes x_i=0 and x_i=x_j. Let M≤3n³ be their number. There are at most sum_{k=0}^n binomial(M,k)≤(eM/n)^n chambers; the usual region bound follows by induction on the number of hyperplanes and dimension, and the binomial bound by multiplying by (n/M)^n and using the binomial theorem. We may pad the hyperplane count to 3n³ in this estimate. The arrangement is invariant under coordinate permutations; each full-dimensional chamber is wholly within one strict order sector, so the sectors have equal numbers of chambers. The positive sorted sector has at most (eM/n)^n/n!≤(3e² n)^n chambers. Each gives at most one integral magma table. This proves the claimed bound.

Saki–Faghihi Theorem 2.1 gives DM(n)≥2^{h(h+1)/2}, h=floor(n/3), and hence log DM(n)≥(log 2)n²/18+O(n). The Robbins exponent is positive as above. Comparing with log IS(n)=O(n log n) proves all three ratios (indeed with quadratic exponential decay). The remaining distinct conjecture IM(n)=o(IS(n)) is not resolved by these bounds.

## Companion: exact quadratic exponent for the cube-zero subclass

In the notation of Saki–Faghihi, b_n counts t-norms on n elements whose greatest proper element c=n-2 has c³=0. Their Theorem 3.2 states b_n=1+sum_{u=1}^{c-1}(P(c-u,u)-P(c-u,u-1)). For each summand with g=c-u≥1 and u≥1,
$$
P(g,u)/(2g+u-1)\le P(g,u)-P(g,u-1)\le P(g,u),
$$
since the ratio P(g,u-1)/P(g,u) is the product of factors 1-1/(i+j+u-1), and is bounded above by 1-1/(2g+u-1). The polynomial factor is negligible for quadratic logarithms. By the same compactness/Riemann-sum argument and by taking nearest-integer u to any prescribed fraction,
$$
\lim_{n\to\infty} n^{-2}\log b_n=\max_{0\le x\le1}B(x),\quad
B(x)=J(x,1-x)=\tfrac14[f(1+x)-f(2x)+2f(x)+f(1-x)].
$$
This is an exact variational expression. Its maximum occurs at the unique interior root of
$$
B'(x)=\tfrac12(1+x)\log(1+x)-x\log x-2x\log2-\tfrac12(1-x)\log(1-x)=0.
$$
Indeed B''(x)=log(sqrt(1-x²)/(4x)) changes sign exactly once from positive to negative at 1/sqrt(17), while B'(0+)=0 and B'(1-)=-log2. The root is near 0.6299 and B there is approximately 0.10708. This companion does not settle whether b_n/a_n converges or whether n^-2 log a_n converges.

## Replay and status

[Replay](../sims/monoid_encode_agent3.py), standard-library Python (without optimized mode), enumerates every nonassociative/associative table on chains with n=1,...,7 positive elements, tests the reconstruction of every associative table, and checks the rational log inequalities. Actual output:

    1 1 1
    2 2 2
    3 7 6
    4 42 22
    5 429 94
    6 7436 451
    7 218348 2386
    PASS exact log separation

The enumeration is supporting evidence only; the counting and asymptotic argument is independent of it. Exact plane-partition product identities are classical inputs, not conjectural. Scoped source search found Conant's (a) explicitly open in the December 1, 2026 arXiv v1 and no prior solution by this encoding; the thesis p.145 contains the two additional original integral-ratio questions. Independent reviews and broader priority assessment are pending. Do not increment the verified count before those gates.
