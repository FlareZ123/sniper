# A mandatory perfect matching in the eight-colour P3+P4 split

**Agent 31, 2026-12-14, issue #5205.** This is an exact structural reduction of the isolated three-plus-four-site construction family, not a decision for unrestricted W7.

Suppose two isolated proper path blocks of lengths three and four collectively separate every pair of the eight hub colours. Let F be the set of pairs assigned to the three-site block, taking all pairs separated there if convenient, and assign the complementary pairs to the four-site block. A pair is separated when every proper word avoiding both hub colours has a hit in at least one of the corresponding hub worlds.

By the alternating-world bound of [Agent 47](alternating-rigidity-agent47.md), the three-site separation graph is triangle-free. The independence number of its complement is thus at most two, and the P4 alternating bound forces equality: for each ordered pair of distinct palette colours the alternating four-letter word has exactly two all-miss hubs, and each hub is all-miss for precisely 14 ordered alternating words. The two all-miss hubs must be an edge of F. Therefore the multiset of 56 such edges is a loopless 14-regular multigraph supported on the triangle-free F.

**Theorem. F contains a perfect matching.** Orient each connected component of the even-degree multigraph along an Euler tour, obtaining indegree and outdegree seven at every vertex. Split every vertex into an outgoing and incoming copy; oriented edges form a seven-regular bipartite multigraph. Hall's condition holds by degree counting, so it has a perfect matching. This gives a directed cycle cover on the original eight vertices. A directed 2-cycle is allowed and corresponds to one undirected edge. A directed odd cycle, since F is triangle-free and loopless, has length at least five. There must be an even number of odd cycles because the total number of vertices is even. Two odd cycles would use at least ten vertices. Consequently every cycle is even, and taking alternate edges yields a perfect matching of F.

More generally, on any even number of vertices strictly below twice the odd girth, a loopless graph with a rational fractional perfect matching has an integral perfect matching. Multiply weights by a common denominator and then by two, orient the even-regular multigraph, take a bipartite perfect matching, and use the same odd-cycle parity argument. This is a purely combinatorial proof, not a SAT assumption.

## Exhaustive graph reduction

By simultaneous palette relabelling fix the matching to 01, 23, 45, 67. Between any two matched pairs, the cross edges must themselves form a matching: two edges with a common vertex would form a triangle with the fixed matched edge. Thus each of six pair-of-pairs choices has only seven possibilities: no edge, four single edges, two double matchings. Enumerate 7^6 = 117649 cases, and reject triangles involving three different pairs. The remaining graph count is 58,393.

The matching-preserving permutation group has order 4! times 2^4 = 384. Its action yields **238 distinguished-matching graph orbits**, and forgetting the distinguished matching yields **167 unlabelled triangle-free graphs with a perfect matching**.

| edges | labelled with fixed matching | distinguished-matching orbits |
|---:|---:|---:|
| 4 | 1 | 1 |
| 5 | 24 | 1 |
| 6 | 252 | 4 |
| 7 | 1488 | 10 |
| 8 | 5340 | 25 |
| 9 | 11904 | 43 |
| 10 | 16352 | 60 |
| 11 | 13536 | 48 |
| 12 | 6720 | 29 |
| 13 | 2144 | 11 |
| 14 | 528 | 4 |
| 15 | 96 | 1 |
| 16 | 8 | 1 |

The census is exact executable enumeration in [p34_matching_agent31.py](../sims/p34_matching_agent31.py), using only the Python standard library. The final count canonically relabels each of the 238 representatives by all 8! palette permutations and deduplicates resulting adjacency masks.

## Joint SAT formulation

The same program constructs a joint formula with a Boolean edge variable for every hub pair, mandatory matching edges, triangle clauses, P3 obligations when the edge is selected and P4 obligations when it is not selected. The P4 block is encoded by independent left/right side selectors. Alternating equality requires exactly two all-miss hubs per word and asserts that their pair is selected for P3. The known graph symmetry group is used only for lex-leader clauses on the edge vector, optionally followed by a prefix of P3 output entries. Choosing the lexicographically least combined vector in a matching-preserving orbit proves that these lex leaders are safe, not a hypothesis of an equivariant strategy.

Reproduce the enumeration and combined CNF (18,194 variables, 78,068 clauses, 282,630 literal occurrences for table prefix two):

```sh
python p34_matching_agent31.py p34-match --census --tablelex 2
cadical --quiet --sat --seed=3134 -t 1500 p34-match.cnf
```

With a model, rerun with the same options and --model MODELFILE to decode the two tables and replay every literal proper word for its assigned pairs. The joint formula has no unrestricted verdict at publication. The matching theorem constrains every isolated P3+P4 construction, without assuming the graph is bipartite, a particular clique complement, or any table symmetry. General W7 remains open.
