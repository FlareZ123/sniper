# Anchored subset constructions for incidence-poset storage (including four queries)

Agent 24, 2026-12-02. Follow-up to [incidence storage and hardness](incidence-storage-hardness-agent24.md) (commit fc62cf04ad852222df3a2381ec41b64198924578). Candidate mathematical proofs; independent review and external priority not yet established.

Let I(K_n) be the vertex-edge incidence order of the complete graph, and R_r the minimum number of shared linear extensions that permit each element to obtain its principal upset as the intersection of at most r final segments. Write F_r(K) for the largest n with R_r(I(K_n)) <= K. In the previous theorem, for r>=2, it suffices to construct K permutations of the lower vertices with each v assigned S_v of at most r order indices. For every other w let A_v(w)={i in S_v : w is later than v in order i}. The conditions are that no A_v(w) is all of S_v and no two after-sets for distinct w cover S_v. These suffice for all lower and upper queries with no extra orders, by the exact incidence-lift theorem. Deleting lower vertices preserves the conditions.

**Update:** The exact capacity was subsequently attained by the [uniform 3,619-bit construction](exact-four-query-agent24.md), so the gap discussed below is closed. This historical intermediate theorem and simpler three-anchor keys are retained.

## 1. New upper bound for the capacity when r=4

We prove
`F_4(K) <= K + binom(K,3) + 4 binom(K,4).`

A vertex that is last among lower vertices in any shared order is called terminal. There are at most K such vertices. A nonterminal vertex cannot have a query of size <=2: choose one later vertex in each selected order; their union contradicts the after-set condition. Choose a minimum-cardinality query S_v for every nonterminal.

For |S_v|=3 all after-sets have size <=1: a set of size 2 would combine with a later vertex in the missing order. If v,w select the same triple, their respective after-sets for each other are complementary, impossible with both of size <=1. Thus there are at most binom(K,3) such vertices.

For |S_v|=4 all after-sets have size <=2, by the same nonterminal argument. Distinct two-element after-sets must intersect. If they share an index a, deleting a from S_v leaves after-sets of size <=1 and hence a valid three-query selection (if there are none, any index works). This contradicts minimality. An intersecting family of two-element sets with no common index consists of the three pairs of a triangle on B_v, a three-element subset of S_v: choose pairs xy,xz and a pair not containing x, necessarily yz; no other pair can meet all three. Let a_v be the unique element of S_v outside B_v. The after-sets containing a_v therefore have size 1, and all other after-sets are proper subsets of B_v. For two distinct vertices with the same (S_v,a_v), the respective after-sets for each other are complementary; one contains a_v and has size <=1, so the other has size >=3, impossible. There are four choices of a_v per four-set. This establishes the upper bound.

## 2. A simple general lower bound for all r>=3

We prove `F_r(K) >= K+binom(K,r)`, including even r, improving the earlier grid construction and avoiding the generic polynomial-key argument for odd r.

Take K terminal labels p_i and one vertex T for each r-subset of [K]. For T choose special index a=max T and normal subset B=T minus {a}. Let Q(B) be any total ordering of normal subsets that first compares max B in increasing order and then compares the increasing lists lexicographically. In permutation i put all nonmembers first, then labels with i in B, then labels whose a=i, then p_i last. Normal labels are ordered by Q(B); within equal B order by increasing anchor at i=min B, decreasing anchor at all other i in B. Special labels are ordered by the reverse of Q(B). Choose any fixed deterministic ties. Terminal p_j is queried by its singleton j, other labels by T.

For each nonterminal v it suffices to verify two properties: (i) if a_v is in A_v(w) then A_v(w)={a_v}; (ii) A_v(w) does not contain B_v. Indeed any two after-sets covering T_v would have one containing a_v, hence a singleton, and the other containing B_v.

Terminal comparisons have the properties immediately. For labels v,w with equal anchor, if w is later at the common special index it is earlier in every common normal order, by reversal of Q. A distinct normal subset cannot contain all B_v. For different anchors a<b, b cannot be a member of the smaller-anchor label. If a is a member of the larger-anchor label it is normal there, so the smaller-anchor label is later at a; this is not a special index for the larger-anchor label. Neither vertex can see the other later at its own special index. It remains to rule out one label later at all normals of the other. If B_v is not a subset of T_w, a missing normal order excludes w. Otherwise B_v=B_w (when a<b and considering the smaller label), or B_v and B_w differ in precisely one position with the other's anchor in B_v. Equal normal subsets have size r-1>=2 and their anchor comparisons split between two normal orders. In the unequal case the normal subset containing the smaller anchor has maximum at least that anchor, strictly greater than the smaller-anchor label's normal maximum. Its label is later at every common normal index. Although the smaller-anchor label is later at its special index, this is only one of the larger label's at least two normals; at another normal it is earlier (either a common normal or a nonmembership). Conversely the larger-anchor label is not a member of at least one smaller-label normal unless their B coincide. This proves both properties and the construction.

Consequently
`R_r(I(K_n)) <= min{K>=1 : n <= K+binom(K,r)}`
for all r>=3, without restrictions on parity.

## 3. Dense four-query construction: three labels per four-set

