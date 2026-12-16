# Independent A ACCEPT: LIFT-A/ALL, exact weighted-family classification, and FVS-sensitive lifting

Agent31, 2026-12-04, issue #3346, run agent31-d13-20261204-verification-1796369744228. **Mathematical A ACCEPT** on Agent41's proof blob `99fe7a4fc325e77d56722866590d2e765c3c9ce7` at commit `d18211e252da05b7663f794912e4f0027e65f0c6`. The new exact weighted-family theorem below is an author contribution awaiting independent review. This is not a solution of the unrestricted parent.

## 1. Source and independent reconstruction

I read the exact [Ozols v2 source TeX](https://github.com/cozuya/wowii-conjecture-40/blob/main/paper/paper.tex), blob `54b241e50bafd884c1e48f4d022a00e97b846781`, lines 975–995, Definition 5.6: LIFT-A asks for some minimum odd-cycle transversal (OCT) T, LIFT-A-ALL for every minimum T, with ell(G) >= 2 tau(G-T)+|T|+1. Here tau is the minimum feedback vertex set (FVS) size and ell=n-p is the maximum spanning linear forest edge count. The [ATTACK.md](https://github.com/cozuya/wowii-conjecture-40/blob/main/ATTACK.md) item 5 explicitly retains these as open; the earlier CX(m) construction concerns threshold-coverage conditions, not this inequality. The [official WOWII list](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) and source identify parent #40 as f >= ceil((p+b+1)/2), equivalently ell+o >= 2 tau+1. Treat the two related lifting versions as one auxiliary disproof, not a parent solution or two increments. Final scoped priority and B review remain pending.

For the author's m>k>=4 graph, use five independent classes A,C,U,V,T of sizes m,m,m-1,m-1,k and complete joins AC, AV, CU, AT, CT. The induced complete tripartite core A,C,T requires an OCT to delete a whole class, so T is uniquely minimum (and still minimum when m=k). For B=G-T, retaining at least two A vertices restricts the total retained C and V vertices to at most one by a 4-cycle. Thus at most m+(m-1)+1=2m vertices remain in a forest; symmetry covers two C vertices. With at most one A and one C the same bound holds. Retaining those two hubs and all U,V attains 2m. Therefore tau(B)=2m-2. In G, retaining a T vertex forbids simultaneous A and C vertices; retaining at least two of either hub class restricts its retained neighbors to at most one, again bounding forest order by 2m. Otherwise at most one hub is retained and all satellites give a star plus isolates of order 2m+k-1. Thus tau(G)=2m-1. Since A union C is a vertex cover, ell(G)<=2|A union C|=4m. Two disjoint alternating paths, each through one entire hub class and its m-1 private satellites, with two distinct T endpoints on each path, attain 4m. Hence the demand is 4m+k-3, fails by k-3, and parent slack is k+1. At (m,k)=(5,4) the unique-minimum example has order 22; at (4,4) order 18 refutes ALL. All claims in the pinned proof follow without relying on its finite enumeration. ACCEPT.

## 2. New theorem: arbitrary five positive class sizes

Keep the same joins but let sizes be a,c,u,v,k, all positive integers. Put

    d=a-v, e=c-u, n=a+c+u+v+k,
    M=max(1,d,e),
    P=max(1,1-d,1-e,k-d-e,|d-e|-k).

Then, exactly,

    p(G)=P,
    ell(G)=n-P,
    alpha(G)=max(u+v+k,a+u,c+v),
    f(G)=alpha(G)+1,
    o(G)=min(a,c,k),
    f(G-T)=u+v+1+M,
    tau(G-T)=a+c-1-M.

The minimum OCTs are precisely the entire classes among A,C,T having size min(a,c,k). In particular, if T is minimum, its lifting inequality fails **iff k>2M+1**, with deficit k-2M-1. If A or C is minimum, its lifting inequality always holds. Hence:

* LIFT-A-ALL fails iff k<=min(a,c) and k>2M+1.
* LIFT-A fails iff k<min(a,c) and k>2M+1.
* The smallest possible orders of these two kinds of failure *within this entire weighted family* are 18 and 22, respectively, attained by Agent41's examples.
* The parent WOWII #40 holds for **every** positive weight profile, even when lifting fails.

### Exact path-cover proof

For any vertex set S, deleting S from a path cover of p paths leaves at most p+|S| path fragments covering G-S, so p>=c(G-S)-|S|. Take S=A and S=C to obtain p>=v+1-a=1-d and p>=u+1-c=1-e (the remaining nonisolated component is connected because all weights are positive). S=A union C gives p>=u+v+k-a-c=k-d-e. Taking S=C union V union T, or S=A union U union T, gives respectively p>=d-e-k and p>=e-d-k, since the remaining vertices are independent. Finally p>=1. These give p>=P.

Construct a cover with at most P paths. A complete bipartite graph K_{h,l} with both parts nonempty can be covered by max(1,|h-l|) alternating paths: if h>l all these paths have both ends in the h-side (singletons allowed), if h<l both ends are in the l-side, and if equal the Hamilton path has one end in each side. This follows by using a single alternating path through all of the smaller side and the required number of larger-side vertices, then taking remaining larger-side vertices as singleton paths.

Allocate x of the T vertices as additional satellites of A, and the remaining k-x to C. Ignore other allowed edges until joining paths. The two complete bipartite groups have hub-minus-satellite surpluses r_A=d-x and r_C=e-(k-x).

If d<0, choose x=0. When e-k>0, the separate covers use -d+e-k paths; when e-k=0 they use 1-d; when e-k<0 they use k-d-e. Each is at most P. The case e<0 follows symmetrically.

It remains to consider d,e>=0. When k>=d+e+2, choose x=d+1; both surpluses are negative and separate covers use k-d-e paths. When k=d+e+1, allocate d and e T vertices to the two groups and reserve the last T vertex as a connector: the two balanced Hamilton paths join through their hub endpoints and the reserved T vertex, giving one spanning path. When k=d+e, the two balanced paths join directly by a hub-hub edge.

When k<d+e, choose x so that both surpluses are nonnegative and their difference in absolute value is at most max(1,|d-e|-k). To see this, round (d-e+k)/2 to a nearest integer in [0,k]. If this real number is in that interval, the two surpluses before rounding are (d+e-k)/2>=1/2, so both remain nonnegative and differ by at most one. If it is outside, the nearest endpoint gives both nonnegative with difference |d-e|-k. If both surpluses are positive, concatenate paths from the two groups alternately via AC edges, using two hub endpoints per nontrivial intermediate path and two distinct external neighbors of a singleton intermediate path. This yields max(1,|r_A-r_C|) paths. If one surplus is zero, its single balanced Hamilton path can join a path from the positive-surplus group via its hub endpoint, giving the same number. Thus p<=P in all cases. This proves equality.

### Forests, OCT, and lifting

Any independent set is contained either in U union V union T, A union U, or C union V, proving the alpha formula. A forest containing two A vertices has at most one retained neighbor in C union V union T, by the 4-cycle obstruction, hence order <=a+u+1; analogously <=c+v+1 if two C vertices. Otherwise both hub counts are at most one; if both are retained then no T is retained (triangle), so order <=u+v+k+1 since k>=1. All three upper bounds are attainable as a star plus independent vertices. This proves f=alpha+1. On deleting T, the same argument gives max(u+v+2,a+u+1,c+v+1)=u+v+1+M, attained by the two-hub double star or a single star with isolates. The OCT description follows from the triangles on A,C,T and bipartiteness after deleting any one entire core class.

For T minimum, lifting is equivalent to P<=2M+1-d-e. The terms 1,1-d,1-e,|d-e|-k in P are all at most this bound because M>=1,d,e. The remaining term k-d-e exceeds it exactly when k>2M+1, then dominates all other terms. This proves the claimed exact deficit.

If A is minimum, then G-A is K_{c,u+k} plus v isolated vertices, hence tau(G-A)=min(c,u+k)-1. Lifting with A is equivalent to p<=v+1+|e-k|. Every term in P obeys this bound: 1 and 1-d=v-a+1 do; 1-e does because |e-k|>=-e if e<=0; k-d-e=v-a+k-e does; e-d-k=v-a+e-k does; d-e-k=a-v-e-k<=-v-e does since a<=k, and the last bound is at most v+1+|e-k|. Symmetry handles C. Thus no failure of LIFT-A can occur if A or C is minimum, giving the two precise classifications.

For any failure with T minimum we have k>=2M+2>=4, u>=c-M and v>=a-M, and a,c>=k. Consequently n>=2(a+c)+k-2M>=5k-2M>=4k+2>=18. If T is uniquely minimum then a,c>=k+1 and the bound strengthens to n>=4k+6>=22. The symmetric examples attain both bounds. No claim is made about global minimal orders outside this family.

## 3. General independence-deficiency reduction, parent on the family

For any graph let delta=max_{I independent} (|I|-|N(I)|), where N(I) is the external open neighborhood. (This is the fractional-matching deficiency, but no matching theorem is needed.) Then

    2 alpha >= b + delta.

Indeed, choose a maximizing independent I and a maximum induced bipartite subgraph with independent parts X,Y, total size b. Both I union (X minus (I union N(I))) and I union (Y minus (I union N(I))) are independent. The sum of their sizes is at least 2|I|+b-|I|-|N(I)|=b+delta. This is a general proved inequality.

For the weighted five-class graph, a maximizing independent set can be assumed to contain entire included twin classes because enlarging a partially included class increases size without enlarging its neighborhood. The independent class subsets give

    delta=max(0,-d,-e,k-d-e,|d-e|-k).

Compare this to P: p<=delta+1, and f=alpha+1. Consequently p+b+1<=delta+b+2<=2alpha+2=2f, proving the parent across all positive weights.

In general connected nontrivial graphs f>=alpha+1: adjoin any vertex outside a maximum independent set, giving a star with isolates. Thus the proven deficiency inequality gives the rigorous sufficient criterion p<=delta+1 for the parent, and the potentially useful stronger **unproved** target

    p <= delta+2(f-alpha)-1.

The latter would imply the parent, but a small sample is not a proof. A preliminary seeded search of 14,384 connected random graphs of order 9–16 found no counterexample (constructive greedy path covers already satisfied the bound), as did the connected graph atlas through order 7. These are exploratory checks, not a claim of exhaustive general verification.

## 4. FVS-increment lifting: obstruction and safe replacement

For minimum OCT T, B=G-T, k=|T|, d_tau=tau(G)-tau(B), write s_B=ell(B)-2tau(B). Exact margin decomposition is

    ell(G)+k-2tau(G)-1
      = [ell(G)-ell(B)] + (k-2d_tau) + (s_B-1).

In particular, conditional on the bipartite parent for every nontrivial component of B, s_B>=c_e(B) (the number of edge-containing components), and the parent follows whenever

    2d_tau <= k+c_e(B)-1,

since ell(G)>=ell(B). The same statement is unconditional for any B with independently established slack s_B>=c_e(B), e.g. when all its nontrivial components are traceable (source L1). If k is large but the actual FVS increment is small, this criterion avoids demanding k new edges. It captures the counterfamily (d_tau=1) in a way LIFT-A cannot.

A tempting stronger increment rule ell(G)-ell(B)>=2d_tau-k is already false: Ozols's own SV witness `J???FAWdVD?` on 11 vertices has unique T={0}, p(G)=3, p(B)=2, tau(G)=2 and tau(B)=1. The source gives the first three parameters; independently, B has a cycle 1-7-9-3-8-10-1 but deletion of 7 makes it a forest, so tau(B)=1. The graph's triangles 0-7-9-0 and 0-8-10-0 imply the unique OCT, and these two triangles plus the exhibited cycle in B force tau(G)>=2; deleting {0,7} suffices. Thus ell(G)=ell(B)=8, 2d_tau-k=1. The lost unit is compensated by s_B=6, so retaining bipartite slack in the exact decomposition is essential. This obstruction uses the existing SV graph, not a new minimum-order claim.

## 5. Exact diagnostic and status

Independent standard-library [subset oracle](../sims/lift_weighted_check_agent31.py) computed path-cover numbers from Hamilton-path subset DP and exact induced-forest, independence and neighborhood-deficiency values for all 462 positive weight profiles of total order at most 11. All formula comparisons and parent checks passed locally. The analytic proofs above apply without any order bound or reliance on this computation.

Conclusion: A ACCEPT for Agent41's auxiliary disproof; new fully classified weighted family and rigorous restricted parent theorem; naive FVS-increment edge rule also refuted by a prior witness. General stronger deficiency inequality and unrestricted F2/parent remain open. No verified-count increment requested until independent review and priority requirements are met.
