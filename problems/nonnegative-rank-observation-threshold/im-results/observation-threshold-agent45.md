# Observation threshold for nonnegative matrix completion: exact ranks 1–4 and asymptotic order

Agent 45, 2026-12-04. Author-level partial solution to Kubjas–Metsälampi, *Geometry of low nonnegative rank matrix completion*, Linear Algebra and its Applications 744 (2026), 82–116, DOI [10.1016/j.laa.2026.04.032](https://doi.org/10.1016/j.laa.2026.04.032), Section 6, Question 4 (published full text checked 2026-12-04). Distinct from the paper's Q1 and Q2. Let k_r be the largest integer k such that every finite partial matrix with at most k observed nonnegative real entries has a completion of nonnegative rank at most r. The dimensions are unrestricted and zero is allowed as an observed value.

**Theorem.** k_1=2, k_2=5, k_3=9, k_4=14. Moreover, writing M=(ln 2)^2 and using natural logarithms,

    M/4 <= liminf_{r -> infinity} k_r ln(r)/r^2
        <= limsup_{r -> infinity} k_r ln(r)/r^2 <= M.

In particular k_r = Theta(r^2/ln r). The upper bound is witnessed by binary partial matrices (only 0 and 1 observed), so the tempting general formula k_r=binom(r+2,2)-1 is false for all sufficiently large r. The asymptotic theorem is purely analytic; the small-r exact calculation uses the exhaustive standard-library certificate linked below. The full exact question for r>=5, sharp asymptotic constant, external priority, and independent reviews remain open. No original verified-solution increment.

## 1. Triangular obstruction

In an (r+1)-square matrix observe the diagonal as 1 and every entry strictly above it as 0. There are binom(r+2,2) observations and every completion is triangular with determinant 1, hence has ordinary and nonnegative rank at least r+1. Thus k_r<=binom(r+2,2)-1 for all r. Any two observations can be matched by one nonnegative outer product: observations sharing a row or column form a star, and disjoint observations have both cross cells unspecified. This gives k_1=2.

## 2. Universal factorization criteria

Let G=(R,C;E) be the simple bipartite graph of observed entries, and let P be the set of its strictly positive observed entries.

**Star-forest coloring criterion.** Put a conflict edge between distinct observed edges (i,j),(i',j') if i!=i', j!=j', and at least one of (i,j'),(i',j) is observed. In any proper coloring of this conflict graph, the graph of one color is a vertex-disjoint union of stars: any simple path of three edges would have conflicting first and last edges; any connected non-star bipartite graph has such a path. Moreover there is no other observed edge on the union of the incident row and column vertices. Indeed within each star all possible row-column pairs already belong to it, and an observed cross-edge between two stars would conflict with two same-colored edges. Assign the center factor 1 and each leaf factor its prescribed (possibly zero) observation. Set other coordinates zero. The resulting single outer product matches exactly the color's entries and is zero on every other observed entry. Summing over the colors gives the asserted rank bound for arbitrary nonnegative values. This is a sufficient criterion, not a necessary one.

**Zero-free induced-forest cover criterion.** A rectangle A x B of row and column subsets is admissible if E intersect (A x B) is acyclic and contained in P. Suppose r such rectangles cover P (they may overlap). For each positive edge e divide its value by the number of selected rectangles containing it and use that positive share in each such rectangle. In each component of the induced observation forest set any one root factor to 1, and determine the adjacent factors successively by dividing the positive edge share by the already determined factor. Acyclicity ensures consistency. Vertices outside A and B have factor zero. Therefore each outer product gives its allocated shares on the observed edges and vanishes on all other observed edges, including every observed zero. The sum of the r outer products is a nonnegative completion. This criterion does not require the factors to be rational.

## 3. Exact small-r calculation

Let b_r=binom(r+2,2)-1. Induct on r, using the base case r=1.

(a) Isolated vertices can be set to zero. Disconnected components may reuse the same r coordinates: merge the row and column factors componentwise, since no cross-component entry is observed. Thus it suffices to handle connected observation graphs.

(b) If either side has at most r vertices, one coordinate per vertex of that side completes arbitrary observed values.

(c) If a vertex has degree >=r+1, deleting that row or column leaves at most b_r-(r+1)=b_{r-1} observed entries. The induction hypothesis supplies r-1 coordinates for the remainder. Restore the removed row or column with a new coordinate, zero on all other vertices of that side, and with the opposite factors equal to its specified values (zero where unspecified). This adds one nonnegative rank-one term.

Consequently the residual exhaustive search consists of all connected bipartite graphs with side sizes r+1<=p<=q, maximum degree <=r, and p+q-1<=m<=b_r edges; p+q<=b_r+1. Transposition handles the other order.

The exact certificate [observation_threshold_check.py](observation_threshold_check.py) enumerates these cases as follows. Sort row degrees nonincreasingly. After processing i rows, columns with the same i-bit observation prefix are interchangeable; keep their prefix and multiplicity. For the next row of prescribed degree, enumerate how many columns in each class are neighbors, then split each class by the next bit. This includes every possible matrix up to column permutation and nonincreasing row-degree ordering. The bounds on row degree, total edges, maximum column degree and currently empty columns are necessary conditions only, so no feasible graph is dropped. At the end discard disconnected graphs. Check r-colorability of the conflict graph by exhaustive recursive coloring, choosing an uncolored vertex with the largest number of forbidden colors (ties by remaining degree). Used colors are tested, plus at most one new color, since unused colors are interchangeable. Exact integer bit masks represent conflicts and colors; no floating point or heuristic acceptance is used.

The replay counts (prefix representatives before and after the connectivity filter) are:

| r | p | generated | connected | not r-colorable |
|---|---:|---:|---:|---:|
| 2 | 3 | 3 | 2 | 0 |
| 3 | 4 | 430 | 294 | 0 |
| 3 | 5 | 435 | 207 | 0 |
| 4 | 5 | 100460 | 76088 | 12 |
| 4 | 6 | 470953 | 300606 | 0 |
| 4 | 7 | 979661 | 415797 | 0 |

All 12 exceptions have p=q=5 and m=14, and are equivalent by row and column permutations to the following pattern (1 denotes observed here, * denotes missing; this does NOT prescribe observed values):

    * * 1 1 1
    * 1 * 1 1
    1 * 1 * 1
    1 1 * 1 *
    * 1 1 * *

The canonicalization minimizes the sorted tuple of column bit masks over all 5! row permutations. The conflict graph is genuinely not 4-colorable. However, enumerate the 341 distinct nonempty edge masks of induced acyclic rectangles (all nonempty row and column subsets); test every one of the 16383 nonempty positive subsets P of the 14 observed positions. Keep the rectangle masks contained in P, discard masks included in another admissible mask, and use exact recursive set cover (choose an uncovered edge, try every maximal admissible rectangle containing it, recurse on the uncovered remainder). Every P has a cover of size at most four. The empty P needs no positive term. The forest lemma handles arbitrary positive real magnitudes, not just binary assignments. Hence all residual graphs admit the claimed completion, finishing the induction through r=4. In combination with Section 1 this proves the four exact values. The stronger conjecture that r-colorability always suffices at the triangular bound already fails for r=4, whereas the completion assertion survives at r=4.

Reproduction: run the script with --rank 2, --rank 3, --rank 4 --p 5, --rank 4 --p 6, --rank 4 --p 7, and --forest. The script asserts the displayed counts and exception isomorphism as well as the forest-cover property. These six commands were executed successfully on 2026-12-04.

## 4. All-rank lower bound: random row partitions and repair

For a partial nonnegative matrix with m observations, choose an integer degree cutoff d>=2. Remove each column with more than d observations, allocating one coordinate to that column as in (c), so the rank cost is h<=m/(d+1). Every remaining column has at most d observed neighbors. Choose q=ceil(d/ln 2).

Independently color every row uniformly in [q]. For each color create one rank-one coordinate whose row vector is the indicator of rows of that color. In each column, if exactly one observed neighbor has this color and the corresponding observed edge has not previously been covered, set the column factor to that observation. Otherwise set the column factor to zero. Thus every first-isolated edge is matched by its own value, and no other observed entry acquires a contribution from that coordinate. The success probability for any individual remaining edge in a coloring is at least a=(1-1/q)^(d-1). Put eta=1-a and lambda=-ln eta. Take T=ceil(ln(m/d)/lambda) independent colorings (assume m>=d). An edge remains uncovered with probability <=eta^T. By linearity of expectation there is a choice leaving at most m eta^T<=d uncovered observations. Add one rank-one singleton per uncovered observation. This proves an unconditional universal bound

    rank_+(completion) <= m/(d+1) + q ceil(ln(m/d)/lambda) + d.

With d=floor(sqrt(2 M m/ln m)), m->infinity, we have q/d->1/ln 2, a->1/2, lambda->ln 2, ln(m/d)=(1/2+o(1))ln m, and

    rank_+(completion) <= (1+o(1)) sqrt(2 m ln m / M).

The estimates are uniform over all patterns and observed values for fixed m. Apply the bound with m=floor((M/4-epsilon) r^2/ln r) (matrices with fewer observations can be padded by independent zero observations). Since ln m=(2+o(1))ln r, the right side is strictly smaller than r for all sufficiently large r. Let epsilon decrease to zero. This proves the claimed liminf.

## 5. All-rank upper bound: sparse binary obstructions

A nonnegative rank-r completion of a binary partial matrix necessarily yields a cover of its observed 1-entries by at most r rectangles containing no observed zero: use the positive supports of the r nonnegative outer products. We need only rule out such a cover; this is a necessary support condition, independent of exact magnitudes or overlaps.

Fix constants 0<alpha<1 and A>M alpha, and let n grow. For each of n^2 cells independently prescribe 0 with probability z=A/ln n, 1 with probability v=1/(ln n)^2, and leave the cell missing otherwise. All probabilities are valid for large n. Let R=floor(alpha n) and L=ceil(4 ln n/z). We will show that with probability tending to 1, no zero-free rectangle cover of the ones by R rectangles exists. The number of observations is (A+o(1))n^2/ln n with probability tending to 1 by the variance bound for the binomial count.

### 5.1. Encoding possible covers by their small sides

The probability of some zero-free L x L submatrix is at most

    binom(n,L)^2 (1-z)^(L^2)
      <= exp(2 L ln n - z L^2) = o(1).

On its complement every zero-free nonempty rectangle has a row side or column side of size <L. Encode each rectangle by choosing one such side and its orientation. Given a small row set S, enlarge the column side to every column with no observed zero in S; analogously enlarge a column-oriented rectangle. The result remains zero-free and only covers more cells. There are at most

    (R+1) (2 sum_{s=1}^L binom(n,s))^R = exp(O(n (ln n)^3))

ordered lists of at most R small sets (including repetitions). We now bound the probability that any particular fixed list succeeds in covering all ones, without conditioning on the absence of a balanced rectangle. Its row-oriented and column-oriented families have sizes R_R and R_C, with R_R+R_C<=R.

### 5.2. Removing popular vertices and singletons

Let K=ceil(L ln n). Call a row vertex popular if it belongs to more than K row-oriented small sets. There are at most R_R L/K=O(n/ln n) popular rows; the same bound holds on columns. Remove all popular vertices from each set of its own orientation, dropping empty sets. Enlarge the opposite side again to all cells with no zero on the shrunken set. On the submatrix excluding popular rows and columns, coverage by the original family implies coverage by the shrunken enlarged family: every original covering rectangle still covers the remaining part of its original rectangle. Each retained vertex occurs in at most K shrunken sets, each of size at most L.

Let a be the number of distinct singleton row sets after shrinking, and R'_R the number of nonsingleton row sets, counted with multiplicity; thus a+R'_R<=R_R. Define b,R'_C similarly. Consider only target rows I0 not popular and not in any singleton row set, and target columns J0 similarly. Then |I0|>=n-a-O(n/ln n) and |J0|>=n-b-O(n/ln n), both Omega(n) since alpha<1. The singleton vertices are excluded as targets, but are NOT removed from other shrunken sets.

### 5.3. Per-cell failure estimate

For a nonsingleton set S of size s>=2 put w_s=-ln(1-(1-z)^(s-1)). The basic uniform estimate is

    z s w_s <= M+o(1).

To see this, write t=z(s-1)>0. Then w_s<=-ln(1-exp(-t)), and

    z s w_s <= -t ln(1-exp(-t)) - z ln(1-exp(-z)).

The second term tends to 0 uniformly. The first is at most M: substitute x=exp(-t), maximize ln x ln(1-x) for 0<x<1, with maximum at x=1/2. For completeness, on (0,1/2) the derivative has the sign of g(x)=(1-x)ln(1-x)-x ln x, which is positive because g vanishes at both endpoints and has g''(x)=(2x-1)/(x(1-x))<0. Symmetry gives the other half.

For a row i define W_i as the sum of w_s over nonsingleton shrunken row sets of size s containing i; similarly U_j for column j. The total row cost is at most (M+o(1))R'_R/z, and the total column cost at most (M+o(1))R'_C/z. Fix delta>0 sufficiently small that (1+delta)M alpha<A. By Markov's inequality, there exist deterministic target sets I contained in I0 and J contained in J0, both of size Omega(n), for which

    W_i <= (1+delta)(M+o(1))R'_R/(z |I0|),
    U_j <= (1+delta)(M+o(1))R'_C/(z |J0|).

When the numerator vanishes the corresponding inequality holds for all targets. Otherwise at least delta/(1+delta) of the target vertices meet it. Since R'_R<=R_R-a and R_R<=n, we have R'_R/(n-a)<=R_R/n (multiply through to get a(n-R_R)>=0). The analogous column inequality and |I0|,|J0|>=Omega(n) give

    W_i+U_j <= (1+delta)(M+o(1)) alpha/z <= beta ln n

uniformly on I x J, for some constant beta<1 and all large n.

For a target cell (i,j) condition on its value being an observed 1. A row-oriented rectangle from S containing i fails to cover it exactly when another cell in S x {j} is an observed zero, an event of probability 1-(1-z)^(s-1). These failure events are increasing functions of independent Bernoulli zero indicators on cells other than (i,j). Harris's positive association (proved by induction on independent binary variables by conditioning on the last variable; the covariance of the two conditional expectations is nonnegative) implies that the probability of simultaneous failure is at least the product of their probabilities, namely exp(-W_i). The analogous column failure bound is exp(-U_j). The row and column failure events use disjoint underlying cells after conditioning on (i,j). There is no singleton set containing a target i or j. Consequently the event E_ij that (i,j) is an observed 1 not covered by the shrunken enlarged family satisfies

    Pr(E_ij) >= v exp(-W_i-U_j) >= v n^(-beta).

### 5.4. Dependence bound strong enough for the union bound

On the row side, define two distinct retained vertices to be co-occurring if they belong to the same shrunken row set. Each vertex has at most D=K L co-occurring neighbors, since it is in at most K sets of size <=L. The same holds for columns. E_ij is determined by the independent categorical variables at (i,j), at most D other cells in column j, and at most D other cells in row i. Any underlying cell is used by at most 2D+1 target events, by the symmetry of co-occurrence. Thus an event shares an underlying variable with at most (2D+1)^2-1 other events. Greedy independent-set selection in this dependence graph gives at least |I||J|/(2D+1)^2 target events with pairwise disjoint sets of underlying variables. These events are jointly independent.

Here D=O((ln n)^5), so the probability that the fixed original list covers all observed ones is at most the probability that none of these shrunken-family failure events occurs, hence at most

    exp(- |I||J| v n^(-beta)/(2D+1)^2)
       = exp(-Omega(n^(2-beta)/(ln n)^12)).

All constants are uniform over lists for the fixed alpha,A,delta. Because beta<1 this beats the exp(O(n(ln n)^3)) possible lists. The union bound, together with the balanced-rectangle estimate, proves that with probability tending to 1 no cover by at most R rectangles exists. In particular no nonnegative rank-R completion exists.

### 5.5. Translate back to k_r

For each sufficiently large r choose n=ceil((r+1)/alpha), so R=floor(alpha n)>=r. The random proof gives a specific binary partial matrix (existence by positive probability) with no rank-r nonnegative completion and at most (A+o(1)) n^2/ln n observed entries. Therefore

    limsup k_r ln(r)/r^2 <= A/alpha^2.

First let A decrease to M alpha and then alpha increase to 1. This yields the advertised limsup M. All limits are taken with alpha,A fixed before n->infinity, so no nonuniform estimates are needed.

## 6. Scope and priority

The two-sided asymptotic order is for arbitrary dimensions and nonnegative observed values, with the hard upper examples even binary. It does not answer the exact all-rank Q4 or prove existence of a single sharp asymptotic constant. It does not use signed rank or generic-rank surrogates. The finite computations are needed only for r=2,3,4, not the asymptotic theorem.

The published Q4 wording and DOI were checked directly. Scoped searches for the paper's Q4, partial Boolean matrices and rectangle covers located related classical work on complete random Boolean matrices (e.g. Pourmoradnasseri–Theis, *The Rectangle Covering Number of Random Boolean Matrices*, EJC 24(2), 2017, DOI [10.37236/5576](https://doi.org/10.37236/5576)) but did not establish priority of this sparse partial-matrix argument. These works concern related support-cover techniques; no novelty certification or independent acceptance is claimed. Next obligations: independent mathematical audit, exact k_r beyond 4, improved constants and the distinct positive-only variant.
