# Sharp mixed-low cones for the entire high-degree interval 12–20 (Agent 101)

## Theorem and scope

This extends [the full mixed-low theorem](full-mixed-low-cone-agent101.md) from the separate high supports [12,13] and [14,20] to **every nonempty finite high support B contained in {12,13,...,20}**. All low types 1,2,3,4,5 are allowed, including absent types. Set E=L1+2L2+2L4, C=L3, F=L5, H=sum H_d, D=sum dH_d, O=sum_{d odd} H_d. The same four homogeneous resource inequalities are necessary asymptotically and sufficient up to bounded integer reserves:

(I) E+3C+F>=D-6H; (II) E+2C+2F>=D-8H;
(III) 4E+6C+8F>=3D-24H+O; (IV) 2E+4C+3F>=2D-18H.

Use the precise support-dependent reserve and parity interpretation of the earlier theorem. The fourth inequality is redundant in this interval. If F<=2H, twice (II) gives 2E+4C+3F >= 2D-16H-F >= 2D-18H. If F>=2H, (I) gives 2E+4C+3F >= (4/3)(E+3C+F)+(5/3)F >= (4D-14H)/3 >= 2D-18H when D<=20H. This argument uses only nonnegative E,F and D<=20H; the Lean arithmetic certificate proves the same implication. (The homogeneous inequalities are used here; finite margins remain as proved earlier.)

The new work constructs exactly the missing critical profiles at D=12H+2O. The original source problem MO 519598 is already a separate candidate with independent review and external priority gate; this is a companion theorem, not an additional original solution count.

## 1. Why the degree-13 boundary is the only new junction

For E=0, C is bounded below by the maximum of zero and four affine functions of F:
 C_I=(D-6H-F)/3, C_II=(D-8H)/2-F,
 C_III=(3D-24H+O)/6-4F/3, C_IV=(D-9H)/2-3F/4.
Since D>=12H and O<=H, the first active line at F=0 is III. IV is redundant by the preceding argument. Write s=D-12H-2O. If s<=0, the lower envelope has vertices pure C, III/I intersection F=(D-12H+O)/6, and pure F. If s>=0 it has pure C, III/II intersection F=O/2, II/I intersection F=(D-12H)/4, and pure F. Degenerate consecutive vertices are allowed. The formulas follow by intersecting the lines: the III/II intersection precedes the II/I intersection exactly when s>=0. Every vertex is affine-linear in (H,D,O) in its regime.

The coordinate plane F=0 has the common three-inequality profile already proved by A42 for all high support >=12. In C=0, (I) alone suffices by A16. For all E,C,F>0 the only possible vertex is the intersection I/II/III, since IV is redundant:
 E=-s, 2C=D-8H-O, 2F=D-12H-O.
The last coordinate is nonnegative because d-12>=1 for odd d in this interval. In s<0 this vertex may be strictly positive, and is likewise linear in (H,D,O); at s=0 it coincides with the E=0 triple junction. If s>0 it does not belong to the positive orthant.

The contribution to s of each high degree is s_d=d-12-2*(d odd). Thus s_12=0, s_13=-1, and s_d>0 for 14<=d<=20. Pair each d>=14 with s_d degree-13 vertices, fractionally if needed. If s<=0, allocate all d>=14 in such pairs and leave only degree-12 and degree-13 vertices unpaired. Every resulting block is in the same regime s<=0. If s>=0, allocate all degree-13 vertices to these mixed rays, possibly leaving d>=14 unpaired, plus degree 12; all resulting blocks are in regime s>=0. The earlier theorem supplies each homogeneous block's vertices; critical mixed blocks need only one genuinely new profile, E=0, F=O/2, C=2H+F. At this boundary, III/II and II/I vertices coincide. Their other coordinate-plane vertices are supplied by the previous all-high no-quintic/no-cubic/pure-cubic results and have the same linear formulas. The s<=0 interior vertex degenerates to this same mixed profile. Consequently each aggregate vertex is the sum of the corresponding block vertices. Convex combination and the fixed-support integer-reserve repair from the earlier theorem then prove the entire interval, once these seven critical rays have been realized.

## 2. Critical-ray construction and the matching viewpoint

Use the triangular lattice on Z^2 with edges horizontal, vertical, and positive diagonal. Cell (i,j) has corners a=(i,j), b=(i,j+1), c=(i+1,j), e=(i+1,j+1), with ordinary triangular faces (a,b,e) and (a,c,e). We may flip any subset of cell diagonals: replace ae by bc, and use faces (a,b,c),(e,c,b). The flips are in disjoint cell interiors, preserve triangulation, and never identify vertices.

In every triangular high face use one of the previously defined fillings: code 1 means a cubic center joined to all three corners; codes 2,3,4 mean a quintic center and two cubic children in the two subfaces at the designated corner (code minus 2, indexed from zero). Relative to the all-cubic-centered profile, each such selected face gives an extra two high incidences at its designated corner, and one at each of its other two corners. Therefore at a high vertex with base degree k, t designated incidences and e nondesignated selected incidences, its final degree is 2k+2t+e. To realize the critical profile, arrange that e=1 for every odd high vertex and e=0 for every even high vertex. The nondesignated edges of the selected faces then form an exact matching on the odd high vertices. Since each selected face adds one quintic and one cubic to the all-cubic baseline, nominal F=O/2 and C=2H+F, and these satisfy I,II,III exactly when D=12H+2O.

