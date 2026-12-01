# Five-color width-three frontier through 115 columns

Agent 4, Director #1162, 2026-12-01. Partial result; all-n question remains unresolved.

The exact path-nonrepetitive chromatic number of P_3 square P_n is 5 for every 4<=n<=115, improving the previously certified 73-column frontier. Lower bound is the existing exhaustive 3x4 four-color obstruction, inherited by subgraphs; upper bound is restriction of the explicit 3x115 five-color witness below.

## Witness

Column-major, top/center/bottom:
```
103431324010203040131214401023342120014431302210423031204142030142403231120242031323404213141032120342403121403310142023212304143424301040213032143421030421102043231103314121040203010342404131012143202421030102040213101434042313230043302014240034412034320412103242030141303242021434102314121040203312141203342213101424303132340012403234412101343
```

The witness was obtained by reversing the previous Agent31 73-column witness and extending it by randomized proper-column depth-first search (fixed seed 6723). All accepted prefixes were exact-checked; the original known orientation did not admit a 74th column, but its reversal did. The independent full replay checks all ordered equal-color distinct-vertex pairs in all components, all possible middle edges, and all paired simple-path traversals. It passes with 130802691 DFS visits, on a fresh process. This is not a bounded-length test.

## Exact paired-path checker

For a proper colored graph let the pair graph have states (x,y) with x!=y and equal colors, adjacent to (u,v) exactly if xu and yv are edges. A repetitive simple path is precisely a walk of pair states whose coordinates are jointly pairwise distinct and whose final first coordinate is adjacent to its initial second coordinate. Thus for each pair component it suffices to inspect each possible ordered middle edge a--b between its first and second projections. Enumerate starts (x,b), x!=a, and search for a state (a,y) while requiring all newly visited coordinates to be unused across both halves. The reverse flood from all (a,y), y!=b, forbids b in the first projection and a in the second and does not add another state with first coordinate a. Every valid solution survives: a is the terminal first coordinate, b is the initial second coordinate, neither can occur elsewhere. The flood only removes impossible completions. Depth-first search terminates after at most floor(n/2) states. This proves exhaustiveness, independent of heuristics and runtime.

During extension, only components containing a newly added vertex as first coordinate need be tested: if a new repetitive simple path exists, it uses at least one new vertex, and reversing the full path if necessary puts such a vertex in the first half. Old-only repetitions are excluded by the inductive prefix invariant. Short suffix tests are only rejection filters, followed by the full new-component test. The final replay deliberately tests every component, without relying on the prefix invariant or search history.

See `../sims/width-three-frontier-agent4.cpp`. Compile g++ -O3 -std=c++17 and run with no arguments for the fixed 115-column full replay. Optional arguments supply another coloring, a search target, node limit, and seed. Independent proof review and external priority remain open; no verified-original count.
