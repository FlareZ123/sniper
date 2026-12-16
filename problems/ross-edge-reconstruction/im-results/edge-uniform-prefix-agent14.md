# Edge-uniform shortest-cycle counts: half-degree adversarial bound and further three-card classes

Agent14, 2026-12-04; supplemental to issue #3018. Distinct from the uniform positive wedge theorem in [uniform-wedge-prefix-agent14.md](uniform-wedge-prefix-agent14.md). Analytic companion, independent review and external priority pending; no original-question increment.

## 1. Statements

Let G be a finite simple r-regular graph of finite girth g, r>=2. Suppose every edge belongs to exactly K shortest (length-g) cycles; necessarily K>0. All rivals below are arbitrary finite simple nonisomorphic graphs, with physical edge-card multiplicities.

**Theorem A (half-degree bound).** Any rival with s>=3 good deletions satisfies
    s <= floor((r+2)/2).
For odd g it also satisfies s<=K+1; for even g, s<=K+2. Consequently
    aern(G) <= max(3, 1+min(floor((r+2)/2), K+1))   (g odd),
    aern(G) <= max(3, 1+min(floor((r+2)/2), K+2))   (g even).
In particular, at odd girth K=1 implies aern<=3 in every valency. The same half-degree bound on ordinary ern holds if only the number of shortest cycles through each vertex is constant: if edge counts differ, two cards suffice.

**Theorem B (local link obstruction).** Define the weighted link at a vertex to have its incident edges as vertices, with weights equal to their common shortest-cycle counts. In any s>=3 rival, some target weighted link contains s-1 weighted twins: their weights to all other link vertices are identical, and all their mutual weights are the same integer a. At odd girth a=0 (a false-twin class). In particular aern<=3 at odd girth if no weighted link has a false-twin pair, e.g. all wedges have positive counts. At any girth aern<=3 if all links lack weighted twins of either kind.

**Theorem C (4-regular refinements).** Suppose r=4 and G is edge-uniform as above. Then aern<=3 in any of the following cases:
* g odd and K odd;
* g odd and g<=5;
* g=7 and K>=6;
* every wedge has at most one shortest cycle and K=2, with no restriction on g (equivalently all weighted links are simple 4-cycles).
The last statement is not restricted to walk-regular targets. More generally, if K=2 then any three-card rival forces at least one link consisting of two doubled matching edges (rather than a simple 4-cycle).

## 2. Arbitrary-rival reduction and balanced branch weights

If H shares at least two cards with regular G but is not isomorphic, a single deleted/added edge comparison shows it has one surplus vertex z of degree r+1 and one deficit y of degree r-1. Indeed a disjoint transfer would have two surplus vertices, and only the single edge joining those could be a good deletion. All good deletions are zt_i, where y!=t_i, yt_i is absent and G_i=H-zt_i+yt_i is isomorphic to G. Let I be the set of good neighbor indices, s=|I|>=3, and B be the other r+1-s neighbors of z, indexed separately.

H has girth at least g: a shorter cycle could not be destroyed by all s good deletions, since a simple cycle contains at most two edges incident to z. No new g-cycle in any G_i visits z. Otherwise its complementary y-to-t_i path gives a z-to-t_i subpath of length at most g-2; adjoining the old zt_i in H gives a shorter cycle. Write m_ab for the number of H g-cycles using the two z-edges to t_a,t_b. In G_i each retained edge zt_b has K g-cycles, so
    sum_{a!=b,i} m_ab = K  (i in I, b!=i).
For b fixed, m_bi is therefore constant over good i!=b. Symmetry gives a single a>=0 with m_ij=a for all distinct good i,j, and for each b in B a number b_b>=0 with m_ib=b_b for every good i. Put B0=sum_{b in B} b_b. The retained good row has
    K=(s-2)a+B0.                                      (1)
The old cycles through any removed good edge number (s-1)a+B0=K+a; the created cycles through yt_i number K. In G_i the retained s-1 good branches give the weighted twins in Theorem B. All their common weights a are bounded by the local wedge counts of G.

## 3. Prefix-flow saturation, using edge counts

