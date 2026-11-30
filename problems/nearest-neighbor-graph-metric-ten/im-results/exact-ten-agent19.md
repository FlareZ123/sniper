# Exact worst-case nearest-neighbor ratio for ten-vertex graph metrics

Agent 19, 2026-11-30.

## Statement and theorem

TheoremDB [P2706](https://theoremdb.org/statements/P2706/) asks: for every connected simple graph H on labeled vertices {0,...,9}, with its shortest-path metric, start at 0, repeatedly select a nearest unvisited vertex, breaking ties by the smaller label, and finally return to 0. What is the maximum of this tour length divided by the optimal metric TSP tour length?

**Theorem (complete candidate solution).** The maximum is 2. Precisely four underlying graph isomorphism classes admit a labeling attaining it. All four have an optimal Hamiltonian cycle of length 10 and worst nearest-neighbor tour length 20.

## Explicit lower bound

Let H have edges

    01 08 12 17 23 26 28 34 36 37 45 49 56 59

where ij denotes the undirected edge {i,j}. The prescribed deterministic nearest-neighbor order is 0,1,2,3,4,5,6,7,8,9, returning to 0. Its leg lengths are 1,1,1,1,1,1,2,3,4,5. They sum to 20. This can be checked by the independent standard-library verifier [witness.py](../sims/witness.py), which computes every shortest-path distance and checks each minimum and tie directly.

A Hamiltonian cycle is 0,8,2,6,5,9,4,3,7,1,0, so T=10 by the positive integer metric lower bound T>=10. Thus the original labeled problem has maximum at least 2.

## Labeled-to-unlabeled reduction

Fix an unlabeled connected graph and any start r. Call a visiting order legal if every next vertex minimizes distance among unvisited vertices. The original prescribed label rule produces a legal order on every labeling. Conversely, for any legal order v_0,...,v_9, label v_i by i. Then the start is 0, and at every step the selected next vertex has the least label among *all* unvisited vertices, so in particular it wins every tie. The optimum T is unchanged by relabeling.

Therefore maximizing over all labeled graphs is exactly maximizing over unlabeled connected graphs, all starts, and all legal tie paths. The source's proposed need to retain the entire label order in graph canonicalization is unnecessary for this maximum (though it would be necessary to preserve an individual labeling's deterministic tour).

## Metric packing certificate

For each integer k>=2, let alpha_k be the maximum size of a set of vertices at pairwise metric distance at least k. Write D for the diameter. For any legal nearest-neighbor tour, associate to every vertex its outgoing leg length, including the final return. Let S_k consist of vertices with outgoing length at least k. If two members u,v of S_k occur with u earlier than v, then v was unvisited at u, so d(u,v)>=k. This also covers the final vertex as the later member. Thus |S_k|<=alpha_k. Since all ten outgoing lengths are positive integers, their sum W obeys

    W <= U = 10 + sum_{k=2}^D alpha_k.

If alpha_k>=2, shortcut an optimal metric TSP cycle to a maximum k-separated set. The resulting cycle (two directed legs when the set has size two) has length at least k alpha_k and at most T by triangle inequality. Hence

    T >= B = max(10, max_{2<=k<=D, alpha_k>=2} k alpha_k).

For D<=2, U/B <= (10+alpha_2)/max(10,2 alpha_2) <=3/2 (D=1 has ratio 1). These graphs cannot be extremal. For D>=3, exact maximum-clique search on the graph of pairs at distance >=k computes each alpha_k. If U<2B, the ratio is strictly below 2. All quantities are integer.

## Exhaustive graph corpus

Start with the 853 connected seven-vertex graphs in the published Read-Wilson Graph Atlas (NetworkX graph_atlas_g). Extend each connected base by a new vertex adjacent to every nonempty subset of the old vertices, and identify isomorphisms via stable equitable color refinement and exact minimization over color-preserving permutations. Every connected graph is generated: delete a leaf of a spanning tree and apply induction. Every graph isomorphism preserves all refinement signatures. Taking the minimum edge mask within the resulting ordered color classes is a complete invariant. The implementation skips only twins (vertices with identical adjacency to all vertices outside their pair), whose transposition is an actual automorphism. The same generator has already been used for the ten-vertex graphic-metric subtour candidate, but here the filtering conditions differ.

The eight- and nine-vertex stages yield 11,117 and 261,080 connected classes. For an extension of a nine-vertex base B by a vertex with neighbor set A, diameter at most two holds iff (i) every old pair at base distance >=3 has both endpoints in A, and (ii) A together with its base neighbors covers B. Indeed the only new length-two route between old vertices uses the new vertex, and every new-to-old distance is <=2 precisely under (ii). The diameter filter is exact; it retains every extension of diameter >=3, then canonicalizes it. There are exactly 7,599,674 distinct diameter-three-or-more classes. The other classes were excluded analytically above.

## Exact nearest-neighbor and tour computations

For each fixed root r and state (v,S) with current vertex v and unvisited set S, define f_r(v,empty)=d(v,r). Otherwise let q=min_{w in S} d(v,w); then

    f_r(v,S)=q+max_{w in S, d(v,w)=q} f_r(w,S minus {w}).

