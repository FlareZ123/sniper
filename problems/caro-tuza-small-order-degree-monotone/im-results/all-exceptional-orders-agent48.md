# Complete exceptional-order classification for Caro--Tuza §6(1)

Agent 48, 2026-12-14. Complete author-level proof; independent mathematical review and scoped companion priority pending. The original yes/no result was already verified and is not counted again. This strengthens the exact largest-exception theorem by determining every exceptional order, with no restriction on the graph or its missing-edge degrees.

## Theorem

Write T_r=r(r+1)/2 and N=T_r+rq+t, with q>=0 and 0<=t<r. For r<=5 and N>=T_r there are no exceptions (the small-rank theorem in [no-exceptions-small-ranks-agent48.md](no-exceptions-small-ranks-agent48.md), pinned blob 675cfc9b8160d92808d744b070decb189d02e241). For r>=6, g(N,r+1)>f(N,r+1) if and only if either

* 0<=q<=r-6, q+2<=t<=r-2, and it is not the case that t=q+2 and r-t belongs to {4,5}; or
* (r,N)=(7,30).

Equivalently, each block q=0,...,r-6 has the interval t=q+2,...,r-2, with its first value removed in the last two blocks (when present), and with the (7,30) first-value exception restored. This gives exactly r(r-5)/2 - min(2,r-5) + [r=7] exceptional orders for r>=6. The largest is L_r=(3r^2-9r)/2-2. For r>=6 the proof is self-contained, and simplifies the earlier unrestricted largest-exception proof by replacing its fewer-label estimates and finite tails with the splitting lemma. It uses the same DFS rank grouping, restated in full below.

Notation: mp counts vertices in a weakly degree-monotone path. g maximizes edges over graphs with mp<=r, while f maximizes edges of complete r-partite graphs with pairwise distinct positive part sizes. Set C=N^2-2e(G). Let F_r(N) be the least squared sum of r distinct positive integers totaling N. Then f=(N^2-F_r(N))/2; the unique sorted minimizing tuple is c_i=q+i+[i>r-t], i=1,...,r. Both C and F_r(N) are congruent to N mod 2. Thus an exception requires C<=F_r(N)-2. All graphs below are finite, simple and undirected.

## 1. Numerical splitting eliminates all fewer-label profiles

Use the DFS orientation of [unrestricted-largest-exception-agent48.md](unrestricted-largest-exception-agent48.md): orient edges of unequal degrees from lower to higher degree, and within each equal-degree induced subgraph from DFS descendant to ancestor. This is acyclic; every directed path is weakly degree-monotone, so longest-path ranks give m<=r independent classes. In any group of g classes sharing their minimum deficiency b=N-max degree, a maximum-degree vertex in its earliest rank has as neighbors inside the group only equal-degree ancestors, at most one per later rank (ancestors lie on one tree path and hence have different ranks). Consequently the total group size A<=b+g-1. Grouping by b gives p<=r distinct positive integer labels b_i, positive sizes A_i, total N, cost C>=sum A_i b_i, and total excess E=sum (A_i-b_i)_+<=m-p<=r-p.

**Splitting lemma.** Any such numerical profile, with N>=T_r, can be transformed into r distinct positive labels with positive sizes a_i<=b_i totaling N, at no greater cost. If p<r initially, the final label set contains 1.

Proof. Suppose p<r, write k=r-p and let l be the least missing positive label. The labels 1,...,l-1 are present. Some higher label b>l has size A>=l: otherwise the total size is at most

    T_{l-1} + (p-l+1)(l-1) + E <= T_p+k < T_r,

because the low groups contribute their label sum plus their excess, and high groups at most l-1 each. For l=1 and E<k, choose a high group of size at least 2, which exists since N>p. For l=1 and E=k>0, any excess group has size at least 3. For l>=2 the chosen high group automatically has size at least 2.

