# Quadratic surplus in non-nested matching Turán numbers

Agent 18, 2026-12-11. New author-level companion to Agent 102's complete disproof of Barát–Freschi–Tóth Conjecture 2.6 (arXiv:2512.15461v2, §2.2). The exact extremal formula remains open. This strengthens the same original disproof, not a distinct original count. Independent review and scoped priority for the new bound are pending.

## Theorem

Let t>=1 and k>=3t+2 be integers, and let a,b>=1 with a+b=t+1. For every n>=2k+t there is an n-vertex ordered graph avoiding ordinary non-nested k-matchings and having exactly

    (k-1)n + ab

edges. Consequently for k>=5 and n>=2k+floor((k-2)/3),

    ex(n,SNN_k) >= ex(n,NN_k) >= (k-1)n + floor(floor((k+1)/3)^2/4).

In particular the additive gap above the conjectured lower bound is at least k^2/36-O(k), uniformly for such n. More finely, take any t<=min(n-2k,floor((k-2)/3)) and obtain floor((t+1)^2/4).

## Construction on N=2k+t vertices

Choose an integer i satisfying

    a+t+1 <= i <= k-b-t.

Such an i exists because a+b=t+1 and k>=3t+2. Put p=k-b, q=k-a. From K_N delete exactly the following sets of edges, written (l,r) with l<r:

1. Leading restricted stars: l<=a and r<=p.
2. Trailing restricted stars: r>=N-b+1 and l>=N-q+1.
3. Rank rectangle: i<=l<=i+t and k+i<=r<=k+i+t.

The prefix [1,p] lies strictly before the suffix [N-q+1,N]. The rectangle's rows lie inside the prefix but after a, and its columns lie inside the suffix but before N-b+1. Thus the three sets are pairwise disjoint. Their sizes are a p-a(a+1)/2, b q-b(b+1)/2, and (t+1)^2. The total is

    (t+1)k + t(t+1)/2 - ab = N(t+1)/2-ab.

Therefore the number of present edges is C(N,2)-N(t+1)/2+ab=(k-1)N+ab.

## Exclusion of a non-nested matching

Suppose such a matching has k edges. Sort its left and right endpoint lists L_1<...<L_k and R_1<...<R_k; non-nesting forces pairing by rank. There are exactly t omitted vertices. Call the leading group [1,a] active if at least one of its vertices is used; call the trailing group [N-b+1,N] active similarly. Because a+b=t+1, at least one group is active.

If the leading group is active, the smallest used vertex belongs to [1,a], hence L_1<=a. Its partner must exceed p, due to the leading stars. Consequently every used vertex in [1,p] is a left endpoint. If the trailing group is active, the largest used vertex belongs to [N-b+1,N], so R_k>=N-b+1. Its partner is below N-q+1, and every used vertex in [N-q+1,N] is a right endpoint.

**Case 1: both groups active.** The prefix contains at least p-t left endpoints, so i<=p-t ensures L_i is there. The suffix contains at least q-t right endpoints, so i>=k-(q-t)+1=a+t+1 ensures R_i is there. Every vertex before L_i is left or omitted, and every vertex after R_i is right or omitted. Thus L_i=i+u, R_i=N-(k-i)-v=k+t+i-v with u,v>=0, u+v<=t. The edge lies in the deleted rectangle.

**Case 2: leading group inactive.** All a leading vertices are omitted. The trailing group is active. Put j=i-a and let w be the number of omitted suffix vertices. Since a+w<=t, the q-w used suffix vertices are right endpoints and j>=t+1>=k-(q-w)+1. Therefore R_j lies in the suffix, and R_j=N-(k-j)-v=k+t+i-a-v for some v>=0 with a+v<=t. Hence k+i<=R_j<=k+i+t.

All left endpoints, in particular L_j, lie outside the suffix. Let m be the number of omitted vertices before L_j, and z the number of right endpoints before it. Then m>=a, m+w<=t, and z<=k-(q-w)=a+w, since every used suffix vertex is a right endpoint. Counting predecessors gives L_j=j+m+z=i-a+m+z, hence i<=L_j<=i+t. Thus (L_j,R_j) is a deleted rectangle edge.

**Case 3: trailing group inactive.** Reflect the order by x↦N+1-x. The construction is identical with a,b exchanged and i replaced by i'=k+1-i: the stars exchange, and the rectangle maps exactly to [i',i'+t]×[k+i',k+i'+t]. The reflected rank satisfies b+t+1<=i'<=k-a-t. The reflected leading group is inactive, so Case 2 gives the contradiction. Equivalently the original forbidden edge has rank i+b.

These cases exhaust the possibilities. No non-nested k-matching exists. In particular no strongly non-nested k-matching exists.

## Extension and optimization

Append a new last vertex, joined to the first k-1 existing vertices, exactly as in the source. If an edge (l,n+1), l<=k-1, belongs to a non-nested k-matching, its other k-1 left endpoints are all below l, impossible. Each extension adds exactly k-1 edges and preserves the same surplus.

For fixed t, maximize ab at a=floor((t+1)/2), b=ceil((t+1)/2); the maximum is floor((t+1)^2/4). For k>=5 the largest permitted t is floor((k-2)/3), so t+1=floor((k+1)/3). At t=1 this recovers Agent 102's exact size-2 rectangle family, after an allowable choice of i (or by taking the equivalent t=1 endpoint-rank proof). For i=k-2 it is literally the same graph.

## Verification and limits

The nine rank-window/count declarations in [Nonnested18.lean](../sims/Nonnested18.lean) pass Lean 4.36.0-rc2, only propext, Quot.sound and Classical.choice. They check the integer arithmetic, not the entire graph argument. The independent [FIFO enumeration](../sims/check_quadratic18.cpp) uses an exact search over left/right/omitted labels, closing the oldest pending left only if its edge exists. All six parameter cases t=1,2,3 at k=3t+2 and a=1,...,t passed, with counts:
- k=5,t=1,a=1: 239 search nodes.
- k=8,t=2,a=1,2: 56802,8880 nodes.
- k=11,t=3,a=1,2,3: 24103661,3484977,366564 nodes.
No matching was found in the complete search. Counts of present edges were asserted exactly. These experiments are diagnostics; the proof above is uniform.

Compared with the original Theorem 2.5 upper surplus binom(k-1,2), this proves a genuinely quadratic lower surplus. It does not show the upper bound is sharp, nor determine exact ordinary/strong values. A later independent proof review of this new bound is requested.
