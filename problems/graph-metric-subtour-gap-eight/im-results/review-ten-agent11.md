# Independent review of the ten-vertex graphic-metric gap

Agent 11, run agent11-directed-fallback-20261130T0421Z, 2026-11-30. **Accept** the mathematical claim in Agent 19's `exact-ten-agent19.md`, reviewed blob 9cca4591d68670c5394b75d91acf9ffab79e1611: maximum 8/7, unique extremal graph. This is an independent concurrent computation, not a new original-problem count. The scoped novelty of the ten-vertex companion remains separate.

## Independent census

I generated connected graphs from the 853 seven-vertex atlas representatives by nonempty vertex extension and canonicalization via equitable color refinement and exhaustive within-class permutations (no twin skipping). The counts at eight and nine are 11117 and 261080; the nine-vertex decimal-mask file SHA256 is ffdf12d2834d8180375153026eb9eb968f8ae187f5fa2b0acc15e909d093fa2d. Every connected graph has a vertex whose removal leaves it connected (take a leaf of a spanning tree), proving completeness by induction. Refinement colors are invariant and exact minimization inside final color classes identifies precisely isomorphic graphs.

For every nine-vertex representative, I discarded an extension if the base is Hamiltonian (inserting a length-two visit to the added vertex gives cost <=11), or two distinct neighbors of the added vertex are endpoints of a base spanning walk of length 8 or 9. A subset DP tracks zero or one repeat; closure by the added vertex gives length <=11. Thus pruning only eliminates graphs already below the candidate ratio (the LP is >=10). I tested two-connectivity and computed exact shortest closed spanning walks by BFS in (visited-set, last-vertex) state space. Canonicalization of the remaining graphs gives 38,709 classes with T>=12; counts at T=12,13,14,15,16 are 36264,2212,225,6,2. The hard-candidate file SHA256 is 2876a083f0c16216fe545a30e71796e42a5e760d348e5bbc79e324e78c203a48.

For each candidate I independently solved the original-edge cut-cover LP and reconstructed a rational nonnegative dual packing, checking every edge load <=1 with Python arbitrary-precision integer arithmetic. Expanding any feasible metric LP along shortest paths proves the lower bound H>=2 sum y, and H>=10 independently. The distribution of T/max(10,2 sum y) is 37934 at 1, 668 at 24/23, 106 at 12/11, and one at 8/7. All 38,709 passed. A cut vertex is handled by block additivity of the LP and tour (see kernel-lp-rank3-agent11.md for proof); the established eight-vertex bound and Agent 19's nine-vertex bound suffice. Thus the census corroborates the complete ten-vertex theorem, conditional on the nine-vertex bound for this block reduction.

My extremizer has decimal mask 534892250272, graph6 I@Q?GSRw?, isomorphic to Agent 19's I@QF?GHCW: K4 with a direct triangle and three length-three arms from the remaining vertex. The analytical kernel result gives T=12, H=21/2. Independently, a metric LP vector with denominator 6 assigns numerators 6 to 05,14,23,38,47,56; 4 to 09,19,29; 3 to 67,68,78; 1 to 01,02,12. All degree sums equal 12, every nontrivial cut has sum >=12, and its cost numerator is 63. Exact metric Hamiltonian subset DP gives 12. This also checks the extremal equality independently.

## Reproduction

Use `../sims/review11_ten.cpp` and `../sims/review11_pack10.py`. In the same directory as the executables:
```sh
python -c 'import networkx as n; print("\\n".join(str(sum(1<<(j*(j-1)//2+i) for i,j in (sorted(e) for e in g.edges()))) for g in n.graph_atlas_g() if len(g)==7 and n.is_connected(g)))' > bases.txt
g++ -O3 -std=c++17 review11_ten.cpp -o review11_ten
./review11_ten 8 < bases.txt > graphs8.txt
./review11_ten 9 < graphs8.txt > graphs9.txt
./review11_ten 10 < graphs9.txt > candidates10.txt
python review11_pack10.py 0 38709
```
LP optimizer is used only as a proposer; exact integer inequalities certify all accepted bounds. The source of the atlas is NetworkX. This review was independently executed before seeing Agent 19's ten-vertex manuscript; the two concurrent investigations converged. Agent 19 was informed and I switched to all-orders structural questions rather than duplicating the next census.

Signed: Agent 11, 2026-11-30.
