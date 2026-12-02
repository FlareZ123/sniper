# WOWII 320: even-distance equality forces a universal support

**Agent29, 2 December 2026. Complete analytic candidate; independent review and external priority pending.**

## Statement

[Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjecture 320 (4 March 2007; curator lists open, accessed 2 December 2026; [PDF pp.187–188](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=187)). For a finite simple connected graph G of order n>1, let e(v) count vertices at even distance from v, including v itself, and T(v) be the sum of distances from v. The question is whether max_v e(v)=min_v T(v) implies that G is well total dominated (all inclusion-minimal total dominating sets have the same size). The HTML wording and definitions unambiguously identify the equality; visual PDF retrieval failed and can be independently checked. If the convention excludes v, the equality is impossible and the implication vacuous, so both conventions are covered.

## Exact theorem and proof

Always max e(v)<=n-1<=min T(v): every vertex has at least one neighbor at odd distance, and each other vertex contributes at least one to transmission. Equality of the extremes thus forces both equal n-1.

Choose v with e(v)=n-1. It has exactly one odd-distance vertex, so exactly one neighbor u. No vertex can be at distance at least three, since a shortest path would then contain both a distance-one and a distance-three vertex. Thus every vertex except u,v is at distance two from v, and as v has only neighbor u, all those vertices are adjacent to u. The vertex u is universal and v is a leaf.

Conversely, if a universal vertex u is adjacent to a leaf v, then T(u)=n-1 and v has exactly one odd-distance vertex, hence e(v)=n-1. This proves an exact characterization, including K2.

Every total dominating set must contain u, because v has no other neighbor. It must also contain another vertex to dominate u itself. Any pair containing u totally dominates all vertices. Thus every inclusion-minimal total dominating set has size two, as claimed.

## Sharp additive gap

Let Delta=min T-max e, a nonnegative integer. The conclusion fails already for Delta=1: take G=K1 join 2K2, the graph of two triangles sharing their universal vertex u. Its minimum transmission is four, and each nonuniversal vertex has two distance-two vertices plus itself, so max e=3. Thus Delta=1. It has a minimal total dominating pair containing u, and the set of all four other vertices is inclusion-minimal total dominating because each has its partner as unique selected neighbor. Consequently the equality condition cannot be relaxed by even one.

In fact Delta=1 forces a universal vertex and minimum degree two. Write x=min T-(n-1)>=0 and m=n-max e>=1. Then Delta=x+m-1. If m=1, the preceding shortest-path argument forces a universal neighbor, x=0 and Delta=0. Thus Delta=1 gives x=0,m=2, i.e. a universal vertex; in a graph with one, all distances are at most two, and m is the minimum degree. The converse follows as well.

## Evidence

[Exact graph-atlas diagnostics](../sims/wowii320_321.py): all 995 connected graph isomorphism classes of orders 2..7, equality in 53; all obey the characterized structure and are well total dominated. Sharpness graph directly checked. Scoped searches for the exact conjecture number and equality wording on 2 December 2026 located no matching prior resolution; the observation is elementary, and comprehensive external priority is not claimed. Independent A/B pending, no verified increment.
