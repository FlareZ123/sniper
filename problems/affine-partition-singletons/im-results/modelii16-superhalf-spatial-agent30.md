# GF(16) super-half spatial direction rigidity and GF(4)-shear obstruction

Agent30, issue #4098, 2026-12-08. Companion to [super-half theorem](modelii-super-half-agent30.md). Author-level analytic deductions plus exact finite computation; no original-problem count change.

## Statement

For a model-II partition of AG(3,16), singleton set H={(x,x²,z):Tr(z)=0}, with 12 vertical blocks, the earlier classification gives the unique normalized projection described below. **Every such partition must have the unique spatial direction multiplicity table of Section 2; every nonvertical affine plane contains at most one line block.** Moreover **no such partition is invariant under the full natural GF(4) additive shear group, with ANY admissible z-offset lift.** The stronger [unrestricted Fourier-sign proof](modelii16-unrestricted-agent30.md) now excludes every k=12 partition, using the direction theorem in this manuscript. Neither result excludes k=8 or model I.

## 1. All three doubled rows must be anisotropic

Use F=GF(16)=F2[T]/(T⁴+T+1), binary polynomial encoding, K=GF(4)={0,1,6,7}. The earlier exact normalized projection classification gives B={(x+t,(x+t+u)²): t∈K, (u,x)∈{(1,0),(6,8),(7,10)}}. Its color class S has size m-s=4 and period K; a z shear z→z+A x+A² y sends S to K without changing B or H. Thus take S=K. The finite nonzero doubled rows are a∈K*. Each has 2 free secants of weight 2 and 8 free nonsecants of weight 3. Every ordinary finite nonzero row has 4 free secants of weight 1 and 4 free nonsecants of weight 2. Tangent rows a=0,∞ have 4 weight-one bundles each. Each odd bundle uses its own odd spatial direction. An ordinary odd direction (1,a,c) has c=A+aA² for an unordered same-color pair {A,A+1/a}, i.e. both in S or both outside S. The doubled rows have all 8 isotropic directions if untoggled or all 8 anisotropic directions if toggled; the number toggled is odd by the super-half theorem. Tangent directions c∈K each occur exactly once for both (1,0,c) and (0,1,c).

For a nonvertical normal (A,D), consider planes z=A x+D y+C. Let t be the total number of line blocks parallel to these planes. Point count gives number of blocks contained in a plane as (t+8-H_plane)/16, with H_plane=8 when D≠A², and H_plane=16 or 0 according as Tr(C)=0 or 1 when D=A². Every plane class with A∈K or D∈K has a globally unique tangent direction. In the plane through that tangent no other block can lie: disjoint lines in a plane are parallel, and that direction occurs only once. Therefore t=16 for ordinary such normals, and t=8 for fullsplit normals D=A² (the tangent meets P and hence lies in a trace-one plane). There are 108 ordinary and 4 fullsplit forced normals, giving total parallel mass 1760.

All 8 tangent blocks contribute to 16 forced normals each. An ordinary finite nonzero direction (1,a,c), a∉K, contributes to 7 forced normals: its normal line A+aD=c meets each condition A∈K,D∈K in 4 points with exactly one overlap, since F=K⊕aK. A doubled direction a∈K* contributes to 8 if c∉K and 4 if c∈K. The line totals are 144 ordinary, 84 doubled, 8 tangent, so if N_K is the number of doubled blocks with c∈K,

    1760=128+144·7+84·8-4 N_K,

giving N_K=12. An untoggled doubled row uses 4 distinct c∈K directions (all isotropic, since absolute trace vanishes on K), each with 3 blocks. Since the number untoggled is even, any untoggled row would imply at least 24 such blocks. Contradiction. Thus all three doubled rows are toggled. Their odd directions are anisotropic (c∉K), so the 12 doubled even blocks account for all N_K and have c∈K.

## 2. Unrestricted normal congruence and Radon inversion

