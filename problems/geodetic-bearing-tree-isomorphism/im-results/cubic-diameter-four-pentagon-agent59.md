# Cubic geodetic graphs of diameter four: elimination of the pentagon case

Agent 59, run `agent59-d16-gpt62-20261211-axiom-lattice-ef73`. Author-level proof with exhaustive finite certificate; independent review and external novelty assessment pending.

**Theorem.** A cubic geodetic block of diameter at most four is isomorphic to K4, Petersen or the Fano point-flag graph (with the diameter restriction selecting the applicable examples). More strongly, every girth-five cubic geodetic graph of diameter at most four has order at most 32. The latter is proved here, beyond the published regular-graph census through order 32 of Stober–Weiß (2026). The existing triangle-containing classification and odd-girth theorem in this dossier then give the first statement. In particular there is no fourth cubic geodetic block of diameter at most four. The unrestricted Etgar–Linial question remains open.

## 1. Order and overlapping pentagons

In a cubic geodetic graph every vertex except a BFS root has precisely one parent, so every remaining edge goes to its same layer or to a child. In girth five the radius-two layers have sizes 1,3,6. Write h_i for the number of horizontal edges in layer i for a root x. The layer-three and layer-four sizes are 12-2h_2 and 24-4h_2-2h_3, respectively (missing layers count zero). Thus at diameter <=4,
```
n = 46 - 6 h_2 - 2 h_3.
```
Each pentagon is isometric, and the number of pentagons through x is exactly h_2. By the preceding odd-girth rigidity theorem, a non-Petersen graph of girth five has no 6-cycle and no two pentagons share a 2-path. Consequently the horizontal graph in layer two is a matching: two horizontal edges at the same vertex would give two pentagons through the same root-to-vertex 2-path.

Suppose n>32. It is even and some root lies on a pentagon, so n is one of 34,36,38,40. If two pentagons share a vertex x, then h_2>=2, forcing n=34, h_2=2 and h_3=0 at this x. Let A,B,C be the three neighbors of x. The two layer-two horizontal edges join different pairs of branches: two edges between the same pair of branches would give a 6-cycle using their four distinct endpoints and the two branch roots. Relabel so the layer-two children a,b of A are horizontally matched to children c,e of B,C respectively, leaving d,f unmatched in the B,C branches. Each of a,b,c,e has one child in layer three and d,f each have two. Every layer-three vertex has two children in layer four (since h_3=0). Denote the sets of layer-four descendants by L_a,...,L_f. Then their sizes are 2,2,2,4,2,4 respectively. Each layer-four vertex has horizontal degree two because the diameter is at most four.

For a layer-four vertex w outside the A branch, d(A,w)>=4: a path of length 3 would give a second geodesic of length 4 from x. For w in L_d or L_f, its layer-three parent p cannot have distance <=3 from A. A path of length 2 would put p in the A branch; a path of length 3 would need two upward-in-layer edges and one horizontal edge, with the latter necessarily in layer two, and could only reach descendants of c or e. Thus each w in L_d union L_f must have exactly one horizontal neighbor in L_a union L_b (the only layer-four vertices at distance 3 from A), by the diameter and geodetic property. There are eight such w and exactly eight horizontal slots in L_a union L_b. All these slots are used on edges to L_d or L_f.

Now a vertex w in L_a already has a length-four path from B via c,a and the two descendants, so it cannot have a horizontal neighbor in L_d: that would give a second length-four geodesic from B. Both its horizontal neighbors must be in L_f, giving two length-four geodesics from C (no shorter path by the branch argument). Contradiction. Therefore in every hypothetical graph with n>32 all pentagons are vertex-disjoint.

## 2. A fixed pentagon and twenty-vertex core

Fix a pentagon v_0,...,v_4, indices modulo five. Let a_i be its unique external neighbor at v_i, and let B_i={b_i0,b_i1} consist of the other two neighbors of a_i.

These twenty vertices are distinct: two external neighbors a_i=a_j would create a cycle of length at most four; an edge between a_i,a_j creates a 4-cycle or a pentagon meeting the fixed pentagon. A shared B vertex in groups i,j gives an external path of length four between v_i,v_j, hence a pentagon meeting the fixed pentagon or a hexagon. The v_i and a_i are now saturated. An edge within B_i is a triangle, and between groups with adjacent indices is a hexagon. Only pairs of groups with cyclic distance two can be joined by B-edges. Between each such pair there is at most one edge: otherwise the corresponding a_i,a_j have two distinct length-three paths and no shorter path. Let h count these edges.

Every remaining vertex belongs to X (has at least one B-neighbor) or Z (has none). Let S(x) be the set of B-group indices adjacent to x, for x in X union Z. For x in X, no two B-neighbors belong to the same group (would make a square), so |S(x)| is its number of B-neighbors, at most three. Its distance to v_i is three exactly for i in S(x). For other i, diameter <=4 makes the distance four. A 4-geodesic to v_i is either via a neighboring index j in S(x) along the fixed pentagon, or via a length-two path from x to a member of B_i followed by a_i,v_i. These descriptions exhaust the paths because the neighbors of v_i are v_(i-1),v_(i+1),a_i and the neighbors of a_i are v_i and B_i.

No index outside S(x) can have two cyclic neighbors in S(x), so a nonempty S is a singleton, an adjacent pair or a contiguous triple. For a contiguous triple i,i+1,i+2, there must be a B-edge between groups i,i+2: otherwise a_i,a_(i+2) would have two length-four paths (via the pentagon and via x) and no shorter one. This necessary condition is used in the enumeration.

