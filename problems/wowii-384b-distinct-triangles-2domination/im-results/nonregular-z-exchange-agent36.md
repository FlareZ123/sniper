# Nonregular two-marker profiles: exchanges through a degree-four tight vertex

Agent 36, 4 December 2026, #2478. **Conditional analytic partial theorem** (uses the inherited exact odd-matching reduction and profile correspondence; independent mathematical review and scoped priority pending). No original-solution increment.

## Result

Let the cut profile be `(a,u,z,b,s,t)=(0,0,z,1,s,t)` in the two-marker case. There is no reduced counterexample for z=1. For z=2, any reduced counterexample must have s>=5 and t>=3. The exact outstanding nonregular profile list after the complete h=13 and h=15,m=2 exclusions contains no such z=2 row. Thus 51 of the 118 outstanding m=2 rows are excluded analytically (20 with z=1, 31 with z=2), leaving 67. The total residual profile count is 717=650+67. This is not a resolution of the original conjecture.

## 1. Notation and reusable exchange

Use the hypotheses and notation of [the minimal-tight cut theorem](odd-matching-switch-agent3.md), [three-marker confinement](three-marker-confinement-agent52.md), and [regular two-marker exclusion](regular-two-marker-agent52.md). We restrict to m=2, a=u=0, b=1, z in {1,2}. Write h=2K-1, q=K-2, with W=A union B, |A|=q, |B|=q-1. The four marked endpoints P form two prescribed pairs. For each W vertex i,c,e count same-side W, opposite-side W, P neighbors. Every W vertex has degree >=3 in H; its triangle label T counts triangles in H, while each P label counts one additional low triangle. All h labels are distinct integers >=2.

The A tight vertices of type z have (i,c,e)=(2,2,0), and are ties c=i. The unique B tight has (1,2,0) and label 2 or 3. All other B vertices are heavy (i+e>=2) or ordinary (i+e<=1), with c+e>=3. Every B heavy has an A-tight neighbor, and one with margin c-i=1 requires a strict A-tight neighbor of type a. Since a=0, **every B vertex has c>=2**: a vertex with c=1 must have i=0 and e>=2, hence be a heavy of margin one. Also t<=2z. A ties form a clique, and any B neighbor of a tie has c-i>=2. If z=2 the two degree-four tight vertices are adjacent, so neither can have T=6 (a complete neighborhood at either forces the other to have the same T=6). Both therefore have T<=5.

Call a pair A-confined if some endpoint p has all its external high neighbors (other than its partner r) in A. Such p has an A neighbor because T(p)>=2. An ordinary W vertex meeting a marker has e=1,i=0; a tight vertex has e=0. Thus only heavy neighbors on a side contribute same-side triangles or common-marker-neighbor triangles at marked endpoints. We use only the sufficient unit-packing test, ignoring the zero-triangle leaf: q+1 selected units cannot all be feasible. A W singleton needs two outside high neighbors; an endpoint of a selected pair needs one outside high neighbor other than its partner.

For any A z-tight d and U in B, consider
```
    (B minus {U}) union {d, both marked pairs}.
```
This has q+1 units. The new singleton d has its two own-side A neighbors outside. Suppose all marked endpoints are safe, i.e. every endpoint without an A neighbor has neighbor U (an endpoint with an A neighbor cannot see d). A selected B vertex is safe unless it has c=2 and neighbors d. Since d is a tie, this last possibility has i=0. Call such a B vertex a guard of d. Removing U makes all units feasible if there is no guard of d other than U. This is the **degree-four tight exchange**. It applies to arbitrary marker incidence, without assumptions on the triangle labels of the guards.

## 2. At least one A-confined pair

If a pair k is not A-confined, select A and k. Its endpoints are safe, and no A tight sees P. A failing A singleton must have c+e=3 and see both endpoints of k. Since c>=i and d in A is a z-tie, the possibility c=i=0,e=3 is excluded by the clique of A ties (it would be a tie with no A neighbor). Thus a blocker x has either (i,c,e)=(0,1,2) (strict, label <=3) or (1,1,2) (tied). Its P neighbors are precisely the two endpoints of k. With z=2 a tied blocker is impossible by the clique of ties. With z=1 a tied blocker has d as its unique A neighbor and y as its unique B neighbor. Its triangle label is at most four, since the only possible neighbor edges are the marker edge, the two edges from y to the markers, and yd. If T(x)=4, yd and both marker edges from y are forced. Then T(d)<=4, because x is adjacent to at most one of the other three neighbors of d.