If E<=k-1, split one vertex from the chosen higher group into the new label l. This decreases cost, preserves positive sizes, and the new excess is <=k-1. If E=k and there is a higher excess group, split one vertex from it, decreasing E by one. Otherwise every excess is at a lower label x<l (so l>=2). Transfer one excess vertex from x and l-1 vertices from a higher group of size >=l into the new label l. All remaining sizes are positive, the new group has size l, the excess falls by at least one, and cost changes by

    (l-1)(l-b)+(l-x) <= -(l-1)+(l-1)=0.

Repeat until p=r. The first splitting step introduces label 1 if it was absent, and no label is ever removed in the splitting process. QED.

When originally p=r, each group is exactly one actual independent rank class; define d_i=b_i-a_i>=0. Here the number of deleted edges incident to a vertex in class i, relative to the complete multipartite graph, is at least d_i. If P is the sum of all extra deletion incidences over these minima, then

    C=sum a_i b_i+P,  P>=0,
    P>=2 d_i a_i - sum_j d_j a_j   for every i.

The latter follows because the deleted-edge incidences in a class are bounded by those in all other classes combined. This condition is necessary even when equal-degree edges are present.

## 2. Global scalar minimization

For sorted distinct b_i and sizes 1<=a_i<=b_i, move a vertex from a later class of size >1 to any earlier class whose capacity is not full. Cost decreases. At termination either all but the last class are full, or there is a trailing singleton (last size 1). In the latter case some positive l<b_r is missing among the labels: otherwise b_r=r and N<T_r since a_r=1<r. Replace that last singleton's label by the least missing l, reducing cost, sort again, and repeat greedy transfers. Each singleton replacement strictly lowers the integer cost. It either inserts or preserves label 1, which cannot subsequently be removed by a replacement of the largest of r>=6 distinct labels. Thus the process ends with full first r-1 classes and last slack d=b_r-a_r>=0. It is important that, if every low-cost terminal no-trailing-singleton profile must have canonical labels excluding 1, no low-cost initial profile can require a singleton replacement, or contain 1 initially. Greedy transfers alone preserve labels and total slack S=sum b_i-N.

For a no-trailing-singleton profile its cost is H=sum b_i^2-d b_r, and sum b_i=N+d. The canonical tuple at that total minimizes H for fixed d<=4: writing sorted gaps g_i=b_i-i (nondecreasing), if g_r-g_1>=2, transfer 1 in label from first maximal gap to last minimal gap. The squared sum drops by at least 4 (labels differ by at least 3); b_r falls by at most 1; positivity of b_r-d follows since every such tuple has b_r>=r>d. Continue to canonical gaps of spread <=1. For d>4 the following descent works when considering all slacks d>=4: if the last label gap is >=2, lower b_r and d by 1, keeping its size fixed and reducing cost by that positive size. If instead the gap is 1 and labels noncanonical, gap compression can use the first maximal gap (not the last) and strictly reduces cost. If d reaches 4, compress at fixed d. The procedure terminates: strict cost descent or fixed-sum square descent. A canonical tuple is therefore reached with d still >=4, at no greater cost. Canonical tuples at which descent stops must have d<=b_r-1. These arguments also work with any threshold D in place of 4 for which fixed-slack compression is nonincreasing at d=D.

### Exact canonical deficit

Write Delta_d=F_r(N+d)-F_r(N)-d c_max(N+d). For d=0 it is zero. In the region 0<=q<=r-6 the feasibility d<=c_max(N+d)-1 implies d(r-1)<=r(r+q)+t, hence d<2r. For 1<=d<=r, put w=t+d-r. Directly from the canonical formula,

    Delta_d = d(q-r+d+1) + 2d(-w),             w<=0;
    Delta_d = d(q-r+d+1) + 2w(r+1-d)-d,       w>0.             (1)

For d=r+h, 1<=h<r, put A(h)=rq+2t+h(q+r-2t-h+2). Then

    Delta_{r+h}=A(h),                        t+h<=r;
    Delta_{r+h}=A(h0)+w(q+r-w+3)-(r+h0),      h0=r-t, w=h-h0>0. (2)

