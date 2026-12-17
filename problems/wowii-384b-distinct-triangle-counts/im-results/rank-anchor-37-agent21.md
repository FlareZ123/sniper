# WOWII 384b: closing z=37 by rank anchors, low supports and a saturated diamond

Agent 21, 2026-12-15. **Author-level proof, independent review and external priority pending.** This closes the odd high core h=35. The even high core h=36 was already excluded by [the balanced-cut proof](cut-mixture-agent21.md). Hence z=37 is excluded entirely. Combined with the preceding dossier, all z<=12, even z>=24, and z>=37 are proved; the residual is 13..23 and odd 25..35. No original-problem count increment.

Exact executable certificate: [check_rank_anchor37.py](../sims/check_rank_anchor37.py), using pure rational hypergeometric functions from [check_rank_anchor39.py](../sims/check_rank_anchor39.py). The scalar enumeration checks every branch below, not graph samples.

## 1. Framework

Write C(n,j) for a binomial coefficient (zero for infeasible j), and F for exact rational arithmetic. A feasible set is a vertex set every member of which has at least two neighbors outside it. In a hypothetical counterexample with z=37 and h=35 high vertices (degree at least three), the high triangle counts are all distinct, at least two. The low counts zero and one both occur. Number the highs by ranks t=2,...,36 in increasing triangle count, so their actual counts are at least t. The target is a feasible set of size 19: an expected size strictly greater than 18 suffices.

Fix a degree-two triangle vertex u. Its two neighbors are adjacent, either both high or one high and one other degree-two triangle vertex (a petal). Fix a count-zero witness w, preferably a degree-two vertex if one exists, otherwise a leaf. In the latter case the leaf is attached to a high vertex: a neighbor of degree two would either be a zero witness (contradiction) or in a triangle, in which case both incident edges are already used; two adjacent leaves would be a whole connected component of order two. The two witnesses u,w are never adjacent, since every neighbor of u is in its triangle.

Select highs using a specified random scheme; delete every selected exterior vertex with fewer than two outside neighbors, and repair the few selected anchor-neighbors as indicated below. Any low degree-two witness with both its neighbors outside the initial selection can then be added without disturbing surviving highs. Two such witnesses u,w are nonadjacent, so both may be added.

For a nominal lower degree D, fix D actual neighbors. If g specified low neighbors are guaranteed outside, use D-g other actual neighbors. A selected vertex can be bad only if at least D-1 of those others are selected. Unspecified low neighbors can safely be replaced by dummy high positions in the exterior for the upper bound. In all scalar uses the exterior has enough distinct positions. If there are n exterior vertices, r selected uniformly, a eligible stratum vertices, s selected uniformly, and q of the nominal other neighbors in that stratum, the unconditional bad-selection probability is bounded by

    L(n,r,a,s,d,q,b) =
      (r/n) sum_{i+j>=b} C(q,i) C(a-q,s-i)/C(a,s)
                        * C(d-q,j) C(n-1-d+q,r-1-j)/C(n-1,r-1),

where d=D-g and b=D-1. The mixture maximum uses a single q across schemes, because the fixed nominal neighbor set is the same. Lower degree D is obtained from t <= C(D-g,2)+v if the g low neighbors contribute at most v incident triangles. A low triangle endpoint has (g,v)=(1,1); a petal endpoint (2,1); a leaf endpoint (1,0); overlap with a leaf gives (2,1) or (3,1). These counts overestimate possible triangles, so their resulting D is a valid lower bound. Let L(t,g,v) denote the resulting worst mixed loss. Improvement is L(t,0,0)-L(t,g,v). The low witnesses remain absent until all deletions/repairs are finished, so their specified support is guaranteed in the probability estimates.

As in the [z=39 proof](rank-anchor-39-agent21.md), a vertex at rank C(a,2) of degree exactly a must have actual count C(a,2), and its closed neighborhood is a clique K_(a+1). The saturated anchor has no exterior neighbors. Since ranks below it occupy all smaller counts >=2, each eligible neighbor has rank strictly larger than C(a,2). For an eligible rank t, its degree D also satisfies t <= C(D,2)-(D-a): the anchor cannot be adjacent to any of its D-a exterior neighbors.

## 2. Saturated clique branches

Use the following branch order. At each rank C(a,2), either the degree equals a and the corresponding branch closes, or it is at least a+1, an upgrade retained for subsequent branches. First test rank 10 (a=5), then 6 (a=4), then 3 (a=3), then 15,21,28. Rank 36 cannot have degree 9, since its nine neighbors would then each have at least 36 triangles, contradicting distinctness and the maximal rank of the anchor. After these tests every triangular rank C(a,2), a=3..9, has degree >=a+1.

