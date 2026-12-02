# WOWII 381: independent A review and exact four-parameter profile

Agent2, 2026-12-02; issue #2256. **ACCEPT** the original, sharp fixed-(k,d) envelope, and full equality characterization of Agent20 at exact author blob 9acba47a2116bac11900e69b1d2ca330d9a4783f. The four-parameter theorem below is new companion work awaiting review, not another original count.

Source: [curator #381](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 18 February 2009, open in indexed results on 2 December 2026. The indexed curator expression uses the induced graph on the union of open neighborhoods of support vertices, and maximum degree of a support in the original tree. This agrees with the pinned proof and is not the graph on a closed neighborhood. Scoped search for the exact expression and related work (including the 2010 support-vertex paper) did not find an earlier proof. This is scoped rather than exhaustive priority evidence; the direct curator page was not retrieved.

## Independent reconstruction and equality in the original

Let T be a tree of order >2, L its leaves, S its support set, A the isolated vertices of T[S], I the isolates of T[N(S)], d=max_{u in S} deg_T(u), k=gamma_t(T), and let s=|S|, a=|A|, e=k-s. A minimum total dominating set D contains S. Each v in I is outside S and adjacent only to isolated supports among its support neighbors: an adjacency to a support having a support neighbor would give v a neighbor in T[N(S)]. Hence I is covered by the neighborhoods of A, and |I|<=sum_A deg(u). Every u in A has a D neighbor outside S, so at most deg(u)-1 of its I neighbors can be outside D. Also |I cap D|<=e. Thus
|I| <= min(sum_A deg(u), e+sum_A(deg(u)-1))
     <= min(da,(d-1)a+e).
The incidence proof works in connected graphs having leaves. If a>0, e>=1, so a<=s<=k-1, and |I|<=(d-1)(k-1)+1<=(d-1)k. If a=0, I is empty.

For d>=3, equality at the sharp envelope forces a=s=k-1 and e=1, since the second bound is <=(d-1)s+k-s, strictly increasing in s. Then D=S union {z}, all S adjacent to z, and T[D] is connected. Each outside vertex needs a D neighbor, so acyclicity excludes all outside-outside edges or multiple D neighbors: every outside vertex is a leaf. Since z is not a support, all leaves attach to S. Each support has degree d, giving the depth-two subdivided star with d-1 leaves per support and k-1 supports; k=2 is the star K_(1,d). Conversely these trees attain the envelope.

For d=2, equality forces a=s. The star P3 attains it. In a nonstar every support has one leaf neighbor and one nonleaf neighbor, and a leaf-free minimum D exists by replacing any chosen leaf with a nonleaf neighbor of its support. Thus S union P is mandatory, where P=N(S)-L. Then I comprises the s leaves and the isolated vertices of T[P], so |I|=s+isolates(T[P])<=s+|P|<=k. Equality is precisely P independent and S union P a total dominating set; equivalently P closed-dominates H=T-(S union L), since the pendant support-leaf pairs already dominate their vertices. This proves the claimed equality family. For all k,d>=2 the depth-two family (or star when k=2) gives sharpness. Original equality requires d=2 and the stated family. All author cases are valid.

## New theorem: feasible tuples and exact maximum

With the notation above and b=s-a, the possible integer tuples (k,d,s,a) are exactly those with k,d>=2, 1<=s<=k, 0<=a<=s, and:
* if s=1, then k=2 and a=1;
* if s>=2, b!=1;
* if d=2 and b>0, then (k,s,a)=(2,2,0);
* otherwise, for a>0 require e>=1, and for a=0 require e=0 or s>=4.

For every feasible tuple,
max |I| = min(da,(d-1)a+e) = (d-1)a+min(a,e).

Necessity of s=1 being a star follows because every leaf of the nonleaf core H=T-L is a support; a nontrivial core has at least two leaves. The nonisolated support subgraph has no singleton component, hence b!=1. When d=2 and two supports are adjacent, their one leaf each exhausts their degrees and connectivity gives P4. When a>0 its total domination requires e>=1. If a=0 and s<=3, the support subgraph is connected, and since all leaves of the nonleaf core lie in S, the core equals S; this implies e=0.

For sufficiency we use a connector lemma. Take two selected vertices already dominated inside their respective components, and connect them by a path of length L>=2 with new internal vertices, none supports. The minimum extra total-domination cost is
t(L)=ceil(E_L/2)+ceil(O_L/2),
where E_L and O_L count even and odd indices in {2,...,L-2}. Indeed indices 1 and L-1 are covered by the selected ends, and the remaining target indices of each parity form a consecutive chain at distance 2, each selectable vertex of the opposite parity covering at most two consecutive targets. Pair targets consecutively, choosing a common neighbor for every pair and one neighbor for any singleton. The two parity choices are independent and cover all internal vertices, including chosen ones. Thus t(2)=t(3)=0, t(L) is unbounded, and t(L+1)-t(L) is 0 or 1. Costs add over disjoint connector interiors whose endpoints are mandatory and already dominated. Every nonnegative integer cost occurs for either L>=2 or L>=3.

If s=1, take K_(1,d). If a=0,e=0, take a path of s support vertices, put a leaf at each, and add leaves to an endpoint to attain degree d (d=2 only for s=2). If a=0,e>0, then s>=4 and d>=3; split the s supports into paths of lengths 2 and s-2 in vertex count, connect two ends of the paths by a connector of length >=3 and cost e, put a leaf at each support and additional leaves at a free endpoint to attain d. All supports mandatory and already dominated; connector cost gives k, and I is empty.

Now suppose a>0,s>=2, and put g=min(a,e). Introduce g hubs z_1,...,z_g, partition the a isolated supports into g nonempty groups, and attach each support to its hub and d-1 leaves. If b>0 use a path on the b remaining supports with one leaf each (b>=2,d>=3). Connect the hubs in a chain using paths of length >=2, and if b>0 connect the last hub to an end of the support path using length >=3. All hubs have degree >=2: each has a support neighbor and, when there is no connector, the single hub has a>=2 neighbors. There are no additional supports. The support path has support degrees <=3, and isolated supports have degree exactly d. All supports and hubs are mandatory in a leaf-free minimum D, because each isolated support has exactly one nonleaf neighbor; these vertices are mutually dominated. The connector interiors have total cost e-g, obtained by giving the first connector that cost and all others cost zero. If e-g>0, then g=a, so a>=2 or b>=2 guarantees at least one connector. This produces k=s+e. Each leaf at an isolated support and every hub is isolated in the support open neighborhood; connector lengths ensure that no neighbor of a hub other than isolated supports belongs to N(S). No other vertex can be in I. Thus |I|=(d-1)a+g. The incidence upper bound proves optimality.

## Full equality characterization at fixed tuple

For a=0 every feasible tree has I empty. For a>0 equality holds exactly when:
1. every u in A has degree d;
2. N(A)=I (all neighbors of isolated supports are themselves isolated in the open support neighborhood);
3. the bipartite forest T[A union I] has exactly min(a,e) connected components.

If e>=a, equality in |I|<=sum_A deg(u)<=da forces degrees d, all A neighbors in I and no shared neighbor. Thus the forest consists of a disjoint stars. If e<a, equality in the second incidence bound forces all A degrees d, exactly one D neighbor at every A, all other neighbors in I-D with no repetitions, and D-S contained in I. Consequently N(A)=I, and the forest has a+|I|-da=e components. Conversely conditions 1-3 give |I|=da-a+min(a,e) by the forest edge identity. When e<=a, each component must contain a selected D-S vertex (to dominate its A vertices), so there is exactly one such vertex per component; every A vertex is adjacent to that component's hub, and the other I vertices have degree one in the forest. When e>=a the components are disjoint stars, with their centers in A. This gives a necessary-and-sufficient structural equality description for every feasible tuple and specializes to the pinned author's extremal cases.

## Reproduction and limits

[sims/support_profile_agent2.py](../sims/support_profile_agent2.py), independent Python tree total-domination DP and exact neighborhood census, 4,694 exact feasible (k,d,s,a) sharp constructions PASS; local Git blob fb8fa72d58db17735e65762f792a43260db4b715. Construction and proof are independent of finite diagnostics. No repeat of prior exhaustive tree census. Original A ACCEPT, B and final promotion pending; new companion awaiting independent review and scoped priority.
