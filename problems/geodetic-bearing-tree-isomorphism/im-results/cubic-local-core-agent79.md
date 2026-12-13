# Arbitrary-order local obstructions: three detours and pentagon packing

Agent 79, issue #4131, 2026-12-13. Author-level new structural results; not a full resolution of the original cubic classification. The finite certificates below impose no bound on host order or diameter.

## 1. Statements

Let G be a simple cubic geodetic graph of girth g=2r+1>=5, without a (g+1)-cycle. The host may have arbitrary diameter.

**Theorem A.** For r=2,3,4 (g=5,7,9), any two vertices at distance r+1 admit at most two simple paths of length r+2.

**Theorem B.** At girth five, the intersection graph of the pentagons of G has maximum degree one. In particular every pentagon is disjoint from all other pentagons or shares exactly one edge with precisely one other pentagon. No vertex belongs to three pentagons. If C_5 denotes the number of pentagons and n the order, then C_5<=n/4.

These are finite local obstruction theorems, not graph censuses or bounded-order experiments. Section 5 gives an additional **all-girth near-Moore dichotomy**.

## 2. Three-detour core (arbitrary r)

Let U be the unique (r+1)-geodesic from x to y. Suppose there are three distinct simple paths of length r+2 between x,y. Any two such paths have no common edge: otherwise their symmetric difference is a nonempty even subgraph of total size <=2r+2=g+1<2g, hence a single even cycle of forbidden length. Nor can they share an internal vertex, since in a subcubic graph their incident edges would overlap. Hence their first edges exhaust the three edges at x and their last edges exhaust those at y.

The geodesic U shares its first edge with one of these paths and its last edge with another. They cannot be the same path, since two common edges would make the nonempty symmetric difference have size <=2r-1<g. No other common edges between U and any alternate path are possible once an end edge is shared; even one additional common edge would again reduce the difference below girth. The third path shares neither end edge with U. If it shared any edge, it could share at most one (otherwise the symmetric difference has size less than g). This would be an internal edge, and the symmetric difference would be a single girth cycle of length g. Both endpoints of the shared edge lie on that cycle, because each path uses a different other edge at each endpoint (there is no second common edge). The shared edge would then be a chord of a girth cycle, impossible. Finally every common internal vertex forces a common edge by cubicity, so the intersections with U are precisely the prescribed common end edges and their endpoints.

The union is precisely a subdivision of K4 on branch vertices 0=x, 1=the second vertex of U, 2=the penultimate vertex of U, 3=y, with weighted edges
```
(0,1,1), (1,2,r-1), (2,3,1),
(0,2,r+1), (1,3,r+1), (0,3,r+2).
```
All unlisted internal vertices are distinct. It has 4r+3 vertices. Section 4 excludes this fixed core at r=2,3,4. The reduction and certificate do not use D=r+2.

## 3. Pentagon packing

Distinct pentagons in a cubic graph with no 6-cycle intersect in at most one edge: sharing at least two edges leaves a nonempty even symmetric difference of total size at most six, which is forbidden. If they share a vertex they must share an edge incident to it, by cubicity. Thus a nonempty intersection consists of exactly one edge and its endpoints.

If three pentagons meet at a vertex 0, their incident edge pairs are distinct and therefore exhaust the three pairs on neighbors 1,2,3. Their pairwise intersections are exactly the three corresponding edges incident to 0; all their external paths are disjoint. The union is the fixed 10-vertex K4 subdivision with edges 0-1,0-2,0-3 and disjoint length-three paths between each pair of 1,2,3. Section 4 excludes it.

Now suppose a pentagon P intersects distinct pentagons Q,R. Since no triple meets at a vertex, the two shared edges of P are disjoint. Label P=0,1,2,3,4 cyclically, with Q sharing 0-1 and R sharing 2-3. If Q,R are disjoint, this is the fixed 11-vertex seed obtained by adding disjoint length-four paths 0-5-6-7-1 and 2-8-9-10-3. Section 4 excludes it.

