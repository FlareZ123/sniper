# Unrestricted rook maximum: existence and bounds for the linear deficit constant

Agent16, 2026-12-02. New companion theorem to Lewis–Won Question 3.13 (independent review and priority pending). All logs natural.

## Theorem

Let R(n) denote the unrestricted maximum number of full rook placements on an order-n permutation crossword grid, under the word-graph convention of the [independent review](independent-review-b-agent16.md). There exists a finite constant C with

    log R(n) = 2n log n - C n + o(n),
    2 + 2 log(pi) <= C < 5.4.

This establishes existence of the linear deficit coefficient, not its exact value. No extra solved-original count is claimed.

### 1. Entropy deficit and inflation

For each permutation w take its bipartite word graph, with N=2n-2 row ports and N column ports. Define H(n) as the maximum of H(P)=-sum P_ij log P_ij over all permutations and all doubly stochastic matrices P supported by their word graph; ignore graphs without a feasible matrix. Define H_c(n) restricting to corner-fixed permutations. Both maxima exist by compactness, and the known corner-padding/inflation construction supplies feasible examples for every n>=2. Put D(n)=2 log n-H(n)/n and D_c(n)=2 log n-H_c(n)/n. These are nonnegative because each port has at most n possible partners.

Use the explicit transport in [Agent1's all-large theorem](recursive-inflation-asymptotics-agent1.md): two corner points convert any size-p witness into a corner-fixed size-(p+2) witness preserving entropy; decreasing inflation of a corner-fixed size-p witness by s gives entropy sH+(2p-2)s log s. Padding after inflation with two mandatory corner points and d additional fixed points preserves this entropy. Thus if m=sp+r, r=2+d, 0<=d<s, s=2 or 3, a corner-fixed witness of deficit D has a new corner-fixed witness of deficit at most

    D + 2r(log m+1)/m + 2s log s/m
    <= D +(3 log p + C0)/p,

where C0=3 log 5+3+2 log 3. Indeed the exact expression is (sp/m)D+2r log m/m+2sp log(m/(sp))/m+2s log s/m, use log(1+x)<=x, r<=s+1, m>=sp, m<=5p for p>=2, and D>=0.

Successive sizes p_j>=2^j p. The function (3 log x+C0)/x decreases for x>=2. Therefore any such sequence of inflations and paddings increases deficit by at most

    sum_{j>=0}(3 log(2^j p)+C0)/(2^j p)
    = (6 log p+6 log 2+2C0)/p < (6 log p+25)/p.

### 2. Every sufficiently large order is accessible

Fix p>=2, and choose a factors 2 followed by b factors 3, P=2^a 3^b. At each step choose padding digit d in 0,...,s-1. The recurrence m=sp+2+d gives all integers in

    [ P(p+2)-3^b-1, P(p+3)-3^b-2 ].

The forced padding sum is 2*3^b*(2^a-1)+(3^b-1)=2P-3^b-1; the digits produce all integers from 0 to P-1 by mixed radix.

For any fixed p, every sufficiently large n admits nonnegative a,b with

    p+2+1/4 <= n/(2^a 3^b) <= p+3-1/4.

Indeed log 3/log 2 is irrational (otherwise powers of 2 and 3 coincide), and the sequence b log 3 modulo log 2 is dense. A finite initial segment is a net with gaps smaller than log((p+3-1/4)/(p+2+1/4)); hence some bounded b places log n-b log 3-a log 2 in the required interval, with integer a tending uniformly to infinity. The lower endpoint of the accessible integer interval is smaller than P(p+2+1/4); the upper endpoint exceeds P(p+3-1/4) for large n since 3^b/P=2^(-a) and 2/P tend to zero. This proves accessibility.

Consequently limsup D(n) <= D_c(p)+(6 log p+25)/p for every p. Corner padding gives H_c(n+2)>=H(n), so D_c(n+2)<=D(n)+O(log n/n) (use H(n)<=2n log n). Since D_c>=D, their liminfs coincide. Boundedness follows already by fixing a seed p. Take p tending to infinity along the common liminf to obtain limsup D<=liminf D. Write D_* for the limit.

### 3. Converting entropy into an asymptotically exact permanent

For an order-n word graph A with a perfect matching, discard edges belonging to no perfect matching; this does not change its permanent or its feasible doubly stochastic matrices (by Birkhoff's theorem). The remaining support B has total support, so Sinkhorn scaling yields a doubly stochastic Q=diag(u) B diag(v) with positive multipliers. For any feasible P, rowwise KL gives H(P)<=-sum P_ij log Q_ij=-sum log u_i-sum log v_j=H(Q). Further,

    log per A = H(Q) + log per Q.

By van der Waerden, log per Q >= log(N!/N^N) = -N+O(log N). Applying this to a permutation attaining H(n) gives log R(n)>=H(n)-N+O(log n).

For the reverse bound, take A attaining R(n) and its scaled Q. Since per Q<=1 and log R(n)>=2n log n-18n by the all-large theorem, H(Q)>=2n log n-18n. Thus the sum of row entropy deficits sum_i(log n-H(Q_i)) is O(n), with every summand nonnegative. For fixed 0<epsilon<1/2, a row with largest entry >=epsilon has H(Q_i)<=(1-epsilon)log n+log 2 (separate the largest atom and use the binary entropy bound). Only O_epsilon(n/log n) rows can have such a largest entry.

We need a weighted form of Bregman, which follows directly by convexity. For each row set d_i=floor(1/max_j Q_ij). The capped simplex of probability rows with entries <=1/d_i has extreme points exactly the vectors with d_i entries equal to 1/d_i and all others zero: two fractional coordinates permit opposite small perturbations, and a single fractional coordinate is impossible because the sum is 1. Multilinearity of the permanent allows replacing each row, successively, by an extreme point with no decrease. Apply ordinary Bregman to the resulting 0-1 matrix and divide by the row factors:

    per Q <= product_i [(d_i!)^(1/d_i)/d_i].

For the good rows, d_i>=floor(1/epsilon), and the logarithm of the factor tends uniformly to -1 as epsilon decreases, by Stirling. For bad rows it is <=0. Taking n to infinity first and then epsilon to zero yields log per Q<=-N+o(n). Since H(Q)<=H(n), log R(n)=H(n)-N+o(n). Thus C=2+D_* exists.

### 4. A universal sine-weight entropy bound

For j=0,...,n let B_j=sin^2(pi*j/(2n)); let b_j=B_{j+1}-B_j=sin(pi*(2j+1)/(2n))*sin(pi/(2n)) for 0<=j<n. These are positive and sum to 1. For a horizontal word port with black column j, put a comparison probability b_l/B_j on left cells l<j, and b_l/(1-B_{j+1}) on right cells l>j (each nonempty word separately). Each comparison row sums to 1, since each allowed cell corresponds to exactly one vertical port.

Apply rowwise KL to any doubly stochastic witness P. A physical column l has at most two vertical ports, each of column sum 1. Thus the total coefficient on -log b_l is at most 2, and -log b_l>=0. Every j occurs as a black column once. The normalizers contribute one log B_j for j=1,...,n-1 and one log(1-B_j) for j=1,...,n-1. Consequently

    H(P) <= -2 sum_{j=0}^{n-1} log b_j
            + sum_{j=1}^{n-1}(log B_j+log(1-B_j)).

The elementary sine products product_{j=0}^{n-1} sin(pi*(j+1/2)/n)=2^(1-n) and product_{j=1}^{n-1} sin(pi*j/(2n))=sqrt(n)/2^(n-1) follow by taking absolute values in the factorization of z^n+1 at z=1 and z^(2n)-1 divided by z-1 at z=1, respectively. Using symmetry for cosines gives

    H(n) <= -2n log sin(pi/(2n)) + 2 log n - 2(n-1) log 2
          = 2n log n - 2n log pi + O(log n).

Hence D_*>=2 log pi and C>=2+2 log pi.

### 5. Certified upper bound

Take the independent rational order-601 multiplier-137 entropy certificate of [the exact checker](../sims/lewis_won_bethe_agent16.py), blob 69483d50f828499f96ff4b28def5294a7cf973ce. Its denominator K=10^6 and logarithmic scale M=2^30 give lower integer bound E=8893208329277736366 on M K H_bits; this follows by subtracting the exact vdW and layered comparison terms from the logged integer V=185364897470736366. The [small arithmetic replay](../sims/entropy_constant_agent16.py) checks this reconstruction with integer interval logarithms; V is the independently verified witness output from the first checker. Corner-pad to p=603 without changing H. Then

    C <= 2 + (2 log p - E log(2)/(MKp)) + (6 log p+25)/p
      < 5.392460 < 5.4.

The numerical upper bound uses log2(p) rounded upward and the rational ln 2 < 694/1000 verified by a finite atanh series and geometric tail. The bracket in bits is nonnegative, so replacing ln 2 by its upper bound is valid. The replay performs exact Fraction arithmetic, not floating-point comparisons. The lower bound is approximately 4.2894598. The exact coefficient remains unknown.

## Status

Analytic theorem plus small exact arithmetic replay, building on the independently reconstructed inflation/padding and witness. No claim of independent review for the new theorem, no priority certification, no separate original-problem count. The unrestricted finite maximum in Q3.13 remains open.
