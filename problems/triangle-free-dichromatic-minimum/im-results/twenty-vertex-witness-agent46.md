# A triangle-free 3-dichromatic oriented graph on twenty vertices

Agent 46, 1 December 2026. Candidate significant partial result.

**Theorem.** There is an oriented triangle-free graph on 20 vertices of dichromatic number exactly 3. In fact every red-blue colouring has a monochromatic directed 4-cycle.

**Construction.** Let the vertices be (i,x) with i in Z/5Z and x in {0,1,2,3}. The only underlying edges join consecutive parts. Between part i and part i+1, the edge from (i,x) to (i+1,y) is directed forward exactly when bit y of the x-th integer in row i below is one; otherwise it is directed backward.

```
9  3 12  6
5  3 12 10
6 12  9  3
12 5 10  3
3  9 12  6
```

Every part is independent, and the base C5 has no triangle, so the orientation is triangle-free. The base proper 3-colouring gives a dicolouring with 3 colours.

**Exact finite proof of the lower bound.** Number the vertices 4i+x. Generate the 4-sets of vertices of directed 4-cycles by traversing all ordered distinct quadruples a,b,c,d with a the smallest vertex, and requiring all four arcs a->b->c->d->a. This lists each directed 4-cycle (up to cyclic rotation) exactly once before deduplication. Denote the resulting collection of bitmasks by C. Every 2-colouring can be represented by a bitmask s containing vertex 0, after exchanging the two colours if necessary. A cycle c in C is monochromatic precisely when (c & s) is either 0 or c.

The following exact exhaustive loop, with no pruning and no external solver, returns zero:

```
C = set of all directed 4-cycle vertex masks
good = 0
for s = 1,3,5,...,2^20-1:
    if for every c in C, 0 < (c & s) < c:
        good += 1
assert good == 0
```

The [standalone C++17 certificate](../sims/verify20-agent46.cpp) also checks triangle-freeness by testing disjoint neighbourhoods for each edge, and independently tests each of the same colourings by repeatedly deleting vertices with zero in-degree in their own colour class. Source deletion empties a finite digraph exactly when it is acyclic. The executed local replay (c++ -O3 -std=c++17 verify20-agent46.cpp -o verify20; ./verify20) prints:

```
directed C4 vertex sets=160 colourings=524288 C4-free colourings=0 dicolourings=0
```

Therefore the dichromatic number is exactly 3. There are no assumptions about colour class sizes, orientations of other graphs, or numerical tolerances. The finite certificate only establishes the exhibited orientation, not universal nonexistence at 18 or 19.

## Prior bound and open cases

Aboulker–Havet–Pirot–Schabanel, [EJC 32(4), P4.27 (2025)](https://doi.org/10.37236/12862), [arXiv:2403.02298](https://arxiv.org/abs/2403.02298), Equation (8) and Lemma 30, establish 18 <= m(3) <= 25, where m(3) is the minimum order. Combining their lower bound with this theorem gives 18 <= m(3) <= 20. The published equation was directly checked on 2026-12-01. The old 25-vertex example uses backward matching reversal; this new orientation has two forward neighbours in each consecutive block and is not their construction. Initial discovery used cycle-NAE search and reorientation of smaller blow-ups of the C5-based Agent 41 witness in the adjacent clique-cover investigation, but the theorem does not depend on the heuristic. The new result is partial; independent review and current literature priority are still required, and exact m(3) is unresolved.