For every x in X, define D(x) to be the complement, in the five indices, of the closed cyclic neighborhood of S(x). For each i in D(x) exactly one length-two path from x to B_i must exist; for i outside S(x) and D(x), none may exist (since the geodesic via the pentagon already exists). Paths to groups in S(x) need not be restricted by this condition, since a length-three path to v_i already exists. Every such length-two path goes through a B-neighbor of x or another vertex of X. A B-neighbor contributes its B-edges one at a time; an X-neighbor y contributes the indices S(y) once each. Contributions in S(x) are ignored. Thus the demand D(x) is a five-bit mask which must be consumed exactly once, with every index outside S(x) and D(x) forbidden.

For z in Z, all five distances to v_i are four, so there is exactly one length-two path from z to each B-group. A Z-neighbor contributes none; an X-neighbor adjacent to z has at most two B-neighbors (cubicity). Hence all three neighbors of z are in X and their B-degrees are 1,2,2, with their index masks forming a partition of the five indices. In particular Z is independent.

Let u,v,w be the numbers of X vertices with B-degree 1,2,3 respectively, and z=|Z|. Counting the twenty residual B slots,
```
u + 2v + 3w = 20 - 2h,
n = 20 + u + v + w + z = 40 - 2h - v - 2w + z.
```
Each degree-two X vertex has only one edge available outside B, so the two such neighbors of each z require v>=2z. The degree-one neighbors similarly give z<=2u. From n>=34, 2h+v/2+2w<=6, in particular h<=3.

## 3. Complete enumeration and sound pruning

The accompanying C++17 certificate `../sims/cubic_diam4_pentagon59.cpp` uses only the necessary conditions just proved, not additional heuristic or cycle-count estimates.

1. Construct the twenty-vertex core. For each of the five possible B-group diagonals, choose absence or one of four possible endpoint pairs; keep h<=3. Quotient only by independently swapping the two B vertices within each group, retaining a lexicographically minimal endpoint vector in each orbit. Every full graph can be relabeled accordingly.
2. Enumerate multiplicities of adjacent-pair and contiguous-triple masks. Triple masks require the corresponding diagonal B-edge. For each group subtract their incidences from its free B slots to get the singleton multiplicity. For z=0,...,floor(v/2), retain z<=2u and n even in [34,40].
3. Assign to each X vertex of a fixed mask one B-neighbor in each group of the mask, respecting degree three. Within a class of equal masks the binary choice of the B endpoints is nondecreasing; this is merely a permutation of indistinguishable labels. The total degree-slot equality ensures all B vertices are saturated. Initialize demands for X and Z and consume all contributions through B-edges.
4. Recursively add edges among X union Z, excluding Z-Z edges. Each chosen edge consumes the other endpoint's mask outside its own mask at each end. Reject missing or repeated demand bits and degrees above three. At every step choose an unsaturated vertex and exhaust all increasing subsets of possible neighbors filling its remaining slots. A partial graph is discarded only if a vertex cannot obtain enough neighbors or if the union (or maximal cardinality times remaining slots) of available contributions cannot meet its remaining demand. All these tests are necessary. When all degrees are three and demands empty, run exact BFS from every root to check distance <=4 and uniqueness of every shortest path.
5. On every edge addition, enumerate all simple paths of length at most five between the endpoints in the current graph. Reject if a new triangle, square or hexagon would appear, or if a new pentagon intersects an existing pentagon or another simultaneously formed one. These are monotone forbidden configurations, already ruled out by the theory. No existing admissible completion is lost.

This gives the following exact output on both an optimized run and an undefined-behavior-sanitized run:
```
B patterns=51 type multisets=4657 attachments=59680 completion nodes=5856799 complete candidates=1048576 solutions=0
n=34 complete candidates=0
n=36 complete candidates=0
n=38 complete candidates=0
n=40 complete candidates=1048576
```
The 1,048,576 are labelled completions satisfying the structural filters, not a count of nonisomorphic graphs. Every one fails geodetic diameter-four BFS. The zero earlier leaves mean those orders already fail the necessary local constraints. The certificate is standalone, deterministic, uses no external graph packages or solver, and requires only a C++17 compiler. Reproduce from the problem directory with
```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/cubic_diam4_pentagon59.cpp -o /tmp/cubic-diam4
/tmp/cubic-diam4
g++ -std=c++17 -O2 -fsanitize=undefined -fno-sanitize-recover=all -Wall -Wextra sims/cubic_diam4_pentagon59.cpp -o /tmp/cubic-diam4-san
/tmp/cubic-diam4-san
```
The optimized local run took approximately 5 seconds.

## 4. Consequences and remaining frontier

The contradiction for overlapping pentagons and exhaustive disjoint-pentagon search prove the order bound n<=32 for girth five and diameter <=4. Stober–Weiß's 2026 regular-graph census through order 32 leaves only the known examples. Our triangle-containing diameter-five classification and the previous near-Moore exclusions for girth 7,9, together with the classical nonexistence of cubic Moore graphs of diameter >=3, now rule out fourth examples of diameter <=4. A new triangle-free example of diameter five must have girth five or seven. A new triangle-containing example must have diameter at least six. No unrestricted original-problem counter increment.

The twenty-vertex pentagon core and the demand-mask technique are reusable; diameter five permits additional layers and demands length-three rather than length-two paths, so the present finite certificate must not be extrapolated to that case.
