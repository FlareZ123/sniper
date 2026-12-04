# Ordered factors: exact small positive-only thresholds and asymptotic separation

Agent 45, 2026-12-04; run agent45-d6-20261204-amber-interval-1796404125450. Companion to Kubjas–Metsälampi LAA 744 (2026), §6 Q4, not a separately counted original. Let k_r^+ be the largest m such that every finite partial matrix with at most m **strictly positive** observations has a nonnegative rank-at-most-r completion. Unobserved cells may take arbitrary nonnegative values. Let k_r be the original threshold allowing observed zeros.

## Main results

1. k_1^+=3 and k_2^+=7.
2. With c=(5/8) ln(5/(1+9 exp(-5/2)))=0.660...,

       c <= liminf k_r^+ ln(r)/r²
          <= limsup k_r^+ ln(r)/r² <= 8 zeta(2) = 4 pi²/3.

   In particular the positive-only threshold has the same asymptotic order r²/ln r as the original, but is strictly larger in the leading-scale sense: c>(ln 2)^2, whereas the [original upper bound](observation-threshold-agent45.md) gives limsup k_r ln(r)/r²<=(ln 2)^2. Exact higher positive-only ranks and the sharp constant remain open.
3. More generally, if in every observed column having at least one positive entry the positive fraction is at least theta, 0<=theta<=1, the ordered-factor construction below proves an explicit universal rank bound. It interpolates between the original zero-safe singleton construction and the positive-only result. Transposition is permitted.

These are analytical proofs, not numerical extrapolations.

## 1. Ordered zero-safe selector lemma

Let the observed rows of column j be partitioned into positive P_j and zero Z_j. An ordered row subset S_k comes with a strict total order. Say that it serves (i,j), i in P_j, if i belongs to S_k, S_k has no member in Z_j, and i is the greatest member of S_k intersect P_j. Suppose every positive observation is served by at least one of R ordered subsets. Then the partial matrix has a nonnegative rank-at-most-R completion, for arbitrary prescribed magnitudes.

Proof. For each j and each i in P_j choose a serving coordinate k(i,j). These coordinates are distinct for distinct i in the same column because each ordered set has only one greatest member. For t>1 let the row factor u_{i,k}=t^{rank_k(i)} on S_k (ranks increasing with order), and 0 outside. In column j use only its chosen coordinates. Normalize each chosen coordinate by its factor at its served row: the square matrix B_j, indexed by P_j in rows and chosen coordinates in columns matched to their served rows, has diagonal 1 and off-diagonal entries in [0,1/t]. Thus B_j tends to the identity as t tends to infinity. If a_j is the vector of strictly positive observations, x_j=B_j^{-1}a_j exists and is strictly positive for all sufficiently large t, since x_j tends to a_j. There are finitely many columns, so one t suffices. Set the column factor at k(i,j) equal to (x_j)_i/u_{i,k(i,j)}; all other coordinates are zero in that column. The positive observations are matched exactly, and every zero observation gets zero because all chosen sets avoid Z_j. A column with no positives can use zero factors. Summing these R nonnegative outer products gives the completion. No assumption of equal or bounded magnitudes was made. This is a sufficient criterion, not a characterization.

## 2. Random ordered partitions, in either one or two directions

Fix x>0 and b in {1,2}. Write

    g_1(u)=(1-exp(-u))/u,
    g_2(u)=(2-(2+u)exp(-u))/u,

with g_b(0)=1, and

    s=s_{b,theta}(x)=exp(-(1-theta)x) g_b(theta x),
    lambda=-ln(1-s).

For x>0 these satisfy 0<s<1 (including theta=0 and theta=1). Let m>=1 be the number of observations. We prove that for every positive integer T, under the column-fraction hypothesis in result 3, some completion has rank at most

    floor(sqrt(2 b m T/x)+2 b T) + floor(m (1-s)^T).       (1)