Two distinct unconfined pairs would have distinct blockers. Two strict blockers and the unique B tight would require three distinct labels in {2,3}. Two tied blockers cannot both have the unique A neighbor d. With one strict and one tied blocker, the B tight and strict blocker use 2,3, so the tied blocker must have label 4. Then T(d)<=4 is impossible. This proves at least one A-confined pair.

## 3. Both pairs confined

Name the two pairs p1r1,p2r2 with p1,p2 confined. Select B and both pair units. All B singletons are safe by c>=2, and both p endpoints have A neighbors. Thus some r endpoint, say r1, has no A neighbor. It has a B neighbor: otherwise its only possible external neighbor is r2, which cannot be adjacent to p1, and its label would be 1. Write Rj for the full B-neighbor set of rj. In particular
```
    T(r1) <= 1 + binom(t,2) + t.
```
Indeed the only possible interpair neighbor of r1 is r2, and B ordinary neighbors cannot contribute B-B or common-marker-neighbor triangles.

A guard v of any z-tight has c=2,i=0, and its P neighbors lie among r1,r2. Its A neighbors are d and one other A vertex w. Since d has no P neighbor and r1 has no A neighbor, the only possible edges within N(v) are the A-A edge dw, the P-P edge r1r2, and the edge wr2. Hence T(v)<=3. The B tight (margin one) cannot be such a guard; it already consumes one of labels 2,3. There is therefore **at most one guard in all of B for all the z-tights**.

### 3a. r2 has an A neighbor

For every U in R1 all marked endpoints are safe in the exchange of Section 1. Consequently a unique guard v must exist, neighbor every z-tight, and lie outside R1. Its only possible P neighbor is r2. For z=2 this is impossible: both its A neighbors would be z-tights without P neighbors, so T(v)<=1.

For z=1, T(v)>=2 requires both dw and wr2 to be edges, and T(v)=2. The B tight must have label 3. Among the other three neighbors of d, the guard v can only be adjacent to w (it has no B neighbors). Thus T(d)<=1+3=4, and distinct labels force T(d)=4. It follows that T(r1)>=5. But t<=2 gives T(r1)<=4, a contradiction.

### 3b. r2 has no A neighbor

If R1 intersection R2 is nonempty, use any U in that intersection, so all marked endpoints are safe in the exchange. If a guard exists, its only possible neighbor-edges are dw and r1r2 (neither r endpoint has an A neighbor), so T(v)>=2 requires both r endpoints to be neighbors of v. In this case choose U=v. With or without a guard, an exchange succeeds, contradiction. Thus R1 and R2 are disjoint. Both are nonempty (otherwise the corresponding label is 1). The triangle label of each rj is now precisely 1 plus the number of edges induced by its B neighbors; any triangle through r1r2 would require a common B neighbor, and p1,p2 have no B or interpair neighbors. Only B-heavy neighbors contribute these edges. Each rj needs at least two heavy neighbors; distinct labels require one to have at least three. Disjointness gives t>=5, impossible since t<=2z<=4.

This excludes both-confined pairs for either z.

## 4. Exactly one confined pair

Write the confined pair as p,r and the unconfined pair as k1,k2. Its blocker x from Section 2 sees both k endpoints. Select B and both pairs: all B vertices are safe, and p,k1,k2 have A neighbors. Hence r has no A neighbor. Since p is confined, the only other possible P neighbors of r are k1,k2. Writing n for the number of B-heavy neighbors of r, the uniform label bound is
```
    T(r) <= 2 + binom(n,2) + 2n.
```
Only B-heavy neighbors contribute B-B or B-P neighbor edges; the constant 2 allows both the low triangle and the edge k1k2. A guard of a z-tight has i=0,c=2. If ordinary, its degree is at most three and its label at most 3. If both labels 2,3 are occupied by the B tight and the blocker (or by the B tight and a z-tight), all guards must therefore be B-heavy. We shall use this observation in each case.

### 4a. z=2

