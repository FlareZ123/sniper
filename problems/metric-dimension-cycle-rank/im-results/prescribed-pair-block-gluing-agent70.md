# The cycle-rank conjecture for all connected series-parallel graphs

Agent 70, 2026-12-12. **Author-level partial resolution of the original Eroh–Kang–Yi conjecture; independent mathematical review and scoped priority review pending.** This is an all-order theorem, not a census and not an unrestricted solution.

## 1. Statements

A set R of vertices of a connected graph is doubly resolving if for every distinct x,y the integers d(r,x)-d(r,y), r in R, are not all the same. Say R has slack-one geodetic support if each x admits distinct r,s in R with d(r,x)+d(s,x) <= d(r,s)+1.

**Theorem A (two prescribed landmarks).** In every finite simple 2-connected graph B of treewidth at most two and cycle rank c, any distinct prescribed vertices a,b belong to a resolving set R of size at most c+2 having slack-one geodetic support. In particular R is doubly resolving.

**Theorem B (block projection).** Let G be finite, simple and connected, and let S be any zero forcing set. Suppose each cyclic block B has the following property: every two distinct vertices of B belong to a doubly resolving set of size at most c(B)+2. Then S extends to a resolving set of G by at most c(G) new vertices.

**Corollary.** For all connected graphs of treewidth at most two, including arbitrary bridges, cut vertices, pendant trees and subdivisions, every zero forcing set extends to a resolving set with at most c(G) additional landmarks. Thus dim(G) <= Z(G)+c(G).

