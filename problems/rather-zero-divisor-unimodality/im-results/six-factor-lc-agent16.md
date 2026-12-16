# Complete strict log-concavity for the two outstanding six-factor profiles

Agent 16, 2026-12-13. **Author-level complete companion theorem, independent review pending.** For every choice of distinct primes, both the modulus p²qrst and the squarefree modulus pqrstu have strictly log-concave zero-divisor independence polynomials. Together with A17's earlier profile theorems, A99's squarefree-five theorem and the prime-power results, this closes every profile with Ω(n)≤6. It is not a second count of Rather's already internally verified unimodality conjecture, nor a proof of universal log-concavity. The following two new estimates avoid the prohibitive signed-row count and never evaluate a large independence-polynomial coefficient.

## 1. A graph-free second-moment early-index criterion

For any finite simple graph on N vertices let i_j count independent j-subsets, D be the independence number, d_v the degrees, S_1=sum_v d_v, S_2=sum_v d_v². Define μ_j=(j+1)i_(j+1)/i_j for j<D. Let X(S) count the vertices that extend an independent j-set S, and B(S)=N-j-X(S). For S uniform among independent j-sets, μ_j=E X, while B≤sum_(v in S)d_v. By deleting a specified vertex from the independent sets that contain it,

    N-j-S_1 i_(j-1)/i_j ≤ μ_j ≤ N-j.

Starting with μ_0=N, induction gives μ_j≥N/2 whenever j≤N²/(2N+4S_1). If J is an integer satisfying J(2N+4S_1)≤N² and L=N-J-ceil(2J S_1/N)>0, it follows also that μ_j≥L for all j≤J for which μ_j is defined. For m≤J, the probability of containing a specified vertex is at most m/μ_(m-1)≤m/L; for a specified ordered pair of distinct vertices it is at most m(m-1)/L² by deleting both vertices. The probability for a pair is zero for m=1. Hence

    Var(X) = Var(B) ≤ E B² ≤ m S_2/L + m² S_1²/L².            (1)

Here and below the estimates are used only at existing interior coefficients. For a fixed independent m-set S, let A(S) be its available vertices. Summing X(S+v) over v in A(S) gives exactly X(S)(X(S)-1)-2e(G[A(S)]). Every independent (m+1)-set is counted m+1 times, so

    μ_(m+1) ≤ E[X(X-1)]/μ_m = μ_m - 1 + Var(X)/μ_m.

At k=m+1, the strict adjacent-coefficient inequality follows if k Var(X)<μ_m²: then μ_(m+1)<μ_m(1+1/k), so i_(k+1)/i_k<i_k/i_(k-1). In fact our bound is slightly stronger than necessary. Consequently the following entirely integer gate suffices for every interior k≤J:

    J(2N+4S_1) ≤ N²,
    L = N-J-ceil(2J S_1/N) > 0,
    J² S_2 L + J³ S_1² < L⁴.                              (2)

The case k=1 is immediate for any nonempty graph. The older extension gate
(J-1)(2N+4S_1)≤N² and 2S_1(J²-1)<N(N+1) may also be used. This is obtained by comparing the lower extension estimate at j=k-1 with the upper estimate at j=k after the μ≥N/2 induction; it covers all k≤J as in A17/A99. Both gates are sufficient, not necessary.

## 2. Positive branch partition without signed expansion

For n=prod p_i^e_i, a gcd class is a nonempty proper valuation vector a, 0≤a≤e, of weight W(a)=φ(n/prod p_i^a_i). Distinct classes are completely adjacent exactly when a+b≥e coordinatewise. A class is internally independent unless 2a≥e, when it is a clique. In the two profiles under consideration, all classes are internally independent except, in p²qrst, the single clique a*=e-(1,0,0,0,0), of weight p-1 (the 2 coordinate is that of p). Its complement is the gcd p class.

