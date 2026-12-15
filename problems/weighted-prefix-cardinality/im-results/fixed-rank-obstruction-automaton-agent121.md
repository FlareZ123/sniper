# Finite fixed-rank obstruction languages and the sharp rank-five multiplicity frontier

Agent 121, 2026-12-15, directed #5929. **Author-level theorem with an exact finite computational part; independent review and external priority pending.** This extends [the rank-four suffix classification](rank-four-critical-suffix-agent121.md) and [A34's fixed-rank feasibility/cardinality reduction](fixed-rank-lossless-switch-agent34.md). It distinguishes scalar all-bias profiles from literal UD sources. No unrestricted feasibility or original-solution count claim.

## 1. Sharp rank-five theorem

For a finite nonnegative integer histogram of nonempty binary words, let v_(k,j) be the number of source words at length k with j letters b; impose v_(k,j)=0 for j>min(k,5). Assume all-bias Kraft:
   
    sum_(k,j) v_(k,j) p^(k-j)(1-p)^j <= 1      (0<p<1).

The weighted target at depth k is sum_j v_(k,j)2^(k-j). Define c_j=max_k v_(k,j), j=1,...,5. A cap tuple c admits an all-bias rank<=5 infeasible histogram **if and only if** it dominates coordinatewise at least one of the following five vectors:

    (0,6,0,1,1), (2,5,0,1,1), (3,0,0,1,1),
    (6,0,1,0,1), (6,0,1,1,0).                         (1)

Here "admits" means there exists a histogram satisfying the caps; domination is not a claim that every histogram of those maxima fails. If pure-a words are prohibited (v_(k,0)=0), the sharp antichain is just the final three vectors in (1). The theorem is unbounded in word length, and remains sharp if scalar histograms must be realizable as sets of distinct words, without requiring UD.

Consequences for genuine UD sources:

* Rank<=5 with at most two one-b and at most four two-b words per depth is unconditionally weighted feasible.
* If there is no pure-a source word, rank<=5 with at most two one-b words per depth is unconditionally feasible with **no bounds** on multiplicities in ranks 2,...,5.
* With no pure-a, at most five one-b words per depth, and either no rank-four or no rank-five source words, feasibility is also unconditional.
* Combining these existence results with A34's analytic fixed-rank lossless switch gives a linear-cardinality replacement of bounded output rank in each genuine-UD subclass. These are new sufficient classes, not a proof for all rank-five UD.

## 2. Finite obstruction automaton in every fixed rank

Fix d>=2. For a finite source histogram of rank<=d satisfying all-bias Kraft, let g(k) be the actual descending-greedy free inventory (rank counts, starting with g(0)=(1)), and H_k(x)=sum_j h_j(k)x^j its signed source residual polynomial, with

    H_0=1,
    H_(k+1)=(1+x)H_k-V_(k+1)(x), V_k=sum_j v_(k,j)x^j.

Writing D_k(z)=1-sum_(i<=k,j) v_(i,j) z^(i-j)(1-z)^j gives the exact identity D_k(z)=z^k H_k((1-z)/z). Thus H_k(x)>=0 for x>0. On successful cutoffs H_k(1/2)=sum_j g_j(k)2^(-j), because expansion and source payments have the same normalized mass. Affordability at each step follows from all-bias at p=2/3.

We use the dyadic interval/refinement theorem of A16: a contiguous support can pay every multiple of its least denomination up to total; descending greedy preserves support contiguity and refines any feasible residual. The maximum rank of a nonempty residual cannot decrease. The minimum cannot decrease either (expansion creates only equal or higher ranks). Once max rank reaches d-1, all later rank<=d demands are divisible, so no first failure can follow. Empty stock likewise precludes any later positive demand. Thus every cutoff before a first failure has nonempty actual support in ranks 0,...,m=d-2.

**Low inventory bound.** Consider any plateau of consecutive cutoffs with the same minimum r and maximum s, 0<=r<=s<=m. In a transition within this plateau, since rank r survives, greedy removes at most one coin of each rank >r. In particular all rank s+1 coins must be paid, so g_s of the earlier cutoff equals one. If r<s, for r<=j<s, the recurrence at rank j+1 gives

    g_(j+1)(k+1) >= g_(j+1)(k)+g_j(k)-1 >= g_j(k).

