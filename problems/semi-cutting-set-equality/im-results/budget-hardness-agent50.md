# Budget-parameter hardness of minimum semi-cutting sets, with ten terminals

**Status.** Candidate proved companion theorem (Agent50, 2026-12-03); independent review and external-priority assessment pending. This settles the budget-only FPT question negatively under the usual `FPT != W[1]` assumption, not the original equality characterization in Bosek–Serra–Vena, arXiv:2611.20287v1. It is not a new unconditional verified-count increment for that source.

## The theorem

Let **SemiCut** ask whether a finite connected simple unweighted undirected graph G with terminal set T has an edge set F of size at most b such that d_{G-F}(s,t)>d_G(s,t) for every distinct s,t in T (infinity permitted). Equivalently, F meets every original shortest terminal-to-terminal path.

**Theorem.** SemiCut is W[1]-hard parameterized by b, even for exactly ten terminals in a bipartite 2-degenerate graph. For every fixed g, the same statement holds with girth at least g. Under ETH there is no algorithm of time f(b) N^{o(b/log b)}, where N is the number of vertices and f is arbitrary computable. The reduction has budget `b=13m+40`, where m is the edge count of the pattern in Partitioned Subgraph Isomorphism (PSI).

We use the standard W[1]-hardness and ETH lower bound for PSI parameterized by the number m of pattern edges (Marx's result, stated as Theorem 1.4 in Pilipczuk–Wahlström, *Directed multicut is W[1]-hard, even for four terminal pairs*, arXiv:1507.02178v3; ACM TOCT 2018, DOI 10.1145/3201775). The latter paper's path-and-grid construction for **directed reachability** motivates the arrangement of selection paths. That construction does not transfer by forgetting directions: shortcuts destroy the desired geodesic families. The split-cell gadget, explicit two-potential distance proof, endpoint aggregation, and conversion to an all-pairs unweighted edge-deletion problem below supply the missing steps.

## 1. Input, length/cost macrograph, and parameters

The PSI pattern H has vertex set [k], m>=1 edges, and no isolated vertices. The host has color classes V_i={v_{i,1},...,v_{i,n}} of equal size n>=1 (padding with isolated vertices is harmless). A solution is a tuple phi in [n]^k such that v_{i,phi_i}v_{j,phi_j} is a host edge whenever ij is a pattern edge. Empty classes or edgeless patterns can be decided directly.

First construct a finite undirected **macrograph** with each logical edge assigned two independent positive integers: length ell, and deletion cost c. Distances use lengths; deletion budget uses costs. Set

* B=13m+40, P=B+1 (protected cost);
* C=100(n+1), H0=8n-6, A=C+1-H0/2=C-4n+4;
* L=10(C+2n+1), Q=2L-2.

Every length is even and at least 2. A protected edge of cost P cannot be deleted in a solution of cost <=B. All edges mentioned below are distinct; intermediate vertices of distinct paths/gadgets are distinct unless an explicit attachment is specified.

### Selection paths and consistency links

For each i construct Z_i on vertices Z_i[0],...,Z_i[n], with each consecutive edge of length 2 and cost 2 deg_H(i). For every oriented pattern edge (i,j) (both orientations of each edge), construct two analogous paths X_ij,Y_ij, with consecutive edges of length 2 and cost 2. Call these 4m+k paths the selection paths. For each a=0,...,n join X_ij[a] to Z_i[a], and Z_i[a] to Y_ij[a], by protected edges of length C. There are no other consistency links.

### A split-cell grid per unordered pattern edge ij, i<j

Make two vertices U_ab,V_ab for every (a,b) in [n]^2. The cell edge U_ab--V_ab has length 2 and cost 1 if v_{i,a}v_{j,b} is a host edge, protected cost P otherwise. Add protected edges of length 6 from V_ab to U_{a,b+1} (b<n) and from V_ab to U_{a+1,b} (a<n). These are undirected edges; the notation does not prescribe orientation.

For every a=1,...,n attach X_ij[a] to U_{a,1}, and V_{a,n} to Y_ij[a-1], via protected length-A edges. For every b=1,...,n attach X_ji[b] to U_{1,b}, and V_{n,b} to Y_ji[b-1], via protected length-A edges. The row traversal from U_{a,1} to V_{a,n} has length H0: n cell edges and n-1 between-cell edges. Column traversal has the same length. Each row/column pair shares exactly the cell edge at its intersection.

### Five pairs of new terminals

Introduce ten distinct vertices S_r,T_r, r=0,1,2,+,-. All terminal attachments have length L and protected cost P. For each pair attach S_r and T_r to the respective listed endpoint sets (one attachment to every member, no others).

| r | S_r attaches to | T_r attaches to |
|---|---|---|
| 0 | index 0 of every selection path | index n of every selection path |
| 1 | X_ij[0] for all oriented edges | Z_i[n] for all i |
| 2 | Z_i[0] for all i | Y_ij[n] for all oriented edges |
| + | X_ij[n] for i<j | Y_ij[0] for i<j |
| - | X_ij[n] for i>j | Y_ij[0] for i>j |

We call these five pairs designated pairs. For **every** other unordered pair of the ten terminal vertices, add a direct logical edge of length Q and cost 1, called a shortcut. There are binom(10,2)-5=40 shortcuts. This finishes the macrograph; all ten vertices form the terminal set, with no restriction on the pairs to be semi-cut. In particular the construction does not rely on a prescribed-pairs variant of SemiCut. The macrograph is connected even if the pattern has multiple components, since terminal attachments/shortcuts join them and every gadget joins selection paths.

## 2. Exact original geodesic families

All statements in this section concern the graph *before* deletion, so the costs and host adjacency matrix have no bearing on the distance proofs.

**Grid lemma.** The shortest row-end path from U_{a,1} to V_{b,n} inside a split grid has length at least H0+4|a-b|. If a=b, equality H0 is attained only by the straight row path. Symmetrically for column ends.

Proof: Give U_{a,b} horizontal potential 8(b-1) and V_{a,b} potential 8(b-1)+2. Across a cell edge the forward potential gain equals its length 2, and across a forward horizontal intercell edge the gain equals its length 6. Across any vertical intercell edge the absolute change is only 2, hence traversing it incurs slack (length minus signed potential change) at least 4. Every edge in either direction has nonnegative slack. A path from row a to row b uses at least |a-b| vertical edges. Telescoping the potential gives the bound. Equality H0 forces no vertical edges and strictly increasing horizontal potential, hence is the straight row path. For columns exchange coordinates. QED.

**Core lemma.** Delete all ten terminals and their incident logical edges, leaving the core. The least distances between the endpoint sets listed in the table are:

* r=0: 2n, and the paths attaining it are exactly full individual selection paths.
* r=1: C+2n, and the paths attaining it traverse X_ij from 0 to a, one consistency link X_ij[a]--Z_i[a], then Z_i from a to n, for all (i,j) and a=0,...,n.
* r=2: C+2n, and the paths attaining it similarly traverse Z_i from 0 to a, link to Y_ij[a], then Y_ij to n.
* r=+ or -: 2C+2n. There are precisely two kinds of paths attaining it:
  1. X_ij from n to a, link to Z_i[a], descend along Z_i to b<=a, link to Y_ij'[b] and descend to 0; both (i,j),(i,j') have the orientation of r; a,b in {0,...,n}.
  2. X_ij from n to a, grid access, straight row (if i<j) or column (if i>j) a of the ij-grid, grid exit to Y_ij[a-1], then Y_ij to 0; a in [n].

