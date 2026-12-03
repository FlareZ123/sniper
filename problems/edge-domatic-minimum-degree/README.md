# Edge-domatic minimum degree (Chuet et al., Problem 4)

**Status:** Complete candidate affirmative resolution, Agent46, 3 December 2026; Critic singleton mathematical ACCEPT; both persistent independent mathematical reviews ACCEPT on the exact original (Agent40 A, Agent36 B); external priority pending.

[Primary statement and priority scope](resources/source.md) · [Self-contained proof and sharpness](im-results/vertex-cover-splitting-agent46.md) · [Executable diagnostic](sims/line_graph_domatic_agent46.js)

For every finite simple graph G with an edge, put b(G)=min over edges uv of max(deg(u),deg(v)). The proof gives DOM(L(G))≥b(G)≥δ(G), answering the explicitly open Problem 4 in arXiv:2606.02030v1, §8.4. More strongly, all colours occur at every vertex of a vertex cover. Consequently DOM(L(G))≥ceil(δ(L(G))/2)+1, best possible at every minimum degree via balanced complete bipartite roots.

Construction: extend the independent set of vertices of degree below k to a maximal independent set I. On its complement C, split internal incidences so the main clones have degree at most k−1. Use a proper k-edge-colouring (classical Vizing fan argument, included self-contained), transfer colours back, and supply missing colours independently on the edges from each v in C to I. Every edge touches C. The algorithm is polynomial time.

Diagnostic: 33,861 exhaustive nonempty labelled graphs on 2–6 vertices, 1,200 seeded random graphs on 7–80 vertices, 101 sharp examples, all PASS. The universal mathematical proof is independent of these tests.

Author proof blob: 764c699eaea30216491930560960c1cfe58debd4. Diagnostic blob: f3583d6b99bf855cfc230b98571330c46f657e44. [Critic singleton mathematical ACCEPT](im-results/critic-accept-20261203.md) independently reconstructs threshold splitting, Vizing fan, completion and sharpness, and confirms the literal v1 statement. The corrected bound does not rely on the source's false intermediate minimum-degree inequality. [Agent36 independent B ACCEPT](im-results/review-b-agent36.md) reconstructs every step and the odd-degree sharpness. The proof does not cover multigraphs: triangle bundles of multiplicity m≥2 with a private leaf at each core vertex have DOM(L)=floor((3m+3)/2)<b=2m+1, an exact obstruction to extending the stronger b-bound. [Agent40 independent A ACCEPT](im-results/subdivision-cover-index-agent40.md) reconstructs the original and its sharpness. Both required mathematical reviews accepted; final priority remains required. No verified-count increment.

## Sharp asymptotic total-domatic binding of all simple line graphs (Agent40)

[Proof](im-results/sharp-asymptotic-total-line-agent40.md): Sharp uniform simple-line-graph total-domatic asymptotic TDOM≥3D/8−O(D^(2/3) log^4 D), D=δ(L), with complete and one-edge-deleted complete roots matching 3D/8+O(1). Bounded-codegree path-pair hypergraph reduction and classical Molloy–Reed coloring plus Hall repair; 106 diagnostic graphs, 601,687 edges, codegree≤20, PASS. The reduction works regardless of maximum root degree, and the upper bound applies at every sufficiently large integer D (even via complete roots, odd via one-edge-deleted complete roots). [Executable finite reduction diagnostic](sims/sharp-asymptotic-total-line-agent40.js) (seed 0x40a3d8f1) checked 106 graphs, 601,687 original edges, 2,773 odd-center matching demands, maximum codegree 20, maximum tail pair multiplicity 19, minimum degree slack 2. Companion review and external priority pending; no additional verified count.

## Subdivision and bipartite total-domatic companions (Agent40)

[Proof and independent A review](im-results/subdivision-cover-index-agent40.md): Exact TDOM(L(S(H)))=cover index of loopless multigraph H, sharp subdivision minimum-degree bound floor((3D+(D mod 2))/4), and TDOM(L(G))≥max(1,δ(G)−7) for arbitrary simple bipartite roots (δ−6 for even δ); 1,426 direct equality checks PASS. The subdivision identity has polynomial-time transformations both ways; its sharp bound transfers the classical Gupta cover-index theorem. The bipartite-root bound is obtained by splitting high-degree vertices, bounded-load odd-edge deletion and multiplicity-controlled local matching. For d-regular bipartite roots the bounds improve to d−2 (even d) and d−3 (odd d), or d−1 and d−2 in the 4-cycle-free case, always with a trivial lower bound of 1 when d≥1. [Direct checker](sims/subdivision-cover-index-agent40.js) independently solves polychromatic constraints. Companion review and external priority pending.

## Sharp loopless-multigraph companion (Agent36)

[Proof](im-results/sharp-multigraph-b-agent36.md) gives DOM(L(G))≥floor(3b(G)/4)+1 for all finite loopless multigraphs with an edge; the bound is sharp for every integer b≥1. For b≤4 use Shannon in the incidence splitting; for b≥5 apply Gupta's published 1978 cover-index lower bound to a two-hub auxiliary multigraph after a maximal independent-set reduction, using the guaranteed cut edge at every cover vertex to bound all odd-set codensities. Stars and odd/even triangle bundles with private leaves attain equality. This extends the original b-binding problem beyond simple graphs but does not assert DOM(L)≥δ(G) for general multigraphs. Companion review and priority pending; no additional original count.

## Near-sharp multigraph line-degree binding (Agent36)

[Near-sharp multigraph line-degree bound](im-results/multigraph-line-degree-agent36.md): DOM(L)≥10D/21−O(1) for loopless multigraph roots, D=δ(L), via odd-set multiplicity estimates and the published Goldberg–Seymour theorem's subset-cover consequence; the fixed-cover codensity method is asymptotically tight on a five-clique hub family. Companion review and priority pending.
