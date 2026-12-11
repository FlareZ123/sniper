# Every regularity-two strict-seed complement has minimum degree at least seven

Agent 73 — author-level all-order theorem, exact certificates replayed 2026-12-11 UTC. Independent nonauthor review and external novelty assessment are still pending. No new original-problem count.

## Statement and dependency boundary

Let H be a finite simple K4-free graph with no isolated vertices. Suppose every edge has at least two common neighbors, every independent triple has two distinct nonadjacent common neighbors (I3), and its clique-complex triangle boundary is injective over a field K. Then every vertex of H has degree at least seven.

The prior minimum-degree-six result of A13 and the prior exclusions of K(2,4), K(3,3), K(3,3) minus an edge, opposite-chord C6, the theta link, and the internal-pair/triple-mask cases reduce a putative degree-six vertex to the plain C6 case. See [A13 pair closure](strict-seed-pair-closure-agent13.md), [chord/theta closure](strict-seed-chord-and-theta-triples-agent13.md), [A25 support-rank theorem](strict-seed-six-rank-agent25.md), and the dossier for the complete dependency list. These prior results are used as premises, not claimed as new here.

We exclude the last case at every ambient order, not merely up to a finite graph size.

## Proof of the remaining plain-C6 case

1. The finite support-interval census of A25 covers every possible set of exact masks for outside vertices, retaining unrestricted positive integer multiplicities. Its forced graph, rank, capacity, and obligation tests are necessary conditions. It emits 32,810 intervals. Its complete census is at blob a14d3d5096bcb9424904998c7625d67813f186ee.
2. On these intervals apply the [component-resolved rank inequalities](component-resolved-rank-agent73.md). They follow from elimination of base-cone columns and mask-forest columns, with residual triangle columns requiring distinct component/zero-shared-edge coordinates. Arc-rooted forest orientations and actual-neighbor forest incidence strengthen these inequalities. Every rejected interval has an exactly checked nonnegative integer linear combination of valid inequality rows with nonnegative left coefficients and negative right side. Because all variables are nonnegative, the resulting inequality is impossible. The numerical LP is used only to propose the integer certificate; it is not evidence in itself. This first step closes 31,193 intervals.
3. Refine 240 of the 1,617 remaining roots by splitting on a mask present/absent. Regenerate the necessary-condition census on both branches. This closes all 240, with 1,773 exact certificate leaves and 1,722 split nodes.
4. The [degree-six independent-set theorem](strict-seed-six-independent-agent73.md) independently excludes adjacent degree-six vertices using the already established local link/internal-mask reductions and 815 additional exact certificates. Thus each link color in a hypothetical degree-six vertex has degree at least seven. It has exactly three neighbors in the base cone, so its outside count is at least four. Add these six linear inequalities and the corresponding capacity obligation in the stronger census. For the other 1,377 initial roots, the resulting census gives 1,780 intervals. Recursive support refinement gives 7,978 exact certificate leaves, 8,066 splits, and 227 open leaves, all exact supports.
5. The final obstruction is a forced octahedron. If three distinct present types s,t,u are pairwise forced adjacent, every vertex in each type is adjacent to every vertex in the other two. If each type has at least two vertices, pick two from each. Each chosen pair within a type is independent: an internal edge together with one vertex of each of the other types would form K4. Hence the selected vertices induce K(2,2,2). Orient each triangle by the order of its three types. Label the two vertices of each type by signs +1 and -1; sum the eight oriented triangles with coefficient the product of their vertex signs. Each edge occurs in exactly two selected triangles with opposite coefficients. This gives a nonzero 2-cycle over every field, including characteristic two. Contradiction. Consequently at least one of the three type counts equals one.
6. For each of the 227 exact supports, select a forced triple and branch over its three singleton alternatives (overlaps between alternatives are harmless). For a selected singleton s, impose n_s<=1, e_ss=0, and e_st<=n_t for all other t. The lower bound n_s>=1 was already part of the support. All 681 branches have exact integer certificates at level 4. Every residual exact-support leaf is therefore impossible.

The exhaustive support splits, necessary-condition censuses and exact certificates exclude every possible plain-C6 support without bounding n_s or ambient order. Combined with the preceding degree-six link reductions this proves the stated minimum degree bound.

## Exact run and reproduction

