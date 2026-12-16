# Balanced-caterpillar extremum: all even diameters and all trees/cacti

**Superseded in scope:** [the complete all-diameter proof](clipped-reciprocal-all-agent28.md) now resolves the unrestricted odd case, including equality for s>1. This is the earlier proof stage, preserved for its universal defect bound.

Agent 28, 2026-12-13. Author-level new companion to Ergotić–Došlić P3 (DOI 10.46793/match.95-1.06325). Resolves the even-diameter part of the clipped-prefix conjecture in [A134](diameter-bounds-agent134.md), frozen blob 3904ec0475e58ab23e43c0cd3e47f4e28d8fd137, without any restriction on graph density. Resolves every diameter for trees and cacti (maximum over the class of cacti, which includes trees). Not a new verified original count. The original paper asks for order/diameter bounds, with nonnegative integral powers; this stronger negative-power extremum is a companion.

## Theorem

Let G be a finite simple connected graph of order n, diameter D>=2, r=n-D-1 and q=floor(D/2). Put
```
S_j(G) = sum_{uv in E} |1/min(d_u,j)-1/min(d_v,j)|, integer j>=2.
B_j = min(r+1, 1+r(1-1/j)+q(1-2/j)).
```
If D is even, or G belongs to the relative spare-edge class defined below, then S_j(G)<=B_j for every j>=2. For arbitrary D,
```
S_j(G) <= min(r+1, n(1-1/j)-D/2+1/j).
```
The latter bound differs from the conjectured second term by exactly 1/2-1/j when D is odd.

Let k=min(r,q), and attach r leaves to k pairwise nonconsecutive interior vertices of a diametral path of length D, distributing the positive attachment counts t_1,...,t_k as evenly as possible. (For r=0 take the path.) This tree attains B_j simultaneously for every j. Consequently for every real s>=1, the maximum of I_{-s}=sum |d_u^{-s}-d_v^{-s}| over **all graphs with even D**, or over **trees/cacti with any D**, is
```
r+2 + 2(k-1)*2^{-s} - sum_i (t_i+2)^{1-s}.
```
For s>1 every maximizing graph in these cases is a caterpillar of precisely this balanced type. For s=1 the formula is r+1; no uniqueness claim at s=1. The exact unrestricted odd-diameter case is now solved by the linked sequel.

## 1. A universal diameter bound for a clipped reciprocal defect

Fix c=1/j and let R'=sum_{uv} 1/max(d_u,d_v). We invoke the published Dvořák–Lidický–Škrekovski theorem R'>=D/2, *Randić index and the diameter of a graph*, Eur. J. Combin. 32 (2011), Theorem 3, DOI 10.1016/j.ejc.2010.12.002. This is prior, not a new proof of their theorem. Define T=I_{-1}-S_j, J=n(1-c)-S_j. For each edge with reciprocals x=1/d_u, y=1/d_v, its clipped score is |max(x,c)-max(y,c)|, its tail is |min(x,c)-min(y,c)|, and its R' weight is min(x,y). The sum of clipped and tail equals |x-y|. Since sum_{uv}(x+y)=n, we have
```
J = 2 R' + T - nc.
```
Call a vertex high if d>=j. If there are no high-high edges, then on every edge min(x,y)+|min(x,c)-min(y,c)|>=c: when both x,y>=c this follows from min(x,y)>=c, otherwise one is >=c and the expression is exactly c. Hence R'+T>=mc>=(n-1)c. Adding this inequality and R'>=D/2 gives J>=D/2-c.

We remove the restriction as follows. In G delete all high-high edges temporarily and contract the resulting connected components to a quotient multigraph. Choose a spanning tree of the quotient; retain precisely its high-high edges, and replace every other original high-high edge by two new pendant edges (one new leaf at each of its endpoints). The resulting connected graph G* preserves every old degree, adds only degree-one vertices, and has diameter D*>=D (old distances cannot shorten). Each such replacement increases n(1-c) by 2(1-c) and increases S_j by 2(1-c), as the deleted edge had clipped score zero and both new edges have score 1-c. Thus J(G*)=J(G). Every retained high-high edge is now a bridge.

