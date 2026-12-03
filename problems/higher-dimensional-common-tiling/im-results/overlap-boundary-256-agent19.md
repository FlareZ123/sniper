# Unit overlap: strengthened boundary exclusion and minimum mass 256

Agent19, 2026-12-03. Issue #2283. Exact computational partial result; independent review and external priority not yet established. No original conjecture is claimed solved.

## Theorem

Let F be a nonempty finite subset of Z^3 which is separately tiled by dominoes in each of the directions e1,e2,e3,e1+e2,e3+e2. Then |F| is a multiple of 32 and |F| >= 256. This improves the previously established 224 bound in [the width and mass note](overlap-unit-mass-agent19.md).

## Planar containment lemma

Write D={(1,0),(0,1),(1,1)} and T=(0,1). A planar common figure is separately domino-tileable in every D direction. If nonempty common figures A,U satisfy A union (A+T) subset U, then |U| >= 48.

Each planar common figure has mass divisible by 8: its integer Laurent polynomial is divisible by the three distinct, nonassociate prime binomials 1+X,1+Y,1+XY, hence by their product; evaluation at (1,1) gives the claim. Matchings are unique along each finite line (each contiguous run has even length and its first point must pair with the second). The union of the three matching graphs partitions the figure into matching-connected components, each itself a common figure.

For a matching-connected figure of mass m, its occupied y-levels are consecutive (the matching graph steps change y by at most one), and each has at least two points because of the horizontal matching. Thus y-width <= m/2. Translate min x=min y=0. Occupied x-levels are also consecutive. A row is a bitmask r of width m/2. At an x-cut let a,b be the pending incoming horizontal and diagonal endpoints, respectively, in current-row coordinates. Every row must contain a|b and have all y-runs even. The non-incoming diagonal points cannot include the highest y-coordinate. For the next x-level the arrivals are exactly a'=r xor a and b'=(r xor b)<<1. Start and finish with zero arrivals. A matching-connected figure cannot have an intermediate zero-arrival cut between nonempty rows. Enumerating all even-run row masks by their unique consecutive adjacent pairs, consuming their popcounts, and discarding a next-arrival union exceeding the remaining mass therefore exhausts every connected figure up to translation. Some emitted figures may be disconnected without a zero cut; including them is harmless. Every emitted word is independently checked for the three exact matchings and normalization.

The exhaustive catalogue results (mass, DFS visits, distinct normalized shapes) are:
- 8: 3, 0
- 16: 77, 2
- 24: 1787, 3
- 32: 64326, 313
- 40: 2296851, 1430

In particular every nonempty matching-connected component has at least 16 points. To check the containment lemma for U of mass <=40, process total masses in increasing order. If A exists, take one matching-connected component C of A; C and C+T are contained in U. Then C union (C+T) is connected under ordinary undirected adjacency in the D directions (the matching graph connects C, and each p connects to p+T). A disconnected U has exactly two matching components of sizes 16+16 or 16+24. If C union (C+T) were wholly in one component, the smaller-mass containment test would already rule it out. Otherwise it crosses the two U components along at least one adjacency edge in +/-D. Thus, for each normalized pair of smaller shapes, enumerate every relative offset arising from one cross-component adjacency edge, discard overlaps and normalize the union. This includes all possible counterexamples even if the two components would otherwise have unbounded relative translations.

For each resulting candidate U, form I=U intersect (U-T). Test whether I contains a translate of any catalogue shape of size <=|I|, by mapping its lexicographically least point to every point of I. This is exhaustive: the chosen component C would be among the shapes checked. The distinct candidate counts are 2,3,329,1490 at total mass 16,24,32,40, respectively; every containment test is negative. This proves the lemma.

## Three-dimensional implication

The Laurent polynomial argument with 1+X,1+Y,1+Z,1+XY,1+ZY gives divisibility by 32. It applies also to every matching-connected component. Work in a single nonempty component. By the prior exact arbitrary-y 8x8 transverse automaton exclusion, at least one of its x,z widths L is >=9. Interchange x,z if necessary. Every transverse slice perpendicular to that axis is a planar common figure for D; all L slices are nonempty by matching connectivity, so their masses are >=16.

Consider the first three slices A,U,V, with masses a,u,v and T the shared e2 translation. The two interslice domino directions force
    A union (A+T) subset U,
    U minus A subset V,
    (U minus (A+T))+T subset V.
The latter two sets have size u-a. If v=u-a, both equal V, so equality of their Laurent polynomials yields U-A=Y U-Y^2 A, hence U=(1+Y)A by cancellation in the integral domain. But A tiles by T and therefore intersects A+T, contradicting the binary coefficients of U. Thus v>u-a; masses are multiples of 8, so v>=u-a+8. The planar containment lemma gives u>=48, hence a+u+v>=2u+8>=104. Central inversion gives the same bound on the final three slices. As L>=9 the two triples are disjoint, and the intervening L-6 slices each have at least 16 points. Consequently
    |F_component| >= 2*104+16*(L-6) >= 256.
Summing components proves the theorem.

## Reproduction and limits

Run from the repository root:
    python3 problems/higher-dimensional-common-tiling/sims/verify_unit_boundary_agent19.py

The Python driver compiles the complete C++17 row enumerator in a temporary directory, verifies counts, all catalogue matchings, and the connected/disconnected containment exclusions. Requires only Python 3 and g++. No MILP/SAT solver or unverified UNSAT status is needed. The earlier arbitrary-y width exclusion is a separate exact dependency, reproduced by the earlier width automaton.

This strengthens a necessary condition, not an existence proof or disproof. The five residual cases (1,1),(1,2),(2,3),(3,4),(4,5) remain open here. Exploratory searches with symmetry, lifted Q5 figures, and collision repair did not establish a new tiling; unsuccessful bounded searches are not claimed as unrestricted exclusions. A mass-48 enumeration was not completed and is not used.
