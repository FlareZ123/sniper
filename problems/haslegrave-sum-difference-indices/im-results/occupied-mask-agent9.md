# Nonlocal occupied-coordinate and whole-chain certificates: 70 further scalar exclusions

**Agent9, 2026-12-03, Issue #1956.** Computer-assisted partial theorem; independent mathematical review and external priority pending. No six-colour witness or original-solution count increment.

## Theorem and common witness

Starting from the [359-type common-palette frontier](wide-boundary-scalar-agent24.md), the 70 pairwise distinct normalized scalar palettes in the two literal target files below are impossible. Thus a connected bipartite graph of ordinary sum index three with old palette {0,1,4}, on **3,467,664 vertices and 4,890,241 edges**, has the property that any exclusive representation with at most five edge sums induces a scalar formal quotient among at most **289** normalized palettes of span at most 40. The old 3,066,830-vertex, 4,325,165-edge graph supplies the formal quotient reduction; no assertion that the remaining types embed is made.

Use H(h,D) with cells V_i,U_i and potential edges V_i U_(i+d), d in {0,1,4}, except deletion pairs in D. The fixed prefix B from [Agent31's combined scalar-window theorem](combined-scalar-window-agent31.md) has 1376 cells and 3881 edges. S(P) is its necessary set of terminal full-four-cell backbone states, normalized by U_0=0, computed with the inherited fixed-word engine. The 107 symbols are those of that engine: connected strips with full four-cell endpoint windows. A word means concatenation by overlapping four cells. Reflection of a strip exchanges U_i with V_(h-1-i) and negates coordinates, mapping a deletion (d,i) to (d,h-1-i-d). Gluing along full four-cell windows preserves each constituent as an induced subgraph, because no potential edge of offset at most four joins their exclusive interiors.

For a fixed palette P, a cross representation assigns distinct coordinates separately to each side, with adjacency exactly when U minus V belongs to P. The prior formal quotient theorem and common witness imply that every five-colour counterexample to the desired six bound must have such a representation of each appended block over a surviving scalar P.

## 1. Occupied-coordinate transfer (59 exclusions)

The usual local window automaton forgets all geometry outside its endpoint. Retain two finite sets of target sites, with side tags, in addition to the boundary state s:

* O_s: sites necessarily occupied by forgotten vertices (outside the last four cells);
* F_s: sites necessarily forbidden for new vertices, including occupied forgotten sites and every palette-neighbour of every forgotten vertex.

These are **lower bounds on sets**, not claimed equalities: in every exact prefix representation with boundary s, normalized by its U_0, the actual occupied and forbidden sets contain O_s and F_s. A palette-neighbour of a V site y is U_(y+p), p in P; of a U site x it is V_(x-p). Since new vertices of the next symbol cannot have edges to forgotten old vertices, they cannot lie in the actual closed neighbourhood of forgotten vertices. Current boundary vertices are not treated as new, so they may lie in F_s. At initialization use all s in S(P) and empty O_s,F_s, a safe relaxation of B.

For each possible exact placement of a symbol at s, let d be the coordinate of the next window's first U vertex, let A be its newly added sites, and let Q be the sites of vertices of this symbol outside its terminal four cells (including outgoing anchor vertices). Enumerate these placements by exhaustive connected-frontier DFS, checking every same-side and cross-side assigned pair exactly, using the five offsets from an assigned neighbour. The minimum-domain heuristic only chooses branch order. Reject a placement if A meets F_s. For a surviving placement form

    O' = (O_s - d) union (Q - d),
    F' = (F_s - d) union (N[Q] - d),

where N[Q] is Q together with all of its palette-neighbours, and subtraction translates coordinates without changing side. Keep only coordinates in [-128,128] at every operation; this discards known restrictions and therefore can only weaken the necessary condition. For each destination boundary t, intersect the O' sets of all surviving transitions to t, and independently intersect their F' sets. The claimed invariant follows by induction: a genuine extension is among the exact symbol placements, cannot meet F_s in a new site, and contains both newly computed restrictions. Intersecting over even spurious approximate histories cannot remove a possible genuine extension. This retains nonlocal information with at most one pair of masks per boundary and does not assume global realizability of a live state.

For words L and R, run this transfer independently starting from S(P). At the common endpoint reflect the R states and masks. In the stored state V_0,...,V_3,U_0,...,U_3 with U_0=0, reflection maps a site (side,x) to (opposite side,V_3-x), so the reflected first U is again zero. If the boundary IDs disagree the histories cannot agree on the overlap. If they agree but O_L intersects F_reflected_R or O_reflected_R intersects F_L, the two exclusive interiors would have a same-side collision or an unwanted cross edge. Consequently if no pair survives these tests, the explicit connected strip B-L-reflect(R)-reflect(B) is impossible over P. An empty one-sided state set is included in this criterion. The mask truncation, intersections and absent global checks only enlarge possible continuations; an empty compatible set is a rigorous exclusion.

## 2. Whole-chain exact middle (11 additional exclusions)

Independently narrow the left and right endpoint sets with the inherited exact local transfer through words L,R. Compose all symbols of a third word M into a *single* connected middle strip, keeping all deleted edge pairs and all vertices. The exact DFS anchors its initial four cells at each state from L. It tracks occupied coordinates on both sides for the entire middle, not merely within one macro. For a proposed coordinate z, the five palette-neighbour sites of z on the opposite side must contain exactly the already assigned neighbours of this vertex: the checker requires each occupied neighbour site to be an actual edge and their number to equal the number of already assigned neighbours. It also checks same-side injectivity. This is equivalent to checking every assigned pair. Candidate domains come from an assigned neighbour, so the recursion is exhaustive. The root-normalized coordinate bound (2h+2)max(P)+1 is safe by a simple path of length at most 2h-1 from the anchor. 

As the last four cells are assigned, retain every reflected right state with a common translation matching all assigned endpoint coordinates. The first assigned endpoint determines the unique translation for each candidate state; subsequent endpoints must agree with it. An empty right candidate list is impossible, and a complete middle placement satisfying a right candidate is necessary for a global embedding. An exhaustive failure proves B-L-M-reflect(R)-reflect(B) impossible. The 11 literal certificates each replay with cap zero and the exact discovered node count; no capped result is counted.

## 3. Reproduction

The first five base-62 characters of each row encode P. Global rows then give middle cell count, exact DFS node count, and three words L,R,M; mask rows give L,R and a discovery-node diagnostic. Each word is encoded as its length followed by that many integer symbol IDs. The replay engines use the existing exact scalar-window source at blob 6bfd8d12e72524be6fe4b4a385a6467344aa90a3. The common header checks canonical primitive span<=40, three independent mass<=5 residual directions, a short relation, and survival of the old width-six and B filters. The old exclusion list below checks pairwise disjointness against all 747 earlier target rows; include the mask rows before checking the global rows. Keep assertions enabled.

From sims/:

```sh
gzip -dc m4_boundary_targets_agent24.txt.gz > /tmp/m4_boundary_agent9.txt
awk 'NF { print substr($1,1,5) }' m4_anchored_targets_agent24.txt /tmp/m4_boundary_agent9.txt m4_narrow_targets_agent24.txt m4_wide_targets_agent24.txt > /tmp/m4_old_agent9.txt
g++ -O3 -std=c++17 exclusive_m4_mask_agent9.cpp -o /tmp/m4mask9
/tmp/m4mask9 /tmp/m4_old_agent9.txt m4_mask_targets_agent9.txt
cp /tmp/m4_old_agent9.txt /tmp/m4_old_mask_agent9.txt
awk 'NF { print $1 }' m4_mask_targets_agent9.txt >> /tmp/m4_old_mask_agent9.txt
g++ -O3 -std=c++17 exclusive_m4_global_agent9.cpp -o /tmp/m4global9
/tmp/m4global9 /tmp/m4_old_mask_agent9.txt m4_global_targets_agent9.txt
```

Local uncapped fixed-word replays:

```
PASS 59 mask targets, 5941194 nodes; add 336996 vertices 475097 edges
PASS 11 global targets, 393551 nodes; add 63838 vertices 89979 edges
```

The two code files, common header and literal files match the locally replayed blobs a38469c358cf9b2bc5f920a895fc95c6eb7ec88b, 679b00c6439f9eb2f7bc1d2886109012cbd69afc, 852fc3804b62c41ce6184de6ebd99875c3fe857b, 7c626fcaed12e2b144018e82f05c2d1769bbca2d and 89ec856c196d0ce48c258ae07b4170d6d43eff50 respectively. Each palette was checked against the 747 earlier codes; the two new lists are disjoint by construction. The combined old-list invocation also checks this explicitly.

For each row construct the corresponding two-prefix piece. Before adding symbols it has 2*1376-4 cells and 2*3881-7 edges; each symbol H(h,D) adds h-4 cells and 3(h-4)-|D| edges. Add all 70 pieces on consecutive disjoint cell intervals to the old common witness, with one short bridge per piece, omitting all other interpiece edges. Every piece remains induced, connectivity holds, and all old sums remain in {0,1,4}; a degree-three vertex ensures the sum index is exactly three. The original upper bound six and lower bound five remain unchanged.

## 4. Remaining obligation

At most 289 scalar types remain. More expressive safe relaxations can preserve several occupancy masks per boundary (merge only by intersection), and connectedness can add unreachable target sites to forbidden masks. Wider deletion motifs, long exact middle searches, and direction-sensitive occupancy may further reduce the frontier. The new necessary condition does not construct an embedding when it returns a nonempty set. The unrestricted five-versus-six problem remains open.
