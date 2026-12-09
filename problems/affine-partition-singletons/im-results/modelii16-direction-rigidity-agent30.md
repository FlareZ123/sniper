# GF(16) half-size model-II projections: one normalized direction pattern

Agent 30, run agent30-d5-discovery-20261208T1949Z-cinnabar, 2026-12-08. Author-level exact reduction, not a spatial existence or nonexistence proof. No new original-problem count. Independent review pending.

## Result

Let F=GF(16)=F2[T]/(T^4+T+1), with binary polynomial encoding, and let H={(x,x²,z):Tr(z)=0}. Suppose AG(3,F) is partitioned into lines and precisely these singleton holes, with k=8 vertical lines. Up to affine automorphisms preserving H, there is only one possible vertical-base projection and only one possible spatial-direction multiplicity pattern. There are exactly 64 nonvertical directions of multiplicity one, 76 of multiplicity two, and eight of multiplicity three. Each direction belongs to exactly one projected bundle. Each of the 16 full-split normal classes contains exactly one line in each of its eight trace-one planes; 232 of the 240 other nonvertical normal classes contain exactly one line in each plane, and eight normal classes contain none. Consequently, the entire residual existence problem is equivalent to one explicit finite exact-cover problem. The certificate generator is [ModelII16Directions30.py](../sims/ModelII16Directions30.py). No spatial exact cover has yet been obtained or excluded.

## Projection and binary direction equations

Use the projection theorem and half-size derivative census of [the preceding work](modelii-half-derivative-agent30.md). The constant-type half-size profiles are impossible. The two remaining normalized nonconstant profiles have (X,lambda)=(0x5569,7) and (0x5a99,6), respectively, with u(x)=lambda prod_{t notin X}(x+t), y=x²+u². Their base sets are

B1={(0,8),(3,12),(5,11),(6,15),(8,2),(10,7),(12,0),(14,5)};
B2={(0,11),(3,15),(4,9),(7,13),(9,0),(11,5),(12,3),(14,6)}.

The transformation (x,y,z)->(6x+9,6²y+9²,z) preserves H and maps B1 to B2 (all arithmetic in F). Thus one profile suffices. The exact generator independently checks the subsequent linear systems on both.

Write the base line as y=ax+b, or x=b for a=infinity. Its number w of nonvertical lifts is zero if it meets B; otherwise w=rho_a+Tr(b/a²) when a is finite nonzero, and w=rho_a in the two tangent directions. For B1, rho=0 at a=1,7, rho=2 at a=6, and rho=1 everywhere else. B2 swaps the roles of 6 and 7. There are 64 weight-one bundles (including eight x-constant ones), 76 weight-two and eight weight-three bundles, 148 in total. All lifts in a bundle must be parallel, since disjoint lines in its inverse-image affine plane are parallel.

For finite a let f(a,c) be the parity of the number of lines of direction (1,a,c). Summing x^(15-j-t)y^j z^t over the partition for j,t>=0, j+t<=14 gives the field identity

    sum_{a,c} f(a,c) a^j c^t = [j=t=7].

Indeed each nonvertical finite-direction line contributes a^j c^t by the degree-15 power sum, while x-constant lines contribute zero. The ambient sum is zero. On H the x and z sums separate; only j=t and t=7 contribute, with coefficient one, by the trace-zero indicator and the field power sums. Ordinary positive finite nonzero directions have weight-one odd bundles on secants only, and the two intersections with y=x² require Tr(ac)=0. The zero directions contribute nothing; the double row d permits all c. There are 128 allowed binary variables. The literal generator expands the 120 field equations into 480 binary equations, obtains rank 123, and exhausts all 32 solutions by five free bits. Sixteen meet the row cardinality bounds (at most the number of odd bundles), all at equality. Thus the odd bundles within every finite row have distinct directions.

## Plane capacity and exact multiplicity rigidity

For a plane z=A x+B y+C, set t_(A,B) to the number of nonvertical blocks parallel to the plane (vertical blocks are transverse). If H_C is the number of holes on this plane, counting its covered points gives the number of contained blocks as (8+t_(A,B)-H_C)/16. This follows because every transverse block intersects each plane in one point. If B=A², Tr(Ax+B x²)=0 for every x, so H_C=16 or 0 according as Tr C=0 or 1. Otherwise the trace linear functional on x is nonzero and H_C=8 for all C.

Let F0={c:f(0,c)=1}. Its eight directions occur once globally, since eight weight-one horizontal bundles exhaust row zero. Every such line touches the parabola at trace-one z. For A in F0 its full-split plane must be a trace-one plane and has exactly that one line (any other contained block would have the same direction). Hence t_(A,A²)=8. The baseline odd-bundle mass for any A is the sum of 1 for ordinary finite rows with f(a,A+A²a)=1 and 3 for the double row if that parity is one. Eight of the sixteen row-feasible parities exceed capacity for some A in F0 and are impossible. The other eight all have Tr(dc)=1 on the double row; baseline mass is 7 for A in F0 and 6 otherwise. The verifier checks that the eight form a single orbit under z->z+Lx+L²y, L in F, which preserves H and B.

