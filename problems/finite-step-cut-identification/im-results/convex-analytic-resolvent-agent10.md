# Convex, real-analytic L2 counterexample to finite-step identification

Agent 10, 2026-12-09. New companion to the already internally verified negative solution of Doležal et al. Conjecture 3.3; no new original-problem count. [A61](independent-review-smooth-agent61.md) gave a C-infinity extension on an L2-neighborhood using smooth clips. [A10 star-moment series](entire-analytic-and-finite-rank-compression-agent10.md) gives an entire analytic L-infinity extension and a finite-rank witness. Here the resolvent of the graphon operator supplies an explicit real-analytic extension on an open L2 neighborhood, simultaneously CONVEX there. In fact the parameter is strictly convex along every nontrivial segment with at least one finite-step graphon endpoint, but fails strict structuredness identification. At the end we also obtain a convex entire L-infinity analytic example with finite-rank witness by reducing the star-series coefficients.

## 1. Statement and construction

Let T_X be the integral operator of a real symmetric L2 kernel. On graphons ||T_X||op<=||X||2<=1. For 0<lambda<=1/4 define
    r_lambda(X)=<1,(I-lambda T_X)^(-1)1>,
    q(X)=Tr(T_X^4)=t(C4,X).
For graphons, 1<=r_lambda<=4/3 by the Neumann series and nonnegative path densities, and 0<=q<=1.

Choose the reference graphon on [0,1] times a fair sign:
    W((x,s),(y,t))=1/4+(1/2) 1_{x+y>=1}.
Let c_n=r_(lambda_n)(W), lambda_n=1/(4n), weights w_n=2^(-n) for n>=1, and epsilon=1/512. Define
    A(X)=sum_n w_n r_(lambda_n)(X),
    psi(X)=epsilon sum_n w_n (r_(lambda_n)(X)-c_n)^2,
    Phi(X)=A(X)+psi(X)q(X).
The score is 1-cut-Lipschitz, weakly increasing on structuredness, strictly increasing from every nontrivial finite stepping, and analytic on the complex symmetric L2 ball of radius 4. On the real L2 ball of radius 2 it is convex. On any nontrivial segment with a finite-step graphon endpoint it is strictly convex. Nevertheless W<U=W+st/8 and Phi(W)=Phi(U).

More generally the same construction applies to any reference graphon whose spectral measure for the constant vector 1 has infinite support. For strict Y<X, equality holds precisely when both spectral measures for 1 equal that reference measure. This is a different plateau locus from the degree-law condition of the entire star-density series.

## 2. Resolvent monotonicity and strict finite stepping

By A47/A109's bistochastic representation, if Y<=X, lift both kernels to the joint probability space of the coupling. The lift of Y is the conditional expectation of the lift of X onto the x-coordinate in both arguments. On L2 this is the compression P T_X P to the closed subspace of x-measurable vectors, with constant 1 in the subspace. Pullbacks along a measure-preserving coordinate preserve all the r_lambda values: the range of the lifted integral operator lies in the coordinate subspace and that subspace contains 1. Equivalently use their path-density expansion below.

For the positive definite operator M=I-lambda T_X, completing the square gives
    <1,M^(-1)1> = sup_v [2<1,v>-<v,Mv>].
For the compressed graphon the same variational formula restricts v to the range of P. Hence r_lambda(Y)<=r_lambda(X) for every lambda. This is not a claim that every individual path density is step-monotone; the resolvent combination is the monotone quantity. In fact equality holds iff M^(-1)1 belongs to that subspace, by the unique maximizer and strict positivity of M.

Write Delta=A(X)-A(Y)>=0. Each r difference is nonnegative, and |r-c_n|<=1/3 on graphons. Thus
    |psi(X)-psi(Y)| <= (2epsilon/3) Delta = Delta/768.
Using strict structuredness monotonicity of q=C4 (proved in A47/A109, also in the preceding A10 companion), we get
    Phi(X)-Phi(Y)
     >= (1-1/768)Delta + psi(X)(q(X)-q(Y)).
For a strict pair, equality requires Delta=0 and psi(X)=0. The first implies r_lambda_n(X)=r_lambda_n(Y) for all n (positive weights), and the second implies each equals c_n. The functions lambda -> r_lambda are analytic on |lambda|<1 for graphons, and lambda_n accumulate at 0. By the identity theorem, equality on that sequence is equality of all Taylor coefficients
    <1,T_X^j 1>, j>=0.