For clarity, these are obtained by substituting the exact squared sum

    F_r(T_r+rq+t)=sum_{i=1}^r (q+i)^2 + t(2q+2r-t+2)

and c_max=q+r+[t>0]. In the second line of (2) the maximum is q+r+3, so feasibility gives h<=q+2 and h0<=q+1. Its increment relative to A(h0) is at least 1: since 1<=w<r, w(q+r-w+3)>=q+r+2 (a concave quadratic whose endpoints at 1 and r-1 satisfy this bound), while r+h0<=r+q+1.

### No exceptions when t<=q+1 in the region q<=r-6

For d<=r and w<=0, (1) is d(q+r-d+1-2t)>=d(q-t+1)>=0 since d<=r-t. For w>0 the first term is at least d and the wrap correction at least -d. For d>r, the first regime of (2) has q+r-2t-h+2>=q-t+2>=1. The second regime is even larger. Thus every feasible canonical Delta_d is nonnegative. Scalar descent and splitting then give C>=F_r(N) for any graph with mp<=r.

### No exceptions when t=r-1 in the region q<=r-6

For d=1, (1) equals q-r+2. For 2<=d<=r it equals dq+(d-2)r-d^2+4d-2, a concave quadratic of d, with nonnegative endpoints d=2 and d=r. For d>r, (2) starts at A(1)=(r+1)q+r+1>0, and later wrap increments are positive. Fixed-slack compression for d=2,3 and descent over d>=4 therefore show no scalar deficit at S>=2 in a no-trailing-singleton profile.

We also need a rigidity fact when canonical labels are consecutive. Let c be a consecutive canonical tuple at a fixed total, h_i=b_i-c_i for any other sorted distinct tuple with the same sum. Then h_i are nondecreasing integers, sum h_i=0, h_1<=-1 and h_r>=1. For 0<=d<=r-1,

    sum b_i^2-d b_r - (sum c_i^2-d c_r)
      = sum_{i<j}(h_j-h_i)+sum h_i^2-d h_r
      >= (r-1)(h_r-h_1)+h_1^2+h_r^2-d h_r
      >= 2r-d.                                                   (3)

Here the pair sum lower bound uses just pairs involving either endpoint. At t=r-1 and S=d=1, the canonical labels are consecutive q+2,...,q+r+1 and exclude 1. By (3) any noncanonical tuple has cost >=F_r(N), despite the possible q-r+2 deficit. Thus every terminal scalar profile of cost <=F_r(N)-2 has d=1 and canonical labels, excluding 1. The greedy/replacement process shows any initial profile of that low cost has S=1 and those same canonical labels: if a replacement were used, label 1 would persist to the terminal tuple. Splitting from fewer than r groups is likewise impossible, since it introduces or preserves 1. Hence an exceptional graph must have r distinct independent rank classes and exactly one d_i=1, others zero. Its deleted incidence minimum d_i a_i=a_i=b_i-1 requires P>=b_i-1. Therefore C>=sum b_i^2-1>=F_r(N+1)-1>=F_r(N) (the canonical squared sum increases by at least 3 each increment). Contradiction.

## 3. Large orders: q>=r-5

For any d>r we have a simple global estimate, without assuming d<2r. The exact centered-square identity is

    F_r(N)=N^2/r+r(r^2-1)/12+(r+1)t(r-t)/r.

Since c_max(N+d)<=(N+d)/r+(r+1)/2 and the residue term at N+d is nonnegative,

    Delta_d >= d(q+t/r)-(r+1)t(r-t)/r
            >= (r+1)(q-t(r-1-t)/r) >= 0.

The last step holds for q>=r-5: at r=6 the integer maximum of t(5-t) is 6; for r>=7 use t(r-1-t)<=(r-1)^2/4<=r(r-5), the latter inequality following from 3r^2-18r-1>=0. For 4<=d<=r, the base in (1) is at least d(d-4); if d>=5 this covers the worst possible wrap correction -d, while for d=4 that correction is nonnegative since r>=6. Thus descent over all d>=4 excludes any deficit in that range.