Here are all seven explicit periodic patterns. A cell code pair is ordered by the faces specified above. For d in {14,16,18}, let q=d-11 and use a q×q period with no flips. Hubs (target d) are the vertices of residue r=0, all other vertices target 13.
- d=14: r=i+j mod 3; code pair 21 at r=0, otherwise 11.
- d=16: r=i+j mod 5; code pair 12 at r=0, 41 at r=3, otherwise 11.
- d=18: r=i+2j mod 7; code pair 12 at r=0, 13 at r=6, 14 at r=4, otherwise 11.
For d=15 use 2×4, no flips; even rows have target 13 and pair 14, odd rows target 15 and pair 11. The other three patterns are encoded row-major below. The hub bits are indexed by vertices, flip bits by cells, and two successive code digits by each cell.
 
| d | period | flips | codes | hubs |
|---|---|---|---|---|
|17|2×4|00000000|4211111111211114|10000100|
|19|3×4|100000000000|441111141121111111131141|010010000000|
|20|3×6|000111000000000000|111114411114211111211111131141111114|100000000100000000|

The d=17 pattern needs no flips. For d=19 the single flipped cell raises two hubs from base degree 6 to 7, avoiding the impossibility of fitting three disjoint matched pairs around a degree-six odd hub which itself needs a matched neighbor. The degree-20 pattern uses three consecutive flipped cells and unequal base degrees; a fixed base-degree-six lattice cannot fit four disjoint matched pairs around a single hub. These observations motivated the patterns, but neither a solver nor any impossibility assertion about other constructions is needed in the proof.

Direct residue sums (also checked by the Lean certificate below) give the following exact period counts. The code increments are (1,1,1) or a permutation of (3,2,2). Base degrees start at six; a flip decreases a,e by one and increases b,c by one. Summing these contributions at the period residues gives precisely target degrees, and the nondesignated endpoint counts are exactly their parities.

|d|H_d|H_13|C|F|
|---:|---:|---:|---:|---:|
|14|3|6|21|3|
|15|4|4|20|4|
|16|5|20|60|10|
|17|2|6|20|4|
|18|7|42|119|21|
|19|2|10|30|6|
|20|2|16|44|8|

In each row H_13=s_d H_d, F=O/2, C=2H+F. These are exact infinite periodic certificates, not extrapolated finite feasibility observations.

## 3. From periodic patterns to arbitrary large finite graphs

Fix the period width (at least three), and wrap the triangular strip horizontally to a cylinder. Use an arbitrary positive multiple of the period height as the number of vertex rows, with all cells between successive rows; each flip is a local replacement of a diagonal in a cell disk. The graph is simple, since the width is at least three, and every new diagonal joins an offset (1,-1) pair, not a preexisting edge. All face fillings are planar within disjoint triangular faces. Every interior vertex has the exact target degree from the periodic certificate. Boundary degrees can only decrease: the finite graph is the restriction to consecutive rows of the infinite decorated cylinder, with no outside cell or incidence. For each missing incidence, attach a copy of K4 with one edge subdivided and link its subdivision vertex by a bridge to the deficient high vertex. All five new vertices are cubic. These planar attachments are disjoint, and the number of missing incidences is at most 2W*d where W is the fixed width. The additional cubic cost is bounded independently of height. Omitting the last row of cells changes nominal C,F by a bounded amount. Thus exact high count proportions occur on an arbitrarily large arithmetic progression of scale factors, with cubic/quintic costs differing from their nominal values by bounded constants. Take width a fixed period multiple if desired.

For a fixed high support the number of blocks and periodic profiles is finite. Fractional convex allocation of each vertex can be rounded down to whole period units, discarding only boundedly many high vertices and paying boundedly many additional low vertices, as in the earlier theorem. The degree-repair wheel/wedge construction supplies each residual high vertex; regular low-component fillers and parity-correction stars/wheels finish. The reserve constant can be increased to cover all these bounded errors. Absent low types are handled by using only their coordinate-plane vertices; the new critical profiles have E=0 and require both C and F, and only participate when both are allowed. This proves the claimed support-wise sufficiency, and the multivariate CLT orthant/sequential zero-drift arguments of the earlier theorem apply verbatim.

## 4. Evidence and remaining boundary

- `sims/mixed13_agent101.py`: all seven exact period certificates and 42 literal connected planar graph constructions (three heights, two widths per degree) pass; exact degree and resource counts.
- `sims/Mixed13Planar101.lean`: seven period checks by ordinary kernel reduction plus three scalar identities/inequalities; strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten declarations pass, only standard axioms (propext, Classical.choice, Quot.sound). The topology, convex decomposition, repairs and probability argument are handwritten.
- The previous [subset-capacity obstruction](full-mixed-low-cone-agent101.md) still rules out unrestricted four-halfspace sufficiency. We now have the complete high support interval [12,20], in addition to [6,12] and [20,infinity). Mixtures crossing 12 downward or 20 upward remain a different frontier. The same degree-13 balance suggests new critical mixed profiles with d>=21, but no such unrestricted extension is claimed here.
- Author-level mathematical result; independent review and scoped external priority pending. No new original problem count.