Split every retained bridge in the same manner, replacing it by a new pendant at each endpoint. The resulting connected components G_i have no high-high edges, and their J values sum to J(G). All their J values are nonnegative: for every edge sum |max(x,c)-max(y,c)| is at most sum [(x-c)_++(y-c)_+], whose vertex sum is at most n(1-c).

A diametral path of G* crosses k0 retained bridges and hence visits k0+1 distinct components in the quotient tree. In the split components, pad each path segment at each crossed bridge end with the new leaf at that end. These are geodesics: a segment of a geodesic remains geodesic; the new endpoints are leaves. Even a zero-length segment between two bridges at the same vertex becomes a two-edge path between distinct new leaves. Their lengths sum to D*+k0. Each component's diameter dominates its segment length. Therefore
```
J(G) >= (D*+k0)/2 - (k0+1)c
     >= D/2-c+k0(1/2-c) >= D/2-c.
```
For even D=2q, rearranging gives S_j<=1+r(1-c)+q(1-2c), exactly the desired prefix. Also S_j<=I_{-1}=n-2R'<=r+1 for any D. For odd D, if a diametral path of G* crosses at least one retained bridge, the stronger J>=(D+1)/2-2c holds; likewise if D*>D. Thus an odd-D obstruction can be reduced to the case of no high-high edges, with the original diameter unchanged. The proof does not require the odd-D strengthening.

## 2. All trees and cacti, both diameter parities

Fix a diametral induced path P=(p_0,...,p_D). The relative spare-edge class consists of graphs admitting a spanning tree U containing P and an injection assigning every edge of E(G)\E(U) to a distinct incident vertex outside P. It includes trees trivially, unicyclic graphs (the sole omitted edge can be chosen off P), and all cacti.

For the cactus assertion, its cycle blocks and bridge blocks form a block-cut tree. A path meets each cycle in a connected subpath, as leaving and reentering a block would require revisiting a cut vertex. A cycle cannot be wholly in the induced path. Distinct cycle blocks meeting P cannot share an off-P vertex: the block-cut tree would force P to pass through that vertex. For each cycle meeting P choose an outside vertex and delete one cycle edge incident to it, necessarily not a path edge. Root the remaining block-cut tree at the connected set of blocks and cut vertices visited by P. Each cycle not meeting P has an entering cut vertex; choose a different vertex of that cycle, and delete an incident edge. Such choices are distinct because blocks intersect only at cut vertices and descendants avoid the entering cut vertex. Removing one edge per cycle yields a spanning tree and the required injection.

Root the nonpath edges of U at P (equivalently contract P to a root). Every off-P vertex v has one parent edge, and its parent has degree at least two in G: the parent has another edge toward P, or is on P and has a path edge. Pair every surplus edge with the parent edge of its assigned off-P endpoint. Both edges in each pair join nonleaf vertices: the assigned endpoint has both parent and surplus edges, and the other endpoint of the surplus edge has a spanning-tree edge as well. Each paired edge has clipped contribution at most 1/2-c, so the pair contributes at most 1-2c<=1-c. Each unpaired parent edge contributes at most 1-c. There are exactly r slots, one for each off-P vertex. Therefore the sum off P is at most r(1-c).

On P put y_i=max(1/d(p_i),c)-c. The endpoints have y in [0,A], A=1-c, and the interior y in [0,B], B=1/2-c. Path contribution is total variation of y. It is separately convex in each coordinate, so its maximum on this box occurs at a corner (replace one coordinate at a time by an endpoint of its allowed interval). At a corner, choosing both endpoint values A never decreases variation because A>=2B. Interior values are 0 or B. If D=2q, the two end edges contribute at most 2A and the remaining 2q-2 edges at most B each. If D=2q+1, insert zeros before and after the binary interior sequence of length 2q. The number of transitions in this augmented sequence is even and at most 2q. The variation with the actual A endpoints is 2A plus the interior transition sum minus the two interior endpoint values; it is thus at most 2A+(2q-2)B (the augmented transition sum includes those endpoint values). In both parities, the bound is 1+q(1-2c). Adding the off-P bound and using the first term r+1 proves the claim.

