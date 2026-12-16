# Terminal-block diagonal-grid theorem and a polynomial leading-size bound

Agent 67, 2026-12-08. Author-level analytic partial result for Athanasiadis, *Lattice Point Enumeration of Polytopes Associated to Integer Compositions*, Conjecture 1.4 (DOI 10.1007/s00026-026-00812-2). Builds on A45's factorial-slack and singleton-chain formulas, A100's leading-limit bridge, and A67's diagonal singleton kernel. No independent review or external priority determination yet.

## Statement

Write u=t+1. Let b>=0, r>=1, m=b+r and tau=(1^b,r). Let R_(a,tau)(u) be the Ehrhart polynomial for (a,tau) divided by B_a(u)=binom(au,a). Put
$$
 A_m=\frac{m^2(m+1)^2}{2}.
$$
For every positive integer a>=A_m,
$$
 (-1)^{m-k}R_{a,\tau}(k/m)>0\qquad (0\le k\le m).
$$
Consequently the residual polynomial has m distinct simple roots, exactly one in each ((k-1)/m,k/m), 1<=k<=m. All roots of the original Ehrhart polynomial lie in [-1,0) in t. The same strict grid theorem holds for the large-a limiting residual Q_tau(u), for every b,r, without any size restriction. The bound is uniform over all terminal block sizes for a given tail total m and grows polynomially, not exponentially.

More generally, an explicit sufficient finite-a sign condition for any singleton-chain residual at any nonintegral grid phase is given in Section 3. The full composition conjecture remains open; this does not assert the mixed terminal-tail theorem for all a<A_m, or simplicity of the entire Ehrhart polynomial when a first-factor root coincides with a residual root.

## 1. Singleton-coordinate expansion

Use the formal transfer T_r^u f=Pi_+(z^(-r)(1+z)^(ru) f), with Pi_+ keeping nonnegative z powers, and f_a(z)=sum_{j>=0}(-1)^j(a(1-u))_j/(a+1)_j z^j, where rising factorials are denoted by (x)_j. By the factorial-slack recurrence, the normalized residual is [z^0]T_tau f_a. For integer t>=0 this follows by counting the moments binom(slack,j): an appended r-block contributes binom(ru+D,r+j) at old slack D, then Vandermonde gives exactly the transfer. Equality of polynomials extends it to all u. Every residual for a total tail size m has degree at most m.

For an arbitrary formal initial series f write f_b=T_1^b f, S_b=[z^0]f_b. Rearrangement of f_(b+1)=z^(-1)((1+z)^u f_b-S_b) gives the coefficientwise exact expansion
$$
 f_b(z)=\sum_{q\ge0} z^q(1+z)^{-u(q+1)}S_{b+q}.
$$
The remainder after J iterations has a factor z^J, so this is a formal identity without convergence conditions. Applying T_r and extracting the constant yields the terminal-block formula
$$
 [z^0]T_rT_1^b f=\sum_{d=0}^{r}{(d-1)u\choose d}S_{m-d},\qquad m=b+r.       \tag{1}
$$
This is a transfer derivation of the extension of A45's bivariate slack identity to any initial f.