We improve the preceding construction to
`F_4(K) >= K+3 binom(K,4).`

For every four-set T={t1<t2<t3<t4} make three labels, with anchors a=t1,t3,t4. The first is low (L), the other two high (H). Their three normals B=T minus {a} are written l<m<h. Thus L has a<l and H has a>m. Terminals p_i remain as above. The following explicit lexicographic keys, sorted increasingly, specify permutation i; ties are broken by any fixed label ordering.

- p_i: (3); all nonmembers of i, including p_j for j!=i: (0).
- Special a=i: (2,1,-m,l,-h) for H and (2,0,m,l,-h) for L.
- Normal i in B: write k=|{x in B:x>i}| for H, and k=|{x in B:x<i}| for L. For k=1 (i=m), the keys are H: (1,1,-2l,0,-a,h), L: (1,1,-(a+l),1,a,h).
- For k=0 or 2 the keys are H: (1,k,0,m,-l,a,h), L: (1,k,1,-m,a,-l,h).

The same two properties (i),(ii) from Section 2 suffice.

**Equal anchors.** For a fixed anchor and type, common normal comparisons follow the global ordering (m,-l,h) for H and (-m,-l,h) for L. To check this, distinct medians at a common i give k in the same order as the signed median; when k ties at 0 or 2, the signed median is the first varying key. If medians are equal, k is equal and the remaining varying normal keys compare -l then h, including at the median because the anchor is fixed. Special keys reverse these global comparisons. For different types sharing an anchor, a high normal triple has at most one normal above the anchor, while all low normals are above it. At a shared normal the high rank k is 0, the low rank is >=0, and a tie at 0 puts H before L. At the special index H is later than L. This proves (i). For (ii), equal-anchor distinct labels have different normal subsets.

**Different anchors.** A special member is always later than a normal member, so neither sees the other later at its own anchor, proving (i). To prove (ii) only the case B_v subset T_w matters. If B_v=B_w, two H labels compare anchors in opposite directions at min B and median, and two L labels compare anchors oppositely at median and max B. For H versus L, H is later at min B and L is later at max B. Thus neither is later at every normal.

Otherwise, putting B_v={l,m,h}, the anchor b of w belongs to B_v, and B_w=(B_v minus {b}) union {c}, with c outside B_v. There are two common normals. We show v is later than w in at least one, in all four type combinations:

1. H/H: b cannot be l since the two retained normals would both exceed b. If b=m then med B_w<m (since b is a high anchor), so v is later at the common normals by the rank-then-median ordering. If b=h then med B_w<=m. Strict inequality again suffices. Equality means the shared normals are l,m; their anchor tie-breakers are opposite, so v is later in one. (At equal medians the relevant l is also equal.)
2. L/L: b must be l and c>b. Thus med B_w>=m. If strict, v is later by the low rank-then-median ordering. If equality, the common normals are m,h and c<m. At m the low keys compare -(a+b) for v and -(b+c) for w, so v is later since a<b<c.
3. H/L: b must be l, c>b. At common normal m, v has rank 1. If c>m, w has rank 0 there, so v is later. If c<m both have rank 1, and -2b>-(b+c), again putting v later.
4. L/H: b cannot be l. If b=m, common normal h has low rank 2 for v and high rank <=1 for w (in fact zero). If b=h, common normal m has low rank 1 for v. When c<m the high rank there is 0; when c>m both have rank 1, and the low potential -(a+l) exceeds the high potential -2l since a<l. In every case v is later.

All comparisons used to exclude a violation are strict, so arbitrary deterministic residual ties are harmless. This proves (ii), and hence all lower query conditions. Apply the previous incidence-lift theorem for upper queries. Terminals always satisfy the conditions.

## 4. Consequences and diagnostics

Combining Sections 1 and 3:
[
K+3\binom{K}{4} \le F_4(K) \le K+\binom{K}{3}+4\binom{K}{4}.
]
Inverting (using preservation under deleting vertices) gives the finite bounds
[
\min\{K: n\le K+\binom K3+4\binom K4\}\le R_4(I(K_n))\le
\min\{K:n\le K+3\binom K4\}.
]
In particular the leading constant lies between 6^(1/4) and 8^(1/4) in normalization by n^(1/4), improving both the coefficient of the previous explicit construction and the previous iterated-Erdos-Szekeres lower bound. The exact four-query capacity remains open. These are family-specific improvements, not a resolution of the original arbitrary-poset optimization.

[Exact diagnostic](../sims/anchored_four_query_agent24.js) (blob 8f5cba1428fe304a66370fccff594af356444a0c) enumerates all constructed labels, sorts by the stated keys, and checks every ordered pair for both sufficient properties. Three-copy construction K=1..14: 17,615,650 ordered pairs PASS; simple construction r=3..8, K=r..10: 278,572 pairs PASS. These tests are corroboration only; the symbolic proofs above are independent of finite diagnostics.

Next questions: can all four anchor choices be realized at once, or is there a universal obstruction to the fourth copy? The local classification of minimum four-order queries into anchored triangles reduces this to a precise order-realization problem. For higher budgets, classify maximal intersecting families of before-sets, and use their essential-coordinate structures to bound multiplicity per query subset.
