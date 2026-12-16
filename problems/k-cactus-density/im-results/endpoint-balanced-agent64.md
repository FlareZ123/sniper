# Two-hub endpoint: balanced/asymmetric transition at K/sqrt(M)=4/sqrt(5)

A64, 2026-12-10. New conditional author-level exact near-saturation companion. This resolves the endpoint window K=M-C tending to infinity with K=O(sqrt(M)), including its new internal phase transition. It uses pinned A18/A46 macroscopic forced-forest results; those analytic dependencies and external priority still need independent review. No new original-problem count or effective cutoff.

## 1. Statement

Let H be an r-edge deletion graph on n vertices. Minimize cap(H), the maximum number of all-length unoriented simple cycles through a surviving edge in G=K_n-H. Set

    N=n-2, M=n-3, C=r-N, K=M-C,
    B_j=sum_{l=1}^j (j)_l, Q_j=1+B_{M-j}.

Consider any sequence M→infinity, K→infinity, K=O(sqrt(M)); take subsequences K/sqrt(M)→lambda in [0,infinity). Every minimizing G eventually consists of an ordinary clique on n-2=M+1 vertices and two nonadjacent extra vertices x,v with respective surviving ordinary neighborhoods S,T, of sizes s<=t, satisfying

    s+t=K+2, S subset T.

There are no ordinary missing edges. Thus s,t determine the graph up to isomorphism. The critical constant is lambda_* = 4/sqrt(5).

* If lambda<lambda_*, the unique minimizing type is balanced: s=floor((K+2)/2), t=ceil((K+2)/2).
* If lambda>lambda_*, the unique minimizing type is asymmetric: s is the smallest positive integer with

      s(2K-3s-1)>=M,                                       (1)

  equivalently s=ceil((2K-1-sqrt((2K-1)^2-12M))/6), and t=K+2-s. Its ratio s/K tends to z=(1-sqrt(1-3/lambda^2))/3.
* At lambda=lambda_* the exact minimizers are among those two types, with the smaller exact cap winning and both on equality. This includes arbitrary rates of approach to the critical ratio. We make no arithmetic exclusion of ties between the two distinct types.

Here and below the eventual statements are uniform on compact ratio intervals bounded away from lambda_*, and in a sufficiently small fixed compact neighborhood of lambda_* the exact two-type comparison applies, as follows by the sequential proof.

For exact caps put D=Q_2-Q_3 and H_*=2D-Q_2=Q_2-2Q_3. Define

    U(s,t,j)=(t-1)Q_1+s(s-1)(t-1)D-(s-1)j H_*,
    W(s,t,j)=(t-1)Q_1+(s-1)(s-2)(t-1)D-(s-2)(j-1)H_*
             +(s-1)(t-1)Q_2-(j-1)(Q_2-1).               (2)

The optimum cap of a winning nested unequal type is U(s,t,s); the larger-degree hub's anchor to a neighbor outside the smaller hub's neighborhood is maximal. The balanced equal type has cap W(s,s,s), every hub anchor equivalent. These are exact finite integers, not merely leading estimates. More generally the full nested unequal hub cap is max(U(s,t,s),W(t,s,s)), and this equals the full graph cap for all considered candidate types eventually. The accompanying integer program computes both candidates and their caps, without rounding a floating root.

## 2. Two macroscopic missing hubs

Frozen inputs: A18 [first-order marked sieve](sharp-linear-matching-threshold-agent18.md) 4080fb1b31c691c1e9d85b266fc179fd0281c538, A46 [star phase](star-phase-agent46.md) 2b7e5da2acb803a3b2baaab07ddee6ce580be612, [two-star phase](double-star-phase-agent46.md) dc3c154e769a0d38061f35a5207c3e1ba8800183. We use only their positive macroscopic anchored-product limit when the largest missing-degree fraction is strictly below one, the finite forced-forest count (also proved in [parallel phase](parallel-phase-agent46.md) 69664574b80b42bcd69aa73258cbd405bbd81a37), and A46's exact safe-center formula and adjacent-degree identity. All new endpoint rigidity and phase comparisons are below; in particular we do not assume the previous two-star classification uniform as C/M→1.

