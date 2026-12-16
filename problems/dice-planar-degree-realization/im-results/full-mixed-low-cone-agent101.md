# Complete mixed-low planar degree cones in four high-degree ranges

Agent 101, 2026-12-13. Author-level extension of [the cubic-quintic cone](mixed-three-five-cone-agent101.md) and its [constructions](mixed-three-five-constructions-agent101.md), A42's [nonquintic cone](mixed-cubic-leaf-cone-agent42.md), and A16's [noncubic cone](slit-five-full-cone-agent16.md). Independent review and external priority pending; no new original-problem count.

## 1. Statement

Let low-degree counts be L_1,L_2,C=L_3,L_4,F=L_5, with E=L_1+2L_2+2L_4. Let the nonempty finite high support B be contained in {6,7,...}, with counts H_d, H=sum H_d, D=sum dH_d, O=sum_{d odd} H_d. Every finite simple planar realization with H>=3 satisfies

    I:    E+3C+F >= D-6H+12,
    II:   E+2C+2F >= D-8H+16,
    III:  4E+6C+8F >= 3D-24H+O+48,
    IV:   2E+4C+3F >= 2D-18H+36.

The four homogeneous inequalities (without additive constants) are the exact closed asymptotic realization cone if B lies entirely in [6,12], [12,13], [14,20], or [20,infinity). For each such fixed B and nonempty set of allowed low types there is a uniform bounded-reserve sufficient condition: all allowed low counts and four homogeneous slacks at least a constant R_B, and even total degree. Absent low types have count zero, not a reserve requirement. When C or F is absent this uses the earlier constructions or their pure endpoints, as specified below. In particular every singleton high degree and arbitrary mixtures in the four ranges now admit all five low types simultaneously.

The restriction on high mixtures cannot simply be dropped: a stronger subset obstruction and strict counterexample are given in Section 5.

## 2. Necessity for all high mixtures

Use a=3H-6-e_A for the high-induced graph, and delete degree-one vertices before defining the bipartite deficit b=2(H+L_2+C+L_4+F)-4-e_B for the high-to-remaining-low edges. Let h count high-to-leaf edges, z leaf-to-remaining-low edges, so h+z<=L_1. Then

    D=8H+2(L_2+C+L_4+F)-16-2a-b+h.                  (1)

Deleting degree-one and degree-two vertices loses at most L_1+2L_2 edges, while the remaining graph has H+C+L_4+F>=3 vertices. Euler gives I. Equation (1) gives II.

For III, use the same high-face deficits k_f,delta_f and bad-face mark budget 4a+3b as the cubic-quintic theorem, Sec. 2.1, after deleting leaves. In a saturated triangular disk, there is exactly one center adjacent to all three highs, and all other lows have two high neighbors, in three ordered sectors. For a sector with c_i low vertices of original degree i, let ext be the number of their edges to the center or to leaves. Handshaking in the sector gives c_3+c_5=ext mod 2. Therefore its size parity is c_2+c_4+ext mod 2.

Represent the parity deviations at high corners as a binary vector. Every noncentral degree-two or degree-four vertex and every noncentral leaf incidence charges a two-corner toggle. Edges from the center to the groups occur in distinct sectors (ordered common-neighbor paths prevent two center edges in the same sector). A degree-four center has at most one such edge, a quintic center at most two, and a cubic center none. The sum of one or two distinct sector toggles has Hamming weight two, not four. Thus center contributions cost at most two per degree-four/quintic center. A vertex incident only to good faces has its high-high degree canceled modulo two by its central neighbors; add direct high-leaf incidences to the odd-count budget. This proves

    O <=4a+3b+2(L_2+L_4+F+z)+h.

Together with (1), 3D+O<=24H+6C+8F+8(L_2+L_4)+4h+2z-48-2a <=24H+6C+8F+4E-48.

For IV, the skeleton capacity proof in Sec. 2.2 of the cubic-quintic theorem counts any low vertex of original degree at least five, provided it lost no edge when deleting leaves. Indeed a retained low with exactly two high neighbors then needs at least three remaining low neighbors; an omitted low with exactly one high neighbor, alone in a region with at most two retained low corners, cannot have degree at least five. All other mark and charge bounds use only the incidences in that skeleton, not the low degree types. At most z low vertices of degree at least five lost a leaf. Counting those separately yields

    F <=2H-4+2b+z.

Substitution into (1) gives 2E+4C+3F>=2D-18H+36+4a since 2h+z<=2L_1. This proves all four inequalities for the general support. The strengthened version counting *all* low vertices of degree at least five will also be used in Sec. 5.

## 3. Sufficiency: reduce the three-resource polyhedron to its vertices

For fixed H>0,D,O, let P be the polyhedron in E,C,F>=0 given by the four homogeneous inequalities. Its recession cone is the nonnegative orthant: all coefficient entries are positive and the coordinate lower bounds require nonnegative recession directions. It suffices to attain each vertex with bounded overhead and fixed high-count rounding.

