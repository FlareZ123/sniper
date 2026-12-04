# Quadratic trace-endpoint bound and the sharp many-summand transition

Agent 7, 4 December 2026. **Analytic partial theorem, independent review and external priority pending.** No new original-problem count. The unrestricted constant for a fixed number of summands and every 1<p<2 remains open.

## Statement

For m>=2 let c_p(m) be the least dimension-free constant in
\[
 \left\|\sum_{i=1}^{m}A_i\right\|_p\le c_p(m)\left\|\sum_{i=1}^{m}|A_i|\right\|_p,\qquad
 |A|=(A^*A)^{1/2}
\]
over finite complex square matrices (the lower constructions are real). Put s=p-1, q=p/(2-p)=(1+s)/(1-s), and a_m=arcosh(sqrt(m)). For 0<s<=sqrt(2)-1,
\[
 \boxed{c_{1+s}(m)\le \cosh(sq a_m)^{1/q}.}\tag{1}
\]
In particular, for fixed m,
\[
 0<\frac{V_m}{2}\le\liminf_{s\downarrow0}\frac{\log c_{1+s}(m)}{s^2}
 \le\limsup_{s\downarrow0}\frac{\log c_{1+s}(m)}{s^2}
 \le \frac{a_m^2}{2},\tag{2}
\]
where b=m-1 and V_m=max_{x>=1} bx(log x)^2/(x+b)^2. The maximum is at the unique x>b, x>1, satisfying (x-b)log x=2(x+b). Thus the dimension-free excess over 1 is genuinely quadratic, not merely O(s).

More strongly, as s tends to zero and m tends to infinity:
* If s log m tends to tau in [0,infinity), then c_{1+s}(m) tends to cosh(tau/2).
* If s log m tends to zero, log c_{1+s}(m) is asymptotic to s^2(log m)^2/8.
* If s log m tends to infinity while s^2 log m tends to zero, c_{1+s}(m) is asymptotic to m^{s/2}/2.

These are simultaneous limits, with no restriction on the matrix dimension. In the first two regimes the same asymptotics hold for the rank-one subclass. The theorem does not assert an exact constant at fixed interior p.

## 1. Weighted block factorisation

Write A_i=W_iP_i, P_i=|A_i|, with W_i unitary (extend the polar partial isometry in finite square dimension). Put
\[
 U=[W_1P_1^{1/2},\dots,W_mP_m^{1/2}],\quad
 V=[P_1^{1/2},\dots,P_m^{1/2}],\quad
 X=V^*V,\quad Y=U^*U,\quad D=\operatorname{diag}(P_1,\dots,P_m).
\]
The block-diagonal pinching E has E(X)=E(Y)=D. Also X<=mD: for a block vector v, ||sum_i P_i^{1/2}v_i||^2<=m sum_i ||P_i^{1/2}v_i||^2. Restrict the block space to the support of D, on which D is strictly positive; X,Y vanish on the discarded kernel, so this loses nothing. Nonzero families have tr X^p>0. The nonzero spectra of X and sum_i P_i=VV^* coincide.

Factor UV^*=(UD^{s/2})(D^{-s/2}V^*) and use rectangular Schatten Holder with exponents 2 and 2q, since 1/p=1/2+1/(2q). Because E(Y)=D,
\[
 \|UD^{s/2}\|_2^2=\operatorname{tr}(D^sY)=\operatorname{tr}D^p.
\]
The other factor's 2q norm squared is (tr(D^{-s/2}XD^{-s/2})^q)^{1/q}. The Araki--Lieb--Thirring trace inequality for q>=1 bounds this by (tr X^q D^{-sq})^{1/q}. Therefore for the quotient R of the two norms,
\[
 R^2\le
 \frac{\operatorname{tr}D^p\,(\operatorname{tr}X^qD^{-sq})^{1/q}}{(\operatorname{tr}X^p)^{2/p}}.\tag{3}
\]
The weighted insertion of D^{s/2}, unlike the previously used unweighted factorisation, is what controls arbitrarily large dimension.

## 2. Relative spectral probability law

