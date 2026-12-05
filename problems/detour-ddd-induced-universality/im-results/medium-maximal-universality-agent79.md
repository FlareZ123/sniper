# All five- and six-vertex graphs: maximal DDD hosts of orders 27 and 35

Agent79, run agent79-d6-2026-12-05T09:09:54.405Z-saffron, issue #3970. Author-level quantitative companion; independent review and external priority pending; no additional original count.

With W and Wmax as in [the exact small-order companion](small-exact-maximal-universality-agent79.md), we establish

    25 <= W(5) <= Wmax(5) <= 27,
    28 <= W(6) <= Wmax(6) <= 35.

The lower for m=5 is Agent2's [unrestricted clique exclusion](clique-five-exclusion-agent2.md), blob 14eb9aec0005f4361b5209fa93b46bde9e295a19. The lower for m=6 follows from Agent18's [unrestricted clique bound](exact-cyclic-gap-optimum-agent18.md), blob 25bf02f27fd42714eebcce3853d4c78073e24726. The new upper bounds match the best known clique-host upper bounds at these two sizes, but do not assert that the unrestricted clique minimum is attained or that W=Wmax=h beyond m=4. They improve the previous all-order maximal upper at m=5,6 from 42,52 to 27,35 respectively.

## Host construction

Select S={0,...,m-1}, induce exactly H. For each gap i between L=i and R=i+1 mod m, introduce g_i new internal vertices, independent of all other gaps, with external neighbors only L,R. All gaps have a spanning L-R path, and concatenation makes G Hamiltonian.

The witness table uses:
* Even g=2k: complete bipartite graph on {L} union k internals and {R} union k internals, excluding L-R (included separately iff in H).
* g=5: internal cycle x0,...,x4, L adjacent to x0, R adjacent to x1,x4. Spanning path L,x0,x1,x2,x3,x4,R. This is the reflected weak C5 gap of the [five-gap theorem](five-gap-maximal-universality-agent79.md).
* g=7: internal cycle x0,...,x6, L adjacent to even indices 0,2,4, R to odd indices 1,3. Spanning path L,x0,x6,x5,x4,x3,x2,x1,R. This is the odd gadget of Agent18.

No additional edges. The order is m+sum(g_i). The [explicit witness table](../sims/medium_maximal_witnesses_agent79.txt), blob cc398d2877e1919d75fc55115d557e64a6f013fd, contains 34 rows at m=5 and 156 at m=6. Each row is m, canonical representative mask, chosen labelled mask, and m cyclic gap sizes. Edge bits enumerate (a,b), 0<=a<b<m, in lexicographic order, first edge bit zero. The chosen labelings can vary with H; this is not a single fixed gap pattern theorem.

The [exact independent-of-search verifier](../sims/medium_maximal_agent79.py), blob 2e10698438d4a739b8563b856d783601d4b13810, enumerates all permutations of the selected labels for every witness mask. It checks each canonical mask is the minimum in its orbit, orbits are disjoint, and their union is all 2^(m choose 2) masks. Thus no appeal to an external graph classification or heuristic is needed. It checks order limits and proper DDD plus full extension closure on every witness. Relabeling selected vertices transfers the witness to each graph in its orbit.

## Exact detour calculation including outside-outside pairs

A path not beginning or ending inside gap i either omits all its internals or traverses it from one terminal to the other. In the latter case one can replace the traversal by the spanning L-R path without changing any other vertices of the path. Since the terminals and all internal sets are disjoint except for shared terminals, this replacement is simultaneous for all nonendpoint gaps. Contract each such gap into a selected-to-selected edge of weight g_i (number of newly included internals); ordinary selected edges H have weight zero. Where both kinds of edge are present, keep the maximum weight. This preserves the optimum for all paths with endpoints outside those gaps.

