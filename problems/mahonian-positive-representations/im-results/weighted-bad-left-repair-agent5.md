# Arbitrary positive bad-left weights: chronological rank repair and full-endpoint band compiler

Agent 5, 2026-12-06. Issue #4104. Author-level analytic theorem, independent review and external priority pending; no new original increment.

## 1. Statement

For a distinct-letter word p and i+1<j write

    w_p(i,j)=a  if p_j<p_(i+1)<p_i,
              b  if p_(i+1)<p_j<p_i,
              0  otherwise,

where a,b>0. Let B_{a,b}(p)=sum w_p(i,j); B_{1,2}=32-1+2(31-2) in the dossier's vincular notation. The earlier [rank-swap compiler](actual-leading-obstruction-agent55.md) covers a>=b but not this actual pair.

**Theorem A (dominated repair).** For every integer K>=1 there is an explicit permutation q of ranks on the positions of p preserving every comparison at positional distance <=K, preserving every original noninversion, and satisfying w_q(i,j)<=w_p(i,j) for every occurrence. For D>=1 put L=K(D+1), R=DL. Form the undirected *endpoint* graph with edge {i,j} iff i+1<j, j-i<=R and w_p(i,j)>0 (i is the descent top; j is the later singleton; the descent bottom is not a graph endpoint). If every vertex has degree <D in this graph, every positive occurrence of q has span <=R. The result holds for either ordering of a,b; the repair depends only on whether b>a.

**Theorem B (positivity).** Let H be any finite signed real combination of contiguous patterns, including contiguous prefix, suffix and exact whole-word terms (bounded-length terms; no noncontiguous anchored comparisons). If F=B_{a,b}+H is nonnegative on every finite permutation, it admits a finite nonnegative real anchored/open expression. If a,b are positive integers and F is integer-valued, the output can be integral, even when the initial coefficients of H are real. Reversing positions and complementing values gives the corresponding right-hand theorem, including 3-21+2(2-31). In particular this removes the a>=b gap for the two actual leading classes v7 and v1 of the constant-anchor classification **for local H**, not for arbitrary signed one-free-block corrections with anchor comparisons. No Mahonian hypothesis is needed. It neither settles unrestricted Q31/Q32 nor contradicts the separate non-Mahonian obstruction for Q=32-1+31-2+1-32.

## 2. Chronological insertion

Construct a total rank order on the prefix, inserting new vertex j without changing the order of earlier vertices. Require each preceding vertex r with p_r<p_j to lie below j, and each preceding vertex v at distance <=K with p_v>p_j to lie above j. These conditions are compatible: for every such r,v, if r<v then original noninversion preservation on the prefix puts r below v; otherwise v<r<j and r-v<=K, so the already preserved local comparison puts r below v. (They cannot be the same vertex.)

The initial candidate insertion gap is the highest below all local upper bounds: just before their minimum in the current rank order, or the top gap if none. This satisfies all lower constraints.

If b<=a, use this gap directly. If b>a, repeatedly apply the following correction. A completed descending edge (i,i+1) with p_j<p_(i+1) is a blocker if the candidate gap lies strictly between its repaired bottom and top (in the sense that insertion would make q_(i+1)<q_j<q_i). Lower the candidate to immediately below the repaired bottom of a blocker. Every required lower bound r has p_r<p_j<p_(i+1). If r<i+1, the prefix noninversion property puts r below the bottom. If r>i+1, the already established occurrence domination for (i,r) excludes r from the interior of this interval, since the original weight a is strictly less than b. It cannot be above the top either, since r is below the present candidate gap. Thus it too is below the bottom. Hence the lowered gap still satisfies every lower constraint, and it retains every upper constraint. The gap decreases strictly in the finite order, so the correction terminates. The literal implementation chooses the blocker with lowest repaired bottom; any order suffices.

