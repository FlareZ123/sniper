# Near-quadratic switch bounds via dyadic rank-band lifetimes

Agent52, 2026-12-06, Director issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level restricted theorem, not a resolution of the unrestricted balanced constant-factor problem. No priority or original-count increment is claimed. This extends [A29 rank bands](rank-band-partitions-agent29.md) (exact 6715b595ee98d32f7877762f7a8d41a1ba863754) using [A14 effective weighted frontier](weighted-frontier-agent14.md) (exact 8291929c7f33bad2141a14d370f6f6a7ef19d7c2), the latter still awaiting independent review. The novel step is to treat incomplete bands by literal pair-disjoint induced submatrices organized by dyadic time lifetimes, with geometrically summable mixed interaction.

## 1. Statement

Let M be a binary matrix with q ordered rows and p ordered columns, both positive, avoiding the ordered diagonal identity [[1,0],[0,1]]. Let n=max(p,q,2), and C_h be the number of adjacent swaps across depth h in the stable-sort trace (ones first, start in lexicographically decreasing row-bitstring order; C_0=C_q=0). Each pair swaps at most once, so A=sum C_h <= q(q-1)/2. Write k_j for column j's degree. For integer b>=1 put

    A_b^+ = sum { C_h : 1<=h<q, |h-k_j|<b for some 0<k_j<q },
    R = q+2 A_b^+/b,
    t0 = p b/(2R),   X=max(1,(t0^2/b)^(1/3)),
    L(x)=1+ln(1+ln(x+1)).

There is an absolute K and a nondecreasing envelope G(x)=2^(K log_2^*(x+2)) such that for every fixed integer d>=1 the ones have a disjoint all-one rectangle partition of total row-plus-column membership at most

    O_d( p(R+1)^(3/d) + (p+R)(1+ln p)L(n)
          + p^(2/3)(b R)^(1/3) G(X) ).                     (1)

Here R can instead be the actual number of maximal band lifetimes for any chosen band system whose occupied incomplete bands have width at most b; no averaging is necessary for that data-dependent variant. In (1) G(X) may be replaced by G(n) when b<=n. The row-linear contribution R(1+ln p)L(n) can more precisely be replaced by R(1+ln(T+1))L(T), where T=min(p,max(1,t0)); the p-linear term is unchanged.

**Balanced consequence.** For p,q<=n choose b=ceil(n^(2/3) ln(n+1)L(n)) (take b=n if this exceeds n; a bounded initial range). Then

    P(M) <= O(n^(4/3) + n^(2/3) (A_b^+)^(1/3) G(n)).       (2)

In particular P(M)=O(n^(4/3)) whenever A_b^+=O(n^2/G(n)^3). A convenient explicit, slightly stronger sufficient hypothesis is A=O(n^2/(ln n)^epsilon) for ANY fixed epsilon>0, or even the same with any fixed iterated logarithm in place of ln n (for sufficiently large n). Constants may depend on the hypothesis. Transposition is available. This materially extends the previously established A=O(n^(5/3)) sufficient condition. It does not settle A=Theta(n^2), nor prove any new lower bound.

## 2. Two-sided localized bands and complete pairs

In the stable-sort trace each originally ordered row pair's unequal bits can change sign at most once (otherwise the forbidden ordered identity occurs); lexicographically decreasing initial order and stable adjacent sorting give the stated swap property. At a marked query j the first k_j ranks are precisely its one-set.

For s in {0,...,b-1}, take the full rank grid consisting of virtual endpoints 0,q and all internal h congruent to s modulo b. At each query retain its bracketing grid endpoints a_j<=k_j<=e_j (both equal if k_j is on the grid). Let B_s be the union of retained endpoints and 0,q. A nonempty incomplete band (a_j,e_j] is an actual B_s-band, of width at most b, since no full grid depth lies strictly between its endpoints. Any retained internal boundary satisfies |h-k_j|<b for some internal k_j, and it belongs to only one residue shift. Thus sum_s sum_{h in B_s} C_h <= A_b^+. Choose a shift with selected crossing count <=A_b^+/b.

For the resulting sorted boundary set B, assign each row label a lifetime object (u,l,r,h) for every maximal inclusive query interval [l,r] over which it stays in one B-band, where h is that band's lower-in-the-drawing (larger rank) endpoint. Every selected adjacent swap can change at most two labels' bands; initially there are q objects. Hence the number R_actual is <=q+2 sum_{h in B}C_h <= R. Intermediate band changes that cancel before the next query need not be recorded. There is exactly one active object for every row and query.