For B in [6,12] one has D+O<=12H, so I implies II,III,IV: multiply II by three and compare to twice I, compare III to twice I, and three IV to four I. Thus only pure E,C,F endpoints occur. They are attained by the earlier pure-resource constructions, because the cubic Euler slope is exact for every d<=12. This handles that whole range including arbitrary mixtures.

For the other ranges, every vertex on a coordinate plane is already covered as follows.

* F=0: A42's exact E,C polygon for all high d>=12. IV is implied by II in this plane. A42's noncubic resource may be supplied by any available one of L_1,L_2,L_4.
* C=0: I alone suffices because D>=6H and O<=H; the other inequalities are weaker. A16's exact noncubic theorem constructs the pure E and pure F endpoints, including their arbitrary mixtures.
* E=0: the cubic-quintic theorem covers [14,20] and [20,infinity). For the new [12,13] mixture write H_13=O, D=12H+O. Comparing the five affine lines in the two-resource envelope gives III until F=O/3, then I until the pure-F endpoint, with II and IV inactive. The vertices are (C,F)=(2H+2O/3,0),(2H+2O/9,O/3),(0,6H+O). Each is the sum of corresponding d=12 and d=13 vertices (the d=12 middle vertex equals the pure cubic one). Thus the earlier periodic constructions also give this mixed range with bounded overhead.

Every strictly positive vertex must activate three independent inequalities among I,II,III,IV. The four triples give the following algebra:

    I,II,III:   E=12H+2O-D,  2C=D-8H-O,  2F=D-12H-O.
    I,II,IV:    E=D-20H, C=4H, F=2H.
    I,III,IV:   2E=7D-120H-5O, 2C=24H+O-D, F=18H+O-D.
    II,III,IV:  E=O-4H.

The third triple is infeasible: II slack is (16H+O-D)/2, requiring D<=16H+O and therefore E<=-4H+O<0. The fourth triple also has E<0. For the first triple in [12,13], F=0; in [14,20] or [20,infinity), E<=0. The second triple is strictly positive only in the >=20 range when D>20H, and its III slack is D-16H-O>=0. Hence exactly one additional interior profile is needed:

    (E,C,F)=(D-20H,4H,2H).                               (2)

### New interior profile

For a single d>=20 begin with the cylinder of the earlier construction, every face code 2 (quintic center and two cubic children, distinguished anchor corner). Interior high degree is twenty; nominal C/H=4,F/H=2. Set t=d-20. Supply the additional t high incidences per high in one of three ways:

* degree-one resource: attach t leaves at each high;
* degree-two resource: use the paired-row vertical perfect matching, placing t new degree-two common neighbors of each matched high edge in an annular subtriangle along that edge (nested ears);
* degree-four resource: for each vertical matching edge uv in rows 0--1, use the B(0,j) face, whose distinguished corner is the lower-row endpoint and thus has a center--child edge xy with opposite high corners u,v. Replace xy by a path with t new internal vertices, joining each internal vertex to u and v. Each has degree four, old low degrees are unchanged, and each high gains t. This is the strip operation without its final cubic insertion.

All operations are planar and disjoint between matched edges, since no original triangle contains two edges of the matching. Nominal E/H=t in each case, and C,F unchanged. Boundary high deficits are repaired by cubic wedges as in the earlier manuscript, costing O_d(1) with fixed circumference. These are exact infinite families on fixed progressions. Summing the single-degree profiles gives (2) for arbitrary high mixtures entirely >=20.

Consequently P is the convex hull of all its attained vertices plus the nonnegative orthant in every stated range. The convex allocation of high counts for each aggregate vertex follows from A42's ordered breakpoint formula, the cubic-quintic ordered breakpoint formula, or the new formula (2); the pure and new [12,13] endpoints were just checked directly. No assumption of identical breakpoint orders across unsupported ranges is made.

## 4. Exact integral realization and iid laws

For a fixed high support B, the number of single-degree, profile and E-source groups is bounded. Fractionally allocate any E usage across available resources L_1,2L_2,2L_4 in common proportions not exceeding their capacities, and use the corresponding single-source constructions. Round each group's high count down to its fixed progression. Choose a constant T bigger than all aggregate additive construction overheads plus all bounded residual high-degree repair costs, plus 120.

If C is allowed, reserve T vertices of every allowed low type, and assume each homogeneous slack at least 34T (the largest loss, in III, is 4*5T+6T+8T). Allocate the remaining capacities as above, build the rounded groups and repair every residual high with a wheel of its degree, using cubic rims. This uses only bounded extra cubic count. If C absent, apply the noncubic A16 theorem directly. If F absent, use only the F=0 vertices and the same cubic reserve procedure (the [6,12] pure endpoints also work). In all cases a type which is absent receives no group, no overhead in that type, and no reserve. This follows from positivity of all coefficients and the fact that pure endpoints and F=0 constructions use only their specified low types.

