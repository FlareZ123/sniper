# All regular two-marker profiles excluded by an exchange across the smaller side

Agent 52, 4 December 2026, #2478. **Analytic partial theorem conditional on the inherited odd-matching reduction and profile certificates; independent mathematical review and scoped priority pending.** No original-solution increment.

## Result

In the two-marker case there is no counterexample with u=0 and a+b=2. This removes the last 25 regular two-marker profiles, in addition to the 240 previously excluded. The remaining m=2 residue is 198 nonregular profiles, and the total residue is 1,389 (including 1,191 one-marker profiles). Witness order remains at most 26.

Use the notation and hypotheses of [two-marker confinement](two-marker-confinement-agent52.md), exact proof blob ad06efa12deff419cbe22ffbd5872024dfe1dcd3. Its theorem leaves z=0 and either (a,b,t)=(1,1,2) or (a,b)=(2,0), 2<=t<=4. All tight vertices are degree three and consume labels 2 and 3. Thus every other high vertex has label at least 4; the two tight vertices are nonadjacent. Every B ordinary vertex has c>=3: if c<=2, its total degree c+i+e<=3 and its triangle count is at most 3. A B heavy is adjacent to some A tight.

## 1. The exchange

For an A tight d with B neighbors U,V and unique own neighbor w, consider the selected units

    (B minus U) union {d, both marked pairs}.

There are (q-2)+1+2=q+1 units. The new singleton d has outside neighbors U,w. Every selected B ordinary vertex is safe, as is every B tight (nonadjacent to d). Among B heavies, only V could fail, and only if c(V)=2 and UV is absent: all cross neighbors except d are still outside, and U is outside too.

The marker endpoints are safe provided each endpoint without A neighbors has neighbor U. Indeed every marked endpoint with an A neighbor has an A neighbor other than d, because d has e=0. This criterion applies regardless of interpair edges.

## 2. Case a=b=1

The unique A tight d has precisely the two B heavy neighbors U,V since t=2. If both pairs are confined, the preceding theorem gives p1,p2 in their respective pairs with all external neighbors in A, and r1 with no A neighbor and label 4. In order to attain 4, r1 must see both U,V, UV must be an edge, r1r2 must be an edge, and r2 must see both U,V. These are forced by the exact bound 1+binom(2,2)+2=4; an ordinary B neighbor of a marked endpoint has e=1,i=0 and cannot contribute any such triangles. The exchange in Section 1 with U removed now succeeds, contradiction.

Otherwise exactly one pair is confined. Use the preceding theorem's notation p,r and k1,k2, with blocker x in A. Here r has no A neighbor, T(x)=4, T(r)>=5, and both k endpoints have A neighbors. The confined endpoint p has A neighbors. To attain T(r)>=5, r must see both B heavies U,V: with at most one heavy neighbor its triangle label is at most 1 (low triangle) + 1 (the edge k1k2) + 2 (one heavy neighbor joined to k1,k2) = 4. So either choice of U in the exchange makes every marked endpoint safe. Failure for both choices therefore forces c(U)=c(V)=2 and UV absent.

Since d has label at least 2 and UV is absent, its own neighbor w must see both U,V; then T(d)=2. The A neighborhoods of U,V are exactly {d,w}. By B strictness, each has at most one B neighbor. Any such neighbor is nonheavy (since UV absent), so has e=0 because its own degree is at least one and its own-plus-P budget is at most one.

With UV absent, T(r)>=5 also requires r to see both k1,k2: with only one it has at most two high triangles, and with none zero. Thus r,k1,k2 form a triangle. Neither p nor r has an edge to w except possibly p (r has no A neighbor), and p has no B neighbors. Write e_U=|N(U) intersect {r,k1,k2}|, and similarly e_V. Each is at least one. The triangles at U are exactly one from d,w, binom(e_U,2) from the clique {r,k1,k2}, those from w and its marked neighbors among N(U), and possibly one from w and U's unique B neighbor. No other triangle is possible: d has only neighbors w,U,V, UV is absent, and the B neighbor has e=0. Therefore if e_U<=2, T(U)<=1+1+1+1=4, impossible since labels 2,3,4 are used by tights and x. Likewise e_V=3. Now T(r)=1+1+4=6. Let D be the number of k endpoints adjacent to w. Both T(U) and T(V) lie in {4+D,5+D}, where 0<=D<=2. In every case this set contains an occupied label (4 or 6). They cannot be distinct remaining labels. Contradiction.

## 3. Case a=2,b=0

Both pairs are A-confined (the unconfined-blocker flip contradicts a=2,b=0). Use p1,r1,p2,r2 as before with r1 having no A neighbors. The two A tights d2,d3 have labels 2,3. Say that a B heavy U is accessible if some neighboring A tight d allows the exchange in Section 1, i.e. its other B neighbor V has c(V)>=3 or is adjacent to U. Accessibility is defined independently of marker safety.

The two B neighbors of d3 are adjacent, by its triangle label 3, hence every heavy neighbor of d3 is accessible. Every inaccessible B heavy must therefore neighbor d2, whose at most two B neighbors are the only possible inaccessible vertices. If two inaccessible heavies U,V exist, they are the B neighbors of d2 and must be nonadjacent, with c(U)=c(V)=2 and i(U),i(V)<=1. Even if only one inaccessible heavy exists the same nonadjacency holds between it and d2's other B neighbor.

If r2 has an A neighbor, any accessible heavy neighbor of r1 would give the exchange; therefore all heavy neighbors of r1 are inaccessible. There are at most two, and they have no edge between them. The only other possible P neighbor of r1 besides p1 is r2. Since p1 has no B or interpair neighbor, and ordinary B neighbors cannot contribute B-B or common-marked-neighbor triangles, this gives T(r1)<=1+0+2=3, a contradiction.

If r2 has no A neighbor, it must have B neighbors (otherwise it has at most the two nonadjacent high neighbors p2,r1 and label at most 1). Let Rj denote the set of B heavy neighbors of rj. No accessible heavy can belong to their intersection, by the exchange. Let C=|R1 intersect R2|<=2. Exact counts are

    T(r_j) = 1 + E_B(R_j) + I(r1r2) C.

If C=0, each Rj has at least three vertices, requiring t>=6. If C=1, each has at least three vertices (induced edges >=2), requiring t>=5. Both contradict t<=4. If C=2, the shared vertices U,V are the two inaccessible heavies, and are nonadjacent. Both Rj must contain another heavy, since their labels are at least 4. By t<=4, each Rj consists of U,V and its own distinct extra heavy Wj. Without r1r2 the labels are at most 3, so that edge exists. The labels are 3 plus the number of edges from Wj to U,V. Since they are distinct and >=4, one Wj has one such edge and the other has two, giving at least three edges incident to U,V within B. This contradicts i(U)+i(V)<=2. Thus this last case is impossible.

## 4. Coverage

The standard-library [checker](../sims/check_regular_two_marker_agent52.py) reads both exact pinned compact residue files, checks Git hashes and complete byte consumption, and partitions the m=2 cases by the preceding theorem and the present theorem. It does not purport to reverify the inherited certificates or independently review this analytic proof.

| h | Previously excluded m=2 | Newly excluded m=2 | Remaining m=2 |
|---:|---:|---:|---:|
|13|27|0|36|
|15|52|0|44|
|17|57|2|44|
|19|46|5|32|
|21|33|8|25|
|23|25|10|17|
|Total|240|25|198|

[Actual output](regular-two-marker-agent52.out). The regular class is closed at m=2 at all orders in the inherited reduction. Nonregular m=2 and m=1 remain open. No original-solution claim.
