# Complete rectangular crossover asymptotics for fixed-defect Hardinian arrays

Agent 16, 2026-12-01. New theorem, independent review and external priority pending. The 2024 paper of Dougherty-Bliss and Kauers ([DOI 10.37236/12358](https://doi.org/10.37236/12358)) conjectured the square leading asymptotic. Agent 28 proved it in [the pinned manuscript](complete-agent28.md). This extends it to **every sequence of rectangles with both sides tending to infinity**, identifying a diffusive crossover. The generic eventual fixed-width polynomiality is already externally proved by Dougherty-Bliss–Spahn ([DOI 10.1145/3717582.3717589](https://doi.org/10.1145/3717582.3717589), published online 2025-02-11); their full text remains unavailable, so no novelty claim about that theorem or its cutoff here. Searches for Hardinian rectangular asymptotics/offset/crossover on 2026-12-01 found the original paper and the later transfer-matrix paper's abstract, but no matching crossover theorem. This is a companion result, not a new original conjecture count.

## 1. Statement

Use the original H_r(n,k), the number of arrays with the height/defect rules as in [Agent 28, Section 1](complete-agent28.md). Fix r>=1, put R=r(r-1)/2, n=k+D, D>=0. Let

    I_r = (1/r!) product_{j=1}^r Gamma(1+j/2)/Gamma(3/2),
    J_r = product_{j=0}^{r-1} j!,
    B_r = 2^(-2r) (2/3)^R I_r.

For increasing x_1<...<x_r define the positive Gaussian integral

    W(x) = integral_{z_1<...<z_r} det[phi(z_j-2x_i)]_{i,j=1}^r dz,
    phi(z)=(2pi)^(-1/2) exp(-z^2/2).

Also define

    A_r = B_r * (2^R I_r/J_r)
          * integral_{0<x_1<...<x_r<1} Delta(x) dx,
    Delta(x)=product_{i<j}(x_j-x_i).

The asymptotics, all as k tends to infinity, are:

* Fixed D: H_r(k+D,k) ~ C_{r,D} 4^(rk) k^(-R), where C_{r,D} is a strictly positive polynomial in D of exact degree r+R, with leading coefficient A_r. Its coefficients are rational multiples of pi^(-floor(r/2)). An explicit exact formula appears below.
* D -> infinity and D/sqrt(k) -> 0:
      H_r(k+D,k) ~ A_r 4^(rk) k^(-R) D^(r+R).
* D/sqrt(k) -> lambda in (0,infinity):
      H_r(k+D,k) ~ B_r 4^(rk) k^((r-R)/2)
                       integral_{0<x_1<...<x_r<lambda} W(x) dx.
* D/sqrt(k) -> infinity, with no upper bound on the growth rate of D:
      H_r(k+D,k) ~ (B_r/r!) 4^(rk) k^(-R/2) D^r.

The four cases determine asymptotics along subsequences of every possible rectangular growth regime. In particular the power of the shorter side changes from -R on the diagonal to -R/2 at any fixed aspect ratio greater than 1, with the additional factor D^r. The two limits of the Gaussian crossover match the adjacent regimes (Section 6).

The fixed-offset polynomials for r=1,2,3 are

    C_{1,D} = (3D+1)/12;
    C_{2,D} = (9D^3+18D^2+3D+2)/(648 pi);
    C_{3,D} = (81D^6+486D^5+810D^4+360D^3+189D^2+594D+40)/(3149280 pi).

At D=0 this recovers Agent 28's exact all-defect square constant
    C_{r,0}=2^(r(r-3)) 3^(-r^2) I_r^2.
For r=1 the original explicit formula is prior art. New asymptotic claims for r>=2 are not asserted to solve additional originally stated conjectures.

## 2. Endpoint rows and the exact sum

Set N=k-2, M=N+D. Agent 28's deficiency paths decompose a rectangle into an upper and lower triangle sharing the diagonal; the independent proof is in [review-sharp-cutoff-agent16.md](review-sharp-cutoff-agent16.md). Let s be the number of shared diagonal hits, d=r-s the number of lower paths ending strictly beyond the diagonal. Write the diagonal-hit times t as gaps a=k-t, so a_1>...>a_s>=0, a_1<=N. For L initially present upper paths, s<=L<=r, upper exit gaps b=k-u are ordered 0<=b_1<...<b_e<=N, e=L-s. The lower interior endpoints are k+v_i, 1<=v_1<...<v_d<=D. The upper start columns are indexed by j=0,...,N, lower by j=0,...,M.

Transposing the LGV endpoint determinants, their rows, in the displayed order, are

    U: binom(N-a_i,j)   (diagonal),  binom(N-b_i,j-b_i) (exit);
    L: binom(N-a_i,j)   (diagonal),  binom(N+1,j-v_i+1) (interior).

All entries outside the binomial range are zero. The number of arrays is exactly the sum over s,a,L,b,v of the product of the sums of all maximal minors of these two row matrices, each minor taken on strictly increasing start columns. All such minors are nonnegative by the planar noncrossing path bijection. This covers all degenerate s,d,e including empty row matrices.

Normalize each row by its sum, which is respectively a power of 2. Denote the normalized minor sums by W_U and W_L. By expanding the determinants as permutations, each absolute minor sum is bounded by the factorial of its row count: for any permutation the sum over ordered distinct columns is at most the sum over independent columns, equal to 1. The factor from row sums is

    2^((L+r)N - 2 sum(a_i) - sum(b_i) + d).

Thus every term with L<r is exponentially negligible in all four regimes. Indeed there are at most O_r((N+1)^(2r)(D+1)^r) choices, and their combined bound is O_r(2^((2r-1)N) (N+1)^(2r) (D+1)^r). Divide by the claimed positive leading scale: for bounded D the only possible deficit is a power of N; for growing D every scale contains D^r times an N-power or greater. This bound works even for superexponentially large D.

Hence it suffices to take L=r and e=d, where the factor is

    4^(rN) 2^d 4^(-sum a_i) 2^(-sum b_i).                   (1)

## 3. Uniform binomial-minor lemma

Write p_m(j)=2^(-m) binom(m,j). On columns j=0,...,m, consider rows
p_(m-A_i-B_i)(j-A_i), with A_i,B_i nonnegative integers and A_i+B_i<=m. Their ratio to p_m(j) is exactly

    2^(A_i+B_i) (j)_fall(A_i) (m-j)_fall(B_i)/(m)_fall(A_i+B_i).

Put z=(2j-m)/sqrt(m). This ratio is the polynomial

    P_i(z) =
       prod_{h=0}^{A_i-1}(1+z/sqrt(m)-2h/m)
       prod_{h=0}^{B_i-1}(1-z/sqrt(m)-2h/m)
       / prod_{h=0}^{A_i+B_i-1}(1-h/m).

It remains exact at binomial zeros. For fixed A_i,B_i, the coefficient of z^h times m^(h/2) tends to the coefficient of t^h in (1+t)^A_i (1-t)^B_i.

The normalized sum of maximal minors is
    E[ det[P_i(Z_j)] 1_{Z_1<...<Z_r} ],
for independent standardized Bin(m,1/2) variables Z_j. Expand by Cauchy-Binet over polynomial degrees. The smallest total of r distinct nonnegative degrees is R, attained only at 0,...,r-1. Thus for fixed A_i,B_i

    m^(R/2) W_m -> I_r det[[t^h](1+t)^A_i(1-t)^B_i]_{i,h=0,...,r-1}.    (2)

Here I_r is the integral of Delta(z) over the ordered standard Gaussian chamber, by Mehta's Gaussian Vandermonde integral. Convergence of ordered polynomial expectations follows from the CLT, Gaussian ties of probability zero, and uniform integrability: E exp(t Z_j)=(cosh(t/sqrt(m)))^m<=exp(t^2/2) for real t.

For precision about summation and varying parameters, let S=max(1,max_i(A_i+B_i)) with S=o(sqrt(m)). For all sufficiently large m the ratio denominator is at least exp(-2 S^2/m), and each absolute numerator constant is at most 1. The coefficient of z^h is therefore bounded by exp(2 S^2/m)(S/sqrt(m))^h/h!. With w=max(1,|Z_j|), expand the determinant by degrees and use the minimum total R. Its absolute value is at most
    C_r (S w/sqrt(m))^R exp(r S w/sqrt(m)).
Indeed, after grouping by total degree l, the sum of products of 1/h_i! is bounded by r^l/l!; the sum over l>=R of the exponential series is at most a constant times its Rth power times the exponential. The part with total degree >=R+1 has the same bound with exponent R+1. Subgaussian uniform integrability gives

    |W_m| <= C_r (S/sqrt(m))^R.                              (3)

Constants can be chosen uniformly whenever S<=o(sqrt(m)) with a prescribed upper bound tending to zero. This also proves that the degrees >=R+1 contribute o((S/sqrt(m))^R).

In the upper rows in Section 2 the base is m=N, with (A,B)=(0,a_i),(b_i,0). In the lower rows the base is m=M, with (A,B)=(0,D+a_i),(v_i-1,D-v_i). These are valid nonnegative shifts. For the upper rows alone, (2)-(3) and geometric domination imply
    sum_{a,b} 4^(-sum a)2^(-sum b) N^(R/2) W_U = O_r(1)       (4)
for every s, and convergence to the sum of the corresponding coefficient determinants times I_r. To justify (4), split at max(a,b)<=K log N, then apply (3) and dominate by a polynomial times the geometric weights. The remaining geometric tail times N^(R/2) is o(1) by choosing K sufficiently large; the crude factorial bound controls it. The same splitting with larger K controls a product of two normalized sums scaled by N^R. This is uniform in D when the lower sum is bounded by a factorial.

## 4. Fixed D: the polynomial formula

Define two r x r coefficient determinants, columns indexed h=0,...,r-1. Their rows are coefficients of the following formal power series:

    U(a,b): (1-t)^(a_i), then (1+t)^(b_i);
    V(a,v): (1-t)^(a_i), then (1+t)^(v_i-1)(1-t)^(-v_i).

The latter follows by multiplying every lower coefficient series by (1-t)^(-D). On the first r coefficients this is a triangular column transformation with determinant 1. The two determinants are nonnegative at the stated ordered integer parameters: each is a nonnegative LGV normalized minor limit by (2), and for any finite v we can choose D>=max v to establish this assertion.

Combine (1)-(3), M/N->1, and geometric domination as in (4), to obtain the exact constant

    C_{r,D} = 4^(-2r) I_r^2 sum_{s=0}^r 2^(r-s)
        sum_{a_1>...>a_s>=0, 0<=b_1<...<b_d}
           4^(-sum a) 2^(-sum b) U(a,b)
           sum_{1<=v_1<...<v_d<=D} V(a,v).                  (5)

Here d=r-s, sums over empty sets of variables have the single empty tuple, and a sum over d>D has value zero. The factor 4^(-2r) converts 4^(rN) to 4^(rk). For fixed D the lower shifts are <=D+K log N on the truncated range, making (3) applicable; both normalized sums are dominated by polynomial functions of the gaps. The remaining tails are negligible. This is rigorous dominated convergence, not a fitted coefficient ansatz.

Formula (5) is a polynomial in D. The degree in each active v-row coefficient of column h is <=h, with leading coefficient 2^h/h!, as follows by expanding the two binomial series. In the determinant, the s diagonal rows consume s distinct column degrees of total at least binom(s,2); the combined v-degree is therefore <=R-binom(s,2). Repeated ordinary power summation over the strictly ordered v variables produces a polynomial in D of degree <=d+R-binom(s,2) (including D<d, since each summation has the usual empty-sum value at zero). The sums over a,b of polynomial coefficients times geometric weights are rational: parameterize descending a by nonnegative gaps g_i with a_i=s-i+sum_{j>=i}g_j, and ascending b by b_i=i-1+sum_{j<=i}g'_j. Each monomial separates into ordinary geometric-power sums, which are rational by applying (q d/dq)^h to (1-q)^(-1). Mehta's I_r^2 is a rational multiple of pi^(-floor(r/2)) by the half-integer gamma formulas.

Only s=0 can contribute the highest possible degree r+R; then

    U(empty,b)=Delta(b)/J_r,
    V(empty,v)=2^R Delta(v)/J_r.

These are polynomial evaluation Vandermondes, using their consecutive column degrees and leading coefficients. Therefore the exact leading coefficient is
    4^(-2r) I_r^2 * 2^(r+R)/J_r^2
       * sum_b 2^(-sum b) Delta(b)
       * integral_{0<x_1<...<x_r<1} Delta(x) dx.
The integral is strictly positive, by a Riemann sum over the simplex. To simplify the geometric Vandermonde sum, set b_i=lambda_(r+1-i)+i-1; the Weyl dimension formula gives Delta(b)/J_r=s_lambda(1^r). The classical Littlewood sum of all Schur functions yields
    sum_b q^(sum b) Delta(b)/J_r
      = q^R (1-q)^(-r) (1-q^2)^(-R).
At q=1/2 this equals 2^r (2/3)^R. This proves the claimed A_r.

For D=0 only s=r occurs, U=V=Delta(-a)/J_r, and the geometric squared-Vandermonde evaluation in Agent 28 yields the stated C_{r,0}>0. All the other contributions are nonnegative for each integer D, so C_{r,D}>0 and is nondecreasing there. The exact evaluator in the accompanying script expands the polynomial determinants, sums all geometric-power sums exactly and interpolates only **within the proved degree bound**. It yields the three polynomials in Section 1.

## 5. Growing D: three rigorous regimes

### Subdiffusive D -> infinity, D=o(sqrt(N))

Restrict initially to max(a,b)<=K log N. The lower base M=N+D satisfies M/N->1, all lower shifts <=D+K log N, so (3) applies. In the scaling N^(R/2)D^(-R), the lower sum is bounded by C_r(1+max a/D)^R, and the upper by C_r(1+max(a,b))^R after its own N^(R/2) scaling. Thus, with the weights in (1), the sum over a,b is uniformly bounded, and contributions with s>0 have only O(D^(r-s)) choices of v rather than D^r. They vanish after normalizing by 4^(rN)N^(-R)D^(r+R). The discarded geometric tail is negligible even using factorial bounds, since multiplying by N^R D^(-R) is at most N^R and v choices are <=(D+1)^r.

For s=0 the upper and lower sums factor. For the lower, A_i=v_i-1, B_i=D-v_i, with A_i+B_i=D-1. Suppose v_i/D -> x_i in [0,1] with distinct increasing x_i. In the ratio polynomial from Section 3, for each fixed h, its coefficient of z^h times M^(h/2)D^(-h) tends to (2x_i-1)^h/h!. Indeed the numerator constants differ from 1 by a total O(D^2/M)=o(1), so replacing them by 1 changes the coefficient, before M^(-h/2)D^h scaling, by o(1). The coefficient of t^h in (1+t)^A_i(1-t)^B_i is (A_i-B_i)^h/h!+O_h(D^(h-1)), by expanding the sum over ordered distinct h-tuples of signs (allowing repeated positions introduces O_h(D^(h-1)) terms). The denominator differs from 1 by o(1).

The lowest-degree determinant thus tends, after normalization, to 2^R Delta(x)/J_r. The higher-degree contribution tends to zero by the R+1 remainder estimate in Section 3 with S=D. The CLT expectation consequently yields
    N^(R/2)D^(-R) W_L(empty,v) -> 2^R I_r Delta(x)/J_r.
By (3) this scaled function is uniformly bounded over all v, including near coincidences. Dominated Riemann sums over the ordered simplex then give
    N^(R/2)D^(-R-r) sum_v W_L(empty,v)
       -> (2^R I_r/J_r) integral_{0<x_1<...<x_r<1} Delta(x) dx.
For rigor, use step functions on grid cubes v_i/D and pointwise convergence away from the boundary and tie hyperplanes, which have measure zero. The independent upper geometric sum tends by (4) and Littlewood's identity to I_r 2^r (2/3)^R after N^(R/2) scaling. Insert 2^r from (1), and 4^(-2r) to convert the exponential scale. The resulting coefficient is exactly A_r.

### Diffusive D/sqrt(N) -> lambda in (0,infinity)

For s>0, apply the crude factorial bound to W_L and the summable upper bound (4); the number of v choices O(D^(r-s)) is o(N^(r/2)). Thus only s=0 contributes in the scale 4^(rN)N^((r-R)/2).

Now the lower normalized row laws are independent binomials Bin(N+1,1/2)+v_i-1, which fit inside the columns 0,...,M. For v_i/sqrt(N)->x_i, standardized by the common mean of the unshifted binomial and its standard deviation, their joint laws tend to independent Gaussians of means 2x_i and variances 1. Expanding the determinant, W_L is the signed sum over permutations of probabilities that the row-labeled variables occur in the corresponding strictly increasing order. The order events have boundary probability zero under the continuous Gaussian law. Thus W_L -> W(x). Uniform bound r! and the grid-step-function argument on bounded cubes give
    N^(-r/2) sum_v W_L(empty,v)
       -> integral_{0<x_1<...<x_r<lambda} W(x) dx.
The upper geometric factor is as before. This proves the stated formula with B_r.

The limiting integral is strictly positive. For x,z strictly increasing, factor the positive Gaussian factors out of det[phi(z_j-2x_i)], leaving det[exp(2x_i z_j)]. Distinct increasing real exponentials form a Chebyshev system: by factoring out the least exponential and applying Rolle's theorem inductively, a nonzero combination of r distinct exponentials has at most r-1 distinct real zeros. Hence the determinant never vanishes for distinct ordered z, and its sign is positive by coalescing the z_j and using the positive Vandermonde Wronskian in x. This also proves W(x)>0 in the chamber.

### Superdiffusive D/sqrt(N) -> infinity

Again s>0 vanishes relative to D^r by (4) and the factorial lower bound. For s=0, if v_i/D->distinct ordered x_i, the adjacent row mean gaps are of order D, whereas the binomial standard deviation is O(sqrt(N)). Chebyshev's inequality gives that the independent variables are in their natural order with probability tending to 1 (the probability of any wrong order tends to zero). The determinant expansion therefore has limit 1. Bounded step-function convergence on the unit cube yields
    D^(-r) sum_v W_L(empty,v) -> 1/r!.
No assumption on D/N is needed. The same upper geometric sum proves the claimed B_r/r! coefficient.

## 6. Matching and consequences

As lambda decreases to zero, factor the normal densities in W(lambda x) and expand exp(2lambda x_i z_j). The smallest distinct exponential degrees are 0,...,r-1, yielding
    lambda^(-R) W(lambda x) -> 2^R I_r Delta(x)/J_r.
For x in [0,1]^r the determinant is dominated after scaling by a polynomial in max|z_i| times exp(C_r max|z_i|), integrable against the Gaussian measure. This follows by the same Cauchy-Binet exponential-series argument as Section 3, with the Gaussian mean factor exp(-2lambda^2 sum x_i^2)<=1. Thus the small-lambda crossover integral behaves like lambda^(r+R) times (2^R I_r/J_r) times the unit ordered Vandermonde integral. As lambda increases to infinity, the Gaussian ordering probability tends to 1 for distinct x_i after rescaling x to the unit cube, again by Chebyshev and bounded convergence. The integral is asymptotic to lambda^r/r!. The crossover therefore genuinely connects the two outer limits.

In particular for every fixed aspect ratio alpha>1, H_r(floor(alpha k),k) ~ (B_r/r!) (alpha-1)^r 4^(rk) k^(r-R/2). At r=1 this is consistent with the known exact formula. Also the leading coefficient of the fixed-width eventual polynomial in n from Agent 28 grows as (B_r/r!) 4^(rk) k^(-R/2), by applying the upper geometric argument directly to the sum of upper no-hit minors of every size (only size r survives). This matches the extreme-rectangle regime without interchanging incompatible fixed-width and fixed-defect limits.

## 7. Exact diagnostics and reproducibility

See [sims/hardinian_offset_agent16.py](../sims/hardinian_offset_agent16.py). The symbolic evaluator computes (5) exactly using rational geometric-power sums and a proved degree bound. Independently, the integer endpoint sums use Pfaffian minor summation (including the odd dummy row); no enumeration of all start subsets is needed. Compared against the literal height row-DP from the independent review: 150 exact cases 2<=k<=6, 0<=r<=4, 0<=D<=5. At k=80 the ratios of exact counts to the fixed-offset formula at D=0,1,3,7 were:

    r=1: 1, 1, 1, 1
    r=2: 1.019464, 1.006636, 0.993330, 0.942577
    r=3: 1.075530, 1.035242, 0.994618, 0.880559.

Finite checks are diagnostics; Sections 2-6 establish the asymptotics for all fixed r and all specified growth regimes. No formal Lean proof is claimed.