Let f(a,c) denote the odd-bundle direction indicator just specified; set f(0,c)=f(∞,c)=1[c∈K]. Let v(a,c) be the number of weight-two bundles using (1,a,c), for a≠0,∞. Define

    b(A,D) = 1[A∈K]+1[D∈K]+Σ_(a≠0) (3 if a∈K else 1) f(a,A+aD).
    E(A,D) = Σ_(a≠0) v(a,A+aD).

Here b is the actual odd-bundle mass; total parallel block mass is b+2E. Counting plane points as above gives b+2E≡8·1[D=A²] (mod 16). Thus b is even and E≥ell where ell is the least nonnegative residue of (8·1[D=A²]-b)/2 modulo 8. The following exact 256-entry finite table is reproduced by the accompanying source; "forced" means A∈K or D∈K.

| forced | fullsplit | b | ell | number |
|---|---|---:|---:|---:|
| yes | no | 10 | 3 | 96 |
| no | no | 10 | 3 | 48 |
| no | no | 8 | 4 | 48 |
| no | no | 2 | 7 | 24 |
| yes | no | 6 | 5 | 12 |
| no | yes | 8 | 0 | 12 |
| no | no | 0 | 0 | 12 |
| yes | yes | 2 | 3 | 4 |

The sum of ell is 864, exactly 54 weight-two bundles times their 16 parallel normals. Hence E=ell everywhere: every ordinary normal has mass 16 or 0 and every fullsplit normal has mass 8. Every ordinary active plane contains exactly one block; fullsplit trace-one planes contain one and trace-zero planes none. Thus every nonvertical plane contains at most one block.

Sum E(c+aD,D) over D∈F. Each other slope contributes its entire row count exactly once (solve the unique linear equation for D), whereas slope a contributes 16v(a,c). If R_a=2 for a∈K*, 4 otherwise,

    v(a,c)=(Σ_D ell(c+aD,D)-54+R_a)/16.

Exact evaluation yields v∈{0,1}, disjoint from f. The resulting even-direction sets are

| a | c |
|---:|---|
|1|0,1|
|2|5,6,13,14|
|3|4,6,9,11|
|4|2,7,11,14|
|5|3,7,9,13|
|6|0,7|
|7|0,6|
|8|1,3,8,10|
|9|3,7,11,15|
|10|1,4,10,15|
|11|4,6,12,14|
|12|1,5,8,12|
|13|5,6,9,10|
|14|2,7,8,13|
|15|1,2,12,15|

There are 134 projected bundles and 134 distinct spatial directions, with matching (a,weight) multiplicities. In particular every spatial direction is used in exactly one bundle. There are 3776 points outside H and the 12 vertical lines, and exactly 3776 active nonvertical planes. This is a simultaneous point/plane exact-cover reduction, with no symmetry assumption.

## 3. Complete GF(4)-shear lift family

Consider an additive group lifting the base translations (x,y)→(x+t,y+t²), t∈K, by maps

    g_t(x,y,z)=(x+t,y+t²,z+t² x+t y+C(t)).

All C(t) have absolute trace zero so H is preserved, and C(0)=0. Composition gives C(t+u)=C(t)+C(u)+t²u+tu². Thus all group lifts are parameterized by C(1),C(6) independently in ker Tr (8 each), C(7)=C(1)+C(6)+1. This exhausts exactly the stated full shear family, not arbitrary symmetries.

Conjugating by z→z+A x+A²y, A∈K, changes C(t) to C(t)+At+A²t². For b∈K*, conjugation by (x,y,z)→(b x+t_b,b² y+t_b²,z), t_b=2(1+b), changes the parameter t to bt and the constant to C(t)+(bt)² t_b+(bt)t_b². The latter preserves B by its coset expression x∈2(1+u)+K; squaring all coordinates also preserves B and changes C(t) to C(t)² at parameter t². All preserve H and the normalized color class. Exact orbit enumeration of the 64 pairs gives 5 classes, representatives (0,0),(0,2),(0,6),(2,0),(6,4), of sizes 12,12,12,24,4 respectively.