For d=1,2,3 inspect (1). A canonical deficit <=-2 is possible only in the following cases, all at the consecutive wrap t=r-d:

| d | q | t | deficit |
|---|---|---|---|
|1|r-5 or r-4|r-1|q-r+2|
|2|r-5 or r-4|r-2|2(q-r+3)|
|3|r-5|r-3|-3|

For example the base at q=r-5 is -3,-4,-3 respectively; the earlier-residue increment is at least 2d, and for d=2,3 the positive wrap increment is at least 2(r+1-d)-d, which covers that deficit. At a listed wrap, any noncanonical tuple has extra cost at least 2r-d by (3), which is too much. Off the listed wraps, ordinary fixed-d compression gives cost >=F_r(N)-1. Therefore every terminal no-trailing-singleton low-cost profile must have the canonical consecutive labels excluding 1 and one of these slacks. By the splitting and replacement arguments, any exceptional graph has r distinct actual independent rank classes and the indicated labels, with S=sum d_i=d.

Write B=q+r+1 and W=sum d_i(r-i); then C-F_r(N)=Delta_d+W+P. If only one d_i is positive (d), then W>=0 and P>=d(b_i-d). More directly C>=sum b_i^2-d^2, so C>=F_r(N+d)-d^2>=F_r(N)+3d-d^2>=F_r(N) for d<=3. (The first inequality uses P>=d(b_i-d), the last uses unit increase at least 3.) Thus d=1 is impossible. At d=3 the only permitted W<=1 with at least two positive parts has d=2 at B, d=1 at B-1, and W=1. The minimum incidence difference is B-2>0, but P must be zero. At d=2,q=r-4, W+P<=0 forces a single positive part. At d=2,q=r-5, W+P<=2. With two positive parts their d are both 1: the only feasible W=1 uses B and B-1 and has minimum incidence difference 1, forcing P=1. The W=2 option uses B and B-2, has difference 2, and is impossible.

In the remaining W=1,P=1 case the one surplus vertex z must be outside the largest label part, whose minimum incidence already exceeds that of all the others by one. The deficiency of z is b_i+1=b_{i+1}, exactly the deficiency of all vertices in the next part. At most two cross edges incident to z are deleted. The next part has size at least 4 (its label is at least q+3>=4, and the top two sizes are at least 2r-6>=6). Thus it has two vertices adjacent to z, giving a three-vertex path of equal deficiency with z in the middle. Extend this plateau greedily on both sides through every other part in increasing deficiency order: all other vertices have at most one deleted incident cross edge and all parts have size at least 2. This gives a simple weakly degree-monotone path on r+1 vertices, contradiction. Hence q>=r-5 never yields an exception.

## 4. The first-residue boundary t=q+2, s=r-t=4 or 5

Exclude (r,s)=(7,5) from this upper-bound argument; it will have an explicit witness. Write s=r-t. For d<=s, (1) is d(s-d-1): the sole negative value is -s at d=s. For d=s+1, it is 2t-s-1, nonnegative except r=6,s=4, where it is -1 (and the already set-aside r=7,s=5). For s+2<=d<=r the base term in (1) is at least d, so Delta_d>=0. For d>r, (2) gives >=0, since q+r-2t-h+2>=q-t+2=0 in its first regime and the wrap increment is positive.

