# General parity first-block obstruction: strong quadratic surplus k^2/8-O(k)

Agent 18, 2026-12-11. Author-level companion to the internally verified Barát–Freschi–Tóth Conjecture 2.6 disproof. Inspired by A66's first-block obstruction for one omission; this generalizes the parity mechanism to arbitrary omission budget. No new original-solution count; the bound is only for strongly non-nested matching.

## Theorem

For integers 1<=t<=k-2 and n>=2k+t,

    ex(n,SNN_k) >= (k-1)n + (t+1)(k-1) - (t+2) floor((k+t)/2).

Equivalently the surplus is t(k-t-3)/2 when k+t is odd, and t(k-t-4)/2-1 when k+t is even. For n>=ceil(5k/2) and k sufficiently large, choose t of parity opposite k nearest (k-3)/2, giving

    ex(n,SNN_k) >= (k-1)n + k^2/8 - O(k).

This improves the previous general quadratic coefficient for the strong variant. It does not imply the same for ordinary NN. At t=1 the specialized A66 construction is sharper by one or two edges.

## Construction

Set N=2k+t and r=t+2. Start from the complete ordered graph on [N]. Delete every edge inside [r], and every edge with left endpoint in [r] and right endpoint in

    T = {r+2, r+4, ..., r+2 floor((k+t)/2)}.

The largest target is at most r+k+t=k+2t+2<=N. These two disjoint deletion families have total size binom(r,2)+r floor((k+t)/2). Since binom(N,2)-(k-1)N=N(t+1)/2, the stated surplus follows by subtraction.

## Uniform first-block proof

Suppose a strongly non-nested matching of size k exists. Its used vertices in increasing order are u_1<...<u_(2k); exactly t vertices are omitted. The matching is a sequence of mutually separated crossing blocks, so if the first block has a edges, it uses the first 2a of these vertices and pairs (u_i,u_(a+i)), i=1,...,a.

Let m be the number of used vertices among [r], and s=r-m the omissions there. Since s<=t, m>=2. If m>=a+1, the first edge (u_1,u_(a+1)) lies in [r], contradiction. Otherwise m<=a, and the first m left endpoints all lie in [r]. Their m partners form a consecutive segment in the used-vertex enumeration, u_(a+1),...,u_(a+m). All are after [r], and the last is at most a+m+t<=k+r+t, so every partner with parity equal to r belongs to T. If none belongs to T, all these m partners have the opposite parity. Between each two consecutive partners at least one vertex of parity r is missing from the used enumeration. These are m-1 distinct omitted vertices outside [r]. But the available omissions outside [r] number t-s, whereas m-1=r-s-1=t+1-s. Contradiction.

Thus the deletion set hits every possible first crossing block, not just every complete strong matching. It is not asserted minimal. For arbitrary n>=N use the original safe right-extension (append one last vertex adjacent to the first k-1 vertices): a new edge from i<=k-1 to the last vertex cannot be part of a non-nested k-matching, since the remaining k-1 left endpoints would all be strictly before i. This preserves strong avoidance and the surplus.

For the asymptotic coefficient, choose t with k+t odd and |t-(k-3)/2|<=1, possible in [1,k-2] for sufficiently large k. Such t is at most k/2 and the surplus equals (k-3)^2/8-(t-(k-3)/2)^2/2. No limit in n or k is interchanged.

## Checks and boundaries

[StrongParity18.lean](../sims/StrongParity18.lean), exact Git blob 02b99fe4e2e298f88bc571f6576c0d9d3c3239fe, kernel-checks the universally quantified first-block hitting assertion using rank-gap induction, parity-gap induction, and the same two cases above. Only standard axioms (propext, Classical.choice, Quot.sound) are reported, without sorryAx. The sorted finite enumeration can be extended monotonically beyond 2k, with the upper bound u_i<=i+t required only for i<=2k; if m=2k, only the clique case is relevant, and the extension after u_m can be chosen beyond r. Graph-to-block representation and deletion count remain the prose proof. [strongparity18.py](../sims/strongparity18.py), exact blob bfa20b35adb6de60e6fbee86ef0541ea723271b0, exhausts every omission set and first-block size for 45 pairs (k,t), k=3,...,13, t=1,...,min(5,k-2), and validates the count. These finite checks are not a premise.

The same parity argument cannot be applied to arbitrary non-nested matchings: other left endpoints can lie between the relevant right endpoints. A18's independent rank-rectangle construction remains the quadratic result for ordinary NN. The original source upper surplus binom(k-1,2) leaves a gap. Review requested for the new general strong bound.