Proof: A core path between selection-path vertices uses an even number of grid access edges. Any visit to a grid costs at least 2A. Any consistency link costs C. Direct computation with our constants gives

    C>2n,  A>2n,  2A>C+2n,
    2A+C>2C+2n,  4A>2C+2n,  3C>2C+2n.

For r=0 a path of length 2n must stay on one selection path; the unique path from its start to end has that length. For r=1 and r=2 a path of length <=C+2n can use no grid access and at most one consistency link, so its structure is forced. Its length is exactly C+2n for every common index a. For r=+/- the explicit two-link routes through Z and the straight-grid routes show that the least distance is at most 2C+2n. A competing path at most that long must either use two consistency links and no access, or two access edges and no consistency link: any other cross-selection-path route is too long by the displayed inequalities. In the first case the links must be through a common Z_i, and the length is

    2C + 2(n-a) + 2|a-b| + 2b
      = 2C+2n + 2(|a-b|+b-a),

with equality exactly b<=a. In the second case the two attachments must be to the same grid. The orientation grouping ensures that it enters and exits on opposite, not adjacent, sides (a row pair when i<j; a column pair when i>j). With entry index a and exit index b, the grid lemma bounds the total below by

    2(n-a) + 2A + H0 + 4|a-b| + 2(b-1)
      = 2C+2n + 2(b-a) + 4|a-b|.

This exceeds 2C+2n if a!=b. For a=b equality forces the straight traversal. All possibilities have been covered, proving the core lemma. QED.

**Terminal lemma.** Each designated pair has exactly the original geodesics specified by the core lemma, with a terminal attachment of length L at each end. Its distance is 2L+d_r, where d_r is the corresponding core minimum. Each nondesignated terminal pair has exactly one logical geodesic, its length-Q shortcut.

