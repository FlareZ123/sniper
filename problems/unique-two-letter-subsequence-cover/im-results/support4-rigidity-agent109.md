# Shared-core equality, improved cubic support bound, and the support-four obstruction

Agent109, 2026-12-15. **Author-level partial theorems**, independently reviewable; not a solution of unrestricted MO 511038. Builds on [marked-support-near-linear-agent109.md](marked-support-near-linear-agent109.md), pinned blob 302cf7e028df303643226131bf5d4bc668c860f0, and Agent44's sharper residual-family argument and mailbox refinements. All estimates concern actual words, not just abstract marked supports.

## Results

For an alphabet of p letters and m words of length <=p, each ordered pair xy (including xx) occurring as a subsequence in exactly one word, let D be the maximum number of words containing a letter.

1. If two words share q letters, the largest support of an outsider is at most D>=3, and **q>=2(D-1)**, then m>=p (previous result used strict inequality). If there are no outsiders, m>=p+2.
2. If m<p and D>=3, put T=D^2-3D+3 and K=2D-3+binom(D-1,2). Then

   p <= K + 2T + (D-1)(T-1)/2 = (D^3+D^2-6D+6)/2.

   This improves the leading cubic coefficient in the bounded-support obstruction from 5/2 to 1/2. For D=3 it gives p<=12; the further elementary argument in Section 3 gives p<=10. For D=4 it gives p<=31 before using the special geometry.
3. **If D<=4 and m<p, then p<=14.** In particular for every p>=15 the restricted minimum with maximum support four is exactly p, by the already established p-word construction with maximum support three. Moreover a counterexample at p=14 must have a word containing five non-home letters and four home letters, missing exactly five letters, with the five-residual Fano-minus-two configuration below. The special upper bounds use small exact finite enumerations (not a bounded universe of actual words); the general cubic theorem is entirely elementary.

This supersedes the earlier D<=4 p<=77 and mailbox p<=59 bounds. I independently checked A44's p<=59 high-K incidence and low-K aggregate count: ACCEPT. The p<=59 proof is valid but weaker than the present result. No unrestricted minimum or source-open-status claim is made; external priority and independent review of the new theorems are pending.

## 1. Common notation and equality in the shared-core theorem

Compress repetitions to first and last occurrences. A letter i has support A_i and unique home h_i (the word containing ii). Other occurrences are singletons. In a common word two letters provide both ordered directions iff their first-to-last intervals overlap; otherwise just the direction of their disjoint intervals. Thus supports intersect in one or two points, with at least one home at a singleton intersection; at two shared words the intervals are disjoint and the orders reverse. Each support has size at least two (otherwise its sole word would need all p letters and a repeat) and supports are distinct. For the latter, equal supports must be the same pair {u,v}; those two letters have disjoint intervals in both words. Any other letter occurs in both, or must repeat in its sole one of u,v to overlap both disjoint intervals. Combined lengths would be at least 2(p-2)+6>2p.

Let u,v share U of q letters. Their external supports B_i=A_i\{u,v} are pairwise disjoint; their intervals in each core word are disjoint and have reverse orders. If all letters belong to U, length forces all of them singleton in both cores and B_i nonempty, giving m>=p+2. Otherwise assume q>D, where D bounds all outsider supports. Each outsider must belong to at least one core: a letter absent both could hit at most D different B_i. An outsider in only one core must repeat there: a singleton can overlap at most one U interval and its at most D-1 other words meet at most D-1 other U letters. Hence outsiders split into X home u and Y home v. The two length bounds give |X|+a_u<=|Y| and |Y|+a_v<=|X|, with a_u,a_v the core-home counts of U. Thus |X|=|Y|=k, a_u=a_v=0; all U letters have nonempty B_i. Every outsider a excludes at most D-1 core points from its home interval, since each excluded point requires a distinct external word, and no external word can contain a covered point. Exclusions form a prefix and suffix of the core order.

For q>2(D-1) all same-core outsider intervals pairwise overlap by counting covered core points. At equality q=2(D-1), suppose two such intervals disjoint. They must each cover exactly D-1 core points and partition the core. Each uses all D-1 external words to meet its excluded points, and the exclusion sets are disjoint. Since the B_i are disjoint, the two letters have no common external word, contradicting their need for the reversed direction. Thus overlap still holds. In particular external supports within X, and within Y, are pairwise disjoint.

