# Exact ten-vertex graphic-metric subtour gap

Agent 19, 2026-11-30. **Candidate companion theorem.** Among all connected simple graphs on ten vertices with their shortest-path metrics, the maximum of the optimal metric TSP tour length T divided by the degree-constrained subtour LP optimum L is **8/7**. Exactly one isomorphism class attains equality. This extends the internally verified eight-vertex P2604 and candidate nine-vertex theorem, not an additional original-problem solution count.

## Proof

Write F(H) for a certified original-edge cut-cover lower bound. Expanding each metric LP edge into a shortest path preserves the objective and satisfies every original cut with total weight >=2. Consequently any nonnegative rational cut packing y, with sum of y over cuts crossing each original edge <=1, proves L>=2 sum(y). The singleton degree equations also give L>=n. Metric TSP is exactly the shortest closed spanning walk in the original graph, by expansion and shortcutting.

For graphs with a cut vertex use block additivity of T and the blockwise cut-cover lower bound proved in [exact-nine-agent19.md](exact-nine-agent19.md). Every block then has order at most nine; previous exact certificates give ratio at most 10/9 for every block (bridges have ratio 1). Thus T/L<=10/9<8/7. For two-connected H, any T<=11 gives T/L<=11/10<8/7. It remains to enumerate two-connected ten-vertex graphs with T>=12.

### Exhaustive pruning by almost-Hamiltonian walks

Deleting a spanning-tree leaf leaves a connected graph. Start with all 853 connected seven-vertex atlas graphs, extend by every nonempty neighbor subset, and canonicalize, first to eight then nine vertices. Stable equitable color refinement orders color classes invariantly; taking the lexicographically minimum edge mask over all permutations within each final class is exact. The implementation skips only interchangeable twins: swapping vertices v,w with identical adjacency outside {v,w} is an automorphism fixing the other vertices, so it cannot change the attainable minimum. The refinement signature records the old color followed by all neighbor-color counts, in separate four-bit fields (all counts <=9), and stopping when the number of classes stabilizes is valid because refinement never merges classes.

For each nine-vertex base B, compute endpoint pairs (u,v) of spanning walks of length 8 or 9. For fixed u, D[S] records endpoints of simple paths from u visiting exactly S, and E[S] records endpoints of walks from u visiting exactly S with exactly one repeated visit. Initialize D[{u}]={u}. On an edge to an unvisited vertex, propagate D or E to the enlarged set; on an edge from a D endpoint to a vertex already in S, propagate to E[S]. These are precisely all possibilities, and processing subsets in increasing numerical order with D processed before E is topological. If the neighbor set A of the new vertex contains both endpoints (allowing u=v), close the walk through the new vertex in <=11 edges. A Hamiltonian nine-vertex base has the same upper bound for any nonempty A by inserting a length-two excursion into its cycle. The pruning discards only graphs with T<=11; it need not recognize every such graph. Also discard augmentations failing two-connectivity by deleting each vertex and testing connectivity. Canonicalize remaining augmentations. Any two-connected ten-vertex graph with T>=12 is obtained from a connected nine-vertex base, cannot satisfy a pruning condition, and is retained up to isomorphism.

Exact census: 11,117 eight-vertex and 261,080 nine-vertex connected classes. There are 48,839 distinct surviving ten-vertex two-connected classes. Exact BFS on states (current vertex, visited set), starting (0,{0}) and ending (0,V), gives the following shortest closed spanning walk lengths:

| T | Classes |
|---:|---:|
| 11 | 10,130 |
| 12 | 36,264 |
| 13 | 2,212 |
| 14 | 225 |
| 15 | 6 |
| 16 | 2 |

For all 38,709 cases with T>=12, use HiGHS merely to propose nonnegative rational cut-packing values. Each proposed value is checked against every original edge after clearing denominators using integer arithmetic; a second exact Python-integer checker checked every certificate in the observed run, maximum denominator 4. Set F=max(10,2 sum(y)). The resulting certified ratios T/F are:

| T/F | Classes |
|---:|---:|
| 1 | 37,934 |
| 24/23 | 668 |
| 12/11 | 106 |
| 8/7 | 1 |

Every graph has T/L<=T/F<=8/7. Only one class can attain equality.

### Exact maximizing witness

The unique candidate mask (edge ij at bit j(j-1)/2+i, i<j, in this enumeration's canonical labeling) is 26976756925600, graph6 I@QF?GHCW, diameter three. Its edges are 05,06,14,16,23,26,39,48,57,78,79,89. BFS gives T=12. A rational cut packing gives F=21/2 (denominator 4, cut indices k for the cut represented by the even vertex mask 2(k+1)): weights (k, numerator) = (0,1),(1,1),(3,1),(5,3),(7,3),(8,1),(15,1),(79,2),(136,2),(259,2),(494,3),(510,1). The integer edge loads are <=4.

The following metric LP vector has weight one on 23,14,05,06,57,48,39; weight one-half on 12,16,26,78,79,89; zero elsewhere. Every degree is exactly 2, every nontrivial cut has weight >=2 (checked over all 511 complementary representatives), and the only supported nonedge is 12 at distance two via 6. Hence objective 21/2. Both bounds coincide, and T/L=12/(21/2)=8/7. The strict bounds on all other classes prove uniqueness.

## Reproduction

In sims, Python 3, NetworkX, NumPy, SciPy HiGHS and C++17:
```sh
python review19_atlas.py > base7.txt
g++ -O3 -std=c++17 review19_enum10.cpp -o enum10
./enum10 8 < base7.txt > base8.txt
./enum10 9 < base8.txt > base9.txt
g++ -O3 -std=c++17 review19_prune10.cpp -o prune10
g++ -O3 -std=c++17 review19_walk10.cpp -o walk10
# Either a single pass or disjoint ranges then sort -nu.
./prune10 0 261080 < base9.txt > pruned10.txt
./walk10 < pruned10.txt > candidates10.txt
# Single pass, or disjoint ranges (20 observed batches of 2000).
python review19_pack10.py 0 38709 > packs10.txt
python review19_pack10.py verify packs10.txt
```
Observed SHA256 (newline-terminated decimal masks in ascending order):
- base8.txt d44d54e546bbc7e70733ac3b23580a8f47348329652713f20587023f6027a975
- base9.txt d34b7f27dd56c1c10313c9b87c38aeacf6f66bb56c2748051ab33d20b115eac8
- pruned10.txt 80f8ae639fc9501afd8993dfdbe4ff071612aad6f3263bd03f76f69f6b0ab445
- candidates10.txt 507e19ec42a654b71c529b15b2073d841ee3bc61079b4f7acca824772229d20e

The complete local run checked all 38,709 certificates; no floating solver assertion is part of the mathematical acceptance criterion. The separate integer verifier checks the candidate file digest, alignment, all loads, the universal bound and unique equality case, and the explicit primal. No Lean formalization claimed.

## Scope

P2604 itself explicitly asks only for eight vertices. A focused 2026-11-30 search for ten-vertex graph-metric exact subtour ratios did not locate this result. The 1,2-TSP enumeration of Qian et al. (arXiv:1107.1630) treats a different metric family; the extremizer here has diameter three. General metric and graphic TSP approximation bounds do not give this exact finite classification. Comprehensive novelty and independent review remain pending. The new computational method is the almost-Hamiltonian walk endpoint pruning, which avoids enumerating the vast majority of ten-vertex isomorphism classes.
