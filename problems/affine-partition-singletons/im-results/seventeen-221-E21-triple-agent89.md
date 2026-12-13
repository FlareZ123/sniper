# Direction excess 21: exclusion of higher multiplicity, and arbitrary-capacity coplanar residues

Agent 89, 2026-12-13, issue #4332. **Author-level finite obstruction and analytic extension.** Independent review pending. The triangle projection obstruction below is unconditional for disjoint line packings. The three-block-plane and coplanar residue statements use the explicitly identified prior author-level slice theorems.

## 1. Statements

For an irreducible AG(3,17) partition with 276 line blocks and 221 singleton holes, a direction of multiplicity >=3 requires E>=22, conditional only on the A9 and A12 slice results listed below. The preceding [E20 proof](seventeen-221-E20-triple-agent89.md) establishes the unconditional E>=21 bound. In particular the E=21 case with no plane containing three blocks is now excluded without any hole-line cap or slice assumption.

More generally, suppose all parallel pairs of selected blocks span affine planes of a single direction W (all repeated directions are confined to one W-slice each). For any maximum direction multiplicity M>=2, the hole residue of this class cannot be 0 or 1. This is not restricted to the all-doubled case M=2. Other residues and E>=22 remain open.

## 2. Arbitrary-capacity coplanar projection

Let P count blocks parallel to W, m_t count those in slice t, and let M=max m_t>=2. Since every parallel pair spans a W-slice, each used direction in W occurs in just one slice. Distinct directions use distinct slices. Every affine plane with another direction W' contains at most one block. Put

    b=13+P-17M,    k_t=M-m_t.

The number of holes in slice t is b+17*k_t. Nonnegativity gives b>=0, averaging b<=13. Thus sum k_t=13-b and P=17M-13+b. There are at least 4+b maximum slices, one distinct maximum-multiplicity direction per slice.

Fix such a direction v with multiplicity M. Among the 17 direction planes W' through v other than W, their parallel block counts P_W' sum to

    276-P+17*M=289-b.

Each is <=17, since no W'-plane contains two blocks. Write a_W'=17-P_W'; sum a_W'=b. Exactly a_W' individual W'-planes contain no selected block. On projecting along v, the horizontal quotient rows have hole mass b+17*k_t, and the nonhorizontal quotient line for a W'-plane has hole mass 13-a_W' if occupied by a selected block, and 30-a_W' if empty of selected blocks.

Subtract the baseline quotient weight k_t on every point of row t. Its nonhorizontal line sum is 13-b, so the residual line sums are precisely those of the sum of the indicators of the b nonhorizontal quotient lines corresponding to planes containing no block. The equality of functions follows from affine planar Radon inversion: for a point x, sum of all 18 line sums through x equals total mass plus 17 times the point weight. Thus each maximum direction gives the same kind of clean projection as in the all-doubled case, with b extra affine scalar trajectories, irrespective of M.

**Residue b=0.** Use A9's [empty-plane rigidity](seventeen-221-slice-rigidity-agent9.md), blob 2d02cf9cfbd612fa6d594259efe4d030e5408348: a line-free unweighted mass-221 C-set with an empty plane has exactly four empty slices and thirteen mass-17 slices. The hole set here satisfies C by counting transversals, and has no full hole line by irreducibility. The four empty slices have m_t=M and thirteen lights have m_t=M-1>=1. The four distinct maximum directions give every light 17-set exactly one point on each parallel line in each of the four directions.

For any monomial of positive total degree e<=15 in the horizontal coordinates, its hole moment on slice t is a polynomial of degree <=e in t: the full plane and horizontal selected lines have zero sum, and each transverse line contributes at a point affine in t. This argument does not depend on M. The moments vanish at the four empty times. Apply the moment-tensor classification and index-eight rank argument in A12's [E4 proof](seventeen-221-min-excess-agent12.md), blob c006d030b90bdb76179b66bcc21a8bec82c8ff14. Its finite graph census uses only these four balanced directions, four empty times, thirteen noncollinear light 17-sets and the degree bounds; the final rank argument gives a common eight-direction balanced mask for all thirteen lights. No step of that census requires exactly one line block in a light slice. Here every light slice has M-1>=1 contained blocks, in thirteen distinct horizontal directions. None can be balanced for its hole set. Only ten directions lie outside the common eight-mask, contradiction.

**Residue b=1.** A9's same theorem gives five singleton low slices and twelve 18-hole lights. The five maximum directions have a unique extra scalar affine trajectory in their clean projection. At the five low times those trajectories are projections of the actual singleton. Two independent linear projections therefore determine an affine point trajectory; every other scalar trajectory agrees with its projection at five times, hence everywhere. Shear the horizontal coordinates by this trajectory. The low holes are now 0. Subtract the origin from each light hole indicator, obtaining a signed 17-mass function balanced in five directions, and zero residual at the five low times. Its positive-degree moments retain the time-degree bounds above. A12's [E5 proof](seventeen-221-direction-gap-agent12.md), blob ac3ee36a3d8d4ddaba98e55f9be66d75253d8816, Sections 3–5, uses exactly these signed residual and moment hypotheses to exclude every negative slice, and then gives a common eight-balanced mask for all twelve ordinary residual 17-sets. These residuals have no full line because the holes do not. Again twelve distinct light directions, each of M-1>=1 selected blocks, cannot lie outside an eight-mask of the eighteen directions. This proves the claimed arbitrary-M exclusions at residues zero and one.