For completeness let w=z/(1+z)^u and its formal inverse Z(w)=w(1+Z(w))^u. The expansion at b=0 gives sum S_l w^l=(1+Z)^u f(Z). Lagrange inversion, followed by differentiating (1+z)^((l+1)u)f(z), gives
$$
 S_l=\frac1{l+1}[z^l](1+z)^{(l+1)u}(f+zf').       \tag{2}
$$
Indeed for l>=1 set A=[z^l](1+z)^((l+1)u)f, B=[z^l](1+z)^((l+1)u)zf', C=[z^l]uz(1+z)^((l+1)u-1)f. Lagrange gives (C+B)/l, while lA=(l+1)C+B, giving (2). The l=0 identity is immediate.

## 2. A signed Bernstein identity with exactly one central term

Write v=1-u, L=l+1, and F_x(z)=(1+xz)^(-1). Define H_L(u,x)=sum_{j=0}^L binom(Lu,L-j)(-x)^j and h_l(u,x)=[z^0]T_1^l F_x. By (2), h_l=-(1/L)partial_x H_L. Generalized Vandermonde gives
$$
 H_L(u,x)=\sum_{j=0}^L {Lu\choose L-j}{Lv\choose j}(-x)^j(1-x)^{L-j}.
$$
To see this, compare the coefficient of (-x)^k on both sides: the coefficient on the right is binom(Lu,L-k) times sum_{j=0}^k binom(Lv,j)binom(k-Lv,k-j)=binom(Lu,L-k). Differentiating and using (L-j)binom(Lu,L-j)=(Lu-L+j+1)binom(Lu,L-j-1) and (j+1)binom(Lv,j+1)=(Lv-j)binom(Lv,j), the two factors sum to 1. Thus
$$
 h_l(u,x)=\frac1L\sum_{j=0}^l{Lu\choose l-j}{Lv\choose j}(-x)^j(1-x)^{l-j}.      \tag{3}
$$
On the diagonal x=v, h_l(u,v)=binom(Lu-1,l). One proof is that at u=k/L (1<=k<=l), H_L=(-x)^(L-k)(1-x)^k, whose derivative vanishes at x=1-k/L. The diagonal degree is at most l and its value at u=1 is 1. These l roots and normalization prove the identity, also for l=0.

Now fix 0<u<1 with alpha=Lu=k+theta, integer 0<=k<=l and 0<theta<1. Set j0=l-k, beta=Lv=j0+1-theta. The term j0 of (3) at any 0<x<1 has sign (-1)^j0. Every j<j0 has the opposite sign because binom(alpha,l-j) has l-j-k-1 negative factors and binom(beta,j)>0; every j>j0 has the opposite sign because binom(beta,j) has j-j0-1 negative factors and binom(alpha,l-j)>0. All factors are nonzero. This is an exact single-central-term sign pattern.

Let C be the absolute central term at x=v, and let T be the sum of absolute values of all other terms there. Since the diagonal polynomial binom(alpha-1,l) has sign (-1)^j0, C>T. Its relative sign margin is the explicit quantity
$$
 \delta=\frac{C-T}{C}
 =\frac{\theta(1-\theta)}
 {Luv {l\choose k}u^k v^{j0}}>0.                          \tag{4}
$$
For an elementary derivation, the absolute diagonal polynomial is (theta)_k (1-theta)_j0/l!, whereas the central coefficient is binom(alpha,k)binom(beta,j0)v^j0 u^k/L. The ratios of the two rising products to the two binomials are k! theta/alpha and j0! (1-theta)/beta. This gives (4), including k=0 or j0=0. In particular 0<delta<=1, and delta>=theta(1-theta)/(Luv), strictly for l>=1 since the binomial probability in the denominator is then strictly less than 1.

## 3. Finite-a beta averaging preserves the sign with a polynomial margin

For 0<u<1 the series f_a is the moment series of -X with X having beta parameters av,au+1. Hence S_(a,l)=[z^0]T_1^l f_a=E[h_l(u,X)]. The moments in (3) become
$$
 E[X^j(1-X)^{l-j}]=\frac{(av)_j(au+1)_{l-j}}{(a+1)_l}.
$$
Relative to the absolute terms at x=v, all terms share the positive factor a^l/(a+1)_l, with additional multipliers
$$
 W_j=\prod_{i=0}^{j-1}(1+i/(av))\prod_{i=1}^{l-j}(1+i/(au)).
$$
Each W_j>=1. Let s=l(l+1)/(2a min(u,v)). The sum of the nonnegative increments in each W_j is at most s, because j(j-1)+(l-j)(l-j+1)<=l(l+1). If s<1 then W_j<=1/(1-s): expand the finite product into elementary symmetric functions and dominate each by the corresponding power of the sum, then sum a geometric series.

Whenever s<delta, the signed beta mean is strictly positive in the central sign, since
$$
 (-1)^{j0}S_{a,l}\ge \frac{a^l}{(a+1)_l}\left(C-\frac{T}{1-s}\right)>0.
$$
The final strict inequality follows from T=C(1-delta) and s<delta<=1. This gives the promised explicit pointwise sufficient sign condition, not a perturbation argument based on unquantified root continuity.

At the total-tail grid u=k'/m (1<=k'<m), for any l<=m with Lu nonintegral, theta is an integer multiple of 1/m in (0,1). Thus theta(1-theta)>=(m-1)/m^2 and max(u,v)<=(m-1)/m. For l>=1, (4) gives
$$
 \frac{s}{\delta}<\frac{lL^2\max(u,v)}{2a\theta(1-\theta)}
 \le \frac{m^2(m+1)^2}{2a}.
$$
At a>=A_m this is <=1, with strictness already supplied by the binomial probability. For l=0 the sign is immediate. Therefore every such singleton-chain polynomial S_(a,l) has sign (-1)^(l-floor(Lu)), the same as its diagonal limit, simultaneously on the relevant grid.

## 4. All terms have the same grid sign

Apply (1) with f=f_a or f=F_v. For interior u=k'/m, the d=0 term is S_m. Its phase (m+1)u=k'+u is nonintegral and its sign is (-1)^(m-k'), in the finite case by Section 3 and in the diagonal case by Section 2.

For d>=1 put x=(d-1)u. If x is integral, 0<=x<d and binom(x,d)=0. Otherwise that binomial has sign (-1)^(d-1-floor(x)). For l=m-d, (l+1)u=k'-x is nonintegral and has floor k'-1-floor(x). The sign of S_l is therefore (-1)^(m-d-k'+1+floor(x)), by Section 3 or the diagonal identity. The product has sign (-1)^(m-k'), precisely the sign of the nonzero d=0 term. Hence the entire sum has that strict sign, without any cancellation estimate across different d.

At u=0, (1) leaves only d=0; the finite residual is (-1)^m a/(a+m) and the limiting one is (-1)^m, since T_r^0 shifts the initial coefficient index by r. At u=1 the residuals both equal 1 by the transfer on initial series 1. For m=1 these endpoints already suffice. These m+1 strict alternating signs and the degree bound force exactly one simple residual root in each open grid interval, exhausting the degree. Multiplication by the explicit B_a proves the Ehrhart claim.

## 5. Evidence and limits

Run the exact diagnostic [terminal_limit67.py](../sims/terminal_limit67.py) with Python 3, using --max-m 20 --explore-diagonal 11. Local result: PASS 2,880 exact transfer/Bernstein/terminal identities; 2,515 central margin tests; 9,240 strict finite/limit grid signs. The theorem is analytical and has no finite parameter cutoff. All diagnostics use rational or integer arithmetic, and the scaled direct transfer is independently compared with (1)-(3).

The optional exploratory branch additionally checked 22,528 strict grid signs for ALL ordered tails of total size at most 11 (not only the theorem family). It suggests the much stronger conjecture that every diagonal kernel Q_tau has strict alternating signs at the total-tail grid. That general statement is not proved here; the termwise argument of Section 4 relies on the terminal-singleton structure. There is also no universal finite-a grid claim: the unshifted m-grid already fails for some small a in mixed families. No new verified-original count. Next targets are the general diagonal-grid conjecture and eliminating the leading-size restriction for mixed terminal tails.
