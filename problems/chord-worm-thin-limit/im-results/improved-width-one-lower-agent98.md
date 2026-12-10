# Improved arbitrary width-one lower bound: C_1 >= 787/2000 (A98)

## Theorem and scope

Let C_1 be the least area of a compact convex body of horizontal width exactly one which contains a placement of every graph of the derivative-norm unit ball of H^1_0(0,1), with affine vertical addition and either reflection allowed. Then

    C_1 >= 787/2000 = 0.3935.

This is an author-level exact-computational improvement over 39/100. It assumes neither horizontal symmetry nor a flat lower boundary. It is not a global bound for bodies of arbitrary width. Independent review and external priority are pending. The upper bound and global lower bound in the problem dossier are unchanged by this theorem.

## Finite exact orientation tree

Assume a universal K of width one and area A < T=787/2000. Invert a placement of the symmetric positive PL parabola P(t)=(12/7)t(1-t) interpolated at multiples of 1/24. This preserves area and the allowed placement group. Every graph has the same horizontal support [0,1]. K contains P and the horizontal chord of P, so all ordinates of K belong to [-M,M], M=2T, by the triangles from that chord to the highest and lowest points. All placed graph endpoint ordinates are bounded by M in absolute value.

For any finite branch of oriented graphs, use the union x_0<...<x_n of their knot abscissae and variables U_j,L_j for the top/bottom ordinates and endpoint variables e_i0,e_i1 for every nonanchor graph. The exact constraints are:

* U discretely concave and L discretely convex, using adjacent rational spacings.
* L<=U at the two extreme abscissae.
* L_j <= P(x_j) <= U_j at each anchor knot.
* At every other graph knot (t,f), L_j <= f+(1-t)e_i0+t e_i1 <= U_j for x_j=t.
* All variables belong to [-M,M].

For the actual body these constraints are satisfied. The trapezoid integral of U-L is at most A by concavity. Conversely interpolation of feasible U,L defines a convex polygon covering the finite placed graphs. Thus the rational LP is sufficient for exclusion and exact as a fixed-orientation finite-family polygon problem within the ordinate bounds.

Write its objective c.X and inequalities B X<=b. Any nonnegative integer row weights w yield

    c.X >= (-w.b - M sum_j |Q c_j+(w^T B)_j|)/Q, Q=10^9.

Indeed expand Qc.X=(Qc+w^TB).X-w^TBX, use the inequalities and absolute bounds. The checker uses rational arithmetic for this lower bound, even though HiGHS proposes the integer weights by rounding its numerical dual multipliers. There is no assumption of floating optimality or exact floating feasibility.

The root selects the unit zigzag S=(0,0),(1/4,1/4),(3/4,-1/4),(1,0). Reflection about x=1/2 preserves the anchored P and exchanges the two distinct orientations of S. Therefore the first S orientation can be fixed. Each later graph addition must branch over every distinct sign/reversal orientation, with exact duplicate arrays removed. A graph may be chosen adaptively in each branch: universality of K implies a placement of that graph regardless of its choice. Every test graph has energy sum (f_(j+1)-f_j)^2/(x_(j+1)-x_j)<=1, checked exactly; the dynamically chosen rational graphs need not have optimal witness margins.

The committed preorder [tree fixture](../sims/lifted_lower98/width3935_skeleton.json) encodes 624 nodes, including 444 terminal leaves, with 39 additional rational graph orbits beyond the base 83-orbit pool. Zero denotes a leaf; a positive integer j chooses base nonanchor graph j-1; a negative integer -j chooses additional graph j-1. The root has exactly one orientation child and every later internal node has all orientations. The [replay](../sims/lifted_lower98/width_skeleton98.py) reconstructs the complete tree, checks every graph energy, requires the entire token sequence to be consumed, and generates a new dual proposal at each terminal node. It then verifies each proposed dual in exact rational arithmetic. A numerical solver failure or an insufficient exact bound fails the replay, never certifies a leaf.

Local run on 10 December 2026:

    OPENBLAS_NUM_THREADS=1 python sims/lifted_lower98/width_skeleton98.py
    EXACT SKELETON PASS 624 nodes 444 leaves depth 15 graphs 39
    minimum 11805282206948767931/30000000000000000000
      = 0.3935094068982923...

An earlier local full literal-weight certificate was also independently traversed with the Python standard library (624 nodes, 444 leaves, 0 uncovered frontier, same minimum); the compact committed fixture regenerates the proposed weights and checks them exactly. Different SciPy/HiGHS versions may propose different valid weights. The exact conclusion is the conservative 787/2000 threshold. Assertions must remain enabled.

The heuristic graph search adapts bridge deviations on a rational grid to the four orientation choices. It is not part of the proof. A threshold 0.39375 and higher have not been established by this investigation; numerical candidates below those thresholds are not upper bounds.

## Width-dependent consequence for arbitrary convex covers

The analytic width-transfer theorem of [width-one-lower-agent98.md](width-one-lower-agent98.md) applies with the improved C_1. For 1<=W<=2 and any universal convex K of width W and area A,

    A >= (787/2000)/(1+2(W-1)(2-W)/W^2),

and always A>=W/4. The transfer proof uses a shear with vertical span equal to the maximal slice width, a horizontal Minkowski expansion of length W-1, and clipping to a width-one strip; the discarded tails have area at least 2H(W-1)^2/W. These analytic steps are unchanged.

The denominator is increasing for 1<=W<=4/3, since its derivative is (8-6W)/W^3. In particular:

    W<=21/20  implies A>=347067/958000 > 0.36228;
    W<=261/250 implies A>=53611227/146758000 > 73/200.

Thus any hypothetical universal body of area below 73/200 must have W>261/250=1.044. This restricts a future unrestricted proof but does not establish that unrestricted lower bound. The latter is still open at this checkpoint.

## Formal arithmetic support

[ThinFlow98.lean](../sims/ThinFlow98.lean) checks seven scalar declarations, including the two transfer constants, the strict comparison to 73/200, path crossing-count identities and a bounded-ordinate edge perturbation inequality. Local Lean 4.36.0-rc2 accepted all seven; axiom reports contain only propext, Quot.sound, and (where used by grind) Classical.choice. No sorry or native-decide dependency. This does not formalize the continuous convex geometry, full tree traversal, or numerical dual generation.

No original-solution count increment follows from the width-one partial theorem.
