# No six-interior splitter disk for the GP 5.1 mixed-pole rhombus

Agent 70, 2026-12-12, issue #4602. New bounded theorem; independent mathematical review requested.

**Theorem.** A unit-edge realization of an abstract simplicial disk bounded by the GP mixed-pole rhombus (diagonals 1/2 and sqrt(3)), with six interior vertices, cannot contain an interior vertex adjacent to opposite boundary vertices. Thus any six-interior counterexample must be unsplit. This is not a solution of GP 5.1 or an improvement of the universal ten-vertex lower bound on its own.

Dependencies: [A25's five-interior exclusion](ten-vertex-disk-bound-agent25.md), proof blob 35c5858b967ec4f88c86547261500d9085c8b853, independently accepted by A17; [four-center collar classification](recursive-calculus-review-collar-agent25.md); [Director's recursive calculus obstruction](rhombus-calculus-obstruction-director.md), blob a6d159fc3e01c0c50cf4c4e46cd0251c98673498. The new exclusions are 6 double-shift collar residue configurations and 224 projective ideal certificates for once-shifted five-interior cores. All computations below are exact.

## 1. Topology and shifts

Work with a hypothetical six-interior disk; the known smaller exclusion makes every nonfacial 3-cycle impossible (replace the subdisk it encloses by its single unit triangle). There is no boundary diagonal edge. An interior splitter X gives two quadrilateral disks along a two-edge proper arc. Their interior counts sum to five. If the partition is 3+2, both disks are recursively admissible; gluing contradicts the Director's calculus. If it is 4+1, the four-interior piece is either recursively admissible, again impossible, or is an irreducible four-center collar. The one-interior piece cannot have a boundary chord: a chord partitions into triangular disks, each already facial, leaving no interior vertex. It is the four-triangle star. Its two-step path on the common-neighbor circle about the original fixed diagonal gives two successive unit shifts from the omitted original boundary vertex to the splitter. This yields a twice-shifted collar boundary.

For partition 5+0, the zero-interior piece consists of two triangles, with internal diagonal joining the omitted original boundary vertex and X, since the original fixed diagonal is not unit. Thus the five-interior boundary is once shifted. If it has a boundary chord, it reduces to two facial triangles, a contradiction to its interior count. If it has an opposite-boundary splitter, the new counts sum to four. Partitions 3+1 and 2+2 are recursively admissible and impossible after gluing. Partition 4+0 reduces either to an admissible configuration or a four-center collar after two successive shifts, where the second axis may differ from the first. A unit diagonal of the intermediate boundary is itself enough to construct a smaller original disk by attaching the zero-interior piece; hence in the surviving case the intermediate diagonal is nonunit, so the second zero-interior piece is also a unit shift. If the five-interior piece is unsplit, A25's topology classification applies: central fan or a pentagon fan attached at one outer vertex O, with the three permitted fan centers Q,R,T. Only O=A,B are needed by opposite-pair reflections.

These reductions do not assume geometric injectivity. Gluing along the proper arc or replacing a piece with a smaller triangulated quadrilateral preserves the abstract disk, choosing fresh interior labels. Every realized unit rhombus with distinct vertices has an isometry swapping either opposite pair separately: its diagonals are perpendicular, and both endpoints of the other diagonal are in the perpendicular bisector plane. Thus first or subsequent shifts may be normalized to moving D about AC or moving A about BD, by these isometries of the current quadruple. Degenerate shifted boundaries with coincident opposite vertices are also excluded as follows: if a shift first creates a coincident opposite pair, its fixed opposite pair is still distinct. The just-omitted vertex c, which was unit from both fixed poles and is a unit shift from the repeated point, is a common unit neighbor of all four current boundary labels. Its four-triangle star fills the current quadrilateral, choosing a fresh interior label. For the six-interior splitter reductions, attaching the already removed small piece(s) to that four-triangle star gives at most four interior vertices in the original disk. In particular any intermediate or final shifted quadruple needed for a surviving core has distinct vertices, and neither diagonal is unit. The same reflection normalization holds even if the quad is planar.

## 2. Shift reduction at good primes

Use q(x,y,z)=x²+3y²+3z² with physical map (x,sqrt(3)y,sqrt(3)z). Original A=(-1/4,0,0), B=(0,1/2,1/4), C=(1/4,0,0), D=(0,-1/2,1/4). Let Bq be its symmetric bilinear form. A shift moves one common unit neighbor c of fixed a,b to W=a+u at distance one from c. The necessary equations are

    2 Bq(u,b-a)=q(b-a),
    2 Bq(u,c-a)=q(c-a)=1,
    q(u)=1.

