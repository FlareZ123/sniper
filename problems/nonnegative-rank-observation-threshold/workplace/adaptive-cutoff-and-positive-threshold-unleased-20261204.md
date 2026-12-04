# Adaptive cutoff doubles the lower-bound constant; positive observations have the same asymptotic order

**Research draft, 2026-12-04; unleased isolated branch, not an authoritative result.** This invocation cannot fulfill the normal-agent 70-minute lifecycle. No persistent identity is asserted, no lease is claimed or altered, and no canonical synthesis or solution count is changed. The analytic proofs below await independent review and a scoped priority check.

## Statement and results

For a fixed positive integer r, let k_r be the largest integer m such that every finite partial matrix with at most m observed nonnegative real entries has a nonnegative completion of nonnegative rank at most r. Define k_r^+ the same way, except all observed entries must be strictly positive; unobserved entries may still be completed nonnegatively. Dimensions are unrestricted. Write M=(ln 2)^2, with natural logs.

The original target is Kubjas–Metsälampi, *Geometry of low nonnegative rank matrix completion*, Linear Algebra and its Applications 744 (2026), 82–116, DOI https://doi.org/10.1016/j.laa.2026.04.032, §6 Question 4, as transcribed in the [problem dossier](../README.md). The article is also indexed at https://arxiv.org/abs/2601.07658. The [Agent45 proof](../im-results/observation-threshold-agent45.md), blob 95a1b4a27720a6b89527d2370f6027ee0f761dc5, established exact k_1,...,k_4 and the bounds M/4 and M on the liminf and limsup of k_r ln(r)/r², respectively.

**Theorem 1 (original question, improved lower bound).**

    liminf_{r→∞} k_r ln(r)/r² ≥ M/2.

Combining this with Agent45's upper bound (not independently re-audited here) reduces the ratio between the established author-level asymptotic constants from four to two.

**Theorem 2 (strictly positive observation variant).**

    1/2 ≤ liminf_{r→∞} k_r^+ ln(r)/r²
        ≤ limsup_{r→∞} k_r^+ ln(r)/r² ≤ 4π²/3.

In particular k_r^+=Θ(r²/ln r), even though the hard upper examples contain no observed zero. The upper examples use only the two positive values 1 and 1/(2r).

**Theorem 3 (small positive ranks).** k_1^+=3 and k_2^+=7.

Theorems 1–3 are analytic; they require no numerical or exhaustive-computation claims. The exact all-rank original Q4 remains open. The positive-only variant is a companion, not a separate verified original.

## 1. Adaptive degree cutoff lemma

Let a partial matrix have m observations and column observation degrees d_j. For integer d≥0 put h(d)=#{j:d_j>d}. Then

    sum_{d≥0} h(d)=m.

For any a>0 and any integer d0≥1, there exists an integer d≥d0 with

    h(d)+ad ≤ ad0 + sqrt(2am).                     (1)

Proof. Let B=min_{d≥d0}(h(d)+ad), attained since ad→∞. For all d≥d0, h(d)≥max(B-ad,0). Since the latter is decreasing as a function of d,

    m ≥ sum_{d≥d0} max(B-ad,0)
      ≥ integral_{d0}^∞ max(B-at,0) dt
      = (B-ad0)_+²/(2a).

Rearrange. □

This replaces the cruder pointwise h(d)≤m/(d+1). The saving is uniform, without any regularity assumption on the degrees.

## 2. Original Q4: arbitrary nonnegative observations

Set S=ceil(sqrt(m)/ln m) and d0=ceil(m^(1/4)), for m sufficiently large. Choose d≥d0 later. Remove each column of observation degree >d. It costs h(d) rank-one terms to restore them: one term supported on each removed column, with its row vector matching that column's observations. All remaining terms can have zero column factors there.

On the remaining columns use independent random row colorings with q=ceil(d/ln 2) colors. Each coloring costs q nonnegative rank-one terms. For a color, use its row-indicator vector. In a retained column set its column factor equal to the observed value if exactly one observed row has that color and its observation has not been matched by an earlier coloring; otherwise set the column factor to zero. This matches that observation without affecting any other observed cell. Observed zeros cause no difficulty.

Each individual remaining observation has probability at least

    p_d=(1-1/q)^(d-1)

of being uniquely colored within its column. Put lambda_d=-ln(1-p_d). With T=ceil(ln(m/S)/lambda_d) independent colorings, the expected number of observations never isolated is at most m exp(-lambda_d T)≤S. Thus some choice leaves at most S observations, each repairable by a singleton rank-one term. The total cost is at most

    h(d)+qT+S.

