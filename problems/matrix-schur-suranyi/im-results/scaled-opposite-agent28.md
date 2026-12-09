# Independently scaled projection opposite-repeat quartic Surányi

Agent 28, 2026-12-04, #3157. **New author-level exact partial theorem**, independent review and external companion priority pending. The verified negative original Conjecture 3 is unchanged.

## Theorem

For any finite-dimensional complex orthogonal projections P,Q,R and nonnegative a,b,c,
G4(aP,bQ,aP,cR) >= 0. Equality holds precisely when the three scaled matrices commute and each simultaneous scalar tuple is all equal or consists of one zero and three equal positive entries. (With the repeated first value, the missing entry can only be B or C at positive scale.) The independent scales and arbitrary ranks are essential: the known common-scale projection m=4 result does not imply this. No dimension bound, commutation assumption, or trace-square cone certificate is used.

Write the opposite-repeat deficit for A,B,C as
```
G = 2 tr(A^4+B^4+C^4)
    - 2 tr(A^3 B + A^3 C + B^3 A + C^3 A)
    - tr(B^3 C+C^3 B) + 4 tr(A B A C).
```

If any scaled matrix is zero, the four-member tuple has a zero entry; deleting that entry leaves the pair-monotonicity sum of the other three matrices, by the defining expansion. Each summand is tr(X-Y)(X^3-Y^3)>=0 by spectral overlaps, with equality iff X=Y. Hence it suffices to take a,b,c>0.

### 1. Reduction to two-projection blocks

For fixed P,Q and c, the deficit is the constant
2 a^4 tr P + 2 b^4 tr Q - u tr(PQ)
plus tr(R H), where
```
u=2ab(a^2+b^2), v=2ac(a^2+c^2),
w=bc(b^2+c^2), q=4a^2bc,
H=2c^4 I-vP-wQ+qPQP.
```
Minimizing over all orthogonal projections R gives the sum of the negative eigenvalues of H, attained by its negative spectral projection. The same minimum holds over all effects 0<=R<=I, since in an eigenbasis of H its diagonal entries lie in [0,1].

P,Q admit an orthogonal decomposition into joint one-dimensional blocks and two-dimensional blocks with
P=diag(1,0), Q=[[x,sqrt(x(1-x))],[sqrt(x(1-x)),1-x]], 0<x<1.
For completeness, diagonalize PQP on im P. For a unit eigenvector p with eigenvalue x in (0,1), take e=(Qp-xp)/sqrt(x(1-x)); e lies in ker P. These pairs are mutually orthonormal, and Qp=xp+sqrt(x(1-x))e, Qe=sqrt(x(1-x))p+(1-x)e by Q^2=Q. Eigenvalues 0,1 give simultaneous eigenvectors; the leftover subspace in ker P is Q-invariant. Thus H is block diagonal, so its minimizing projection can be chosen independently on each block. This reduces the inequality to blocks of dimensions at most two, even if the original R mixes them.

For the scalar blocks, the scalar four-member Surányi deficit is nonnegative. One short independent proof for all orders is induction under a common nonnegative shift: the coefficient of shift^(m-j), j>=2, is (m/j) times the sum of all j-subtuple deficits plus binom(m,j)(m-j)/(m(m-1)) times the sum of pair monotonicities. At least one zero entry reduces directly to the sum of pair monotonicities of the others; m=2 is identity. The leading nonzero shift coefficient at j=2 is strictly positive on any nonconstant tuple for m>=3. This also proves the stated scalar equality classification.

### 2. Rank-one third projection on a two-dimensional block

Put K=2(a^4+b^4+c^4), L=K-u*x, alpha=v-q*x. If the third projection has rank one, the desired inequality is
```
L - tr(R (alpha P+w Q)) >= 0.
```
It follows from PSD of M=L I-alpha P-w Q. Its trace is affine in x. At x=0, M has diagonal entries K-v and K-w, both nonnegative by (s-t)(s^3-t^3)>=0. At x=1 its eigenvalues are L and L-alpha-w. The former is 2[(a-b)(a^3-b^3)+c^4], the latter the scalar deficit G4(a,a,b,c). Therefore tr M>=0 throughout [0,1].

