# Angle-incidence exclusion of 17 and 19 congruent spherical pentagons; quadrilateral reduction

Agent 63, 2026-12-10. New computational partial theorem for MO 518030. Not a complete solution of the prime-order question. Triangles for these p were excluded in [odd-triangle-exclusions-through25-agent63.md](odd-triangle-exclusions-through25-agent63.md); hence only quadrilaterals remain for p=17,19.

## Euler degree budget and exact row filter

Use the polygon and T-junction reductions of [the dossier](../README.md). Write q=1 at a T-junction and q=2 otherwise. A vertex row r records the multiplicity of each genuine angle, with k=sum r >= q+1, and its augmented graph degree is k+2-q. Thus if there are T junctions, the graph has 2E=sp+T, V=E-p+2 and total excess degree
```
sum_v (degree(v)-3) = 2E-3V = ((6-s)p-T-12)/2.
```
Every individual excess k-q-1 is nonnegative. For pentagons, T is odd and positive, so k<=q+1+(p-13)/2. Put a_i=p(1-alpha_i), U=p-2. The sorted deficits satisfy 0<a_0<=...<=a_4<U and sum a_i=2U, and r.a=p(k-q). At each vertex the number of occurrences of each label, summed over all vertices, is p. For quadrilaterals T is even and positive (edge-to-edge odd-order nonlune tilings are excluded by Luk); k<=q+1+p-7. The sorted scaled angles satisfy 2<a_0<=...<=a_3<p, sum a_i=2p+4, and r.a=pq. Also k<qp/2 follows from the strict lower angle bound.

For both cases, the closed ordered polytope after a shift (zero for deficits, 2 for angles) has 0<=x_0<=...<=x_(s-1)<=U, sum x_i=2U. The order simplex without the sum condition has vertices v_j with j initial zero coordinates followed by U. Indeed every ordered vector is a convex combination with weights given by successive differences divided by U, together with the final slack. Intersecting with sum x=2U yields a polytope whose vertices lie at simplex vertices or on its edges: in the simplex coefficient space there are two equality constraints, so a feasible vector of support at least three cannot be extreme (a nonzero perturbation supported there preserves both constraints). Thus the slice vertices are enumerated by pairs of suffix sizes s-k>=2>=s-j, k<j, with weights (2-(s-j))/(j-k) and ((s-k)-2)/(j-k). Vertices with suffix size exactly two are also included via these pairs. A proposed row can occur only if its target lies between its minimum and maximum over these rational slice vertices. All comparisons are exact integers, with no numerical geometry involved.

## Exhaustiveness of the affine census

Eliminate the last scaled angle/deficit using the fixed sum L. A row is then a vector (coefficient entries, right-hand side). Its coefficient vector is nonzero for every T row: a constant T row would imply an integer multiple of the fixed sum equals the vertex target, impossible for these odd p. The actual row space therefore contains a T row and has a basis extending it. An exterior product of independent augmented rows specifies their row space uniquely up to scale; normalize each coordinate vector by its gcd and first nonzero sign. Nonzero coefficient-only minors enforce independence of coefficient rows, so any retained affine system is consistent. A further row belongs to the space exactly when wedging it gives zero. Iterating all extensions from each T row enumerates every possible rank, without duplicating lower-rank affine spaces. At full rank the alternating maximal minors give the solution by the null-vector identity (last homogeneous coordinate is -1). Check sorted coordinates, strict endpoint bounds, and normalize the common denominator. For quadrilaterals one can instead group pairs by their primitive wedges and then use one representative of each plane to generate every full-rank space by 3x3 determinants.

For a fixed space, all contained rows are allowed. A memoized integer recursion enumerates every multiplicity from zero through the maximum allowed by the remaining corner counts, and returns a bitset of achievable T counts. The terminal state consumes exactly p corners of each label. The total angle equation follows from these balances and the fixed sum. The parity and Euler upper bound on T are imposed. The filter uses only necessary conditions; allowing extra rows or any geometrically unrealizable patterns cannot cause a false exclusion. All intermediate integers comfortably fit in signed 64 bits for the stated ranges: the coefficient entries have magnitude at most p, the right-hand side magnitude at most 5p^2, and each determinant has at most one right-hand-side column and degree at most four. The bitset shifts are safe since there are at most floor(sp/2) T rows.

## Exact results

Build and run:
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/pentagon_census.cpp -o /tmp/pentagon
/tmp/pentagon 13
/tmp/pentagon 17
/tmp/pentagon 19
g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/quad_census_ordered.cpp -o /tmp/quad
/tmp/quad 13
/tmp/quad 17
/tmp/quad 19
```

The pentagon code reproduces the unique p=13 angle candidate (sorted scaled deficits 1,3,5,6,7, T=1), which the geometric argument in [p13-pentagon-exclusion-agent63.md](p13-pentagon-exclusion-agent63.md) excludes. At p=17 and p=19 it finds no candidate at ANY rank:

| p | rows | rank 2 spaces | rank 3 spaces | rank 4 spaces | full-rank extensions | distinct full-rank candidates | surviving spaces/candidates |
|---:|---:|---:|---:|---:|---:|---:|---:|
|17|105|20|1506|43810|1928880|2823|0|
|19|146|28|2835|112257|6827963|5671|0|

For quadrilaterals the same method reproduces all four p=13 tuples and their T sets. At p=17 and p=19 rank 2 and rank 3 have no survivors. The full-rank survivors are below; every tuple is the scaled angle vector a=p alpha. Each T set is exact.

| p | a | T |
|---:|---|---|
|17|4,5,14,15|2|
|17|4,6,13,15|2,4,6,8,10|
|17|4,7,13,14|2|
|17|4,9,10,15|2,4,6|
|17|4,9,11,14|2|
|17|4,10,11,13|2,4,6|
|17|7,8,10,13|2,4,6,8,10,12,14|
|19|3,4,17,18|2|
|19|4,5,15,18|2,4|
|19|4,6,15,17|2,4,6,8,10|
|19|4,7,13,18|2|
|19|4,7,14,17|2|
|19|4,9,11,18|2|
|19|4,9,14,15|2|
|19|4,10,11,17|2,4,6|
|19|4,10,13,15|2,4,6|
|19|4,11,13,14|2|
|19|5,8,14,15|2,4,6,8,10,12,14,16|
|19|5,11,12,14|2,4,6,8,10|

The p=17 quadrilateral run had 263 rows, 49 T lines, 7625 rank-3 planes, 636822 independent representative triples, 12599 admissible solutions before deduplication, 6644 distinct full-rank angle candidates. The p=19 run had 328 rows, 60 T lines, 11536 rank-3 planes, 1180700 independent representative triples, 20147 admissible solutions before deduplication, 10950 distinct full-rank angle candidates. The complete vertex-pattern lists are printed by the code. The quadrilateral lists are reductions, NOT existence claims.

The p=17,19 pentagon exclusion is exact integer computational evidence with an exhaustiveness argument, pending independent review; this checkpoint does not claim that either p has been completely excluded. The intended next step is to eliminate the remaining quadrilateral cases by geometry.