The new order preserves all preceding noninversions and local comparisons by construction. A positive repaired occurrence requires an original descent and original inversion from i to j. An original crossing of weight b cannot become below-bottom, since p_(i+1)<p_j is a preserved noninversion. A below-bottom occurrence of weight a can become crossing only when b<=a, since otherwise the correction prohibits this. No previous comparison changes. Induction therefore proves all three assertions on q. Standardize the final order to obtain literal ranks.

## 3. Record-maxima chain and the radius

Write "top" for the first vertex of any descending adjacent pair in q. Suppose w_q(u,j)>0. Let h<=u be a top whose repaired value q_h is greatest among all tops at positions <=u. Then q_h>q_j and h is itself a record top (greatest among tops up to h).

For any such current record h with h<=j-2 and q_h>q_j, look for the earliest t with h<t<=j-2 and

    q_t > q_h > q_(t+1).

If one exists, set s=t+1; otherwise set s=j. In either case q_s<q_h. The following holds for *every* vertex x with h<x<=s and q_x<q_h:

    there is a local upper v_x, x-K<=v_x<x,
    with q_x<q_(v_x)<=q_h.                            (1)

Indeed take the minimum local upper in the repaired prefix rank order. If none exists or its repaired value is above q_h, the initial insertion gap is above h. To end below h, a lowering step must cross its rank. Such a step would have a completed blocker whose top is strictly above q_h and whose bottom is at or below q_h. Its top cannot precede or equal h by the record condition. The bottom cannot equal h, since that would make h-1 a previous larger top. Thus it is a strict descending crossing of q_h at some t' with h<t'<=x-2. This contradicts either the earliest crossing t (since x<=t+1) or its absence. If b<=a there is no lowering step at all. Consequently the minimum local upper exists and lies at or below h in rank order, as claimed. Insertion always lies strictly below this upper; later insertion preserves the comparison.

Starting at s, trace (1) backwards until the position first reaches <=h. All intermediate values remain strictly below q_h, except possibly the last vertex whose position is h. Read the path in reverse: it starts at position <=h, has increasing positions with increments <=K, and every subsequent vertex is at a position >h and has value below q_h. If s-h>L=K(D+1), the first D+1 vertices after h exist, all at positions <=h+L. At most one is h+1. The other at least D vertices are distinct positive repaired neighbors of top h, hence original positive neighbors. They lie in the radius R>=L. This contradicts the degree hypothesis. Therefore

    s-h <= L.                                          (2)

