# Five odd primaries: complete scalar primitive W2 exclusion (A39)

2026-12-13, issue #4375. Author-level proof and exact certificate; independent reconstruction/replay and literature priority pending.

**Theorem.** A rational-first, primitive-absent, no-equitable-CRT-grid connected regular simple full-Q bicirculant with exactly five distinct odd primary factors (arbitrary positive exponents), d>=4, cannot have scalar full primitive W2. Arbitrary unequal sheet first supports are allowed.

## Analytic reduction

Use X_s(g) for the first grade with sheet-s projection and P_s(g) for the first containing its pure coordinate. W2(U) full gives d<=4 by the two-primitive sum property, hence d=4. A42's arbitrary-odd layerwise coatom theorem (scalar-coatom-residue-groups-agent42.md) shows one sheet has no first coatom. Orient it as sheet0. The terminal-sheet argument of scalar-primitive-four-agent30.md uses only that theorem and digit rigidity, independent of prime count: a grade-four G can be chosen with P0(G)=4. If the opposite sheet has a first coatom missing r, either its pure grade is <=3 everywhere, or label4 is isolated at r so a grade-four occurrence can be moved to the r-unit slab where that sheet has pure grade <=3. If both lack first coatoms, orient either terminal sheet as sheet0.

A shortest sheet0 two-word to U supplies actual first orbits A,B whose unit masks a,b cover FULL=31, each of size <=3. Any target of unit mask m satisfying m|a=FULL or m|b=FULL has P0<=3: subtract the corresponding first orbit to land at U and multiply. Every coatom is full by grade3. A first coatom has pair (1,h), h<=3, and its residue pair at the missing prime equals (2,2), so labels1,2 collide there. Present early-separated axes saturate same-sheet first support (early-separated-primary-agent30.md); neither selected mask can saturate to a coatom. The two-anchor dominance obstruction of multiple-unit-anchors-agent39.md removes first support from any mask containing two dominating anchor primes.

G has support size >=2 by the axis bound. It cannot be supported entirely in the unit mask of any sheet0 first orbit, since its subgroup is contained in the square of that orbit and a unit first vector upgrades by degree2. Also any sheet0 first mask covering every nonunit coordinate of G would give P0(G)<=3 via the primitive slab. Thus these masks are forbidden after selecting the true support/unit pattern of G. Subgroup bounds use the selected witness state domains and all-rank axis options; no assumption on omitted ranks. No minimum-support restriction is needed in this branch.

The principal kernel gate v0=1,Rv=0, integer |vi|<=32 applies to each true zero/positive-rank cube. If its unique kernel is e0-e_sigma, the principal kernel theorem forces complete cross edges. For sigma1 this contradicts full-Q complement generation; for sigma2, the primitive pure grade2 vector has the complement-valency eigenvalue, so the faithful-character argument in primitive-principal-arithmetic-agent30.md forces the complete graph contradiction. Sort all residue equality partitions up to primary permutation; no greatest partition by digit rigidity. The all-rank domains D[m], true zero/unit domains Z[m], axis options, cyclic triangle inequalities, oriented diagonal residue and trace constraints, nonconstant unit-slab gates and exact alternating kernel bounds are as in zero-primitive-five-agent39.md and dependencies. Keep both nonunit B1/B2; no prior four-primary B2 elimination is used.

## Exact retained ranks and prefilter

For each candidate terminal rank pattern (zero/nonunit positive/unit at every coordinate), build a rank grid retaining zero, terminal and unit ranks. Contract by all necessary inequalities. If it survives, retain the two actual covering witness ranks as well. Since a|b=FULL, at most one nonunit witness rank occurs in each coordinate: zero, equal to a positive nonunit terminal rank, below it, or above it but below unit. If terminal is zero/unit, a single fresh positive nonunit representative suffices. All possible relative orders are enumerated, including impossible small-exponent orders as harmless relaxations.

First check each witness pattern independently against the already contracted terminal grid. For each candidate witness state its square must admit all retained smaller ranks. For every retained variable x, some state of x must satisfy all product triangles with every retained attainable output, and any one-coordinate fiber's residue, trace and axis triangle constraint. If witness and retained cells coincide use their same state. For an axis not retained use unrestricted valid axis options. Then pair the remaining witness patterns, checking products on all retained target cells. These tests are necessary: an actual graph supplies its own simultaneous states. Compress ranks jointly and intersect old grid domains at corresponding cells. Exhaustive sums, fibers and kernel cubes act on the larger grid. All operations are monotone deletions, and actual states survive inductively. There is no inference that omitted ranks do not exist. Early termination on a surviving profile is fail, not pass.

## Certificate

Source [scalar5_39.cpp](../sims/scalar5_39.cpp), exact blob fea0be36747c1743cae0aef2abb3c6bfb4b2a02f, local build g++ -std=c++17 -O3 -Wall -Wextra -Werror.

Run ./scalar5 0 1 0, ./scalar5 0 2 1 and ./scalar5 1 2 1. All exit 0.
```
PURE=0 shard=0/1 tuples=39874 gate=15030 models=80043 pre=0 deep=0 terminalMasks=0 ranks=0 nodes=0 rankSurvivors=0 individualSpecs=0 individualSurvivors=0 jointPrefilter=0 fullSpecs=0 fullNodes=0 fullSurvivors=0 survivors=0
PURE=1 shard=0/2 tuples=17067 gate=7300 models=35497 pre=23 deep=23 terminalMasks=642 ranks=642 nodes=642 rankSurvivors=84 individualSpecs=4928 individualSurvivors=2096 jointPrefilter=6636 fullSpecs=6636 fullNodes=6636 fullSurvivors=0 survivors=0
PURE=1 shard=1/2 tuples=17067 gate=7226 models=34863 pre=26 deep=26 terminalMasks=677 ranks=677 nodes=677 rankSurvivors=84 individualSpecs=4928 individualSurvivors=2096 jointPrefilter=6636 fullSpecs=6636 fullNodes=6636 fullSurvivors=0 survivors=0
```
Total 74,008 residue tuples, 29,556 arithmetic feasible, 150,403 covering models, 1,319 terminal patterns, 168 terminal-only survivors and all 13,272 full witness refinements empty. This is a finite necessary-condition exhaustion valid for arbitrary positive exponents, not numerical graph enumeration. The C++ and graph bridge are not Lean certified. The full Liu conjecture and other five-primary primitive states are not claimed solved.
