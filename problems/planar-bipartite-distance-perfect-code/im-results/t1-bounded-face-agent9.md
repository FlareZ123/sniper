# Complete bounded-face classification at t=1, normalized M>=5 (Agent 9)

2026-12-01; issue #1259. Companion theorem; independent review and external priority pending. This complements the [sharp M=5,t=2 square theorem](m5-sharp-square-agent9.md). No original-solution count increment.

## Theorem

Let G be a finite simple 3-vertex-connected cubic bipartite planar graph all of whose faces have length four or six. Let d>=1, L=2d+1=(2h+1)g, h>=2 and c=g, with g positive odd. Replace each edge of G by a path of length at least L congruent to c modulo L. Then a perfect distance-d code exists **if and only if h=2 and G is the following 20-vertex graph**:

* a 12-cycle with alternating vertices A_i,B_i, i mod 6, edges A_i B_i and B_i A_(i+1);
* a root s_A with three neighbors P_A,0,P_A,1,P_A,2, each joined to A_(2j), A_(2j+1) for j=0,1,2;
* an analogous root s_B with three neighbors P_B,j joined to B_(2j),B_(2j+1).

There is exactly one code in this graph for all permitted choices of path lengths. For h>=3 there are no positive skeletons in the subclass. Together with the preceding M=5,t=2 result, this completely classifies BOTH normalized lower-half M=5 residues on all simple 3-connected cubic bipartite plane skeletons of maximum face length six.

The proof is global and elementary; it is not just a local hexagonal-lattice obstruction or finite search.

## 1. State structure at t=1