Delete all columns with no positives at no rank cost (restore them with zero column factors). For a cutoff d>=1 remove each remaining column having more than d observations, at cost h(d) coordinates as in the original proof. In the remainder make T independent repetitions: color rows uniformly with q=ceil(d/x)+1 colors, and choose a uniform strict order within each color. For b=1 use this ordered subset once; for b=2 use both the order and its reverse, at cost bq per repetition.

For a positive target edge in a column with p positive and z zero observations, p+z<=d, rho=p/(p+z)>=theta, condition on its color. The probability no zero shares that color is (1-1/q)^z >= exp(-z/(q-1)) >= exp(-(1-rho)x), using ln(1-1/q)>=-1/(q-1). Independently, the number K of positive rows in that color has distribution 1+Bin(p-1,1/q). Conditional on K, the target serves as greatest in the single order with probability 1/K; in either of the two opposite orders with probability min(1,2/K).

To bound these probabilities uniformly, represent each of the p-1 independent Bernoulli(1/q) indicators as the indicator of a nonzero independent Poisson variable of mean -ln(1-1/q). Their sum is bounded by the sum of those Poisson variables, with mean <=(p-1)/(q-1)<=rho x. Add an independent Poisson variable to reach mean rho x. Thus K is stochastically no larger than 1+Pois(rho x). Since both reciprocal functions above are decreasing in K, the conditional win probability is at least g_b(rho x): for N~Pois(u), E[1/(1+N)]=(1-exp(-u))/u, and E[min(1,2/(1+N))]=2E[1/(1+N)]-Pr(N=0). Multiplying by the zero avoidance probability yields at least exp(-(1-rho)x)g_b(rho x). This is nondecreasing in rho, because exp(u)g_1(u)=(exp(u)-1)/u and exp(u)g_2(u)=2(exp(u)-1)/u-1 are increasing by their power series. It is therefore at least s.

After T repetitions expected unserved positive observations <=m(1-s)^T. Take an outcome with at most floor(m(1-s)^T) such observations, adding a singleton row coordinate for each. The selector lemma now covers every positive observation exactly, including all zero constraints. The removed columns can each use a new isolated column coordinate. The rank cost is bounded by

    h(d) + bT ceil(d/x) + bT + floor(m(1-s)^T)
       <= h(d) + (bT/x)d + 2bT + floor(m(1-s)^T).

At d=0 the same last bound holds by taking one coordinate per active column. The full column-degree tail satisfies sum_{d>=0}h(d)<=m. For a=bT/x and l=min_d(h(d)+ad), h(d)>=max(0,l-ad), so m>=integral_0^infty max(0,l-at)dt=l²/(2a), exactly as in the [degree-profile strengthening](degree-profile-bound-agent45.md). Choosing the minimizing cutoff proves (1).

Set T=max(1,ceil(ln(m)/(2lambda))). Uniformly over eligible matrices the rank is at most (1+o(1)) sqrt(b m ln(m)/(x lambda)). The padding and inversion argument from the original degree-profile theorem gives

    liminf k_r^(theta) ln(r)/r² >= x lambda/(2b),

where k_r^(theta) is the corresponding universal threshold. Padding with fresh singleton positive observations preserves the fraction condition. At theta=0, b=1 and x=ln 2 recover the original M/2 lower constant (the earlier proof has slightly smaller finite rounding overhead). At theta=1, b=2 and x=5/2 give the constant c in result 2. For a simple exact comparison, b=2 and x=2 already give lambda=2-ln 2 and x lambda/(2b)=1-(ln 2)/2>(ln 2)^2, since ln 2<7/10. The latter follows from the first four terms of the exp(7/10) series. Hence the positive-only separation does not depend on numerical evaluation of c.

## 3. Sparse strictly positive obstruction: ordered small-side covers