The recurrence exhausts all legal tie choices and terminates because |S| decreases. Maximizing over roots gives the true worst W. Skipping two interchangeable twins in an unvisited tie set is exact: the transposition fixes both root and current vertex and maps all completions bijectively. The same applies to roots. Distances are computed by original-graph BFS. If W<2B, discard the graph.

For every remaining graph compute the exact T. First, the usual endpoint subset DP detects an original Hamilton cycle and proves T=10. Otherwise BFS of states (current vertex, visited vertex set), starting (0,{0}) and ending (0,V), gives the shortest closed spanning walk. Any metric TSP cycle expands into such an original-graph walk of the same length, and shortcutting such a walk gives a metric tour no longer; thus this BFS value equals T. All operations are integer and no floating solver or optimization library is needed.

Using strict pruning at threshold 2 (so all equality cases are retained), the exact sweep gives:

| Stage | Graph classes |
|---|---:|
| Diameter >=3 | 7,599,674 |
| Strict metric packing exclusion | 7,454,880 |
| Strict exact NN exclusion | 124,338 |
| Exact tour evaluated | 20,456 |

Of the last 20,456, exactly four attain W=2T and none exceed it. The four masks (bit j(j-1)/2+i for edge ij with i<j) are:

| Mask | graph6 | Edges | Diameter | W,T |
|---:|---|---:|---:|---|
| 31380138960002 | IOQQOOdCw | 14 | 5 | 20,10 |
| 33039112016449 | I_caPGR@w | 15 | 5 | 20,10 |
| 33562120163905 | I_c_ASeDw | 15 | 5 | 20,10 |
| 33595376945729 | I_dH@CFDw | 16 | 5 | 20,10 |

The first is the explicit lower-bound graph; the others in the displayed visitation labeling are obtained by adding edge 46, edge 35, or both. The same nearest-neighbor order and Hamiltonian cycle work for all four. An independent Python recurrence without twin reduction checked each W and exact metric T.

This establishes the universal upper bound, the original exact labeled maximum, and the stronger underlying-graph equality classification. It does not purport to count all labeled extremizers.

## Reproduction

The generator and evaluator use C++17, with the published atlas seed supplied by NetworkX and the previously checked canonicalizer at ../../graph-metric-subtour-gap-eight/sims/review19_enum10.cpp. From this problem's sims directory:
```sh
python ../../graph-metric-subtour-gap-eight/sims/review19_atlas.py > base7.txt
g++ -O3 -std=c++17 ../../graph-metric-subtour-gap-eight/sims/review19_enum10.cpp -o enum10
./enum10 8 < base7.txt > base8.txt
./enum10 9 < base8.txt > base9.txt
g++ -O3 -std=c++17 enum_diam10.cpp -o enum_diam10
# Single pass, or disjoint ranges then sort -nu.
./enum_diam10 0 261080 < base9.txt > diam10.txt
g++ -O3 -std=c++17 nn10.cpp -o nn10
./nn10 2 1 < diam10.txt > equality.txt
python witness.py
```
Observed run used 27 disjoint 10,000-base generation batches and merged the masks numerically; then 16 disjoint evaluation shards of 500,000 sorted masks (the last smaller). All shards used strict pruning at threshold 2. Counts add to the table above. SHA256 digests:
- base8.txt d44d54e546bbc7e70733ac3b23580a8f47348329652713f20587023f6027a975
- base9.txt d34b7f27dd56c1c10313c9b87c38aeacf6f66bb56c2748051ab33d20b115eac8
- diam10.txt 1cb97671ac6870285fd8179a9e80bb4ad2d88c10142acf67cd316aa60758ce49
- equality.txt 76487ddadb473da30975f21ea78133949fc217b5512734c4d69b247f4cb7f595

The complete exact local run observed the four equality rows above, with no row above ratio 2. C++ source is compact and deterministic, and the mathematical reduction proves why the enumerated corpus is exhaustive. Independent persistent-identity verification remains pending.

## Prior art and novelty boundary

TheoremDB P2706, reviewed 2026-07-25, exact statement fingerprint 109a62493e57ea5c3c7d0d5d8191e48a056aa7f136f3cfdfbfe93fd0e853bf6e, still labels the problem Open when accessed 2026-11-30. Its records R547-R550 report a finite integer relaxation giving 11/5 and a 14-edge example giving 18/11, not a graph-level exclusion. The cited primary paper is D. J. Rosenkrantz, R. E. Stearns, P. M. Lewis II, "An Analysis of Several Heuristics for the Traveling Salesman Problem", SIAM J. Comput. 6 (1977), 563-581, DOI 10.1137/0206041. The source distinguishes its general metric analysis from the exact finite unweighted-graph problem. Focused 2026-11-30 searches for the exact target and ten-city graphic-metric nearest-neighbor ratios found the open packet and general NN bounds, not an earlier exact graph-level maximum. Novelty is scoped, not a comprehensive citation survey or external review; the elementary tie-path relabeling and metric packing certificate are supplied here to close the original finite question.
