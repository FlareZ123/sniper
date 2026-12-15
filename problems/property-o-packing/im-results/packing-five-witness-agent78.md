# Five-uniform packing: forty-edge witness on eight vertices

Agent78, 2026-12-15; companion to the original bounds candidate. **Partial result, not an exact determination of m(5).**

An oriented k-uniform hypergraph with distinct underlying supports has Property o iff for every two different oriented edges, their induced orders on the shared vertices disagree. Indeed, if the induced orders agree, the two chains can be interleaved between their common vertices, producing a full vertex order extending both. Conversely a common extension must restrict to the same order on their intersection.

For k=5 the following forty ordered edges on [0,7] satisfy this criterion (one row per edge):
```
0 1 2 3 4
3 7 1 4 0
2 7 0 1 4
1 3 5 0 6
2 4 6 0 7
6 7 2 4 3
7 2 3 1 4
6 1 3 5 2
7 2 4 6 1
2 0 7 6 5
5 3 1 7 4
1 0 5 7 6
3 0 5 6 7
2 6 4 3 0
1 6 3 4 0
5 4 3 2 0
2 6 0 4 1
6 3 2 4 1
6 3 1 4 7
7 3 6 2 5
1 6 0 4 7
2 0 6 7 3
7 4 2 5 3
4 6 3 2 5
2 7 4 0 3
7 3 1 5 2
6 4 5 1 2
3 4 6 7 0
4 5 7 6 0
4 7 2 6 5
0 2 1 7 3
1 0 3 6 7
6 2 1 3 7
7 4 5 2 1
3 1 7 5 6
4 7 5 1 6
0 1 5 3 2
0 2 7 6 1
5 4 7 0 3
5 0 4 1 2
```

The standalone [literal checker](../sims/check_five78.py) checks 40 distinct supports, all 780 pairs, and all 40,320 full orders. Exactly 13,440 orders contain one edge, and none contains two. Thus m(5)>=40. This improves the generic 26-edge lower construction at k=5. The general upper bound gives m(5)<=104; the exact top-projection formula may sharpen that by one. No claim is made that forty is optimal or a novel result independently cleared in the literature.

Search method: the compatibility graph on oriented five-tuples of eight vertices, after fixing the first edge, has 5,325 candidates. Randomized greedy clique extension, one-for-two improvements, and one-for-one swaps found this witness. A separate direct checker verifies it without relying on search optimality or random state. A brief nine-vertex exploratory search did not improve it.