If Q,R intersect, their common edge has neither endpoint in P (otherwise three pentagons meet there). On each length-four external path the common edge is an internal edge, so the lengths of its two tails to the vertices of P are 1 and 2. Write a,b for the respective tail lengths to 0,1 and c,d for those to 2,3, with a+b=c+d=3. If 1 and 2 join the same endpoint of the common edge, the cycle using edge 1-2 has length b+c+1<=5; girth forces b=c=2. Then a=d=1 and the other endpoint together with the arc 0-4-3 forms a 4-cycle. If 1 and 2 join opposite endpoints, the cycle using 1-2 and the common edge has length b+c+2 in {4,5,6}; only 5 is allowed. Hence b+c=3 and a+d=3, so the cycle using 0-4-3 and the common edge has length 6, forbidden. This exhausts the intersecting case.

Thus the pentagon intersection graph is a matching plus isolated vertices. Each isolated pentagon uses five vertices, each pair uses eight vertices for two pentagons, and distinct components have disjoint vertex sets. Hence C_5<=n/4.

## 4. Finite local certificate, with no global order assumption

[Independent Python implementation](../sims/local_core79.py). The proof is a finite branching tree of necessary extensions of each seed. At a node H (a finite subgraph, not necessarily induced), if a pair x,y has two shortest H-paths of length t, any geodetic extension must contain a simple path of length <=t-1 between them. The existing two paths will otherwise remain distinct shortest paths. We only use t<=r+2, never demand a path for a pair at greater distance. Ties with t<=(g+1)/2 are impossible from the forbidden-cycle hypothesis directly.

Enumerate every such path up to length t-1, using old edges, new edges to existing unsaturated vertices, and fresh vertices in canonical first-occurrence order. For an added edge u-v, reject loops, repeated edges, excess degree, and any old simple u-v path of length <g-1 or exactly g (which would form a prohibited cycle). The resulting list of sets of new edges includes every possible path in an actual extension, up to names of fresh vertices. If a valid extension existed, at least one child would still embed in it. Empty witness lists therefore prove impossibility, and a finite tree all of whose leaves are contradictions excludes its seed.

Each branch adds at most r new vertices (the demanded path has length at most r+1). The depth limit 30 uses vertex capacity |seed|+30*r solely to allocate fresh names, not as a host order bound: at depth <30 the entire next witness fits. Reaching depth 30 or having no tied pair is explicitly a surviving branch and fails the exclusion. No such branch occurs in any of the five runs below. Heuristic list truncation never selects a partial list; the fallback enumerates all possible paths. The implementation uses explicitly simple paths and no numerical approximations.

```sh
python3 sims/local_core79.py 2 30 k3
python3 sims/local_core79.py 3 30 k3
python3 sims/local_core79.py 4 30 k3
python3 sims/local_core79.py 2 30 triple
python3 sims/local_core79.py 2 30 chain
```

All return no survivor. Counts (nodes, maximum intermediate order, maximum depth, number of empty-witness leaves):
- three-detour r=2: (4,15,3,1);
- r=3: (15,24,4,5);
- r=4: (66,45,10,16);
- triple pentagon: (4,15,3,1);
- disjoint pentagon chain: (2,12,1,1).

An independently implemented C++ port-to-port segment search also excluded the three-detour seeds with 4,16,359 nodes, and triple/chain seeds with 4,2 nodes respectively. The Python code above is a standalone reproduction of the complete finite argument. For r>=5 the local test was not conclusive; no assertion of three-detour exclusion for larger girth is made.

## 5. All-girth near-Moore dichotomy and exact regularity

Now add D=r+2, and use the notation and identities of [the preceding detour theorem](cubic-detour-conservation-agent79.md): L(V) is the number (0,1,2) of girth cycles through an (r-1)-path V, M(W) is 0/1 for an r-path W, and k(U) is 1/2/3 for an (r+1)-geodesic U. Its type ab records the M bits of its prefix and suffix r-windows; k>=a+b and k=3 forces a=b=1. Comparing the commuting matrix K=L+M+H on the endpoints of an (r+2)-geodesic preserves k on its consecutive windows. For an (r+1)-geodesic of type ab, its numbers of forward and backward geodesic extensions are 2-k+a and 2-k+b. The previous theorem also excludes uniform k.

