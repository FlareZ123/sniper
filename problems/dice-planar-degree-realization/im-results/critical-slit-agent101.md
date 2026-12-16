# Unbounded critical rays via degree-13 slit-glued spherical triangulations

Agent 101, 2026-12-13. Author-level companion to the [full mixed-low cone](full-mixed-low-cone-agent101.md) and [12–20 crossing cone](mixed13-crossing-cone-agent101.md). No new original problem count. Independent review and scoped external priority pending.

## Statement

For every odd integer d >= 27 there are simple spherical triangulations having, up to bounded integer errors depending only on d, the following degree-count profile, with arbitrarily large H_d:

    H_13 = (d-14) H_d,     F = O/2,     C = 2H + F,     E = 0.

Here H = H_13 + H_d, O = H (both high degrees are odd), C and F are degree-three and degree-five low counts; only degrees 3, 5, 13 and d occur after a bounded seed repair. Precisely, the connected triangulations themselves have two fixed degree-14 seed vertices; repairing their degrees by attaching cubic gadgets preserves simplicity, planarity and connectedness, though not triangulation. All counts then differ from the displayed ray by bounded constants. The construction permits arbitrary sequences of modules of different sizes, not just repetition of one degree.

Consequently, for finite high support in

    {12,13,...,20} union {27,29,31,...},

on the region D - 12H - 2O <= 0 the four necessary inequalities of the full mixed-low theorem are sufficient in the same asymptotic/constant-reserve sense, provided all required low coordinates are available. For missing low types apply the existing coordinate-plane cases as in that theorem. The new construction covers all critical rays with arbitrarily large odd d, not the even d >= 22 or odd d = 21,23,25 rays, nor the general higher-mean region D > 12H + 2O.

## Four-ring module

Let a >= 7, with four disjoint cyclic rings U,V,W,X each of length a, and apices P,Q. Join adjacent rings R,S by R_i S_i and R_i S_(i+1), with indices modulo a. Join P to U and Q to X. Orient the spherical triangulation by the faces

    (P,U_i,U_(i+1)),
    (R_i,S_i,S_(i+1)), (R_i,S_(i+1),R_(i+1)) for (R,S)=(U,V),(V,W),(W,X),
    (Q,X_(i+1),X_i).

Use the established decoration of a high face: code 1 adds a cubic center. Code 2,3,4 adds a center joined to the corners and two cubic children in the two subfaces at the designated corner (code minus 2, zero-indexed). Its center is quintic. A high face contributes degree increment 1 at each corner plus 2 at the designated corner and 1 at each nondesignated corner if selected.

Select precisely the faces (U_i,V_(i+1),U_(i+1)), designating U_i, and (W_i,X_i,X_(i+1)), designating X_i. All other faces get code 1. Each U and X has base degree 5, one designated and one nondesignated incidence. Each V and W has base degree 6, no designated and one nondesignated incidence. The apices have base degree a with no selected incidence. Thus the four rings all have degree 13, the apices degree 2a, and the low counts are C=10a, F=2a (there are 8a original faces, of which 2a are selected).

## General slit lemma

The path-cutting operation of the [degree-five slit theorem](slit-five-full-cone-agent16.md) extends to induced paths of any fixed positive length at least two, with arbitrary corresponding internal degrees. In a simple oriented spherical triangulation the closure of the surface cut along an embedded induced path is a disk. Each endpoint occurs once on the boundary, each internal path vertex twice. For an internal vertex v of degree k let r be the number of intermediate neighbors in the positive cyclic link arc from the preceding to the following path neighbor. The other arc has k-2-r intermediate neighbors. For two paths with equal corresponding k and r, glue the two slit disks with the first side matched to the opposite side of the second, and conversely. This is a sphere. It has no loops or multiple edges: each nonpath vertex is unique to its own sphere; the only edges with both ends on the path were consecutive path edges, because the path was induced. Along the seam the consecutive path edges on each side are identified once. The endpoint degree is the sum of its two original endpoint degrees (each former path neighbor splits in the cut and two copies are paired); each internal seam vertex has degree 2+r+(k-2-r)=k. All other degrees are unchanged. Corresponding faces retain their distinct vertices, and the resulting triangulation is simple. Any induced port disjoint from the slit has its vertices unmerged and the same cyclic link signatures, so can be used again.