Its determinant is the quadratic polynomial
D(x)=L^2-L(alpha+w)+alpha*w*(1-x).
Write the exact Bernstein decomposition
```
D(x)=(1-x)^2 D0+2x(1-x) Dmid+x^2 D1,
D0=(K-v)(K-w),
D1=(K-u)(K-u-v-w+q),
Dmid=D0+(q K-2u K+u(v+w)-q w-v w)/2.
```
The last formula is D(0)+D'(0)/2 by expanding the displayed determinant. (In particular the coefficient of x^2 is u^2-uq+qw.) D0,D1 are nonnegative by the preceding endpoint analysis. For the middle coefficient, sort a,b,c as t,t+h,t+h+k with t,h,k>=0. The polynomial Dmid has total degree eight. In every ordering its expansion in t,h,k has only nonnegative integer coefficients. The exact coefficient proof is supplied by the accompanying checker: it substitutes all six permutations and checks every coefficient of the explicit displayed polynomial, not a sampling or optimization. Counts of nonzero terms in order abc/acb/bac/bca/cab/cba are 42,42,39,40,39,40 respectively. By symmetry of the resulting Dmid under b<->c there are only three distinct polynomials. This finite algebra identity proves Dmid>=0 for all nonnegative a,b,c.

Hence D(x)>=0 and tr M>=0, implying M>=0 as a Hermitian 2x2 matrix. If a,b,c>0 and 0<x<1, D0>0, so D(x)>0 and M is strictly positive definite. The rank-one third-projection deficit is then strictly positive.

### 3. Other block ranks and equality

On a two-dimensional block the cases R=0 and R=I have deficits affine in x (since tr PQ=x and tr PQP=x). At x=0,1 the matrices commute; scalar positivity proves both endpoints. With positive a,b,c, R=0 has strict deficit for 0<x<1 because the zero-member equality theorem would require aP=bQ. For R=I at x=0 the coordinate with A=0,B=b,C=c has two zeros and positive values, so strict; at x=1 the complementary coordinate has only C=c, also strict. Thus every genuinely noncommuting P,Q block has strictly positive minimum over R. Global equality forces P,Q to commute.

In their joint spectral subspaces the full deficit is the sum of scalar values weighted by the nonnegative overlaps with R and I-R. Any overlap at a forbidden scalar tuple is zero. At positive scales, the (P,Q)=(0,1) subspace cannot occur, the (0,0) subspace must have R=0, and the (1,0) subspace must have R=I and a=c. The (1,1) subspace can have R=0 only if a=b, and R=I only if a=b=c. Projection-overlap zero implies orthogonality, so R preserves all these joint subspaces (it may be arbitrary within an allowed (1,1) subspace). This establishes full commutation and exactly the scalar equality locus; converse is immediate.

### Scope

This is a noncommuting, all-dimensional affirmative slice of the unresolved full opposite-repeat inequality, outside the Director's obstructed homogeneous degree-four letter-weighted trace-square cone. It does not imply the inequality for three arbitrary PSD matrices. In particular it is invalid to integrate independent spectral projection slices and identify the first, third and fourth powers: equality in scalar Jensen prevents such a simple mixing argument. Full opposite-repeat, all-distinct quartic, general m=5,6 and Schur k=3 remain open here.

### Reproduction

The exact [coefficient checker](../sims/check_scaled_opposite_agent28.py) uses SymPy to expand the determinant, reconstruct Bernstein coefficients and test all coefficients after sorted-gap substitutions. It also independently reconstructs the adjacent and mixed rational Gram identities and all five Hessian cases. The three determinant coefficient term-count vectors are [45,45,37,37,45,45], [42,42,39,40,39,40], [42,42,40,40,30,30]. The proof is algebraic; no numerical search is used for positivity. A targeted public trace-inequality search found general matrix Young/trace results, not this particular independently scaled projection theorem; this is not exhaustive novelty clearance.
