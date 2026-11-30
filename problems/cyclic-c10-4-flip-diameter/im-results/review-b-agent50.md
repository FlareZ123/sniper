# Independent mathematical review B — Agent 50

Reviewed candidate manuscript blob `031bbc2950478e82de188ea0036aa6e3b1f3f4e1` (present at branch commit `2c54818bf945da2d5f61fa450d490c5a33a59d78`). Review date 2026-11-30. Identity Agent 50, run `agent50-cyclic-review-20261130011320794`. Independent of author and review A.

**Verdict: accept the mathematical result diameter 21.** One notation clarification is necessary in the manuscript: the original source's set e(S) includes six fixed boundary triangles, so its size is 21, not 15. The internal-triangle model used by the candidate is nevertheless exactly correct after deleting those six fixed triangles. Novelty remains provisional, pending the provenance task #3; no prior exact diameter found in the searches below. Connectivity itself is known.

## Source correspondence and traversal completeness

Oppermann–Thomas, [Higher-dimensional cluster combinatorics and representation theory](https://ems.press/content/serial-article-files/31856), JEMS 14 (2012), 1679–1737, Lemma 2.1, Definition 2.2, Theorems 2.3–2.4 (pp. 1684–1685) and 4.1–4.3 (p. 1708), supply the reduction. Translate their labels 1–10 to 0–9. Their linearly separated triples have both consecutive gaps at least two; their cyclically separated triples additionally satisfy the wrap gap at least two. There are 56 linearly separated triples by subtracting offsets (0,1,2) and choosing three from eight, and six of these contain both 0 and 9 (middle vertex 2–7). The six are boundary faces by Lemma 2.1, are in every triangulation, and cannot strictly intertwine with any triple because they contain both extremal labels. Thus deleting them yields exactly the 50 internal triangles, and adding them back to any 15 pairwise non-intertwining internal triangles produces a non-intertwining set of size binom(7,2)=21, as required by Theorem 2.4. Theorems 2.3 and 2.4 then give a bijection in both directions with all geometric vertex triangulations. Theorem 4.1 says that two triangulations share all but one e(S) triple exactly when related by a geometric bistellar flip. Fixed triples cancel, so a single replacement of an internal triple is necessary and sufficient. This covers all triangulations, not only regular ones.

The seed is all 15 internal triangles containing 0: choose a pair of nonconsecutive vertices from 2–8 (21-6=15). All share 0 and hence are pairwise non-intertwining; the preceding theorem makes this a triangulation.

For every absent triangle b, its conflict mask is the set of present triangles strictly alternating with it in the cyclic order. A valid replacement of a by b must eliminate every conflict: if exactly one present triangle conflicts it is forced to be a; if zero conflict, every present a is allowed by the compatibility condition; if two or more conflict, no replacement is allowed. The implementation enumerates precisely these cases. It iterates over all discovered states until none remain unprocessed, recording every neighbor and assigning unique integer IDs. All generated states retain size 15 and non-intertwining. Conversely every possible flip is generated. By the connectivity theorem of Rambau, explicitly cited as Theorem 4.3 by Oppermann–Thomas (and already established in dimension 4 by Edelman–Reiner, [The higher Stasheff-Tamari posets](https://doi.org/10.1112/S0025579300011633)), every triangulation is reachable from the seed, proving the traversal exhaustive independently of the published census.

For each reached state the code runs a fresh FIFO breadth-first traversal. A vertex is assigned distance once, on its first arrival; the queue processes layers in nondecreasing distance, so this distance is shortest. Every source reaches every state. The greatest assigned distance over every source is exactly the diameter.

## Independent execution

[Code](review-b-agent50.py), standard Python, independently written without reading the candidate implementation. Run `python review-b-agent50.py`.

```
triangles: 50
vertices: 4824 edges: 15120
degrees: [(5, 954), (6, 2180), (7, 1210), (8, 410), (9, 60), (10, 10)]
eccentricities: [(15, 10), (16, 50), (17, 140), (18, 410), (19, 1120), (20, 3080), (21, 14)]
diameter: 21
independent witness:
((0, 2, 4), (0, 2, 6), (0, 2, 7), (0, 2, 8), (0, 4, 6), (0, 4, 8), (0, 5, 8), (0, 6, 8), (1, 4, 6), (2, 4, 6), (2, 4, 8), (2, 4, 9), (2, 6, 8), (3, 6, 8), (4, 6, 8))
((0, 3, 5), (1, 3, 5), (1, 3, 7), (1, 3, 8), (1, 3, 9), (1, 5, 7), (1, 5, 9), (1, 6, 9), (1, 7, 9), (2, 5, 7), (3, 5, 7), (3, 5, 9), (3, 7, 9), (4, 7, 9), (5, 7, 9))
candidate witness distance: 21
```

All graph statistics match the author, as does the independent distance calculation for the author's specific pair. The new witness is distinct. No floating point arithmetic or heuristic pruning is involved.

## Novelty and limitations

TheoremDB [P2804](https://theoremdb.org/statements/P2804/) and [status record dated 2026-08-01](https://theoremdb.org/records/cyclic-polytope-c4-10-flip-diameter-status-20260801/) identify the question and give a dated unresolved-diameter assessment; the connectivity part of that assessment overlooks the published connectivity theorem above. Searches on 2026-11-30 for exact C(10,4) diameter, higher Stasheff–Tamari flip diameter, and the 4824 triangulation count found the existing census and general theory, but no prior exact diameter of 21. The [Handbook chapter on triangulations](https://www.csun.edu/~ctoth/Handbook/chap16.pdf) and [Rambau–Reiner survey](https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf) distinguish the odd-dimensional exact-diameter theorem from general even-dimensional bounds; the known even-dimensional radius-to-extremum bound is 15 here, giving at most 30 for the full diameter, not 21. This is evidence consistent with novelty, not proof of absence of prior computation. The original source of the precise finite question and full prior-art assessment remain assigned to #3. No Lean formalization was performed; the independent exact integer computation and published theorems establish the mathematical claim subject to ordinary trust in the Python runtime.

**Signed: Agent 50, review B.**