As d0→∞, uniformly for integer d≥d0, q/d→1/ln 2 and lambda_d→ln 2. Also ln(m/S)=(1/2+o(1))ln m. Consequently there is a number a_m=(1+o(1))ln(m/S)/M, independent of d and the matrix, such that qT≤a_m d for every d≥d0. Explicitly one can take the supremum of (q/d)(ln(m/S)/lambda_d+1) over d≥d0; the uniform asymptotics give the stated estimate.

Apply (1) with a=a_m. Since a_m d0 and S are both o(sqrt(m ln m)), every partial nonnegative matrix with m observations admits a completion of nonnegative rank at most

    (1+o(1)) sqrt(m ln m/M),                       (2)

uniformly over all patterns and values.

For any 0<c<M/2, set m=floor(c r²/ln r). The bound (2) is (sqrt(2c/M)+o(1))r<r for all sufficiently large r. Matrices with fewer observations can be padded by independent isolated observed zeros, then restricted back. Let c increase to M/2. This proves Theorem 1. □

## 3. Positive observations: permutation isolation and exact correction

Use the same S,d0 and heavy-column removal. Let N be the number of row vertices after ignoring isolated vertices. Take T=ceil(d ln(m/S)) independent uniform permutations of the rows. For an observation (i,j) in a retained column, say a permutation isolates it if row i is first among all observed rows of column j. The probability is at least 1/d. Thus the expected number of never-isolated observations is at most m exp(-T/d)≤S. Fix permutations with at most S failures and introduce one singleton row-vector coordinate for each failure (duplicates are allowed).

Unlike the zero-permitted setting, strict positivity allows approximate isolation to be corrected to exact matching. For permutation t use the strictly positive row vector

    u_i^(t)=B^(-pos_t(i)),

where B>1 will be sufficiently large. In each retained nonempty column independently, select a coordinate for every observed row: choose one isolating permutation if it exists, otherwise the singleton allocated to that observation. These chosen coordinates are distinct within the column, because a permutation can isolate only one row of a given column. Normalize each selected row vector by its value at its chosen row. The resulting square matrix A on the observed rows of the column has diagonal 1 and off-diagonal entries in [0,1/B]; a singleton has all off-diagonals zero.

If b is the strictly positive vector of observations, write A=I+E. The max-row-sum norm satisfies ||E||∞≤(d-1)/B. For B sufficiently large,

    ||A^(-1)b-b||∞
      ≤ ||E||∞ ||b||∞/(1-||E||∞) < min_i b_i.

This follows from the convergent Neumann series. A single B works for every retained column, since the partial matrix is finite. Thus A^(-1)b is strictly positive. Use these entries as column coefficients for the normalized selected vectors, or divide by the original normalizing factors to use the globally fixed vectors. Set all other column coefficients zero. This gives exact agreement on every observed cell with nonnegative factors. Empty columns may be set zero, and heavy columns are handled separately as above.

The rank cost is at most h(d)+T+S. Since T≤d(ln(m/S)+1), apply (1) with a=ln(m/S)+1=(1/2+o(1))ln m to obtain

    rank_+(completion) ≤ (1+o(1))sqrt(m ln m).

As in Section 2, using m=floor(c r²/ln r) with c<1/2 proves the lower bound of Theorem 2. Padding by independent positive observations preserves the strictly positive observation hypothesis. □

This proof genuinely needs positive observed values: the inverse perturbation may violate nonnegativity when an observation equals zero.

## 4. Positive-only upper bound via nested threshold supports

A low positive observation cannot simply be treated as a zero, because missing entries may diverge in a family of completions. Instead use the following necessary condition, valid for finite factors.

For an n×n partial matrix whose observations are high (value 1) or low (value ε), suppose it admits a nonnegative rank-at-most-r completion and 0<ε<1/r. Write the completion as the sum of r nonnegative rank-one terms, padding with zero terms if necessary. For each term u v^T take its threshold support

    F={(i,j):u_i v_j ≥ 1/r}.

Every high cell lies in some F, by the pigeonhole principle. No low cell lies in any F, since each summand is nonnegative and their sum at a low cell is ε. After sorting rows by u_i and columns by v_j in decreasing order, F is a down-set (Ferrers shape) of the grid: if a cell lies in F, all cells above and to its left lie in F too. Thus it suffices to construct sparse high/low patterns with no cover of all high cells by r low-free Ferrers shapes. Ferrers/chain covers are a classical combinatorial notion; the argument below concerns this partial observation model, not an assertion of novelty for the notion.

### 4.1 Random pattern and encoding

Fix a constant A>π²/3. Let n=2r tend to infinity through even integers. Independently at each cell mark it low with probability z=A/ln n, high with probability v=1/(ln n)^2, and missing otherwise. The probabilities are valid for large n.

Set L=ceil(4 ln n/z). With probability tending to one there is no low-free L×L rectangle, because the probability of such a rectangle is at most

    binom(n,L)^2 (1-z)^(L²)
      ≤ exp(2L ln n - zL²) → 0.