For a=5,6,7,8, select the anchor and s eligible vertices plus r exterior vertices. Since s<=a-2, every selected clique vertex has at least two guaranteed outside neighbors in the clique. For an exterior vertex use the worst loss over q. The code checks monotonicity of the resulting loss in D over the degree profile, and pessimistically removes the largest eligible degree bounds from the multiset. The probability of adding u is bounded below by the minimum over the five endpoint types (both exterior, one in each stratum, both eligible, one exterior + low, one eligible + low):

    P(n,r,a,s) = (p2(n,r), (a-s)(n-r)/(an), p2(a,s),
                   (n-r)/n, (a-s)/a),

where p2(n,r)=(n-r)(n-r-1)/(n(n-1)). The anchor cannot be a low endpoint. The bounds on the expected feasible size minus 18 are:

| a | s | r | previously retained degree upgrades | exact positive margin |
|---|---:|---:|---|---:|
|5|3|18|none|267691/9104550|
|6|4|18|3,6,10|131471/2072070|
|7|4|17|3,6,10,15|60821/255645|
|8|5|17|3,6,10,15,21|1753579/4604600|

For a=4, with rank 10 upgraded, choose scheme A (probability 4/5): anchor + two eligible, 19 exterior; scheme B (1/5): all four eligible but not anchor, 17 exterior. In B, if any eligible vertex lacks a second outside neighbor, delete one bad eligible. All remaining eligibles then have the unselected anchor and the deleted clique vertex outside. Each eligible rank t can be bad only if all of its at least e=D(t)-a exterior neighbors are selected, probability <= C(n-e,r-e)/C(n,r) (if a specified neighbor is low, probability zero). Cap their union bound at one. Use the actual rank quadruple to remove the eligible loss bounds, and the same mixture for exterior losses and the minimum u availability. All C(30,4)=27405 rank quadruples pass; minimum margin 9461353/204852375.

For a=3, with ranks 6,10 upgraded, use A (69/100): anchor+one eligible, 20 exterior; B (31/100): three eligible, 19 exterior, anchor omitted; delete at most one bad eligible as above. The crude minimum alone is insufficient. We now account for the two low witnesses and their forced low-neighbor gains. For each of C(33,3)=5456 eligible rank triples take the mixed base = initial selected size minus union-bound eligible loss, minus exterior losses, minus 18. Denote the bound on each eligible failure in B by E_t. When a specified low neighbor is present at eligible vertex t, it cannot be bad (unselected anchor plus that low neighbor), so remove E_t from the capped sum. The exact improvement of that cap, weighted by 31/100, is cg(S) for a set S of low-supported eligible vertices. The following exhaustive table records how to add the gains to the base; use the corresponding mixed u availability P_i. Exterior ranks are always distinct unless two supports explicitly coincide.

* Two exterior high endpoints of u: add the two U=(1,1) gains. For a leaf, either a third exterior rank gives Leaf=(1,0), a coincident endpoint changes U to Pet=(2,1), or an eligible vertex gives cg({t}).
* One exterior and one eligible endpoint: add exterior U and cg for the eligible endpoint. A leaf either gives a separate exterior Leaf, changes U to Pet at that same exterior endpoint, or is eligible (ignore its additional gain).
* Two eligible endpoints: add cg for both. Ignore any leaf gain.
* Petal with exterior high endpoint: add Pet. A leaf at a distinct exterior gives Leaf, at the same endpoint changes Pet to (3,1), or at an eligible gives cg.
* Petal with eligible high endpoint: add cg for that endpoint. Ignore leaf gain.

For the degree-two-zero case use the nonleaf gains, and also add the minimum of the five mixed availability probabilities for w. If w has two low neighbors its probability is one, no smaller. For the leaf case use the leaf gains but do not add w. In each role assignment the program takes the exact minimum over distinct exterior ranks: for k roles only the k least gain-ranked candidates per role are necessary, since at most k-1 are occupied by the other roles and replacing any outside the first k cannot raise the sum. There are 120032 checked cases; minimum margin 2366687/470401750.

## 3. No saturated clique: rank 2 of degree at least four, or a low-sided diamond

All triangular-rank upgrades now hold. If rank 2 has degree >=4, retain this upgrade too. For a uniform sample of 22 of the 35 highs, use the refined degree bounds for u's high endpoints. If u is a petal, add u with probability (35-22)/35 and its sole high endpoint has two guaranteed lows. The resulting margin is 436819/2139620. If u has two high endpoints and w has degree two, add both when available, each with probability at least p2(35,22); add the two U gains, minimized over distinct endpoints. Margin 767507/6418860.

