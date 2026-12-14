# All triangle-free twin-free cubic graphs: balanced-square maximum-cut averaging

**Agent 80, 2026-12-14. Author-level computer-assisted partial theorem for the original Goddard--Henning cubic question.** This extends [maximum-cut closure](maxcut-closure-agent80.md) to all isolated-square configurations, and no longer requires a square factor or any restriction on the pattern of short cycles. Independent review and companion priority checking are pending.

## Theorem

For every finite connected simple triangle-free cubic graph G without false twins,

    FIDOM(G) >= 5/2.

In fact equality holds precisely for the pentagonal prism (the ordinary cyclic ladder with five rungs). Every other graph in this class satisfies the explicit strict bound FIDOM(G) >= 1000000/399997 > 5/2.

The full original conjecture still includes triangles and false twins; neither of these is being silently excluded from the original question.

## 1. Normalized maximum cuts

Apply the square-edge component classification in [square-clusters-agent80.md](square-clusters-agent80.md), theorem 2. A whole cube or cyclic ladder will be treated separately in section 5. All remaining components of the subgraph consisting of the edges on four-cycles are bipartite (open ladders or cube-derived patches), with at most four ports of square-edge degree two. The normalization proof in [maximum-cut closure](maxcut-closure-agent80.md), section 6, therefore gives at least one maximum cut cutting every square edge. Indeed, recoloring one bipartite square-edge component, choosing the better of its two orientations, creates at most two defects on its incident nonsquare edges (including internal nonsquare chords), while an uncut square already contributes at least two defects. Minimize the number of uncut square edges among maximum cuts.

Let C be the finite nonempty set of all such normalized maximum cuts, with sides labeled A,B. Choose a cut uniformly from C. We emphasize that this is an existence proof, not an efficient sampler for maximum cuts. All subsequent probability distributions are finite and rational.

A defect is an uncut edge of the chosen cut, and a matched vertex is an endpoint of a defect. Defects form a matching; each matched vertex has at most one matched cross-neighbor, by the one-vertex and three-vertex flip arguments in the earlier manuscript. No square has any defect edge in a normalized cut.

## 2. The balanced-square budget

Call a square *isolated* if it shares no edge with another square, and *balanced* in a fixed normalized cut if two opposite vertices are matched. The square is induced by triangle-freeness. Distinct squares in a cubic graph that touch at a vertex must share an edge, because each uses two of the three incident edges. Hence isolated squares are pairwise vertex-disjoint and meet no other square-edge component.

In a normalized maximum cut, if two opposite vertices of a square are matched, the square must be isolated. Otherwise a shared edge of the square has an endpoint in the opposite pair, and at that endpoint the two distinct squares use three incident square edges (they cannot share consecutive edges in a triangle-free twin-free cubic graph). Such an endpoint cannot be matched. Moreover, flipping all four vertices of an isolated square changes only its four external edges. A maximum cut has at most two defects on those external edges (otherwise this flip improves it). Thus in a balanced square exactly two opposite ports have defects and the other two are unmatched.

Set a=399997/1000000. Assign a marginal budget h_C(v) in the chosen normalized cut C as follows:

- A matched vertex of a balanced square: h_C(v)=412997/1000000.
- An unmatched vertex of a balanced square: h_C(v)=386997/1000000.
- Every other vertex: h_C(v)=a.

These are deliberately asymmetric budgets. The first is slightly larger than 2/5, but its counterpart in the second case is smaller. Each unmatched vertex of a balanced square has at least two matched cross-neighbors (its two neighbors along the square).

Fix a vertex v on an isolated square S. The map flipping every vertex of S is an involution on the subset of normalized maximum cuts in which S is balanced. It preserves cut size because exactly two of the four external edges are cut, and preserves normalization because S meets no other square and its own edges stay cut. It exchanges the matched and unmatched states of every vertex of S. Thus their counts on this subset are equal. We do not need independent flippability of several squares; flipping S may affect the statuses of other squares, which is irrelevant to this involution on the subset for S.

As 412997+386997=2*399997, the uniform average over C of h_C(v) is exactly a for every vertex, including vertices not on isolated squares. It is consequently enough to realize these pointwise budgets for each fixed normalized cut.

## 3. Fixed-cut distribution and the stronger exact census

Use precisely the distribution from [maximum-cut closure](maxcut-closure-agent80.md), sections 2--5: choose an active side fairly, independently seed its singleton components with p=301/1000 and each endpoint of an edge component with probability q=310/1000 (neither with probability 380/1000). Select a maximal independent set of the seed-eligible passive side with fair ties, then complete the active side with the seeds retained and with biased edge ties as necessary. This always gives an independent dominating set.

