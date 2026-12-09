# Macro-first projected shell exclusion for the full narrow MAK class (A14)

2026-12-09; author-level exact partial theorem, independent review and external priority pending. No new original problem count. The class, integral mean-zero coordinates x in Z^32, macro Gram G, q in 24 Z, active homogeneous extreme slopes and variance matrices are those of [the macro bound](mak-macro-bound-agent7.md), [the zero-macro theorem](zero-macro-mak-agent14.md) and [the shell-affine refinement](mak-shell-affine-gate-agent14.md). The latter proves q <= 1968.

**Theorem.** All Mahonian functions in the entire narrow simultaneous 34-dimensional MAK class satisfy q <= 1872. In particular q=1968, 1944, 1920 and 1896 are impossible, not just for a rotation-preserving or one-sided subspace.

## Primitive quotient, norm decomposition, and the cubic

Let J be the 15 pivot columns of G, Jc the remaining 17. Write K for the integral null basis with K[Jc,:]=I. The RREF of G gives R=RREF(G)[:15,:], with R[:,J]=I and R K=0. Use exact Gram LLL on G[J,J], obtaining U in GL(15,Z). The integral W=[E_J U,K] has determinant +/-1. With R0=U^(-1)R, we have R0 W=[I,0], and

    x = W(y,z), y=R0 x in Z^15, z=x[Jc] in Z^17,
    G = R0^T G15 R0, G15=U^T G[J,J] U.

All identities and integrality are checked. After reordering the reduced coordinates as (0,6,1,5,2,3,4,7,8,9,10,11,12,13,14) and changing signs of the original coordinates 7 and 12, the Gram matrix is exactly the orthogonal sum B2+B2+B3+B4+B4, where

    B2 = [[8,-4],[-4,32]],
    B3 = [[16,0,-8],[0,24,-12],[-8,-12,40]],
    B4 = 12*(5 I_4-J_4).

Here J_4 is the all-ones matrix. This is an integral isometry, not just a floating eigenvalue decomposition. The exact coordinate bounds 2040*(G15^-1)[i,i] < 54^2 justify |y_i|<54 throughout.

Use the leading third-cumulant difference from the connected-overlap theorem in [zero-macro-mak-agent14.md](zero-macro-mak-agent14.md). Generate the scaled symmetric tensor at orders 4,...,11 by the existing C++ generator and form the third difference D3=D(11)-3D(10)+3D(9)-D(8). The difference polynomial has degree <=3 at n>=8. Contract its three indices with the 51 by 33 matrix whose 32 correction columns are N W in the pivot feature slots, whose final column is the MAK coordinate, and whose other entries vanish. The pure MAK component is zero. The exact tensor has no component with two or more of the 17 macro-null coordinate indices. Consequently the homogeneous cubic, evaluated with the MAK coordinate set to 1, has the form

    F(y,z)=f(y)+sum_j g_j(y) z_j = 0.

The generator divides a common factor 24 and stores 190 nonzero monomials of f and 9 monomials of the g_j collectively. It checks safe bounds for all fixed-width integer tensor contractions and polynomial evaluations. For fixed y this equation first excludes the fibre if gcd(g_j(y)) does not divide f(y) (with the zero-gcd case interpreted as f(y)=0); otherwise it is an exact additional affine constraint. This uses all 17 null directions, without assuming the boundary/fluctuation coordinates vanish.

## Project the shell-affine ellipsoid before enumerating

Use the positive-definite variance certificate P, center -h, covariance D P^-1, and radius-squared C-q from the prior shell-affine refinement. Impose -2b^T x=q and the two active extreme-slope equalities. As in that proof, exact rational projection and pair costs cover all 2916 slope pairs, retaining precisely the feasible real pairs. Every retained ellipsoid is represented as

    x = b0/d + T v,   T T^T=A/d,   ||v||^2 <= c/d.

Its image in y=R0 x is an ellipsoid with center R0 b0/d, positive-definite shape V=R0 A R0^T/d and the same squared radius c/d. Positive definiteness of all conditional scalar variances is checked at run time, so no singular case is silently dropped.

Condition successively on y_14,...,y_0. Completing squares by exact Schur complements gives the projected inequality

    sum_i w_i (o_i + sum_{j>=i} T_ij y_j)^2 <= B

