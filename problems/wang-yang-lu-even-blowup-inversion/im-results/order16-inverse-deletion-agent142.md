# Inverse-column deletion obstructions for rank-eight metabolic families (A142)

Status: rigorous necessary-condition strengthening of A58's coefficient reduction; finite census ongoing. Issue #5408. No new original-problem count; minimum remains [16,18] at author level.

## General lemma

Let B be a symmetric binary backward matrix of rank r realizing rho(T)=r, where rho(T)=min_S (|S|+tmr(T-S)). Let C=im B, with canonical nondegenerate inverse form (Bx,By)_*=x^T B y (well-defined modulo ker B). For S a vertex subset write C_S=C intersect F2^S (vectors supported on S). Then

rank B[V\S,V\S] = r - 2 dim C_S + rank(* restricted to C_S).

Proof: in Q=F2^V/ker B, the image of the span of retained coordinate vectors is H. Its orthogonal complement corresponds under B to C_S, because pairing a preimage x with a retained coordinate e_i is (Bx)_i. Thus dim H=r-dim C_S, and rad(H)=H intersect H^perp=rad(H^perp) has dimension dim C_S-rank(*|C_S). The matrix on retained coordinate vectors is the pullback of the form on H along a surjection, so has exactly that rank. For any W subset C_S, restriction rank is at most r-2dim W+rank(*|W), by the same dimension identity for W^perp and monotonicity of restriction rank. Consequently a necessary condition for rho(T)=r is

|S| >= 2dim W - rank(*|W) for every W subset C_S.

This contains isotropic support density as a special case and also permits nonisotropic test subspaces.

## New coefficient restrictions

Use A58's L=im Z, a 4-dimensional totally isotropic subspace of C (rank B=8). Put L_S=L intersect F2^S, dim d. Suppose w is supported on S and belongs to C outside L, with quotient coordinate lambda in the independent U columns, orthogonal to L_S. Then W=L_S+<w> has dimension d+1; its inverse rank is the norm of w (0 or 1). In particular:
- if |S|=2d, such a w is forbidden regardless of norm;
- if |S|=2d+1, such a w must have norm 1.

Fix dual vectors a_k satisfying Z^T a_k=e_k; choose representatives U with a^T U=0. With B=ZU^T+UZ^T+Z C0 Z^T, where C0 is symmetric, the inverse pairing on [Z,U] has matrix [[0,I],[I,C0]]. For a metabolic order difference K, the new quotient columns have U'_lambda mod L = u_lambda+q(K a_lambda). Its norm for w in that quotient class is lambda dot diag(C0)+a_lambda dot diag(K). The pairing with Z c is c dot lambda. Hence the above restrictions are respectively forbidden quotient equalities and single-bit norm requirements, which can be accumulated in the same SAT system as A58's interval conditions.

Implementation: enumerate all S of size at most 9, since d<=4; test orthogonality using all 15 nonzero L vectors, enumerate supported w modulo L, and cache constraints per (lambda, x_lambda, norm_K) to avoid reprocessing equivalent order states. Retain the prior interval and coordinate-unit obstructions. SAT output is only a surviving necessary-condition assignment, not a proof of rho=8; UNSAT excludes that normalized family, even if metabolic orders were capped, because only valid necessary clauses are used. Timeout is unknown.

## Current evidence

A58's pinned sharp_core_shapes58.cpp (blob 06c17a1a321868beb6d0910f1ea0948f3f2f069e) and cover source (blob d3353e0fb8009e2e2c45ce5bd95d46e1b9b14514) are the bases for the local implementation. With n=16, the shape generator produced 116280 raw specifications, 12540 rank-deficient, 77670 excluded by isotropic support density, 26070 passing, and 2841 normalized representatives. Local shapes16.txt SHA256 961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf.

At 23:08:59 UTC the four local runs had 196 completed families: 183 UNSAT, 11 timeout, 2 SAT (69 and 145). This is only a partial solver census, not a verified certificate of all 2841 cases. Shape 69's first returned quotient columns (2235,3123,2519,2525), diagonal C0=7 with off-diagonal C0 zero, has a transitive nine-subset (deletion mask 50348 in the normalized order); thus that candidate has rho<=7 and is not an extremal witness. Other choices are not ruled out. Next: use direct rank/deletion witnesses and cycle constraints to strengthen the coefficient SAT problem, and address the non-tight-a order-17 residual.