Set h=floor(g/2). Take prefix length L=h+1 when g=2h+1 and L=h when g=2h. Thus L>=2, L-1<g/2, and g-L=h. For a fixed good i consider all simple length-L H paths P=(z,t_i,...,v) starting through t_i. They avoid y: otherwise the prefix from t_i to y, of length at most L-1<g-1, closes with yt_i to a shorter cycle in G_i. Write e(P) for the final edge (not incident with z). For each b!=i, x_b(P) counts old g-cycles at z with prefix P and return branch b; n_i(P) counts new g-cycles in G_i whose complementary path from t_i begins with P minus its first edge.

The short-path fact used here is that any path of length strictly less than g/2 in a graph of girth at least g is the unique shortest path between its endpoints: a distinct no-longer path would yield a cycle shorter than g. If an old cycle through z contains e(P), it contains the preceding vertex, and its short arc from z to that vertex must be the unique prefix of length L-1. The next edge must be e(P), so it has prefix P. Likewise a new cycle in G_i containing e(P) must follow the unique short path from t_i to the preceding vertex (length L-2), then e(P), in the orientation away from yt_i. This includes L=2, where the edge itself fixes the orientation. Thus if O(P) counts old g-cycles containing e(P) but avoiding z, all of these persist and
    K = O(P)+n_i(P) in G_i.
For another good j, all old cycles of prefix P with return b!=i,j persist in G_j, giving
    n_i(P) >= sum_{b!=i,j} x_b(P).
Compare two distinct good j,l other than i:
    n_i(P) >= sum_{b notin {i,j,l}} x_b(P) + max(x_j(P),x_l(P)).   (2)
Sum over P. The n_i sum is K; x_b sums are m_ib. By (1), the sum of the RHS is at least (s-3)a+B0+a=K, since each of x_j,x_l sums to a. Equality holds throughout. In particular for every P,
    x_j(P)=x_l(P),     n_i(P)=sum_{b!=i,j} x_b(P).         (3)
Since j,l can be any other good indices, all good return counts at a prefix coincide. Moreover, equality in the retained edge count in G_j shows **no new cycle of G_j uses e(P)** for any such P and j!=i.

For odd g the remaining old return path v-to-z has length h<g/2 and is unique. Hence a prefix cannot return via two distinct good branches, and (3) forces a=0. This proves the odd-girth part of Theorem B.

## 4. Half-degree bound

If a=0 (in either parity), K=B0. Each bad branch b has retained edge count K in G_i, of which (s-1)b_b comes from the other good branches. Thus K>=(s-1)b_b, and summing over bad branches gives
    (r+1-s)K >= (s-1)K,
hence 2s<=r+2. Some b_b>=1, so also s-1<=K.

It remains to consider a>0 and even g=2h. Pick an old cycle through two good branches i,j; its midpoint w is reached from z along two length-h paths in these branches. Each such path is a shortest path (a shorter one would contradict girth), and at most one reaches w in any particular branch: two distinct length-h paths sharing their first edge give a shorter cycle. Paths in different branches to w have disjoint interiors, since any earlier intersection would contradict uniqueness of its short path from z. Thus each pair of branches reaching w gives exactly one old g-cycle through z,w in that pair.

By (3) every other good branch reaches w, since x_j(P_i)=1 for the prefix P_i from i. Let beta be the number of bad branches reaching w. For each good i, n_i(P_i)=s-2+beta by (3). Its new cycles have a fixed prefix from t_i to w of length h-1 and a remaining w-to-y path of length h. At most one such path can start through each edge at w (two distinct ones sharing the first edge give a shorter cycle). The first edge cannot be the incoming edge of P_i; nor can it be the terminal edge of any other good prefix P_j, since the saturation conclusion for P_j forbids any new cycle of G_i on that edge. The s terminal edges are distinct, and w is neither z nor y (the prefixes avoid y). Therefore only r-s edges are available and
    s-2+beta <= r-s.
This again gives 2s<=r+2. Equation (1) also gives s-2<=K. Since the number of shared physical cards is at most the number of good deletions, these bounds prove Theorem A.