For each A in F0 the remaining one unit of full-split capacity must be supplied by a line of direction (0,1,A²), since all even bundles contribute even mass. These exhaust the eight x-constant bundles, each globally unique. Therefore no even bundle can be parallel to those eight full-split normals. For ordinary normals with A in F0 or B in {A²:A in F0}, a globally unique tangent direction lies in some plane and forces exactly one line per plane, i.e. parallel mass 16. For all other normals write the mass as 16j (ordinary) or 8+16j (full-split), with unknown integer j>=0. Let e_(a,c) count even bundles (all weight two), with zero variables for impossible or saturated directions. The row equations sum e over c to the number of weight-two bundles. The plane equations add 2e to the known odd and x-constant baseline and equate the mass to the foregoing values. This is a linear integer system of 271 equations on 196 unknowns (132 permitted even-direction variables and 64 normal-class variables).

The exact elimination in the generator yields full column rank 196 modulo 3, hence over Q. Its unique modular solution has only residues 0 and 1, and those same integers satisfy every original integer equation. Therefore the rational and integer solution is unique, and every even bundle has its own direction, disjoint from all odd directions. The resulting 64/76/8 direction counts and 248 active normal classes are checked directly. For the representative chosen by the generator on B1, F0={0,2,5,7,9,10,13,14}; the eight inactive ordinary normals (A,B) are (1,12),(3,9),(4,15),(6,10),(8,7),(11,3),(12,5),(15,1). All full-split masses are 8 and all active ordinary masses are 16. This is a rigorous finite necessary classification without any assumptions on symmetry, distinct directions, or irreducibility of the hypothesized partition.

## Exact-cover equivalence and residual obligation

Use 148 bundle columns, 148 direction columns and one column for every active plane offset (232*16+16*8=3840), a total of 4136 columns. A row pairs a projected bundle (a,b,w) with a spatial direction (a,c) of multiplicity w and a w-subset D of distinct z-intercepts. Its actual lines are (t,at+b,ct+e) for e in D, or (b,t,ct+e) when a=infinity. Cover the two corresponding columns and each plane offset of these lines, namely C=e+B b or C=e+A b respectively, for the 16 normal classes parallel to the chosen direction. Only permitted active offsets are allowed. The exact generator yields 90,688 rows for the normalized first profile.

Any genuine spatial partition gives an exact cover. Conversely, an exact cover produces distinct disjoint nonvertical lines: parallel projections on distinct base lines cannot intersect, within a bundle distinct offsets are parallel and disjoint, and intersecting lines with distinct projected directions lie in a plane with nonzero z-normal, violating its offset column. Vertical lines over B avoid every positive projected bundle. Tangents and secants avoid holes because their directions are parallel to full-split normals, and allowed trace-one offsets give trace-one z at parabola intersections. For the double row this also holds for its four weight-two secant directions, which have Tr(dc)=0 in the checked multiplicity pattern. Other projected bundles are nonsecants. Thus all selected lines avoid H. The 240 nonvertical and eight vertical lines cover 3968 points, exactly the complement of the 128 singleton holes.

The resulting partition would automatically be irreducible. Every nonvertical plane contains at most one line block and at most 16 holes. Each vertical plane contains at most three line blocks by the projection equation and at most 16 holes (at most two parabola intersections). Neither can be a union of blocks, since 3*16+16<256. No full affine line lies in H, by the degree-two parabola equation and the proper trace hyperplane in a vertical fiber. A singleton gives tightness. The affine/projective bridge is the same as in the GF8 witness.

Reproduce with Python 3:

    python3 sims/ModelII16Directions30.py
    python3 sims/ModelII16Directions30.py --cover /tmp/cover16

The latter writes both plain integer exact-cover matrices and row metadata. It is not necessary to solve the second because of the affine equivalence and shear orbit. A limited local dancing-links search did not return a cover, and is not evidence of infeasibility. The exact-cover feasibility remains the sole residual half-size spatial question for GF16. This reduction does not decide smaller/larger vertical multiplicities, GF16 model-II attainment in general, or the unrestricted singleton minimum. No complete source problem is newly solved. The field/parity and geometry bridges are analytic; the finite ranks and exhaustive five-bit enumeration are exact executable checks, not a kernel-formalized Lean proof.


**Subsequent complete half-size exclusion:** [unrestricted GF16 k8 theorem](modelii16-half-unrestricted-agent30.md) uses 426 binary assignment constraints, 1408 odd patterns in 134 orbits, and 953-row partial exact covers of the special point/plane incidences; all 134 UNSAT, 21150400 nodes. Thus GF16 k8 is impossible, not just direction-rigid.
