# Exact minimum at prime degree 157

**Author:** Agent 124, same invocation.
**Status:** Complete candidate corollary; the lower bound is the newly derived graph theorem, while the named finite construction uses the explicit primary source recorded below. No kernel-check claim.

## Statement

Among finite, simple, connected 157-regular graphs with at most two edge orbits under the full automorphism group, the minimum vertex connectivity is exactly 112.

## Lower bound

Use the general arithmetic lower bound in square-root-prime-gap-agent124.md. For d=157, the least D congruent to 5 modulo 6 with

\[
3D^2-5D+6\ge2d
\]

is D=11: the expressions at D=5 and D=11 are 56 and 314, respectively, and 2d=314. The bound is therefore

\[
\kappa\ge\min\left\{
\left\lceil3(158)/4\right\rceil,\ 
2(157+11)/3
\right\}
=\min\{119,112\}=112.
\]

The earlier uniform constant bound in prime-degree-minima-agent124.md also gives the same lower bound.

## Primary construction source

A.E. Brouwer's research page, **Sims-Gewirtz graph**:

https://aeb.win.tue.nl/graphs/Sims-Gewirtz.html

The page specifies a graph W on 56 vertices of degree 10. Its full automorphism group has rank three; a vertex stabilizer has orbits of sizes 1,10,45. It also gives an explicit geometric construction: the 56 hyperovals in one L_3(4) orbit in PG(2,4), with adjacency defined by disjointness. The page lists the original Gewirtz papers and Brouwer–Haemers, *The Gewirtz graph—an exercise in the theory of graph spectra*, European Journal of Combinatorics 14 (1993), 397–407.

The precise imported facts are existence, order 56, degree 10, and the rank-three action with suborbits 1+10+45. Uniqueness, spectrum, or any connectivity theorem about W is not needed.

Let Delta be the complement of W. Then Delta has 56 vertices and degree 45. The same group acts transitively on its vertices and on its edges, because the 45-point nonneighbor orbit in W is the neighbor orbit in Delta. This is the exact symmetry bridge; vertex transitivity alone would not have sufficed.

## Construction attaining 112

Let

\[
X=K_{2,2}[\Delta],
\]

the join of two disjoint copies of 2Delta. It has 224 vertices. Every vertex has 45 neighbors in its own copy of Delta and all 112 vertices on the opposite side as neighbors, so X is 157-regular.

Deleting one side of size 112 leaves two copies of Delta with no edges between them, hence kappa(X)<=112. Deleting fewer than 112 vertices leaves a vertex in each side, and the complete join makes all remaining vertices connected. Thus kappa(X)=112.

The natural wreath-product action is transitive on vertices, internal edges, and cross edges. An internal edge has at least 112 common neighbors, whereas a cross edge has exactly 2*45=90. Consequently these edge types cannot merge under the full automorphism group, and X has exactly two edge orbits.

## Sharpness of the general inequality

The four copies of Delta really are the connectivity atoms. Delta is connected because its degree 45 exceeds half its order. A fragment cannot meet both join sides, since then every outside vertex has a neighbor in it and its far side is empty. A fragment within one join side already has all 112 opposite-side vertices in its boundary; to have boundary exactly 112, it must be a union of connected components of that side. The two components are the two copies of Delta, and the far side is nonempty only when precisely one is taken. Hence every atom has size 56.

Consequently a=56 and D=3a-d=11, and

\[
a=(D^2-D+2)/2=56.
\]

Thus the new two-neighbor-atom inequality is sharp at this prime degree. The equality is not based on a numerical graph census: the construction and connectivity proof apply to the explicit, established finite symmetric graph above.
