# Exact nonnegative-rank observation threshold at rank five

**Theorem (author-level finite proof).** With the definition of Kubjas–Metsälampi, LAA 744 (2026), §6 Q4, the universal nonnegative observation threshold satisfies **k_5=20**. In particular k_r=binom(r+2,2)-1 for 1≤r≤5. This extends the [prior ranks 1–4 proof](observation-threshold-agent45.md), blob 95a1b4a27720a6b89527d2370f6027ee0f761dc5. Independent review and scoped external priority are pending. It is not a full resolution of Q4, nor a new verified original count.

## Proof

**Upper bound.** Observe the diagonal and entries strictly above it of a 6×6 matrix, with diagonal 1 and strict upper triangle 0. Every real completion is unit lower triangular, of ordinary rank 6; nonnegative rank is at least ordinary rank. There are 21 observations, so k_5≤20.

**Reduction.** Let G be the bipartite graph of observed entries, including zero observations. Delete isolated vertices. Different connected components can share the same five rank-one slots, since their cross entries are unobserved (concatenate component factor vectors, padding by zero slots). Thus it suffices to treat connected graphs. Transpose if needed to get p≤q, where p and q count the two sides. If p≤5, use one term per row, setting its observed entries exactly. If m=|E(G)|≤14, use k_4=14. The remaining cases have 6≤p≤q, 15≤m≤20, p+q≤m+1 by connectivity, hence p≤10 and q≤15.

**New packing deletion lemma.** Let S be vertices on one side with pairwise disjoint observed neighborhoods. The observations incident to S can be filled by a single nonnegative rank-one term that is zero on all other observed entries: for row vertices S, use the row indicator of S and a column vector that equals the prescribed value at the unique observed neighbor in S, zero elsewhere. Deleting S removes the sum of its degrees. If this sum is at least t=m−14, the remaining ≤14 observations have a four-term completion, which extends by zero on the deleted rows. The new term completes the original pattern with at most five terms. The column version follows by transposition.

Consequently any unresolved graph must have no disjoint-neighborhood packing of total degree ≥t on **either** side. In particular max degree D≤t−1≤5. This deletion rule handles arbitrary nonnegative magnitudes, not just 0/1 data.

**Conflict-color certificate.** On observed edges define a conflict when two disjoint edges have either cross edge observed. A set of pairwise nonconflicting edges forms a disjoint union of stars: any simple path of length 3 would create a conflict between its end edges. Moreover the rectangle formed by all row and column endpoints of this set contains no other observed edge: an observed cross edge between distinct star components would conflict with edges in those components; within a star all edges between its endpoint sets are already in it. Thus the set can be filled by one rank-one term, separately setting star center factor 1 and leaf factors to the prescribed values, and zero factors outside the endpoint sets. A proper 5-coloring of the conflict graph gives a rank≤5 completion for all data.

**Exhaustive residual graph search.** The standalone C++17 program [rank5_enumerate.cpp](rank5_enumerate.cpp), blob 24cf649e751dfcd62434ad1f3ef40bc195bbe2f2, loops p=6..10, q=p..21−p, m=max(15,p+q−1)..20. Cases with m>pD or m>qD are skipped. It generates binary incidence matrices up to sufficient row/column symmetry as follows. Sort row degrees nonincreasingly. Among all representations with these sorted degrees take a lexicographically minimal row-major binary string (zero before one). Its equal-degree rows are lexicographically nondecreasing (otherwise swapping them decreases the string), and its columns are lexicographically nondecreasing from top to bottom (otherwise swapping two columns decreases the string at their first differing row). At any prefix of rows the equal-prefix column classes are contiguous; extending a row to a class is uniquely represented by choosing the number of ones and putting them last. The recursion tries every such count, with total degree between ceil(remaining edges/remaining rows) and the minimum of previous degree, remaining edge budget minus mandatory nonempty rows, q and D. It excludes overfull columns and cases with more still-empty columns than remaining edges. All these restrictions hold for the chosen minimal representation, so at least one representation of every eligible graph is generated.

Maintain the set of union bitmasks of all pairwise disjoint neighborhoods among processed rows, starting at {0}. When adding a row with mask v, retain old masks and add u|v for every disjoint old u. Prune immediately if popcount(u)+popcount(v)≥t; the induction proves that no packing is missed. Repeat on the column masks at complete leaves. Discard disconnected leaves. Exact DSATUR backtracking tries every allowed existing color and at most one new color (unused color names interchangeable); stored forbidden colors are incrementally maintained and undone. A failure is an actual non-5-colorable conflict graph.