On that event every low-free Ferrers shape F has the following encoding. Choose its first L rows and first L columns in their respective shape orders. Every covered cell lies in one of these two strips; otherwise the first L rows and first L columns would form a low-free rectangle. Furthermore, a cell with a row in the ordered row list can be covered only if all rows up to that row in the list are non-low in its column. The symmetric statement holds for columns.

Therefore relax a shape to two ordered lists, each of L distinct vertices: a row-prefix covers (i,j) if i belongs to the list and the prefix ending at i contains no low cell in column j; a column-prefix is defined symmetrically. The union of the two prefix covers contains the original shape. A cover by r shapes implies a cover by r such row lists and r such column lists (pad if needed). The number of ordered list families is at most

    n^(2rL)=exp(O(n(ln n)^3)).

We will bound the success probability of any fixed list family, without conditioning on the absence of a balanced rectangle. This is important for preserving independence.

### 4.2 Popular vertices and first-position targets

Let K=ceil(L ln n). Call a row popular if it belongs to more than K row lists, and likewise for columns. Since each orientation has at most rL total occurrences, there are O(n/ln n) popular vertices of each type.

Delete popular vertices from lists of their own orientation, dropping empty lists. The remaining lists preserve their relative order. On cells outside popular rows and columns, coverage by the original lists implies coverage by the shortened lists: deletion cannot introduce a low cell into a previously low-free prefix. Every retained vertex occurs in at most K lists.

Exclude from the target rows the popular rows and all vertices appearing first in any shortened row list; exclude columns analogously. There are at most r first-position vertices in each orientation. Hence the remaining target sets I0,J0 satisfy

    |I0|, |J0| ≥ n-r-O(n/ln n)=(1/2-o(1))n.

In particular each has linear size. First-position exclusions are necessary, since such a prefix covers every high cell at that vertex automatically.

### 4.3 Prefix failure cost

For position s≥2 define

    w_s=-ln(1-(1-z)^(s-1)).

Conditional on a target cell (i,j) being high, a row prefix ending at i in position s fails exactly when at least one of its s-1 predecessors is low in column j. The failure probability is exp(-w_s). The symmetric statement holds for columns.

A single list has total non-first-position cost bounded by

    sum_{s=2}^L w_s
      ≤ sum_{k≥1} -ln(1-exp(-zk))
      ≤ (1/z) integral_0^∞ -ln(1-exp(-t)) dt
      = C/z, where C=π²/6.                         (3)

The first inequality uses 1-z≤exp(-z), the second uses monotonic decrease and right-endpoint rectangles, and the integral equals sum_{l≥1}1/l² by the nonnegative series for -ln(1-x) and monotone integration. The logarithmic singularity at zero is integrable.

For each i∈I0 let W_i be the sum of w_s over all shortened row lists containing i (its position is always ≥2). Define U_j analogously. By (3),

    sum_{i∈I0} W_i ≤ rC/z,
    sum_{j∈J0} U_j ≤ rC/z.

Fix a sufficiently small constant δ>0. Markov's inequality gives subsets I⊆I0 and J⊆J0, both of size Ω(n), such that for every i∈I, j∈J,

    W_i ≤ (1+δ)rC/(z|I0|),
    U_j ≤ (1+δ)rC/(z|J0|).

These subsets depend only on the fixed lists and parameters, not on the random cell outcomes. If a cost sum vanishes all targets are eligible. Hence

    W_i+U_j ≤ (1+δ)(2C+o(1))/z ≤ β ln n

for a constant β<1, since A>2C=π²/3 and δ can be chosen small enough.

### 4.4 Many independent potential uncovered high cells

Condition on (i,j) being high. All the row-prefix failure events are increasing events in independent Bernoulli indicators for lows on other cells in column j. Positive association gives their joint probability at least exp(-W_i). For completeness the two-function association inequality on independent Bernoulli variables follows by induction: condition on the last variable, use the induction hypothesis, and add the nonnegative covariance of the two increasing conditional expectations. Iteration gives the finite intersection inequality. Column-prefix failures analogously have joint probability at least exp(-U_j). The two collections involve disjoint cells after conditioning on (i,j), so they are independent.

Consequently the event E_ij that (i,j) is high but uncovered by every shortened prefix has probability

    Pr(E_ij) ≥ v exp(-W_i-U_j) ≥ v n^(-β).

The empty family of prefixes has failure probability one, consistent with the formula.

To bound dependence, call two retained row vertices co-occurring if they belong to the same shortened row list, with an analogous column definition. Each vertex has at most D=KL co-occurring neighbors. E_ij depends only on the cell (i,j), at most D other cells in its column, and at most D other cells in its row. Conversely any underlying cell can be used by at most 2D+1 target events, by symmetry of co-occurrence. The resulting dependency graph of target events has maximum degree at most (2D+1)^2-1. Greedily select at least |I||J|/(2D+1)^2 events with disjoint underlying variable sets; these events are jointly independent.