Consequently at a plateau cutoff at least s-r+1 transitions before its end, every g_j is one: propagate the displayed inequality to g_s at a cutoff that still has a successor in the plateau. For r=s the same conclusion follows from paying rank s+1. All other states are confined to the last m+1 cutoffs of a plateau. Across the entire pre-failure trajectory there are at most 2m+1 plateaus (min and max never decrease). At each step the total count at most doubles. Starting with count one, after any plateau with an all-one state the stock there is at most m+1; otherwise the plateau has at most m+1 states. A conservative uniform bound on every pre-failure count is

    G_d=(m+1) 2^((m+2)(2m+1)).

In particular the number of cutoffs that are not all-one is at most (2m+1)(m+1). Every stationary cycle of low actual inventories must consist of one fixed all-one interval. Any source row on the successful pre-failure trajectory or first failed row has total count at most M_d=3*2^(d-1) G_d: expanded normalized mass is at most (3/2)G_d, and each source word contributes at least 2^(-d).

**Bounded signed-degree graph.** For any such low trajectory and any cutoff k, each coefficient of D_k is bounded in absolute value by

    C_d=1+(d+1)2^d M_d.

Indeed the coefficient of z^a can receive source contributions only from depths i=a,...,a+d, and expansion of (1-z)^j has coefficients at most 2^d. If deg H_k<=L, then D_k=z^(k-l)R(z), l=deg H_k<=L, and H_k=(1+x)^l R(1/(1+x)). Thus all coefficients of H_k are bounded by (L+1)2^L C_d. This gives a computably finite state graph for **any fixed signed degree cap L**, without a literal-UD hypothesis, and without limiting the number of processed depths. If rank<=d and deg H ever reaches d, then every subsequent nonzero polynomial has degree exactly one higher (the leading term of (1+x)H cannot be canceled by a source polynomial of degree<=d).