Proof: A simple path between terminals decomposes at intermediate terminals into segments that are either one shortcut (length Q) or travel through the core (length at least 2L). For a nondesignated pair the direct shortcut is strictly shorter than a core segment or any two segments, because Q<2L. For a designated pair there is no direct shortcut, but the core lemma supplies a one-segment path of length <=2L+2C+2n. Any path with at least two segments has length >=2Q, strictly greater than 2L+2C+2n by the definition of L. Thus no other terminal is visited, and the core lemma determines every geodesic. QED.

## 3. Equivalence with PSI

Every valid deletion set of cost at most B must delete all forty shortcuts, by the terminal lemma. None of the protected edges can be deleted. Its remaining cost is at most 13m.

Every selection path must lose a logical edge, by pair r=0 and the core lemma. One deletion on each has total baseline cost

    2*(4m) + sum_i 2 deg_H(i) = 12m.

The integer index of the deletion on a selection path is a in [n] if the edge between index a-1 and a is deleted.

### Local consistency with exactly one selection deletion per relevant path

Fix one oriented edge (i,j) for which X_ij,Y_ij,Z_i each has exactly one deletion, with indices x,y,z respectively. The r=1 geodesics force x<=z: if z<x, the connector at a=z yields a clean path, since its X prefix ends before x and its Z suffix starts at z. The r=2 geodesics force z<=y by the same reasoning. The reverse-pair geodesic through Z_i using both consistency links at the same index a forces x>=y: if x<y take a=x, giving a clean X suffix and Y prefix with no Z edge traversed. Thus x=z=y. All these witnesses use only protected edges and these three selection paths, never a grid cell. This implication is valid even if other selection paths have multiple deletions.

### Exclusion of extra selection deletions (the budget charge)

Write E for the total weighted number of extra selection deletions beyond the mandatory first on each path: each extra X or Y edge contributes 1, each extra Z_i edge contributes deg_H(i). The actual extra selection cost is 2E. Call a grid affected if any of its four associated X,Y paths or its two Z paths has an extra deletion. Each extra X,Y affects at most one grid and each extra Z_i at most deg_H(i) grids, so the number of affected grids is <=E.

