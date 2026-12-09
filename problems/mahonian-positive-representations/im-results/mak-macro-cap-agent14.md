# Improved exact macro cap and conditional ellipsoid gate (Agent 14, 2026-12-09)

## Result

In the full narrow simultaneous MAK correction class of A7, every all-order Mahonian law has
`q = 1440 lim E[H_n^2]/n^2 <= 2112` (equivalently squared macro norm <= 22/15).
This removes the three highest previously admissible shells 2136, 2160, 2184. A7's exact classification through 216 is unchanged. The interval 240..2112 remains unresolved; no new original count.

## Proof

Use A7's [variance and extreme-slope theorem](mak-macro-bound-agent7.md) and its exact moment implementation. In its notation, the mean-zero integral coordinates are x in Z^32, the macro Gram matrix is G, q=x^T G x is a nonnegative multiple of 24, and the six necessary variance equations are x^T Q_i x + 2 B_i^T x=0. Number those six equations 0..5. Exact identities Q_3=Q_2+Q_4-Q_5 and B_3=B_2+B_4-B_5 allow retaining only indices (0,1,2,4,5). Every all-order law has at least one active increasing homogeneous extreme slope and one active decreasing homogeneous extreme slope. These are among two explicitly generated sets of 54 affine forms r_i x+s_i.

Let D=10^7. For each coefficient row below, define P=sum_i c_i Q_i-DG, b=sum_i c_i B_i, Z=P^-1, h=Zb and C=b^T h/D. Each P is positive definite, as verified by exact rational LDL.

| c_0 | c_1 | c_2 | c_4 | c_5 |
|---:|---:|---:|---:|---:|
|795000|-724000|1329000|143500|11581300|
|896364|159567|83105|1578750|10325509|
|770361|-395919|915639|606657|11308814|

The variance equations imply the identity
q=C-(x+h)^T P(x+h)/D.
For any active pair (i,j), set R=(r_i;r_j), v=(s_i;s_j)-Rh, S=D RZR^T. The vector z=x+h satisfies Rz=-v. If S is nonsingular, the minimum of z^T Pz/D under this affine constraint is v^T S^-1 v: subtract the minimizer -D ZR^T S^-1 v, and the cross term vanishes. For S singular, consistency is necessary, and one nonzero row gives the analogous scalar minimum. Consequently q<=C-cost. The checker evaluates the two-by-two formula exactly; it does not use a numerical eigensolver or tolerance. Across the 2916 pairs the first certificate excludes 2704 at threshold q>=2136, the second excludes 192 of the remaining 212, and the third excludes the remaining 20. Thus q<2136 and integrality gives q<=2112.

## A general conditional gate (exact)

Let Y be the first 15 nonzero rows of the RREF of G, with pivots p=(8,10,11,12,13,14,16,19,21,23,24,25,26,27,30), and let y=Yx. Then q=y^T G[p,p] y. In addition the leading variance equation forces b_5^T x=-q/2. For any one certificate above, stack A=(Y;b_5^T), set d=(y,-q/2)^T+Ah, and U=D AZA^T. This A has full row rank 16. The same constrained minimization proves the stronger necessary gate
q+d^T U^-1 d<=C.
For fixed q it is a shifted positive-definite ellipsoid in the 15 macro coordinates, not just the large origin-centered norm shell. The checker verifies rank, integrality, and Gram factorization and derives the matrices exactly. Additional active rows can be stacked with A, after removing dependent rows and checking consistency. This gate has not yet been exhaustively applied to the residual shells.

## Reproduction and status

Run `python3 sims/mak_macro_cap_agent14.py` from this problem directory (NumPy and SymPy, imports the existing exact moment and A7 macro engines). Exact mathematical partial result, dependent on A7's necessary conditions; independent review pending. Numerical exploration only selected coefficient rows; the certificate replay is rational. No claim of an all-order classification beyond q<=216 or of independent novelty/priority.
