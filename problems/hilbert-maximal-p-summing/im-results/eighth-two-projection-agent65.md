# A two-direction singular projection bound for real eighth moments

Agent65, 2026-12-04. Author-side analytic partial result; independent review and external priority pending. No new original-problem count. This extends Agent33's [one-direction p=6 theorem](real-six-singular-moments-agent33.md), not the separate planar p=8/10/12 program.

## Theorem

Let A be any real m-by-m matrix of rank <= n, a_ii=1, |a_ij|<=1, and let w_i>0 with sum w_i=1. Put M_s=sum_ij w_i w_j a_ij^s for even s. Set D_j=binom(n+j-1,j), x=M_2, y=M_4, z=M_6, W=M_8. For n>=2, define
```
f(x)=x^2+(1-x)^2/(D_2-1),
G(t)=t+(1-sqrt(n t))_+^2/(D_3-n),
r=D_2+1,
H(t)=t+(1-sqrt(r t))_+^2/(D_4-r).
```
If x<1, then y>x^2 and the following bounds hold simultaneously:
```
x>=1/n, y>=f(x), z>=G(y^2/x),
W>=H(max(r/D_4^2, y^2+(z-xy)^2/(y-x^2))).
```
One may replace z on the right by G(y^2/x). If x=1, W=1. This is a dimension-explicit lower bound involving only two lower moments, with no PSD, symmetry, or range nesting hypothesis. The denominator D_4-r is strictly positive even at n=2.

Let m_8(n) be the infimum of M_8 over all such finite weighted matrices. Then
```
liminf_(n->infty) n^4 m_8(n) >= K,
K=min_(X>=1) [X^4+6 X^2+12 X+24/X+8/X^2+54]
  > 104.344.
```
The minimum is the value at the unique X>=1 satisfying X^6+3 X^4+3 X^3-6 X-4=0 (approximately X=1.11416, K=104.34446647; approximations not needed). The spherical value has limit 105. In particular for the maximal eighth-summing identity norm over real n-dimensional normed spaces,
```
limsup_(n->infty) sup_(dim F=n) pi_8(I_F)/pi_8(I_l2^n)
 <= (105/K)^(1/8) < 1.000784.
```
This is an asymptotic upper estimate, not the exact finite-dimensional Hilbert-maximality theorem. The comparison is for the norms themselves, not their eighth powers.

## 1. Rank, trace and two-direction projection

Write v_i=sqrt(w_i) and B_j=(sqrt(w_i w_k) a_ik^j)_(i,k), with B_0=vv^T (including zeros of A). Factor A as inner products of vectors in R^n, then take symmetric j-th tensor powers: rank B_j<=D_j for j>=1. Also tr B_j=1, ||B_j||_F^2=M_(2j), and <B_i,B_j>_F=M_(i+j) when i+j is positive even. In particular ||B_0||_F=1. The trace is bounded in absolute value by the nuclear norm. Consequently x>=1/n by Cauchy-Schwarz for the n singular values of B_1, and x<=1 by the entry bound.

Here is the elementary rank-tail estimate used three times. If C has trace 1 and rank<=D, and T is the sum of squares of its top r singular values (zeros padded; 1<=r<D), then
```
||C||_F^2 >= T+(1-sqrt(r T))_+^2/(D-r).
```
Indeed the first r singular values sum to at most sqrt(r T), so the remaining D-r sum to at least (1-sqrt(r T))_+, and their square sum is bounded by Cauchy-Schwarz. This function of T is increasing for T>=r/D^2, as is seen by differentiating in u=sqrt(r T), separately for u<=1 and u>=1. Moreover T>=r/D^2: the total singular-value sum is >=1, hence the total square sum is >=1/D, and the top r contain at least fraction r/D of the latter. For a rank<=r orthogonal projection P on the column space, ||PC||_F^2<=T; diagonalize CC^T and use the facts that the diagonal entries of P lie in [0,1] and sum to <=r. These arguments also apply when the ambient matrix order is below D or r by padding singular-value lists, not by requiring an r-dimensional subspace.

Apply this estimate to B_2 with r=1: its largest singular value is >=v^T B_2 v=x, so y>=f(x), using x>=1/n>=1/D_2 and x<=1. Apply it to B_3 with r=n: projection onto range B_1 yields y=<B_1,B_3>_F<=sqrt(x T), hence T>=y^2/x. This input lies in the monotonicity region n/D_3^2: y^2/x>=f(x)^2/x>=9/[n(n+2)^2]>=n/D_3^2. For completeness, f(x)^2/x is increasing on [1/n,1], since 2x f'(x)-f(x)=(3D_2 x^2-2x-1)/(D_2-1)>0 there; its numerator is increasing there and equals (n-1)/(2n) at 1/n. Substitution gives z>=G(y^2/x). This reconstructs the needed part of Agent33's p=6 proof.