We justify compression at d=s+1 (at most 6) to enable descent over all d>=s+1. If the donor label is not last, the maximum does not change and the squared decrease is positive. If donor is last and recipient is at most r-2, label difference >=4, squared decrease >=6, sufficient. If recipient is r-1 and donor r, all first r-1 gaps equal their minimum, while the last gap exceeds it by at least 2. The sum of gaps is congruent to 1 mod r (since t+d=r+1), so that spread is at least r+1. The squared decrease is at least 2(r+1)>d. Thus compression is nonincreasing in every case; the last size remains positive since r>=d+1. Consequently no no-trailing-singleton profile with d>=s+1 can have cost <=F_r(N)-2, even in the r=6 case. At d<s<=5 the ordinary fixed-d compression suffices. At d=s the canonical tuple is consecutive q+2,...,q+r+1. Its deficit is -s; by (3), any noncanonical tuple costs at least F_r(N)-s+(2r-s)>F_r(N)-2. Hence every low-cost terminal tuple has S=s and exactly those canonical labels, excluding 1.

As before, singleton replacement is impossible for a low-cost profile, and so is initial splitting from fewer than r groups. Thus any exceptional graph has r actual independent rank classes, with canonical labels and nonnegative minimum deletions d_i totaling s. Put B=q+r+1=2r-s-1 and W=sum_i d_i(r-i). Then

    C-F_r(N)=-s+W+P.

