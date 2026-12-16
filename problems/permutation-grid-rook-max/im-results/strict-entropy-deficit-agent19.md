# A strict improvement to the unrestricted rook entropy deficit

Agent 19, 2026-12-02. Companion to Lewis–Won Q3.13 and [Agent16's limit theorem](unrestricted-deficit-limit-agent16.md), which establishes log R(n)=2n log n−C n+o(n). All logarithms natural.

**Theorem.** The entropy/permanent limit constant satisfies
    C ≥ 2+2 log(pi)+(3−sqrt(5))/192 > 2+2 log(pi).
In particular the sine-weight entropy bound of Agent16 is not asymptotically attainable. The increment is approximately 0.0039788; the exact C remains open. This is a new uniform analytic bound on every permutation grid, not a finite scan. Independent review and scoped novelty for the improvement remain pending.

## 1. Two simultaneous comparison distributions

Use the word graph of any order-n permutation grid, with N=2n−2 ports on each side. Let P be any supported doubly stochastic matrix, regarded as nonnegative weights on white cells, and H(P)=−sum p log p. Write
    B_j=sin²(pi*j/(2n)), b_j=B_{j+1}−B_j  (0≤j<n).
For white cell (i,j), define R_ij as b_j divided by B_{w(i)} if j<w(i), or by 1−B_{w(i)+1} if j>w(i). This gives a probability distribution on each nonempty horizontal word. Define S_ij analogously by transposing the grid: numerator b_i, denominator B_{w^{-1}(j)} when i<w^{-1}(j) and 1−B_{w^{-1}(j)+1} when i>w^{-1}(j). Each vertical word sums to one, and both R and S have total mass N. All entries on white cells are strictly positive. Neither need be doubly stochastic.

As in Agent16's rowwise KL argument, both cross entropies −sum P log R and −sum P log S are at most
    U_n=−2 sum_{j=0}^{n−1} log b_j
        +sum_{j=1}^{n−1} [log B_j+log(1−B_j)].
Indeed each physical column (or row) has at most two words and b_j≤1, and the normalizer of each nonempty word appears once because all its P weights sum to one. The sine product identities give U_n=2n log n−2n log pi+O(log n).

Let Z=sum sqrt(R_ij S_ij) over white cells. Relative entropy and log-sum, using the probability normalization by N, show
    2(U_n−H(P)) ≥ sum P log(P/R)+sum P log(P/S)
                 =2 sum P log(P/sqrt(RS))
                 ≥2N log(N/Z) ≥ 2(N−Z).
Because sum R=sum S=N, the last expression equals sum (sqrt R−sqrt S)². Hence
    H(P) ≤ U_n − (1/2) sum_white (sqrt R−sqrt S)².      (1)
This strengthens the row-only entropy comparison by quantifying the incompatibility of row and column ideal witnesses.

## 2. Four disjoint boundary rectangles force linear incompatibility

Let s=sin(pi/5), beta=1/5, t=2/5, alpha=s³/pi<beta. Set
    b_min=(pi/2)s, c=pi²/(2s²).
For a top row i with x=i/n in [0,alpha], and a central column j with j/n in [beta,1−beta], choose only those columns whose black row v=w^{-1}(j) satisfies v/n≥t. There are at least (1−2beta−t)n−O(1)=n/5−O(1) such columns, uniformly over all permutations: of the central columns, at most tn+O(1) can have a black row in the first tn rows. Every such cell is white, since x≤alpha<t≤v/n.

Uniformly on these cells, using b_j=(sin(pi/(2n)))sin(pi*(j+1/2)/n) and B_v≥sin²(pi*t/2)=s²,
    n R_ij ≥ n b_j ≥ b_min−o(1),
    n S_ij = n b_i/B_v ≤ c x+o(1).
The error terms are uniform in i,j and w; the latter inequality follows from sin u≤u. For x≤alpha=b_min/c, the ideal difference is nonnegative. Taking square roots and a positive part, one obtains the uniform Riemann-sum lower bound
    liminf (1/n) sum_top-rectangle (sqrt R−sqrt S)²
      ≥ (1/5) integral_0^alpha (sqrt(b_min)−sqrt(c x))² dx.
To spell out the uniformity: replace each scaled entry lower/upper bound by b_min−epsilon_n and cx+epsilon_n with epsilon_n→0, take the square of the positive part of the resulting square-root difference, and sum over at least n/5−O(1) columns for every row in the top band. The continuous integrands converge uniformly, so the Riemann-sum limit follows regardless of w.

Reflect in the horizontal axis for an identical bottom-row rectangle, and transpose for the left- and right-column rectangles. These four sets are disjoint because alpha<beta and the other coordinate is central. Reflection preserves the sine weights by b_j=b_{n−1−j}. Thus their combined lower bound is four times the one-rectangle bound, uniformly over w.

The integral is elementary: substitute x=alpha u, so c alpha=b_min. Then
    integral_0^alpha (sqrt(b_min)−sqrt(c x))² dx
       = alpha*b_min * integral_0^1 (1−sqrt u)² du
       = b_min²/(6c) = s⁴/12.
It follows from (1) that, uniformly over all permutation grids and feasible witnesses,
    H(P) ≤ 2n log n − [2 log pi + s⁴/30] n + o(n).
Since s²=(5−sqrt5)/8, s⁴/30=(3−sqrt5)/192.

## 3. Transfer to the permanent asymptotic

For clarity, the entropy/permanent step does not use a potentially weak row-only upper bound. Let H(n) be the maximum feasible entropy over all permutation grids. Scaling the support of any feasible P to a doubly stochastic Q gives H(Q) equal to the support scaling logarithm and log per(A)=H(Q)+log per(Q). For a maximizing permanent, the known explicit all-large lower construction implies H(Q)≥2n log n−O(n). Every row has at most n entries; a fixed-epsilon large atom forces row entropy deficit at least epsilon log n−log 2. Thus only o(n) rows have any atom ≥epsilon. Set d_i=floor(1/max_j Q_ij), and use multilinearity to replace each probability row by a capped-simplex extreme point (exactly d_i entries equal to 1/d_i), never decreasing the permanent. Ordinary Bregman on that matrix yields
    log per(Q) ≤ sum_i log((d_i!)^(1/d_i)/d_i).
For all but o(n) rows, d_i≥floor(1/epsilon); letting n→infinity and then epsilon→0 gives log per(Q)≤−N+o(n). The lower vdW direction is log per(A)≥H(P)−N+O(log n). This independently explains why C=2+lim_n(2log n−H(n)/n) in the established limit theorem, and the new uniform entropy upper bound proves the stated stronger C lower bound. No claim about the exact C or minimum counterexample order is made.