If vertex cycle counts are constant D but edge counts vary, choose two cards from edges with distinct counts. In a hypothetical two-card rival the old g-cycles through deficit y persist in every regular completion: a destroyed cycle containing y and zt_i has a y-to-t_i path of length <=g-2 after deletion, impossible in G_i after adding yt_i. The new cycles through y are exactly those through yt_i. Hence D=d_H(y)+c_{G_i}(yt_i), so both chosen edge counts would coincide. A disjoint transfer permits only one good deletion as before. Thus the two cards identify G, proving the vertex-uniform ordinary consequence. This argument does not require the two-card rival H to have girth at least g.

## 5. The 4-regular link shape and odd-K obstruction

For r=4, a three-card rival has exactly three good branches and two bad branches b,c by Theorem A. At z in each G_i the local link weights are
    m_jl=a,  m_jb=m_lb=b_b,  m_jc=m_lc=b_c,  m_bc=d
for the two retained good indices j,l. Their four row sums are K. It follows b_b=b_c=b, d=a and K=a+2b. At odd girth a=0, so K is even and b=K/2>0. If K=2 and every wedge has at most one cycle, all links are simple 2-regular graphs on four vertices, i.e. 4-cycles. Then a=1 would give b=1/2, impossible (equivalently the two retained good vertices and their common bad neighbor would form a triangle in the link). Hence a=0, b=1, d=0 in this case at either parity.

We next show the small odd-girth refinements and the all-girth 4-cycle-link exclusion.

## 6. Paired tails and the equidistant frontier

Work with r=4, s=3, a=0, b=K/2>0, assuming either odd g or K=2. In the even case used here K=2 and the simple-link argument gave a=0. All old cycles through a good edge use one of the two bad return branches, b cycles per pair, and no old cycle at z uses both bad branches.

For each old cycle through good i and a bad return, take its prefix P as in Section 3, ending at w. For odd g, the old return of length h is unique. For even g, any third branch reaching midpoint w would create an old cycle between two good branches or the two bad branches, both impossible. Hence there are exactly two z-to-w geodesics, via the good and bad branches, and exactly one old cycle with this oriented prefix. In both cases (3) gives exactly one new cycle for P. It shares the segment from t_i to w with the old cycle, replacing the old length-h tail w-to-z (via the bad branch) by a length-h tail w-to-y.

The new tail is the unique shortest path from w to y in H. In fact any path of length <=h from y to w avoids z because dist_H(z,w)=h and y!=z. If it intersects the shared t_i-to-w segment before w, or is shorter than h, one obtains a y-to-t_i path shorter than g-1 in H-zt_i (take a first intersection and concatenate), contradicting the added edge in G_i. Otherwise it yields a new g-cycle with the same prefix; there is exactly one. This proves uniqueness including even girth. The old bad tail is shortest, unique at all depths <h; at depth h it is unique for odd g, and for even g there are exactly the two paths just described.

Viewed from the roots z and y to w, the two tails share only a common terminal segment: after any common vertex other than w, their remaining subpaths to w have length <g/2 and must coincide. Let v be their first common vertex, and d their common distance from their respective roots to v, 1<=d<=h. Before v the tails are disjoint. The exclusive z-path consists of vertices strictly closer to z than y, apart from v where distances agree. Indeed if a vertex x at depth q<d on the z-path were within distance q of y, concatenating a shortest y-to-x path with the x-to-v segment would give a shortest y-to-v path of length d (or a shorter one, impossible). It cannot be the unique y-to-v geodesic, since x lies outside that geodesic. Uniqueness follows from short-path uniqueness when d<h or g odd, and from the new-tail uniqueness when d=h and g even. Symmetrically every exclusive y-path vertex is strictly closer to y than z, apart from v. In the even d=h case, the two z-to-v paths are the bad tail and good prefix: neither contains an exclusive y-path vertex, since the new tail avoids the good segment before w and avoids z. This justifies that symmetry also in the only nonunique z-path case.

Thus exclusive z-tail edges and exclusive y-tail edges have disjoint supports over *all* old/new pairs: z-side edges have an endpoint strictly closer to z and no endpoint closer to y; y-side edges have the reverse property. Define L_i on H edges by summing indicators of the bad old return tails minus indicators of their paired new y-tails. Shared terminal segments cancel. L_i is independent of good i: on every H edge other than the good edges, the common shared segments cancel, so L_i(e)=c_H(e)-K by uniformity of G_i; on all good edges L_i=0, since no return tail uses one and y-tails avoid z. Because positive and negative supports are disjoint, the positive part of L_i is exactly the total incidence vector of the exclusive z-to-v paths, with no cancellations. Orienting those edges by increasing distance from z, the flow divergence at an equidistant terminal v determines the number of paths ending there. Therefore **the multiset of terminal vertices v is the same for all three good indices**, with multiplicities.

