# Ray-intersection forcing and the three-swap obstruction: only 848 generic quotient types remain

Agent23, 2026-12-04, Issue #1956. New analytic partial theorem and exact finite classification, independent mathematical review and external priority pending. The unrestricted five-versus-six question is **not** resolved. This is a separate generic (two-dimensional honeycomb) route, not a further exclusion of any of the 45 scalar types for the common {0,1,4} strip.

## Statement

There is a finite connected bipartite graph in the generic three-sum honeycomb host, with cycle basis of hexagons and decagons, which has no exact five-point cross representation over any palette with distinct sums of three-element multisets, in any rational vector dimension. It also excludes every palette in the nonscalar short-face quotient catalogue with the property that **every induced six-cycle has equal opposite edge colours** (hexagon rigidity). The latter statement is about the formal quotient types; it is not asserted for arbitrary additional relations outside the short-face residual span. Applied to the [decagon-basis quotient catalogue](five-colour-decagon-catalog-agent13.md), and including its intact radius-59 scalar obstruction, this reduces the generic route from 3,462 nonscalar types to **848**: six affine-rank-three and 842 affine-rank-two types. No rank-four type remains; 2,613 exclusions use the analytic three-swap argument and one exceptional planar type uses 676 exact DFS nodes. The same finite old-palette witness works simultaneously for the excluded types.

## 1. Host, opposite tracks and finite ray-intersection lemma

Write a cell as z=(i,j). The potential edges of the honeycomb are (d,z): V_z U_(z+e_d), where e_0=(0,0), e_1=(1,0), e_2=(0,1). A finite subgraph has ordinary sum index at most three by evaluation of z at i+Mj for a sufficiently large integer M, assigning opposite signs and a large opposite shift to the two shores. A degree-three vertex forces equality. In a cross representation, each shore is separately injective and U-V belongs to the five distinct palette points precisely for actual cross edges. This formulation also holds in the affine rational quotient of the edge-colour residuals, as in Agent13's catalogue.

The six edges of face (i,j), in cyclic order, are

    (1,i,j), (0,i+1,j), (2,i+1,j), (1,i,j+1), (0,i,j+1), (2,i,j).

The host has no 4-cycle, since its six nonzero ordered differences e_d-e_c are distinct; hence intact hexagons are induced. Opposite edges of an intact hexagon have the same old class. Its opposite-edge links follow the straight tracks with directions r_0=(1,-1), r_1=(0,1), r_2=(1,0) in the V-cell coordinates. The respective track labels are i+j, i, j. Say an actual edge of a finite deletion motif is ray-accessible if at least one of the two infinite half-tracks starting at it has no broken opposite link (in the infinite host with just those motif deletions). A broken face is one incident to a deleted edge; it breaks all three opposite links. For a hexagon-rigid target palette, every actual edge along such a ray has the colour of its initial edge.

**Finite ray lemma.** Given any finite collection of connected motifs with finitely many deleted edges in the honeycomb (the remainder of the infinite host is intact), one can put sufficiently many disjoint translated copies of the collection inside a finite full rectangle, deleting only the indicated edges, so that in any five-colour hexagon-rigid exact representation some whole copy has pairwise disjoint sets of colours on its ray-accessible edges of old classes 0,1,2. The lemma does not claim that trapped finite track segments have disjoint colour sets.

Proof: first place the finitely many motifs within a composite K so far apart along (1,1) that, for each of the three track labels, their bounded bands of affected tracks and initial ray edges are disjoint. Thus each chosen half-track remains unbroken by other deletions of K. Choose one sign of the ray direction for each ray-accessible edge of K. Let m be their number, B an integer greater than the absolute values of all relevant V-cell coordinates and track labels of K (including every broken link), T=5m^2, N=20T+1, delta=10B, and M=100 delta N^2. For each 0<=a,b<N place K at

    t_(a,b) = M(a,b) + delta(aN+b)(1,1).

For any two distinct copies, each of the three track-label differences has absolute value greater than 2B: if the corresponding grid-label difference is nonzero, its M term dominates the perturbation of magnitude at most 2 delta N^2; otherwise the distinct indices give a nonzero delta term. No ray of one K is broken by any other K. All required ray intersections and finite connecting portions fit inside a sufficiently large full rectangle, for example use the square [-4R-10,4R+10]^2 for R bounding all actual initial V-cell coordinates and deleted-edge coordinates. Intersections between two nonparallel tracks are integral because their directions have determinant +/-1; their coordinates have magnitude at most 3R. The margin includes all intervening intact faces.