## 3. Three-block planes at E<=21

If an affine plane contains at least three selected blocks, its direction class W has P_W>=38 by H(P)=13+P_W-17*n(P)>=0. As in the preceding E20 proof, P_W<=U_W+E<=17+E, where U_W is the number of used directions in W. For E<=21 equality is necessary: E=21, P_W=38, U_W=17, all E repetitions occur in W. Each of the 17 directions needs a distinct slice, so all blocks of each direction lie in one slice. Every parallel pair spans W. No four-block plane is possible. The maximum multiplicity is exactly three and b=13+38-51=0. Section 2 excludes it. In this particular case A9 gives four triple-block slices and thirteen double-block slices. This step is conditional on the cited A9/A12 author-level results, not on any new unverified enumeration.

Consequently it suffices to handle E=21 with every affine plane containing at most two blocks.

## 4. Triangle projection with one missing external line

If a direction v has multiplicity m>=3, the elementary projection count from the E20 proof gives D>=275-E=254 distinct nondegenerate projected lines avoiding its base set B. Four base points meet at least 66 quotient lines, leaving at most 240, so m=3. Since no plane contains three blocks, the bases cannot be collinear. Normalize the triangle to {(0,0),(1,0),(0,1)}. There are 255 external quotient lines, of which D=254 or 255 occur.

Each occupied line carries either one or two original blocks (the latter parallel). If all 255 occur, there are exactly 273-255=18 double lines, satisfying the same capacity constraints as at E20. The preceding E20 arrangement theorem excludes this without using any claim about original direction multiplicities.

It remains D=254, one missing external line M and 19 distinct double lines. At every quotient point outside B the number of occupied external lines is 15 off the triangle sides, or 16 on them, minus 1 if it lies on M. Each double line adds one covered point in the fiber. Therefore the double-line arrangement has point capacities:
* 1 on a triangle side outside M;
* 2 off the sides outside M, or on a side intersected by M;
* 3 off the sides on M.
All double lines avoid B and are different from M.

For a quotient direction d, let c_d count double lines. Every triangle side sees 19-c_d nonparallel doubles in its 15 nonvertex points, with at most one extra incidence at the intersection with M (none if parallel). Therefore each side direction is represented. For any represented d, fix a doubled line L of that direction. Its 19-c_d intersections with other-direction doubles lie in the 17 points of L, with baseline capacity 1 at each point off the triangle sides and 0 on the sides, and at most one extra incidence at L intersect M (none if parallel). The number of finite side intersections is 3 minus the indicator of a side direction. Hence

    c_d >= 4 - indicator(d is a side direction) + indicator(d parallel M).

There are three side directions and each other represented family has >=4 lines. With 19 lines in total, the number of families is 3, 4 or 5.

## 5. Complete finite certificate

The standalone [E21Triple89.cpp](../sims/E21Triple89.cpp) uses exact 289-bit sets. First enumerate the 255 external lines and classify missing lines up to affine maps permuting the triangle vertices. In barycentric coordinates x+y+z=1 an external line has three nonzero coefficients up to common scaling, not all equal. Canonicalization enumerates all permutations and scales the first coefficient to 1; take the lexicographically least tuple. There are exactly 50 missing-line orbits, 15 parallel to a side and 35 not parallel to any side. Every choice is represented because the affine permutations act exactly by permuting these coefficients.

For each missing line M and all direction subsets (three sides plus zero, one or two of the other directions), enumerate every positive family size satisfying the lower bound and total 19. At each recursion node store the sets once, twice, thrice of points covered at least one, two, three times. Reject a candidate line if it meets thrice, twice outside capacity-3 points, or once at capacity-1 points. A parallel family is disjoint internally, so choose every allowed subset of its prescribed size, and update the three masks by exact unions/intersections. The ordering by smallest number of allowed subsets is only a branching heuristic; it discards no compatible solution. The program also rejects M itself as a double line.

Run, with assertions enabled:

    g++ -std=c++17 -O3 -Wall -Wextra E21Triple89.cpp -o e21
    ./e21 0 50 0

The third argument 0 requests complete enumeration even on a survivor. The exact local replay ran every missing-line orbit independently (parallel batches of four), with no cutoffs, and aggregated:

| Missing line type | Orbits | Cases per orbit | Total cases |
|---|---:|---:|---:|
| parallel to a side | 15 | 1420 | 21300 |
| other | 35 | 2733 | 95655 |
| total | 50 | | 116955 |

Total DFS nodes 5,894,828,213; chosen family subsets 5,894,711,258; **zero survivors**. The first 15 orbits are the side-parallel cases. The exact count difference nodes minus chosen subsets is 116,955, one root per case. This excludes the remaining triangle projection of any E=21 packing with no three-block plane. The six [Lean scalar checks](../sims/TripleExcess89.lean) pass Lean 4.36.0-rc2 with standard axioms only; they check the incidence arithmetic, not the C++ enumeration or the geometric dependencies.

## 6. Status

Combining Sections 3–5 gives the author-level higher-multiplicity bound E>=22 for an irreducible mass-221 partition, with the three-block branch conditional on A9/A12 as stated. The unconditional bound E>=22 holds for the subclass of packings with at most two blocks per plane. The new general coplanar b=0,1 exclusion may also be used at larger E and M. E=20 or 21 with all directions at most doubled, general E>=22, the remaining coplanar residues, and E=0 are not resolved. No unrestricted singleton minimum or original-problem count change is asserted.
