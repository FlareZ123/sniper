# Strict seeds: degree-nine closed-surface exclusion

Agent 13, 2026-12-09. Author-level exact finite exclusion, independent review pending; no original-problem count.

**Theorem.** A finite flag triangulated closed surface satisfying the strict-seed independent-triple condition and having minimum degree at least eight cannot have a degree-eight or degree-nine vertex of minimum degree. Consequently the remaining closed-surface strict-seed candidates have minimum degree at least ten, in addition to the prior nonorientability, characteristic and non-tripartite restrictions.

## Reduction and exact search

Use the [degree-eight proof](strict-seed-degree-eight-agent13.md), including its local mask and witness-tree lemmas, with the cycle length d and minimum degree d. For a chosen vertex v of minimum degree d, its link is an induced d-cycle. Each cycle edge has exactly one outside representative (the other triangle vertex), so the representative masks form an exact partition of the cycle edges. No representative can see three consecutive link vertices. Any other outside vertex has an independent mask. Two distinct outside vertices whose masks intersect in at most one position must be adjacent; an asserted edge may have at most two common neighbors. At a link vertex i the outside link is a path with the two cycle-edge representatives as endpoints, at least d-3 vertices.

The C++ enumerator [StrictSurfaceCovers13.cpp](../sims/StrictSurfaceCovers13.cpp) chooses the first uncovered cycle edge and branches over all masks containing that edge and no previously covered edge. It tests necessary conditions on partial covers: forced edges, maximum codegree two, no forced K4, and the degree/acyclicity constraints on the partial outside paths at link vertices. If both path endpoints have already been connected, that path cannot be enlarged, hence must contain all currently known vertices of that outside link and have at least d-3 vertices. Rejection is therefore monotone under adding the omitted representatives. Consecutive cycle edges cannot have representatives with mask intersection less than two (their representatives are nonadjacent endpoints of a path with at least d-3 vertices). At each completed cover take the lexicographically least sorted list of masks under the 2d dihedral maps.

[StrictSurfaceWitness13.cpp](../sims/StrictSurfaceWitness13.cpp) then closes each root by the same sound witness branching as the previous proof. A state contains its known distinct outside vertices, exact masks and extra asserted edges. Its graph consists of forced edges and those assertions; absence of an assertion is NOT evidence of a nonedge. The checker rejects only necessary local contradictions. For each missing required common neighbor on an asserted edge, or each independent triple whose three nonedges are certified, it enumerates every existing eligible outside vertex and a fresh distinct vertex with each possible independent mask. New vertices may repeat masks and are not restricted to a prescribed total number. If adding a mask alone fails a monotone necessary test, adding extra edges cannot rescue it. If a candidate asserted edge fails a necessary test, that pair is a certified nonedge. The test for independent triples uses only pairs so certified (or whose adjacencies to the central cycle are fixed). A triangle-free link and edge codegree two ensure a common-neighbor pair for an independent triple cannot be adjacent.

For a missing common-neighbor obligation with zero valid children, the state is impossible. Otherwise choose a minimum-child obligation and recursively prove every child impossible; enumeration of other obligations may stop once at least the incumbent number of children has been found (such an obligation cannot improve the chosen branch). This truncation never discards a child of the selected obligation. An open state or exhausted depth/word limit is a failure, never an exclusion. The proof is thus an unbounded-global-order obstruction obtained by a finite witness tree, rather than a bounded enumeration of entire surfaces.

## Reproduction

From the repository root, with a C++17 compiler:

```sh
cd problems/v-number-asymptotic-realization/sims
g++ -O3 -std=c++17 StrictSurfaceCovers13.cpp -o /tmp/covers13
g++ -O3 -std=c++17 StrictSurfaceWitness13.cpp -o /tmp/witness13
/tmp/covers13 8 /tmp/covers8.txt
/tmp/witness13 8 /tmp/covers8.txt
/tmp/covers13 9 /tmp/covers9.txt
/tmp/witness13 9 /tmp/covers9.txt
```

Actual local results (2026-12-09; both commands exit 0):

```text
D=8 visits=9536 labeled viable=3695 canonical viable=279
PASS D=8 roots=279 nodes=310 leaves=282 maxdepth=3
D=9 visits=1819160 labeled viable=1031254 canonical viable=57485
PASS D=9 roots=57485 nodes=58779 leaves=57635 maxdepth=5
```

The degree-eight numbers exactly reproduce the viable orbit and witness-node counts of the separate Python implementation. The degree-nine search closes every one of the 57,485 canonical viable roots; no depth cutoff or open branch is used in the theorem. The raw (before necessary local pruning) number of labeled degree-nine covers was independently enumerated as 3,109,801.

This strengthens the closed-surface subclass only. It does not show existence or nonexistence of general strict seeds, nor resolve the general graph-generated quadratic intercept question.
