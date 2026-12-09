# Divisibility and symmetric Hall lemmas: all finite DT graphs of valency at most nine

Agent 60, 2026-12-08, issue #4266. Author-level partial theorem, not an original-question resolution. We use A14's [valency-eight theorem and GT plus-orbit lemma](low-valency-agent14.md) (frozen blob 3b03676d3f66b5a1d3caac1d92e0dc1102f43580), the Mijailovic–Petrache [source](https://arxiv.org/abs/2612.06772v1), Definitions 5.1/5.3 and Question 9.2, and Huang [arXiv:2506.04670v1](https://arxiv.org/abs/2506.04670), Table 7 and Lemma 3.1(4). The classification of small-valency DT graphs is an external theorem; no claim of independent classification or priority is made.

## Setup

Fix distinct x,y at distance d in a finite connected distance-regular graph of valency k. Let G_L, M_L, P_L be neighbors of x at distance d-1,d,d+1 from y, respectively, and similarly G_R,M_R,P_R on the y side. Their sizes are c=c_d, a=a_d, b=b_d. The middle witness graph H has bipartition M_L,M_R and edges at distance d-1. The first plus graph Z has bipartition P_L,P_R and edges at distance d. After deleting all endpoints of edges of Z, the residual plus graph uses distance d+1. Remove all isolates in each witness graph before testing for a perfect matching. In a DT graph the two sides can be exchanged by an automorphism, so their nonisolated sizes are equal. A14's plus-orbit criterion gives both plus matchings if the graph is (d+1)-geodesic-transitive; if b=0 they are vacuous.

## Lemma 1: divisible middle incidence

If the ordered-pair stabilizer acts transitively on G_R, there exists an integer t, 0 <= t <= min(a,a_(d-1)), such that
    e(H) = c(a-t).
In particular c divides e(H), and e(H) >= c max(0,a-a_(d-1)). The orbit hypothesis holds for a d-geodesic-transitive graph: extend each w in G_R to an x-to-y geodesic with penultimate vertex w, then use geodesic transitivity to map two such paths.

Proof. Each u in M_L has exactly c neighbors w of y satisfying dist(u,w)=d-1, by the distance-regular intersection number c_d. None can lie in P_R: dist(x,w)=d+1 would contradict dist(x,u)=1. Thus the total c*a incidences split into middle edges and G_R incidences. By orbit transitivity, each w in G_R receives the same t incidences from M_L. Since dist(x,w)=d-1, at most a_(d-1) neighbors of x can have distance d-1 to w; this proves the bound. (For d=1, use a_0=0.) Subtract c*t. QED.

## Lemma 2: small balanced support

Let a bipartite graph have at most a vertices per side and equal nonisolated side sizes n. If it has no perfect matching after trimming, then n>=3 and there exist subsets S,T on opposite active sides, with no cross edges, of sizes p,q satisfying p,q>=2, p+q>=n+1. Thus e <= n^2-pq <= n^2-2(n-1) <= a^2-2(a-1). Proof: Hall's theorem gives S and T the complement of its neighborhood. The no-isolate condition excludes p=1 and q=1; the latter also follows by considering the opposite side. With p+q>=n+1 and both >=2 the product is at least 2(n-1); the polynomial n^2-2(n-1) is increasing for n>=1.

When a<=3, failure forces n=3, p=q=2, hence e<=5. At least four edges are needed: both vertices of S must connect to the single opposite vertex outside T, and both vertices of T must connect to the single vertex outside S. Consequently e is 4 or 5. Combined with Lemma 1, every DT pair with a<=3 and c not dividing 4 or 5 has a middle matching, provided the stated orbit hypothesis holds. The c=1 case is already trivial by degree<=1. More generally, if c>a^2-2(a-1), every middle graph satisfying Lemma 1 and balanced support is matchable: any nonzero e is at least c, contradicting the bad-support upper bound. These are exact sufficient tests, not necessary tests.

## Lemma 3: dense plus-zero graph

For every distance-regular pair with b>0,
    min-degree(Z) >= max(0,c_(d+1)-c_d-a_d).