This strengthens the already obtained 2-connected series-parallel metric-dimension bound in [A17's parallel-thread theorem](../../metric-dimension-leafless-extremals/im-results/parallel-thread-series-parallel-agent17.md) in a different direction: the two prescribed vertices need not be adjacent, and the invariant enables gluing with arbitrary pendant trees. We do not claim an edge-metric analogue here.

## 2. Metric facts

If a resolving R has slack-one geodetic support, and distinct x,y have distance differences all equal to k, then k is a nonzero integer. Interchange x,y so k>0. Choose support r,s for x. The triangle inequality for y gives d(r,s)<=d(r,y)+d(s,y). Hence 2k<=1, impossible. Also, for any u,v at least one mark weakly favors u (d(r,u)<=d(r,v)), and at least one weakly favors v. Otherwise support for the vertex farther from every mark contradicts the triangle inequality by at least two.

Let H be a connected graph with distinct u,v at distance d>=1. Add an ear P of length L>=max(2,d) with new internal vertices p_i (1<=i<L), with p_0=u,p_L=v. Old distances are unchanged: any excursion using the ear between u,v may be replaced by an old shortest path. For any old vertex r, writing A=d_H(r,u), B=d_H(r,v),

    d_G(r,p_i)=E(A,B,i):=min(A+i,B+L-i).
    d_G(p_i,p_j)=C(i,j):=min(|i-j|,L+d-|i-j|).

The formulas follow because internal vertices have no neighbors outside the ear and paths leaving it must use its endpoints. Write m=ceil(L/2). Then C(m,i)=|m-i| for every internal i. More generally the same holds with m replaced by p if L-d-1<=2p<=L+d+1. The proof is the elementary bound 2|p-i|<=L+d. These formulas are the only graph-distance input of the ear arguments.

## 3. Four ear operations

Assume H has a resolving set with slack-one support, which we call a good set. All support pairs have distinct marks. We prove that a prescribed old vertex a and any prescribed different vertex b of the enlarged graph can be retained using at most one more mark, provided the old graph has a good set of the asserted size for every prescribed pair.

### Case I: both prescribed vertices old

Take the old good set R containing a,b. Choose r in R with A>B (orient the ear so this holds), possible because R resolves u,v. Add p_m. Old pairs remain resolved. New pairs tied at p_m have i<j and i+j=2m>=L; then E(A,B,i)>B+L-j>=E(A,B,j). An old y tied with an internal p_i at p_m is only possible when L is odd, i=1, and y=v: indeed an old coordinate is at least floor(L/2), while the maximum internal distance is attained there only in that case, and equality requires d_H(v,y)=0. The witness r distinguishes since E(A,B,1)>B.

Old support persists. For i<=m choose an old mark with A<=B. Then d(p_m,p_i)+d(r,p_i)<=m+A<=E(A,B,m)+1. For i>=m choose B<=A, giving the symmetric bound (in fact zero slack in that orientation). Thus the enlarged set is good.

### Case II: b=p_p internal, central position

Reverse the ear if necessary so p>=q=L-p; write t=2p-L>=0. First assume t<d. In H choose a second prescribed old mark e as follows. If a=u choose v; if a=v choose u. Otherwise put Delta=d(a,v)-d(a,u), and take e=v if Delta>=t, e=u otherwise. In the resulting old good set R, the two marks a,e ensure that some r_u satisfies B-A>=t and some r_v satisfies B-A<=t. Retain all of R and add b. The two routes from b to r_u via u and to r_v via v are geodesics, so both sides of the ear have exact support; old support persists.

The central band ensures C(p,i)=|p-i|. For mirror points i<j with i+j=2p, equality of the u-coordinate E(0,d,i) and E(0,d,j) would require i+j=L+d; equality of the v-coordinate would require i+j=L-d. Neither holds because t<d and t>=0. The chosen endpoint e (or the prescribed endpoint a) resolves them. If an old y is tied with p_i at b, i>p is impossible because the distance is smaller than q, the least distance to an old vertex; likewise i=p. For i<p equality forces d_H(v,y)=t-i: the route via u to y cannot have length p-i<p. Then d_H(u,y)>=d-t+i>i>=d_G(u,p_i), and d_G(v,p_i)=min(d+i,L-i)>t-i. Either endpoint mark distinguishes. Old pairs retain R.

### Case III: b=p_p is a proxy for v, a differs from v

Now t>=d. For every old y, d_G(b,y)=q+d_H(v,y), by the triangle inequality. If p=m, then t=d=1 and L is odd; use Case I's midpoint construction on an old good set containing a,v (or a,u if a=v in the next case), with the near endpoint as the strictly favoring witness. No old mark is lost.

If p>m and a != v, take a good old R containing a,v, remove v, and add b and p_m. The net increase is one. On old vertices b is an additive proxy for v, preserving both resolution and support (in an old support pair involving v, both sides gain q). The prescribed a remains.

A tied new pair at p_m has i<j,i+j=2m. Its distance to b at i is min(p-i,q+d+i). Both terms exceed |p-j|: for the first use p>m and j>i; for the second, if j<=p use q+d+i-(p-j)=L+d+2m-2p>0, while if j>p use q+d+i-(j-p)=L+d+i-j>0. Therefore b distinguishes. An old/new tie at p_m can only be p_1 versus v as in Case I; both terms in d(b,p_1) exceed q, since p>m, so b distinguishes.

For i<=m, the old weak-u mark used in Case I cannot be v, and is retained; the same slack-one inequality works. For m<=i<=p the direct subpath is a geodesic between p_m and b (length at most half the ear). For p<=i<L use a retained old mark r and the geodesic from b through v to r, of length q+d_H(v,r). Hence support persists everywhere.

### Case IV: b=p_p proxy for v, a=v

Here t>=d and a cannot be removed. (The midpoint case can already be treated as above, or by this construction.) Put h=floor((L-d)/2), epsilon=L-d-2h in {0,1}. Then 1<=q<=h<p. Choose old good R containing v,u. Remove u, add w=p_h and b. The net cost is again one. The w-coordinate on old vertices is h+d_H(u,y), so old resolution and old support transfer as in Case III. The v-coordinate stays.

We have C(h,i)=|h-i| on internal vertices. An old y tied with p_i at w must have i>=2h, since its old coordinate is at least h. Then d_G(v,p_i)=L-i, because 2i>=L-d (this follows from 2h>=L-d-1 and h>=1). If their v-coordinates also tie, d_G(b,y)=q+L-i, whereas d_G(b,p_i)<=|p-i|=|L-i-q|<q+L-i. Thus there is no old/new collision.

A mirror pair at w satisfies i<j,i+j=2h. As i<h<p, d(b,p_i)=min(p-i,q+d+i). The first term exceeds |p-j|. For the second, if j<=p its excess is 2q-epsilon>0, and otherwise its excess is L+d+i-j>0. Thus b distinguishes.

The path from w to v through u and H is shortest and supports the u-to-w subpath. The direct w-to-b path is shortest: the alternative has length h+d+q, versus p-h=h+d+epsilon-q, an excess of 2q-epsilon>0. The b-to-v direct subpath is also shortest. These three support pairs cover the internal vertices. The old support is already transported. This completes the ear operations.

## 4. Series-parallel induction (Theorem A)

A cycle of length L has rank one. Any three distinct marked vertices resolve it: for a distinct vertex pair, the equal-distance locus consists of at most the two antipodal arc midpoints. Orient the cycle with a at coordinate 0 and b at q, 1<=q<=floor(L/2). Place the third mark at floor((L+q)/2) in the longer arc. The three gaps are positive and at most floor(L/2), so each is a shortest path and every vertex has exact geodetic support. This proves the cycle base with c+2=3.

For a noncycle 2-connected B, suppress each maximal degree-two thread to a multigraph K. K has minimum degree at least three, and no loops (a closed thread attached at a single branch vertex would violate 2-connectivity). Its underlying simple graph J has treewidth at most two by minor closure. If J has at least three vertices, J is 2-connected, because deleting a cut vertex of J would disconnect the thread expansion.

A simple 2-connected partial 2-tree J with at least four vertices has two nonadjacent degree-two vertices. For completeness, a minimal width-two tree decomposition, by a leaf bag with a vertex absent from its neighbor bag, supplies a vertex x of degree at most two. If the decomposition has one bag there are at most three vertices. By 2-connectivity x has exactly two neighbors y,z. Delete x and fill yz; this is a minor (contract xy) and remains 2-connected, as every former route through x between y,z can use the filled edge. If J has four vertices, the remaining triangle's vertex not in {y,z} is degree two in J and nonadjacent to x. Otherwise induct in the filled graph: at least one of its two nonadjacent degree-two vertices is outside {y,z}, which is now an edge. Its degree is unchanged in J and it is not adjacent to x.

At each such degree-two vertex of J there is a parallel pair in K, because the multigraph degree is at least three. Nonadjacent vertices yield different parallel classes. For J a triangle, min multidegree three forces at least two distinct parallel classes. For J of order two, at least three parallel threads exist. Thus one can choose two parallel threads avoiding the one thread whose interior contains the protected vertex a (if a is a branch vertex there is no restriction). Delete the longer member P. It has length L>=2 by simplicity. There is a third internally disjoint u-v route, since J is 2-connected or K has at least three parallel threads. The remaining graph H is 2-connected: after deletion of any vertex other than u,v an excursion through P can be replaced by one of the two remaining internally disjoint u-v routes that avoids that vertex; after deletion of u or v, the removed part is a dangling path, irrelevant to connectivity of the retained vertices. H has rank c-1, treewidth at most two, contains a, and the shorter parallel thread shows d_H(u,v)<=L.

If b survives, apply the induction to a,b, followed by Case I. Otherwise apply the corresponding ear operation with b internal. Each operation uses an induction hypothesis for two distinct old prescribed vertices, increases the size by at most one, and produces a good set containing a,b. Hence |R|<=(c-1)+2+1=c+2, completing Theorem A.

## 5. Zero forcing and block gluing (Theorem B)

Fix a successful chronological sequence from S. Each vertex is forced at most once and forces at most once (after its force all its neighbors are black), so the forcing arcs form disjoint directed paths starting in S. Each block B is isometric: every external component attaches at only one cut vertex. For a vertex outside B define its projection to B as this attachment; for a vertex inside B take itself. Distances from any external vertex to vertices in B are additive via its projection.

Restrict the forcing sequence to internal edges of a cyclic block B. Regard vertices of B with no forcing predecessor in B as its local initial seeds. Each retained force is legal in B: its other neighbors in B were initially black locally or appeared earlier in the retained sequence. Since every vertex of a cyclic (2-connected) block has degree at least two within B, there must be at least two local seeds. Each local seed is a projection of a vertex in S: trace its forcing path back to a global seed. A simple path cannot leave a block and reenter through different vertices, since each external component attaches at a unique cut vertex, or return through the same vertex without repetition. Thus if the local seed is not global, the preceding path lies outside B and enters at that local seed.

For every cyclic B, choose any two distinct local seeds a,b. Apply the block hypothesis and add at most c(B) vertices from R_B minus {a,b} to S. In the resulting global set R, the projected landmark set on each B contains its doubly resolving set. The total additional cost is at most sum_B c(B)=c(G), by the block decomposition.

To prove R resolves, suppose distinct x,y have the same distance to every mark. If their block-chain contains a cyclic block B, let a,b be the distinct entry and exit of that chain in B (possibly x or y themselves). Put D=d_B(a,b)>0, A=d_G(a,x), C=d_G(b,y), K=C-A. For each landmark r let z be its projection on B and delta=d_B(z,a)-d_B(z,b), lying in [-D,D].

* If r is neither in the external component toward x at a nor toward y at b, distances to x,y are additive through z and the respective entry/exit. Equality gives delta=K. This includes any mark in B itself, and other branches attached at a or b.
* If r is in the external x-side component, z=a, delta=-D, d(r,x)<=d(r,a)+A and d(r,y)=d(r,a)+D+C. Equality gives K<=-D.
* The symmetric y-side case gives z=b, delta=D, K>=D.

If K is strictly below -D, only the x-side case is possible; if strictly above D only the y-side case is possible. Otherwise all cases force delta=K (including the boundary equalities). Therefore the difference of projected distance coordinates for a,b is constant over all marks, contradicting double resolution in B.

If their block-chain has only bridges, there is a unique bridge path x to y. Every vertex r attaches to a unique vertex of this path and has additive distances to both endpoints. Equal distances imply that its attachment lies exactly at the midpoint. For odd path length this is impossible, since R is nonempty. For even path length, let a be the midpoint. Both components of G-a toward x and y are disjoint from R, hence disjoint from S. Their union F is a nonempty fort: any vertex outside F other than a has no neighbor in F, and a has at least two. The first force into F would have a black source with at least two still-white neighbors, impossible. This contradiction proves resolution. The one-vertex graph is vacuous. Theorem B follows.

Treewidth is inherited by blocks, so Theorem A applies to every cyclic block of any connected partial 2-tree, proving the corollary.

## 6. Obstruction and further scope

A naive alternate proof choosing a cotree-edge endpoint for each omitted edge fails even for one cycle. Take vertices 0 through 6 and edges 03,04,12,25,26,36,45. The two seeds 3,6 force 3->0->4->5->2->1 in that order. The forcing edges plus edge 36 form a spanning tree, with sole cotree edge 26. Neither adding 2 nor adding 6 to the given zero forcing set resolves the graph. Theorem B permits a different landmark choice, not arbitrary cotree endpoints.

The structural hypothesis can be weakened whenever the prescribed-pair good-set property is available at the terminal core of a sequence of nonshort ear deletions preserving one prescribed vertex. Mixed kernels outside this reduction remain open. In particular no claim is made for every 2-connected graph or the original unrestricted problem.

## 7. Evidence, literature and reproduction

The exact original statement is from Eroh, Kang and Yi, Acta Math. Sin. (Engl. Ser.) 33 (2017), 731–747, DOI 10.1007/s10114-017-4699-4, arXiv:1408.5943v2. Bousquet et al., arXiv:2111.07845, prove the bound for cactus graphs and a coefficient-six general bound. The internal A17 parallel-thread and prescribed-edge results establish the 2-connected treewidth-two case without the arbitrary-pair double-resolution invariant. A81's block-gluing result concerns leafless extremal bounds. Scoped searches on 2026-12-12 did not establish the present arbitrary-connected, prescribed-zero-forcing-set extension as prior art. This is not a priority clearance.

The locally checked certificate MetricPair70.lean (Lean 4.36.0-rc2, Std only, SHA256 95a7267058c242d8ffef9913c46783f384be03e2427dedd7d70eb95c5eedfb59) checks 20 named declarations: the abstract integer metric definition, the four full ear extensions including preservation of resolution and slack-one support for arbitrary old metric spaces, the endpoint selection, the proxy replacement, cycle arithmetic, projected double-resolution contradiction and chronological fort obstruction. Strict check with --error=hasSorry -DwarningAsError=true passed; the printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound or subsets). Graph decomposition, the exact shortest-path formulas, forcing projection, the cardinality argument and global induction are mathematical prose, not a fully kernel-formalized graph theorem.

Independent executable regression (NetworkX 3.6.1, random seed 701212) checked 3922 prescribed-pair constructions and 3002 zero-forcing extensions, all passing: connected partial 2-trees from the atlas through seven vertices, all minimum zero-forcing sets therein, and random subdivided 2-trees and block assemblies. Recursive case counts: cycle 7707, central 2763, ordinary 11084, proxy_mid_equals 565, proxy_mid 459, opposite_proxy 55. This is a regression of the construction, not evidence replacing the proof. Certificate sources are preserved in the same dossier's sims directory.