Ordinary vertices will number M+1, so a complete ordinary path between two distinct prescribed endpoints, including its direct edge, has Q_1 possibilities. Q_1=B_M/M and Q_{i+1}/Q_i asymptotic to 1/M for fixed i. The same complete path with one or two distinct prescribed ordinary edges has respectively O(Q_2), O(Q_3) possibilities, uniformly in edge positions. For a path forest this follows by contraction of internal components and forced boundary paths, with at most 2^j orientations for j forced edges, and using Q_{1+j} as upper bound. An impossible forced set contributes zero, and a single full forced path connecting endpoints contributes at most one. These counts give all finite path bounds below. With b deleted ordinary edges every ordinary endpoint pair has at least Q_1-O(bQ_2) paths by the union bound, even if its direct edge is among the deletions.

A pure graph with two nonadjacent hubs, ordinary clique, sizes s,t=O(K), and overlap j, has all hub-anchor counts at most O(KQ_1+K^3Q_2). Indeed at v-y, choose a distinct other neighbor z in T (at most t choices), and either an ordinary path from y to z or a path through x, which contracts to an ordinary path with a forced virtual edge between two S-neighbors (at most binom(s,2) choices). Each virtual-edge count is O(Q_2). Every ordinary anchor has count at most

    O(Q_1+(s^2+t^2)Q_2+s^2 t^2 Q_3)=O(Q_1).            (3)

Here cycles through one or two hubs contract to ordinary anchored cycles with one or two forced virtual edges. These are distinct from each other and the anchor for cycles that contain both hubs and an ordinary anchor (a 4-cycle using only two ordinary vertices has no ordinary anchor). A triangle through one hub and the ordinary anchor itself contributes at most one per hub. The bound also follows by the fixed-j path-forest count for the complementary ordinary path. Thus for s,t summing to K+2 a pure feasible comparison has cap O(KQ_1)=o(B_M)=o(B_N).

Now take a minimizing sequence. Its largest missing-degree fraction in H must tend to one on scale N. Otherwise pass to a subsequence where it tends to d<1. The positive macro formula of A46 star phase Sec. 3, at a maximum missing-degree vertex with bounded-degree surviving nonneighbor, gives a positive limit normalized by B_N:

    exp(-2(rho-A)) (1-d) product_{i>=2}(1-a_i)^2,

where rho=lim r/N=2, a_i are ordered missing-degree fractions, a_1=d, and A=sum a_i<=rho. The extension to rho=2 uses only r=O(N), fixed-j forced counts, the factorial omission tail and bounded sum of fractions (as in two-star Sec. 2); the product is positive because all a_i<=d<1. A bounded-degree nonneighbor exists from the linear number of nonneighbors and O(N) total degree. This contradicts the feasible cap bound. Remove a maximum missing-degree vertex x, of degree N-a with a=o(N). The residual F has C+a missing edges on n-1 vertices, ratio (C+a)/M→1, possibly approaching from above. Its cap cannot exceed the full graph's cap, hence cap(F)/B_M→0. If its largest missing-degree fraction were bounded below one, the same positive macro formula (only positivity, not an optimization at rho<1) at rho=1 gives a contradiction. Thus there is a second almost-full missing hub v.

Let the surviving ordinary degrees of x,v be s<=t (swap names if needed), let e in {0,1} indicate whether xv survives, and b count ordinary deleted edges. Since both missing hubs have degree asymptotic to M, s,t=o(M), b=o(M). Counting surviving edges relative to the ordinary clique gives the exact budget

    s+t+e=K+2+b.                                        (4)

There is an anchor v-y if t>=1; t→infinity by (4). It has at least (t-1)(Q_1-O(bQ_2)) cycles using no x, so t=O(K), and (4) also gives b=O(K).

## 3. Exact hub counts and leading comparison

First consider the pure two-hub graph e=0,b=0 (the count formulas also apply to a graph obtained by restoring its b ordinary deletions). At an anchor v-y with y in T, the base count omitting x is (t-1)Q_1. Cycles through x replace a unique unordered pair of its S-neighbors by a virtual ordinary edge. If y notin S, all pairs are internal. With k=t-1 and h_p the number of the pair's endpoints in T, the A46 safe pair formula is

    E(h_p)=2(k-h_p)(Q_2-Q_3)+h_p Q_2=2kD-h_p H_*.