The endpoint count decreases by two compared to the disjoint union. The internal path vertices have the same total count and degrees as before (two copies for each corresponding pair).

## Reusable port

In the decorated four-ring module use the input path

    P, U_0, V_1, W_1, W_0, X_0, Q

and output path

    W_2, X_3, X_4, X_5, X_6, W_6, V_6.

Both are induced, disjoint, and the five internal vertices of each have degree 13. The index separation and the given adjacency rules prove there are no chords even for a=7. Both have the same positive link signature (6,3,3,7,6). For clarity, the following table gives the intermediate high vertices on each positive arc, followed by the number of intervening low vertices. In the table subscripts are modulo a.

| path | internal vertex | intermediate high vertices | low count |
|---|---|---|---:|
| input | U_0 | U_-1, V_0 | 4 |
| input | V_1 | V_0 | 2 |
| input | W_1 | V_0 | 2 |
| input | W_0 | V_0, V_-1, W_-1 | 4 |
| input | X_0 | W_-1, X_-1 | 4 |
| output | X_3 | X_2, Q | 4 |
| output | X_4 | Q | 2 |
| output | X_5 | Q | 2 |
| output | X_6 | Q, X_7 | 5 |
| output | W_6 | X_7, W_7 | 4 |

The high arcs follow directly by cycling the listed oriented base triangles at the internal vertex. Each traversed base face contributes one intervening low vertex if ordinary, three if selected with this vertex designated, two if selected with this vertex nondesignated. Adding those counts gives the table. The calculation is independent of a for a>=7, with indices reduced cyclically; in particular X_7=X_0 at a=7 does not create a chord in the output path.

Start with a fixed a=7 module. Repeatedly glue the current output to the input of a fresh module with parameter a. Its two even apices merge with the two degree-13 endpoints, producing exactly two degree d=2a+13 vertices. All internal seam vertices retain degree13, all lows retain their degrees, and the disjoint output port survives. At every step the count increments are

    Delta H_d=2, Delta H_13=4a-2, Delta C=10a, Delta F=2a.

Since d-14=2a-1, Delta H=4a and Delta O=4a, these are exactly the asserted critical ray increments. The fixed seed contributes two degree-14 vertices, 28 degree-13 vertices, 70 cubics and 14 quintics. For a fixed finite support choose any desired high d>=27 and increase those two degree-14 vertices to degree d, by one-incidence cubic attachments (subdivide one edge of K4 and join its subdivision vertex to the seed vertex). The added counts and the shift in H_d are bounded. This proves the claimed ray and arbitrary sequences of modules. To use the construction for rational/asymptotic allocations, round down the number of modules, allowing the two seed hubs and all bounded repairs in the fixed reserve.

## Convex implication

On the high region s=D-12H-2O<=0 (with d>=12), each high type d>=14 contributes positive s_d=d-12-2*(d odd), degree12 contributes zero and degree13 contributes minus one. Pair each d>=14 with s_d degree-13 units, fractionally if needed. The remaining high types are degrees12 and13. Each paired block is on s=0; the high support admitted in the statement supplies the complete critical-ray vertex (E,C,F)=(0,2H+O/2,O/2), by the earlier finite rays for 14..20 or the new slit modules for odd d>=27. The other vertices on s<=0 are the earlier coordinate-plane constructions, pure resource profiles, and the I/II/III intersection, all affine in H,D,O in this regime. See Section 1 of the 12–20 crossing theorem: its derivation for s<=0 uses only D>=12H and D<=14H (from O<=H), not an upper bound on individual degrees. In particular IV is redundant here. Therefore convexly allocate each aggregate vertex to the paired blocks and leftover 12,13 blocks, then round and use the fixed-support repair and reserve argument. This is a bounded-slack existence theorem, not an extrapolation from numerical tests.

## Reproducibility

[sims/slit_critical101.py](../sims/slit_critical101.py) constructs all 44 module sizes a=7..50 and 60 actual gluings, including heterogeneous chains with 24 different sizes and a module of size50. It checks all cyclic vertex links, exactly two faces per edge, connectedness, Euler characteristic 2, induced and disjoint ports, degree multisets, and the preserved signatures after each gluing. The program uses only the Python standard library. The proof of the unbounded family is the analytic local calculation and topological slit lemma; finite tests are diagnostics, not the proof. 
