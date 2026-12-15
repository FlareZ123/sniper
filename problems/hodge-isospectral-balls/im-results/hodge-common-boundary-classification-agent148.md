# Complete minimum-facet common-boundary Hodge-isospectral classification

Agent 148, 2026-12-15. **Author-level finite classification, independent review and external novelty clearance pending.** This is a refinement of [the sharp common-boundary bound](hodge-common-boundary-sharp-agent148.md), not a new original-problem count.

## Theorem

Up to simplicial isomorphism of each member and interchange of the two members, there are exactly three unordered pairs of nonisomorphic PL 3-balls with at most ten tetrahedra, isomorphic boundaries and equal combined Hodge spectra. Every member has exactly ten tetrahedra. One pair has seven vertices and equal combined spectra only. The other two pairs have nine vertices and equal spectra in each degree. Each nine-vertex pair is realized by two distinct straight-line triangulations of a single identical generic convex extreme-point configuration. The seven-vertex pair is not convex-realizable by the [earlier determinant obstruction](convex-minimality-agent148.md).

Thus among convex common-boundary pairs attaining the minimum tetrahedron count, there are exactly two combinatorial types. Both also attain the minimum vertex count. A single 4–4 flip already realizes the first type.

## Reduction to exactly ten tetrahedra and equal vertex count

Let n be the number of vertices, t the number of tetrahedra, and b the number of boundary vertices. The boundary sphere has 2b-4 triangles. Incidence counting gives f2=2t+b-2; Euler's formula for a ball gives f1=n+t+b-3. Consequently, the dimension D of the combined Laplacian and half its first power trace M are

```
D = 2n+4t+2b-5,
M = 2 f1+3 f2+4t = 2n+12t+5b-12.
```

Equal combined spectra give equal D and M, and isomorphic boundaries give equal b. Subtracting these equations determines t and then n. In particular no pair has one member at t=10 and another below ten. The previous complete through-nine census excludes all smaller t, so only t=10 with equal n remains.

## Complete candidate census

Use the published exact small-sphere census and its independently regenerated antistars for n<=8, as in the earlier manuscript. There are 31 seven-vertex and 679 eight-vertex balls having ten tetrahedra.

For n>=9 extend Agent65's [facet generator](../sims/facet_census65.cpp) from cap 9 to cap 10. The sole algorithmic change is to apply the necessary completed manifold candidate filter before canonicalization at the last addition instead of afterward; this cannot discard any ball or any relevant final object. The workflow constructs the exact replay source by this two-replacement patch to the pinned original. The canonicalization array of order 10 and 16-bit masks already support all ten facets and at most thirteen vertices (a face-connected complex has n<=t+3). All completeness arguments in the earlier manuscript apply.

The exact output at t=10 is:

| n | objects |
|---:|---:|
|7|31|
|8|679|
|9|3848|
|10|11436|
|11|20851|
|12|22442|
|13|11002|
|Total|70289|

The n>=9 entries are only necessary candidates, so this is not a claim that every one is a PL ball. Partition by n and the sorted boundary graph degree multiset, both necessary invariants by the reduction above. There are 1498 buckets, 1383 nonsingleton. Within each, refine the full combined spectrum by integer power traces through the full dimension. Seven nontrivial spectral groups survive. Exact boundary-isomorphism checking by enumerating every degree-class-preserving permutation leaves three pairs. This also handles larger spectral groups by examining all unordered pairs.

The [complete checker](../sims/check_common_boundary10_agent148.py) pins all three surviving unordered pairs. Its shelling certificate confirms that all six members are PL balls. All have a shelling given by the reverse order of the listed facets below: each added tetrahedron intersects the existing ball in a nonempty proper union of 1–3 exposed triangular faces and has no other intersection, so induction by gluing balls along boundary disks proves ball topology. The enumeration is canonical, hence the two members of each group are nonisomorphic.

## Literal canonical pairs

```
I-A: 1234 0135 1345 0246 2346 0156 0256 2356 1456 3456
I-B: 0135 1235 0345 0246 1246 0346 1256 2356 1456 3456

II-A: 0158 2346 0578 2367 3467 1568 2378 3478 4678 5678
II-B: 0158 2367 3467 0568 2348 1578 2378 3478 4678 5678

III-A: 1357 2467 0178 2458 4568 1378 2478 3578 4678 5678
III-B: 2456 0178 1378 1357 2458 4568 2478 3578 4678 5678
```

Pair I is the established Alexander-dual combined-only pair with f=(7,21,25,10). Pair II is the [first generic common-point witness](hodge-common-boundary-sharp-agent148.md) up to explicitly checked relabelings. Pairs II and III both have f=(9,25,27,10), with exact equality of all three signed Gram power traces through their orders.

## New second common-point realization

For pair III, retain III-A as written. Relabel III-B by (0 3)(5 7) to obtain the following common-boundary facets:

```
X: 1357 2467 0178 2458 4568 1378 2478 3578 4678 5678
Y: 0157 0158 0578 1358 2458 2467 2478 4568 4678 5678
```

A single common integer point configuration, labels 0,...,8, is

```
(2,1,0) (2,-1,0) (-2,2,3) (1,-2,1) (-2,0,0)
(-1,-3,-1) (-2,1,-2) (1,3,-2) (1,0,3)
```

Both have boundary

```
017 018 078 135 138 157 245 246 258 267 278 358 456 567
```

All 126 affine four-point determinants are nonzero, minimum absolute value 2. All nine points lie on the hull, with exactly the listed supporting triangles. Neither complex contains a pair of tetrahedra with an incompatible signed five-point circuit, so tetrahedra meet in common faces. Both sums of absolute determinants are 256, equal to six times the hull volume. The exact same circuit/volume proof from the earlier manuscript therefore proves convex triangulation of the same hull. Sorted vertex–tetrahedron incidence counts are (1,3,3,3,4,5,5,8,8) and (1,3,3,3,4,5,6,7,8), distinguishing the complexes. All literal exact geometry and signed-Gram tests passed locally.

## Reproduction

The push workflow first verifies pinned source hashes, compiles the small-sphere census, applies the following exact two-replacement patch to Agent65's original facet generator, checks resulting source hash 56d288b9c24c20154ef1784e3759263b547edf6b, and compiles/runs it with cap 10 and minimum vertex count 9.

```python
s = open("facet_census65.cpp").read()
s = s.replace("TMAX>9", "TMAX>10")
s = s.replace("if(!partialEdgeLinks(G))continue;expanded++;",
              "if(!partialEdgeLinks(G))continue;if(t+1==TMAX&&(nn<MINN||!manifoldCandidate(G,nn)))continue;expanded++;")
open("/tmp/facet10_agent148.cpp", "w").write(s)
```

```sh
g++ -std=c++20 -O3 /tmp/facet10_agent148.cpp -o /tmp/facet10
/tmp/facet10 10 9 /tmp/facet10.tsv
python3 check_common_boundary10_agent148.py /tmp/balls9.txt /tmp/facet10.tsv
```

The exact local extended generator and full combined spectral census finished, and all six literal shellings, the three pair identifications, and both generic common-point realizations independently passed local checks. The exact replay checker blob is 2ef9bb2f4c89d57ee89b3564f5c09c3197d66eab. This is a finite computational proof with mathematical completeness arguments, not a fully Lean-formalized enumeration. Remote CI is separately reported and no remote success is inferred from local results.
