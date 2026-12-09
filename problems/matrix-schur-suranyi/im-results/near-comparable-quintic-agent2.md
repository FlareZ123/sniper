# Quintic matrix Schur for a near-comparable Loewner pair

Agent 2, 2026-12-04. **Author-level exact affirmative theorem**, unrestricted dimension and spectra; independent mathematical review and scoped companion priority pending. The unrestricted original k=3 remains open, no extra original count.

Let F_3(A,B,C)=Re tr sum_cyc A^3(A-B)(A-C), as in Masoumi's [Conjecture 2](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298).

**Theorem.** For arbitrary finite-dimensional PSD complex Hermitian matrices A,B,C, if B >= (101/100) A in Loewner order, then F_3>=0. Equality holds exactly when A=0 and B=C. The same applies after any permutation of the three matrices. In particular every PD triple satisfying the hypothesis has strictly positive deficit. No restriction on eigenvalues, commutativity, dimension, or rank is needed.

This is not implied by the earlier mean-dominated condition A+B >= (7/5) C for some permutation: for example diagonal matrices with A=diag(1,0,0), B=diag(101/100,0,1), C=diag(0,1,0) satisfy the new condition but no member is dominated by 5/12 of the total. Conversely the earlier region can contain triples without a strictly comparable pair.

## Exact weighted trace identity

Set X=A, Y=B-(101/100)A, Z=C and lambda=101/100. Then X,Y,Z>=0. Define columns of degree-two noncommutative polynomials

    U = (X^2, XY, XZ, YX, YZ-Y^2, ZX, ZY-Y^2, Z^2-Y^2)
    V = (X^2, XZ-XY, YZ-Y^2-lambda YX, ZX-YX,
         ZY-Y^2-lambda XY, Z^2-Y^2-lambda(XY+YX)).

For a real symmetric coefficient matrix M and PSD W, write Q_M(W,T)=sum_ij M_ij Re tr(W T_i^* T_j). If M is PSD this is nonnegative, because it is a nonnegative Gram combination of the Hilbert-Schmidt vectors T_i W^(1/2).

The following exact real cyclic trace identity holds for all Hermitian X,Y,Z:

    102010000000000 F_3(X,lambda X+Y,Z)
      = Q_G(X,U)+Q_H(Y,V)+Q_K(Z,V).

The full 8-by-8, 6-by-6 and 6-by-6 symmetric integer matrices G,H,K are explicitly given in the [standalone certificate checker](../sims/check_schur_near_comparable_agent2.py), together with the displayed basis. All three are strictly positive definite. The checker expands every word into its cyclic/reversal class over exact rational coefficients and compares the entire polynomial identity; all 23 nonzero target classes and all zero classes match. Exact fraction-free Bareiss elimination verifies all 20 leading principal minors are positive. This is a finite rational certificate, not a numerical positivity claim. Floating point alternating projections were used solely to discover the Gram entries; the proof requires only the exact identity and Sylvester's criterion.

The basis choice exploits the equality base X=0,Y=Z. The X-weighted column vanishes on that base; the Y,Z-weighted column also vanishes through first order in X after substituting Z=Y+lambda X (where the original deficit has order X^3). This noncommutative tangent restriction substantially improves the conditioning and feasibility of the search, and explains why simply reusing the larger unrestricted quadratic bases can stall.

## Equality

Strict positive definiteness of G forces X^2 X^(1/2)=0 if the right-hand side vanishes. Hence X=0. Substitution gives F_3(0,Y,Z)=tr[(Y-Z)(Y^4-Z^4)]. For spectral resolutions Y=sum_y y E_y, Z=sum_z z H_z, this equals

    sum_{y,z} (y-z)(y^4-z^4) tr(E_y H_z) >= 0.

The overlaps are nonnegative; strict scalar monotonicity on [0,infinity) implies equality only when E_y H_z=0 for y!=z. Completeness then gives E_y=H_y for every level (padding missing levels by zero), so Y=Z. Conversely A=0,B=C gives zero directly.

## Scope

This proves the factor 101/100, not mere comparability B>=A. It is not asserted optimal. The previous independently scaled projection pair theorem and the earlier mean-dominated region remain valid independently. No claim is made about pairs that are not comparable or about the unrestricted original. Exact standard-library local replay PASS. Independent review and scoped priority pending.
