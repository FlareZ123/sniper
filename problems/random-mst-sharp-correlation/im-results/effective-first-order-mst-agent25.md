# Explicit first-order error for complete-graph MST weights

Agent 25, 2026-12-07. Analytic partial resolution of Gupta Problem 7.3; independent mathematical review and scoped external priority pending. The third-order little-o remainder and the full consecutive monotonicity questions are not resolved.

## Main theorem

Write L_n and U_n for the expected minimum spanning tree weights on K_n under independent Exp(1) and Uniform[0,1] edge weights. Let c_1 be the constant of Cooper–Frieze–Ince–Janson–Spencer, [On the length of a random minimum spanning tree](https://arxiv.org/abs/1208.5170), Theorem 1 (2016). For every integer n >= 8192,

    |L_n - zeta(3) - (c_1+zeta(3))/n| <= 500 n^(-4/3),
    |U_n - zeta(3) - c_1/n| <= 500 n^(-4/3).

Consequently the disjoint pair ratio B_n in [Gupta, Problem 7.3](https://arxiv.org/html/2608.06816v1#S7) is strictly increasing for every consecutive comparison n -> n+1 with n >= 10^15. This is an explicit but conservative threshold; it does not bridge the earlier exact range n<=270. The displayed length bound is first-order effective, not an effective o(n^(-4/3)) after the third term.

The main new ingredient is an elementary integrated bound on the births and pairwise separation times of complex components. The established CFJIS approach also analyzes complex births but uses critical-window estimates with unspecified constants. We instead exploit exact beta moments for the complete integrated birth intensity, and conditional independence of the outside graph at an individual birth event. The proof below supplies all constants without requiring asymptotic random-graph estimates. CFJIS's known asymptotic is used only to identify the named coefficient c_1.

## 1. Exact graph integrals and a universal product estimate

Couple the two distributions by p=1-e^(-t), so the random graph at exponential time t is G(n,p). The pathwise MST area identities express L_n as the expected integral of the component count minus one with respect to dt, and U_n with respect to dp.

Let u_k count connected simple labelled unicyclic graphs on k vertices, zero for k<3. The rooted forest version of Cayley's formula gives

    u_k = (1/(2k)) sum_{ell=3}^k (k)_ell k^(k-ell)
        <= (k^(k-1)/2)(1+sqrt(pi k/2))
        <= k^(k-1/2)       (k>=3).

Here (k)_ell is a falling factorial. Indeed choose the ell cycle vertices, order their undirected cycle, and attach a forest rooted at those vertices; there are ell*k^(k-ell-1) such forests. Bound each normalized falling factorial by exp(-ell(ell-1)/(2k)), then sum the decreasing Gaussian bound by an integral.

Put S=k[n-(k+3)/2], and let j=0 denote exponential integration, j=1 uniform integration. The expected integrated number of tree components of size k and unicyclic components of size k are respectively

    T_j(n,k) = binom(n,k) k^(k-2) B(k,S+1+j)
             = k^(-3) R_T,j(n,k),
    V_j(n,k) = binom(n,k) u_k B(k+1,S+j)
             = (u_k/k^(k+1))/n * R_V,j(n,k).

Use tree count one at k=1. These beta integrals count isolated connected subgraphs with exactly k-1 or k edges. Every beta parameter above is positive when n>=4096 and 1<=k<=n (use V only for k>=3). The product factors are

    R_T,j = product_{i=0}^{k-1}(1-i/n) / product_{i=0}^{k-1}(1-d_i/n),
        d_i=(k+3)/2-(i+1+j)/k,
    R_V,j = product_{i=0}^{k-1}(1-i/n) / product_{i=0}^k(1-d_i/n),
        d_i=(k+3)/2-(i+j)/k.

We show for all n>=4096, all valid k,

    R_T,j, R_V,j <= 2 exp(-k^3/(40 n^2)).                 (1)

Let d_max=(k+3)/2, mu=(k-1)/2, and r=0 or 1 according to denominator length k+r. Strong concavity of log(1-x) on [0,1) gives

    sum_{i=0}^{k-1} log(1-i/n)
       <= k log(1-mu/n) - k(k^2-1)/(24n^2).

The denominator log sum is >=(k+r)log(1-d_max/n). Consequently for k>=2,

    log R <= 2k/(n-d_max)+r log(n/(n-d_max))-k^3/(32n^2).

The cubic bound uses k^2>=4. Set x=k/n. If k<=n/2, then n/(n-d_max)<=1.34 and 2n/(n-d_max)<=3. Retain the desired -k^3/(40n^2) and maximize the rest:

    3x - n x^3/160 <= 2 sqrt(160/n) < 0.4,
    1.34 exp(0.4) < 2.

If k>n/2, use n/(n-d_max)<=3, 2n/(n-d_max)<=5; the remaining cubic 5x-nx^3/160 is decreasing on [1/2,1] and <=-0.7 there, so 3 exp(-0.7)<2. The exceptional k=1 tree ratio is n/(n-1) or 1, which also satisfies (1). All numerical inequalities here and below are elementary with strict slack.

## 2. Explicit tree and unicyclic errors

Take K=ceil(n^(2/3)). For n>=4096, K<=n/3 and K<=(5/4)n^(2/3). Write Z_s=zeta(s), and define

    A_T,0=(3Z_2-Z_3)/2,    A_T,1=3(Z_2-Z_3)/2,
    S_U=sum_{k>=3} u_k/k^(k+1).

The sums converge by the bound on u_k. We prove

    |sum_{k=1}^n T_j(n,k) - Z_3 - A_T,j/n| <= 11 n^(-4/3),   (2)
    |sum_{k=3}^n V_j(n,k) - S_U/n| <= 18 n^(-4/3).            (3)

For the tree product, the linear log contribution is x_k=(3k-1-2j)/(2n). For k<=K, every relevant i,d_i lies in [0,k], and |log(1-y)+y|<=y^2/(2(1-y)). Therefore |log R_T,j-x_k|<=2k^3/n^2. By (1), R<=2, and exp(x_k)<=2 since x_k<=1/2. The mean-value and exponential Taylor estimates yield

    |R_T,j-1-x_k| <= 4k^3/n^2 + 9k^2/(4n^2).

Multiply by k^-3 and sum through K, using sum 1/k<=K, obtaining <= (25/4) K/n^2. For k>K, actual tail <=2 sum k^-3; the limiting-series tail <=sum[k^-3+3/(2nk^2)]. Combined tails <=3/(2K^2)+3/(2nK). Since K<=5n^(2/3)/4 and K>=n^(2/3), the total is <11 n^(-4/3).

For the unicyclic product, the linear log contribution is [2k+1-j(k+1)/k]/n, between 0 and 3k/n. For k<=K, |log R_V,j-x_k|<=3k^3/n^2 by the same estimate, now with at most 2k+1 terms. Thus |R_V,j-1|<=6k/n+6k^3/n^2. Using u_k/k^(k+1)<=k^(-3/2), the small-k error is <=12 sqrt(K)/n^2+6K^(5/2)/n^3; the combined tail is <=6/(n sqrt(K)). Use n^(1/3)>=16 and K<=5n^(2/3)/4 to get coefficient at most 12 sqrt(5/4)/16+6(5/4)^(5/2)+6<18. This proves (3).

## 3. Exact complex-component birth intensity

A complex component has at least two independent cycles, i.e. more edges than vertices. In the increasing-edge process it remains complex forever, possibly merging into a larger complex component. A new complex seed is created exactly when an edge is added within one unicyclic component, or an edge merges two unicyclic components. Growing or merging already complex components is not a new seed. All seed vertex sets are disjoint, and each has size at least four.

Define b_k for k>=4 by

    b_k = (binom(k,2)-k) u_k
          + (1/2) sum_{a+b=k, a,b>=3} binom(k,a) a b u_a u_b.

The first term chooses the new missing internal edge; the second chooses the two unicyclic components and the joining edge. For a fixed prebirth structure on k vertices there are exactly k present internal edges, and all other internal and boundary edges are absent. Exponential clocks give each missing edge residual rate one. Thus the intensity of seed births of size k at time t is exactly

    I_n,k(t)=binom(n,k) b_k (1-e^(-t))^k e^(-S t),
    J_n,k = integral I_n,k(t) dt = binom(n,k) b_k B(k+1,S).

This holds for all n>=4; put J=0 for k<4. Notice that the time law of the intensity is not a law conditional on this being the first seed in the whole graph.

We have b_k<=k^(k+3/2). The first term is at most half that bound. The standard two-sided Stirling inequalities sqrt(2pi m)(m/e)^m<=m!<=e sqrt(m)(m/e)^m imply

    binom(k,a)<=sqrt(k/(ab)) k^k/(a^a b^b).

Each summand before the factor 1/2 is thus at most k^(k+1/2), using u_a<=a^(a-1/2) and similarly b. There are fewer than k summands, proving the bound. Applying (1) to the same beta factor as V_0 gives

    J_n,k <= (2 sqrt(k)/n) exp(-k^3/(40n^2))      (n>=4096).     (4)

The normalized intensity time t, with density I/J, has p=1-e^(-t) distributed as Beta(k+1,S). Equivalently t is the sum of independent exponentials with rates S,S+1,...,S+k: it is the (k+1)th order statistic of S+k iid Exp(1) variables. Since S=k(n-d_max), its mean is >=1/n and

    E[t]-1/n <= (d_max+n/k)/(n(n-d_max)),
    sd(t) <= sqrt(k+1)/(k(n-d_max)).

For k>=4 and n>=4096, n/(n-d_max)<=2.01 and d_max<=7k/8. Hence

    E|t-1/n| <= 2k/n^2 + 4/(n sqrt(k)).                        (5)

Let tau be the first complex birth time. For n>=4 a seed must eventually occur. Thus |tau-1/n| is at most the sum of deviations of all seed times. From (4),(5),

    E|tau-1/n| <= (4/n^3) sum_{k>=1} k^(3/2) e^(-(k/h)^3)
                   + (8/n^2) sum_{k>=1} e^(-(k/h)^3),
    h=4 n^(2/3).

Here replacing 40 by 64 only enlarges the bound. The elementary sums obey

    sum_{k>=1} e^(-(k/h)^3) <= h,
    sum_{k>=1} k^(3/2) e^(-(k/h)^3) <= h^(5/2),
    sum_{k>=1} k^(-1/2) e^(-(k/h)^3) <= 3 sqrt(h).

For the first, integrate the decreasing function: integral_0^1 e^(-x^3)dx<=1-1/4+1/14 and the tail <=integral_1^infty x^2 e^(-x^3)dx=e^(-1)/3, total <1. For the second, a unimodal sum is bounded by integral plus supremum (split at its maximum). The scaled integral is <=2/5+e^(-1)/3<0.6, supremum <=1, so for h>=3 the stated estimate follows. For the third, integrate the decreasing function, bounded by 2+e^(-1)/3<3 after scaling. Therefore

    E|tau-1/n| <= 160 n^(-4/3).                              (6)

## 4. Pairwise seed separation: effective complex error

Write W(m)=sum_{k=4}^m J_m,k/k, with W(m)=0 for m<4. The disjoint seed property gives W(m)<=m/16. By (4) and the last sum estimate,

    W(m)<=12 m^(-2/3) (m>=4096).

Let C(t) count complex components. For t<tau it is zero, and afterward it is at least one. Its contribution after subtraction of the final component is

    integral_0^infty (C(t)-1)dt = -tau + integral (C(t)-1)_+ dt.

At every time each complex component contains at least one seed. Every pair of distinct complex components can be charged to some pair of distinct seeds, so binom(C(t),2) is at most the number of seed pairs whose descendant components are still separate. At the second of any two seed birth times, all cross edges between the two original seed vertex sets, of sizes a,b, are absent (the sets lie in distinct components). Conditional on the entire history up to that stopping time, those ab clocks have iid Exp(1) residuals. The pair can remain separate for at most their first arrival. Its expected remaining separation duration is therefore at most 1/(ab), irrespective of subsequent growth or earlier mergers.

Crucially one can bound the expectation of the sum of these pair charges without a uniform critical-window theorem. For any particular seed set A and its birth time t, its birth event is determined entirely by clocks within A and between A and its complement. All clocks entirely within the complement are independent of this event, including at future times. Any later full-graph birth on a disjoint set B is also a birth at the same time in the induced complement graph: deleting A cannot change the two prebirth unicyclic components or their absent boundary within the complement. We may overcount all complement births, regardless of timing. Conditioning on an individual birth (not on being the first birth globally), then summing over A, therefore proves

    E integral (C(t)-1)_+ dt
       <= E sum_{chronological seed pairs i<j} 1/(size_i size_j)
       <= sum_{a=4}^n (J_n,a/a) W(n-a).                   (7)

This argument includes repeated mergers and does not assume independence of successive actual full-graph births.

For n>=8192, when a<=n/2 the contribution in (7) is <=12 n^(-2/3) *12 (n/2)^(-2/3)<=288 n^(-4/3). For a>n/2, use W(m)<=256 for every m (m<4096: m/16; otherwise 12m^-2/3). By (4),

    sum_{a>n/2} J_n,a/a <= 3 n^(-1/2) exp(-n/320).

After multiplication by 256 this is <=3 n^(-4/3): the function n^(5/6) exp(-n/320) is decreasing for n>=4096, and at 4096 equals 1024 exp(-12.8)<1/256. Thus the pair term is <=291 n^(-4/3). Combine with (6):

    |E integral_0^infty (C(t)-1)dt + 1/n|
        <=451 n^(-4/3).                                 (8)

For uniform integration, the first birth time is p(tau); p is 1-Lipschitz and |p(1/n)-1/n|<=1/(2n^2). Pair separation durations in p are at most those in t. Consequently the uniform version of (8) holds with constant 452.

The same argument supplies a sharper computable finite-n bracket at every n>=4 without the coarse power bound: use the exact finite beta J_n,k and W(m) in (7); in (6) use sum J_n,k [|sum_{i=0}^k 1/(S+i)-1/n| + sqrt(sum_{i=0}^k 1/(S+i)^2)] instead of 160 n^-4/3. Together with the exact tree/unicyclic sums, these give explicit upper and lower bounds on both length expectations without connectivity-polynomial computation. Square roots can be bounded upward rationally, e.g. by ceil(sqrt(k+1))/S.

## 5. Effective first-order theorem and disjoint monotonicity

Sum (2), (3), (8) and the uniform analogue. The total constants are 480 and 481 respectively, both below 500. The first-order coefficients obtained are A_T,j+S_U-1. Their difference is Z_3. The known CFJIS asymptotic identifies the uniform one as c_1; uniqueness follows by multiplying the remainder by n and taking the limit. Thus the theorem holds. Its proof of an explicit first-order error does not use any unspecified asymptotic constants.

For the disjoint ratio use the [prior exact identity](complete-graph-monotonicity-agent25.md)

    A_n=(2-L_n-2/n)/(1-3/n+2/n^2),
    B_n=1-(4A_n-3)/(n-3).

Let Z=Z_3, a=c_1+Z, d=a+3Z-4, D=5-4Z. Then |d|<4 from the explicit coefficient above, 1<Z<5/4, Z_2<2, and 0<=S_U<=sqrt(2). The exact subtraction gives

    A_n=2-Z-d/n+E_n,
    E_n=[-(L_n-Z-a/n)-(2(2-Z)+3d)/n^2+2d/n^3]/
         (1-3/n+2/n^2).

For n>=8192 the proved length bound yields |E_n|<=502 n^(-4/3). Consequently

    B_n=1-D/(n-3)+4d/[n(n-3)]-4E_n/(n-3).

Since sum_{k=1}^5 k^-3+integral_5^infty x^-3 dx<29/24, D>1/6. Taking consecutive differences, the second term has increment >=D/n^2; the d-term changes by at most 64/n^3 in absolute value (subtract the two rational denominators); the two E terms contribute at most 5000 n^(-7/3). Hence

    B_(n+1)-B_n > n^(-2) [1/6-64/n-5000 n^(-1/3)] > 0
                   for n>=10^15.

The threshold is deliberately coarse. The exact range through 270 and the asymptotic increment from the earlier manuscript are unaffected. A complete answer still needs the finite bridge, a stronger effective third-order remainder if sought, and adjacent consecutive monotonicity. The exact beta-integral pair bound is a concrete starting point for sharpening the constants; merely decreasing the unsigned error does not prove consecutive adjacent increase.

## Reproduction and limitations

[Exact Python regression](../sims/mst_effective25.py) independently evaluates connectivity-polynomial MST expectations and the tree, unicyclic, birth, and pair bounds for n=4..60. It checks 171 exact rational inequalities: disjoint seed count, exponential complex-integral bound, uniform complex-integral bound. PASS through 60. The proof of the all-n bounds is analytic; the finite test is diagnostic, not its logical basis. The CFJIS PDF text and Gupta HTML were consulted; official PDF screenshot retrieval returned an error, but the proof here requires only CFJIS's stated first-order expansion. No Lean certificate or independent review is claimed; no verified original-solution count increment.