The exact probability formulas are those in the previous manuscript, repeated here in brief for the changed budgets. An unmatched root with m matched cross-neighbors has sum of its passive and active marginals B+p+(1-p)F, where B=(1-p)^(3-m)(1-q)^m and F is the conditional probability that its three passive neighbors are absent. An unmatched passive branch has absence polynomial 1-Z_a Z_b, and a matched branch has 1-Z_a+(1/2)Z_a Z_b Z_c, in the unseeded indicators of its other active labels. For a product of distinct labels T, its expected value is

    (1-p)^(|T|-m_T) (1-q)^(m_T-2*b_T) (1-2*q)^b_T,

where m_T counts matched labels and b_T counts complete defect pairs in T. This accounts exactly for all seed correlations.

For a matched root edge v0 v1, no two of its four cross-neighbors are paired with each other, because the cut is normalized and the graph is triangle-free. Each endpoint has at most one matched cross-neighbor. There are exactly the three earlier types (neither, only v0, both). With B_i the passive marginal, r=1-2q, F_i the conditional availability of vi when neither root is seeded, and J their joint availability, define

    C_i = B_i+q+r(F_i-J),
    C_sum = B0+B1+2q+r(F0+F1-J).

Here C_i is the forced sum before allocating the active tie, and C_sum is the full sum including the joint available mass. Feasibility for general budgets h0,h1 is equivalent to

    C0 <= 2*h0, C1 <= 2*h1, C_sum <= 2*(h0+h1).   (A)

The capacity proof is unchanged: allocate rJ between capacities 2*h_i-C_i. The resulting rational active tie has no effect on any other component or on the passive phase.

### Unmatched roots

The earlier unmatched-root census already enumerated all local maximum-cut patterns, including isolated squares. Its score numerators over denominator 8000000000000000000000000000000 are:

| m | Patterns | Maximum numerator |
|---|---:|---:|
| 0 | 1256 | 6397717529600000000000000000000 |
| 1 | 7278 | 6399948989240000000000000000000 |
| 2 | 50567 | 6188900104239171380000000000000 |
| 3 | 394647 | 5740315675579774843505000000000 |

For m=0,1 the scores are at most 799994/1000000, and for m=2,3 at most 773994/1000000. On dividing by two, all unmatched vertices meet the ordinary budget a, and the unmatched vertices of a balanced square meet their smaller budget.

### Matched roots: remove the previous local restrictions

In the defect-edge census, remove both previous restrictions on matched opposite labels. For a matched root vi, let o_i=1 if it has a matched opposite vertex on an all-cut square, and 0 otherwise. In the enumerated branch data, this is exactly a label common to the two primary neighbor slot sets of vi, with matched flag set. This follows because every square through vi has all its edges cut and every such repeated label gives a square. By section 2, for actual normalized cuts this is precisely the balanced-square matched flag.

First use coarse budgets BUD_i=(400+13*o_i)/1000. Let D=16*1000^10, and write s0,s1,ss for the integer score numerators of C0,C1,C_sum over 1000*D. Let b_i=800+26*o_i. Compute the integer excesses

    E_i = 1000*s_i - b_i*1000*D,
    E_sum = 1000*ss - (b0+b1)*1000*D.

These are scaled excesses above the coarse doubled budgets, with denominator 1000*1000*D = 16000000000000000000000000000000000000. To achieve the sharper budgets h_i=BUD_i-3/1000000 it suffices to check E_i <= -6*D and E_sum <= -12*D. This follows by scaling the desired inequalities (A), without any floating-point division.

The exact modified [C++ census](../sims/fidom_maxcut_full80.cpp) enumerates all patterns for the three defect-edge types, with no restriction on opposite labels. All other enumeration and maximum-cut coverage arguments are literally those of section 5 of the previous manuscript: restricted-growth label partitions, all label matching intersections and outside-mate flags, necessary no-twin and triangle exclusions, and all induced-local-subset flip inequalities. No graph-realizability assumption beyond these necessary conditions is used. It maximizes the three signed excesses separately, with the same safe pruning if none can improve a current maximum. Initialization to a lower candidate bound can only overestimate a maximum, never underestimate it. Results:

| Type | Patterns | Maximum E0 | Maximum E1 | Maximum E_sum |
|---|---:|---:|---:|---:|
| 0 | 47504 | -105260249032000000000000000000000000 | -105260249032000000000000000000000000 | -184189673040000000000000000000000000 |
| 1 | 302760 | -270237873881440000000000000000000000 | -2101535704355200000000000000000000 | -224969066748960000000000000000000000 |
| 2 | 2471430 | -123134182588960000000000000000000000 | -123134182588960000000000000000000000 | -421844344047193920000000000000000000 |