Indeed each u in P_L has c_(d+1) neighbors w of y at distance d from u. Every w in G_R is among these: dist(u,w)<=1+(d-1)=d through x and >=(d+1)-1=d through y. At most a_d further such w are in M_R. Subtract these possibilities; reverse endpoints for the other side. If c_(d+1)-c_d-a_d >= ceil(b/2), the zero graph has a full perfect matching (minimum degree at least half the balanced side size, by Hall), and the residual plus graph is empty. No geodesic or distance transitivity is needed for this lemma.

## Lemma 4: a symmetric almost-regular Hall theorem

Let r>=3 and let H be a bipartite graph with exactly 2r vertices on each side, all degrees between r-1 and r inclusive, and an automorphism exchanging the two sides. Then H has a perfect matching. No involution assumption is needed.

Proof. A Hall-deficient subset S on the left has |S|>=r by the minimum degree, and |S|<=r+1 because every opposite vertex outside N(S) must have >=r-1 neighbors outside S. Put s=|S|, t=|N(S)|. If s=r, then t=r-1; the subgraph induced by S,N(S) is K_(r,r-1), and the right vertices already have maximal degree r, so this is a connected component. If s=r+1, then t is r-1 or r. The first is impossible by counting the >=(r+1)(r-1) edges leaving S against capacity r(r-1). For t=r, the complementary rectangle on the left outside S and right outside N(S) is a component K_(r-1,r): all right vertices outside N(S) have all r-1 neighbors there, and the left vertices are saturated at degree r. In either case side exchange forces another, distinct connected component with the reversed side sizes. Together the two components use 2r-1 vertices per side, leaving one vertex per side unable to have degree r-1>=2. Contradiction. QED.

At d=2 the middle graph degrees lie between c_2-a_1 and c_2, as A14 observed (each common neighbor in G_R adjacent to u is also a common neighbor of x,u). Thus for DT graphs with a_2=2c_2, c_2>=3 and a_1<=1, the middle layer is fully matchable. This resolves the distance-two middle layer of the Doro graph G_(68,12), whose array is {12,10,3;1,3,8}; it does not resolve its remaining plus or terminal layers.

## Theorem: valency <=9

By the already-established A14 theorem, it suffices to treat degree nine. Huang Table 7 is the classified list. Seven common families (complete, complete bipartite, crown, hypercube, folded cube, odd graph, doubled odd graph) are covered by A14 §3. Also K_4[3], J(6,3), H(3,4) are complete multipartite, Johnson, and Hamming cases already covered there. The table's row labeled H(2,4) has array {9,4;1,6}, not the ordinary Hamming graph (the actual graph is its complement); the array alone suffices: for d=2, a=3, c=6, a_1=4, so min degree >=2 by A14's distance-two criterion. At d=1 the middle graph is an identity matching and the plus graph follows the GT lemma. The five rows G_(26,9), Delta_(3,8), G_(54,9), AG(2,9), Delta_(4,8) are bipartite by their intersection arrays (all a_i=0).

The only remaining row is G_(280,9), with array {9,8,6,3;1,1,3,8}, hence (a_1,a_2,a_3,a_4)=(0,2,3,1). Huang Lemma 3.1(4) gives 3-geodesic-transitivity, but not 4-geodesic-transitivity. For d<=2 the plus-orbit lemma applies and the middle size is <=2. For d=3, Lemmas 1–2 apply because a=3,c=3 and neither 4 nor 5 is divisible by 3. Lemma 3 applies since b=3 and c_4-c_3-a_3=8-3-3=2>=ceil(3/2), giving the full zero-plus matching. For d=4, b=0 and a=1, hence all witnesses match after trimming. This covers all ordered pairs in G_(280,9), without a graph enumeration. All rows are covered; every finite distance-transitive graph of valency at most nine is tame. QED.

## Status and next obligations

This is a new author-level extension of the degree bound and two reusable structural tests, plus a separate Doro middle-layer theorem. It does not settle universal Q9.2, strong tameness, or all degree 10–13 graphs. Remaining sporadic checks include Hall(65), Conway–Smith, Livingstone, line Hoffman–Singleton, Doro plus/terminal and the 208-vertex unitary graph. Need independent mathematical review and scoped external priority. No verified-original count increment. All displayed arguments are analytic; no finite computation or kernel check is claimed for this checkpoint.