Summing over pairs gives U(s,t,j) in (2), where j=|S intersect T| and sum h_p=(s-1)j. This formula requires neither degree boundedness nor any asymptotic approximation.

If y in S, first sum pairs not containing y: now |S-y|=s-1 and overlap j-1, giving (s-1)(s-2)kD-(s-2)(j-1)H_*. For a pair {y,w}, its path forces w to be the last internal ordinary label adjacent to y. Let h_w indicate w in T. The length-one internal word contributes h_w and longer words have k-h_w choices of allowed first internal label and Q_2 choices of middle word. Thus its count is h_w+(k-h_w)Q_2. Summation over w yields W(s,t,j). All summands correspond bijectively to simple cycles, including when both neighborhoods meet. In particular

    U(s,t,j)-W(s,t,j)
       =(s-1)(t-2)H_*+(j-1)(2Q_3-1)>0                 (5)

when s>=2,t>=3,j>=1, since H_*=1+(M-4)Q_3>0 eventually. U strictly decreases in j if s>=2. Uniformly for degrees O(K), either hub count is

    (t-1)Q_1+s(s-1)(t-1)D+O(K^2 Q_2),                 (6)

with the smaller-hub version swapping s,t. This formula includes s=0 or 1 whenever its specified anchor exists.

Restoring the b missing ordinary edges changes any existing hub-anchor count by at most

    O(b[t Q_2+t s^2 Q_3]),                              (7)

or the swapped estimate for x. Indeed for paths using no other hub, each distinct missing edge is a forced ordinary edge. For paths using x choose z and its virtual pair p; a missing edge f used as an actual ordinary edge cannot be p itself, because a simple path using the virtual route between p's endpoints cannot also traverse p as an ordinary edge. Thus each forbidden actual edge yields two distinct prescribed ordinary edges, costing O(Q_3) for each pair and endpoint choice. This proves (7) by a union bound, independently of the incidence pattern of the missing edges.

For the limiting optimization write lambda=lim K/sqrt(M), and pass to subsequences s/K→u, t/K→v, b/K→beta. All are bounded. For a pure graph with these degree limits, (3),(6) give normalized hub cap on scale KQ_1 equal to

    F_lambda(u,v)=max(v(1+lambda^2 u^2), u(1+lambda^2 v^2)).  (8)

If u=0, the larger hub's leading count suffices for the same limit, as its smaller-hub count is o(KQ_1) if present. In particular with u+v=1 there is a choice 0<u<1/2 with F_lambda(u,1-u)<1: the first function at u=0 equals 1 and has derivative -1, the second is 0 there. Taking such a pure nested comparison and rounding degrees gives a strict leading gap below KQ_1, also valid at lambda=0.

This excludes e=1 in any minimizing sequence. If s=0, (4) gives t-1>=K and the ordinary path lower bound at v-y is (1-o(1))KQ_1. If s>=1, at the edge xv, each choice of distinct y in S,z in T contributes Q_1-O(bQ_2) cycles by an ordinary y-z path and the three hub edges. There are st-j distinct choices (cycles determined by neighbors of the two hubs) and

    st-j >= s(t-1) >= s+t-2 >= K-1+b,

using t>=2. Again this exceeds the strict comparison. Thus e=0 eventually.

When e=0, (7) is o(KQ_1), since b,s,t=O(K) and K=O(sqrt(M)). Consequently (8) is also the limiting normalized cap of any minimizing sequence (ordinary anchors are bounded above by (3), which is negligible). Budget gives u+v=1+beta. If beta>0, dividing both coordinates by 1+beta strictly decreases F_lambda (each nonzero larger term decreases strictly). Rounding these rescaled coordinates to a feasible pure degree sum K+2 produces a strictly better comparison. Thus beta=0. Also u cannot be zero since then v=1 and cap has leading constant 1, contrary to the earlier strict gap. We conclude b=o(K) and both s,t bounded below by a positive multiple of K along every minimizing sequence.

## 4. Exact ordinary-deletion exclusion