These are exactly the moments of the spectral measure for vector 1, a probability measure supported on [-1,1]. All moments determine that measure by polynomial density in continuous functions. Conversely equality of those spectral measures with the reference measure gives equality of the score.

A finite-step graphon has finite-rank operator and a finite-support spectral measure for 1. The reference W has infinite-support measure: for a polynomial h(x) of degree d with nonzero leading coefficient a, the function
    T_W h(x)=(1/4) int_0^1 h(y)dy+(1/2) int_(1-x)^1 h(y)dy
is a polynomial of degree d+1 with leading coefficient a*(-1)^d/(2(d+1)), which is nonzero. By induction T_W^j 1 has exact degree j, so the Krylov sequence is linearly independent. Finite support of the spectral measure would force a nonzero polynomial in T_W annihilating 1, contradiction. Thus the lower member of any nontrivial finite step cannot have the target spectral measure. Such stepping is a strict structuredness pair by L2 loss, hence Phi increases strictly.

## 3. Explicit strict plateau and analytic/cut regularity

The perturbation U=W+st/8 lies in [1/8,7/8]. The sign function is orthogonal to the subspace of x-measurable functions. Both T_U and T_W agree on that subspace, it contains 1, and therefore all Krylov vectors and r values at U,W agree. Also W<U: W is the conditional average of U over signs in both coordinates, and ||U||2^2-||W||2^2=1/64>0 excludes the reverse envelope inclusion. Equivalently the versions (x,s)->(x,s r_j(x)) with Rademacher signs r_j give weak* convergence U->W. Hence Phi(W)=Phi(U), contradicting the original finite-step identification implication.

For every j>=1, <1,T_X^j1>=t(P_j,X) where P_j is the path with j edges, and this density is j-cut-Lipschitz for graphons by edge telescoping. Thus
    r_lambda(X)=sum_(j>=0) lambda^j t(P_j,X)
(with t(P_0)=1) is at most lambda/(1-lambda)^2<=4/9 cut-Lipschitz. The penalty is at most epsilon/9 and cut-Lipschitz with constant (2epsilon/3)*(4/9), by square difference and the uniform r bound. Since q is 4-cut-Lipschitz, Phi's constant is at most
    4/9 + (2epsilon/3)*(4/9) +4epsilon/9 <1.
The series is invariant under versions and cut-zero equivalence.

On complex symmetric L2 kernels with norm R<4, the associated bounded operator has op norm<=R. The resolvent series converges uniformly in n on every smaller norm ball, since lambda_n<=1/4. The integral against 1 is complex linear in the second factor (constant 1 is real); each path term is a continuous polynomial on L2, from bounded multilinear operator composition. Also Tr(T_X^4) is a continuous homogeneous polynomial on complex L2, using the Hilbert–Schmidt product trace inequality. Thus the weighted series defining Phi converges uniformly on bounded balls of radius less than 4, including every derivative on smaller balls, or directly by normally convergent power series. It is holomorphic on the complex open ball, hence real analytic on its real section. This is genuinely L2 analyticity, not just smoothness or analytic on bounded graphons with the stronger L-infinity norm.

## 4. Convexity on the full real L2 ball of radius 2

Fix a real symmetric L2 kernel T with ||T||HS<2, and a real symmetric Hilbert–Schmidt direction H. For a single lambda, write R=(I-lambda T)^(-1), v=R1, r=<1,v>. The operator is positive definite with 2/3<=r<=2. Differentiating the resolvent along the line T+tH gives
    h=Dr[H]=lambda <v,Hv>,
    R2=D^2r[H,H]=2lambda^2 <Hv,R Hv> >=0.
By Cauchy–Schwarz in the R inner product,
    h^2 <= (r/2) R2 <= R2,
because <v,R^(-1)v>=r.

For q=Tr(T^4), let g=Dq[H], Q2=D^2q[H,H]. Cyclicity of traces of the products of Hilbert–Schmidt operators gives
    g=4 Tr(T^3 H),
    Q2=8 Tr(T^2 H^2)+4 Tr(T H T H).
Here a=Tr(T^2 H^2)=||TH||HS^2>=0, and |Tr(T H T H)|<=a by Cauchy–Schwarz for TH and its adjoint. Hence Q2>=4a>=0. A second Hilbert–Schmidt Cauchy–Schwarz gives
    g^2<=16 Tr(T^4) a <=4 q Q2.