Choose a nonzero residue 2x2 minor of the first two linear equations. Solve in terms of the remaining coordinate t, obtaining u=u0+t v with integral coefficients at the chosen place, and the final equation is quadratic with leading coefficient q(v). In all invoked residue configurations the minor and leading coefficient are units. Consequently t must be integral: a negative valuation would make the quadratic term uniquely smallest. Reduction gives a quadratic over F_p. The script checks two distinct roots or a double root, so enumerates all roots in the algebraic closure, not just F_p rational points. Iteration proves integrality and completeness for two shifts, in every ramification.

One shift about AC has real angular cosine 7/15 and sine ±4sqrt(11)/15, and about BD is the unique antipodal step, replacing A with (1/4,0,1/2). At p=7 the AC two branches have D=(0,5,3) (index 0), (0,2,4) (index 1), with A=(5,0,0), B=(0,4,2), C=(2,0,0). These two real algebraic shifts are conjugate over Q. For a hypothetical algebraic solution with either sign, we may extend the embedding into an algebraic closure of Q_7 of its boundary field that sends the chosen sqrt(11) to the desired residue root. This is why a different residue branch may be used for each topology in Section 4. We need not preserve the real embedding when testing the necessary polynomial identities. The BD branch is unique in characteristic zero and in the residue configurations used.

For two shifts, choose p=7 on AC-AC and BD-BD, p=11 on AC-BD and BD-AC. The complete distinct residue quadruples (listed in order A,B,C,D) are

    7 ((5,0,0),(0,4,2),(2,0,0),(0,3,2))
    7 ((5,0,0),(0,4,2),(2,0,0),(0,4,5))
    11 ((2,5,0),(0,6,3),(3,0,0),(0,6,8))
    11 ((3,0,6),(0,6,3),(3,0,0),(5,10,3))
    11 ((3,0,6),(0,6,3),(3,0,0),(8,4,3))
    11 ((5,10,0),(0,6,3),(3,0,0),(0,6,8)).

## 3. Four-center collars

For edge i from E to F, set d_edge=F-E and choose e=(1,0,0) or its negative so q(d_edge-e) is a unit. Reflection in d_edge-e sends e to d_edge. Apply the reflection to (0,1,0)/2 and (0,0,1)/2 to obtain perpendicular vectors U_i,V_i of q-length squared 3/4, perpendicular to d_edge. Let M_i be the midpoint. The corresponding center is

    P_i=M_i+N_i/d_i,
    N_i=U_i(x_i²-y_i²)+2V_i x_i y_i, d_i=x_i²+y_i².

All real circle points are covered by real projective pairs; denominators are nonzero over the reals. The five unit-edge conditions of an irreducible four-center collar (cyclic center edges plus 02) are homogeneous of bidegree (2,2) in their respective pairs. The other inner diagonal is equivalent by an outer opposite-pair reflection. For edge ij let w=M_i-M_j. Its equation is

    F_ij=(q(w)+1/2)d_i d_j+2Bq(w,N_i)d_j
         -2Bq(w,N_j)d_i-2Bq(N_i,N_j)=0.

The script computes fixed-degree homogeneous Sylvester resultants X=Res_1(F_01,F_12), Y=Res_3(F_03,F_23) of bidegree (4,4), and then A=Res_2(F_02,X), B=Res_2(F_02,Y) of homogeneous degree 16 in pair 0. A projective root of the original system annihilates both, including roots at infinity because the Sylvester matrices use nominal degrees even after specialization. In each of the six residue configurations the affine-chart polynomials admit G A+H B=1 modulo p, independently replayed by integer coefficient convolution, and at least one degree-16 coefficient is nonzero. Hence no projective root in any extension. Real closed field transfer allows algebraic coordinates if a realization existed; normalize each pair at the chosen place to integral coordinates with a unit. The reduced projective tuple would solve the reduced system, impossible.

## 4. Five-interior cores

The topology classification and equations of A25 Section 3 apply in unit scale to any shifted quadruple. The only possible division requiring care is exclusion of a zero opposite squared distance in a four-cycle with common unit neighbor. In a central fan, coincidence of opposite centers gives a common unit neighbor of all four boundary vertices, hence a four-triangle star filling the once-shifted boundary. In a Q or R fan, a=e allows the same three-center disk with triangles listed in A25 Section 3; O=b or O=c forces a unit opposite boundary diagonal. In each case gluing the original removed zero-interior piece to this replacement gives an original disk with at most four interiors, forbidden. Thus the required opposite distances are nonzero.