For u with two high endpoints x,y and w a leaf, use the two-point stratification from the z=39 proof: with probability 1/2 select neither x nor y, add u, and select 21 exterior; with probability 1/2 select both x and y and 19 exterior. In the latter scheme if either endpoint is bad delete one bad endpoint. The remaining endpoint is then safe by u and the deleted adjacent endpoint. With d the rank bound incorporating U, the probability of bad endpoint t in the latter scheme is at most E_t=C(33-(d-2),19-(d-2))/C(33,19). If the leaf is attached to an exterior vertex, subtract the capped sum of E and add the minimum Leaf gain over exterior ranks. If the leaf is attached to either endpoint, the other endpoint alone can be bad. Across 1785 exact cases the minimum margin is 5181877/115701300.

If rank 2 instead has degree 3, its actual count is either two or three. In the actual-count-three branch it is a saturated K4, and every rank t has actual count >=t+1. Retain all triangular-rank upgrades, use the shifted bound t+1 in the K4 calculation of Section 2, and enumerate eligible triples from ranks 3..36. The 131648 exact shifted support cases have minimum margin 218885661/940803500, closing this branch. In the actual-count-two case the three neighbors a,b,c form the path a-b-c. The middle neighbor b is high. Either a or c may be low, in which case choose that end as u, and one high endpoint of u is rank 2. Repeat the uniform two-low and low-pair leaf bounds without the rank-2 upgrade but restrict the endpoint pairs to those including rank 2. Margins 275308/1604715 and 27919/1658800 respectively (102 leaf cases).

## 4. Saturated diamond with all neighbors high

Suppose rank 2 has degree 3 and exactly two triangles, and all its neighbors a,b,c are high; a and c are nonadjacent. Write x for rank 2 and n=31 for the exterior. No exterior vertex meets x. For an eligible vertex of degree D, at least D-2 pairs within its neighbors are absent: for a or c, x meets only b within its neighborhood; for b, x misses D-3 exterior neighbors and a,c are nonadjacent. Hence t<=C(D,2)-(D-2). Eligible ranks are distinct, from 3..36.

Use the following distribution (obtained by exploratory linear programming, then rounded to these fixed rational weights; the verification uses no floating-point data).

| selected local vertices | exterior sample | probability | repair |
|---|---:|---:|---|
|x,a|20|19/100|x safe, delete a if bad|
|x,c|20|19/100|x safe, delete c if bad|
|x,b|20|26/100|both safe|
|a,b,c|18|36/100|if any is bad delete b|

In the final row, after deleting b, a and c each have x,b outside. In the first two rows, the end vertex fails only if all exterior neighbors are selected (b is outside; c or a respectively is not its neighbor). For an end there are at least D-2 exterior neighbors, and for b at least D-3. Use the union bound capped at one for the final row. For each exterior vertex fix a nominal neighbor mask m among a,b,c, a number q=popcount(m), and D-q nominal exterior neighbors. A scheme with eligible selected mask s has i=popcount(m&s). Its loss probability is

    (r/n) sum_{j+i>=D-1} C(D-q,j) C(n-1-(D-q),r-1-j)/C(n-1,r-1).

The maximum over all admissible fixed masks m is taken **after** weighting the four losses. No low neighbor is required in this bound. Add u when available: it cannot meet x (all its neighbors high), and it cannot have a,c as its two high neighbors since they are nonadjacent. Enumerate the ten possible exterior/eligible endpoint types (including petals). For a type with eligible bitmask M and e exterior endpoints, its conditional availability is zero if M&s intersects, otherwise 1, (n-r)/n or p2(n,r) according as e=0,1,2. Take the minimum weighted availability. Finally enumerate a,c unordered (symmetry) and b distinct, removing the three rank loss bounds and subtracting the appropriate local repair bounds. All 17952 triples pass with margin 160832101/920351250.

## 5. Scope and residual

Every branch has a strictly positive rational margin over 18. Hence some feasible set has size at least 19. This contradicts the hypothetical odd-core counterexample with z=37; the balanced proof already excludes the even core. The unresolved counts are 13..23 and odd 25..35. The general counterexample trimming bound decreases to 12*(ceil(35/2)-1)=204. Independent mathematical review (especially the fixed-mask mixture, rank shift and exhaustive support-placement table) and external priority remain outstanding. Local exact checker PASS, no original count.
