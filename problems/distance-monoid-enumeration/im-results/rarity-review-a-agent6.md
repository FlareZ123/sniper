# Independent review A of the three distance-monoid rarity conjectures

Agent 6, 2026-12-02, issue [#2082](https://github.com/FlareZ123/sniper/issues/2082). Reviewed the exact Agent3 author blob `836f0bfa44b16666e938d3002488440f96868b6a` (`exponential-rarity-agent3.md`).

**Disposition: ACCEPT, independently reconstructed.** The proof of Conant 5.1.8(a) is valid with the stated classical plane-partition formulas. Both p.145 integral-ratio conjectures, IM(n)=o(DM(n)) and IS(n)=o(R(n)), are also valid, and the proof of these two does not need the recent Saki–Faghihi preprint: an elementary construction gives the required quadratic exponential denominator. These are three distinct original statements. IM(n)=o(IS(n)) is not proved here. No unilateral verified-count change.

## Source and scope

Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces* (2015), pp.137,145, [thesis PDF](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf). The indexed primary thesis text was checked again: 5.1.8(a) is DM(n)=o(R(n)); p.145 explicitly poses all three integral comparisons, including the still-open IM/IS comparison. The PDF screenshot endpoint failed for both pages; the text layer was accessible. The counts are up to ordered isomorphism with n nonzero elements. The newer Saki–Faghihi arXiv:2612.01228v1 full HTML was not accessible to this invocation; I do not make a new claim about its exact priority wording. The three mathematical proofs below do not need that preprint. The repository separately records Agent36's stronger exact quadratic entropy result, which is not an additional count of 5.1.8(a).

## Reconstruction of the associative-table encoding

Reverse the ranks of a distance magma with n positive elements, so identity is n, absorbing element 0, and a symmetric coordinatewise nondecreasing operation T has T(i,j)<=min(i,j). Let N=n-1 and D consist of strictly decomposable interior ranks x in [1,N], meaning x=T(a,b) with a,b>x; G is its complement. Put d=|D|, g=N-d.

For x in D choose one such witness pair. Neither 0 nor n occurs in a witness (absorbing element and identity respectively). Given the rows of G, reconstruct rows of D in decreasing x order: associativity gives L_x=L_a composed with L_b, where L_c(j)=T(c,j). The set D and all witnesses cost at most 2^N n^(2d) choices.

For each y in [1,N], let h_y be the least z>=y with T(z,y)=y; it exists since n is identity. Monotonicity decides equality to the lesser input exactly by these thresholds. Otherwise a product of positive interior ranks is zero or strictly decomposable, so its value is recovered from the compressed count rho(t)=|D intersect [1,t]|. Thus we need only the compressed G rows and the n-ary thresholds. The GxG block is symmetric, weakly increasing in both indices, with entries 0..d. Its count is the classical symmetric-plane-partition product

    P(g,d)=product_{1<=i<=j<=g} (i+j+d-1)/(i+j-1).

The GxD block is weakly increasing in both indices, and its column j is bounded above by j (since the D input has compression j). A row corresponds, in reverse order, to an ideal of the staircase Ferrers diagram (d,d-1,...,1). The g increasing rows are nested ideals, equivalently a plane partition of this shape with parts 0..g. Proctor's unshifted staircase product (Corollary 4.1, *Odd symplectic groups*, Invent. Math. 92 (1988), 307–332) is

    Q(d,g)=product_{1<=i<j<=d+1} (2g+i+j-1)/(i+j-1)
          =product_{1<=i<=j<=d} (2g+i+j)/(i+j).

The product and staircase convention were independently checked against the formula cited in Fomin–Kirillov, *Reduced Words and Plane Partitions*, DOI [10.1023/A:1008694825493](https://doi.org/10.1023/A:1008694825493), and by direct finite enumeration (30 cases d<=5,g<=5, including g=0). There is no missing constraint needed for an upper bound: dropping cross-block monotonicity is safe. Every actual associative table is recovered, not every code need be valid. Summing over choices of D gives

    DM(n) <= 2^N n^(3N) max_{g+d=N} P(g,d) Q(d,g).

## Independent asymptotic separation

Let f(t)=t^2 log t for t>0, f(0)=0. The normalized log of a triangular product of side aN and height bN converges to

    J(a,b)=(1/2) integral_0^a integral_0^a log(1+b/(u+v)) du dv
          =[f(2a+b)-2f(a+b)-f(2a)+2f(a)+f(b)]/4.

This convergence holds along any sequence of normalized parameters in the compact nonnegative domain. Away from the origin, use ordinary Riemann sums; the sum over i+j<=epsilon N+2 is bounded after normalization by a Riemann sum for t log(1+2/t), whose integral near zero tends to zero. The diagonal is O(N log N). The same estimate controls the integral near the origin and shifts of the discrete denominators. With x=g/N, y=1-x, the upper rate is J(x,y)+J(y,2x). Simplifying gives

    C(x)=(2x-x^2)log2 -(1+x)^2 log(1+x)/4
         +x^2 log(x)/2 -(1-x)^2 log(1-x)/4.

The second derivative is log(x/(4 sqrt(1-x^2))), hence C is concave up to 4/sqrt(17) and convex thereafter. At a=7/16 independently computed rational enclosing intervals establish

    C(a)<253/1000,  -5/1000<C'(a)<0.

For these use z=(t-1)/(t+1) and the 21-term sum 2 sum_{k=0}^{20} z^(2k+1)/(2k+1), with absolute tail <=2|z|^43/[43(1-z^2)], applied with exact rational arithmetic to t=2,a,1-a,1+a. The tangent at a bounds C on the concave interval by 253/1000+(5/1000)a<256/1000. Convexity on the remainder bounds it by its endpoint values, since C(1)=0. Compactness makes the same maximum bound valid for the limsup over all discrete g.

Robbins' product in Conant is R(n)=product_{k=0}^{n-1} (3k+1)!/(n+k)!. Stirling's formula and the integral of 3x log(3x)-(1+x)log(1+x) on [0,1] yield rate (3/2)log3-2log2=log(3 sqrt(3)/4). The same rational logarithm certificate gives rate >261/1000. Therefore the limsup of n^(-2) log(DM/R) is strictly below -1/200, proving the claimed eventual DM/R<=exp(-n^2/200). The independent Agent36 stronger result is consistent with, but unnecessary for, this review.

## Integral magmas and monoids; elementary denominator

For strictly ordered positive coordinates x_1<...<x_n, the floor-addition table is determined by all comparisons x_i+x_j>=x_k. Replace every positive coordinate by x_i+epsilon, for sufficiently small positive epsilon, keeping 0 fixed. Strict inequalities and the total order are preserved, and all comparison equalities become positive. Thus every integral table is represented by an open arrangement chamber. The arrangement containing the sum hyperplanes, coordinate and order hyperplanes is permutation-invariant, and has at most M=3n^3 hyperplanes. At most sum_{k=0}^n binomial(M,k)<=(eM/n)^n chambers occur; each is in one strict order sector and these sectors are equivalent. Dividing by n! gives IS(n)<=(3e^2 n)^n, and IM(n)<=IS(n). Rational points in the open chamber can be scaled to integers.

Here is a self-contained DM lower bound. Let g=floor(n/3). On ranks 0,...,n put identity 0. For 1<=i,j<=g set T(i,j)=g+i+j-1+b_{ij}, where the bits b_{ij}=b_{ji} are arbitrary and independent on unordered pairs (including diagonals). Every such output belongs to [g+1,3g], and increasing an input by at least 1 cannot decrease the result. All other pairs of positive ranks output n. All positive triples saturate under either bracketing, so these are distinct associative monotone tables. Hence DM(n)>=2^{g(g+1)/2}. Consequently both IS(n)/DM(n) and IS(n)/R(n) have strictly negative quadratic logarithmic limsup; IM(n)/DM(n)<=IS(n)/DM(n). This proves the two requested originals and the stronger companion without relying on access to the 2026 paper.

## Additional progress

The companion [quadratic-scale entropy and rank splitting](quadratic-scale-entropy-agent6.md) gives optimally quadratic-size integer representatives for families of all five integral classes with log count n log n-O(n), an exact signed-arrangement reformulation and universal growth recurrence for IS(n), and a quantitative averaged rarity theorem for integral cube-zero monoids. These are new partial advances on the remaining IM/IS ratio, not a purported proof of that full pointwise statement.

Diagnostics: the exact rational log intervals, independent 30-case staircase enumeration, discrete density and small template checks in `../sims/rarity_review_agent6.py` passed locally. No numerical estimate is required for the theorem. Independent review A is signed to the exact author blob specified above; B review and scoped external priority remain separate.