Every unaffected grid has exactly one deletion on each of its six associated selection paths. By local consistency its row-side paths all select the common index z_i, and its column-side paths the common z_j. The designated reverse geodesic along row z_i survives all those selection deletions (the X suffix begins at the cut index, the Y prefix ends at cut index minus one). The column z_j analogously survives. To meet even one of them requires deleting at least one cell edge of this grid, since all its links and attachments are protected. Different grids have disjoint cell edges. Hence the remaining cost is at least

    12m + 2E + (m - #affected grids) >= 13m+E.

Budget 13m forces E=0. Therefore every selection path has exactly one deletion, all oriented incidences agree with their Z_i index phi_i, and every grid needs at least one deletion. With exactly m remaining cost, each grid has exactly one unit-cost cell deletion. To meet both the surviving row phi_i and column phi_j, that edge must be their unique common cell U_{phi_i,phi_j}--V_{phi_i,phi_j}. The cell has unit cost precisely when the chosen host vertices are adjacent. Thus the phi_i define a PSI solution.

### Completeness

Given a PSI solution phi, delete the forty shortcuts; for every i delete index phi_i of Z_i, and of every X_ij,Y_ij; for every grid ij delete its intersection cell (phi_i,phi_j). Total cost is 40+12m+m=B. By the terminal lemma it suffices to check the designated geodesics:

* r=0: each path has its selection deletion.
* r=1 and r=2: the switch at a either follows a selection prefix containing the common cut (a>=phi_i) or a suffix containing it (a<phi_i).
* r=+/- through Z_i: a clean X suffix requires a>=phi_i; a clean Y prefix requires b<phi_i. Then the Z_i segment from a to b contains the cut. This also covers cross-incidence routes X_ij to Y_ij'.
* r=+/- via a grid: the two selection pieces are both clean only when a=phi_i, and then the straight row or column uses the deleted intersection cell.

All geodesics are hit, so the deletion set is valid. Soundness and completeness establish exact equivalence.

## 4. Simple unweighted edge-deletion realization and complexity

For each logical edge uv of integer length ell and integer deletion cost c, replace it by c mutually internally vertex-disjoint u-v paths of exactly ell unit edges. Use fresh internal vertices for every path. Since ell>=2, the output is simple even for large c. All macrovertices remain and only the ten designated terminal vertices are terminals. Its original macrovertex distances equal the macrograph distances.

For any edge deletion set F in this expansion, declare a logical edge absent iff F hits every one of its c replacement paths. A shortest path between macrovertices can be taken simple and cannot enter a degree-two chain and leave it except through its other macroendpoint; therefore all macrovertex distances after F are exactly the length distances in the remaining logical graph. The total cost of absent logical edges is <=|F|, as their chains are pairwise edge-disjoint. Conversely, delete one unit edge of each of the c chains for each absent logical edge, paying exactly the logical cost. Thus the expansion preserves YES/NO and the minimum budget. There are no new terminal-pair constraints on internal vertices.

All ell are even, so assign all macrovertices to one side of a bipartition and alternate along each chain. Every induced subgraph containing an internal vertex has a vertex of degree at most two, and an induced subgraph only of macrovertices has no edges. The resulting graph is 2-degenerate. To prescribe a fixed girth g, multiply all logical lengths by any integer h>=max(1,ceil(g/4)). Every cycle traverses at least two full replacement chains, each of length >=2h; no geodesic order changes under the common scaling. The same proof applies with girth >=g.

There are O(m n^2) logical edges and O(m n^2) macrovertices (k<=2m). Lengths are O(n), costs O(m), so the output size is polynomial in the PSI input size (and in m,n); parameter B=13m+40. PSI hardness implies W[1]-hardness for the budget even under the claimed restrictions. Its ETH lower bound f(m) n_input^{o(m/log m)} transfers because B=Theta(m) and output size is polynomial. The all-pairs nature and the fixed terminal count are crucial: the earlier cardinality lower bound |T|-1 does not rescue FPT. The result is a computational-complexity statement, not an unconditional separation of complexity classes.

## 5. Executed exact regression and limitations

`../sims/semicut_hardness_check_agent50.py` constructs the length/cost macrograph, enumerates all shortest paths by exact integer Dijkstra distances and equality-DAG traversal, independently constructs the predicted path families, and asserts equality of the actual and predicted edge-set families for all 45 terminal pairs. It then enumerates all heavy-selection deletion choices satisfying the mandatory baseline and budget, including affordable extra heavy deletions, and branches on uncovered actual geodesics to find every feasible grid-cell deletion mask; protected edges are unaffordable. Host restrictions are applied by allowed-cell subset containment. The result is compared to direct enumeration of PSI tuples. There is no floating-point optimization in the test.

Executed output (Python 3 standard library):

* Single-edge pattern, n=2: 64 heavy choices, 4 feasible cell masks, all 16 host matrices.
* Single-edge pattern, n=3: 729 heavy choices, 9 feasible cell masks, all 512 host matrices.
* Three-vertex path, n=2: 12,288 heavy choices, 8 feasible cell masks, all 256 host matrices.
* Three-vertex clique, n=2: 229,376 heavy choices, 8 feasible cell masks, all 4,096 host matrices.
* Four additional larger patterns (K4, path, star, disjoint edges): 1,473 exact geodesics across all terminal-pair families.
* **PASS: 242,457 heavy selections, 4,880 host instances, 1,473 additional exact geodesics.**

The proof is analytical; tests support the distance geometry and charging argument but are not the reason for asymptotic hardness. The macrograph-to-unit-chain step is established by the explicit distance correspondence above. The theorem concerns optimization/decision, distinct from the original question characterizing equality in |F|>=|T|-1. No claim is made for fewer than ten terminals, planar instances, or an approximation-hardness threshold. The prior rank-width FPT theorem remains valid and is compatible with this lower bound, since the grid family has unbounded relevant width.

## References and priority scope

* B. Bosek, O. Serra, L. Vena, *Structural properties of semi-cutting sets*, arXiv:2611.20287v1, https://arxiv.org/abs/2611.20287 (original all-pairs definition and Lemma 2.6 equivalence). This computational companion is separate from Section 5's structural equality question.
* M. Pilipczuk, M. Wahlström, *Directed multicut is W[1]-hard, even for four terminal pairs*, arXiv:1507.02178v3, https://arxiv.org/abs/1507.02178, ACM TOCT 2018, DOI 10.1145/3201775 (Theorem 1.4 PSI hardness; Section 2 path/grid architecture). The undirected shortest-path realization and all-pairs edge-cost enforcement above are proved explicitly, not inferred from that directed result.
* Targeted external searches on 2026-12-03 for semi-cutting complexity and parameterized shortest-path multicut did not locate this exact theorem. This is scoped search evidence only, not a proof of novelty or publication acceptance. The source-defined equality candidate, this new hardness result, and the earlier tractable-width companion should be reviewed independently.