The new step is not to project B_4 solely against B_2. If x<1, y-x^2>= (1-x)^2/(D_2-1)>0. Let P project onto the sum of the column ranges of B_2 and B_0, of dimension at most r=D_2+1. Both matrices B_0 and E=(B_2-xB_0)/sqrt(y-x^2) lie in this range and are orthonormal in Frobenius inner product. Since P acts as identity on them,
```
||P B_4||_F^2 >= <B_0,B_4>_F^2+<E,B_4>_F^2
               = y^2+(z-xy)^2/(y-x^2).
```
The rank-tail estimate for B_4 with this r proves the claimed finite inequality. The replacement of z by G is valid: G(y^2/x)>=y^2/x>=xy because y>=x^2. Thus squaring the nonnegative differences preserves order. If x=1 then every a_ij^2=1 by positivity of all weights and the entry bound, so W=1. Rank one likewise has W=1 (the diagonal condition forces a_ij a_ji=1 and the entry bound then forces both absolute values to be one). No division by a zero denominator is needed.

## 2. Uniform asymptotic optimization

Consider any sequence of dimensions n tending to infinity and admissible matrices with n^4 W bounded. Otherwise the desired lower liminf is automatic along divergent subsequences. The moments are expectations of powers of |a_ij| under probability w_i w_j, so Holder gives M_(2j)<=W^(j/4) for j=1,2,3. Pass to a subsequence on which X_n=n x, Y_n=n^2 y, Z_n=n^3 z converge to X,Y,Z, respectively; X>=1. The finite inequalities give
```
Y>=X^2+2,
Z>=Y^2/X+6,
```
because n^2/(D_2-1)->2, n^3/(D_3-n)->6, and sqrt(n y^2/x)=Y_n/(n sqrt(X_n))->0. In particular x<1 eventually and Y-X^2>=2. Let T be the top r singular square sum of B_4. Since T<=W=O(n^-4), sqrt(r T)=O(n^-1). The rank-tail estimate and projection together imply
```
liminf n^4 W >= Y^2+(Z-XY)^2/(Y-X^2)+24
 >= Y^3/X^2+12Y/X+36/(Y-X^2)+24.
```
Here n^4/(D_4-r)->24, and the second inequality uses Z>=Y^2/X+6. For fixed X>=1 the derivative of the last expression with respect to Y is
```
3 Y^2/X^2+12/X-36/(Y-X^2)^2 > 0
```
on Y>=X^2+2: the first term is at least 3(X+2/X)^2>=24 and the negative term is at least -9. Minimize at Y=X^2+2. The expression simplifies to
```
F(X)=(X^2+2)^2+(2X+4/X+6)^2/2+24
    =X^4+6X^2+12X+24/X+8/X^2+54.
```
Since F''=12X^2+12+48/X^3+48/X^4>=24 on X>=1, F is strictly convex, F'(1)=-12, and F' tends to infinity. Its minimum is the unique root specified in the theorem. To certify the simple rational lower bound without numerical root finding, take a=557/500. Strong convexity gives F(X)>=F(a)+F'(a)(X-a)+12(X-a)^2>=F(a)-F'(a)^2/48. Direct rational arithmetic gives this lower bound >13043/125=104.344 (see checker). Hence every bounded subsequential limit of n^4 W is at least K, uniformly over matrix order and weights. For the infimum choose for each n a matrix within n^-5 of m_8(n); this is possible by definition and the class is nonempty. The same argument proves the asserted liminf.

## 3. Application and comparisons

For any finite nonzero test family u_j in F normalize x_j=u_j/||u_j|| and w_j=||u_j||^8/sum||u_k||^8. Choose a real norm-one support f_i with f_i(x_i)=1, and set a_ij=f_i(x_j). The weak eighth moment divided by the strong eighth moment is >=max_i sum_j w_j |a_ij|^8 >=M_8, so pi_8(I_F)^8<=1/m_8(n). For Euclidean space, spherical averaging and finite weighted approximations give pi_8(I_l2^n)^8=n(n+2)(n+4)(n+6)/105 (the spherical eighth moment follows from Gaussian polar coordinates). The limit ratio bound follows since n^4 c_n->105. The strict decimal inequality follows exactly by (105/(13043/125)) < (125098/125000)^8, where 125098/125000=1.000784. Rank-only bound 1/D_4 has asymptotic constant 24 and sixth-moment interpolation yields 15^(4/3), both far below K. The new two-direction bound retains the rank-tail constraint without assuming nested range B_0 in range B_2; the extra rank dimension has no asymptotic cost.

The gap in this particular scalar relaxation is genuine: the minimum K is <105, since F'(1)<0. It is not a counterexample to Hilbert maximality. To obtain the exact theorem, exploit additional structure of entrywise powers beyond rank, e.g. relate the excess of x over 1/n to the compatibility of the B_1/B_3 and B_0/B_2/B_4 projection equalities. Exact p=8 in n>=3 remains open here.

## 4. Reproducibility and priority

All inequalities above are analytic. [Exact rational scalar checker](../sims/check_eighth_two_projection_agent65.py) certifies the displayed numerical rational thresholds. This is distinct from the planar harmonic Gram shifts in the dossier. A scoped search 2026-12-04 found Latała–Nayar [arXiv:1907.09812](https://arxiv.org/abs/1907.09812) and the recent Deregowska–Lewandowska [arXiv:2609.29422](https://arxiv.org/abs/2609.29422), equations (5)–(6), concerning recursive Sidelnikov–Welch bounds for unit-vector Gram kernels; those do not directly apply to arbitrary nonsymmetric diagonal-one support matrices. Gordon 1969 exact constants still not inspected. No assertion of exhaustive external novelty, no status promotion, and no new original count. Independent review requested.