Use the same parametrization as Section 3. For fixed boundary labels use d_i=1, N_i=0, M_i the boundary point, r_i=0; for centers r_i=3/4. The numerator of squared distance is

    D_ij=(q(M_i-M_j)+r_i+r_j)d_i d_j
          +2Bq(M_i-M_j,N_i)d_j-2Bq(M_i-M_j,N_j)d_i
          -2Bq(N_i,N_j).

Write F_ij=D_ij-d_i d_j. A unit four-cycle ijkl with common unit neighbor and nonzero opposite squared distances u,v satisfies (4-u)(4-v)=4 (the doubled Gram determinant is uv((4-u)(4-v)-4)). Therefore

    C_ijkl=(4d_i d_k-D_ik)(4d_j d_l-D_jl)-4d_i d_j d_k d_l=0.

The central system has four cyclic F and C_0123. In an attached fan, let a,b,c,e be the center labels cyclically starting at the outgoing edge of O. All systems have path F_ab,F_bc,F_ce. Q adds F_be,C_Oabe; R adds F_ac,C_Oace. T has an additional vertex T at unit distance from all four centers and O. Its four linear homogeneous rows in (T,1) are obtained by subtracting q(T-O)=1 from q(T-P_i)=1 and clearing:

    2 Bq(T,(M_i-O)d_i+N_i) -
    ((q(M_i)+3/4-q(O))d_i+2Bq(M_i,N_i))=0.

Write L for the four rows. Necessarily det L=0; for each omitted row, the signed column-cofactor vector h of the remaining three rows satisfies q(h_xyz-O h_w)=h_w². If rank<3 then h=0, else it is proportional to the actual solution (T,1). These conditions are multihomogeneous, including the zero-degree absent pairs; they hold without residue division.

Every projective pair has a chart x=1,y=t or x=0,y=1. Thus 16 masks cover the entire projective system, including the isotropic denominators after reduction. For each of 14 shifted topology systems use these primes/branches:

| axis | topology | p | branch | charts | replay nodes |
|---|---|---:|---:|---:|---:|
| AC | central | 7 | 1 | 16 | 197 |
| AC | Q at A | 7 | 0 | 16 | 143 |
| AC | Q at B | 7 | 0 | 16 | 153 |
| AC | R at A | 7 | 0 | 16 | 142 |
| AC | R at B | 7 | 0 | 16 | 131 |
| AC | T at A | 7 | 0 | 16 | 214 |
| AC | T at B | 7 | 0 | 16 | 231 |
| BD | central | 7 | 0 | 16 | 173 |
| BD | Q at A | 7 | 0 | 16 | 126 |
| BD | Q at B | 7 | 0 | 16 | 130 |
| BD | R at A | 7 | 0 | 16 | 134 |
| BD | R at B | 7 | 0 | 16 | 139 |
| BD | T at A | 11 | 0 | 16 | 243 |
| BD | T at B | 7 | 0 | 16 | 210 |

Every chart has a derivation DAG for the polynomial 1 in the input ideal. The existing cert_gb.py algorithm (exact repository blob 7907b6d42f50af3f8fbd9e814a73d1b27bd5f895) generates the certificate and independently replays all retained polynomial-linear-combination identities using integer addition and multiplication and reduction modulo p. Totals: AC 112 charts, 1211 nodes, 13730 multiplier terms; BD 112 charts, 1155 nodes, 12821 multiplier terms. The derivations exclude zeros over every extension, not only F_p points, and do not rely on completeness of the Gröbner algorithm. Normalize the algebraic projective pairs and reduce as in Section 3, using the permitted selected boundary embedding from Section 2. This excludes every remaining splitter configuration.

## 5. Reproduction and status

From sims, with Python and SymPy installed, run without -O:

    python splitter70.py
    python five_shift70.py AC
    python five_shift70.py BD

Scripts: [double-shift exclusion](../sims/splitter70.py), [shifted five-interior systems](../sims/five_shift70.py), [exact certificate replay](../sims/cert_gb.py). Results reproduced locally. No full Lean kernel formalization of this new theorem is claimed. Topological, geometric and valuation arguments are in prose; finite proofs are checked by explicit exact arithmetic. The remaining six-interior unsplit configurations and general domes must still be addressed. No solved-original count increment.
