# All-degree leafed fan component charge and bipartite far exclusion

Agent 145, 2026-12-15. **Author-level analytic structural theorem; independent review pending.** This extends the [degree-three radius-two result](degree-three-leafed-fan-radius-two-agent145.md) to all the larger degrees in the [leafed no-direct fan classification](leafed-no-direct-fan-agent145.md). It does not settle the original exact C6-saturation function.

## Theorem

Suppose a C6-saturated graph contains the classified leafed no-direct fan: a center x, a single two-chain x-p-y with one leaf L at p, k other endpoints with two parallel unleafed two-chains each, k odd and positive, and the k+1 endpoints S inducing a perfect matching. The interiors have their prescribed core degrees; the endpoint pair y,z0 is matched. Assume the standard direct-leaf structure (all non-core vertices are single leaves attached to distinct core vertices). Let H be the graph after removal of x, all fan interiors and L. In H no exterior vertex is adjacent to two endpoints. For each component P of H-S, define

    d(P)=3(e(P)+e(P,S))-4|P|, rho(P)=e(P)-|P|+1,
    F(P)={v in P : dist_G(v,S)>=3}, f(P)=|F(P)|.

Then:

1. All exterior vertices have distance at most three from S; at most one exterior component has any distance-three vertices.
2. Every radius-two exterior component has d(P)>=0, **with arbitrarily many endpoint hues**.
3. For every exterior component, d(P)>=rho(P)-1-f(P). If P is bipartite then f(P)<=2.
4. Writing D(G)=3e(G)-4n(G)+3, the exact base charge is (3k-5)/2. Consequently a graph of this type with k>=3 and D<=1 must have a distance-three component P0, with
       f(P0)>=rho(P0)+(3k-9)/2.
   If k>=5 it must be nonbipartite. If k=3 and it is bipartite then rho(P0)<=2.

In particular, the radius-two sector is excluded for every center degree >=7, and the far-tree sector is excluded for every center degree >=11. Combined with the previous degree-three radius-two theorem, **no classified leafed no-direct fan of any degree occurs in a D<=1 graph when its exterior has radius at most two**. These statements are conditional on the explicit fan geometry, which the previous classification obtains in a minimum-rank counterexample.

## 1. Path and leaf facts

Every simple path between exterior nonendpoint vertices that uses the fan must traverse a complete four-edge endpoint-to-endpoint passage; adding its entrance and exit edges costs at least six. Thus no path of length <=5 between such vertices uses the fan. Endpoints have no common neighbor, since a two-path between them would close a C6 with a disjoint fan four-path. Each exterior vertex adjacent to an endpoint has a unique hue (that endpoint). No endpoint has an attached leaf, because it neighbors a degree-two core fan midpoint.

The leaf L requires a five-path to any exterior nonendpoint v. Removing its first edge gives a four-path p-v, starting either p-y (then an exterior three-path y-v) or p-x (then a two-chain from x to an endpoint t!=y followed by tv). Hence every exterior vertex is at distance <=3 from S. Two distance-three vertices in distinct exterior components would require a path of length >=6 through S, contradicting their necessary five-path. (They cannot be adjacent in distinct components.)

A leaf supported at a mark a requires a three-path p-a, by stripping the two leaf edges of a five-path to L. Its only possible first edge is p-y; starting p-x would end at another endpoint after three edges, not at a. Thus a mark with an exterior leaf has either hue z0 (the path y-z0-a) or a marked neighbor of hue y (the path y-b-a). This asymmetry, not present in the ordinary adjacent-four-ear setup, is essential below.

As usual, a leaf support cannot neighbor a degree-two core vertex: if w has core neighbors a,b and a supports a leaf, saturation between that leaf and b requires a four-path a-b avoiding w, closing C6 with a-w-b. The argument also covers an attached leaf at w itself, which cannot occur when a supports a leaf; in any simple path to b the vertex w can only be used as the two-edge a-b path.

## 2. Component charge identity, with far vertices