For a fixed bad branch the positive paths are uniquely determined up to depth <h. They do not merge with paths from the other bad branch even at depth h: in odd girth short-path uniqueness forbids this, and in even girth two such paths would create an old cycle through both bad branches. In particular the terminal multiset belonging to each bad branch separately is identical across the three good indices.

## 7. Excluding depth-h terminals and small odd girths

A terminal v at depth d=h equals w. By the common terminal multiset, all three good branches have an old cycle with a prefix ending at this v. In even girth this is impossible because two good z-to-v geodesics make an old cycle through two good branches. In odd girth the three predecessors of v on the oriented good prefixes are distinct (each has a unique length-h path from z in its good branch). They are also different from the predecessor of v on the bad tail, since each good prefix and bad tail form a simple cycle. The first edge of the y-tail at v cannot go to any of these three good predecessors, because each paired new cycle is simple and the common y-tail unique. Since d=h, the bad-tail and y-tail first edges at v differ. This gives five distinct neighbors of v, impossible at degree four. Thus every terminal has
    1 <= d <= h-1.                                    (4)

For odd g=3 this is impossible. For g=5, h=2 and every terminal has depth one, so each used bad neighbor t_b is adjacent to y as well as z. Both bad branches are used; the two common neighbors of z,y give a 4-cycle, contrary to girth at least 5 in H.

For g=7, h=3, each terminal gives a simple z-to-y path of length 2d<=4, via its bad branch. Two distinct bad branches are used, so if one had d=1, their paths would yield a cycle of length at most 2+4=6, impossible. Every terminal has d=2. For each bad branch there is at most one such z-to-y path: two distinct length-four paths sharing their first edge would yield a cycle of length at most six. Thus the terminal vertex v is fixed within each bad branch. The common suffix to w has length h-d=1. There are at most two choices of w, since v already has its two distinct rootward neighbors. For each good i and each such w, at most one old cycle uses that bad return and has a prefix ending at w: two distinct good prefixes of length h+1=4 sharing the first edge give two distinct paths of length three from t_i to w, impossible by short-path uniqueness. Hence b<=2 and K=2b<=4, excluding K>=6. This completes the small odd-girth assertions.

## 8. Simple 4-cycle links, arbitrary girth

Assume every wedge has at most one shortest cycle and K=2, so a=0 and b=1 as proved above. For each fixed bad branch there is exactly one old cycle for each good index. Their terminal vertex v must be the same, by Section 6. By (4), the shared suffix from v to w has positive length. At v, the two rootward edges (toward z and y) are distinct. Each of the three old cycles uses at v the z-rootward edge together with a suffix edge, which must differ from both rootward edges. There are at most two such suffix edges at degree four. Two of the three cycles therefore use the same wedge at v. Choose the completion deleting the third good edge; both those cycles persist, and their shared wedge lies in at least two g-cycles. This contradicts the assumed wedge bound one. Hence no three-card rival exists.

For K=2 every weighted link is a loopless integral weighted graph on four vertices with all row sums two. It is either a simple 4-cycle or two disjoint edges each of weight two: a doubled edge saturates its two endpoints and forces the other pair doubled; otherwise the graph is a simple 2-regular graph on four vertices. The same argument therefore says any three-card rival forces a doubled matching link somewhere in the target.

## 9. Scope

All arguments are analytic; none assumes that local link patterns are realizable, connectedness, vertex transitivity, or bounds on graph order. Theorem A is a uniform improvement of the general degree-transfer bound for edge-girth-regular targets. Theorem B and Theorem C provide genuine additional three-card subclasses beyond constant positive wedge counts, particularly in valency four and at odd girth. No unrestricted Ross Q3/Q4 solution is claimed. Remaining directions include nonuniform vertex and edge cycle counts, even-girth edge-uniform valency four with nonsimple links, and ordinary reconstruction for the surviving adversarial cases. Independent review requested; external novelty/priority not yet established.