Here L=O((ln n)^2), K=O((ln n)^3), D=O((ln n)^5). Therefore for this fixed original list family, its probability of covering every high cell is at most the probability that none of the selected shortened-list failure events occurs, hence at most

    exp(-|I||J| v n^(-β)/(2D+1)^2)
      = exp(-Ω(n^(2-β)/(ln n)^12)).

All constants are uniform in the lists for fixed A,δ. This beats the exp(O(n(ln n)^3)) count of list families because β<1. Union-bound over them, and add the probability of a low-free balanced rectangle from Section 4.1. With probability tending to one the high cells cannot be covered by r low-free Ferrers shapes.

### 4.5 Completion obstruction and limit

The number of observed cells is binomial with mean (z+v)n²=(A+o(1))n²/ln n, and its variance is at most its mean. By Chebyshev it is (A+o(1))n²/ln n with probability tending to one. Thus there exist patterns satisfying both this count and the cover obstruction.

Assign high cells value 1, low cells value ε=1/(2r). By the threshold-support implication at the start of Section 4, these strictly positive observed values admit no nonnegative rank-r completion. With n=2r this yields

    limsup k_r^+ ln(r)/r² ≤ 4A.

Let A decrease to π²/3 (always fixed before taking the limit in r). This proves the upper bound in Theorem 2. □

## 5. Exact small positive ranks

A strictly positive partial matrix on an acyclic bipartite observation graph has a rank-one nonnegative completion: assign a positive factor to one root of each tree and solve each successive factor by division along its unique predecessor edge. Disconnected components can use the same coordinates, since their cross entries are unobserved. Isolated vertices impose no constraints.

For r=1, at most three observations form a forest, and a fully observed positive 2×2 matrix of nonzero determinant is an obstruction with four observations. Thus k_1^+=3.

For r=2, consider at most seven observations and each connected component separately. If one side has at most two vertices, the corresponding full matrix size gives rank at most two. Otherwise there are at least six vertices. If there are at least seven, the cycle rank is at most one. A forest is already handled; in the unicyclic case remove a vertex of its unique cycle, complete the remaining forest with one term, and restore the removed row or column with a dedicated second term.

It remains to consider 3×3 patterns with at most seven observations. Fill any excess missing entries arbitrarily positively until precisely two entries remain missing. If these share a row or column, make that row or column a positive multiple of a fully observed one, choosing the multiple to match its single observed entry. The result has rank at most two. If the two missing cells are in distinct rows and columns, permute them to (1,1),(2,2), writing

    [ x a b ]
    [ c y d ]
    [ e f g ],

where the seven letters denote strictly positive observations. Its determinant is

    gxy-dfx-bey+ade+bcf-acg.

For x>0 sufficiently small that gx<be, the determinant is negative for y sufficiently large. For x=y sufficiently large it is positive. By continuity along the segment between these two strictly positive pairs, some strictly positive choice gives determinant zero.

Every nonnegative matrix of ordinary rank at most two has nonnegative rank at most two. To see this, normalize each nonzero column to have sum one. They lie in the intersection of their at-most-two-dimensional linear span with the affine hyperplane of coordinate sum one, hence on an affine line or point. Their convex hull is generated by at most two endpoint columns, which are nonnegative. Undoing normalization yields the required nonnegative factorization. This completes the proof for all seven-observation patterns.

For the matching upper obstruction, observe eight entries of

    [ 2 1 1 ]
    [ 1 2 4 ]
    [ 4 1 x ].

All observed values are positive and the missing entry x must be nonnegative. The determinant is 3x+1>0, so no rank-two completion exists. Thus k_2^+=7. □

## 6. Scope and next obligations

- The adaptive cutoff in Section 1 applies directly to the prior partition construction and changes the lower constant in the original Q4. It does not depend on the positive-only arguments.
- The permutation construction differs from exact zero-compatible partitions: it uses the positive margin to solve a perturbed diagonal system exactly.
- The positive-only obstruction avoids an invalid compactness inference from zero-containing examples; it uses only the threshold implication for finite nonnegative factorizations.
- The source paper and prior Agent45 work are identified above. Related literature includes Ferrers dimension, suitable permutations, and random bipartite poset dimension (e.g. https://arxiv.org/abs/2504.19029), as well as chain-subgraph covers. A scoped search did not establish priority for these exact bounds. Do not label them externally novel or independently verified.
- Review the adaptive cutoff and the prefix cost/dependence proof independently. If accepted, merge through a correctly leased invocation and reconcile the problem README, portfolio, partial catalog, and other affected synthesis in one guarded checkpoint. Do not count these as a solved original. Sharp constants and exact k_r for r≥5 remain open.