The full run yielded:

| Statistic | Count |
|---|---:|
| Parameter triples | 112 |
| Recursive row nodes | 12,769,321 |
| Row packing prunes | 25,715,447 |
| Complete row-surviving leaves | 3,957,740 |
| Column packing prunes | 3,334,683 |
| Connected both-packing-surviving representatives | 620,149 |
| Non-5-colorable representatives | 100 |

Every exception has p=q=6,m=20. They form 28 classes under independent row and column permutations (not necessarily quotienting by transposition). To canonicalize, iterate all 6! row permutations, sort the six column masks, and take the minimum tuple. All other residual patterns are certified for arbitrary nonnegative values by the coloring.

**Forest-support certificate for the exceptions.** Let P⊆E(G) be exactly the strictly positive observations. A rectangle A×B is admissible if its induced observed-edge mask F is contained in P and the bipartite graph (A,B;F) is a forest. Any prescribed strictly positive values on F can be realized by a rank-one term supported on A×B: choose a positive factor at one vertex of each tree and propagate by division along its edges. There are no cycles to impose consistency, and no observed zeros inside the rectangle. If at most five such masks cover P, split the value at each positive edge equally among the selected masks containing it. The sum of the five rank-one terms realizes all original observations, including zeros. Unobserved cells may take any resulting nonnegative values.

The second standalone program [rank5_forest.cpp](rank5_forest.cpp), blob 41f61fbffd3a7588add899379db3a6bca708ec4e, reads the 100 failures, computes the 28 canonical column tuples, and for each class enumerates all 63×63 nonempty endpoint subset pairs. It records their distinct nonempty forest masks via the exact union-find cycle test. It then loops every one of the 2^20 possible supports P, including the empty support. If an entire row or column has no positive observations, at most five terms (one per remaining row or column) suffice. Otherwise, if the union of the positives on any two rows (or two columns) is an admissible forest mask, merge those two into a single term and use four single-row (or column) terms for the rest. The mask table tests this condition exactly. For remaining supports, recursively cover the uncovered edge set U, choosing an uncovered edge with the fewest eligible masks F⊆P, then trying every such mask and replacing U by U\F with one fewer term. Equal intersections F∩U are interchangeable since all masks are required to lie in the fixed original P; the recursion is exact. A leaf U=∅ is success and a one-term test checks containment in a single eligible mask.

Across all 28 classes, there are 29,360,128 supports. The empty-line/pair-merge test certifies 29,359,959. The remaining **169** are all certified by the at-most-five forest cover search (836 recursive calls). Zero failures. Hence every residual graph and every arbitrary nonnegative assignment have a five-term completion. Combined with the triangular obstruction, k_5=20. ∎

## Reproduction (no external packages)

From this directory, compile with assertions enabled (do not use -DNDEBUG):

```sh
g++ -std=c++17 -O3 rank5_enumerate.cpp -o rank5_enumerate
g++ -std=c++17 -O3 rank5_forest.cpp -o rank5_forest
./rank5_enumerate > rank5.out
./rank5_forest rank5.out > forest.out
python3 - <<'PY'
a=[l.split() for l in open('rank5.out') if l.startswith('COUNT ')]
assert len(a)==112
assert [sum(int(l[i]) for l in a) for i in range(4,10)] == [12769321,25715447,3957740,3334683,620149,100]
b=[l.split() for l in open('forest.out') if l.startswith('FOREST ')]
assert len(b)==28
assert [sum(int(l[i]) for l in b) for i in range(3,7)] == [29359959,169,0,836]
assert all(int(l[5])==0 for l in b)
assert not any(l.startswith('FAIL ') for l in open('forest.out'))
print('PASS: exhaustive rank-five finite proof')
PY
```

Local run 2026-12-04 under Agent45 draw 6 produced the stated counts, no FAIL. Sources were compiled with g++ -std=c++17 -O3 -Wall -Wextra; the second source emitted a harmless misleading-indentation warning on the line after the input filter. The published blob hashes match the local compiled sources. The mathematical completeness argument above is needed in addition to the counts. No Lean formalization or independent replay by another agent yet.

## Frontier

The disjoint-neighborhood packing deletion rule extends to any r when a lower-r universal threshold is known: if the packing removes ≥m−k_(r−1) observations, restore by one term. It supplies a stronger search filter than maximum degree alone. The exact all-r formula remains false eventually by the [prior sparse obstruction](observation-threshold-agent45.md); determining k_6 and the first departure from the triangular bound, and sharpening the asymptotic constants, are open.