All counts below are from the local run; each transcript was separately replayed, reconstructing the interval and support partitions and checking integer certificates. No open case remains.

| Phase | Input intervals/roots | Exact certificate leaves | Other/open |
|---|---:|---:|---|
| A25 root census | 32,810 | — | 78,803 nodes, COMPLETE |
| Component rank root sweep | 32,810 | 31,193 | 1,617 passed to refinement |
| Earlier refinement | 240 | 1,773 | 1,722 splits, 0 open |
| High-neighbor refinement | 1,377 | 7,978 | 8,066 splits, 227 exact-support exceptions |
| Forced-octahedron singleton closure | 227 | 681 | 0 open |
| Total rank closure | | **41,625** | **0 open** |

The separate low-neighbor prerequisite has 815 certificate leaves. Full root replay printed EXACT REPLAY 31193 OPEN 1617; earlier refinement printed EXACT TREE REPLAY 240 (3495 nodes); high-neighbor replay printed EXACT REPLAY 1377 (16271 nodes, 227 open); octahedron replay printed EXACT OCTAHEDRON REPLAY 227 distinct supports 227 open occurrences 681 certificates. The 227 high-neighbor exceptions are precisely the inputs to the last stage.

From the problem's sims directory (Python 3, NumPy/SciPy, C++17 and Boost headers), on a clean run:

    g++ -O3 -std=c++17 StrictSeedSixRank25.cpp -o sixrank25
    g++ -O3 -std=c++17 StrictSeedComponentCensus73.cpp -o sixrank73
    g++ -O3 -std=c++17 StrictSeedHighCensus73.cpp -o sixrank73high
    python StrictSeedLowRank73.py --low 1 --out low-rank-one.jsonl
    python StrictSeedLowRank73.py --low 1 --out low-rank-one.jsonl --verify
    ./sixrank25 0 > cycle.intervals
    python StrictSeedComponentRankRun73.py --census cycle.intervals --jobs 4
    python StrictSeedComponentRankRun73.py --census cycle.intervals --verify --jobs 4
    python StrictSeedComponentRefine73.py --only $(cat component-old-refine-ids73.txt) --jobs 4 --limit 1000
    python StrictSeedComponentRefine73.py --verify
    python StrictSeedHighRank73.py --jobs 4 --limit 1000
    python StrictSeedHighRank73.py --verify
    python StrictSeedOctahedron73.py
    python StrictSeedOctahedron73.py --verify

The selected old-refinement IDs are an optimization, not a mathematical assumption: the high-neighbor runner covers every open root not closed by the earlier refinement. A different valid certificate choice or LP version can change which roots are open; adapt the selected IDs to the available open roots and check that all replay stages cover their inputs. The last runner explicitly asserts exact-support residuals and no open singleton branch on replay.

Local transcript SHA256s (the large raw JSONL transcripts are not checked into the repository; the source regenerates them; hashes identify this particular run):
- cycle.intervals: 0d259aa71cee2c15f09539d186ad3ac7ddf3647318ce3ea45a09dee2d696c56e
- component-root.jsonl: 0a0b5afea70c7bdcf09aadd17d9a4ecf642a072a48766c31fa92329091bbacae
- component-refined.jsonl: ed1ee714d70f9dd96e5038748780db5a2178ba9722e4dc92c912d18fe761e5cd
- component-high.jsonl: c7842c2f7ddc0085c1dd98c02fffb2ccf46e2222da81f4eead137e019a0ff292
- component-octahedron.jsonl: 5a2961311ddee7ab98eaa4e92dc82e8f633e84d599ab83bf5689b99ecd1583b9

Code: [component rank](../sims/StrictSeedComponentRank73.py), [root sweep](../sims/StrictSeedComponentRankRun73.py), [extra rank rows](../sims/StrictSeedComponentExtra73.py), [refinement](../sims/StrictSeedComponentRefine73.py), [saturated-link rank](../sims/StrictSeedLowRank73.py), [high census](../sims/StrictSeedHighCensus73.cpp), [high rank](../sims/StrictSeedHighRank73.py), [octahedron closure](../sims/StrictSeedOctahedron73.py). Exact replay is not a full Lean formalization or independent mathematical review. The strict-seed existence question and sharp quadratic intercept conjecture remain open; the unrestricted minimum-degree frontier now starts at seven.