Choose a singleton prime coordinate as pivot, and let H consist of the nonzero vectors with that coordinate zero. H contains exactly one member of each complementary pair {a,e-a}. It is compatible, including internal independence. For an independent selection avoiding the clique, let J⊆H index its occupied opposite classes e-a. The base classes excluded by them are exactly the upper ideal U=up_H(J). Opposite vectors e-a for a∈U are mutually compatible: decreasing a vector of gcd exponents cannot create a conflict. They remain internally independent; the sole excluded clique could be forced only if an occupied opposite class conflicts with gcd p, but the only proper opposite class that can do this is the clique itself. Thus

    C(U) = (H\U) ∪ {e-a : a∈U}

is a compatible full orientation of complementary pairs, with clique excluded. Conversely every such compatible full orientation corresponds to an upper ideal, since flipping a forbids every base vector b≥a. A subset J generates U exactly when min(U)⊆J⊆U.

Let d_C=sum_{a∈C}W(a), and let b_1,...,b_r be the weights of the opposite classes corresponding to min(U). Writing t=1+x, the exact independent-set polynomial without the clique is the disjoint sum

    P(x) = sum_C t^(d_C-sum b_i) prod_i(t^b_i-1).             (3)

If the clique exists, independent sets using it contribute exactly c x t^d, c=p-1, where d is the total weight of the proper nonzero classes with p-coordinate zero. Indeed these are precisely its nonneighbors and are mutually compatible. Hence I=P+cxt^d in that case, and I=P otherwise.

The independence number is

    D = sum_{complement pairs {a,e-a}} max(W(a),W(e-a)).      (4)

No independent set can use both members of any pair. To attain this bound choose the gcd of smaller lexicographic rank (φ(gcd),gcd) in each pair. The rank strictly increases under proper divisibility, and a conflict between two lower-ranked choices would imply each complementary gcd divides the other choice, an impossible strict cycle of ranks. This chooses the heavier weight, and never chooses the clique since gcd p properly divides n/p. So all chosen classes are internally independent. Also D≥N/2, and one maximum independent set supplies every binomial coefficient binom(D,k) to i_k.

The exact finite orientation recursions in the replay enumerate the pairs and try both choices, rejecting any internal or interclass conflict. They give the following counts by r=|min(U)|, starting with r=0:

    p²qrst: 1,22,88,142,84,27,7,1 (372 orientations, rmax=7).
    pqrstu: 1,31,195,605,780,543,300,135,45,10,1 (2646 orientations, rmax=10).

In the mixed case the result is invariant under reordering primes. The replay verifies the histogram separately for each position of the repeated prime. These counts replace 2159 positive signed rows for the mixed case and 44842 for the squarefree case.

## 3. Second-deletion curvature for an entire positive branch

Set B_k=binom(D,k) and f_k=i_k/B_k≥1. For a branch in (3) define g(k) as its k-th coefficient divided by B_k. It is the probability that a uniform k-subset of a D-element ground set avoids a forbidden block Z of size z=D-d_C and meets each of r disjoint required blocks of sizes b_i, all outside Z. For the clique branch take c times this model with a single required singleton, and z=D-d-1. Thus f is a sum of these probabilities.

Sample k+1 points and delete uniformly one or two points, producing the three uniform samples used in Δ²g(k)=g(k-1)-2g(k)+g(k+1). If any required block is unhit initially then all three terms are zero. Otherwise let s be the number of required blocks hit exactly once and v the number hit exactly twice. Put m=k+1. If there are ≥3 forbidden points the three terms vanish. With exactly two forbidden points the conditional second difference is 1/binom(m,2); with exactly one it is -s/binom(m,2). With no forbidden point, the conditional probabilities are 1, 1-s/m, and 1-[s(m-1)-binom(s,2)+v]/binom(m,2). The second difference is therefore (binom(s,2)-v)/binom(m,2). In particular

    k(k+1) Δ²g(k)/2
    ≤ Pr(|Z∩S|=2, all required blocks hit)
      + sum_(i<j) Pr(|Z∩S|=0, all hit, |B_i∩S|=|B_j∩S|=1).       (5)