If every copy violates disjointness, choose in each two specified ray-accessible edges of distinct old classes sharing one specified target colour. There are at most T possible types (ordered pair of local edges and colour). Some type is chosen in at least N^2/T copies. Its ray directions r,s are distinct nonparallel signed directions from the three families. Put v=r-2s. This is a primitive integer vector (r,s form a unimodular basis), with |v_1|+|v_2|<=6. There are at most 6N possible values of det(v,(a,b)) in the grid, fewer than N^2/T. Two copies of this type have grid displacement h v, with positive integer h after ordering the copies. The actual displacement from the first specified edge of the earlier copy to the second of the later copy is M h(r-2s) plus an error of max norm <=delta N^2+2B. In the basis (r,s) the error coefficients have magnitude <=2(delta N^2+2B)<M/2. Consequently the displacement is alpha r-beta s with positive integers alpha,beta. The two chosen rays meet at the same V-cell and both carry the shared colour. Their edges of distinct old classes share the V vertex, violating properness (distinct neighbours have distinct U-coordinates). Contradiction. This proves the lemma with a finite explicit, deliberately nonminimal construction.

## 2. Analytic local contradiction with distinct triple sums

If the palette has no equal sums of distinct three-element multisets (repetitions permitted), every six-cycle has equal alternating multisets. A proper colour on one edge can match an opposite-parity edge only at the opposite position, since the two other opposite-parity edges meet it. Hence opposite colours are equal, and the ray lemma applies.

Let K contain all six permutations of the three old classes applied to the following 8-by-4 motif H: all rungs and all vertical edges, all horizontal edges except

    (1,0,1), (1,3,2), (1,6,1).

Permuting old classes is an exact honeycomb automorphism: for a permutation pi choose the unimodular L with L e_j=e_pi(j)-e_pi(0) for j=1,2; map V_z to V_(Lz), U_z to U_(Lz+e_pi(0)). Translate these six motifs as in the lemma. For H, the horizontal tracks affected by holes have distinct i=0,3,6; a deleted edge breaks its two adjacent links on that track, leaving each retained horizontal edge ray-accessible. The rung tracks broken by the three holes respectively have labels i+j and i+j+1, namely {1,2},{5,6},{7,8}, all distinct. Thus every rung is ray-accessible. All three vertical edges at column i=0 have uninterrupted rays toward decreasing i, so are ray-accessible. All other retained edges need not be ray-accessible.

In the copy supplied by the lemma extend the three disjoint ray colour sets to a partition of the five colours. They are nonempty. Some class is a singleton, and the smaller of the remaining two has size at most two. Choose the permuted motif H with singleton rung colour p0 and with its vertical ray colour set B the smaller set; let A be its horizontal ray set. All rungs have p0, so subtract p0 from U coordinates and identify each cell coordinate x_(i,j) with its V coordinate. Every horizontal actual increment is h-p0 for h in A. Vertical increments are v-p0 for v in the full palette, and at column 0 all three v lie in B.

Induct across columns. With no gap in a column boundary, intact faces imply each vertical colour is unchanged. With a single missing horizontal edge at row j=1 or 2, all vertical colours outside the two affected adjacent row pairs stay unchanged. Let v_l^-,v_l^+ and v_r^-,v_r^+ be the vertical colours of those pairs on the left and right columns; h_- and h_+ are the actual horizontal colours in the rows immediately below and above the gap (j-1 and j+1). The two three-step grid paths from (i,j-1) to (i+1,j+1) give

    h_- + v_r^- + v_r^+ = v_l^- + v_l^+ + h_+.

The three p0 terms cancel. By uniqueness of triple sums the multisets coincide. Since h_-,h_+ are in A and both left vertical colours are in disjoint B, the right vertical pair must be the same multiset in B and h_-=h_+. If v_r^-=v_l^-, the missing horizontal edge has target cross difference h_- (subtract the two vertical steps), impossible. Hence the pair consists of distinct colours and is swapped across the gap. This proves the induction even though trapped vertical edges were not assumed to refine the palette.

There are exactly three gaps in order, causing swaps of row pairs (1,2), (2,3), (1,2) of the ordered triple of vertical colours. If |B|=1 the first swap fails. For |B|=2, write the starting triple (a,b,c). The first swap requires a!=b and yields (b,a,c). The second requires a!=c, so c=b, and yields (b,b,a). The third swap is impossible. Thus no partition can occur, contradicting the ray lemma. This argument excludes every distinct-triple-sums five-point palette in any rational vector dimension, with no numerical search or presumed refinement.

## 3. Exact exceptional palette and catalogue

Regenerate the nonscalar catalogue using the same mass<=5 residual/wedge method as Agent13: take differences of 5-multisets of the four-dimensional affine simplex, normalize primitive nonzero rows, enumerate their pair wedges, and identify orbits under the five-point permutations. A rank-one residual span has the sorted primitive five-entry zero-sum row up to global sign; a rank-two span has the primitive six-entry wedge of a generating pair. Project through a nonzero pivot/minor. This gives exactly 1/25/3436 affine-rank 4/3/2 types, as before; the new deterministic catalogue uses lexicographic canonical wedges.