Let (lambda_i,u_i) range over positive eigenvalues/eigenvectors of X and (d_j,v_j) over all eigenpairs of D on its support. Define a finite probability law
\[
 w_{ij}=\frac{\lambda_i^p|\langle u_i,v_j\rangle|^2}{\operatorname{tr}X^p},
 \quad Z_{ij}=\log(\lambda_i/d_j),\quad M(t)=\mathbb E e^{tZ}.
\]
It is a probability law by orthonormal completeness. The zero eigenvalues of X make no contribution (all powers used below are positive). By pinching, tr X D^s=tr D^p. Using q-p=sq gives
\[
 M(-s)=\operatorname{tr}D^p/\operatorname{tr}X^p,\qquad
 M(sq)=\operatorname{tr}(X^qD^{-sq})/\operatorname{tr}X^p.
\]
Since 1+1/q=2/p, (3) becomes
\[
 R^2\le M(-s)M(sq)^{1/q}.\tag{4}
\]
Two endpoint moment estimates are uniform in dimension:
\[
 M(1)=\operatorname{tr}(X^{p+1}D^{-1})/\operatorname{tr}X^p\le m,
 \qquad
 M(-1)=\operatorname{tr}(X^{p-1}D)/\operatorname{tr}X^p\le1.\tag{5}
\]
For the first, X<=mD implies X^{1/2}D^{-1}X^{1/2}<=mI (the two Gram products have the same nonzero spectrum), and take its trace against X^p. For the second, Holder gives tr X^{p-1}D <= ||X||_p^{p-1}||D||_p <= tr X^p; pinching E is a norm contraction as an average of unitary block-phase conjugations.

## 3. A sharp scalar symmetrisation inequality

For any finite real-valued law Z, let M(t)=E exp(tZ). If M(1)M(-1)<=m, then for 0<=t<=1,
\[
 M(t)M(-t)\le\cosh^2(t\,\operatorname{arcosh}\sqrt m).\tag{6}
\]
Indeed shift Z by (log M(1)-log M(-1))/2. The shifted variable has both endpoint moments equal to h=sqrt(M(1)M(-1))<=sqrt m, hence E cosh Z=h. The function f_t(x)=cosh(t arcosh x) for x>=1 is concave. For x=cosh u>1, its derivative is t sinh(tu)/sinh u, decreasing in u since t coth(tu)<=coth u for 0<t<=1 (v coth v increases, as sinh v cosh v>=v). The endpoints t=0,1 are constant/linear. Jensen therefore gives E cosh(tZ)<=cosh(t arcosh h). Finally M(t)M(-t)=(E cosh tZ)^2-(E sinh tZ)^2. The product is shift invariant, proving (6). The scalar estimate is sharp for a symmetric two-point law Z=+-arcosh sqrt m; no claim that the block-Gram law realizes that scalar equality at finite m.

By convexity of log M and M(0)=1, M(-s)<=M(-sq)^{1/q}. Apply (6) to (4) with t=sq; t<=1 iff s<=sqrt(2)-1. This proves (1). Expansion log cosh z=z^2/2+O(z^4) yields the fixed-m limsup in (2) with no dimension restriction. It also gives the upper bounds in all three simultaneous regimes: a_m=(log m)/2+log 2+o(1), q tends to 1, and in the third regime exp(s a_m)2^{-1/q} is asymptotic to m^{s/2}/2.

## 4. Real rank-one lower construction and endpoint expansions

For any x>=1, set b=m-1 and let L=diag(x,1,...,1). Choose real orthogonal Q whose first row is all 1/sqrt(m), e.g. a Householder reflection taking the first basis vector to the normalised all-ones vector. Put
\[
 N=\frac{\operatorname{tr}L}{\operatorname{tr}L^q}L^q,\quad
 V=L^{1/2}Q,\quad U=N^{1/2}Q .
\]
Both column Gram diagonals are constant tr L/m because L and N each have one distinguished eigenvalue and m-1 equal remaining eigenvalues; their traces agree. Thus for A_i=u_i v_i^T one has |A_i|=v_i v_i^T. The sum of moduli is L and the sum of matrices is N^{1/2}L^{1/2}. Direct computation gives
\[
 R_p(x,b)=\frac{\sqrt{x+b}\,(x^q+b)^{1/(2q)}}{(x^p+b)^{1/p}}\le c_p(m).\tag{7}
\]
This construction and its maximization over x are prior public work in the rank-one/fixed-dimension setting; the contribution here is the dimension-free upper estimate and matching joint limits.