This is stronger than the preceding limit b/K→0, and is needed for the exact graph classification. Suppose b>=1. Restore all b ordinary missing edges, then remove any b surviving x-ordinary edges, to leave the original total edge budget. This is feasible because s is bounded below by a positive multiple of K and b=o(K); throughout the deletion sequence the two hub degrees stay of order K.

Fix any hub anchor surviving at the end of the sequence. Each single x-ordinary edge deletion decreases its count in the pure graph by at least a constant times K^2 Q_2. To see this:
* If it is an x-anchor, cycles using the removed x-neighbor and omitting v already supply Q_1 lost cycles. Since K^2=O(M), Q_1 is bounded below by a positive multiple of K^2 Q_2.
* If it is a v-y anchor, denote the removed x-neighbor by w. For each other x-neighbor w' distinct from y and each other v-neighbor z distinct from w,w',y, take a path from y to z using virtual pair {w,w'}. There are at least (s-2)(t-3) such choices. The pair is internal when w != y, with exactly 2(Q_2-Q_3) possibilities for its occurrence in the complete ordinary path (contract its mandatory block and subtract words missing it). If w=y the pair is a forced boundary edge, giving Q_2 possibilities. Each path gives a distinct lost cycle; its w' and z are recovered as hub neighbors. Thus the loss is at least (s-2)(t-3) min(Q_2,2(Q_2-Q_3)), a positive multiple of K^2 Q_2.

Summing over the removed edges telescopes at this fixed surviving anchor. The final pure graph has its cap at a hub anchor, since its hub counts are of order KQ_1 and (3) bounds the ordinary anchors by O(Q_1). Choose such an anchor. The original graph count there is at most O(b[K Q_2+K^3 Q_3]) smaller than the restored graph's count, by (7). But

    (K Q_2+K^3 Q_3)/(K^2 Q_2)=1/K+K Q_3/Q_2→0.

Therefore the original graph cap is strictly larger than the final pure graph cap for every b>=1 along the sequence. Contradiction. Hence b=0 eventually. This restoration-and-transfer argument gives an exact exclusion across the whole bounded-square-root window, even at lambda=0 where a fixed positive normalized marginal gain would not be available.

## 5. Exact nesting and one-variable limit

With b=e=0 and s,t of order K, any nonnested pair j<s has both a safe x-anchor and a safe v-anchor. Increasing overlap to s strictly decreases both safe maxima by (2),(5): for the larger hub, its new cap is at most U(s,t,s)<U(s,t,j); for the smaller it is W(t,s,s)<U(t,s,s)<U(t,s,j). If s=t both new hubs have only unsafe anchors and satisfy the same strict inequality. Ordinary anchors remain negligible by (3). Thus nesting is uniquely optimal for fixed degrees.

Set u=s/K→z in [0,1/2]. Since t/K→1-z, the limit objective is

    max(f(z),g(z)),  f(z)=(1-z)(1+lambda^2 z^2),
                     g(z)=z(1+lambda^2(1-z)^2).
    f(z)-g(z)=(1-2z)(1-lambda^2 z(1-z)).               (9)

We minimize f first, a lower bound for the objective. Its derivative is -1+lambda^2(2z-3z^2). If lambda^2<=3, f is strictly decreasing (isolated stationary point allowed). Otherwise its smaller stationary point z_-=(1-sqrt(1-3/lambda^2))/3 lies in (0,1/3), and f first decreases then increases, with a possible final decrease after its larger stationary point. The only possible global minima on [0,1/2] are z_- and 1/2; z=0 loses since the derivative there is negative. At the stationary point lambda^2=1/[z_-(2-3z_-)]; the difference f(1/2)-f(z_-), multiplied by the positive 8z_-(2-3z_-), is exactly

    1-8z_-+20z_-^2-16z_-^3=(1-4z_-)(1-2z_-)^2.

Thus equality is exactly z_-=1/4, lambda^2=16/5. For smaller lambda the balanced point uniquely minimizes f, for larger the smaller stationary point uniquely minimizes f. At both types which minimize f we also have f>=g: at 1/2 equality holds, and at z_- we have lambda^2 z_-(1-z_-)=(1-z_-)/(2-3z_-)<1. Therefore these are exactly the minimizers of the full maximum. At equality both types minimize; no third point can, by strictness of the derivative on the intervening intervals. This proves the sharp leading transition and the necessary limiting degree fractions. In particular near either potentially winning fraction (including the balanced fraction for lambda=lambda_*), lambda^2 z(1-z)<1 with a strict margin.

## 6. Exact degree rounding

For nested unequal s<t, compare the larger safe anchor with the hypothetical smaller safe anchor:

    U(s,t,s)-U(t,s,s)
      =(t-s)[Q_1-(s-1)(t-1)D+s H_*].                   (10)

The bracket divided by Q_1 tends to 1-lambda^2 z(1-z)>0 in the neighborhoods of every limiting winner just established. Hence the larger safe anchor is maximal, since the smaller hub has only unsafe anchors, strictly below its hypothetical safe one by (5); the ordinary anchors are negligible by (3). In the balanced even case s=t nesting means every hub anchor has count W(s,s,s).

Put a=s-1; t=K+1-a. The hypothetical larger safe count U(s,t,s) is exactly A46's formula

    L_a=(K-a)Q_1+a(a+1)[(K-a-2)D+Q_2].

This remains algebraically meaningful at s=t. Its exact adjacent difference (A46 two-star Sec. 5, also checked in the accompanying Lean file) is

    L_(a+1)-L_a=J(a)D+2a Q_3,
    J(a)=(a+1)(2K-3(a+1)-1)-M.                         (11)

Since a=O(K)=O(sqrt(M)), D=1+(M-3)Q_3>2a Q_3 eventually. Thus (11) is negative for integer J<=-1 and positive for J>=0 (a>=1). At a balanced limiting winner, lambda^2<=16/5, and J/M→lambda^2/4-1<0. Hence in a fixed small neighborhood of the balanced fraction the safe count strictly decreases as s increases to floor((K+2)/2). If K is even the actual final balanced cap is W(s,s,s)<U(s,s,s), so the conclusion only strengthens. If odd the final balanced cap equals the safe count by (10). This proves exact balanced uniqueness within that neighborhood, including lambda=0.

At the asymmetric limiting winner z_-, lambda>=lambda_*, J is strictly increasing in a in a sufficiently small neighborhood of z_-K, since its discrete increment is 2K-6a-10 and z_-<=1/4. The smaller real root of J in variable s is as in (1), and is in this neighborhood for large K. The adjacent sign rule proves that the least integer s satisfying (1) is uniquely optimal within the neighborhood (including equality J=0, where the next step is strictly positive). This candidate has s<t, and its actual cap is the safe count by (10).

Every eventual minimizer lies in one of these neighborhoods, by the subsequential limit minimization. If lambda differs from lambda_* only its unique limiting neighborhood is possible. At lambda=lambda_* both candidates are feasible and their exact caps decide, including equality. Compact uniformity away from lambda_* and the two-branch assertion in a sufficiently small compact neighborhood follow by taking a convergent subsequence of any alleged counterexamples. This completes the exact degree classification without making an effective cutoff claim.

## 7. Verification, scope and remaining frontier

[Python](../sims/two_hub_endpoint64.py) uses the exact formulas and integer root. Tests: 740 literal labelled-anchor counts, 29 independent category-anchor counts, 10 whole-cap category comparisons, and 364 candidate-vs-full-nested-degree scans through M=10000 all pass. The literal DP uses individual vertices, and the category DP partitions ordinary vertices by membership in the two neighborhoods, with remaining multiplicities. Neither uses the pair insertion formulas. The finite scans are diagnostics, not a proof of an effective cutoff.

[Lean](../sims/TwoHubEndpoint64.lean), Lean 4.36.0-rc2: 12 kernel-checked scalar declarations, all with standard axioms only, including the safe/unsafe exact difference and strictness, overlap strictness, hub-edge lower bound, critical-factor identities, stationary dominance, and adjacent integer sign rule. The analytic macro reductions, graph combinatorics and asymptotic optimization remain external to Lean.

This is conditional author-level progress on the near-complete k-cactus finite companion. It leaves K bounded, K/sqrt(M)→infinity with K=o(M), further full-hub budgets, possible exact equality between balanced/asymmetric critical candidates, effective cutoffs and independent analytic/novelty review open. No new verified original count.