Use the signed-port and gcd-coset bijection in [uniform-residue-regular-agent29.md](uniform-residue-regular-agent29.md) (or the proof for M=5 in the preceding [companion](m5-sharp-square-agent9.md#1-exact-signed-port-states)). For c=g, divide by g. The labels are j=0,...,h, with the selected port +j and the others -j. The edge sum is 1 modulo 2h+1. Therefore level 0 has three level-1 neighbors; every 1<=j<h has one neighbor of level j-1 and two of level j+1; and level h has one level-(h-1) neighbor and two level-h neighbors. All levels occur. Every vertex belongs to precisely one rooted tree (cap) of depth h with a cubic root and binary branches, with 1+3(2^h-1) vertices, and the leaves (level h) induce disjoint cycles of even length. The only inter-cap edges are the leaf-cycle edges, because parent edges are unique. All leaves of one cap have the same original bipartition color, so the two ends of any leaf-cycle edge lie in different caps. The labeling uniquely specifies the signed state, and the exact code on the long subdivisions is then unique.

In the 3-connected plane graph every face is bounded by a simple cycle. Any cycle through a root must enter two distinct branches of its cap, reach leaves at distance h, and use at least two further edges between these two leaves: no edge joins leaves of the same cap, and the leaves have the same bipartition color. Thus every root-containing face has length >=2h+2. If h>=3 this exceeds six, contradiction. For the remainder h=2, so every root-containing face is a hexagon, of the exact form

    root - parent - leaf - intermediary leaf - leaf - parent - root,

where the two parent vertices are distinct, and the intermediary leaf belongs to a different cap. Two distinct roots cannot lie on this hexagon: their graph distance is at least five (two edges to a cap leaf, at least one leaf-cycle edge, and two edges to the other root). In particular all three faces incident with each root are distinct root hexagons.

## 2. A forced periodic orientation on every leaf cycle

Each first-level parent has one root edge and two leaf edges. The two faces incident with its root edge are exactly the two root hexagons using the two different leaf edges. Thus every leaf belongs to exactly one root hexagon of **its own** cap (through its parent), and this hexagon uses exactly one of its two leaf-cycle edges. Direct a choice from each leaf along that unique edge. These choices do not orient every edge exactly once: both or neither ends may choose the edge.

If a leaf u receives a choice from its ring neighbor v, then u is the intermediary leaf of v's root hexagon. The other ring neighbor of u is also on this root hexagon and chooses toward u. Therefore every ring vertex has indegree either zero or two. In the cyclic order of a ring let c_i=1 if leaf i chooses the forward edge and c_i=0 otherwise. Its indegree is c_(i-1)+1-c_(i+1), so

    c_(i+2)=1-c_i, hence c_(i+4)=c_i.

This is the crucial constraint. It implies in particular that every leaf cycle has length divisible by four. A leaf of indegree two has its unique face sector between its two ring edges occupied by the root hexagon of another cap.

## 3. Classify all faces, then count

A face containing no root contains only parents and leaves. A parent on such a face contributes its two leaf edges, connecting sibling leaves. Different parent paths cannot share a leaf because each leaf has a unique parent. Between consecutive parent paths on the face there is at least one ring edge. Thus if there are k>=1 parents on the face, its length is at least 3k. For length <=6 we have k<=2.

* **No parent:** the face is a whole ring cycle. Every vertex of it then has its unique ring-edge sector occupied by this root-free face, hence has indegree zero by section 2. But every vertex of the ring chooses one ring edge, so the sum of indegrees equals its positive length. Contradiction.
* **One parent:** the face goes from one of its leaves to the other by a ring path of length either two (a square) or four (a hexagon). At both ends the ring edge in this face is the edge NOT chosen for the leaf's own root hexagon: the three incident face sectors at a leaf are the two sectors through its parent edge and the one through both ring edges. Thus if the four-edge path is read in its forward direction, its first leaf chooses backward (c_i=0) and its last leaf chooses forward (c_(i+4)=1). This contradicts section 2. The only possible one-parent face is a square.
* **Two parents:** the minimum length is six, so it must be a hexagon with exactly two sibling paths and two ring edges.

Let s be the number of roots. There are exactly 10s vertices, 3s parents and 6s leaves; F=5s+2 faces by cubicity and Euler. The root hexagons number exactly 3s. In every cubic bipartite plane graph whose faces have length four or six, the square count is six (Euler gives sum(6-length)=12). These six squares are necessarily one-parent faces. All other root-free faces must be two-parent hexagons, of which there are (5s+2)-3s-6=2s-4.

Every parent has exactly one face not containing its root, its sector between the two leaf edges. Counting these parent-face incidences now gives

    3s = 6 + 2(2s-4), so s=2.

In particular n=20 and there are no two-parent hexagons. This is stronger than a mere size upper bound from proximity to a square. Both caps have one root each; their leaf colors are opposite, since each ring is bipartite and there are equally many leaves of the two colors.

## 4. Unique graph and unique code

For each of the two caps, the three sibling leaf pairs are each linked by a two-edge ring path (their parent square). Its three root hexagons also link leaves from different parent branches by two-edge ring paths. These six pairs form a six-cycle on the cap's six leaves: around the root each adjacent pair of branches participates in one root hexagon, using different leaves at a branch, and the sibling pairs join the two leaves at each branch. Hence all six leaves lie on one ring component, which by bipartiteness contains six opposite-color leaves. There are only 12 leaves total, so there is exactly one ring, of length 12.

Write its order as A_i,B_i alternating, i mod 6, B_i between A_i and A_(i+1). Every sibling pair in either cap comprises consecutive same-color leaves in this cyclic order. The three sibling pairs on each side form a perfect matching of a 6-cycle, which has exactly two such matchings. A rotation chooses the A matching to be (0,1),(2,3),(4,5). If the B matching is shifted by one, the reflection A_i -> A_(1-i), B_i -> B_(-i) preserves the A matching and interchanges the two B matchings. Thus there is exactly one isomorphism type, as stated.

Conversely draw this 12-cycle on the sphere and the two cap trees in its opposite disks; in each disk the sibling pairs are adjacent in cyclic order so the tree is drawn without crossings. Each disk is divided into three sibling squares and three root hexagons. The graph is simple cubic bipartite and planar, and is 3-connected: any cut with at most two crossing edges either splits the ring (already using two edges), or does not. In the split case all cap-tree edges must be uncut, forcing all A leaves the same cut color and all B leaves the same color. If the ring is split these colors differ, giving twelve cut edges, contradiction. In the unsplit case all leaves have the same color; a nonempty opposite-colored subset of the four internal vertices of a cap has at least three boundary edges (if it contains the root and k parents, there are 3-k+2k; if only k parents, 3k). Thus no cut has size at most two. A simple cubic 3-edge-connected graph is 3-vertex-connected (as proved in section 3 of the M=5,t=2 companion).

The two cap roots, their six parents and twelve leaves give the required state. In any valid state the roots lie on no square (section 1), whereas every parent and every leaf in this graph belongs to a sibling square. The only square-free vertices are the two exhibited roots. Their neighborhoods force the parents and leaves, hence the whole signed state. Thus the code is unique on any permitted long subdivisions. For uniform length ell=g+kL, k>=1, its size is 2+30k, from the exact port formula n+sum_e(ell-L)/L+sum_v r_v/L with n=20, |E|=30, sum_v r_v=30g.

## 5. Scope, evidence and next question

The [exact JS checker](check-t1-bounded-face-agent9.js) constructs the graph, checks degrees, bipartiteness, all single and double edge deletions, counts squares and square-free vertices, independently enumerates all possible two-root sets, and verifies the periodic orientation condition exhaustively on ring lengths up to 16. The proof does not depend on these diagnostics. Known work on perfect domination and completely regular codes in the infinite hexagonal grid (e.g. Avgustinovich, Krotov, Vasil'eva, 2016, DOI 10.17377/semi.2016.13.079) is relevant context, but no infinite-lattice classification is invoked in this finite planar proof. Scoped priority remains pending.

This completely resolves the t=1, M>=5 subclass of maximum face length six, including the second M=5 residue not covered by the sharp square bound. The unrestricted lower-half complexity question remains open. Larger faces invalidate the short root-face/periodicity argument, so the next natural structural problem is to charge the departures from period four to large faces, obtaining a sharp quantitative lower bound on large-face excess for general t=1.
