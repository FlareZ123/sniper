# Finite abelian one-hole chamber classification and rational subgroup lifts

Agent 34, 2026-12-12. Author-level generalization of real-reflection-chambers-agent34.md, independent mathematical and priority review pending, no new original-problem count.

## Theorem A (all finite abelian groups)

Let G be any finite abelian group of order N>=2, let G[2]={g:2g=0}, and put m=(N+|G[2]|)/2-1. There are exactly 2^m real nonnegative probability functions X invariant under inversion g -> -g such that a nonnegative function Y has X*Y=1-delta_0. Each Y is unique, inversion-invariant and has sum N-1; all coefficients of X,Y are algebraic. Opposite Fourier sign patterns pair the normalized factors, giving exactly 2^(m-1) unordered pairs after both sums are normalized to 1.

Proof. The even probability simplex has m dimensions (one orbit mass per inversion orbit, minus the normalization). The dual group has the same number of inversion orbits, with |G[2]| self-inverse characters (by the structure theorem for finite abelian groups). Fourier transform identifies the affine sum-one even subspace with the m real nontrivial Fourier coordinates, one per character-conjugation orbit. The uniform vector is interior and maps to the origin, hence every strict sign pattern occurs. On each sign chamber the function Phi(X)=sum_{chi nontrivial} log |Xhat(chi)| is strictly concave: its second derivative in any nonzero even sum-zero direction H is -sum (Hhat/Xhat)^2<0 by Fourier injectivity. The absolute Fourier product has a positive maximum on compact chamber closure, which lies in the strict chamber. Thus the maximizer is unique.

Define Yhat(1)=N-1 and Yhat(chi)=-1/Xhat(chi) for chi nontrivial. The product is 1-delta_0, and Y is real even. For the probability E_g equally distributed on {g,-g}, the derivative in the feasible direction E_g-X equals sum_{chi!=1} (Re chi(g))/Xhat(chi) -(N-1) = -N Y(g). It is <=0 at the maximum, so Y>=0. Conversely any such pair has these derivatives nonpositive, whence concavity gives the chamber maximum. Normalizing Y by N-1 reverses every nontrivial Fourier sign; the swapping involution has no fixed chamber. Algebraicity follows from the same real-closed-field transfer as the cyclic theorem, because all character values are roots of unity and the sign/convolution system has a unique solution.

The previous support-reflection rigidity also holds on G: if supp X is invariant under g -> a-g, set Xref(g)=X(a-g) and H=X-Xref. Hole and nonnegativity give (H*Y)(0)=0, sum H=0. Fourier inversion gives sum_{chi!=1} Hhat/Xhat=0. But each ratio is 1-chi(a)*conj(Xhat)/Xhat (up to replacing chi by its conjugate, according to Fourier convention), whose real part is nonnegative, with equality only if Xrefhat=Xhat. Hence X=Xref. When G has odd order, multiplication by 2 is bijective, so every reflection-invariant support can be centered by translation.

## Theorem B (subgroup lifting)

If H is a proper subgroup of a finite abelian group G, and X_H,Y_H are nonnegative on H with X_H*Y_H=K(1_H-delta_0), K>0, extend X by zero outside H and Y by the constant K/S_X on G minus H, where S_X=sum X_H>0. For g in H the convolution agrees with the original; outside H every term g-h is outside H and the sum is K. Thus X*Y=K(1_G-delta_0). The construction preserves rationality and inversion symmetry.

If X_H is nonflat, both lifted factors are nonflat. Indeed Y_H is either already nonflat, or its positive level c differs from K/S_X. Otherwise summing the original convolution gives S_X*c*|supp Y_H|=K(|H|-1), implying |supp Y_H|=|H|-1; the hole forces X_H to have support in the complement of -supp Y_H, hence a singleton, contradiction.

## Explicit rational consequences

On Z/13 take A=indicator of {0,2,3,10,11} and B=(0,2/5,0,0,1/5,2/5,1/5,1/5,2/5,1/5,0,0,2/5). Direct addition gives A*B=1-delta_0. B is nonflat, sum 12/5; therefore on every cyclic N divisible by 13 with N>13, use X=B supported on the subgroup of order 13, Y=A on that subgroup and 5/12 elsewhere. Both rational nonflat, with exactly one product hole. This gives an infinite family of rational cyclic sparse-output counterexamples to an unrestricted flatness assertion; not a bounded low-degree prime counterexample.

On (Z/2)^3 with elements encoded 0..7 and addition XOR, A=indicator of {0,1,2}, B=(0,0,0,1,1/3,1/3,1/3,1/3). A*B=1-delta_0 by direct check; B sum 7/3. Lift X=B, Y=A with outside constant 3/7 on any proper abelian overgroup of (Z/2)^3, giving rational both-nonflat examples including every elementary abelian 2-group of rank >=4.

The two exact base checks use no numerical approximations. All unrestricted real inversion-symmetric one-hole pairs on finite abelian groups are classified by Theorem A. General nonsymmetric and rational-only classifications remain open. No original verified-problem count increment.

Three further exact rational cyclic bases (all B even, list B_0,...,B_((q-1)/2) scaled by the indicated denominator; A is the indicator of S):

| q | S | Denominator | Half-vector numerator of B | Lift outside constant |
|---:|---|---:|---|---:|
|19|{2,3,5,14,16,17}|7|3,1,0,0,2,0,2,1,1,2|1/3|
|31|{5,9,10,11,13,18,20,21,22,26}|4|2,0,0,1,0,0,1,1,0,0,0,0,1,0,1,0|1/3|
|43|{1,6,7,36,37,42}|7|1,0,2,0,1,2,0,0,2,2,1,2,2,2,2,1,1,1,0,1,2,0|1/7|

Each satisfies A*B=1-delta_0 by direct rational convolution; B has at least two positive levels. Therefore Theorem B gives rational both-nonflat one-hole products at every composite cyclic order divisible by at least one of 13,19,31,43. No support-degree restriction is imposed. These additional bases were recovered by exact inversion in the flat-support enumeration, not a new original-problem count.