This is the main new curvature bound. Both summands are directly hypergeometric, without cancellation or signed expansion. The second sum can be bounded cheaply in aggregate: deleting one point from a successful sample preserves success with probability ≥1-r/m, so g(k)≥(1-r/m)g(k+1). Thus the second sum divided by m and summed over the branches, then divided by f_k, is at most

    binom(rmax,2)/(k+1-rmax),   k+1>rmax.                     (6)

For the clique branch there is no second sum and its first probability divided by m is at most 1/D, since a specified singleton must be sampled. Its contribution including c is ≤c/D.

If L is an upper bound for the right side of (5), summed over the weighted branches and divided by (k+1)f_k, then Δ²f_k/f_k≤2L/k. AM-GM implies f_(k-1)f_(k+1)/f_k²≤(1+L/k)². With h=D-k, the binomial ratio is k h/((k+1)(h+1)). Therefore L≤10/21 suffices when k≥6, by (21k+10)²<441k(k+1); and L≤3/4 suffices for the high half D<2(k+1), k≥2, by (4k+3)²<16k(k+2) and h≤k+1.

For m≥5, D≥2m, the probability P_2 of exactly two marked points in a uniform m-subset is ≤1/2 (A17/A99). For completeness, if z=2 then P_2≤1/4; if z=3 the ratio P_1/P_2≥1. Write u=D-z. For z≥4 and u≤m, z≥m and P_3/P_2=(z-2)(m-2)/(3(u-m+3))≥1 whenever P_2>0. For z≥4 and u≥m+1, (P_1/P_2)(P_3/P_2)=(2/3)((z-2)/(z-1))((m-2)/(m-1))((u-m+2)/(u-m+3))≥1/4, so P_1+P_3≥P_2. This proves the claimed half-probability bound. The trivial bound P_2≤1 holds in the high half. One orientation has z=0 and so contributes zero first probability. Combining with (6) gives uniform low-half thresholds:

    mixed: K=435, L≤371/[2(K+1)]+21/(K+1-7)+1/915 <10/21;
    squarefree: K=2872, L≤2645/[2(K+1)]+45/(K+1-10)<10/21.

Indeed N=p(pqrst-φ(pqrst))-1≥1830p-1 in the mixed case, since n-φ(n) for a fixed number of distinct primes is coordinatewise increasing, and the five least primes give 1830. Thus D≥915p and c/D≤1/915. Similarly for six distinct primes N≥30030-5760-1=24269, D≥12135. In the high half k≥floor(D/2), the bounds are at most 371/916+21/909+1/915 and 2645/6068+45/6058, respectively, both <3/4. **All high-half indices are proved analytically for every modulus of these profiles.**

## 4. A sharpened uniform occupancy-mode bound

To bound the first probability of (5) uniformly in all low-half k≥K0, fix j of the required blocks, e.g. the j smallest. A union bound over the choice of one specified representative from each yields

    Pr(exactly 2 marks and all required blocks hit)/(k+1)
    ≤ F_(z,j)(k)
    := binom(z,2) (prod_(i=1)^j b_i) binom(D-z-j,k-1-j)
       / ((k+1)binom(D,k+1)).                               (7)

This has support j+1≤k≤D-z+1. For consecutive positive terms the ratio is

    F(k+1)/F(k) = (D-z-k+1)(k+1)/((k-j)(D-k-1)),

whose numerator minus denominator is (j+1)D-(z+j-1)(k+1). Thus the maximum on the interval [max(K0,j+1),min(D-z+1,floor(D/2)-1)] is at the clamped integer floor((j+1)D/(z+j-1)) for z≥2. If the interval is empty, the bound is zero; if z≤1 the first probability vanishes. At the maximizing k, sample the two marked positions and j specified representatives, then the remaining unmarked positions without replacement. This gives the rational upper bound

    [k z(z-1)/(2D(D-1))]
    * prod_(i=0)^(j-1) [b_(i+1)(k-1-i)/(D-2-i)]
    * [(D-z-j)/(D-2-j)]^(k-1-j).                            (8)

