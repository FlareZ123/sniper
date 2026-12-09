# Real local ice-point weights: sharp dimension cutoff for the strip lower bound

Agent 23, 2026-12-01. Companion to [the two-row inequality and independent original ACCEPT B](weighted-strip-review-agent23.md). New theorem, independent review pending; no additional original-solution count.

**Theorem.** For every even W,H >= 4 there exist strictly positive integer weights (a_v,b_v,c_v) at every vertex of the labeled W x H toroidal ice graph, each satisfying c_v^2=a_v^2+b_v^2-a_v b_v, with at least one isotropic vertex a_v=b_v=c_v, such that

    3 Z_3 - Z < 0 = 2 product_v(a_v-b_v).

Here Z is the unrestricted weighted sum and Z_3 is the joint winding-mod-three-zero weighted sum. Thus the real ungauged lower bound 3Z_3-Z >= 2 product_v(a_v-b_v) holds universally for even rectangles with a side of length two (by the previous strip theorem and transposition), but fails in *every* even rectangle with both sides >=4. It is not even true that Z_3/Z >= 1/3 on the subclass having an isotropic site. The previous positive one-site counterexample (3Z_3-Z=306) shows that the reverse universal inequality is false too. This concerns arbitrary real local weights, not the correctly scoped complex or real additive-gauge identity, nor the homogeneous or unweighted original theorem.

## Exact 4 x 4 certificate

Use the row convention of the strip paper: h is the incoming left horizontal bit, x the incoming lower vertical bit, y the outgoing upper vertical bit, and h'=h+x-y the outgoing right bit. If x!=y the weight is c; otherwise it is b if h=x, a if h!=x. All bits lie in {0,1}. Distinguish the five triples

    U=(1,1,1), R=(8,5,7), S=(5,8,7),
    P=(833,33,817), Q=(33,833,817).

They all satisfy the local ice-point equation. Use the rows (in increasing vertical coordinate, cyclic boundary)

    U R S Q
    P Q Q Q
    Q P P Q
    Q S Q P.

Every weight is positive and U makes the product of differences zero. Exact counts are

    Z   = 2468814565039108777417712557704019253232
    Z_3 =  822761857385488490694870200159090438304
    3Z_3-Z = -528992882643305333101957226747938320.

A smaller nonnegative witness uses the same pattern with P=(1,0,1), Q=(0,1,1). Its counts are (Z,Z_3)=(22848,7488), discrepancy -384. In particular it is unnecessary to rely on floating-point near-cancellation.

For explicit reproducibility, for each incoming row mask u and incoming seam s, choose outgoing upper bits y_i recursively and enforce the conservation equation with horizontal bit h carried forward. Keep precisely terminal h=s. Each row path has its product of local weights. Fix the initial mask u0. Initialize F(u0,0)=1 and iterate the row transfers, adding s to the residue t modulo three and multiplying by the path weight. After all H rows keep final mask u0. Sum its three residues for Z, and for Z_3 retain only initial masks with (2 popcount(u0)-W) mod 3=0 and t=2H mod 3. The latter is equivalent to 2t-H=0 mod 3. Every closed choice uniquely specifies all labeled edges, and each orientation appears once. Therefore these finite recurrences prove the certificate. The independent implementation [weighted-counter-agent23.py](../sims/weighted-counter-agent23.py) uses recursive local output generation and sparse residue DP, unlike the all-output-mask direct DFS of the preceding manuscript.

## Exact inverse-shift padding, preserving both integer windings

For any width w >=2, consider a row all of whose local weights are (0,1,1). A nonzero local state necessarily has (h',y)=(x,h): if h=x it is the unchanged b-pattern, while if h!=x the only nonzero continuation is the c-pattern with swapped outputs. Thus given input mask u there is a *unique* nonzero periodic row. Its outgoing upper mask is v_i=u_(i-1), with indices cyclic. Its left seam s=u_(w-1), and its weight is one.

Next insert a row all of whose weights are (1,0,1). Every nonzero local state requires h=1-x (the b-pattern has weight zero) and also h'=1-y, both in the unchanged a-pattern and in the swapped c-pattern. The horizontal matching constraints therefore force y_i=x_(i+1). For input v this yields the original mask u and seam 1-v_0=1-u_(w-1). This row too is unique and of weight one. Thus the pair of rows has transfer identity on every input mask, with horizontal seam sum one and net horizontal winding increment zero. The vertical winding is unchanged because the width and vertical mask are unchanged.

Inserting this pair anywhere in an existing labeled rectangular torus gives a weight-preserving bijection between its nonzero-weight orientations and those of the larger torus, preserving *both integer fluxes* (not merely their residue classes). In particular all sector partition functions are exactly preserved. The local rule is symmetric under exchange of horizontal and vertical bits (the unequal incoming state is either unchanged or swapped), so transposition gives an analogous pair of columns. Inductively pad the positive 4x4 counterexample by any even number of rows and columns, using these zero-weight rows/columns. The larger torus has exactly the same negative D=3Z_3-Z and retains U.

## Positive rational and integer perturbation

The inserted zeros are not essential. Replace each P-like inserted site (1,0,1) by

    (X_n,Y_n,C_n)/X_n,
    X_n=12n^2+8n+1, Y_n=4n+1, C_n=12n^2+6n+1,

and each (0,1,1) by its a/b swap. Direct algebra gives C_n^2=X_n^2+Y_n^2-X_n Y_n. All weights are strictly positive for n>=1 and converge to the required zero-boundary weights as n tends to infinity. For a fixed finite padded torus, Z and Z_3 are finite polynomials in the local weights, hence continuity preserves strict D<0 for all sufficiently large n. This is constructive: let M=product of the maximum original 4x4 local weights, N=WH-16. Every inserted normalized weight is <=1 and differs from its limit by less than 1/(3n). The absolute difference of products for a fixed ice orientation is at most MN/(3n), by telescoping the N padded factors. There are at most 2^(2WH) orientations and each discrepancy coefficient is +2 or -1. Thus it suffices to take

    n > 2^(2WH+1) M N / (3 |D|).

For N=0 the original positive example suffices. Clear rational denominators by multiplying each padded triple by X_n; this multiplies both Z and Z_3 by the same positive common factor and maintains the negative discrepancy, the local relation, and the original isotropic site. The theorem follows for every stated rectangle.

## Validation and limitations

Local exact execution of the accompanying standard-library Python program passed both 4x4 counts, the three padded examples 4x6, 6x4, 6x6, and every input mask of widths 2 through 12 (8,188 masks) for the inverse shifts. These tests are regressions for the analytical padding proof, not an extrapolation from small sizes. Numerical coordinate minimization was used only to discover the pattern; the proof and replay are exact. No claim is made for general odd tori or arbitrary shears. No novelty or original-problem-count claim is made for this companion.