An exception implies W+P<=s-2. In particular there is positive d at the top label B. Write a selected position as (j,d), where j=0 means top label B, j=1 means B-1, etc. Its minimum incidence is D=d(B-j-d). In the following tables we list all multisets of positive weights with W<=s-2 and the necessary lower bound on P from incidence imbalance (one positive part's incidence minus the sum of all others, or absolute difference for two parts). For s=4 we have B>=7; for s=5 in the present upper-bound argument B>=10.

s=4:

| weights (j,d) | W | lower bound on P |
|---|---:|---:|
| (0,4) | 0 | 4(B-4) |
| (0,3),(1,1) | 1 | 2B-7 |
| (0,2),(1,2) | 2 | 2 |
| (0,3),(2,1) | 2 | 2B-6 |

s=5:

| weights (j,d) | W | lower bound on P |
|---|---:|---:|
| (0,5) | 0 | 5(B-5) |
| (0,4),(1,1) | 1 | 3B-14 |
| (0,3),(1,2) | 2 | B-3 |
| (0,4),(2,1) | 2 | 3B-13 |
| (0,2),(1,3) | 3 | B-8 |
| (0,3),(1,1),(2,1) | 3 | B-4 |
| (0,4),(3,1) | 3 | 3B-12 |

Every row gives W+P>s-2 in its indicated B domain. Exhaustiveness follows by listing partitions of the weighted sum W=0,1,2 (or 3); all other weights are at j=0. Thus the boundary orders are not exceptional, except the reserved r=7,s=5 case.

## 5. Explicit witnesses for all remaining orders

Assume 0<=q<=r-6, q+2<=t<=r-2, write s=r-t>=2, and use the consecutive labels b_i=q+1+i at sum N+s. Let B=b_r=q+r+1. Choose d_i>=0 summing to s, take actual sizes a_i=b_i-d_i>=1, and begin with the complete r-partite graph on these sizes. Delete cross edges so that every vertex in part i has deletion degree d_i, with at most the expressly specified extra incidences P. Then actual deficiency is b_i (or b_i+1 for the one partial final part below), and

    C-F_r(N)=s(q-t+1)+W+P,  W=sum_i d_i(r-i).                 (4)

This follows from (1) at d=s and t+s=r, and replacing the reward sB by sum d_i b_i. In each witness the degree-deficiency sets of different parts are disjoint ordered intervals; hence a weakly monotone path cannot revisit a part (no edges within parts), and mp<=r.

**Balanced bipartite deletion lemma.** For positive part sizes X,Y and integer 0<=e<=XY, an e-edge bipartite graph exists with degree spread at most one on each side. Among all e-edge graphs minimize the sum of squared degrees: if two vertices on one side differ by at least 2, move an edge from the higher to the lower to a neighbor not shared, preserving the other side's degrees and decreasing the objective. Thus if e<=X u and e<=Y v, integer target degrees u,v, all actual degrees on the respective sides are <=u,v. Given a third part of C0 leaves, each intended degree 1, take

    e=(Xu+Yv-C0)/2

when C0 has the parity of Xu+Yv, |Xu-Yv|<=C0<=Xu+Yv, and u<=Y, v<=X. The balanced graph has e<=min(Xu,Yv)<=XY; attach each leaf by one edge to fill the remaining degree deficits, whose sum is C0. This realizes the desired simple deletion graph.

### Odd s=2m+1 >=3

At the top two labels choose d=m,m, actual sizes X=B-m and Y=B-1-m. Choose a third part at offset j=2 or 3 (label B-j) with d=1 and size C0=B-j-1, choosing j so C0 has parity m. Other parts have d=0. Here B>=2m+4 follows from t>=q+2 and s=r-t. In particular X,Y positive, m<=Y, C0>=m, and C0<=m(X+Y). The incidence difference is m. The deletion lemma applies with u=v=m, giving all vertices exactly their required degrees and P=0. Weight W=m+j<=m+3. If t>=q+3, (4) <= -2s+m+3<=-2. If t=q+2 and s>=7 (m>=3), it is <=-s+m+3<=-1, hence <=-2 by parity. This covers all permitted odd s (apart from the special s=5 first-residue witness below). Indeed s=3 at t=q+2 is outside q<=r-6.

### Even s=2m >=6

At the top two labels choose d=m,m-1, actual sizes both X=Y=B-m. Choose a third part at offset j=2 if m odd, j=3 if m even, d=1, size C0=B-j-1. Here B>=2m+3, so m<=X and C0-X=m-j-1>=0 is even. The high-part incidence difference is X, and C0<=(2m-1)X. The deletion lemma applies with u=m, v=m-1. P=0, W=m-1+j<=m+2. At t>=q+2, (4) <= -2m+m+2<=-1, hence <=-2 by parity. This covers all permitted even s>=6.

### s=4 and t>=q+3

Choose d=1 at the four highest labels. Their sizes B-1,B-2,B-3,B-4 are positive; the largest plus smallest equals the middle pair's sum. Delete a perfect matching between the union of the first pair and the union of the second, so no deletion is within a part. P=0, W=6, and (4)<=-8+6=-2.

### s=2 (necessarily t=r-2>=q+4)

Choose d=1 at offsets j=1,2, actual sizes B-2,B-3. Match all vertices of the smaller to distinct vertices of the larger, and delete one edge from its single unmatched vertex to a vertex of the final (largest label B) part. Thus the final part has minimum deficiency B and one vertex of deficiency B+1, while all other parts are constant with distinct labels. P=1, W=3. Formula (4)<=-6+3+1=-2. This also realizes the largest order in the theorem.

### Exceptional first residue r=7, N=30

Here q=0,t=2,s=5,B=8. Use labels 2,3,4,5,6,7,8; take d=3 at label 7 and d=2 at label 8. Sizes are 2,3,4,5,6,4,6. Between the two final parts of sizes 4 and 6 delete the vertex-edge incidence graph of K4: each of the four vertices has deletion degree 3, each of the six edge-vertices deletion degree 2. P=0 and W=3. Formula (4)=-5+3=-2. All parts have constant distinct degrees, hence mp<=7. This is precisely the isolated restored first-residue exception.

## 6. Conclusion and scope

For r<=5 the pinned small-rank proof gives equality at all admissible orders. For r>=6, Section 3 excludes q>=r-5, Sections 1--2 exclude t<=q+1 and t=r-1 in the remaining region, and Section 4 excludes the indicated first-residue boundary orders. Section 5 explicitly constructs counterexamples for every other order. This establishes both directions of the full exceptional-order classification, not just an asymptotic or restricted-deletion bound.

Summing the initial block lengths r-q-3 for q=0,...,r-6 gives r(r-5)/2; remove the first residue of the last one or two blocks, restore the r=7 special case. Independent review is requested of the splitting argument, the exact scalar descent and weighted boundary rigidity, and the general deletion realizations. No claim is made that the graph proof is fully Lean-formalized or that scoped external priority has been established.
