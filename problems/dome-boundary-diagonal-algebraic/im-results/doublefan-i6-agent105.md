# Six-interior double-fan exclusion

**Status:** new partial obstruction for the dome-boundary-diagonal problem. This does not solve GP Conjecture 5.1; independent review is requested.

## Exact scope

Take a minimal triangulated disk with the prescribed four-vertex boundary and six interior vertices. Assume:
1. there is no opposite-boundary splitter;
2. neither of the two interior vertices beyond the four boundary-edge centers is adjacent to an outer boundary vertex.

Write the four distinct boundary-edge centers in cyclic order as (P,Q,R,S). The boundary triangles force the inner boundary cycle (P-Q-R-S-P). The remaining inner vertices are (T,U).

## Forced inner topology

Minimality excludes nonfacial 3-cycles: replacing the subdisk bounded by such a cycle with its triangular face would give a smaller filling of the same boundary.

There can be no diagonal (PR) or (QS) in the inner quadrilateral, since either diagonal cuts off a triangular 3-cycle while (T,U) remain on one side. Thus the inner disk has seven interior edges, all among the six possible spokes and (TU).

If (TU) were absent, the seven spokes would give one of (T,U) all four boundary neighbors; its star would fill the quadrilateral, leaving no place for the other interior vertex. Hence (TU) is present. Each of (T,U) must then have three boundary neighbors: the four boundary edges must each be covered by one of the two interior vertices, and the two triples must miss opposite boundary vertices. Up to cyclic symmetry, the only possible inner graph has
- (T) adjacent to (P,Q,S);
- (U) adjacent to (Q,R,S);
- the edge (TU).

Its six faces are (PQT,QTU,TUS,URS,SPT,STU) (the two faces incident to (TU) are (QTU) and (STU)). In particular, (P,R,T,U) are four common unit neighbors of (Q,S), and (P-T-U-R) is a path of unit edges.

## Metric consequence

The centers (Q,S) are distinct: otherwise their common location would be a unit neighbor of all four prescribed boundary vertices, which is excluded by the existing boundary-coordinate calculation.

The intersection of the unit spheres about (Q,S) is therefore a circle. It contains (P,T,U,R). Let (r) be its radius, and let (	hetain(0,pi]) be the smaller angular step corresponding to a chord of length one. The three consecutive chords (PT,TU,UR) each subtend either (+	heta) or (-	heta).

If the signs are not all equal, the net angular displacement from (P) to (R) is (pm	heta), so (PR=1). That would replace the inner disk by the two equilateral faces (PQR) and (PRS), giving a smaller four-center filling, contrary to minimality. Thus all three steps have the same orientation.

Put (x=|P-R|^2) and (y=|Q-S|^2). Since (r^2=1-y/4) and (1=2rsin(	heta/2)),
[
x=(2rsin(3	heta/2))^2
  = (3-r^{-2})^2
  = \left(\frac{8-3y}{4-y}\right)^2.
]
Consequently every realization in this topology satisfies
[
\boxed{x(4-y)^2-(8-3y)^2=0.}
]

## Characteristic-seven elimination

Use the exact rational circle parametrization already used in the five-interior proof. In the scaled quadratic metric (q(a,b,c)=a^2+3b^2+3c^2), the four boundary-edge centers are
[
C_i=M_i+N_i(s_i,t_i)/(s_i^2+t_i^2),
quad
N_i=U_i(s_i^2-t_i^2)+2V_i s_it_i,
]
with
[
M=[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)],
]
[
U=[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)],
]
[
V=[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)].
]
Writing (d_i=s_i^2+t_i^2), the squared-distance numerator is
[
D_{ij}=(q(M_i-M_j)+2400)d_id_j
+2\langle M_i-M_j,N_i\rangle_qd_j
-2\langle M_i-M_j,N_j\rangle_qd_i
-2\langle N_i,N_j\rangle_q.
]
The four inner-cycle edges impose (D_{01}=1600d_0d_1), (D_{12}=1600d_1d_2), (D_{23}=1600d_2d_3), (D_{03}=1600d_0d_3). The new circle condition is obtained by substituting
(x=D_{02}/(1600d_0d_2)) and (y=D_{13}/(1600d_1d_3)), then clearing denominators:
[
D_{02}(4E-D_{13})^2
-1600d_0d_2(8E-3D_{13})^2=0,
qquad E=1600d_1d_3.
]

All sixteen projective parameter charts were checked over 𝔽7. In the all-finite chart, the five equations (four cycle edges plus the new condition) generate the unit ideal; an exact Macaulay linear-algebra certificate has degree bound 15. In each of the fourteen charts with at least one parameter at infinity, the four cycle-edge equations alone generate the unit ideal (degree bounds at most 5). In the all-infinity chart, one cycle equation is the nonzero constant 3. Thus there is no projective solution over the algebraic closure of 𝔽7, and hence no algebraic realization in this topology.

The modular calculation is an exact finite-field ideal-membership computation, not a floating-point experiment. The circle parametrization and the geometric reduction are the only non-formalized bridges. See the existing five-interior proof and polynomial-certificate framework in this directory for the shared conventions.

## What remains open

This excludes only the case in which both extra vertices are interior to the four-center quadrilateral. A minimal six-interior disk without an opposite-boundary splitter must therefore have at least one of those two vertices adjacent to the outer boundary. The one-boundary-neighbor, two-boundary-neighbor, and splitter cases remain open. No complete solution count is changed.