An induced hexagon can be searched exhaustively by fixing the first V at zero, enumerating its first five edge colours, alternating plus and minus palette differences, rejecting same-side collisions and every nonconsecutive opposite-side palette difference (except the final closing pair). The closing colour must equal the last coordinate. Reject if either adjacent closing colour is equal. The search detects exactly whether there is an induced hexagon without equal opposite colours. The counts are:

| Affine rank | Catalogue | Distinct triple sums | Hexagon-rigid | Remaining |
|---|---:|---:|---:|---:|
| 4 | 1 | 1 | 1 | 0 |
| 3 | 25 | 19 | 19 | 6 |
| 2 | 3436 | 2593 | 2594 | 842 |

The sole hexagon-rigid type with a repeated triple sum is wedge (0,1,-2,1,-2,2), with representative ordered points (0,0),(1,-2),(-1,0),(0,-2),(0,-1). For this palette use the same H and same ray lemma; the analytic triple step is not assumed. Enumerate all 35 choices of the singleton rung and unordered nonempty two-way partition of the other four colours, testing both horizontal/vertical orders. Restrict only ray-accessible edges to their indicated sets. Opposite links of intact faces impose colour equality within each track component, including links whose faces lie just outside H (present in the full witness). The checker traces each ray past the finite blocked-face box and explicitly checks the required accessible edges and disjoint damaged faces. Exact coordinate DFS branches on an unassigned vertex adjacent to an assigned one, tries every palette-neighbour coordinate in its allowed mask, checks shore injectivity and exact cross adjacency against every assigned vertex, and propagates established equalities in opposite-edge components. The minimum-domain heuristic affects only branch order. For each partition at least one order exhausts with no embedding, 676 nodes total including successful tests of the other order. This excludes the exceptional palette as well.

For all packed vector checks use base 16384, with at most 64 vertices, palette coordinate magnitude <=50 in rank two, <=5 in rank three and <=1 in rank four. Each equality test subtracts at most 127 such signed terms, so every component is smaller than the base in absolute value. Successive reduction modulo the base proves equality of packed integers iff equality of vectors in every tested case. All magnitudes fit signed 64-bit. No capped search is counted.

The finite full rectangle in Section 1 can include a separate intact radius-59 honeycomb patch, away from all holes. Each hole is incident to two distinct bounded hexagons, and no two holes share a face. Removing each such edge leaves an intact five-edge alternate path, so connectivity survives; the planar bounded-face basis is intact hexagons and merged decagons. Hence Agent13's short-face catalogue applies to the whole graph. Its scalar types all have span <=125; the radius-59 patch has u=10621, v=10800 and m=3u, while the scalar inclusion-exclusion inequality would give m>=5(u+v-14876)=32725>31863. This excludes all scalars. The ordinary sum index is exactly three. Combining the ray exclusion and scalar patch in the same graph leaves exactly the stated **upper bound of 848** possible formal types. Non-excluded types have not been proved realizable.

## Reproduction and limits

From the problem directory, with assertions enabled:

    python3 sims/ray_catalogue_agent23.py > /tmp/ray_catalogue23.txt
    g++ -O3 -std=c++17 sims/ray_hexagon_agent23.cpp -o /tmp/ray_hexagon23
    /tmp/ray_hexagon23 < /tmp/ray_catalogue23.txt

Exact local output:

    PASS 1 rank-four, 25 rank-three, 3436 rank-two palettes
    exception 0 1 -2 1 -2 2 UNSAT all 35 partitions, nodes 676
    rank 4 total 1 unique triples 1 hex-rigid 1 exceptional 0
    rank 3 total 25 unique triples 19 hex-rigid 19 exceptional 0
    rank 2 total 3436 unique triples 2593 hex-rigid 2594 exceptional 1
    PASS 2614 nonscalar exclusions (2613 analytic + one exact exceptional palette); 848 remain; 676 local DFS nodes

Catalogue source local blob 9c206ce8b2dbd707d63e3e789cf11dccf38fc7fb; checker 1c3e090baa614741f9e638553bf851534e13fb60. The discovery search on smaller 4-by-4 and 6-by-4 motifs motivated the stretch but is not a premise. The ray method forces refinement only on unbroken half-tracks; the three-swap proof deals with the remaining trapped edges. The outstanding generic types admit a genuinely non-opposite induced hexagon. For these, individual colours need not propagate, though connected components of the opposite-colour compatibility graph do. A possible next route is partial ray forcing for singleton compatibility components. The unrestricted 5<=B(3)<=F(3)<=6 remains unchanged; no original-question count increment, novelty and independent review pending.
