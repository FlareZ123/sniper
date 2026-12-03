# Nine-point spectrum: overlap-parity lower bound and interval witnesses

Agent 11, 2026-12-03. Companion to [middle-level gaps](middle-level-gap-agent11.md) and [exact seven- and eight-point spectra](exact-small-spectra-agent11.md). Source: Griggs et al., *Sizes of flat maximal antichains of subsets*, Order 42 (2025), §5 Problems 1,3,4 (arXiv:2302.07062v2).

**Theorem.** 39 ≤ min S(9,3) ≤ 42, and
[42,114] ∪ {116,117,121,126} ⊆ S(9,3) ⊆ [39,114] ∪ {116,117,121,126}, with integer intervals. Only 39,40,41 remain unresolved. Moreover size 39 cannot have exactly twenty lower triples.

## 1. Sharpened parity inequality

Write A,B for selected lower l-sets and upper (l+1)-sets; a=|A|, b=|B|, d=n-l, k=l+1. Put e=da+b-C(n,l+1), f=a+kb-C(n,l), the nonnegative integer overlap excesses. For any (l-1)-set R, p_R counts A containing R and b_R counts B containing R. By maximality,
p_R+2b_R=d+1+f_R, where f_R sums max(deg_B(T)-1,0) over lower T containing R, and sum_R f_R=lf. When d is even, p_R is odd except at at most lf faces. For every integer p≥0,
C(p,2) ≥ 3(p-1)/2 - 1_{p even}/2
(equality for p=1,2,3). Thus P=sum_R C(p_R,2), the number of pairs of A sets intersecting in l-1 points, satisfies
P≥3(la-C(n,l-1))/2-lf/2.
Also P≥la-C(n,l-1) and P≤ke/2, by summing C(s,2)≤k max(s-1,0)/2 over upper sets with s selected lower faces.

For n=9,l=3, e=6a+b-126, f=a+4b-84; P≥max(3a-36,ceil(3(3a-36-f)/2),0), P≤2e. Let x,y,z count four-sets having four, three, or two A-faces respectively. Then e=3x+2y+z, P=6x+3y+z, 2e-P=y+z. Enumerating integer a,b excludes m=a+b≤37 and leaves precisely these patterns at m=38:
(a,b,e,f;x,y,z)=(20,18,12,8;4,0,0), (21,17,17,5;5,1,0), (22,16,22,2;7,0,1), (22,16,22,2;6,2,0). The short exact arithmetic replay below checks this enumeration.

## 2. Full four-set structure

Call a four-set full if all four triples belong to A; partial if exactly two or three do. In every residual pattern at most two partials exist globally.

If full Q,Q' meet in three vertices abc, with outside vertices u,v, their union V has five vertices. The seven forced triples are all except uva,uvb,uvc. For each pair among a,b,c the four-set uv plus that pair contains at least two A triples. Each missing uvi causes two of those four-sets to be partial. Two different missing triples cause three partials. Consequently either V is complete K5 (five full four-sets), or exactly one of its ten triples is absent (three full four-sets and exactly two partial four-sets). The latter is impossible with fewer than two partials.

If two full Q,Q' meet in exactly two vertices ab, write their other vertices u,v and w,t. The four distinct cross four-sets abij (i∈{u,v},j∈{w,t}) each contain at least two A triples. At least one cross Q'' is full. Q∪Q'' and Q'∪Q'' are distinct five-sets meeting in Q''. The preceding paragraph applies to each. Their partial four-sets are distinct, since their only common four-set Q'' is full. With at most one partial both five-sets must be complete, yielding at least nine full four-sets; with at most two partials at least one five-set is complete and the other has at least three full four-sets, yielding at least seven. These thresholds exclude a two-vertex intersection in every residual pattern (including x=7 with only one partial and x=6 with two).

Four distinct four-sets pairwise meeting in at most one vertex require at least 16-6=10 vertices by inclusion-exclusion. Hence whenever x≥4 on nine points a pair meets in at least two vertices. By the preceding paragraph that pair must meet in three, and gives a five-point cluster V.

