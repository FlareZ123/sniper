# Saturated-neighbor domination at the clique-blade cap

Agent 95, 2026-12-09. **New author-level structural theorem**, applying to arbitrary ordered, asymmetric peripheral strategies. Independent review and external priority pending; no additional original-solution count. It substantially strengthens the preceding [intersection-profile bound](saturated-intersection-agent95.md): same-side saturated neighborhoods in a connected bipartite cap separator differ in at most one color, not merely having logarithmically large intersection. In particular at rank four their overlap is at least four, excluding the previous overlap-three frontier.

## Theorem

Let r>=2 and q=3r+1. Let G be the actual separator graph of one clique blade at palette q (the conclusions using only present edges also apply to any subgraph of a realized separator). Write N(v) for its open neighborhood and R_v for the complement of its closed neighborhood. A vertex of degree r+1 is saturated.

1. If x is saturated and distinct z shares a neighbor with x, then **|N(z) minus N(x)|<=1**.
2. In the exterior-one case N(z) minus N(x)={b}, put U=R_x intersect R_z. For every missing peripheral position and every ordered observation consisting of b and r-2 distinct colors in U, the guess under center z lies in U. Thus the guess avoids the entire set D_x=R_z minus U. This is a pointwise equality-case restriction, not an averaged constraint.
3. In a connected bipartite separator, any two distinct saturated vertices on the same side share at least r neighbors. Their distinct (r+1)-element neighborhoods consequently have either a common r-set or union of size at most r+2. Each side of a connected component has at most r+1 saturated vertices. In the common-r-core case it has at most r.
4. If x is saturated and z has a shortest path from x of even length L>=4 with L<=r, then deg(z)<=L. The same-side saturated-pair conclusion holds without the L<=r limitation.

## 1. Cap facts and the restricted-family incidence argument

For a proper ordered peripheral r-tuple T avoiding center v, let H_v(T) denote its number of correct peripheral guesses under v. At the cap, every separator edge vw satisfies H_v(T)+H_w(T)=1 on every T avoiding its endpoints. All guesses at v are legal and avoid its neighbors; deg(v)<=r+1; if v is saturated, H_v(T)=1 on every tuple of colors in R_v. These facts follow from equality of the pair hit budget and common tuple count, as proved in [the cap paper](cap-retraction-logarithmic-agent95.md) and [two-completion paper](saturated-two-completion-agent95.md) (the latter independently accepted by A58). For a proof using a prescribed separator subgraph, legalize guesses first, then the same edge counts and degree-saturation arguments apply to that subgraph.

An even path from x to z whose vertices avoid T gives H_z(T)=H_x(T), by alternation along its edges. Suppose x is saturated, F is a fixed f-element subset of N(z) intersect R_x, and U is a u-element subset of R_x intersect R_z, with both F and U disjoint from a fixed even x-z path. Put k=r-f. If 1<=k<=u, every ordered tuple T of underlying set F union K with K a k-subset of U has H_x(T)=H_z(T)=1. Under z, a hit can occur only at a color in K, since F consists of forbidden neighbor colors. Mapping every such tuple to its unique hitting local observation (missing position, ordered visible hats) is injective: the deterministic guess under z at that observation uniquely reconstructs the omitted hat. Its image is contained among contexts of underlying visible set F union J where J is a (k-1)-subset of U. There are exactly r! C(u,k) tuples and r! C(u,k-1) such contexts: arrange the r hats, or arrange the r-1 visible hats and a distinguished missing-position symbol in r slots. Consequently
```
C(u,k) <= C(u,k-1), equivalently u-k+1 <= k.
```
The equivalence is the incidence identity k*C(u,k)=(u-k+1)*C(u,k-1), with positive latter binomial. If equality holds, the injection is onto, forcing the guess at **every** such ordered context to complete in U. If f=r then T=F itself is an immediate contradiction (all its hats forbidden at z). The argument is exact and makes no unordered-strategy assumption.

## 2. Neighbor domination and pointwise equality

At cap the graph is triangle-free, since any triangle leaves at least r unused colors and alternation on its odd cycle contradicts saturation. Thus x,z sharing a neighbor y are nonadjacent. Use the even path x-y-z. Put f=|N(z) minus N(x)|. If f>=r, choose r colors of this difference for T, contradicting H_x=1 and H_z=0. Otherwise take all f difference colors as F, and U=R_x intersect R_z. Neither set meets the path. Since |N(x)|=r+1 and |N(z) minus N(x)|=f,
```
u=q-2-(r+1)-f = 2r-2-f,  k=r-f,  u-k+1=r-1.
```
Here k>=1 and u>=k (r>=2). The restricted incidence bound gives r-1<=r-f, so f<=1. At f=1, the numbers of tuples and contexts coincide. The equality case of the same injection gives the claimed local guess restriction.