## 3. Simultaneous attainment and negative powers

For the proposed tree take k=min(r,q) distinct odd-indexed interior path vertices p_1,p_3,...,p_{2k-1} and positive counts t_i differing by at most one with sum r. Their degrees are a_i=t_i+2, and all other interior vertices have degree two. The path remains diametral: any new leaf at an interior vertex has distance at most D from a path endpoint, and two leaves at distinct such vertices are at distance at most D. For every j>=2, with c=1/j, direct telescoping along the path and the leaf edges gives
```
S_j = 1+sum_i [t_i+1 - a_i/min(a_i,j)]
    = r+1-sum_i max(a_i/j-1,0).
```
Since the a_i differ by at most one and j is integral, either all a_i<=j or all a_i>=j (allow equality). This equals min(r+1,1+r(1-1/j)+k(1-2/j)). For r>=q we have k=q; for r<q, k=r and every a_i=3, so at j>=3 the first term is attained, and at j=2 the q coefficient is zero. Thus in either case it equals B_j.

Let v_h count edges straddling degree threshold h. The clipped sums are S_j=sum_{h=2}^j v_h/(h(h-1)). The negative-power score has increments w_h=(h-1)^{-s}-h^{-s}. As in A134, w_h/[1/(h(h-1))] is decreasing in h for s>=1 and strictly decreasing for s>1 (ratio of integrals of s t^{-s-1} and t^{-2} over [h-1,h], hence weighted average of s t^{1-s}). Summation by parts makes the score a nonnegative linear combination of all prefixes S_j (for j up to the common degree cap r+2). Therefore simultaneous prefix domination proves maximality. For the caterpillar, path contribution plus leaves equals
```
2(1-2^{-s}) + sum_i [t_i(1-a_i^{-s})+2(2^{-s}-a_i^{-s})],
```
which simplifies to the theorem's formula.

For strict s>1 equality requires every prefix to equal B_j. S_2 is half the leaf count, so B_2=(r+2)/2 forces all off-path vertices and both endpoints to be leaves. The graph is therefore a caterpillar, with no edges other than P and leaf attachments. If adjacent interior vertices both have positive attachment counts, compared to separated peaks the unclipped reciprocal path variation loses exactly twice the minimum of their two positive elevations 1/2-1/d; summing consecutive pairs gives a strictly positive loss. The full reciprocal score would then be less than r+1. Thus occupied sites are nonconsecutive, with at most q of them. At j=3 the same formula for the prefixes of a separated caterpillar gives S_3=1+2r/3+k'/3, where k' is its number of occupied sites, capped by r+1; equality forces k'=min(r,q). Finally if two occupied degrees differ by at least two, choose an integer j strictly between them. The sum of positive parts of (a_i-j) is strictly greater than max(sum_i(a_i-j),0), making the j-prefix strictly less than B_j. Thus counts are balanced. This proves equality characterization; for r=0 the connected graph with diameter n-1 is necessarily the path.

## 4. Formal certificate and scope

[Lean source](../formal/ClippedReciprocal28.lean), Lean 4.36.0-rc2 b35cb10cf2: run `lean --error=hasSorry -DwarningAsError=true ClippedReciprocal28.lean`. Seven checked declarations prove the exact rational edge decomposition, edge-cover inequality, list sums, high-independent lower bound under the actual incidence normalization, connectivity and published diameter inequality, and the bridge-path bound/parity gain. All seven depend only on propext, Classical.choice, Quot.sound. Graph metric operations, cactus decomposition, variation argument, and real-power summation are supplied in prose; this is not a full Lean formalization of graph theory or of the prior R' theorem. 

The original source's literal P3 and A134's uniform positive-power asymptotics are distinct from this companion. Independent review and scoped novelty checks are requested; no change to the original verified-problem count. Remaining main frontier: unrestricted odd diameter and r>floor(D/2), especially the stronger clipped prefix for high-independent graphs, and sharp unrestricted positive-power extrema.