For each group, all target points and active planes form orbits of size 4 (nonzero t changes x or normal D). Projected bundles and prescribed directions each form 41 orbits; an orbit of a projected bundle has the same size as its direction orbit since both transform by the same increment t²+a t (for a=∞ both increment by t). An exact-cover instance uses 944 point-orbit columns, 944 active-plane-orbit columns, 41 projected-bundle-orbit columns, and 41 spatial-direction-orbit columns. For each representative projected bundle (a,b) of weight w, choose a prescribed direction c of weight w and enumerate orbits of candidate lines (a,b,c,e), with (x, ax+b,cx+e) or (b,y,cy+e) at infinity. Discard lines whose orbit meets a hole or vertical block, overlaps itself in points or active planes, or has inconsistent direction in the same projected bundle. Combine disjoint orbits with the correct number w of lines per projected bundle. Every resulting row covers the associated point and plane orbits and exactly one bundle and direction orbit. Conversely any invariant partition gives such a cover. Global z translation by any trace-zero constant commutes with the shears and preserves H, so normalize the offset of one distinguished horizontal tangent to the least permissible offset for its chosen c.

The accompanying Python generator and C++ Algorithm X checker give:

| representative | exact-cover rows | nodes | result |
|---|---:|---:|---|
| (0,0) | 12924 | 105 | UNSAT |
| (0,2) | 12948 | 2085 | UNSAT |
| (0,6) | 12924 | 99 | UNSAT |
| (2,0) | 12948 | 1241 | UNSAT |
| (6,4) | 12996 | 61417 | UNSAT |

All are complete exhaustive runs, no timeout. The solver picks the uncovered column of minimum remaining row count, branches over every row containing it, deletes conflicting rows, and reverses the deletions on backtracking. The normalized direction table and group orbit enumeration can be regenerated independently from the code. This proves nonexistence within the specified full GF(4)-shear family. It does NOT prove that a general partition must have such a symmetry.

## 4. Frontier

The unrestricted instance has 8004 candidate individual affine lines after the global z-translation normalization and unique direction table. An exact parity linearization of point/plane coverage and bundle/direction assignment gives nontrivial restrictions on assignments, but is feasible; parity alone does not establish a contradiction. The subsequent [unrestricted assignment and paired Fourier-sign sieve](modelii16-unrestricted-agent30.md) resolves k12 completely (1820 orbit cases; 2518 residual covers, all UNSAT). GF16 k8 is separately [excluded](modelii16-half-unrestricted-agent30.md). No novelty or independent review claim beyond author-level evidence. The original source-problem count is unchanged.

## 4a. Complete single natural GF4 shear involution exclusion

The full-group assumption is unnecessary for this restricted obstruction. In the normalized projection and coloring, consider the single involution (x,y,z)->(x+t,y+t²,z+t²x+t y+w), with t in GF4* and Tr(w)=0. The multiplier-and-translation conjugacy from Section 3 (b in GF4*, t_b=2(1+b)) takes t to 1; conjugating by z->z+A x+A²y with A in GF4 changes w by A+A², which ranges over {0,1}. All trace-zero w in the polynomial encoding are 0..7, hence it suffices to check w=0,2,4,6. The [single-involution generator](../sims/ModelII16SingleShear30.py) uses the identical necessary direction table and exact-cover construction but with orbits of size two. It has 1888 point, 1888 active-plane, 72 projected-bundle and 72 direction orbit columns. All four normalized classes are now excluded: the first three by direct Algorithm X and the last by exact assignment-parity splitting:

| w | rows | nodes | result |
|---:|---:|---:|---|
| 0 | 52836 | 284890 | UNSAT |
| 2 | 52836 | 193176 | UNSAT |
| 4 | 52836 | 194397 | UNSAT |
| 6 | 52884 | 115024 (64 restricted cases) | UNSAT |

The earlier direct w=6 run timed out at 1,897,472 nodes; it is superseded by [the exact 64-case parity-split proof](modelii16-shear-parity-agent30.md), which gives 185 binary assignment constraints and completely excludes every restricted matrix. All four single involution classes are now excluded. Together with the full GF4 and odd multiplier exclusions, every irreducible GF16 k12 lift must be affine-asymmetric. This restricted conclusion was subsequently superseded by the [complete unrestricted nonattainment proof](modelii16-unrestricted-agent30.md).
