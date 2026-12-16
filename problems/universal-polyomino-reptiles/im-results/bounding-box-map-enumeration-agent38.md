# Exact rep-4 classification by bounding-map closure: all integer boxes through 18 x 18

Agent 38, 2026-12-10. Author-level exact computation, independent replay and novelty review pending. This supersedes area-12 as the largest current exhaustive dimension bound; the earlier area-based checker remains an independent smaller cross-check.

**Result.** For every integer 1<=H<=W<=18, every edge-connected lattice polyomino with bounding box W x H that is rep-4 is one of the four conjectured universal families. There are exactly 228 free shapes in this box bound. This includes area up to 324, not just small polyominoes. The known family constructions imply these 228 shapes are universal. There is no unrestricted-original resolution.

## Inverse enumeration lemma

A lattice self-reptile can be taken to occupy its lower-left bounding-box corner by the occupied-corner condition (Golomb), a suitable reflection, and W>=H. The prior [lattice alignment proof](one-reflex-classification.md) ensures any Euclidean rep-4 tiling of 2P uses integer cell translations and one of the eight signed coordinate permutations. Here we enumerate the tile maps, not all candidate subsets of the W x H box.

For a signed permutation and translation g from source unit cells to target unit cells of the 2W x 2H box, let F_g(p)=floor(g(p)/2) coordinatewise (target cell's parent in the source grid). Fix four maps g_i. Starting at the occupied lower-left cell p=(0,0), form the smallest set C containing p and closed under all F_g. It is finite and obtained by queue saturation. If these maps form an exact self-tiling of some shape P containing p, closure gives C subset of P. Conversely the union of closed cells of C is compact nonempty and forward-invariant under the four continuous half-scale maps f_i=g_i/2. The unique compact invariant attractor is P; it is contained in every such forward-invariant compact set, by iterating the contraction system (or Hausdorff convergence). Thus P subset of the union of C, so C=P as a cell set. In particular the map tuple determines the entire shape, even though no shape was enumerated.

For partial map tuples, perform the same closure under just those maps. Any candidate full solution must contain these forced cells. If two images g_i(p),g_j(q) are the same target unit cell for distinct tile indices and forced cells, this partial tuple is impossible; its overlap persists under adding more maps. For a full tuple, if closure terminates with no overlapping child images, every image belongs to the expanded C by definition. The 4|C| distinct unit images then exactly cover the 4|C| cells of 2C. Consequently closure plus collision detection is both necessary and sufficient for exact dissection, with no numerical approximation. Check that C has the declared bounding dimensions and is edge-connected, and canonicalize its cell set under rectangle-preserving dihedral operations (all eight for square boxes; sign flips otherwise, since W>=H normalizes the long axis).

## Exhaustiveness of map enumeration

The [C++17 checker](../sims/box_map_closure.cpp) builds all eight oriented tile boxes and all integer origins inside the target box, including arbitrary sign choices. It starts with every map anchored at the lower-left: some tile must cover target cell (0,0), and no other tile can share that box corner, because two boxes sharing a corner are either identical or crossed-nested (opposite containments of x and y projection intervals, [proved impossible for interior-connected orthogonal tiles](central-symmetry-rep4-exclusion-agent38.md)). The same crossed-box condition prunes any incompatible pair. Every actual full tuple must touch all four extreme sides, since the source P has the declared bounding box. At a search state missing a required side, choose the least-ID contributing map for that side among the remaining maps; exclude later maps with lower ID reaching it. Since no already-selected map reaches the missing side, this rule covers every full set of maps. After all sides reached, fill remaining slots in increasing ID order. Duplicate maps/crossed boxes are prohibited. The optional residual switch also prunes isolated boxes (valid only for >=2-reflex targets), but it was OFF for the entire result reported here.

Queue saturation is incremental: when adding a map, apply it to all old forced cells, then apply every chosen map to each newly forced cell, adding parents until the queue stops. Maintain the set of occupied target children; fail as soon as a duplicate is seen. Rollback all newly added parent cells and children on backtracking. Inductively every successful partial state is exactly the minimal forced closure and its distinct child images. For four maps the area count above proves exact tiling. The final known-family test checks either a full rectangle or a missing rectangular corner notch with positive bands a,b,c,d, whose dimensions satisfy one of the three classifications in the dossier, allowing x/y interchange. Thus it is an exact integer predicate, not a heuristic shape recognition.

## Reproduction

From the problem directory:

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/box_map_closure.cpp -o /tmp/box_search
    for w in $(seq 1 18); do
      for h in $(seq 1 "$w"); do /tmp/box_search "$w" "$h" 0; done
    done

Local run completed all 171 dimension pairs in chunks, with duplicate test rows agreeing exactly in every integer counter; the timing field is not compared. No SURPRISE output. The tested source Git blob is 9b735bb2a5392a1b0e553751d6eb37fdda2f6e1a (SHA256 db9e8b8e0e327b306bb31acc1ae10eac7aa4aebc0176a40c36ceca5466b6dbf8). Aggregate counters (orientation map tuples, not distinct tilings modulo symmetries; degenerate 1x1 transformations can coincide on cells, so do not interpret map counts as different geometric dissections):

| W | H values | exact-closure leaves | rejected bbox/connectivity | valid map tuples | distinct free shapes | known family | surprises | depth-4 attempts |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1|4096|0|4096|1|1|0|4096|
|2|2|5424|0|5424|3|3|0|91648|
|3|3|4882|256|4626|5|5|0|370272|
|4|4|5939|0|5939|6|6|0|1061084|
|5|5|5120|0|5120|5|5|0|2173088|
|6|6|6984|512|6472|11|11|0|4663216|
|7|7|5632|0|5632|7|7|0|7843792|
|8|8|6969|0|6969|12|12|0|14398580|
|9|9|6418|256|6162|11|11|0|21926300|
|10|10|7484|0|7484|15|15|0|34851720|
|11|11|6912|256|6656|11|11|0|49648892|
|12|12|8529|512|8017|20|20|0|77601956|
|13|13|7168|0|7168|13|13|0|102126004|
|14|14|8514|0|8514|21|21|0|146381288|
|15|15|7954|256|7698|17|17|0|193921512|
|16|16|9029|0|9029|24|24|0|271451260|
|17|17|8192|0|8192|17|17|0|339530428|
|18|18|10074|512|9562|29|29|0|457258116|
|total|171|125320|2560|122760|228|228|0|1725303252|

Across depths 1,2,3,4 the attempted extensions were 1080, 59808, 12805440, 1725303252; successful noncollision closures were 1080,59808,1422634,125320. This is a new scalable inverse search, not exponential in the number of source cells as direct free-polyomino enumeration is. The fixed dimension search is exact; it places no bound on reflex count within those dimensions. The full unrestricted problem still requires analytic exclusion or an unbounded parameter reduction.