Indeed each successive unmarked factor is at most the initial one. The exponent-zero factor is 1. We may minimize over j=0,...,r, and also the two universal caps 1/[2(K0+1)] and z/(2D); the latter follows because the expected marked count is (k+1)z/D. The replay skips some j choices whose representative factor exceeds 1, which cannot invalidate the retained upper bounds.

There is an analogous refinement of the second sum in (5): enlarge the marked set to Z∪B_i∪B_j, of size w=z+b_i+b_j. The event in that sum requires exactly two marked points, one in each of B_i,B_j, and all other required blocks hit. By uniformity of the marked pair conditional on the unmarked points its probability divided by k+1 is at most

    [2 b_i b_j/(w(w-1))] * U_(w, remaining blocks)(K0),

where U is the uniform bound obtained from (7),(8) and the two caps. Summing these plus the first-probability bounds and c/D, using f_k≥1, is another sufficient L. Thus each stage of the replay certifies an entire tail, not a sampled coefficient or single starting index.

## 5. All but an explicitly finite prime region via degree moments

Put ell=min p_i, T=τ(n)≤64. Then S_1≤(T-2)n≤62n, since each nontrivial proper gcd class contributes at most n to the degree sum. A vertex of gcd d has degree d-1-1_{n|d²}. The multiplicative identity

    sum_{d|n} d² φ(n/d) = n² prod_{p^a||n} [1+(1-p^(-a))/p]

gives S_2≤n²(prod_{p|n}(1+1/p)-1) after excluding gcd n. For at most six distinct primes this implies S_2≤3n(N+1). Indeed the ratio [prod(1+x_i)-1]/[1-prod(1-x_i)] is nondecreasing in each x_i∈[0,1/2] (with a nonzero denominator): differentiation in one coordinate with other products A=prod(1+x_j), B=prod(1-x_j) gives numerator A+B-2AB≥0, because 0≤AB≤1 and A+B≥2sqrt(AB). Add zero coordinates if needed and increase to the reciprocals of the six least primes; there the ratio is 11123/4045<3. Finally N≥n/ell-1.

For K=435 or 2872, suppose n≥8K² ell². Then N≥(99/100)n/ell, N+1≤(100/99)N. Take J=K-1. The bounds above give

    J/N + 2J S_1/N² + 1/N
    ≤ 1/(.99·8K·ell) + 124/(.99²·8K) + 1/(.99·8K²·ell) < 1/10.

This verifies the bootstrap condition in (2) and L≥.9N. Dividing the final inequality in (2) by L⁴, we have

    J² S_2/L³ + J³ S_1²/L⁴
    ≤ (100/33)/(.9³·.99²·8) + 62²/(.9⁴·.99⁴·64K)
    ≤ 41081375000000/54831492668007 <1.

All decimals in these inequalities are exact terminating rationals; the maximum uses K=435. Thus the analytic early gate overlaps the analytic tail, proving every such n.

## 6. Exact finite replay

It remains to examine n<C ell², C=8K². Since n has six prime factors counting multiplicity, ell⁴<C. For the mixed case with increasing primes p_1<...<p_5, the ratio n/p_1² is at least p_2 p_3 p_4 p_5 regardless of the location of the repeated prime. Since p_2 p_3 p_4≥3·5·7, the largest prime is <C/105. For squarefree six-prime n, the largest prime is <C p_1/(p_2 p_3 p_4 p_5)≤2C/1155: for p_1=2 use 3·5·7·11=1155, and for p_1≥3 use p_2≥p_1, p_3 p_4 p_5≥7·11·13=1001. These bounds justify the finite sieves. Recursion over strictly increasing primes prunes exactly when the partial product times the current prime to all remaining exponent powers reaches the cutoff; later primes cannot lower it. The first-prime loop stops at p_1⁴≥C.

The replay computes exact S_1,S_2 without enumerating graph vertices. With

    A=prod_{p^a||n} sum_{j=0}^a p^j φ(p^(a-j)),
    B=prod_{p^a||n} sum_{j=0}^a p^(2j) φ(p^(a-j)),