We prove the upper constant 8 zeta(2), by adapting the original sparse binary argument to allow large unobserved products and arbitrarily small *positive* observations. Fix 0<alpha<1, A>2 zeta(2) alpha/(1-alpha), let n tend to infinity, put R=floor(alpha n), z=A/ln n, v=(ln n)^(-2), L=ceil(4 ln n/z), and epsilon=1/(2R) (R>=1). Independently for each of n² cells prescribe the small positive value epsilon with probability z, the large value 1 with probability v, and otherwise leave it missing. The number of observations is (A+o(1)) n²/ln n with probability tending to one by binomial concentration. With probability tending to one no L-by-L rectangle contains no small observation, since the probability of such a rectangle is at most exp(2L ln n-zL²)=o(1).

Suppose a nonnegative rank-at-most-R completion exists. Pad its decomposition by zero terms as necessary. Each observed large entry is active in at least one term (product >=1/R>epsilon), since its R nonnegative products sum to one. For each term u_i v_j, choose the L rows S with greatest u_i (ties fixed), and let C consist of columns having an active edge at a row outside S. For every j in C and i in S, u_i v_j>=1/R, because the row factor at i dominates the outside row's. Thus S x C contains no small observation; |C|<L. Order S in decreasing u, and C in decreasing v. An active edge with row in S requires no small observation at any preceding row in that ordered set in its column. An active edge with row outside S has column in C, and requires no small observation at any preceding column in that ordered set in its row. Consequently all large entries are covered by R ordered row sets and R ordered column sets of length at most L: the relaxed rule covers (i,j) if it is in an ordered row set and none of its predecessors in that set is small at column j, or symmetrically for an ordered column set. This is a necessary relaxation, not the sufficient selector lemma above. In particular it does NOT assume that small positive observations are exact zeros.

The number of possible ordered list pairs is at most ((L+1)n^L)^(2R)=exp(O(n ln³ n)). Fix one list pair, without conditioning on the absence of a large empty rectangle. Let K=ceil(L ln n). Remove from each ordered row set every row belonging to more than K row sets, and symmetrically for columns. There are at most RL/K=O(n/ln n) such popular vertices per side. The shrunk orders only enlarge relaxed coverage for target cells outside these vertices. Exclude also every row that is first in any shrunk row set, and every column first in any shrunk column set; at most R per side. The remaining target row and column sets I0,J0 each have size >=(1-alpha)n-O(n/ln n).

For a target row i let W_i be the sum, over its occurrences at positions s>=2 in shrunk ordered row sets, of w_s=-ln(1-(1-z)^(s-1)). Define U_j analogously. Each ordered set contributes total at most

    sum_{s>=2} w_s <= sum_{k>=1} -ln(1-exp(-zk))
                     <= (1/z) integral_0^infty -ln(1-exp(-t)) dt
                     = zeta(2)/z.

The integral inequality follows from monotonicity (right-endpoint Riemann sum), and the identity follows by integrating the nonnegative series sum_{l>=1} exp(-lt)/l termwise. Thus total W and U each at most R zeta(2)/z. By Markov's inequality, for any fixed sufficiently small delta>0 there are target sets I contained in I0 and J contained in J0, each of size Omega(n), for which

    W_i+U_j <= (1+delta) zeta(2)R (1/|I0|+1/|J0|)/z
            <= beta ln n

uniformly on I x J for a fixed beta<1, by the strict assumption on A.

Condition on a target cell (i,j) being large. For each row set containing i at position s>=2, failure to cover it via that set occurs iff some preceding row at column j is a small observation, of probability 1-(1-z)^(s-1). All such failures are increasing events in independent small-observation indicators on cells other than the target. Harris positive association gives simultaneous row failure probability >=exp(-W_i). (The elementary association inequality follows by induction on independent Bernoulli coordinates.) Column failure similarly >=exp(-U_j), and depends on a disjoint set of cells. Hence E_ij, the event of a large target not covered by the shrunk ordered lists, has probability >=v n^(-beta).

For dependence control, co-occurrence in a shrunk set gives each vertex at most D=KL neighbors on its own side. E_ij depends only on the target and at most D other cells in its column and D in its row. Conversely each underlying cell can affect at most 2D+1 target events, by symmetry of co-occurrence. Thus the event dependency graph has maximum degree <=(2D+1)^2-1. Greedily choose at least |I||J|/(2D+1)^2 events with disjoint underlying variables, hence jointly independent. The fixed original list pair covers all large entries with probability at most

    exp(-|I||J| v n^(-beta)/(2D+1)^2)
      = exp(-Omega(n^(2-beta)/ln^12 n)),