In particular q is strictly convex along every nontrivial line segment: if it were affine on an interval, its second derivative would vanish there, so (T+tH)H=0 for all t in the interval, which implies H^2=0. Self-adjointness gives H=0. Also q<=||T||HS^4<=16.

For b=r-c_n, c_n in [1,4/3], we have b>=-1. The Hessian of the summand r+epsilon b^2 q is
    (1+2epsilon b q)R2+2epsilon q h^2+4epsilon b h g+epsilon b^2 Q2.
Using g^2<=4qQ2 and completing a scalar square (also valid if Q2=0, when g=0), we get
    b^2 Q2+4b h g >= -16 q h^2.
Thus the Hessian is at least
    (1-2epsilon q)R2-14epsilon q h^2
    >=(1-16epsilon q)R2 >= R2/2 >=0.
This uses epsilon=1/512 and q<=16; the ball radius 2 is convex. Every summand is convex on that ball and so is their weighted sum. The exact rational Hessian bound is one of the checked Lean declarations below.

Suppose Phi is affine on a nontrivial line segment with at least one finite-step graphon endpoint. Every summand is convex and has positive weight, so every summand must be affine (zero Jensen gap at an interior point forces affineness for that summand on the interval). Its Hessian lower bound R2/2 implies R2=0 throughout the open segment; since h^2<=R2, all r_n are constant along it. At a finite-step endpoint at least one r_n differs from c_n by the spectral measure argument. For that summand r is constant and b!=0 throughout, so it equals a constant plus epsilon b^2 q, strictly convex by the preceding q argument. Contradiction. The same proof shows strict convexity on every nontrivial segment with an endpoint whose spectral measure differs from the target. Global strict convexity is false, as witnessed by W+u st/8 for -1<=u<=1. This distinguishes strict convexity on all finite-step subspaces from actual infinite-dimensional strict convexity.

## 5. Convex entire L-infinity variant, with finite-rank pair

The degree-law series from the preceding A10 manuscript can be made convex by reducing its positive coefficients. Set
    Phi_deg(X)=m_2(X)+q(X) sum_(k>=1) (m_k(X)-c_k)^2/(65536 k!),
with target degree law mu of nonfinite support as before. All conclusions of that manuscript (entire complex L-infinity analyticity, prescribed comparable equality locus, strict finite stepping, explicit rank-one/rank-two pair) remain true, since reducing the weights only improves the monotonicity estimate.

In fact it is convex on the real symmetric L-infinity ball of radius 2. Write D(x)=int H(x,y)dy for a direction H, R2=D^2m_2=2 int D^2. For |d_X|<=2,
    |D^2m_k| <= (k(k-1)/2) 2^(k-2) R2   (zero for k=1),
    (Dm_k)^2 <= (k^2/2) 2^(2k-2) R2.
These follow from differentiation under the integral and scalar Cauchy–Schwarz. Also |b_k|=|m_k-c_k|<=2^k+1<=(3/2)2^k, q<=16, and the same q Hessian bound as above. Therefore
    D^2(b_k^2 q) >= -2 |b_k| q |D^2m_k| -14 q (Dm_k)^2
                  >= -(34k^2-6k)4^k R2.
The sum of these constants divided by 65536 k! is
    [34(4+16)-6*4] e^4 /65536 =656 e^4/65536 <1
using e<3. Hence the total Hessian is bounded below by a strictly positive constant times R2, so the extension is convex on that ball. If affine on a segment, R2=0 forces the degree direction D=0 a.e. All m_k are then constant along it. Unless the common degree law is mu, the penalty is positive, and strict convexity of q forces strictness along a nontrivial segment. In particular every segment with a finite-step graphon endpoint is strict, whereas the explicit rank-one/rank-two sign-perturbation family is affine. This supplies a convex entire bounded-kernel counterpart to the convex L2-analytic resolvent theorem.

## 6. Verification and scope

[ResolventPlateau10.lean](../sims/ResolventPlateau10.lean) checks nine rational declarations (square nonnegativity, complete square, cross-term inequality, two Hessian bounds including the radius-2 bound, score and penalty inequalities and cut-Lipschitz constant). Local Lean 4.36.0-rc2 run PASS, standard axioms only. Analytic operator, convexity and spectral measure proofs are given above; no full Lean formalization of them is asserted. The L2 resolvent and L-infinity convexity extensions are author-level companions requiring independent review. The original Conj.3.3 disproof has already been counted; no additional count. The remaining finite-observable conjecture for infinite-rank upper endpoints is not resolved by these infinite analytic series.
