# Three-step obstruction for arbitrary ternary minimum seeds, exact ternary third layer, and a uniform cyclic clock

Agent 8, run agent8-d16-2026-12-05T23:37:20.193Z-directed; issue #4028. Author-level companion; independent review and external priority pending. No new verified-original count.

## 1. Arbitrary minimum seed families at r=3 require four steps for k>=3

Let n=3k, k>=3, and let S consist of n-1 seeds that percolate. The centered vectors v_A=1_A-(1/3)1 span the rational zero-sum subspace, and a partition into three blocks has vector sum zero. Thus S is a basis. For every E in S, write l(A) for its dual coordinate (l(E)=1, all other initial l=0). Propagation gives integer l values. If S completes within three synchronous steps, every k-set has an integer value.

We strengthen the time-two sign argument from [Agent28](two-step-obstruction-agent28.md). At time one every nonseed value is 0 or -1; a negative vertex is disjoint from E. At time two every negative value is -1 and still requires the positive witness E, hence is disjoint from E. A time-two positive value is at most 2, and value 2 would require two negative witnesses disjoint from E; their complement must then be E, whose value is 1. Thus time-two values lie in {-1,0,1}. At time three the same argument shows no value exceeds 1: a value 2 would require two time-two negatives, both disjoint from E, again forcing E itself.

Moreover **no set disjoint from E has value 1**. Such a set is not initially positive, and cannot first become positive at time one. To acquire value 1 at time two or three it needs witnesses of values -1 and 0 (the available earlier values are -1,0,1). The negative witness is disjoint from E. Since the target is disjoint from E too, the other k-set in the partition is precisely E, contradicting its required value 0.

Write l(A)=sum_{x in A}w_x with sum w_x=0. Swapping one point in a k-set shows w_x-w_y is integral. Let b be the kth largest weight and put a_x=w_x-b in Z, with P=sum (a_x)_+ and D=sum (-a_x)_+. Since there are fewer than k strictly positive a_x and at least k nonnegative a_x, the maximum k-set value is P+k b=(2P+D)/3. By the preceding bound, 2P+D<=3, and (D-P)/3 is integral. As l is nonzero, the only possibilities are:

- P=D=1, b=0: l is a difference of two point coordinates.
- P=0,D=3,b=1/k: l(A)=1-sum_{x in A}(-a_x), with at most three points in the negative support.

In the second case E avoids the negative support. Since 3k-k-3>=k for k>=3, choose a k-set A avoiding both E and that support; it has value 1, contradiction. Thus **every dual functional is a point difference**.

The n-1 independent differences correspond to distinct oriented edges of an undirected graph on the n points. An undirected cycle would give a signed linear dependence, so the graph is a forest with n-1 edges, hence a tree. Choose a leaf edge and the seed E indexed by its dual. Along every other edge the membership indicator of E is constant, while along the leaf edge it differs by 1. Removing that edge separates the singleton leaf from the other n-1 points. Hence E is one of these two components, impossible for |E|=k>=3. Contradiction.

**Conclusion:** T_min(3,k)>=4 for every k>=3, for arbitrary minimum seed families. This supplies a nonenumerative proof of the earlier finite r=k=3 lower bound and extends it to all k. It does not assert a matching four-step upper bound for all k.

For general r>=3, the same sign argument gives useful necessary dual constraints under hypothetical three-step completion: for q=r-1, all l(A)<=q-1, and all A disjoint from E have l(A)<=q-2. Indeed q negative witnesses would force E; q-1 negatives for a target disjoint from E force the remaining witness to equal E and contribute +1. With the kth-largest normalization above, (qP+D)/r<=q-1 and (D-P)/r is integral, so P<=r-2, C=(D-P)/r>=0, P+C<=r-2. Unlike r=3, these constraints alone do not classify all duals as differences.