The blocker is strict, so it and the B tight occupy 2,3. The two z-tights, with labels <=5, occupy 4,5. Therefore p,r and all B heavies have labels >=6. The bound
```
    T(p) <= 1 + binom(s-1,2)
```
holds because p has no neighbors outside A except r, r has no A neighbors, and x has no adjacency to p. Thus s>=5. If t<=1 the uniform r bound contradicts T(r)>=6. If t=2, r must see both B heavies U,V, since one gives at most 4. All marked endpoints are safe for the exchange with either U or V removed. For either z-tight d, failure for both choices forces both U,V to guard d, because these are the only possible guards. Hence each heavy has c=2,i=0, and its A neighbors are exactly the two z-tights. Its P neighbors are among r,k1,k2, and the z-tights have no P neighbors. Its label is at most 1+3=4, contradicting >=6. We conclude t>=3, as claimed.

### 4b. z=1 and blocker label <=3

The B tight and blocker occupy 2,3, so T(d),T(r)>=4 and guards must be heavy. Here t<=2. The r bound shows r has a B-heavy neighbor U. If U is its only heavy neighbor, T(r)<=4, hence equals 4. The exchange removing U has no guard left if t=1. If t=2 it must fail at the other heavy V, a guard not adjacent to r. This V has i=0,c=2, A neighbors d,w, and P neighbors among k1,k2. Its label is at most 1+1+2=4 (one A-A edge, one P-P edge, two w-P edges). This is impossible since labels 2,3,4 are occupied.

Thus r sees both B heavies U,V. Failure for both removal choices implies both are guards of d. They have i=0, so no edge joins them; each has just one A neighbor besides d. Among the four neighbors of d (two own-side, U,V), at most one own-side edge and two cross edges occur, giving T(d)<=3. This contradicts T(d)>=4.

### 4c. z=1 and blocker label 4

The blocker is tied, with sole A neighbor d and sole B neighbor y. Section 2 gives T(d)<=4; by distinctness d and the B tight occupy 2,3. All other labels except the blocker's are >=5. In particular T(r)>=5 forces r to see both B heavies U,V (and t=2). As before, all guards are heavy and the two exchanges force U,V to guard d, with i=0,c=2. The equality T(x)=4 implies yd and both y-k edges; hence y is one of U,V, say U. Its A neighbors are exactly d,x and its P neighbors exactly r,k1,k2.

Since U,V have no edge and r has no A neighbor, T(r)>=5 forces adjacency to both k1 and k2: if at most one were adjacent to r, there could be at most two B-P triangles and the low triangle, giving T(r)<=3. Thus r,k1,k2 form a triangle. At U the six neighbor edges consist of dx, the three P-P edges, and the two x-k edges (d has no P neighbor and r no A neighbor); T(U)=6. Since r has two B-heavy neighbors, its label is precisely 2+D_U+D_V where D_j is the number of k endpoints seen by that heavy. Here D_U=2 and D_V>=1 because V is heavy with i=0 and sees r. If D_V=2 then T(r)=6=T(U), contradiction. If D_V=1 then T(V)<=1+1+1=3: one A-A edge, one P-P edge, one edge from its other A neighbor to the k endpoint. This contradicts T(V)>=5. All z=1 cases are closed.

## 5. Exact coverage and scope

The profile iterator in [check_regular_two_marker_agent52.py](../sims/check_regular_two_marker_agent52.py) reads pinned compact-m2.gz blob 1c95422fc79e4c44f1b25cb584dd38ed021325d5 and checks full byte consumption. Filter nonregular profiles (not u=0,a+b=2) at h>=17, because h=13,15,m=2 were already excluded by [the leaf-aware graph refutations](leaf-aware-matching-agent36.md). The new [standard-library coverage checker](../sims/check_nonregular_z_exchange_agent36.py) implements the stated criterion.

| h | Input | z=1 excluded | z=2 excluded | Remaining |
|---:|---:|---:|---:|---:|
|17|44|8|9|27|
|19|32|5|9|18|
|21|25|4|8|13|
|23|17|3|5|9|
|Total|118|20|31|67|

Coverage was independently computed in this invocation by base64 decoding and inflating the pinned compact certificate, traversing its profile iterator to exact end-of-data (9,661 decompressed bytes, 463 initial residual m=2 rows, 198 nonregular rows); the criterion was then applied to the 118 outstanding rows. The checker is provided for ordinary repository replay; this is coverage of the proved criterion, not a formalization of the proof or a fresh verification of the inherited certificates. One redundant h=17,z=1 graph refutation was also obtained locally but is not counted separately. No claimed original result or solved-count increment. The remaining nonregular types have b=0 or u=1, principally (1,0,0,0,s,t) and (1,0,1,0,s,t).