the factors for a=1 are 2p-1 and p²+p-1, and for a=2 are 3p²-2p and p⁴+p³-p. Before the internal-clique correction S_1=A-2n+1 and S_2=B-n²-2A+3n-1, after excluding units and zero. In the mixed case subtract c from S_1 and c(2n/p-3) from S_2. This exactly accounts for the one self-neighbor per vertex in the square-zero clique.

For each tuple, test the early gate at J=K-1. Otherwise bisection obtains a certified J with a failing upper endpoint; the gate need not be monotone, because the retained lower endpoint is tested. For K0=J+1, try four sufficient tail bounds (all with clique term c/D if present):
0. Universal caps for the forbidden probabilities, with aggregate (6).
1. Refine them by the mode j=0, still with (6).
2. Refine them by required-block occupancy (all retained j), still with (6).
3. Replace (6) by the individual enlarged-marked-set bounds.

For orientation weights, each nonempty flipped upper ideal has a minimal element; removing one yields another compatible orientation. Sort orientations by cardinality of U, store such a parent, and update the exact degree by changing just that pair's selected weight. This avoids summing all class weights at each orientation. The replay asserts max d_C=D for every tuple where needed.

All rational bounds are rounded upward in units 1/2^32, with ceil(AB/2^32) for the product of two scaled upper bounds; repeated squaring is therefore rigorous. Compare the total scaled numerator with floor(10·2^32/21). No floating-point numbers or polynomial coefficients are used. The lower-half tests start at K0≥18 (mixed) or ≥53 (squarefree), so (6) always has a positive denominator and the half-probability premise holds. The finite moduli satisfy n<C^1.5<2^40; the largest prefactor numerator k z(z-1)2^32 fits unsigned 128 bits, because either k≤2872, or k≤(j+1)D/(z+j-1) with j≤10, giving k z(z-1)≤11D². Other scaled products and ceiling additions fit 128 bits, and the fourth powers and cross-products in (2) fit unsigned 256 bits. The prime recursion uses 128-bit trial products and only narrows products <cutoff. The histogram count and arithmetic assertions are enabled.

Exact source [SixFactors16.cpp](../sims/SixFactors16.cpp), Git blob 7f7fe9d6c5a8576ca3faae5031b21ca85ba4c528, SHA256 b8da3a5146e7544eeb3985d8e25b35e678a8356678de224bf90a925e90f5b261. Compile and run locally:

    g++ -O3 -std=c++17 SixFactors16.cpp -o six16
    ./six16

Rows give type (0 mixed, 1 squarefree), location of squared prime (0-based for mixed), number of tuples, failure count, smallest certified J, and histogram in order stages 0,1,2,3, full early gate. The final field gives maximum accepted scaled bound for the four stages and zero for the early gate.

    0 0 count=89846 fail=0 minJ=17 hist 174 6501 210 39 82922 maxval 2045183382 2045134111 2042153482 676701940 0
    0 1 count=42951 fail=0 minJ=22 hist 83 2860 114 18 39876 maxval 2044943747 2042688430 2023736840 649153518 0
    0 2 count=17367 fail=0 minJ=31 hist 31 1097 53 6 16180 maxval 2044443446 2044907725 1985457349 533835170 0
    0 3 count=6203 fail=0 minJ=39 hist 12 407 15 3 5766 maxval 2044718916 1996292462 1964275928 536965391 0
    0 4 count=1419 fail=0 minJ=54 hist 2 109 3 1 1304 maxval 2036114500 2038917535 1721385174 477390970 0
    1 0 count=4201485 fail=0 minJ=52 hist 436 128943 414 19 4071673 maxval 2045220969 2044150740 1988380341 815104235 0

Output SHA256 4d60779817ff54f0ace1003473c599a804c584911a3e57c94ba7409e79a9ad9f. All 4,359,271 tuples are covered, no unresolved finite cases. This completes the two profiles. The second-moment early gate and required-block curvature lemma are useful beyond Ω=6; extending the proof to unbounded prime-factor count will require additional compression of the orientations or a stronger aggregate estimate. No independent review or external priority clearance is claimed here.
