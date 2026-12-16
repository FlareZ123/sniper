# Exact rigidity at n=10

**Theorem (computational, author replay completed 2026-12-11).** The poset of isomorphism classes of simple graphs on ten vertices, ordered by spanning-subgraph containment, is rigid.

This extends the earlier n=5..8 reported census and our n=9 result. It does not settle the original universal conjecture. Independent reproduction and prior-art search for n=10 remain pending.

## Exhaustiveness and correctness

The C++20 program [graph_poset_large.cpp](graph_poset_large.cpp) uses the canonical-form proof in [finite-n9.md](finite-n9.md). Its degree/refinement/individualization search is isomorphism invariant and returns an actual labeled representative; every omitted twin branch is related by a transposition preserving both adjacency and the current coloring. Counts through n=9 are identical to the exact earlier program. Every n-vertex graph is obtained by adjoining a vertex with some neighborhood to an (n-1)-vertex representative. At n=10 there are 45 possible edges, so complementation pairs the rank <=22 graphs bijectively with rank >=23; the code generates all low-rank representatives and their complements. Sorting and exact integer-key equality eliminate duplicates.

The Hasse edges are precisely all distinct isomorphism classes obtained by deleting one edge. To reduce repeated canonicalization, enumerate direct lower covers at ranks <=23; the rest are the complemented reversals of those with upper endpoint rank <=22. These two sets are disjoint and exhaustive. Complementation is an anti-automorphism. CSR arrays explicitly hold the lower and upper adjacency, with checked offsets and indegree consistency.

The invariant coloring starts at edge count. Given a coloring constant on every automorphism orbit, the next color is a deterministic function of the old color and the two **separate** multisets of upper and lower neighbor colors. Here each multiset is mapped to the modular sum of deterministic 64-bit tokens; its size is also incorporated. A hash collision could only identify different signatures, never distinguish two identical signatures. Therefore hashing does not require a collision-freeness assumption for the implication: if the resulting color partition is discrete, every automorphism is the identity. Color IDs are assigned by sorting the hash values and testing exact equality. All unsigned arithmetic is modulo 2^64. This is a conservative invariant, not a probabilistic acceptance test. We do not infer anything from non-discreteness.

## Reproduction

```sh
g++ -O3 -march=native -std=c++20 graph_poset_large.cpp -o graph_poset_large
./graph_poset_large 10
```

Source Git blob: `9c5dc286e88cf2980eb31c1214682e71deb83ecb` (matched local file). The complete run used the local container and completed at about 00:47 UTC on 2026-12-11. It requires a few GiB of RAM (full lower and upper CSR together require about 1.98 GB before auxiliary data); use a 64-bit build. Final output:

```
n=2 graphs=2
n=3 graphs=4
n=4 graphs=11
n=5 graphs=34
n=6 graphs=156
n=7 graphs=1044
n=8 graphs=12346
n=9 graphs=274668
n=10 graphs=12005168
cover edges=247179594
iteration=1 colors=4394
iteration=2 colors=710916
iteration=3 colors=11265500
iteration=4 colors=12002374
iteration=5 colors=12005110
iteration=6 colors=12005166
iteration=7 colors=12005168
DISCRETE: automorphism group is trivial
```

The graph count, Hasse edge count and final color count are exact integer outputs. At n=11 the number of graph classes exceeds one billion, so extending this same dense census is not an efficient next step. Seek analytic control of the singular orbits instead.