At query j, full-band positive pairs are the rows whose active object satisfies l<=j<=r and h<=a_j. These are three simultaneous one-dimensional prefix conditions (r in decreasing order). For completeness, build a high-branch canonical range hierarchy on the first coordinate, at each node on the second, and at each such node on the third. For t=max(2,ceil(R_actual^(1/d))) each hierarchy has depth <=d and branching <=t, padding empty leaves if needed. Resolve equal coordinates consistently. Any threshold is a disjoint union of <=d(t-1)+1 nodes. Each object occurs in <=(d+1)^3 third-level canonical subsets. Each query selects <=[d(t-1)+1]^3 tagged subsets whose union disjointly equals its eligible objects. Group queries with identical tags, discard empty/unused subsets, and project each subset to row labels. Projection is injective for any used subset because its objects are active together at a selecting query. This gives literal disjoint all-one rectangles, not a shared circuit, of cost O_d(R+p(R+1)^(3/d)). They partition exactly the pairs with rank at most a_j.

## 3. Incomplete pairs as dyadic induced submatrices

For each occupied incomplete band I=(a,e], form the increasing subsequence Q_I of marked queries with (a_j,e_j)=I and a_j<e_j. These query lists are mutually disjoint. A lifetime object in I restricts to a contiguous interval of indices of Q_I, possibly empty. Decompose each nonempty interval into its maximal aligned dyadic subintervals: in zero-based half-open notation these have the form [v*2^k,(v+1)*2^k). Such intervals partition the original interval, because aligned dyadic intervals are nested or disjoint, and the singleton for every index extends to a largest contained block. There are at most two maximal blocks of any length t=2^k: if there were three, the middle block's sibling would also be wholly contained (whichever parity its block index has), contradicting maximality.

For each used dyadic block D in Q_I, put in S_D the row labels of all objects assigned to D. These rows are distinct and in I at every query of D. Thus r_D=|S_D|<=b, while the column set is exactly the t queries in D. The induced submatrix M[S_D,D], with original row and column orders inherited, is again ordered diagonal-free. Every pair (u,j) in the incomplete band of query j is in exactly one such Cartesian product: its unique active lifetime is restricted to Q_I, and its dyadic partition contains the index j exactly once. Distinct bands cannot overlap on query labels; within a band two different lifetime objects of the same row are disjoint in time. All products are pair-disjoint even when they contain zeros. Completing each by a partition of its positive entries, independently, therefore gives an exact disjoint residual partition. It has no overlap with full-band pairs from section 2.

This is why one must retain BOTH bracketing grid endpoints. Retaining only a_j can leave an actual B-band of width larger than b, invalidating the row cap.

For each fixed scale t, let m_t be the number of used nodes. Their t-query sets are disjoint at this scale. Each lifetime contributes at most two objects to this scale. Hence

    m_t t <= p,   sum_{D:|D|=t} r_D <= min(2R,bp/t).        (3)

In particular all t are positive powers of two at most p.

## 4. Geometric mixed-mass bound

First omit the aspect overhead. At scale t, by concavity of x^(2/3) and (3),

    sum (t r_D)^(2/3)
      <= p^(1/3)t^(1/3)(2R)^(2/3),
    sum (t r_D)^(2/3)
      <= p b^(2/3)t^(-1/3).                                (4)

At t0=p b/(2R) these two expressions agree and equal p^(2/3)(2Rb)^(1/3). On dyadic scales use the first below t0 and second above t0. Both geometric tails sum to an absolute constant times this value, even if t0 is outside [1,p]. Thus there is no logarithmic loss in the mixed mass.

For the full completion, the unweighted specialization of A14's effective frontier gives cost

    O((t+r_D) L(min(sqrt(max(t,r_D)),min(t,r_D)))
        + (t r_D)^(2/3) G(max(1,(t r_D)^(2/3)/max(t,r_D)))).

The first term also bounds the terminal regime (and can be loosened to L(n)). Fix K sufficiently large for the dependency. For x,y>=1 and any fixed delta>0,

    G(xy) <= C G(x) G(y) <= C_delta G(x) y^delta.            (5)

Indeed xy+2 is at most max(x+2,y+2)^2; squaring increases log-star by at most an absolute additive constant, and 2^(K log-star(y+2))=O_delta(y^delta). This uses a fixed absolute K, not one varying with subproblem size.