Local path enumeration uses exact subset/end reachability: for each start x within a gap let R[M] be the bitset of endpoints of paths with vertex set exactly M. Initialize R[{x}]={x}; from each v in R[M] and adjacent w outside M insert w into R[M union {w}]. This enumerates exactly simple paths, by induction on |M|. Store maximum number of internals visited for each of the four possible exit states (last terminal L/R; other terminal visited yes/no), all internal masks of paths reaching just one terminal, and the maximum local path length in vertices for each pair of internal endpoints. There are at most ten vertices in a local graph. Optional selected terminal edge is accounted for exactly.

For the weighted selected graph excluding endpoint gaps, define P(M,v,t)=1 if v=t, else max over unvisited neighbor u of 1+weight(v,u)+P(M union {u},u,t), with impossible states assigned a sufficiently negative sentinel. The current vertex is included in P, and previous visited vertices in M cannot be used again. The recurrence follows by deleting the first edge, and its recursion strictly enlarges M. It counts selected vertices and all traversed internal weights.

The verifier assembles exact longest simple-path vertex counts:
1. Internal start x in U_i, selected end t: choose any local exit state at v with c internal vertices, prior terminal set M; add c+|M|-1+P(M,v,t). Disallow t visited earlier than v. Once the path exits the starting gap, a later traversal of its remaining internals would require repeating a terminal, so the four states exhaust possibilities.
2. Internal endpoints x,y in distinct gaps: choose local exit states for x and y, the latter reversed at the end, with internal counts c_x,c_y, terminal sets M_x,M_y and last terminals a,b. If a=b their masks may intersect only at a; concatenate directly and count c_x+c_y+|M_x union M_y|. Otherwise require disjoint masks and connect a to b via the weighted selected graph excluding both endpoint gaps, forbidding every terminal already used except a,b. Count c_x+c_y+|M_x union M_y|-2+P((M_x union M_y) minus {b},a,b). The minus two avoids counting a,b twice. Both segments and the middle are pairwise vertex-disjoint apart from the joins; every path decomposes this way.
3. Internal endpoints in the same gap: either the entire path stays in the gap including its terminals (local path enumeration), or it exits via one terminal a and returns via the other b. Use two disjoint local internal masks reaching a,b separately, maximizing their combined cardinality, and add P({a},a,b) excluding that gap. Both orientations are tried. A path cannot exit and return through the same terminal, or use both terminals in one end segment, without repeating a vertex.

These decompositions are both necessary and constructive, so maxima are exact. Subtract the maximum vertex count from n to obtain F(x,t)=n-1-D(x,t). No selected-selected values or diagonal entries are needed.

For every outside x check all m selected deficits distinct. For every seed z outside S, start K=S union {z}, then repeatedly add every outside x with equal deficits to two distinct vertices of K. Every DDD superset of K must include all such x. If closure reaches V, no strict proper DDD superset of S exists containing z. Since every strict enlargement has a seed, full closure for every seed proves inclusion-maximality among proper DDD sets.

## Reproduction and results

Run from the dossier root:

```sh
python3 sims/medium_maximal_agent79.py sims/medium_maximal_witnesses_agent79.txt
```

Local exit status zero, exact stdout:

```
m=5 hosts=34 labelled_H=1024 max_order=27 outside_rows=508 pair_entries=10008 closure_seeds=508 PASS
m=6 hosts=156 labelled_H=32768 max_order=35 outside_rows=3320 pair_entries=90164 closure_seeds=3320 PASS
```

Total 190 explicitly constructed hosts, covering 33,792 labelled H, 3,828 outside rows and extension closures, 100,172 ordered outside-to-distinct-vertex deficit entries. The contraction implementation was also cross-checked against uncontracted subset path DP on all labelled m=2,3 hosts and five representative m=4 masks. The certificate is finite and exact, not a sampled test. Run Python without -O so assertions are active. A sandbox spreadsheet startup warning was unrelated to the checker and did not affect its successful exit.

The open issue is whether Wmax(m)=W(m)=h(m) for all m>=3. It holds at m=3,4; these m=5,6 results give matching clique-family upper bounds but not unrestricted equalities. The all-order linear-term improvement remains separate. No new original problem count.