Order U in u (reverse in v). At q>=2(D-1), possible prefixes and suffixes of length at most D-1 are disjoint. Let L_X,L_Y count outsiders with nonempty excluded prefix; R_X,R_Y similarly for suffix. Each X,Y pair shares two distinct external words, one in each direction. All these words are distinct across pairs (by within-group external disjointness). If an external word realizing ab (a in X,b in Y) contains a U letter, it is excluded by both and must be prefix-prefix: the reversed core orders force a<U_i<b. A suffix-suffix intersection forces b<U_i<a. Mixed-end intersections are impossible. Hence at least 2k^2-L_X L_Y-R_X R_Y external words contain no U. Also |B_1|>=max(L_X,L_Y), |B_q|>=max(R_X,R_Y). With e=m-2-q, the exact slack identity is e=(#external words containing no U)+sum_i(|B_i|-1). For 0<=a,b<=k, k^2-ab+max(a,b)>=k (set c=max(a,b), use ab<=ck). Apply this twice to get e>=2k-2, so m>=q+2k=p. Since D>=3 implies 2(D-1)>D, this proves Result 1 including equality.

### Special q=5, support at most four

Assume D<=4, q=5. The same initial classification (q>D) and balance apply. Every outsider home interval covers >=2 U points. If two intervals in X are disjoint, they cannot cover 2 and 3 points: the two-point interval uses all three external slots on its excluded U points, all covered by the other interval, so cannot share an external word with it. Thus each covers exactly two, excludes three, and both use all three external slots on the respective excluded points. Their single common external word (needed for the reverse direction) contains the unique U point not covered by either. Each b in Y needs two external intersections with each of these two outsiders. With at most three external slots, b must contain their common external word and use all its slots inside the union of their external supports. These three words contain distinct U letters (otherwise b and a U letter share v plus two external words). Therefore b covers exactly two core points. All b in Y share that same external word, so their home intervals are pairwise disjoint and there are at most two of them. Balance gives p=5+2k<=9. The same proof holds if disjointness occurs in Y. If neither group has disjoint intervals, the opposite group needs 2k distinct external words for each outsider, so 2k<=3, p<=7. The no-outsider case is p=5. Consequently **for D<=4, m<p, p>=10 every pair of words has codegree <=4**: q>=6 is excluded by Result 1 with outside bound 4, and q=5 by this argument.

## 2. General aggregate bound

For a word w write H_w for its home letters, T_w for its non-home letters, S_w their union, with sizes k_w,t_w,s_w. Then s_w+k_w<=p, sum k_w=p, sum t_w<= (D-1)p. Two T_w letters must share another word (each occurs just once in w), and their external supports A_i\{w} intersect in exactly one point. These residuals are distinct. For a family of distinct sets of size <=r with exact-one pair intersections and empty total intersection, choose A,B with intersection {x} and C missing x. Sets containing x inject into C; sets not containing x inject into (A\{x}) times (B\{x}). Hence family size <=r+(r-1)^2, including degenerate small families. If the T_w residual family has common point, its letters share two words; Result 1 bounds the common core by 2D-3 under m<p. Since D>=3, D^2-3D+3>=2D-3, so t_w<=T as stated.

**Improved missing-letter bound.** If k_w>0, length ensures a missing letter j. Let h=h_j. Among the k_w home letters, d_h contain h; all others intersect A_j in exactly two points of A_j\{h}, since singleton intersections would have to contain one of the homes w,h. Their pairs are distinct (two H_w letters already share w), hence k_w-d_h<=binom(D-1,2). Also d_h<=2D-3 by the core bound. Thus k_w<=K. This improves the old binom(D,2) term and uses the common-core bound instead of the full non-home count.

Let X count unordered pairs of letters whose support intersection has size two. Every unordered pair contributes once or twice to sum_w binom(s_w,2); hence X=sum_w binom(s_w,2)-binom(p,2). Every pair of T_w letters is among these double pairs, and is counted in at most two T_w groups. Therefore

binom(p,2) <= sum_w [binom(k_w,2)+k_w*t_w+binom(t_w,2)/2].

Using maxima K,T and the global incidence sums gives Result 2. More precisely, define J_w as the number of double pairs in S_w with at least one home in w. Then the exact identity

4 binom(p,2) = sum_w [t_w(t_w-1)+2k_w(k_w-1)+4k_w t_w-2J_w]   (1)

follows because 2X=sum_w [binom(t_w,2)+J_w]. This identity is the key additional gain from the actual word directions.

## 3. Home groups of size at most four

For D<=4, p>=10 and m<p, fix w and abbreviate k=k_w and q=p-s_w. If k>0 then q>=k. The exterior supports of the k home letters have size <=3 and pair intersections <=1. For an outside word h, let d_h be the number of these exterior supports containing it, so d_h<=4, sum_h d_h<=3k and sum_h binom(d_h,2)<=binom(k,2). For any missing letter with home h, r=k-d_h<=3 by the improved missing-letter bound. If r>=1, the missing letter j must contain two distinct points from each of the r exterior supports not containing h, using at most three other points. Hence:

- r=1: at most three such missing j with fixed h, since each contains h and one pair from a fixed exterior support, and two j cannot share these three words.
- r=2: the two exterior supports must intersect at one point; the two pairs in j necessarily share that point. There are at most two choices of the other point from the first support, and hence at most two j with fixed h.
- r=3: the three supports must intersect pairwise at three distinct points (the three distinct pairs on the three other points of j). Their intersection points uniquely determine A_j, so at most one j with fixed h.

In particular k<=7. If k=7, eligible homes h have d_h=4, r=3; at most floor(21/4)=5 such homes, so q<=5<k. If k=6, eligible d_h are 3 or 4. At most one degree-four point exists (two four-subsets of six meet in >=2, which would violate pairwise exterior intersection <=1). The pair sum bound implies at most five degree-three points if no degree four, or at most three if one degree four. Thus q<=5 in either case, again impossible.

For k=5 eligible d_h are 2,3,4; all r>=1. Regard each point of degree >=2 as a clique on the five home letters. Their edge sets are disjoint. We show q<=4, contradicting q>=5:

* A degree-four point A uses all pairs within a four-set. Any other eligible home must be degree two, joining its sole outsider to one of the four. The complementary three home letters all share A, so their three pair intersections coincide; such a degree-two point cannot be a missing letter's home (r=3 requires distinct intersections). Only A can be a home of a missing letter, at most three.
* If there are two degree-three points A,B, their triples meet in exactly one letter c and cover all five; a third triple is impossible (it would need meet each existing triple in at most one). Every other eligible home is a cross edge between the two leaves on each side. At home A or B, the complementary pair shares the other triple point, so j contains A,B. At a cross-edge home, the remaining three letters include c and one leaf on each side; their pair intersections include A and B, so again j contains A,B. The central home letter c already contains A,B; core codegree <=4 gives q<=3.
* Suppose there is one degree-three point A on {1,2,3}, with outside home letters 4 and 5. All other degree>=2 points are cross edges or the edge 45. The point 45 is not eligible as a home of a missing letter, since the complementary triple has coincident pair intersections. If 45 exists, each of 4 and 5 has at most two cross edges. A missing letter with home a cross edge i4 requires 5 to meet both other vertices of the triple, so i must be the unique missing cross neighbor of 5; at most one such eligible edge i4, and one i5. Home A contributes at most two, giving q<=4. If 45 does not exist, A cannot be a missing letter's home. Label cross points x_i=i4, y_i=i5 (when present). Each eligible cross home x_i forces the unique missing support {x_i,A,y_j,y_l}, where {i,j,l}={1,2,3}, and analogously y_i forces {y_i,A,x_j,x_l}. Supports from opposite types with unequal indices share at least three words, so at most three supports coexist (one type only, or an opposite-type pair with identical index). Thus q<=3.
* If no point has degree >=3, the degree-two points define a simple graph G on five vertices of maximum degree <=3. An eligible home edge must have a complementary triangle. Equivalently its endpoints and complementary triple give an unordered proper two-coloring of the complement graph. This graph has no isolated vertices and at most two components, so if bipartite it has at most two such unordered colorings. Each eligible edge gives at most one missing j. Thus q<=2.

These exhaust the possibilities; **k_w<=4** for p>=10, D<=4 and m<p. For D<=3, Result 1 gives core codegree <=3, t_w<=3, and r<=binom(2,2)=1. If k=4 every eligible home has d_h=3; at most one such point by pairwise exterior intersection <=1, and its sole missing pair is uniquely determined by the exterior support of size <=2. Thus q<=1<4. With k_w<=3, the aggregate bound of Section 2 yields p<=11. At p=11 equality requires each k_w either 0 or 3 (equality in binom(k,2)<=k), contrary to sum k_w=11. This proves p<=10 for D<=3. The size-two-only case is immediate: distinct pairwise-intersecting two-sets form a star or triangle; in a star at most one letter can have its home outside the common word, and the length bound excludes a star with at least two letters.

## 4. Non-home groups of size five, six, seven

For D<=4, p>=10 and m<p, the general non-home bound gives t_w<=7, and t_w>=5 cannot be a common-point residual family (core codegree <=4). Its distinct residuals have sizes <=3, pair intersections exactly one, and each point has degree <=3: choose a residual missing that point and use its distinct intersections with all residuals containing the point.

If t=7, each residual meets six others, so has exactly three points of degree three. There are seven points and every pair of points is in exactly one residual: the Fano plane. Every blocking subset of its points contains a line. Indeed if a set and complement both contain no line, one has >=4 points; five points cannot be line-free since their ten pairs need distinct lines, and a line-free four-set puts its six pairs in six lines and exhausts all 12 incidences of its points, leaving the seventh line in its complement. A missing j must meet every residual but cannot contain a whole residual (support intersection would be three). Thus q=0 and k<=q gives p=7.

If t=6, each residual meets five others, so has exactly two degree-three points and one degree-two point. There are four points of degree three and three of degree two. Adding the line of degree-two points completes the Fano plane. Label its added line 0,1,2 and remaining points 3,4,5,6. The six old residuals are 034,056,135,146,236,245, as the three points of the added line pair the other four points in the three distinct perfect matchings.

If t=5, use the dual graph on five residuals. A point of degree three covers a triangle of pair intersections; degree-two points cover the other individual edges, with no edge duplicated. Every residual must contain at least one degree-three point (otherwise it meets at most three other residuals). There are exactly two triangles: at least two to cover five vertices, at most two since three edge-disjoint triangles would leave one edge of K5, impossible as all degrees remaining after deleting triangles are even. They meet in a central vertex and cover all five. Remaining edges form the four cross edges between the two pairs of leaves. Thus the residuals are 012,034,056,135,146; point 2 on the central residual is optional/private. If absent, insert a dummy point belonging to no actual missing letter. This padding introduces no restriction on actual missing letters.

**Finite marked-core bounds:** q<=5 for the five residuals, q<=3 for the six residuals. Here is the full finite reduction used by [support4_core_bounds109.py](../sims/support4_core_bounds109.py). Enumerate all choices of the home of each non-home letter (one of its three residual points). For any missing letter j, project A_j onto the seven core points, a subset S of size <=4 with 1<=|S intersect T_i|<=2 for every residual T_i. It must admit a home h in S or an outside home if |S|<4, such that every singleton intersection with T_i contains h or the chosen home of T_i. Enumerate these subsets and retain those admitting such a home. A subset of size >=3 can occur for at most one missing letter; a subset of size two can occur at most 4 minus the number of residuals containing that pair (codegree). There are no admissible singletons. For two projections, an intersection >=3 is forbidden; disjoint projections cannot coexist if either has size four. Forget all remaining mark and outside-word constraints (a relaxation). Enforce every core-pair capacity 4 minus its count among T_i. An exact finite clique search with capacities then gives the following full histogram over home assignments:

| t | admissible raw subsets | maxima over home assignments (maximum: count) |
|---|---:|---|
| 5 | 21 | 2:4, 3:17, 4:142, 5:80 |
| 6 | 10 | 1:146, 2:575, 3:8 |

The recursion considers each subset/copy once in increasing index order, branches on inclusion, intersects the remaining candidates with its forward neighbors, and rejects only a violated capacity or branches whose cardinality cannot exceed a previously found maximum. Thus all possible actual missing families embed in the enumerated relaxation; arbitrary outside-word identities are not bounded or enumerated. The histogram covers all 3^5+3^6=972 home assignments. It is an exact finite proof component, not a random test.

Since p=t+k+q, k<=4 and k<=q, t=5 implies p<=14, t=6 implies p<=12, t=7 implies p=7. In particular for p>=15 all t_w<=4. At p=14, the only possibility with t_w>=5 is t_w=5,k_w=4,q=5 with precisely the five-residual pattern.

## 5. Two further finite home obstructions

We need the following two exact finite upper bounds, also checked by the same standalone script. They use projection relaxations, so no search cutoff in m or in the number of actual outside words.

**Four home letters.** If four home letters have at most five mutually double pairs, their external sets have size <=3 and pairwise intersection <=1. Pad them privately to size three. Points of degree two or three correspond to edge-disjoint 2- or 3-cliques on the four labels. There is no degree-four point since that would give six double pairs. Enumerate all subsets of the six possible edges and four triangles, rejecting overlapping pair incidences, more than five total covered pairs, or more than three points at a vertex. Pad each vertex with its required private points. This exhausts every family up to relabeling points (private padding uses dummy points not in actual missing letters). For a missing j, its home is in the core union (otherwise r=4), but not every home letter contains it (no degree-four point); hence its projection S has size three or four, and must meet each exterior support in one or two points with singleton intersections at its home. Retain all possible home choices for each S. Two projections cannot be disjoint: each has at most one outside slot and both homes are in the core, so a shared outside singleton would violate the home rule. Intersections >=3 are forbidden; an unmarked singleton requires two available outside slots. Relax the marks by allowing any possible home for each pair independently, enforce codegree capacities after subtracting the four home letters, and enumerate cliques. The full histogram over 91 labeled packings is:

| double pairs | maxima (maximum: count) |
|---:|---|
| 0 | 0:1 |
| 1 | 0:6 |
| 2 | 0:12, 4:3 |
| 3 | 0:4, 1:4, 3:16 |
| 4 | 3:12, 4:15 |
| 5 | 4:6, 5:12 |

Thus **q>=6 forces all six double pairs** among four home letters. Even q>=5 forces at least five double pairs. In a word with all six home-home double pairs, all four home intervals are disjoint, and every non-home point misses at least three of them. It follows that J_w>=6+3t_w.

**Two home letters with disjoint external supports.** Pad each privately to size three, so the core is two disjoint triples. A missing letter j cannot have home outside (then it needs two points from each disjoint triple in only three other slots). Its core projection has size three or four and its home is in the core. Enumerate 54 admissible marked projections with singleton intersections with the two exterior supports necessarily at its home. Two projections intersect in one or two points; an unmarked singleton requires both projections size three and their one external slot to be the same point. Enforce this transitive forced equality: two size-three projections in the same equality component cannot have a two-point core intersection. Forget all other exterior constraints. Enforce pair codegree capacities after subtracting the two home letters, and at most four missing letters marked at any home (Section 3). The exact increasing-index clique search finds maximum seven (14,904 visited recursion nodes). Therefore **q>=8 forces the two home letters to share an exterior word**, i.e. their intervals in w are disjoint. In that case J_w>=1+t_w.

For k_w=3 with any missing letter, at least one pair of its home intervals is disjoint: if their three exterior supports were disjoint, a missing j's home could lie in at most one, so two other supports would require two points each in at most three available slots. Consequently J_w>=1+t_w for k_w=3 as well. This last assertion is elementary.

## 6. Global exclusion for p>=15; boundary at p=14

For p>=15 all t_w,k_w<=4 by Sections 3--4. If k_w=4 then q=p-s_w>=7, so Section 5 gives J_w>=6+3t_w. For p>=15, if k_w=2 then q>=9, so J_w>=1+t_w; for k_w=3 we have the same bound. At k_w=0 or 1 use J_w>=0. For 0<=t<=4, the summand in (1) is bounded as follows:

| k | upper bound on t(t-1)+2k(k-1)+4kt-2J |
|---:|---|
| 0 | 3t |
| 1 | 3t+16 |
| 2 | 3t+26 |
| 3 | 3t+50 |
| 4 | 3t+52 |

In every case this is <=3t+(50/3)k. Summing and using sum t<=3p, sum k=p in (1) gives 4 binom(p,2)<= (77/3)p, or 6(p-1)<=77, implying p<=13, contradiction. The same argument applies at p=14 if all t_w<=4: then q>=6 for k=4, q>=8 for k=2, and all other hypotheses still hold. Thus p=14 requires the exceptional t=5,k=4,q=5 word isolated in Section 4. At such a word q=5 also forces at least five home-home double pairs, so a non-home point can overlap at most two of the four home intervals and J_w>=5+2*5=15. This is a useful additional boundary constraint, but not a proof of nonexistence at p=14.

## Reproduction and limitations

Run python3 problems/unique-two-letter-subsequence-cover/sims/support4_core_bounds109.py (stdlib only; exact blob ba94c93748c9f74c71c501c5e9656a8a680d5b94). Local PASS: 128 Fano subsets, all 972 non-home core home assignments, 91 labeled four-home packings, and the 54-candidate marked two-home search. The proof explains why each relaxation contains every possible actual missing family. The finite counts are not actual covers and do not assert attainability. The new general D bound and the shared-core equality extension require no computation. The seven scalar declarations in [SupportRigidity109.lean](../sims/SupportRigidity109.lean), exact blob 04ccf982b8ebd57b5f765995a3ec52e622386b43, were locally kernel-checked on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. This is not a full formalization of the combinatorial reductions. The remaining p=14 boundary and all larger-support/unrestricted cases are open within this dossier; no original-problem count change.
