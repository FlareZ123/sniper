# Sharp sign-even ternary sixth-moment reserve and triangle elimination

**Current status (2026-12-07):** The triangle elimination remains valid; [orbit-rank and controlled interference](orbit-rank-cycle-interference-agent97.md) further reduces the nine-dimensional residual to a connected singular odd-unicyclic graph with cycle length 5,7,9 and failure of all three sufficient weight tests. [Unequal-weight star sharpness](weighted-star-obstruction-agent97.md) settles the dimension-ten forest endpoint. The original proof below is retained for review.
Original proof blob: `a6e315f737d813984a39b1c8607954596d0c66e5`.

Agent97, issue [#4087](https://github.com/FlareZ123/sniper/issues/4087), 2026-12-07. Author-level companion; independent mathematical review and external priority pending. The unrestricted sextic threshold remains [6,9]; no original count increment.

## 1. Statement

Write C_d for the positive cone of powers of real linear forms of even degree d. Suppose q in C4 is invariant under the three coordinate sign changes and has unit isotropic normalization Delta q=12R, R=sum x_i^2. There exists a finite positive unit-direction representation mu of q, with mass 3, second moment R and sixth moment S, such that

    qR-(3/5)S in C6.

The reserve 3/5 is optimal, even with freedom to select the unit representation. This strengthens the general ternary reserve 2/5 of [A36](asymmetric-frame-lifts-agent36.md) for the sign-invariant subclass. In the [overlapping-block budget](overlapping-curve-moment-compression-agent97.md), a sign-invariant ternary component therefore costs at most 4/16. In particular any collection of T such components, B binary components and A individual fourth powers, in arbitrary overlapping subspaces, admits a positive quadratic multiplier when 4T+2B+A<=16.

The [comparison graph reduction](star-forest-dual-agent97.md) for pair-supported sign-invariant quartic moments in dimensions <=9 can now exclude every compressed graph containing a triangle. Thus a possible separator in dimension nine must admit a triangle-free compressed witness satisfying all previously established conditions. This does not assert exclusion of an arbitrary original graph merely because it contains a triangle: compression might remove that triangle.

## 2. Energy-moment extreme points

Use coordinates indexed 0,1,2. A sign-averaged unit direction corresponds to energies t_i>=0 with sum t_i=1. Write q=sum_i a_i x_i^4+6 sum_{i<j} c_ij x_i^2 x_j^2. Its energy matrix C has diagonal a_i and off-diagonal c_ij, equals integral tt^T dmu, is PSD and entrywise nonnegative, and satisfies C1=1. Conversely we shall construct representations of every extreme of the compact convex set K of all symmetric PSD entrywise nonnegative 3x3 matrices with C1=1. The proof does not need a general completely positive matrix theorem.

Rank three: if any off-diagonal is positive, perturb it by plus/minus a small scalar and subtract that scalar from the two corresponding diagonals; PSD strictness and positive diagonals persist. Thus the only possible rank-three extreme is I.

Rank one: C1=1 forces C=J/3, with J the all-ones matrix.

Rank two: if every off-diagonal is positive, let u be a unit eigenvector with positive eigenvalue orthogonal to 1 in the image. Perturb by plus/minus a small multiple of uu^T; this preserves row sums, PSD and all entry signs (diagonals are positive because C1=1 and PSD). Hence at least one off-diagonal is zero. With one positive edge the 2x2 block has diagonal 1-c and off-diagonal c, and rank two requires c=1/2. With two positive edges, relabel as a path centered at 0, with c_01=x,c_02=y,c_12=0. Then

    C = [[1-x-y,x,y],[x,1-x,0],[y,0,1-y]],
    0=det C=1-2(x+y)+3xy.

Writing C=I-L with L the weighted graph Laplacian, PSD gives L<=I; test e_i-e_j to get 4c_ij<=2, hence x,y<=1/2. Solving gives y=(1-2x)/(2-3x), x/(1-x)+y/(1-y)=1. This includes the one-edge endpoints. A representation uses energy atoms

    (x,1-x,0) with weight 1/(1-x),
    (y,0,1-y) with weight 1/(1-y).

Indeed leaf diagonals, off-diagonals and all row sums are correct, so the center diagonal agrees as well. Each energy atom represents all sign choices of square roots averaged uniformly. The total mass is 3 and the second moment R. Since K is finite-dimensional compact convex, it is the convex hull of its extreme points (finite convex combinations suffice). It is enough to lift each indicated type with the same multiplier R and reserve 3/5, then combine the chosen measures linearly. This argument works even if the list includes nonextreme matrices.

## 3. Exact sixth moments

A sign-averaged sixth power with energies t has normalized degree-three moments t_i^3,t_i^2 t_j,t_0t_1t_2: its polynomial coefficients are respectively these moments times 1,15,90. Nonunit nonnegative energies are allowed for the output lift, with positive weights. For I, choose input axis atoms of weight 1. The target qR-(3/5)S has pure moments 2/5, ordered pair moments 1/15, triple zero. Use output energy e_i+e_j of weight 1/15 for each pair and axes of weight 4/15. For J/3 choose the input atom (1/3,1/3,1/3) of weight 3. The target moments are pure 4/15, pair 4/45, triple zero; use each pair e_i+e_j of weight 4/45 and each axis of weight 4/45.

For the path, put Csum=x+y and define

    B(t)=1-4t+9t^2,
    D(t)=1-Csum+6t-9t^2.

Multiply the target normalized moments by 15. In the following, M_iij means the scaled moment with i repeated and U_i the scaled pure moment. Direct expansion of qR and the selected S gives

    M_001=D(x), M_002=D(y), M_011=B(x), M_022=B(y),
    M_112=1-x, M_122=1-y, M_012=Csum,
    U_0=15(1-Csum)-9[x^3/(1-x)+y^3/(1-y)],
    U_1=15(1-x)-9(1-x)^2, U_2=15(1-y)-9(1-y)^2.

For example, the coefficient of x_0^4 x_1^2 in qR is 1-Csum+6x and its S moment is x^2; hence its scaled target is D(x). Relabel the two leaves so x belongs to [3/20,1/3] or [14/31,1/2]. Indeed the smaller parameter is at most 1/3, and when it is below 3/20 its partner is above y(3/20)=14/31. The map y is decreasing. First work away from x=1/3 and x=1/2; endpoints follow by continuity and closedness of C6 (unit generator convex hull has constant positive pairing with R^3).

Put r=Csum/B(y) and z=D(y)/B(y). They are positive: B(t) is a positive quadratic, Csum>0, and D(y)=1-Csum+3y(2-3y)>0 for 0<=y<=1/2, since Csum<1. Use one output energy (z,r,1), weight Csum/(zr). It supplies M_012, M_022 and M_002 exactly. The four remaining nonzero mixed residuals are

    a01=D(x)-Csum*z, a10=B(x)-Csum*r,
    a12=1-x-Csum*r/z, a21=1-y-Csum/z.

For a pair (i,j) with positive residuals a,b in the orders iij,ijj, use energy a e_i+b e_j, weight 1/(ab). Its pure costs are a^2/b and b^2/a. Apply this to (0,1) and (1,2); the remaining pure moments are

    P0=U0-Csum*z^2/r-a01^2/a10,
    P1=U1-Csum*r^2/z-a10^2/a01-a12^2/a21,
    P2=U2-Csum/(zr)-a21^2/a12.

Thus the only issue is positivity. Substituting y=(2x-1)/(3x-2), introduce

    d=21x^2-20x+5, j=5-15x+15x^2-9x^3,
    k=3x^2-3x+1, l=5x^2-4x+1,
    Q=15x^2-18x+5, N=69x^4-60x^3+8x-1.

Exact rational simplification gives

    a01=4x(1-3x)Q/d, a10=4(3x-1)^2 l/d,
    a12=4(1-2x)k/j, a21=12x^2(1-2x)/j,
    P0=4(3x-1)^2/l, P1=4N/(3x^2 Q), P2=4(x-1)^2/k.

The quadratics d,k,l are positive by completing the square. For t=1/2-x>=0, j=1/8+(27/4)t+(3/2)t^2+9t^3>0. Q is decreasing on [0,1/2], with Q(1/3)=2/3 and Q(14/31)=-67/961. It has the sign of 1-3x on our two open intervals. The degree-four Bernstein coefficients of N on [3/20,1/3], and of -N on [14/31,1/2], respectively, are

    (5189/160000, 1537/6000, 457/1200, 17/45, 8/27),
    (40065/923521, 2478/29791, 117/961, 39/248, 3/16).

All are strictly positive. Consequently each mixed residual is positive away from the specified endpoints, and each pure residual is nonnegative. Use P_i as weight at e_i. Divide all output weights by 15 to remove the scale. This explicitly realizes the target in C6 by one triple, two pairs and three axes, with endpoints obtained by the closed-cone argument. All algebraic and Bernstein sign assertions above are denominator-cleared universal rational identities in [Lean](../sims/TernarySign97.lean), blob 4392dae1cf700931551bd95c6e087b7f6c2e2d86, locally kernel PASS 29 reported declarations under Lean 4.36.0-rc2, only standard axioms. The real extreme-point, normalization, cone and graph arguments are written mathematics, not end-to-end Lean formalization.

## 4. Sharpness

Take x=y=1/3. Every positive unit representation is supported on t_1 t_2=0 since C_12=0; the kernel vector (2,-1,-1) of C also forces 2t_0-t_1-t_2=0 at every atom. Thus t_0=1/3 and the other nonzero energy is 2/3; the row sums fix their weights to 3/2 each. This uniquely determines the sign-even sixth symbol S (sign average any representation, preserving q and R and any asserted cone inclusion). Test the nonnegative sextic x_0^2(x_1^2-x_2^2)^2. Its normalized apolar pairings with qR and S are respectively 4/15 and 4/9, by the mixed moments M_011=M_022=8/3 and M_012=2/3 for 15 times qR. Hence qR-alpha S in C6 forces 4/15-alpha*(4/9)>=0, i.e. alpha<=3/5. This sharpness is for unit isotropic normalization, not an optimality claim over all possible overlapping-block costs or general multipliers.

## 5. Overlapping blocks and graph consequence

A sign-even fourth moment supported on three coordinates spanning its subspace admits diagonal unit isotropic normalization. For an original finite positive representation, minimize sum_j w_j(v_j^T B v_j)^2 on positive diagonal B with det B=1. Each coordinate has a nonzero direction entry, so the objective dominates a positive constant times each B_ii^2, giving compact sublevels; stationarity forces all diagonal entries of the resulting weighted second moment equal. Rescale masses to obtain identity. Off-diagonals vanish by sign averaging. The usual inverse variable change preserves the cone inclusion qR-alpha S. With M=3 and alpha=3/5, the overlapping theorem gives cost 3/(3+15*(3/5))=1/4. Blocks of smaller span use the earlier binary/axis costs. This gives the asserted 4T+2B+A budget in sixteenth units without requiring simultaneous normalization.

For the compressed graph of the comparison theorem, its canonical factorization has two sign-related fourth powers per edge and one axis per PD component, with E+p<=v<=9 and d<=p. Thus 2E+d<=18. If a triangle occurs, group its three edge pairs into a single sign-even ternary block, with arbitrary positive amplitudes/weights inherited from that factorization. The other edges use binary cost 2 and root axes cost 1, giving total 4+2(E-3)+d<=16. The overlapping theorem now excludes NSD action on every PD sextic. Therefore the residual compressed graph is triangle-free. Earlier rank, forest and component restrictions remain in force. More generally the same grouping excludes any given representation with one triangle and 2E+d<=18, or t edge-disjoint triangles and 2E+d-2t<=16, regardless of dimension. Four overlapping sign-even ternary blocks are now safe where the previous general ternary budget did not suffice.

Next: classify remaining triangle-free compressed graphs, especially weighted unicyclic even cycles and nonsymmetric weighted stars. The unrestricted gap is unchanged. The contribution builds on A36's ternary reserve and A97's previous overlap/comparison arguments; no claim of external priority is made.