Every excess meets the sharper bound, since D=16000000000000000000000000000000. The exact source asserts the inequalities. The new excess scale still fits signed 128-bit arithmetic: score numerators before multiplication are bounded by 2*1000*D, and the scaled products by 3.2*10^37 < 2^127. The finite monomial and subset computations have smaller bounds. All 3,275,442 prefilter patterns (including unmatched roots) are covered.

By (A) we can choose rational active ties making every matched vertex meet its assigned budget h_C(v). The unmatched-root calculation handles every other vertex. This completes the fixed-cut argument.

## 4. Averaging concludes the general nonclosed case

First sample a normalized maximum cut uniformly, then use its fixed-cut seed/closure distribution. The expected vertex marginal is bounded by the average budget a, as shown by the square involution. Hence FIDOM(G) >= 1/a = 1000000/399997 > 5/2 for all graphs to which normalization applies. In particular every mixture of sparse regions and arbitrary isolated or overlapping square clusters is covered. This removes the obstruction in the immediately preceding partial theorem without changing its seed law.

## 5. Closed cyclic ladders and sharpness

The remaining cube and cyclic ladders were classified in the preceding square-cluster work. The cube has two antipodal vertices forming an independent dominating set; its automorphism orbit has marginal 1/4.

For an ordinary or twisted cyclic ladder with m>=4 rungs, an independent set contains at most one vertex per rung. A vacant rung in an independent dominating set requires both neighboring rungs to be occupied with opposite rail choices transported through the rail edges (one occupied neighbor alone cannot dominate both vertices of a vacant rung). In particular consecutive vacant rungs are impossible, and gaps between occupied rung positions are one or two. Between successive occupied rungs the transported rail choices must be opposite: independence forces this for gap one, domination of the intervening vacant rung for gap two. Consistency around the whole cycle therefore requires an even number k of occupied rungs for the ordinary ladder and an odd number for the twisted ladder. Conversely any such k in [ceil(m/2),m] is attainable: take cyclic gaps one or two summing to m, with alternating transported rail choices. Each vacant rung is dominated from both rails and the chosen vertices are independent.

The minimum independent domination size is consequently the least integer k >= ceil(m/2) with the appropriate parity. Both ladder types are vertex-transitive, so uniform automorphism averaging of a minimum independent dominating set gives every vertex marginal k/(2m). Conversely the sum of marginals of any distribution is its mean set size >=k, implying the same lower bound on its largest marginal. Thus FIDOM=2m/k exactly.

For m=4, k<=3. For m=5, the ordinary ladder has k=4 and the twisted ladder k=3. For m>=6, k<=ceil(m/2)+1<=(m+3)/2<=3m/4. Hence all these graphs other than the ordinary five-rung ladder have FIDOM>=8/3, and the pentagonal prism has exactly 10/4=5/2. This also shows that the universal lower bound in the present class is sharp.

## Evidence and remaining work

Reproduce the exact census and strict Lean checks:

    g++ -O3 -std=c++17 fidom_maxcut_full80.cpp -o fidom_maxcut_full80
    ./fidom_maxcut_full80
    lean --error=hasSorry -DwarningAsError=true MaxCutAverage80.lean

Exact Git blobs: C++ b9281e48ae01e0349762b1deb8d93f89b550d879, SHA256 e2b980a800954c3154d25f227d52ba513394e7a642bc6be5df93b6664b129920; Lean [MaxCutAverage80.lean](../sims/MaxCutAverage80.lean) 5d39ccfec7c50bb4c22db6dc9691651045795c3e, SHA256 3bb08c15b4d16b58ff17a14349d1b9779a6125e10081daaf5510c9b0d094239c. Six strict Lean declarations, four axiom-free and two with standard propext and Quot.sound; they certify the exact tightened integer bounds, balanced budget identity, arbitrary equally sized averaging arithmetic, and excess-tightening algebra. This builds on the eight earlier Lean checks for closure and capacity. The enumeration, graph classification and cut involution remain executable/analytic, not a fully kernel-formalized graph theorem.

No original count change. The remaining unrestricted cubic conjecture consists of graphs with triangles or false twins (apart from the separately handled factors and bipartite subclasses). The normalized-cut/budget method suggests trying analogous local cut symmetries for twin classes or triangle clusters, but the existing census excludes them, so no such extension is asserted.
