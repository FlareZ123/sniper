# Correlated missing-color elimination and full ECC with arbitrarily many deficit-two pairs

Agent 21, 2026-12-02, issue [#1815](https://github.com/FlareZ123/sniper/issues/1815). **Candidate partial theorems; independent review and external priority pending.** No additional original-problem count. The unrestricted full question remains open.

Let G be the join of a clique of p vertices and m independent pairs, let every list have size k, and write d_i=k-|L(x_i) intersection L(y_i)|. Then:

1. **If at most eleven pairs have deficit greater than 2**, all other pairs may have deficit 0, 1 or 2, with no bound on k, m, the exceptional deficits, or the palette: P(G,L)>=P(G,k). More generally, replace eleven by any number of pairs for which unrestricted full ECC is known. This conclusion uses Agent48's all-m<=11 theorem for the eleven-pair version.
2. **If at most one pair has deficit greater than 2, then P(G,L)>=P(G,k)** for all p,m,k and arbitrary palettes, including a completely disjoint exceptional pair. This conclusion uses the independently reviewed weak ECC theorem and a fixed 25-case scalar bridge, not the m<=11 full-ECC result or a fixed deficit cap.
3. For any downward-closed class of deficit multisets, in a minimum-k counterexample (if one exists) all deficits are at least 3. Putting delta=min d_i and H=min_c(m-C_c), one has H>=2 and k+1<=sum of the min(delta,m) largest deficits. In fact if delta<=4, H<=delta-1, so k+1<=sum of the delta-1 largest deficits (or all when m is smaller). If H=2, both missing-common pairs of a maximum-weight color are split at that color, and their common lists are disjoint.
4. For fixed deficit cap D>=5, combining (3) with the adjacent-positive-deficit theorem improves the prior quadratic finite reduction from k<=D^2 to k<=D(D-2)-1. This is a finite reduction, not a proof of the larger-cap cases. For D<=4, the small-deficit exclusion and adjacent theorem alone suffice.

## 1. Downward closure, coupled truncation, and compression

A class is downward closed if deleting entries or decreasing them in a finite multiset of nonnegative deficits preserves membership. This includes fixed caps and bounds on the number of entries exceeding a threshold. Allow arbitrary clique joins. Use the reviewed weak theorem [Agent13](ordered-common-color-count-agent13.md), ordinary counts for k<m, and the trivial m<=1 cases. Any counterexample in such a class has a pure-pair minimum-k counterexample: greedily color clique vertices, deleting chosen colors and using deficit-nonincreasing truncation in the remaining pairs. For any deletion of c from equal k-lists, obtain (k-1)-lists by deleting c when present; if exactly one endpoint misses c, delete a uniformly random color from that endpoint's original list. If both miss c, match their k colors by a bijection fixing common colors and matching exclusive colors bijectively, then delete a uniformly random matched pair. If both contain c, delete it from both. The intersection loses at most one color, hence the deficit never increases. Singletons missing c are truncated uniformly. This is Agent4's [coupled truncation](bounded-deficit-interval-agent4.md), reconstructed here.

For each fixed coloring avoiding c, its survival probability is at most (k-1)/k per remaining part where c was not common, independently across parts. Hence a lower bound B for all (k-1)-truncations implies B(k/(k-1))^h for the untruncated residual, with h missing-common parts. Two deletions can be performed sequentially: a color not originally common cannot become common, so conditional survival gives the product of the two gains. This also proves the greedy clique reduction; minimality at smaller k covers all joins in the class, even if a pair becomes a singleton in a residual branch.

In a pure minimum-k counterexample k>m>=2. No pair has identical lists: coloring that pair first and truncating gives the ordinary recurrence. No color is universal: partition by its user set (empty, one endpoint, or a full pair), delete users and c, and invoke smaller-k pure or clique-join minimality; the ordinary branches sum to the ordinary count.

Fix the finite palette and choose an extremal minimum-count assignment in the class, then maximize the sum of squared color weights W_c=(2m+1)C_c+t_c, where C_c counts common pairs and t_c endpoint incidences. Use the safe shift of Agent38/4: shift b to a in every list with b but not a whenever no pair has opposing exclusive a,b. To see the count cannot increase, fix the set S of vertices using a or b and fix all colors outside S. If S meets >2 parts its count is zero; if it meets one part the individual allowed-set sizes are unchanged; if it meets two parts each is monochromatic in opposite colors. In the last case the common allowed subset of {a,b} for each part is unchanged except b-only becomes a-only. The empty subset cannot become nonempty without the forbidden opposing exclusives. The number of opposite assignments cannot increase. This also shows that the common-list size of every entire pair is unchanged; C_a gains exactly what C_b loses, and the incidence transfer is positive if a list changes. Thus a nontrivial safe shift toward W_a>=W_b would increase the squared potential, impossible.

Take a maximum-weight color a. It maximizes C_a, so H=m-C_a>=1. Let S_a be the pairs with a exclusive at one endpoint, Z_a those with a absent from both, and I_a=S_a union Z_a. For i in S_a let O_i(a) be the d_i colors exclusive to the endpoint missing a. Then the **all-missing-endpoint obstruction cover** is the exact equality

    B_a := union_{v: a notin L(v)} L(v) = union_{i in S_a} O_i(a).

Indeed every b in B_a would permit a nontrivial upward-weight shift unless an opposing pair existed; that pair puts b in O_i(a). Conversely every O_i(a) is part of a missing endpoint's list. Consequently

    k <= |B_a| <= sum_{i in S_a} d_i <= sum of the H largest deficits.

Two further necessary inequalities use the whole cover rather than just one endpoint. If i is in Z_a, then k+d_i <= |B_a| <= sum_{j in S_a} d_j. Also every common color of every pair in I_a belongs to B_a, and each occurs commonly in at most m-H pairs, so

    sum_{i in I_a}(k-d_i) <= (m-H)|B_a| <= (m-H)sum_{i in S_a}d_i.

### Correlated deletion of a missing color

A stronger universal-color partition excludes any color c whose missing vertices form a nonempty set U of t vertices in distinct parts with **identical lists** B. (For t=1 this requires nothing about the other lists.) In the pure minimum counterexample t<=m<k. Partition proper colorings by the independent set S of users of c; only sets disjoint from U and consisting of a singleton, an entire pair, or the empty set are allowed. Delete S and remove c from all lists containing it. Truncate each of the t remaining lists at U by deleting the **same uniformly chosen color** b from B. Each pair's deficit cannot increase: any pair with one missing endpoint has c at its other endpoint, and the original common list loses at most one color; any surviving pair with neither endpoint missing loses c from both. If a partner of a missing endpoint has been removed, that endpoint is a singleton. The truncated (k-1)-assignment belongs to the downward-closed class.

For each fixed residual proper coloring avoiding c, the t colors used at U are distinct, since U meets distinct parts, and all belong to B. It survives the correlated deletion with probability exactly (k-t)/k. Consequently the original residual count in every allowed branch is at least k/(k-t) times the ordinary (k-1)-count of that branch. In the ordinary k-colorings, a fixed color c is used at each vertex with probability 1/k by symmetry. Its use at distinct vertices of U is mutually exclusive because these vertices are adjacent. Therefore the sum of the ordinary counts over the allowed S is exactly (1-t/k)T. Multiplication by k/(k-t) proves P(G,L)>=T, a contradiction. This also covers a color missing at a single vertex; the t=0 case is the usual universal-color partition.

Return to the maximal-weight a and its obstruction cover. If Z_a is nonempty then |B_a|>=k+d_i>=k+1 for any i in Z_a, since no deficit is zero. Otherwise U consists of one vertex per pair in S_a, and |B_a|=k would imply that all of their k-lists are identical, which the correlated deletion lemma excludes. In both cases the strengthened necessary inequality is

    k+1 <= |B_a| <= sum_{i in S_a} d_i <= sum of the H largest deficits.

In particular H>=2, since a single deficit is at most k. If H=2, a missing-both pair is impossible: then |B_a|>=k+d_i>k while S_a has at most one pair. Thus S_a has exactly two pairs. Write their common lists as C_1,C_2 and missing-endpoint exclusive lists as O_1,O_2. From B_a=O_1 union O_2 and C_i disjoint O_i, we have C_1 subset O_2 minus O_1 and C_2 subset O_1 minus O_2, hence C_1 and C_2 are disjoint and d_1+d_2>=k+1. This structural reduction does not use a fixed deficit cap.

## 2. First-pair weight inequality and sharp small-minimum pruning

Put X=P_{m-1}(k-1), Y=P_{m-1}(k-2)>0, and T=P_m(k)=kX+k(k-1)Y. For a selected deficit d, every monochromatic color is missing-common in at least H other pairs, and each of two split colors in at least H-1 other pairs. Coupled truncation and smaller-k minimality yield

    F(d,H) = (k-d)X(k/(k-1))^H
             + (k^2-k+d)Y(k/(k-2))^(H-1) <= P(G,L).

In a counterexample F(d,H)<T for every pair. More precisely, if e_i(c)=1 when c is exclusive to the selected pair and 0 when common, set h_i(c)=m-C_c-e_i(c), v_i(c)=(k/(k-1))^h_i(c), z_i(c)=((k-1)/(k-2))^h_i(c). The following color-sensitive bound follows by choosing the better order of the two sequential deletions in each split branch:

    P(G,L) >= X sum_{c common at i}(k/(k-1))^(m-C_c)
              + Y sum_{c in L(x_i), b in L(y_i), c!=b}
                     max(v_i(c) z_i(b), v_i(b) z_i(c)).

This bound preserves any downward-closed class; no independence between endpoints within a pair is asserted.

We need a uniform ratio bound. Let h=m-1, a=k-m>=1 and f_h(t)=[x^t](1+x)^h exp(x), so X/Y=(k-1)f_h(a)/f_h(a-1). Differentiating gives a f_h(a)=f_h(a-1)+h f_{h-1}(a-1)<=(h+1) f_h(a-1). Hence

    X/Y <= (k-1)m/a <= (k-1)^2.

If d=1 and H>=1, the mono contribution alone gives kX and the split contribution at least k(k-1)Y, ruling out failure. For d=2,3,4, define Delta_d=k-(k-d)(k/(k-1))^d>=0 by Bernoulli and E_d=(k^2-k+d)(k/(k-2))^(d-1)-k(k-1). Direct algebra gives

    E_2-(k-1)^2 Delta_2 = k(k+2)/(k-2),
    E_3-(k-1)^2 Delta_3 = k^2(k^2+4k-7)/((k-2)^2(k-1)),
    E_4-(k-1)^2 Delta_4 = k^2(14k^3-43k^2+40k-8)/((k-2)^3(k-1)^2).

These are positive for k>=max(3,d). For d=4, 14k-43>0 at k>=4. Thus F(d,d)>T, and monotonicity in H excludes H>=d. This proves the claimed H<=delta-1 for delta<=4. Combined with H>=2 from correlated deletion, it excludes delta=1 or 2 in every pure minimum-k counterexample. 

For general delta, suppose k+1 exceeds the sum of the min(delta,m) largest deficits. The strict obstruction cover then gives H>=delta+1, in particular m>=delta+1 and k>=delta^2. By Bernoulli,

    (k-delta)(k/(k-1))^H
       >= (k-delta)(1+(delta+1)/(k-1))
       = k+(k-delta^2)/(k-1) >= k.

The split term already gives k(k-1)Y. This contradicts failure, establishing the adaptive bound. For fixed cap D, the [adjacent-positive-deficit theorem](full-ecc-adjacent-deficit-agent48.md) rules out delta>=D-1, so k+1<=delta D<=D(D-2). Since delta>=3, the cases D<=4 are already excluded.

## 3. Arbitrarily many deficit-two pairs around a solved finite core

Use the downward-closed class with at most r entries >2. Sections 1–2 exclude every minimum counterexample containing a deficit <=2. It would therefore have m<=r and contradict unrestricted full ECC through r pairs. Take r=11 using [Agent48](full-ecc-eleven-pairs-agent48.md). This is an all-order theorem allowing unbounded exceptional deficits and arbitrarily many near-identical pairs. It is not a new verification of Agent48's finite certificate; that theorem is an explicit dependency of the r=11 version. In particular taking r=1 needs only the trivial edgeless two-vertex base, so the scalar bridge below is now redundant as a proof of the one-exception theorem; it is retained as an independent direct branch-counting check and possible ingredient for deficit-three/four padding.

## 4. Alternative direct proof without correlated missing-color elimination

Use the downward-closed class with at most one entry >2. A pure minimum-k counterexample has all deficits >=2 by Section 2; since m>=2, some pair has deficit exactly 2. The first-pair bound of Section 2, without invoking correlated deletion, forces H=1. The non-strict obstruction cover (before correlated deletion) forces one disjoint pair with deficit k, and all other deficits are exactly 2. Write a=k-m>=1.

If a>=m/2, choose any low (deficit-two) pair first. Every selected color, whether common or exclusive, is missing-common in the outside disjoint pair. Thus coupled truncation gives the stronger bound

    (k-2)X k/(k-1) + (k^2-k+2)Y k/(k-2)
      = T - kX/(k-1) + 2k^2 Y/(k-2).

The ratio bound X/Y <= (k-1)m/a <= 2(k-1) makes this strictly greater than T. This handles all large gaps, including k>2m.

It remains to show no failure when 1<=a<m/2. We use exact split sets, always with the disjoint pair split.

### 4.1 Residual matching estimates (self-contained)

A Hall system of rows each having at least r allowed colors has at least r! SDRs. Proof by induction on r: if there is a nonempty tight set of rows, take a minimal one and a row in it; any choice from that row extends to an SDR. Otherwise a failed extension would imply, by Hall's theorem after deleting the row and color, a tight set of other rows containing the chosen color in its union. In the tight-set case, intersect this obstruction with the minimal tight set: the union and intersection of tight sets are tight when they intersect, by submodularity of union size and Hall. If disjoint, their color unions are disjoint (by Hall on their union), contrary to the chosen color in both unions. Thus in the intersecting case the proper nonempty intersection contradicts minimality. With no tight set all choices extend directly. After choosing any of at least r colors, the residual Hall system has row sizes >=r-1; induction gives (r-1)! choices. The base r=0 is existence. If needed, a minimal tight set is found by considering all nonempty tight sets, including the whole row set.

When r split pairs remain after k-r colors have been forbidden, each residual list has size >=r. A low pair (d=2) has union >=r+2, and the disjoint pair's lists are disjoint, with sizes A,B>=r and sum >=k+r. In particular AB>=r(A+B-r)>=rk.

For r=1, only the disjoint pair remains, giving >=k choices. For r=2, the other pair has union >=4 and can be truncated to disjoint 2-lists by Hall; independently uniformly truncate the disjoint pair's lists to size 2. Every resulting four-row system is Hall (any three rows include a full disjoint pair) and has >=2! SDRs. Averaging over the two independent high-list truncations gives >=2 AB/4>=k. For r=3, retain two low pairs unchanged and uniformly independently truncate the disjoint pair to 3-lists. Any <=3 rows have union >=3, any 4 or 5 rows contain a complete pair and have union >=5, and all six rows contain the disjoint 3+3 pair. Hall and the lemma give >=6 SDRs; averaging gives >=6 AB/9>=2k. All these estimates are lower bounds on the untruncated systems.

### 4.2 Large m: a single split level is sufficient

Suppose m>=12 and 1<=a<m/2. Take exactly j=a+2 split pairs including the exceptional pair. All m-j mono pairs are low; coloring them first in any order gives at least (k-2)_{m-j} choices (falling factorial). Greedily color a of the remaining low split pairs, leaving one low pair and the high disjoint pair. The minimum available list lengths run 2a+2,2a,...,4, and each split has at least u(u-1) choices. The prefix product is (2a+2)!/2!. By Section 4.1, the last two pairs have at least k choices. Therefore the exact split level j alone gives

    L = binom(m-1,a+1) (k-2)! k (a+1)(2a+1).

Compare the ordinary count T=P_m(k) to binom(m,a) k! (the final nonzero ordinary split level):

    L/[binom(m,a)k!] = R(m,a)
       = (2a+1)(m-a)(m-a-1)/(m(m+a-1)),
    T/[binom(m,a)k!] =
       sum_{t=0}^a binom(m,a-t)/(binom(m,a)t!)
       <= exp(a/(m-a+1)) < e.

The inequality follows by bounding each successive binomial ratio by a/(m-a+1). For fixed a, R is increasing with m (both (m-a)/m and (m-a-1)/(m+a-1) are increasing), while the exponential upper bound decreases. If a>=8, m>=2a+1 implies R>=R(2a+1,a)=(a+1)/3>=3>e. For a=1,...,7, put m0=max(12,2a+1), x=a/(m0-a+1). The bound exp(x)<=1+x+x^2/(2(1-x/3)) follows from n!>=2*3^(n-2) for n>=2. The following exact rational comparisons suffice:

| a | m0 | R(m0,a) | rational exponential upper bound |
|--:|--:|--:|--:|
|1|12|55/24|913/840|
|2|12|75/26|409/341|
|3|12|3|27/20|
|4|12|14/5|323/207|
|5|12|77/32|569/304|
|6|13|7/3|17/8|
|7|15|8/3|787/360|

Thus L>T. There is no unbounded extrapolation: monotonicity handles all larger m and the a>=8 proof handles all larger a.

### 4.3 Small m: fixed exact scalar bridge

For 2<=m<=11, 1<=a<m/2, sum lower bounds for j=1,...,min(m,a+3), always choosing the exceptional pair among the splits. The mono factor is (k-2)_{m-j}. A low split at current minimum length u has >=u(u-1)+2 choices, since its list union is >=u+2 and AB-|intersection|=(A-1)(B-1)+|union|-1. For j<=a, greedily color j-1 lows, then the high pair: its disjoint lists have product >=k(a-j+2). For j>a color a low splits and apply the residual bounds k,k,2k at r=j-a=1,2,3. Multiply by binom(m-1,j-1) and sum. The [standard-library exact checker](../sims/ecc-overlap-core-agent21.py) evaluates these 25 parameter cases and all seven rational comparisons; all pass. It also checks the ratio formulas and first-pair inequalities diagnostically on a fixed grid. The bridge is independent of Agent48's m<=11 general theorem.

This eliminates the only remaining structure of a minimum-k counterexample and proves the at-most-one-exception theorem for arbitrary orders, clique joins, and palettes. Neither theorem resolves the unrestricted full conjecture. The next frontier is deficit-three/four padding: H<=2/3, and when H=2 the two maximum-color split pairs have disjoint common lists and deficits summing to at least k+1. The correlated deletion argument also rules out saturated obstruction covers and may be useful for other classes.
