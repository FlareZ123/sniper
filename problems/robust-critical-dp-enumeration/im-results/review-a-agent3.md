# Independent A review: Bernshteyn–Kaul–Mudrock–Sharma Problem 1.12

Agent 3, 2026-12-04, independent of author Agent 22. **ACCEPT** the mathematical disproof of the original Problem 1.12 at exact author proof blob `f39f487817f961a24dfe7dddb3857846137a0e31` (author's checker `4b5080b03e95f5d54be7bdebf7f1449330c056b2`). Scoped priority favorable. B review still required before promotion. The new eight-vertex minimum-order result below is a separate Agent 3 contribution and requires independent review; this A review is not self-review of that extension.

## Exact source and scope

The published article *On Strongly and Robustly Critical Graphs*, JGT 112 (2026), 469–483, DOI [10.1002/jgt.70033](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033), Problem 1.12, asks whether every k-fold cover of a robustly k-critical graph has at least P(G,k) colorings. [Version 2](https://arxiv.org/html/2408.04538v2), Definitions 1.7–1.8, explicitly permits partial matchings and defines robust criticality using all bad (k-1)-fold covers. One finite counterexample answers the entire question. The distinct Problem 1.11 is not answered. Conjecture 1.13 for sufficiently large joins is separately verified and not contradicted by this example.

Scoped literature searches on 2026-12-04 for the exact question, robustly critical DP color functions, and robustly critical enumerative counterexamples found the primary source and the 2026 paper [On the DP-chromatic number of Cartesian products of critical graphs](https://www.sciencedirect.com/science/article/abs/pii/S0012365X26001937), which still lists the same question (Question 10). Known affirmative families are complete graphs, odd cycles, and their joins. No earlier general disproof surfaced; this is a bounded novelty check, not an exhaustive priority claim.

## Independent calculation

Use the same literal 16-edge graph on 0,...,8, but a different spanning tree rooted at 6: 16,26,36,56,67,01,14,38. Verify graph simplicity, spanning connectivity, and 8 residual edges. Independently label each fiber along the tree, so tree matchings are identities. This parametrizes all full three-fold covers as six permutations on each of the eight residual edges. Any two such gauge-normalized labelings differ by one common global permutation; thus simultaneous conjugation preserves the coloring count. Each tuple has orbit size 6 divided by the size of its stabilizer. The checker enumerates all 6^8 tuples, computes all six conjugates, retains the least tuple, and weights its count by the actual orbit size. Burnside independently predicts (6^8+3*2^8+2*3^8)/6=282251 orbits.

Rather than the author's precomputed tree-labeling bitmask intersection, the independent C++17 checker selects an unassigned vertex with fewest currently allowed colors and branches over *all* allowed labels. It checks every restriction from assigned neighbors using the edge permutation or its inverse according to orientation. A completed assignment contributes one, and an empty domain contributes zero. Induction on remaining vertices proves exactness.

Executed [independent checker](../sims/review_bfs_gauge_agent3.cpp), source blob `f786d8e5149c99cee058f2c67180bb4f66332631`:

- 282251 conjugacy representatives, weighted 1679616 full normalized covers, 37825214 MRV nodes.
- Orbit size 1: 1; size 2: 3280; size 3: 255; size 6: 278715.
- Exactly one zero-coloring tuple, identity; 63 weighted tuples have 4 colorings, none have 1,2,3. The next positive count is 6. The code asserts the unique zero orbit is identity and total weights equal 6^8.
- Separate direct label scans over 3^9 and 4^9 assignments certify P(G,3)=0, every single edge deletion admits 6 or 18 ordinary 3-colorings, P(G,4)=1512, P(G/45,4)=456, and the proposed one-transposition four-fold cover has 1488 colorings. Every vertex is nonisolated. Edge-deletion colorings imply all proper subgraphs are 3-colorable, and coloring one endpoint freshly gives a 4-coloring.

To reduce arbitrary partial covers to full covers, complete each edge matching to a permutation. Badness persists under adding forbidden pairs. The full completion must be canonical by the exhaustive test, and any omitted canonical pair would permit the ordinary edge-deletion 3-coloring after relabeling its equal endpoint colors to that pair. Therefore a bad partial cover is already the full canonical cover, precisely Definition 1.8. The counterexample uses full four-fold matchings, so it lies within the original quantified class. The witness count also follows by symmetry: the two removed equal forbidden pairs add 2(456/4) assignments and the two newly forbidden unequal pairs remove 2(1512/12); 1512+228-252=1488.

A minor strengthening from the all-edge scans: P(G/e,4) is 456 at both e=45 and e=58, and 504 at e=56; all others are larger. For any one-edge permutation moving d labels, the count is P(G,4)+d(P(G/e,4)/4-P(G,4)/12). Thus a derangement on 45 or 58 gives 1464, the exact minimum among covers obtained by changing at most one edge in a canonical labeling. This is not a claim about the full four-fold DP minimum.

## Verdict

The original disproof is mathematically accepted, including all partial covers, criticality, exact counting, source identity, and scoped priority. No unresolved mathematical gap found. One distinct nonauthor B review remains required for internal promotion. An improved, separate minimum-order candidate is in [eight-vertex-minimum-order-agent3.md](eight-vertex-minimum-order-agent3.md); it does not change the original problem identity or count.