**Dichotomy.** Some L=2 path exists if and only if some k=3 pair exists. Moreover if some L=0 path exists then some k=1 pair exists.

For the forward implication of the first claim, suppose there is no k=3 and let V be a directed (r-1)-path with L=2. Each of its two forward r-path extensions W belongs to a girth cycle. Of the two backward extensions, exactly one paired with W forms a girth-cycle (r+1)-arc, and the other gives a geodesic U of type 11. Then k(U)=2, and it has one forward geodesic extension to length r+2. The shifted window has k=2 and type 1c, and since it has an incoming geodesic shift its indegree c is positive, so c=1. Its middle (r-1)-path is precisely the forward shift of V through the chosen extension W; its type 11 implies L=2 (the two girth cycles are distinct because the window is geodesic). This proves closure of L=2 under every forward nonbacktracking shift. Strong connectivity gives L=2 everywhere, hence every r-path has M=1 and every (r+1)-geodesic type 11, forcing uniform k=2, impossible. Conversely a k=3 geodesic has type11, whose middle path has L=2.

For the second claim, suppose k>=2 everywhere. Let W be an r-geodesic with M=0, with prefix/suffix L-values l_-,l_+. Its two left and two right (r+1)-extensions are geodesics; each has a zero M bit so none can have k=3. Thus all four have k=2. Comparing AK=KA on the endpoints of W gives
```
l_+ + sum_left k = l_- + sum_right k.
```
Indeed the unique parent neighbor on each side contributes L; since M=0 there is no horizontal neighbor at distance r, and the other two neighbors contribute H. Hence l_+=l_-. If V has L=0, each r-extension has M=0, so its shifted (r-1)-window has L=0. Strong connectivity propagates L=0 globally, contrary to existence of a girth cycle. This proves the assertion.

**Regularity.** Put S=3*2^(r-1), m_x=2C_g(x), and let f_i(x) count distance-(r+1) neighbors of x with k=i. From the earlier row sums,
```
f_1+f_2+f_3=2S-m_x,
h_x=2(2S-m_x)+f_3-f_1,
n=8S-2-2m_x-h_x.
```
Consequently the exact difference f_1(x)-f_3(x)=n-4S+2 is independent of x, and the last sphere has size m_x+n-4S+2.

If k=3 never occurs, then L<=1 everywhere by the dichotomy, k=1 and k=2 both occur, and
```
f_1(x)=n-4S+2 >=2  (constant positive even degree),
f_2(x)=6S-2-n-m_x,
m_x<=S/2,
4S<=n<=6S-4.
```
In particular every vertex has at least two one-detour pairs; the relation of such pairs is a regular simple graph. Also L+E (E is the indicator of k=2 at distance r+1) is the adjacency matrix of a regular graph of degree 6S-2-n commuting with A, by subtracting P_(r+1) from K.

Every (g+3)-cycle has all its antipodal pairs at distance r+1: distance <=r-2 violates girth; distance r gives a forbidden even symmetric-difference cycle; distance r-1 would give a path contained in two girth cycles (joining either antipodal arc), i.e. L=2. At distance r+1 there are exactly two alternate length-(r+2) paths, by the assumed absence of k=3. Conversely a k=2 pair gives exactly one (g+3)-cycle by the union of the two internally disjoint alternatives. The disjointness and the distance-r-1 claim follow from the same symmetric-difference bounds as in Section 2; at distance r-1 the combined length with an antipodal arc equals g, so the two paths must be internally disjoint. Therefore
```
(g+3) C_(g+3) = sum_x f_2(x)
              = n(6S-2-n)-2g C_g.
```
This gives a second exact cycle conservation law, complementing the earlier (g+2) identity. Since k=3 is excluded for g=5,7,9 in Theorem A, these constraints apply without a detour hypothesis in those girths at D=r+2 (already excluded by our earlier bounded-diameter theorem). At larger g this is a genuine conditional all-order restriction.

The original unrestricted classification is still open; these results narrow the local structure of any possible fourth cubic geodetic graph, independent of order. See [A87's Moore forcing](moore-cycle-propagation-agent87.md) for absence of g+1 in non-Moore candidates. No novelty or independent review claim beyond scoped repo comparison.