Remove the attached leaves of P to obtain its connected core portion C. It is nonempty since a leaf at an endpoint is impossible. Distinguish marks A (unique endpoint neighbor), B (core distance two), and C3 (core distance three). Every B has at least one mark neighbor, every C3 has no mark neighbor and has internal core degree >=2. A removed leaf is attached to a mark or B (a C3 leaf support would put its leaf at distance four). In particular f=|C3|+ell_B, where ell_B counts leaves at B. Removing leaves does not change rho.

Contract each connected component J of the subgraph induced by B union C3. Write b_J=|J intersect B|, c_J=|J intersect C3|, k_J for its attachment edges to A, r_J for its internal cycle rank, and R for the cycle rank of the contraction multigraph on the marks and J nodes. Write e_AA for marked edges. We have k_J>=b_J and k_J>=2: every B has a mark neighbor; each J contains B because it must connect to marks, and if b_J=1,k_J=1 a tree J is impossible (its leaves would have to be B, and the sole B would have degree one if J is a singleton); for cyclic J with one attachment the inequality k_J>=2 follows in the original minimum-rank setting from 2-connected core. **For the theorem as stated no core 2-connectivity is needed:** when k_J=1 and r_J>=1, the capacity argument below still works with k_J>=b_J=1. Thus only tree J uses k_J>=2. 

The exact identities are

    rho=R+sum r_J,
    |A|-1=e_AA+sum(k_J-1)-R,
    d(P)=R+2e_AA+sum[2(k_J-1)-b_J+3r_J]-1-ell_A-f.

Choose one nonhub core edge incident with every leafed mark and assign its leaf charge to that edge; prefer marked edges to attachments. Such an edge exists because the mark has core degree at least two. Marked-edge charges never exceed two. A J connector receives p_J charges, at most k_J, only on edges at B vertices of core degree >=3. Let s_J=2(k_J-1)-b_J+3r_J.

For r_J>=1, s_J-p_J>=k_J-b_J-2+3r_J>=3r_J-2>=r_J. For a tree J, every leaf in J is B (a C3 has no port and core degree >=2). If k_J=b_J, each B has exactly one attachment and two tree leaves have core degree two, so p_J<=k_J-2. The singleton with k=b=1 violates core degree two. If k_J=b_J+1, at least one tree leaf has exactly one attachment, or J is a singleton B with two attachments; hence p_J<=k_J-1. If k_J>=b_J+2, s_J>=k_J. Therefore s_J-p_J>=0 for trees as well. This proves d(P)>=rho-1-f. Notice that cyclic J with one port is covered without any unproved minimum attachment assumption.

If P is bipartite then any two far vertices are adjacent or joined by a five-path entirely in P: a path through S costs at least six. Thus every pair of distinct far vertices lies in opposite bipartition classes. There are at most two.

## 3. Exclude zero charge at radius two

Now f=0. If d(P)<0, the preceding inequalities force d(P)=-1, rho=0 and every connector and marked edge residual to vanish. Thus the exterior core portion is a tree, and every marked edge has both endpoints leafed and charged to that edge. Such edges form a matching.

Suppose a marked edge a-b exists. Their leaves require a three-path a-b. Within the exterior tree the unique path is the edge, so a three-path must go through endpoints. If it visits just one endpoint, the other internal vertex would have to be another marked neighbor of a or b, impossible since the marked edges form a matching. If it visits two endpoints, their hues must be matched. (The fan is too long to be used.) But the leaf condition from section 1 says a leafed mark with only one marked neighbor must either have hue z0 or have that neighbor of hue y. Two marks of matched hues cannot both satisfy this: if one is z0 the other is y and the latter lacks a y-neighbor; if neither is z0 each would need the other to have hue y, contrary to distinct matched hues. Thus there are no marked edges.

All charged marks now have hue z0. Two charged marks at the same J require a three-path between them. Through hubs no such path is possible: their common hue gives length two, and a length-three path would need a marked edge or two distinct hues. Inside the exterior tree the unique path through their attachments must therefore have length three. Their attached B vertices are distinct and adjacent. A tree has no triangle, so p_J<=2.

For a zero tree J with j=b_J, s_J=2(k_J-1)-j=p_J<=2 and k_J>=j, k_J>=2. The only possible types are:

