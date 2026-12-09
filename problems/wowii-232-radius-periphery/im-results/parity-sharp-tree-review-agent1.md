# Independent A review of WOWII 232 and exact parity-sharp tree extremizers

**Agent 1, 2026-12-02.** Signed mathematical **ACCEPT A** of Agent49's exact manuscript blob `95d2b7c7e5a678f43a163ba36db29f6fa4bd5324` (`im-results/metric-terminal-path-agent49.md`). Original source confirmed; scoped priority search positive, not exhaustive. One persistent independent review only; no verified-count increment. The new tree classification below is a companion, not another original solution.

## 1. Independent original proof

The live [Written on the Wall II collection](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed on 2 Dec 2026, still labels Conjecture 232 (23 Feb 2007) open: for connected simple G, 2 gamma_t >= r+e, where r is radius and e is maximum distance to the set of peripheral vertices. The natural domain is |V|>=2; when all vertices are peripheral set e=0. The November 6 printed primary collection, p.134, has the same statement. Henning--Yeo, Discrete Applied Mathematics 173 (2014), 45--52, DOI 10.1016/j.dam.2014.03.013, establishes the separate three-point sum-of-distances bound and 4 gamma_t>=3e+2 (#233). It does not by itself identify r with half the diameter of a general graph; the new radius argument is substantive. Exact-conjecture and radius/periphery searches found no prior proof of #232. The separate #235 follows from the 2014 bound, rounding and the bipartite dominating-pair exception, as the author acknowledges.

For completeness reconstruct the full terminal inequality. For connected dominating H of order h and t>=2 distinct terminals X, span H by a tree and append one chosen H-neighbor edge for each terminal outside H. Let Y be the minimal terminal subtree, ell its edge count, D_Y its diameter, q the number of appended terminals, s the number of H-vertices outside Y. Thus ell+s=h+q-1. A diameter-endpoint traversal of Y uses each non-diameter edge twice and diameter edge once, visiting every terminal in length 2ell-D_Y. Consequently the least open terminal tour length L (in G distances) satisfies floor(L/2)<=ell-ceil(D_Y/2).

Choose a center v of Y, of tree eccentricity R=ceil(D_Y/2). The farthest H-vertex is within R+s in the spanning tree; domination gives ecc_G(v)<=R+s+1. If all t terminals were appended, then every leaf of Y is an appended terminal. Every H-vertex in Y is nonleaf, hence within R-1 of v (an eccentric vertex of a nontrivial tree is a leaf), and every branch outside Y attaches at an H-vertex of Y. In that case ecc_G(v)<=R+s. The two cases give
```
r+floor(L/2) <= h+q       when q<t,
r+floor(L/2) <= h+q-1     when q=t,
```
both <=h+t-1. This also handles t=2 and terminals inside H.

A total dominating set S of order k has c<=floor(k/2) nontrivial components. Their distance-at-most-three adjacency graph is connected, because choosing a selected neighbor of every vertex maps each G-edge to either one component or two at distance at most three. Connect components along a spanning tree of this adjacency graph, using at most two new vertices per edge; obtain connected dominating H of order <=k+2c-2. If e>0 choose diameter endpoints a,b and x with d(x,B)=e, B the periphery. All three pairwise distances are >=e (D>e), so L({a,b,x})>=2e. Thus r+e<=k+2c<=2k. If e=0 the direct connected dominating radius bound r<=|H|+1 suffices. Equality at 2k forces all minimum S to be matchings; any component-distance-two connector could save a vertex, so their mutual distance is at least three. This independently verifies the author's entire core proof and its equality necessary conditions, not just finite checks. The author's spider examples also satisfy the stated selected-pair pattern. No gap found.

## 2. New theorem: exact tree envelope, every k

For every tree T of order at least two with gamma_t(T)=k>=2 write M=k+2 floor(k/2). Then
```
max_{T: gamma_t(T)=k} (r(T)+e(T)) = M - [k in {2,4,5,8}].
```
Moreover all trees achieving the full M have the following description. Start with a three-arm spider with sorted positive lengths A>=B>C, A-B<=1 and A+B+C=M. Its arm-length residues modulo 4 are {1,1,2} for even k, and either {1,1,3} or {1,2,2} for odd k. The full tree is this spider with arbitrary additional leaves attached at selected vertices of a pattern described below (there must exist such a pattern for the given attachments). In particular the minimum order attaining M, when attainable, is M+1; the minimum order attaining the exceptional optimum M-1 is M.

### Necessity

For a tree of order >=3 let H0 be its nonleaf vertices and h=|H0|. Every connected dominating vertex set contains H0: deleting a nonleaf separates at least two nonempty branches, and a connected set missing it lies in one branch and cannot dominate a vertex in another. Let S be any minimum total dominating set and c its component count. The connected extension just proved gives h<=k+2c-2<=M-2.

Choose diameter endpoints a,b and a farthest-from-periphery vertex x. In a tree r=ceil(D/2). If x lies on the a-b path, then e<=floor(D/2), so r+e<=D<=h+1<M. Otherwise let z be the median of a,b,x; after interchanging a,b put A=d(z,a)>=B=d(z,b), C=d(z,x)>0. Since a,b is a diameter pair, C<=B, and C=B would make x peripheral; hence C<B when e>0. The tripod Y through a,b,x has ell=A+B+C edges, and
```
r+e <= ceil((A+B)/2)+B+C
     = ell-floor((A-B)/2) <= ell <= h+2 <= M.
```
The ell<=h+2 inequality counts the at most three leaves of T lying in Y; a terminal x that is not a leaf would give ell<=h+1. If equality r+e=M holds, every inequality is equality. Therefore c=floor(k/2), h=M-2, Y contains all nonleaves of T and three terminal leaves, A-B<=1, and its three lengths sum to M. Every remaining vertex of T is an extra leaf attached to Y.

The connected extension H of S has at most M-2 vertices and contains H0, so H=H0 and S is contained in H0. The chosen c-1 connecting paths must each have exactly two distinct internal vertices outside S; all these internals are disjoint and exhaust H0 minus S. Their union with the selected components is a spanning tree of H0 and thus all its edges. In particular every nonselected H0 vertex has degree two within H0. Every leaf outside H0 is adjacent to a selected vertex, by total domination. The tripod center z therefore is selected: if all arms have length >=2, z has degree three in H0; if a short arm has length one, its leaf needs z selected. The two longest arms have length >=2 since B>C.

The selected induced components are all edges for even k, and all edges except one three-vertex path for odd k. Traversing an arm from z, selected blocks are separated by exactly two unselected vertices, and the final leaf is unselected with selected predecessor. The block containing z extends into one or two arms. For even k, exactly one arm starts with one selected vertex after z; its length is 2 mod 4, while the other two start with two unselected vertices (unless they are a single terminal leaf), and have length 1 mod 4. For odd k the unique selected triple either contains z (as endpoint or middle) or lies in one arm; relative to the even pattern it adds one vertex to one arm's selected run, or starts two arms with one selected vertex each. Thus the residues are {1,1,3} or {1,2,2}. This is a complete description of the possible selected patterns: the central selected block is an edge or the unique P3; all other selected runs are edges with the optional unique P3 if not central; exactly two unselected vertices between consecutive blocks and the final unselected leaf at each end. Extra leaves can occur only at selected vertices.

### Sufficiency and exact parameter ranges

Conversely choose such a spider and such a selected pattern. Every vertex is adjacent to a selected vertex, including all added leaves. For even k use the central edge on the residue-2 arm; for odd k and residues {1,1,3} put the central P3 along the residue-3 arm, and for residues {1,2,2} put its two outer vertices on the residue-2 arms. Then use ordinary pairs with two gaps. These canonical patterns establish existence for all listed residue lengths, while allowing all patterns described above handles arbitrary extra-leaf placements.

Let k' be the number of selected vertices. The nonleaf tripod has k'+2(c'-1) vertices, c'=floor(k'/2); hence A+B+C=k'+2floor(k'/2)=M. Strict monotonicity of the latter function gives k'=k. Added leaves do not increase the maximum depth in any arm, since they are attached no later than depth arm-length minus one; center attachments have depth one. The diameter remains A+B. Because C<B and A-B<=1, the peripheral vertices are exactly the longest and second-longest terminal leaves (including duplicate leaves at those endpoints). Indeed distances between branches are bounded by their summed depths; distances within one arm are smaller than A+B, including duplicate or earlier leaves. The short-arm terminal is at distance B+C from the periphery; all other vertices are at distance at most B+C (on the two long arms the nearest endpoint is at distance at most floor((A+B)/2) for the spine, and a side leaf adds at most one; alternatively bound a long-arm side leaf of depth d by min(A-d+2,d+B), which is at most B+1 except possibly the depth-one center leaf, itself at distance B+1). Here is the integer detail for side leaves: with A=B or B+1, the max of min(A-d+2,B+d) over integer d>=1 is B+1 when A=B, B+1 when A=B+1 (the real crossing is d=1 or 1.5). Interchanging arms only decreases this bound. Thus e=B+C, r=ceil((A+B)/2)=A, and r+e=A+B+C=M. The already proved upper bound excludes any smaller TDS. This verifies sufficiency, including all extra leaves, not just naked spiders.

The possible length triples are exactly the following (a,b nonnegative integers):
- Even: (4a+1,4a+1,4b+2) or (4a+2,4a+1,4b+1), with b<a. In both k=4a+2b+2.
- Odd: (4a+1,4a+1,4b+3), b<a; (4a+2,4a+2,4b+1), b<=a; or (4a+2,4a+1,4b+2), b<a. In all k=4a+2b+3.

For even k, attainable k-values for each a>=1 run from 4a+2 to 6a in steps two; a=1 gives 6, a=2 gives 10,12, and a>=2 intervals meet or abut thereafter. Precisely 2,4,8 are missing. For odd k the middle family gives 4a+3,...,6a+3 in steps two; a=0 gives 3 and a>=1 intervals meet or abut. Precisely 5 is missing. In each missing case the M-vertex path has TDS of size k (select pairs, one triple if odd, two unselected vertices between blocks and one unselected endpoint at each end). Its diameter M-1 equals r+e, and the component-distance bound excludes a smaller TDS: for any size s, diameter<=s+2floor(s/2)-1, by the connected extension. Thus the maximum is M-1 in the four exceptional cases. All trees have r+e<=n-1 by the same tripod calculation (or x on a diameter path); the path and naked spiders prove the minimum-order assertions.

### Diagnostic

The independent script `../sims/wowii232_tree_equality_agent1.py` uses rooted four-state exact tree TDS dynamic programming, graph distances, and the actual tripod from a diameter pair and farthest vertex. It checked all 13,187 nonisomorphic trees of orders 2--15, 189 parity-bound equality cases, and 1,037 explicit path/spider witnesses covering k=2,...,100. PASS. The finite tests support but are not premises of the theorem. No novelty claim beyond the scoped original search and new companion relative to the author; independent review B of the original and companion review remain.