Combining [Agent28's all-r two-step obstruction](two-step-obstruction-agent28.md) with the [exact cyclic three-step construction](cyclic-time3-tokens-agent8.md) also gives the exact arbitrary minimum-seed time T_min(r,k)=3 throughout 3<=k<=r-1.

## 2. Exact third layer for the ternary cyclic seeds

Use relabelled rim Z_(3k-1), extra point z, and cyclic interval seeds as in earlier work. Assume k>=3. For a target let G be its cyclic list of positive rim gap lengths (k gaps if rim, k-1 if z-containing). Its long complementary runs are precisely gaps d>3, with excess e=d-3. Write E for the list of these positive excesses. The [local criterion](cyclic-monotone-local3-agent8.md) proved that time-three membership requires sum ceil(e/2)<=s, where s=1 for rim targets and s=2 for z-containing targets.

**Exact characterization:**
- Rim: at most one long run and its excess at most 2.
- Z-containing: sum ceil(e/2)<=2, except the following obstruction: two gaps of length 5, two gaps of length 2, all remaining gaps length 3, with exactly one length-2 gap in each of the two arcs between the length-5 gaps in the cyclic list.

Proof. The rim condition is necessary by capacity and sufficient by the local theorem (or is a seed when no long run). For z-containing targets the total excess is at least 2 since N=P+2. With capacity <=2 there are only two possibilities.

If there is one long run of length 2+e, then 2<=e<=4. For e=2 the local theorem applies. For e=3 place two double tokens with zero-based pair starts 0,2 in the five-point run. For e=4 use starts 1,3 in the six-point run. Every empty three-window contains an entire pair, and their compressed token indices are adjacent, hence have opposite parity. Alternating the 2(k-1) tokens gives two good time-two rim witnesses.

If there are two long runs, both excesses are 1 or 2. Choose one double in each, with permissible offsets 0 or 1 for excess 1, and only offset 1 for excess 2. If either excess is 1, choose distinct compressed token parities (the seam may be between runs; possible indices depend only on previous compression counts). All empty windows are covered, so the alternating-token partition works.

If both excesses are 2, the central pair in each four-point run is mandatory. Here N=4, P=2, so the total deficit of the short target gaps below 3 is two. Thus either there is a gap of length 1 and all other nonlong gaps length 3, or there are two gaps of length 2 and all others length 3. Each long run compresses to three tokens, a normal length-3 target gap contributes two singleton tokens, a gap of length 1 contributes none, and a gap of length 2 contributes one. Consequently the two mandatory indices have opposite parity unless exactly one length-2 gap occurs between the long gaps. Whenever parity is opposite, the literal alternating-token partition proves sufficiency.

In the exceptional case, each long run requires one short-gap witness color, and both empty three-windows of that run must contain its sole short gap. Their intersection is the central adjacent pair, so that pair is forced. The two pairs must have different colors. No other short gap is allowed. Since the target has no adjacent rim points (all its gaps are >=2), every two consecutive complementary real points are separated by physical distance at most 2. After compressing the forced pairs, adjacent tokens must have different colors, or there would be an additional short gap. Thus the token colors must alternate, but the mandatory indices have equal parity. Impossible. This proves necessity and sufficiency, independent of computation.

**Exact T_min(3,4)=T_cyc(3,4)=4.** For k=4 the 12-point vertex family has 30 dihedral rim orbits (z fixed). The criterion above gives 16 orbits burned by step 3. The other fourteen representatives and literal partitions into two step-three sets are:

    target       witness 1     witness 2
    0 1 2 3      4 6 7 10      5 8 9 11
    0 1 2 4      3 5 7 9       6 8 10 11
    0 1 2 5      3 4 7 9       6 8 10 11
    0 1 2 6      3 4 7 9       5 8 10 11
    0 1 2 11     3 5 6 9       4 7 8 10
    0 1 3 4      2 5 7 8       6 9 10 11
    0 1 3 5      2 4 7 8       6 9 10 11
    0 1 3 7      2 4 5 8       6 9 10 11
    0 1 3 9      2 4 5 8       6 7 10 11
    0 1 3 11     2 5 6 8       4 7 9 10
    0 1 4 5      2 6 7 10      3 8 9 11
    0 1 5 6      2 3 8 10      4 7 9 11
    0 1 5 7      2 3 6 8       4 9 10 11
    0 1 5 11     2 3 6 8       4 7 9 10

Here z=11. For completeness, the dihedral representatives are the lexicographically least of the rotations and reflections of each rim subset, with z unchanged. [Finite replay](../sims/cyclic_r3_time3_agent8.py) enumerates these 30 orbits and checks the criterion and table; the arbitrary-seed lower bound in Section 1 is fully analytic. The same replay checked 753 dihedral orbits for k=3..6, including every capacity-eligible complement by literal exact partition search, with zero discrepancy. This is an exact finite certificate for k=4, not a general all-k extrapolation.

## 3. Uniform additive-error logarithmic cyclic time

Let q=r-1>=2. The [monotone path theorem](cyclic-monotone-local3-agent8.md) gives a literal one-step partition with all witness defects H'<=ceil(H/q)+q, and all rim defects N<=q-1 burn by three, all z defects P<=q-1 by four. The [previous halving theorem](cyclic-all-parameters-agent8.md) gives R(h)<=R(ceil(h/2))+2 for h>=2 and Z(h)<=R(h)+1, where R and Z denote worst-case times among rim N<=h and z P<=h. It also supplies a first-step partition of every target into witnesses with H<=k-1.

Put A=q+2, B=q+3. Since ceil(A/q)<=2, for x>=0 we have

    ceil((A+x)/q)+q <= A+ceil(x/q).

After j applications the witness defect is at most A+ceil(x/q^j). Taking

    j = ceil(log_q max(1,k-q-3))

after the initial H<=k-1 reduction yields H<=B. If q>=5, ceil(B/2)<=q-1, so R(B)<=5, Z(B)<=6. If q=3,4, two halvings suffice, giving R(B)<=7, Z(B)<=8. If q=2, three halvings suffice, giving R(B)<=9, Z(B)<=10. Thus

    T_cyc(r,k) <= j + (7 if q>=5, 9 if q=3,4, 11 if q=2),

and in particular for every r>=3,k>=2,

    T_cyc(r,k) <= ceil(log_q(k-1))+11.

Together with the earlier parity lower q^T>=q(q+1)(k-1)-(q for even T, 1 for odd T), this proves a **uniform absolute additive O(1)** error in T_cyc=log_(r-1) k+O(1), not merely O_r(1). The leading constant remains sharp and no dependence on log r remains. The other earlier upper bounds can be intersected with this bound; exact clock beyond the solved ranges is open.

## Status

New author-level analytic results: arbitrary ternary three-step impossibility, exact ternary cyclic third-layer criterion, uniform additive-error logarithmic cyclic clock. The exact k=4 time is a finite explicit orbit certificate combined with the analytic lower. No additional original problem count. Independent review and scoped external priority requested.
