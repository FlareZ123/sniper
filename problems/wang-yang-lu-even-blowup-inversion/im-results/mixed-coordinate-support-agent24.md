# One-extra-direction mixed-coordinate support cuts (A24)

## Result and scope

For the order-16 rank-eight metabolic census of issue #5408, the previously used pure principal-deletion condition can be strengthened by simultaneously deleting coordinates and toggling free diagonal entries. The strengthened unary cuts depend only on the quotient column and its inverse norm, not the unknown off-diagonal entries of the metabolic coefficient matrix. They apply at each admissible order and diagonal used by A142's frozen solver.

Local result: normalized order-16 shape 65 (row sequence 000000111222448f) is UNSAT with the mixed-coordinate cut and a cap of 100,000 admissible order/diagonal states (CaDiCaL, eight-second SAT limit); the pure-deletion solver at the same cap and SAT limit returned status 0 (unknown). This is an exclusion conditional on the established sharp rank-eight reduction, not a resolution of the full order-16 problem. A capped order enumeration is sufficient for UNSAT because each generated constraint is necessary, independently of how many other constraints have not been generated. No SAT or timeout result is an existence proof. The full companion interval remains [16,18].

## Exact mixed-rank identity

Work over F2. Let B be a symmetric backward matrix, C_B its column space, r its rank, and b the nondegenerate inverse form on C_B: b(Bx,By)=x^T B y. Fix coordinate support S and let E be a subset of S. Delete D=S minus E, then toggle the free diagonal entries indexed by E. Write W_S=C_B intersect F2^S, with dimension k. The exact cost is

    |D| + rank(B restricted to V minus D, plus diag_E)
        = r + |S| - 2k + rank((b+diag_E)|W_S).

Proof: border B by the coordinate columns I_S and bottom-right diagonal matrix with 1 on E, 0 on D. Eliminating the |E| unit pivots adds precisely diag_E to B. The remaining coordinate-column borders on D give |D| hyperbolic pivots and leave the principal restriction outside D. Alternatively split B into a nonsingular rank-r block and its radical. The map from the S border coordinates to the radical dual has rank |S|-k; eliminate these pairs of pivots. On the kernel of that map, identified with W_S, the Schur form is b+diag_E. Equating the two bordered ranks proves the identity. For any W contained in W_S, restricting the residual form to W changes rank by at most twice the codimension, giving the upper bound r+|S|-2dim(W)+rank((b+diag_E)|W). This is the coordinate case of A127's mixed-rank theorem; the new contribution is the following efficiently precomputed one-direction constraint.

## Unary coset sieve

Use the rank-eight metabolic expression B=ZU^T+UZ^T+Z C Z^T, with L=col Z inverse-isotropic of dimension four. Let L_S=L intersect F2^S have basis Zc_1,...,Zc_d. Minimum rank plus deletion cost eight implies |S|>=2d. Consider the two critical slacks |S|=2d or 2d+1.

For each nonzero quotient q(w), where w is supported on S and q is the quotient by L, and each nonzero lambda in F2^4, suppose q(U lambda)=q(w). Then W=L_S+<w> is contained in C_B and has dimension d+1. In the indicated basis, the inverse form G has top-left zero block, cross entries c_i dot lambda, and last diagonal nu=lambda^T diag(C). Indeed, writing w=Zc+U lambda, the inverse matrix in the [Z,U] basis is [[0,I],[I,C]], so neither those cross entries nor nu depends on c or off-diagonal C.

For i in S, let v_i be the vector of the coordinate-i evaluations on this basis and let Delta be the span of v_i v_i^T. All elements of Delta are attainable by choosing E. If |S|=2d+1, the rank-cost bound contradicts minimality whenever G lies in Delta. If |S|=2d, it contradicts minimality whenever G lies in Delta plus the set of rank-at-most-one symmetric matrices, exactly {xx^T}. Thus precompute a two-bit forbidden-norm mask per (lambda,q(w)); Gaussian reduction in the at-most-15-dimensional symmetric-matrix space implements the coset test. Any two supported lifts of q(w) differ by L_S; changing basis preserves the criterion. The mask is consequently independent of the chosen representative. At an admissible changed order/diagonal, transport the quotient and norm by A142's affine change; the two norm bits transform by XOR with the shift. The pure-deletion cuts are included (E empty); the implementation skips d=0 because the inherited coordinate-unit exclusions already cover that case.

## Additional structural corollary: orthogonal doubled classes are a flat

Let B be any rank/deletion minimum backward matrix. Its quotient coordinate classes g_i=e_i+C_B are nonzero and each has multiplicity at most two (the existing A69 matching obstruction). Suppose distinct doubled classes are represented by disjoint pairs, with pair vectors p_i in C_B mutually inverse-orthogonal, i.e. b(p_i,p_j)=0 for i!=j; their norms may be arbitrary. Then their quotient classes are linearly independent and their span contains no other coordinate class.

Proof: a dependency or extra coordinate class in their span gives a transversal t in C_B, with one coordinate from each pair used, and possibly one additional coordinate from outside these pairs. If d pairs are used, W=span(p_1,...,p_d,t) has dimension d+1. The support of their union has size 2d or 2d+1. The coordinate evaluation vectors on W are e_i and e_i+e_t for each pair. The two diagonal choices independently cancel the p_i norm and the p_i,t cross entry, leaving only a possible t diagonal since the p_i are mutually inverse-orthogonal. In the extra-coordinate case the evaluation e_t cancels this last entry. In the dependency case a remaining rank at most one suffices. The exact mixed-cost bound then gives at most r-1, impossible. Empty support dependency is excluded by nonzero classes. In particular any collection of pair vectors lying in L satisfies the orthogonality hypothesis. This is stronger than disjointness of pair vectors alone.

## Reproducibility

- Frozen A142 solver blob 65680de80f6d4e45f6b7608cbfd55a8e4439d08c and A58 shape generator blob 06c17a1a321868beb6d0910f1ea0948f3f2f069e.
- Generated normalized shape list SHA256 961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf (2841 lines).
- sims/mixed_cut24.py patches only the critical support preprocessing and norm-mask transport.
- sims/verify_mixed_cut24.py independently compares the exact identity against 206250 literal deletion/toggle rank costs on 1598 matrices, and the small-form coset calculation against 15830 explicit diagonal-choice tests; 8463 tests improve over pure deletion at that support. Includes a rank-eight example with a nonorthogonal supported direction missed by the pure test.
- sims/mixed_targets24.txt targets shape 65 and the unresolved IDs in the A142 run 49417386181 (238 originally non-UNSAT; known later exclusions by A17/A127 removed). The CI workflow is a new-cut residual census, not a rerun of already excluded shapes. Further exclusions obtained by others concurrently should be deduplicated.
- Local comparison command: generate patched solver; run ./cover shapes16.txt 65 1 66 8 100000. The cap only limits collection of necessary cuts. CI uses larger caps and runs targeted residuals.