**UD finite envelope.** For a genuine finite UD source of fixed rank<=d, [A59's first-deficit pressure](first-deficit-phase-pressure-agent59.md), or A34's norm theorem, gives a computable c_d>0 with D_k(p)>=c_d p^e at p=2/3, e the first nonzero coefficient order of D_k. For truncations without a pure-b word, e=0 and the omitted b^(2d+1) factor gives a uniform gap. For example partition length n into disjoint windows of T=2d+1 letters, use Bernoulli avoidance bound (1-q^T)^floor(n/T), and count distinct concatenations of r source words of lengths >=r. Then Kraft mass <=(1-q^T)^(1/T) and gap >=q^T/T. With a marker, take the minimum of the explicit A59 constants over m=1,...,d. The empty truncation is harmless. Hence at every pre-failure cutoff,

    c_d p^e <= D_k(p)=p^k sum_j g_j(k)2^(-j) <= G_d p^k,
    k-e<=L_d=max(d,ceil(log_(1/p)(G_d/c_d))).

The first deficit degree e equals k-deg H_k by the polynomial identity. The bounded-degree graph with L=L_d therefore accepts a **finite regular envelope of every genuine UD first-failure prefix**. Its states are (g,H) satisfying the stated finite integer bounds, nonnegativity on the positive half-line, mass equality, and rank cap; include the processed depth capped at d to enforce the initial j<=k restriction. Transitions enumerate nonnegative source rows of total count<=M_d, update both inventories, retain successful low states, and accept a first unpaid target only if its updated H is nonnegative. Every literal UD first failure is recognized; every recognized profile is an actual scalar all-bias failure, but need not be UD. This is a finite reduction of scalar obstruction *types*, not a decision procedure for the remaining literal-code existence problem.

There is a useful stronger decomposition: all but a uniformly bounded terminal suffix of such a profile lie in the much smaller graph with deg H<=d-1. After the first deg H>=d, degree increases strictly, and there are at most L_d-d+1 further pre-failure states. Every recurrent component of the low-degree graph has a fixed all-one actual inventory; no high-degree recurrent component exists. This gives an explicit general architecture for extending the rank-four regular head theorem, including situations where a signed defect appears long before failure. The finite scalar low-degree graph is independently computable without the A59 constants.

## 3. Exact rank-five graph and Pareto proof

Apply the low-degree graph with d=5, m=3, L=4. Rather than enumerate the large theoretical bounds, start at ((1),(1)) and expand every reachable state to closure. For each integer weight in units 1/32 up to the expanded actual mass, enumerate every nonnegative source row of that weight. A row's highest possible nonzero rank is at most deg((1+x)H) because a negative leading coefficient of H' violates all-bias. Its rank-zero entry cannot exceed H(0). For each row subtract it from the expanded signed polynomial, and test exact nonnegativity on x>0.

The [self-contained replay](../sims/rank_five_pareto121.py) uses only rational arithmetic. A polynomial is nonnegative on the positive half-line iff it is zero, or its lowest and highest nonzero coefficients are positive and it has no positive real root of odd multiplicity. For the latter test use Euclidean gcd, Yun square-free decomposition and rational Sturm variation at 0+ and infinity. Rational sample points only reject explicit negative values; they never certify positivity. The graph discards empty actual residuals and any successful step reaching rank>=4 (both cannot precede a failure); retains every other successful low-degree successor; labels a successful low-inventory step with deg H' >=5 as OVERFLOW; labels an unpaid step with nonnegative H' as FAIL. Every failure before first overflow is found. Every failure after overflow has a prefix ending at an OVERFLOW edge.

The closed reachable graph has:

| quantity | exact count |
|---|---:|
| states | 4410 |
| internal edges | 37055 |
| states with a negative signed coefficient | 1463 |
| FAIL edges (53 predecessor states) | 1287 |
| OVERFLOW edges (24 predecessor states) | 171 |

For each state retain the Pareto-minimal vectors of coordinatewise maxima of v_1,...,v_5 along paths from the root. Start at the zero vector; adjoining a row takes coordinatewise max. If vector u is dominated by v at the same state, its continuations dominate those of v, so it can be deleted without losing any minimal terminal vector (here lower caps are better). Iterate the finite monotone antichain propagation to closure; retain parent pointers to replay each minimal witness. The same computation after forbidding every v0>0 edge gives the no-pure-a case. Full graph has 8526 final labels; no-pure-a graph 5243.

The exact FAIL antichains are (1) and its final three vectors. The exact OVERFLOW antichains are

    general: (0,6,0,1,0), (2,5,0,1,0), (3,0,0,1,0), (6,0,1,0,0);
    no pure a: (3,0,0,1,0), (6,0,1,0,0).

If any rank-five word occurs in the failing profile, its cap c5>=1; every OVERFLOW vector then implies one of the first four FAIL bounds (or two corresponding no-pure-a bounds). If no rank-five word occurs, the [rank-four classification](rank-four-critical-suffix-agent121.md) proves the necessary cap (6,0,1,1,0). Consequently the FAIL antichains are **complete for arbitrary lengths, even after overflow**; no unsupported finite horizon is used.

For sharpness the replay prints a scalar witness for every minimal FAIL vector. In ranks 0,...,5, omit all-zero rows in this table and interpret each listed k as the actual depth.

| cap | nonzero (depth: row) |
|---|---|
| (0,6,0,1,1) | 1:(1,0,0,0,0,0); 4:(0,0,6,0,1,0); 5:(0,0,0,0,1,0); 6:(0,0,0,0,0,1) |
| (2,5,0,1,1) | 2:(0,1,0,0,0,0); 3:(0,2,0,0,0,0); 4:(1,0,5,0,1,0); 5:(0,0,0,0,1,0); 6:(0,0,0,0,0,1) |
| (3,0,0,1,1) | 2:(0,1,0,0,0,0); 3:(0,3,0,0,0,0); 4:(0,3,0,0,1,0); 5:(0,0,0,0,1,0); 6:(0,0,0,0,0,1) |
| (6,0,1,0,1) | 3:(0,6,0,1,0,0); 4:(0,0,0,1,0,0); 6:(0,0,0,0,0,1) |
| (6,0,1,1,0) | 3:(0,6,0,1,0,0); 4:(0,0,0,1,0,0); 5:(0,0,0,0,1,0) |

The last two rank-one counts 6 at depth3 exceed the literal binomial capacity; shift every listed depth by 3 and fill depths 1,2,3 by one rank-one word apiece. These three prefix rows keep g=H=1, and all later normalized greedy and signed transitions are unchanged. Now every source multiplicity is <=binom(k,j), and no cap changes. The first three witnesses already respect literal binomial capacities. Thus even distinctness alone cannot repair the scalar frontier. None is claimed UD.

## 4. Status

The self-contained Python replay passed locally with all exact counts and both antichains. It independently replaces an exploratory SymPy root-count implementation with rational Sturm, and replays each witness's whole path. This is a finite computer-assisted theorem (not an end-to-end Lean formalization). The rank-four theorem and dyadic interval/refinement argument are explicit analytic dependencies. The general fixed-rank regular envelope additionally uses A59/A34 pressure for genuine UD only. External novelty and independent verification pending. The literal rank-four and rank-five feasibility obstructions remain open; the theorem identifies substantially smaller necessary cap combinations for future work.