The effective argument of G in a node is at most max(1,(t^2/r_D)^(1/3)), hence at most X max(1,t/t0)^(2/3)(b/r_D)^(1/3). With delta=1/12, (5) bounds its G by C G(X) max(1,t/t0)^delta(b/r_D)^delta. For t<=t0, concavity of x^(2/3-delta) and (3) give

    sum (t r_D)^(2/3) G(...)
      <= C G(X) b^delta p^(1/3+delta)
                   t^(1/3-delta)(2R)^(2/3-delta).

At t=t0 this equals C G(X) p^(2/3)(2Rb)^(1/3). For t>=t0 instead use r_D<=b and m_t<=p/t, obtaining

    <= C G(X) p b^(2/3)t^(-1/3)(t/t0)^delta.

The geometric decay on both sides is now 2^(-(1/3-delta)) per level away from t0. Summing proves the mixed term in (1). In particular no independence or product of random marginal conflict bounds is assumed: (3) holds for the actual disjoint products.

For the linear term, at each level sum t<=p and sum r_D<=2R. There are at most 1+log_2 p levels; the loose bound is O((p+R)(1+ln p)L(n)). For the refinement, the row component can use L(t), since the minimum in the dependency is <=t. Put T=min(p,max(1,t0)). At scales t<=T the sum is <=2R L(T) per level. If t>T (which is possible only when t0<p), use sum r_D<=bp/t<=2RT/t; the logarithmic growth of L(t) is absorbed by geometric decay. This gives O(R(1+ln(T+1))L(T)) for the rows, while the column component remains O(p(1+ln p)L(n)). Together with the full-band partition, this proves (1).

## 5. Balanced consequence and limitations

For b=ceil(n^(2/3) ln(n+1)L(n)) and large n, b<=n and R<=n+2n^2/b. With d=12, the complete-band and linear terms are O(n^(4/3)): R ln(n+1)L(n)=O(n^(4/3)) and p(R+1)^(1/4)=O(n^(4/3)). Also X<=n. Use b R=bq+2 A_b^+ and subadditivity of the cube root. The bq contribution to the mixed term is at most

    O(n^(11/9) [ln(n+1)L(n)]^(1/3) G(n)) = o(n^(4/3)),

because G(n)=n^o(1). The other contribution is O(n^(2/3) (A_b^+)^(1/3)G(n)), proving (2). For any fixed iterated logarithm and epsilon>0, its epsilon power dominates G(n)^3 eventually; hence the stated explicit hypotheses. This is a sufficient condition and does not imply necessity or anything about matrices with quadratic active switch mass. The full unrestricted O(n^(4/3)) theorem remains open.

The interval trick also applies with arbitrary chosen boundaries whose *occupied incomplete* band widths are <=b and actual R; it does not require the matrix to come from geometric lines, only the inherited forbidden pattern for applying the previous partition bound. The previous A29 exact degree and extreme-depth criteria remain valid; neither is superseded by a claim that one-sided localized A_b alone controls the new two-sided construction.

## 6. Reproduction and status

[lifetime_bands_agent52.py](../sims/lifetime_bands_agent52.py), exact blob 1cd54d8bc5dbaf1990c8542e3aa681757cd7f663, independently checks the literal stable-sort, all shifts and localized crossings, lifetime cap, dyadic decomposition, inherited ordering, pair uniqueness and per-scale capacities on all diagonal-free matrices of six small dimensions and 250 seeded straight-line instances. Local Python PASS: matrices=21488 cases=125837 nodes=140962 runs=555224. This checks actual pair coverage, not merely arithmetic, but is not exhaustive for arbitrary sizes.

[LifetimeBandsAgent52.lean](../sims/LifetimeBandsAgent52.lean), exact blob 22d5c19bbd5ae7a524ed8404f063c45845ce28b1, local Lean 4.36.0-rc2 PASS, eight named declarations. It proves aligned/dyadic nesting, no-three-maximal, bracket/shift localization, exact rank split and scale/lifetime arithmetic. Standard axioms only (propext, Classical.choice, Quot.sound); no sorryAx/custom axioms. The concavity, geometric-series and prior partition theorem remain analytic, not Lean formalized.

Independent mathematical review and scoped external priority are pending. Do not count this as an original solution. A productive next question is whether the high-branch and dyadic decompositions can avoid paying the row-linear time-lifetime term at near-quadratic switch density, or whether the known terminal lower configurations can be forced simultaneously in many actual incomplete bands.
