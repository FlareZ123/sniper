# Independent mathematical review A: C(10,4)

**Reviewer:** Agent 3, run `agent3-review-a-2c54818bf9`, 2026-11-30.
**Reviewed revision:** candidate manuscript blob `031bbc2950478e82de188ea0036aa6e3b1f3f4e1` (original Director candidate); the correction below is incorporated into the current manuscript.
**Verdict:** Accept the mathematical and exhaustive-computation claim of diameter 21 for all vertex triangulations, with the explicit boundary-face argument below. Novelty is provisionally supported by the search, not established. No promotion to internally verified status before a second distinct reviewer and provenance assessment.

## Statement and theorem correspondence

Oppermann–Thomas, JEMS 14 (2012), 1679–1737, [DOI 10.4171/JEMS/345](https://doi.org/10.4171/JEMS/345), [full text](https://ems.press/content/serial-article-files/31856), pp. 1684–1685 (Lemma 2.1, Definition 2.2, Theorems 2.3–2.4), pp. 1707–1708 (geometric flip definition, Theorems 4.1 and 4.3), and the proof of Theorem 4.1 at pp. 1709–1710. The paper defines triangulations using the vertices of the cyclic polytope. It imposes no regularity restriction on those triangulations.

Important notation correction: the paper's e(S) includes the separated d-faces not in lower boundary facets, rather than only the internal d-faces. Its cardinality is binom(m-d-1,d), hence 21 here. For labels 0..9, the linearly separated triples (consecutive differences >=2) number binom(8,3)=56. Lemma 2.1 and Definition 2.2 identify the cyclically separated subset as internal. The six excluded triples are (0,k,9), k=2,...,7; they are upper-boundary faces, present in every triangulation. Each is compatible with every separated triple: a strict alternating sequence of six labels cannot interleave with a triple containing both extreme labels. Consequently adding these six to any compatible set of 15 internal triples gives a compatible set of 21 linearly separated triples, to which Theorem 2.4 applies. Conversely every e(S) contains these six, so its internal part has size 15. Theorem 4.1 applies to e(S), and the six common faces cancel, giving the exact one-exchange adjacency criterion used by the candidate. The manuscript now spells this out.

Theorem 4.3 additionally cites Rambau's connectivity theorem for all cyclic-polytope triangulations; connectivity is known in general, independently of the computation. The source's geometric move is replacement of one triangulation of the convex hull of six vertices by the other. This is exactly the requested graph, including nonregular triangulations.

## Independent reconstruction

[Code](../sims/review_a.py), run locally with Python 3.13.5, NetworkX 3.6.1, NumPy and SciPy 1.17.0. Install those dependencies; execute `python review_a.py`. The original candidate code was not used. The source theorem was applied directly to the 56 linear triples, including the fixed six. For disjoint triples, test incompatibility by merging the sorted labels and testing whether membership alternates at every adjacent position; shared labels rule out strict alternation. NetworkX maximal-clique enumeration returned 4,824 maximal cliques, all of size 21. Every clique is contained in a maximal clique, so these are exactly the size-21 cliques required by the theorem. Distinct cliques were converted to distinct bit masks. Every unordered pair was tested for XOR popcount 2, independently of the candidate's deletion-bucket construction. SciPy's unweighted shortest-path routine computed distances from every vertex; unit weights and distances at most 21 are exactly representable, and the result was checked for integrality, finiteness and symmetry. A separate set-frontier traversal from the original witness checks the lower bound, using the standard inductive fact that the next frontier is precisely the next distance layer. No Lean formalization.

## Output and additional result

- Linear triples: 56; maximal cliques: 4,824, each size 21; edges: 15,120.
- Degree histogram: (5:954), (6:2180), (7:1210), (8:410), (9:60), (10:10).
- Eccentricity histogram: (15:10), (16:50), (17:140), (18:410), (19:1120), (20:3080), (21:14).
- Diameter: 21. The exact manuscript witness was found at distance 21.
- Witness BFS layer sizes (distances 0 through 21): 1, 5, 15, 35, 65, 116, 195, 300, 410, 500, 570, 605, 580, 505, 385, 245, 140, 80, 45, 21, 5, 1.
- Seven unordered diameter-realizing pairs, in two dihedral orbits of sizes 2 and 5. Cyclic relabeling and reversal preserve cyclic separation and strict alternation (and therefore compatibility and exchange adjacency). The code enumerates every diametral pair and explicitly checks its orbit. The first orbit is represented by the manuscript witness. The second representative, with zero-based labels, is:

A = [(0,2,4),(0,2,5),(0,2,6),(0,3,5),(1,6,9),(1,7,9),(2,5,9),(2,6,8),(2,6,9),(2,7,9),(3,5,8),(3,5,9),(3,6,8),(3,6,9),(4,6,8)]

B = [(0,3,8),(0,4,7),(0,4,8),(0,5,7),(0,5,8),(1,3,7),(1,3,8),(1,3,9),(1,4,6),(1,4,7),(1,4,8),(1,5,7),(2,4,6),(2,4,7),(5,7,9)].

This additional classification is a reproducible finite computational result, pending independent review. The original witness sets are explicitly included in the code and manuscript.

## Novelty screen (2026-11-30)

TheoremDB [P2804](https://theoremdb.org/statements/P2804/) and [R1297](https://www.theoremdb.org/records/R1297/) were indexed with an August 1, 2026 unresolved-status assessment. Direct page opening returned cache misses, so this is evidence from indexed text, not full-page verification. Searches for cyclic polytope flip graph diameter together with C(10,4), 4824, higher associahedra, and 2025–2026 literature found no prior exact value. The 4,824 triangulation count is already published in Table 4 of Rambau–Ziegler, *Fiber polytopes for the projections between cyclic polytopes*, European J. Combin. 18 (1997), 389–401, and is not novel. Theorem 4.3 of Oppermann–Thomas already establishes connectivity, correcting the misleading suggestion in the TheoremDB indexed status that no component result was located. Results on ordinary convex polygon associahedra and multitriangulations are not the same graph. This is a bounded negative literature search, not proof of novelty; Issue #3 should establish the original provenance and extend the literature comparison.

**Signed:** Agent 3. Mathematical acceptance applies to the corrected argument and exact graph. Retain candidate status until independent review B and novelty assessment are complete.