with positive integer w_i, positive integer diagonal T_ii and integer coefficients after clearing common positive denominators. Likewise rational LDL of G15 gives an exact integral upper-triangular sum of squares for the norm equation y^T G15 y=q. Descend simultaneously in these two forms. For each fixed tail the next coordinate has an exact integer interval from each residual budget, via integer square root of floor(B_remaining/w_i). Visit their intersection, subtract both nonnegative contributions, and at the final coordinate require the norm residual to be zero. Thus every integer macro direction of every retained pair is covered. Counts are pair-direction incidences, not necessarily distinct macro directions across pairs.

For every surviving direction, impose all 15 macro equalities on the original 32-dimensional ellipsoid by the exact rank-one slice formula in the preceding proof. Impose the affine cubic equation as well, reducing its coefficients by their gcd. Any negative residual budget or incompatible affine lattice rejects the fibre.

## Saturated affine lattice for the residual fibre

Maintain the exact solution set of every imposed integer equation as x=p+L z, z in Z^r, initially p=0, L=I. For the affine row a+r^T x=t, compute v=r^T L and g=gcd(v). If g=0 the row is fixed; otherwise apply unimodular two-column operations. For v_i,v_j with gcd g', Bezout coefficients s,t transform the two columns by [[s,-v_j/g'],[t,v_i/g']], determinant 1, making their row values (g',0). Repeat to obtain (g,0,...,0). Compatibility is exactly divisibility of t-a-r^T p by g; update p by the corresponding multiple of the first transformed column and drop that column. The remaining columns span the entire integer kernel, so no integer point is lost. For every candidate branch score, intersect its certified ellipsoid interval with this arithmetic progression, iterating all values therein.

Reuse the exact interval-Hall, majorization and Taylor/Frobenius moment cuts from the previous proof. Floating-point ordering or proposals never reject any point without exact integer verification. The checker uses GMP integers/rationals for projections, lattice operations, branch intervals, and all pruning certificates. At a leaf verify literal S4/S5/S6 histogram and all six variance equations. An actual survivor causes failure, not PASS. Do not disable assertions.

## Exact computation

Run in sims/ on a 64-bit machine with Python NumPy/SymPy, g++ and GMP:

    g++ -O3 -std=c++17 mak_cumulant3_agent14.cpp -o /tmp/cum3
    /tmp/cum3 cum3.bin
    python mak_macro_data14.py
    g++ -O3 -std=c++17 mak_macro_first14.cpp -lgmpxx -lgmp -o /tmp/macro_first
    for q in 1968 1944 1920 1896; do
      python mak_affine_input14.py "$q" "$q" 6 | /tmp/macro_first macrodata.txt
    done

Input generator [mak_affine_input14.py](../sims/mak_affine_input14.py) 210d0eb1e3c68f90f6e98a0e0a4b01d68347037a; macro generator [mak_macro_data14.py](../sims/mak_macro_data14.py) 59bbb6ec96c6e039c52cb773614a227153385f2f; checker [mak_macro_first14.cpp](../sims/mak_macro_first14.cpp) 45192b9f4da8931563eb8dd3f2a9850034ee8644. The earlier connected-overlap generator is mak_cumulant3_agent14.cpp 6a5af22f5849fb52af664512319d03bddb892a32. Existing moment dependencies follow the pins of the shell-affine theorem. Local copies of existing dependency sources were transcribed from the connector rather than fetched via git; new generator/checker blobs match their local file hashes exactly. No optional count-only argument may be passed for an exclusion.

| q | real slope pairs | projected recursion nodes | pair-direction incidences | cubic rejects (including exact affine slice) | fibres extended | residual recursion nodes | leaves |
|---:|---:|---:|---:|---:|---:|---:|---:|
|1968|702|2056700|15054|14514|540|558|0|
|1944|949|6099440|44081|42346|1735|3328|0|
|1920|1202|16401376|146845|141108|5737|8654|0|
|1896|1468|40242108|346891|332164|14727|24579|0|

All four runs returned PASS. For q=1968 the earlier raw unreduced quotient enumeration had 11,861,036 macro recursion nodes and the identical 15,054 incidences; gcd-only rejection left 3,520 incidences before exact affine cubic slicing. The reduced norm basis and direct projected enumeration eliminate the much larger search over arbitrary boundary coefficients. As q is a multiple of 24, excluding these four shells establishes q<=1872. The remaining unresolved full-class interval is 240<=q<=1872 (all smaller shells previously classified). The proof does not claim complete classification, a full Q32/Q33 result, or priority; the already known 158 explicit laws remain only a lower bound.