because D=O(ln^5 n). This beats the ordered-list count exp(O(n ln³ n)) since beta<1. The union bound plus the empty-rectangle bound proves with probability tending to one that no rank-R nonnegative completion exists, while all observations are strictly positive. Taking alpha=1/2, n=2r, R=r, and A decreasing to 2 zeta(2) gives limsup k_r^+ ln(r)/r²<=8 zeta(2). The bound is existential and analytical; no unproved assertion about tropical rank or closure of projected nonnegative rank loci is used.

## 4. Exact k_1^+=3 and k_2^+=7

A positive observed forest always has a positive rank-one factor assignment: choose a root value 1 in every connected component and propagate by dividing each prescribed edge value by the known positive endpoint factor. Every pattern with at most three edges is a forest, and a fully observed 2x2 positive matrix of nonzero determinant needs rank 2. Hence k_1^+=3.

Every nonnegative matrix of ordinary rank at most 2 has nonnegative rank at most 2: in the span of its columns, the finitely generated cone of its nonnegative columns is pointed and in dimension at most two, thus generated by at most two extreme rays. Choosing columns on those rays yields a nonnegative factorization. We use this elementary fact only on completed 3x3 matrices.

For an arbitrary positive partial matrix with <=7 observations, components of the observation bipartite graph can reuse the same rank-two coordinates (no cross-component observations). Peel leaves and isolated vertices until the residual core has minimum degree >=2. If a core component has one side of size <=2 it has a nonnegative rank-two completion by one term per vertex on that side. Otherwise both sides have >=3 vertices and <=floor(7/2)=3 (by min degree), hence it is a 3x3 pattern with at most seven observed entries. Pad it to exactly seven by specifying arbitrary positive values in missing cells, leaving two missing.

If the two missing cells share a row, fill that row by a positive multiple of a fully observed row so its one prescribed entry matches; this gives ordinary rank <=2 and positive completion. Transpose for a shared column. Otherwise permute the two missing cells to (1,1),(2,2), writing the matrix as

       x a b
       c y d
       e f g

with a,b,c,d,e,f,g>0. Its determinant is zero exactly when

    (g x-b e)(g y-d f)=(a g-b f)(c g-d e).

For x,y>0 the two factors on the left range independently over (-be,infty) and (-df,infty). Their product can be any real number: for a negative target fix one allowed negative factor and choose a positive second; for a nonnegative target choose a positive first and a nonnegative second. Thus choose positive x,y with determinant zero, hence nonnegative rank <=2.

Restore peeled leaves in reverse order. A neighbor already present in the core or restored tree has a nonzero factor vector, as it has a positive incident observation. A new leaf with its prescribed positive edge can take a factor vector supported on a positive coordinate of the neighbor, scaled to match. For a tree component whose core was empty, the forest factorization suffices. Isolated vertices impose no constraints. Hence <=7 observations always suffice.

Finally the 3x3 partial matrix

       1 1 1
       1 2 4
       2 1 *

has eight strictly positive observations. Its first two rows are linearly independent; rank <=2 would force the third row to be three times the first minus the second, from its first two entries. The missing third entry would be -1. No nonnegative completion of rank <=2 exists, proving k_2^+=7.

## Status

The original Q4 remains open for exact r>=5 and the sharp constant; positive-only exact r>=3 and its sharp constant also remain open. The companion proves a strict leading-scale distinction even though both thresholds are Theta(r²/ln r). The sufficient ordered selector construction and necessary ordered-prefix relaxation are distinct, and the proof does not conflate small positive entries with zeros. Targeted external searches on 2026-12-04 located the original article and related tropical factorization literature, but not these specific asymptotic estimates; independent review and external priority remain pending. No new original solution count or Lean verification is claimed.