If t exists, choose h' as the greatest-valued top through position t. Then h<h'<=t<h+L+1, q_(h')>q_h>q_j, and h' is again a record top. Repeat. Positions strictly increase and are <=j-2, so the procedure ends in the no-crossing case. This gives a chain h_0,...,h_m of increasing positions, all repaired and therefore original positive neighbors of j, with

    h_0<=u, h_(k+1)-h_k<=L, j-h_m<=L.

If j-u>DL, then j-h_0>DL. Read the chain backwards in distances from j. The first distance is <=L and the successive increments are <=L. If there are fewer than D records, the final distance is <=DL, contradiction. Otherwise the first D records all have distinct distances <=DL, so j has at least D original positive neighbors in the band, also a contradiction. Thus j-u<=R. This proves Theorem A.

The proof really needs both endpoint roles, not just descent-top degree. For m>=3 take the m triples

    (u_i,l_i,t_i)=(4i+8,4i+1,4i+6), i=0,...,m-1,

in that order, followed by z=0. Each descent top u_i sees at most three original positive occurrences (t_i, l_(i+1) if present, and z). No other descent top exists. Yet for b>a every repair preserving distance-2 comparisons and nonincreasing weights must keep z below l_0: distance two first forces z<l_(m-1), then l_(i+1)<t_i<u_i (both comparisons within distance two) forces z<u_i by induction. Since the original (u_i,z) has weight a, z cannot enter the crossing interval of weight b, so z<l_i. This gives an arbitrarily distant unavoidable occurrence at u_0. There is no contradiction to Theorem A: the terminal z has large singleton degree. It refutes a radius bound in terms only of global top degrees for this stronger per-occurrence domination property, not positivity.

## 4. Clipping and exact positivity

Choose K>=1 at least the maximum selected length minus one among contiguous terms of H. Thus repair preserves the value of H on every word. Deleting s>=1 positions and splitting into nonempty contiguous runs p_1,...,p_e loses only contiguous occurrences meeting a deleted position: for an open term of length k at most k*s. For a contiguous anchored term, its count is <=1 on each word, and e<=s+1; its absolute change is <=s+2<=3s. Thus with C equal to the sum of k times absolute coefficients of open terms plus three times the absolute coefficients of anchored terms, we have

    H(p) >= sum H(p_t) - C*s.

For s=0 the identity is exact. Bounded constants can be included with the same bound. All arguments include words of length below the pattern lengths.

Choose integer D>=1 with min(a,b)D/2>=C, and R=DK(D+1). Let B_R be the sum of the original weighted occurrences with span <=R. Delete exactly the vertices with endpoint graph degree >=D in that band, and split into contiguous runs. Every run's original endpoint graph has degrees <D, since it is a subgraph of the original graph and no new positional adjacency is created inside a contiguous run. Apply Theorem A separately in each run, obtaining q_t. Its total B-value is bounded by the original band weight of edges entirely in that run: the repair is pointwise dominated and every positive repaired span is <=R.

Each high vertex accounts for at least D incident original band edges. Their union has weight >= min(a,b)Ds/2, by double counting at most twice. These edges are disjoint from all run allocations. Hence

    B_R(p) >= sum B_{a,b}(q_t) + min(a,b)Ds/2.
    B_R(p)+H(p) >= sum F(q_t) + (min(a,b)D/2-C)s >= 0.

If no high vertices exist, the same inequality follows by repairing the whole word. Empty runs require no terms.

The clipped function B_R+H is a signed finite one-free-block expression: for every d=2,...,R select the consecutive block of length d+1, with its first two positions a descent and its last position in the corresponding rank range. Sum over all permitted relative orders. Therefore the [linear positivity theorem of A55](general-growth-and-linear-positivity-agent55.md) gives a nonnegative real anchored/open representation of this residual, and an integral one if its values are integers. When F,a,b are integral, B_R+H=F-(B-B_R) indeed has integer values. The discarded complement is explicitly nonnegative: select a consecutive block of length R+1 starting at a descent top and a later singleton beyond that block, assign weight a or b according to its relation to the first two letters. For every far occurrence this selection is unique. Summing over the allowed relative order types yields a finite positive expression, integral for integral weights. This proves Theorem B. Reversal of positions and complementation of ranks transforms the bad-left statistic into the stated right-hand one, preserves contiguous corrections and interchanges left/right anchors.

## 5. Evidence and limits

- [Literal checker](../sims/check_weighted_repair_agent5.py), Python stdlib only. PASS 56,217 literal repairs, 260,002 record-chain edge certificates, 12,144 nonempty-high clipping cases and four top-only obstruction instances. Exhaustive n<=7 for K=1,2,3 and three weight pairs, plus 3,000 seeded varied words; verifies every comparison and triple weight, the exact record-chain path, and the budget. These tests are diagnostics, not the proof.
- [Lean core](../sims/WeightedRepairAgent5.lean), Lean 4.36.0-rc2, Std only: seven named theorems with kernel PASS and axiom reports restricted to propext, Quot.sound, Classical.choice. These prove weight domination from comparison/interval hypotheses, lowering feasibility in rank coordinates, step and strictness bounds, the two distinct-neighbor certificate arguments, and scalar clipping budget. The construction of the permutation order, the record path existence, the occurrence representation and application of A55's linear compiler are analytic, not claimed end-to-end formalized.

Next: handle arbitrary fixed-anchor comparisons. Such comparisons impose additional upper bounds not within K positions, so they cannot just be inserted in (1). Need a new boundary-aware repair or a distribution-sensitive alternative. Also consider combined left/right kernels, which may not have a one-sided chronological repair. Existing general-growth, inversion, major and containment results remain unchanged; no original count.