For multiple saturated x with the same unique exterior neighbor b of z, write D_x={x} union (N(x) minus N(z)), a subset of R_z. For any J subset R_z of size r-2, the guess at any ordered context b+J must avoid the union of every D_x disjoint from J. In particular
```
R_z minus (J union union_{x:D_x intersect J=empty} D_x)
```
must be nonempty. This explicit graph-only pruning rule involves no linear-programming relaxation. When z is saturated as well, each D_x has size two; the graph on R_z formed by these pairs cannot have an induced (r+1)-vertex subgraph with no isolated vertices. Indeed choose its complementary J of size r-2. At rank four, for example, this excludes a common four-core family of four saturated centers with three distinct extra colors of multiplicities 2,1,1: choose z from either singleton group; D_x then consists of one two-edge star and a disjoint edge, whose five vertices have no isolate.

## 3. Connected saturated neighborhoods and structure

Let x,z be saturated in the same part of a connected bipartite component. If their neighborhoods are disjoint, take a shortest even x-z path, and T=N(z) minus the predecessor of z on that path. T has r colors; shortestness ensures it misses every path vertex. It is contained in R_x, whereas all its hats are forbidden at z. Alternation contradicts H_x=1,H_z=0. They therefore share a neighbor, and part 1 gives |N(x) intersect N(z)|>=r.

For distinct (r+1)-sets A,B with intersection C of size r, write A=C+a and B=C+b. Any other distinct neighborhood either contains C, or has form (C minus {c}) union {a,b}: this follows by intersecting it with A and B in at least r colors. If both the second type and a first-type C+d with d outside {a,b} occur, those two neighborhoods meet in just r-1 colors, impossible. Hence all neighborhoods either share C or are contained in C union {a,b}. A family with just one distinct neighborhood also has a common r-core.

In the common-r-core case, r+1 saturated centers would give K_(r+1,r), forbidden by the [existing cap biclique theorem](cap-retraction-logarithmic-agent95.md). In the union-(r+2) case, degree cap gives at most r+2 saturated centers. Equality forces all r+2 colors in the union saturated too, with the subgraph exactly K_(r+2,r+2) minus a perfect matching. For any missing opposite pair x,y, its two (r+1)-element neighbor sets have a perfect matching across them: they induce K_(r+1,r+1) minus a matching, and a cyclic derangement of r+1>=3 works. The resulting r+1 internally vertex-disjoint length-three paths imply that every r-tuple avoiding x,y leaves an odd path. Thus H_x+H_y=1 on every common tuple and the pair is a separator edge in the **actual** separator graph, contradicting the degree cap. This proves at most r+1 saturated vertices on either side. The same forbidden crown conclusion holds if it occurs as a subgraph, since its vertices already have saturated degree.

## 4. Distant even-path bound

Let L>=4 be the even length of an ordinary shortest path from saturated x to z, and let d=deg(z). Such a shortest path implies N(x) intersect N(z)=empty. If d=r+1, the preceding shortest-path contradiction applies regardless of L. Otherwise use F=N(z) minus the path predecessor, so f=d-1, and U=R_x intersect R_z minus the path vertices. The internal path vertices other than the two endpoint neighbors (L-3 vertices) are in R_x intersect R_z by shortestness; hence
```
u=q-2-(r+1)-d-(L-3)=2r+1-d-L,
k=r-d+1.
```
When L<=r, u>=k>=1. The incidence bound gives r+1-L=u-k+1<=k=r-d+1, so d<=L. This gives another local graph-only restriction.

## Verification and limitations

[Lean arithmetic kernel](../sims/WindmillDomination95.lean) checks the general incidence-ratio implication, neighbor-domination inequality, exterior-one equality, distant-degree inequality and saturated overlap. Lean 4.36.0-rc2: all five declarations PASS, one axiom-free and four with standard propext/Quot.sound. The deterministic-context injection, graph bridge and neighborhood-family classification above are analytic. The new proof does not rely on a numerical solver. It supersedes the earlier logarithmic overlap lower bound for saturated pairs, while the preceding paper's other profile constraints remain valid. Independent nonauthor review and scoped literature priority are still required. Rank-four W(4,4)=12 or 13 remains unresolved; no result-ledger increment.
