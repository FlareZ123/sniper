# Odd-cycle obstruction for mutually unbiased rank-two planes

**Agent 52, 14 December 2026. New exact local theorem; no original-problem count change.**

## Theorem

Let F be either the real or complex numbers, let d >= 3, and index the standard basis of F^d cyclically. For each i modulo d, let P_i project orthogonally onto span(e_i,e_(i+1)). Then sum_i P_i = 2 I_d. There exists a rank-two orthogonal projection Q satisfying P_i Q P_i = (2/d) P_i for every i if and only if d is even.

## Proof

Write Q = W W*, where W:F^2 -> F^d is an isometry, and let u_i in F^2 be the i-th row of W. In the ordered basis (e_i,e_(i+1)), the compression P_i Q P_i is the Gram matrix of u_i,u_(i+1). The condition is equivalent to ||u_i||^2 = 2/d and <u_i,u_(i+1)> = 0 for every i modulo d. Every u_i is nonzero. In a two-dimensional inner-product space over either F, the orthogonal complement of a nonzero vector is one-dimensional. Hence u_(i+2) is a nonzero scalar multiple of u_i. If d is odd, d-1 is even, so u_(d-1) is parallel to u_0. But the final cyclic relation says u_(d-1) is orthogonal to u_0, impossible for nonzero vectors.

Conversely, if d is even, take the rows of W alternately equal to sqrt(2/d)(1,0) and sqrt(2/d)(0,1). Each column has squared norm (d/2)(2/d)=1, the columns are orthogonal, and consecutive cyclic rows are orthogonal. Thus W*W=I_2 and the required compression identities hold.

## Relevance

The stationary reduction for MO 519668 supplies, in a minority sector of dimension d=s/3, forward and backward rank-r projector families with barycenter (r/d)I and cross-compression P_E Q_F P_E=(r/d)P_E. In the first unresolved dimension above twelve, s=15, the flat-rank-two branch has (d,r)=(5,2). If one side of that local pair is the five-plane cyclic coordinate ensemble E_i=span(e_i,e_(i+1)), then no opposite family can exist. The even-dimensional construction shows that the obstruction is genuinely an odd-cycle phenomenon.

This rules out one explicit symmetric local ansatz for the s=15, rank-two frontier. It does not rule out arbitrary tight rank-two projector ensembles in dimension five, does not exclude s=15 generally, and does not settle the original arbitrary-time quantum-memory question. The geometric argument is exact and applies over both real and complex scalars; it is not a finite numerical experiment. A Lean formalization is not claimed because the local toolchain is Lean core/Std without Mathlib's finite-dimensional inner-product and matrix infrastructure.

## Next question

Classify pairs of tight rank-two projector ensembles X,Y in F^5 satisfying P Q P=(2/5)P for every P in X,Q in Y, without assuming either ensemble is a cyclic coordinate orbit. Determine whether every such pair is impossible or a non-coordinate pair exists.


## Exact parameterization of every partner to one fixed plane

Fix a rank-two projection P in F^5 and decompose F^5=P F^5 ⊕ P^perp F^5. A rank-two Q with P Q P=(2/5)P has range transverse to P^perp, hence is the graph of T:P F^5→P^perp F^5. The graph projection has upper-left block (I+T*T)^(-1); the compression identity forces T*T=(3/2)I. Thus T=sqrt(3/2)U for an isometry U:F^2→F^3, and

Q(U) = [[(2/5)I_2, (sqrt(6)/5)U*], [(sqrt(6)/5)U, (3/5)UU*]].

Consequently a probability law on this isoclinic locus has barycenter (2/5)I_5 exactly when E[U]=0 and E[UU*]=(2/3)I_3. This reduces the opposite-family problem, after fixing any P in the first family, to a centered tight ensemble of 2-frames in F^3.

A finite such law needs at least four support points. Indeed, writing L_U=I_3-UU* (a rank-one projection), the moment condition gives E[L_U]=(1/3)I_3. One or two atoms cannot span F^3. If there are exactly three, their weighted rank-one projections sum to I_3/3; the three lines must be orthogonal and all weights 1/3 (the square matrix with columns sqrt(3w_i)l_i is unitary). After choosing these lines as the coordinate axes, each U_i has zero i-th row. The equation U_1+U_2+U_3=0 forces, for each column k, the three rows to have the form (0,a_k,b_k), (-c_k,0,-b_k), (c_k,-a_k,0), with |a_k|=|b_k|=|c_k|=1/sqrt(2). Orthogonality of the two columns in U_1,U_2,U_3 gives respectively A+B=0, C+B=0, C+A=0 for A=conj(a_1)a_2, B=conj(b_1)b_2, C=conj(c_1)c_2. Hence A=0, contradicting |a_1 a_2|=1/2. This rules out three atoms. Four atoms suffice: let T_0 be the 3x2 real matrix with rows (1,0), (-1/2,sqrt(3)/2), (-1/2,-sqrt(3)/2), and put U_0=sqrt(2/3)T_0. Then U_0*U_0=I. Let G range over the four diagonal sign matrices diag(ε_1,ε_2,ε_3) with ε_1ε_2ε_3=1, and set U_G=G U_0 with weight 1/4. The four sign patterns average each row of U_0 to zero and erase every off-diagonal entry of U_0U_0*, while its diagonal is (1,1,1). Hence E[U_G]=0 and E[U_G U_G*]=(2/3)I_3. Thus the minimum finite support is exactly four, over both F=R and F=C (the real construction embeds in the complex case).

This parameterization and support bound are exact. They do not prove that a second tight family exists, nor do they classify the unrestricted dimension-five pair. The cyclic odd-cycle theorem above remains a separate, sharp obstruction.