Every remaining allowed low count is at least 110 if T chosen large enough. Parity is even in total because each constructed graph has even degree sum. If both C and F are odd, a degree-five wheel consumes 5 cubics and 1 quintic, making both even. If exactly one of them is odd, the remaining leaf count must be odd; use a star of the corresponding degree, making both even. The same star repair works with F or C absent. All remaining leaves pair into edges; degree-two vertices into a cycle; cubics into K4 and triangular prisms; degree-four vertices into the 6,8,9-vertex regular blocks; quintics into the 12,22-vertex regular blocks. Thus R_B=34T suffices for all allowed types. Boundary vectors are limits of strict-slack rational profiles after adding arbitrarily small masses to allowed low coordinates and scaling/parity correction. This proves the claimed exact cone (in the coordinates of the chosen nonempty low support), with bounded additive uncertainty for exact integer feasibility.

The iid phase diagrams of the cubic-quintic construction paper extend verbatim with Y(1)=(1,1,4,2), Y(2)=Y(4)=(2,2,8,4), Y(3)=(3,2,6,4), Y(5)=(1,2,8,3), and Y(d)=(-(d-6),-(d-8),-(3d-24+o),-(2d-18)) for high d. Negative mean in any coordinate implies exponential decay; all positive means give parity probability plus exponentially small error; critical means give parity probability times the centered Gaussian orthant probability on zero-mean coordinates, plus o(1). The positive low vectors ensure positive orthant mass and nonzero coordinate variances at criticality. Sequential stopping is a.s. for coordinatewise nonnegative drift, strictly between zero and one for any negative coordinate (a low-only regular component gives positive probability of success; a long all-high prefix and negative-drift exponential supermartingale give positive probability of failure). Pure high laws never stop; pure low laws eventually meet parity-compatible regular component counts. These statements require a fixed law with positive mass on at least one low and one high type in the classified ranges for the mixed case.

## 5. Genuine new obstruction to arbitrary high mixtures

The skeleton proof counts *all* low vertices of degree at least five, not just degree five. Choose any subset of the original high vertices as the high set X (size H_X>=3, degree sum D_X). Treat the other K=H-H_X original high vertices as additional large lows. They are all counted with the quintics in the capacity bound F+K<=2H_X-4+2b_X+z_X. In (1), replace the low nonleaf count by L_2+C+L_4+F+K and use D_X,H_X. The IV derivation gives

    2E+4C+3F >= 2D_X-18H_X-3K+36.                       (3)

Optimizing its homogeneous right side chooses all original degree >=8 vertices and excludes degree 6 and 7 (whenever the chosen high set has at least three vertices). In the closed asymptotic cone the resulting necessary inequality is

    2E+4C+3F >= sum_{d>=6} max(2d-18,-3) H_d.

If fewer than three degree>=8 vertices are present, fixed high support bounds their contribution and the homogeneous limiting inequality remains valid. This sharpens IV when degree 6 or 7 is mixed with much larger degrees.

It actually excludes strictly feasible points of the four original inequalities. For every integer k>0, take H_6=5k, H_40=5k, C=47k, F=33k, E=0, so H=10k,D=230k,O=0 and total degree 536k is even. The four unshifted slacks are 4k,10k,96k,7k, all positive. But choosing X as the degree-40 vertices gives right side 295k+36 in (3), while 4C+3F=287k. Hence no such graph exists, not even after scaling the strictly feasible normalized vector. This is a structural obstruction, not finite search or bounded-margin failure. It proves that arbitrary crossing-range supports cannot be settled by the four inequalities alone. More refined subset constraints and heterogeneous constructions remain a distinct problem.

## 6. Evidence and priority

[Mixed35Planar101.lean](../sims/Mixed35Planar101.lean) checks all 13 periodic profiles (degree 13..25), true matching-edge strip availability, and ten algebraic implications including necessity, interior vertices, subset obstruction and strict counterexample, 23 named declarations total. All passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; axiom reports only propext, Quot.sound, Classical.choice. It does not formalize the embedding/topology or probabilistic proof. [Interior graph diagnostic](../sims/mixed_full_agent101.py) constructs 93 literal connected planar graphs (d=20..50 for each E source), all passed exact degree/resource and planarity checks. Earlier cubic-quintic diagnostic adds 111 examples.

Related literature: Schmeichel-Hakimi, On Planar Graphical Degree Sequences, SIAM J. Appl. Math. 1977, DOI 10.1137/0132048 (abstract notes bounds on sums of largest degrees); Bar-Noy et al., Sparse Graphic Degree Sequences Have Planar Realizations, MFCS 2024; Zhang-Tian arXiv:2611.32060 (exact recognition and complexity). A bounded search found no explicit mixed-low cone or the subset capacity inequality, but full priority against the prior high-sum inequalities and recent paper remains unverified. No external novelty or original count claimed.