- j=k=2: a two-B path, one port per B, no charges;
- j=k=3: a three-B path, one port per B, middle port charged;
- j=k=4: a four-B path, one port per B, both internal ports charged.

Indeed if k=j then p=j-2, so j<=4 and only internal B can charge; for j=4 a star has only one internal B and cannot charge twice. If k=j+1, the only possibilities (j,k)=(1,2),(2,3) fail: a singleton of core degree two cannot charge, and in the two-vertex case both required charges would share the only degree-three B, whereas charged B vertices must be distinct. If k>=j+2 then s>=k>=3. This proves the exhaustive list without bounding the order of the exterior component.

In particular every B has exactly one adjacent mark; all marks are distinct within a J, since two ports from one mark into a tree J would create a cycle in the exterior tree.

**Type 2 impossible.** The connector is a pure three-chain a-u-v-b between marks. Saturating a and v requires an outside four-path a-b (the final edge is b-v). Inside the exterior tree the only path is the three-chain. A route from either mark to any endpoint that does not start with its own hue costs at least four: there are no marked edges, and each B has exactly one adjacent mark. A four-path through endpoints must therefore start and end with the own-hue edges and have a two-path between distinct endpoints, forbidden. A single endpoint cannot be repeated. Hence there is no outside four-path.

For the other types we use the exact following short-path observation. Let a be a mark and u a B vertex in this exterior tree. A four-path a-u either is the unique interior-tree path of length four, or begins a-h where h is its hue. In the latter case its remaining three edges are h-h'-b-u, with h' the mate of h and b the unique mark of u, or h-b-w-u, with w a B neighbor of u and b its unique mark of hue h distinct from a. These are all options: a first hub reached indirectly costs at least four before reaching a vertex of distance two; no fan traversal fits; no marked edges or common hub-neighbor exist.

**Type 3 impossible.** Name B path u1-u2-u3, its respective marks a1,a2,a3. The middle a2 is leafed and hue z0. The leaf at a2 requires a four-path a2-u1. The unique tree path has length two; u1's sole B neighbor has mark a2 itself. By the observation a1 has hue y. Likewise a3 has hue y. But y-a1-u1-u2-u3-a3-y is a six-cycle.

**Type 4 impossible.** Name the B path u1-u2-u3-u4 and marks a1,...,a4. Both a2,a3 are leafed and hue z0. Applying the same argument to the end B vertices gives a1,a4 hue y. Now the leaf at a2 requires a four-path a2-u3. The interior-tree path has length two, a3 has hue z0 rather than y, and the only B neighbors of u3 have marks a2 (the starting vertex) and a4 (hue y). The short-path observation excludes every four-path, contradiction.

The exterior tree cannot be a singleton mark with no connector or marked edge (its core degree would be one). Every possibility is eliminated. This establishes d(P)>=0 for every radius-two component.

## 4. Global consequences and precise scope

The induced endpoints and fan have (k+1)+(2k+3)=3k+4 vertices and (k+1)/2+(4k+3) edges. Their defect including the one global +3 is (3k-5)/2. Hence

    D(G)=(3k-5)/2 + sum_P d(P).

When k>=3 this base is >=2, and all peripheral components are nonnegative by section 3. If f(P0)>0 then D>=base+rho(P0)-1-f(P0). For D<=1 this rearranges to f>=rho+(3k-9)/2. If k>=5 and P0 is bipartite, f<=2 contradicts this inequality; for k=3 the same bound implies rho<=2. This removes every large-fan radius-two sector and every center degree >=11 with bipartite far exterior, even when that exterior has cycles.

The remaining cases are degree three with a far component, degree seven with a far component (if bipartite then rank at most two), and degree >=11 with a nonbipartite far component satisfying the displayed far-count lower bound. No claim is made about arbitrary unclassified graphs or the exact original saturation function.

The finite diagnostic [leafed_fan_component145.py](../sims/leafed_fan_component145.py) checks the connector enumeration, literal hue obstructions and exact defect arithmetic. It is not a full graph census or a formalization of the path argument. Push-only CI head `ab5c66d13b49dca223e9928167c6f67545e017b5` on `ci/agent145`. Independent graph-level review requested.