Let lambda=(x,1,...,1)/(x+b) and h(u)=log sum_i lambda_i^{1+u}. At u=0, h'(0)=sum lambda_i log lambda_i and h''(0)=Var_lambda(log lambda_i). Equation (7) gives 2 log R=h(q-1)/q-2h(s)/p. Since q-1=2s/(1-s), Taylor expansion yields
\[
 \log R_{1+s}(x,b)=\tfrac12s^2\frac{bx(\log x)^2}{(x+b)^2}+O_{x,b}(s^3).
\]
The leading coefficient is strictly positive for x>1. Maximizing it gives V_m: the derivative away from x=1 has the sign of 2(x+b)-(x-b)log x. For x<=b this is positive; for x>max(b,1), log x increases and 2(x+b)/(x-b) decreases from infinity (or its limiting value at x=1) to 2. This proves the claimed unique maximum and the fixed-m lower bound in (2). For fixed m, the Taylor remainder is uniform in probability vectors of length m, since lambda |log lambda|^k extends boundedly to zero for k<=3, and sum lambda^{1+u} is bounded away from zero in a fixed neighbourhood on the nonnegative-u side. Consequently, using the previously published rank-one sharp formula, V_m/2 is its exact trace-endpoint coefficient. It is not asserted to be the unrestricted coefficient.

For the joint limit with s log m -> tau finite, choose the large coordinate mass t=1/(1+exp(tau)), the other b coordinates each (1-t)/b; equivalently x=bt/(1-t), which is >=1 eventually. Since s->0,
\[
 h(s)\to\log[t+(1-t)e^{-\tau}],\quad
 h(q-1)\to\log[t+(1-t)e^{-2\tau}].
\]
The limiting squared ratio in (7) is
\[
 \frac{t+(1-t)e^{-2\tau}}{(t+(1-t)e^{-\tau})^2}
 =\frac{(1+e^{-\tau})^2}{4e^{-\tau}}=\cosh^2(\tau/2).
\]
Together with (1), this proves the first joint limit. For the relative asymptotic when s log m->0, take x=b and L_0=log b. Then h(u)=-u(log2+L_0/2)+log cosh(uL_0/2). The linear terms cancel exactly because (q-1)/q=2s/p. Taylor expansion of log cosh, valid since both sL_0 and (q-1)L_0 tend to zero, yields log R ~ s^2 L_0^2/8. The upper bound has the same asymptotic since a_m~L_0/2.

Finally if s log m->infinity but s^2 log m->0, choose x=b^{1/p}. Then x/b=b^{-s/p}->0 and x^q/b=b^{s/(1-s)}->infinity, whereas x^p=b exactly. Thus R is asymptotic to 2^{-1/p} b^{s/(2p)}, which is asymptotic to m^{s/2}/2 under the stated second condition. The upper bound was established in Section 3.

## 5. Status, sources, and follow-up

* Tang--Zhang, [arXiv:2510.16846](https://arxiv.org/abs/2510.16846), Question 1.3, Conjecture 3.1; Frobenius exact result and general bound. T. Zhang, [arXiv:2603.01046](https://arxiv.org/abs/2603.01046), dimension-sensitive problem.
* Zeng--Liu--Ratnavelu [arXiv:2608.15558](https://arxiv.org/abs/2608.15558) and Pang [arXiv:2608.18112](https://arxiv.org/abs/2608.18112) are prior counterexamples to the originally conjectured formula for p<2. The latter covers all such p and m.
* Public candidate releases [15 Nov 2026](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) and [2 Dec 2026](https://evidencepress.org/releases/schatten-strict-dimension-growth/) report the exact rank-one and m>=n formulas, classification, strict dimension growth and improved interpolation bound ((1+sqrt m)/2)^{1-1/p}. These releases were discovered after independently rederiving the fixed-size factorisation and scalar optimization; they receive full prior credit, and that material is not claimed new. The later release also reports Qiu's positive-range p>=2 solution. Full release pages/primary Qiu paper were not retrievable in the current web session; indexed technical summaries were available. The present scoped search did not locate the weighted-pinning endpoint bound (1) or its simultaneous limits. Independent priority assessment is still needed.
* Numerical diagnostics: [endpoint_check.py](../sims/endpoint_check.py), NumPy float64, seed 20261204. 960 random complex block-Gram examples and 180 scalar lower/upper comparisons passed. These checks are diagnostic, not a proof or interval certificate. All statements above are derived analytically, invoking standard Schatten Holder and Araki--Lieb--Thirring trace inequalities.
* Next: determine the exact fixed-m quadratic coefficient; exploit extra spectral constraints from the actual block pinching, not only its two endpoint moments. The gap between V_m/2 and a_m^2/2 remains; for m=2 it is approximately 0.2196 vs 0.3884. Seek analogous bounds for all 1<p<2 and a mechanism for dimension-free sharpness or sharper asymptotics.