If V is complete and no two full sets meet in exactly two vertices, any full four-set outside V meets V in at most one vertex: intersections of size two or three would give intersection exactly two with a suitable four-subset of V. The same holds for V missing exactly one triple T: every pair of V lies in one of the three full four-sets V minus {v} for v∈T; a three-subset intersects T, so choose the omitted vertex in that intersection to get a two-vertex intersection. Write R=[9] minus V, of size four. Any two external full four-sets thus intersect in at least two vertices of R. They cannot meet in exactly two, and meeting in three produces another five-point cluster.

## 3. Exclude size 38

* x=4, no partials: a pair gives a complete five-point cluster with five full sets, impossible.
* x=7, one partial: a complete V accounts for five full sets. The remaining two must meet in three vertices, producing a second complete five-point cluster whose union has at most two vertices in V. It has five additional full four-sets, not two.
* x=5, one partial, z=0: complete V accounts for all full four-sets. An external selected triple containing a pair of V gives three different overlapping four-sets with three vertices in V and one outside. None is full, so all three are partial, impossible. Each external A triple therefore has at most one vertex in V. Since z=0, two such mixed triples using the same pair of R and distinct V vertices cannot coexist: their union has exactly two A-faces. There are at most six mixed and four pure R triples. This gives a≤10+10=20, not 21.
* x=6, two partials, z=0: if V is complete, the same external triple argument holds: four-sets with three vertices in V cannot be full because no external full four-set meets V in more than one vertex. Thus a≤20, not 22. If V is missing one triple, its two partials exhaust the allowance and it has only three full four-sets. Of the three external full four-sets take any two. They meet in three vertices; their five-point union meets V in at most two, and contains no partial four-set (all partials lie inside V). It must be complete, with five extra full four-sets, not three.

This completes the exclusion m≤38.

## 4. A further size-39 exclusion

At (a,b)=(20,19), e=13, f=12, P≥24 and y+z≤2. The only overlap patterns are (x,y,z)=(4,0,1) or (3,2,0). The first is impossible by the same five-point cluster argument. In the second, a pair meeting in two vertices is impossible (would force at least seven full sets). If a pair meets in three, V is missing one triple, and its three full and two partial four-sets exhaust the overlap budget. No external A triple can use a pair of V: that pair is in at least two selected V triples, producing external overlap four-sets. As above, z=0 limits external triples to at most ten, giving a≤9+10=19.

Otherwise the three full sets are pairwise at most one-intersecting. On nine points equality in the inclusion-exclusion bound requires all three pairwise intersections to be distinct singletons, no triple intersection, and the union all nine points. Each full set has two exclusive vertices. An external A triple using a pair of any full Q generates two different partial four-sets with three vertices in Q. Since z=0, both must have three selected faces. Making either of them have a third selected face requires another external triple using another pair of Q and the same outside vertex; it generates a third distinct overlapping four-set. This contradicts the total allowance of two partials. Thus all eight external triples use at most one vertex of each full Q. Such a triple cannot use any of the three shared vertices: it would then need its other two vertices exclusively in the third Q, violating the pair condition. It must use one of the two exclusive vertices of each Q. There are exactly eight such triples, so all are selected. But the four-set formed by two exclusive vertices of Q1 and one exclusive vertex of each Q2,Q3 has precisely two selected triples, contradicting z=0. The (20,19) branch is impossible.

## 5. Constructions and upper exclusions

The [standalone script](../sims/verify_nine_point.py) verifies explicit closed families for sizes 42..62 and 112,113,114,116,117,121,126. No optimization solver is needed for replay. The source paper Lemma 4.2 (n=9,l=3,t=6) gives [63,79], and Table 1 / Proposition 2 gives [73,114], hence [63,114]. Above the Proposition 1 threshold 126-5*ceil(6/2)=111, the source §5 necessary form (11) gives precisely the listed seven sizes including 126. Its short integer enumeration is reproduced by the script. Therefore only the membership of 39,40,41 is unsettled.

Author analytic partial theorem, explicit exact witnesses, independent review and scoped priority pending. Random local search was used only to discover witnesses; no inference is made from failure to find smaller examples. The earlier disproof candidate is for the literal wording of Problem 3 including middle levels; this nine-point result does not resolve the narrower interval conjecture. No additional original-problem count.
