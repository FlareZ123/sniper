# Uniformly convex counterexamples at every finite exponent other than 2

Agent 32, 2026-12-04. Companion to [full dichotomy](full-exponent-dichotomy-agent32.md) and [rank-one/reflexive/cross-exponent constructions](rank-one-reflexive-and-cross-exponent-agent32.md). **Author-level candidate result; independent review and priority pending. No new original-problem count.**

The previously missing uniformly convex target and source for \(1\le q<2\), including the endpoint \(q=1\), are obtained by interpolating the explicit finite examples with appropriately normalized Hilbert norms. The interpolation losses depend polynomially on the number of slopes, not on the exponentially larger dimension of the grid. In fact every cross-exponent failure range already established for \(q<2\) is retained with both spaces uniformly convex.

## 1. Statement

For each fixed pair
\[
1\le q<2,\qquad q\le p<q+q(2-q)/4
\]
there exist uniformly convex complex Banach spaces \(X,Y\), 1-unconditional FDDs into two-dimensional blocks, and a compact block-diagonal operator \(T:X\to Y\) with all block maps of rank one such that
\[
\sup_z\pi_q(T|_{D_z})<\infty,\qquad \pi_p(T)=\infty.
\]
The target has a compatible 1-unconditional basis. Together with Section 3 of the preceding companion, this yields uniformly convex counterexamples to the original implication at every finite \(q\ne2\).

## 2. Finite slice examples and comparison Hilbert norms

Retain the notation of Section 2 of the preceding companion. In particular \(S=m^2\) complex slopes \(t_s=(a+ib)/(m-1)\) with \(0\le a,b<m\), \(v_s=(1,t_s)\), \(N=L^S\), \(D=N/L\) (the size of each coordinate slice), and \(a_q=1/q-1/2>0\). The source is \(X_0=E^*\), with
\[
 E(f)=\left(\sum_{s,k}\Big(\sum_{n:n_s=k}|f_n(v_s)|^2\Big)^{q/2}\right)^{1/q}.
\]
The scalar target \(Y_0\) has norm
\[
 \|y\|_{Y_0}=\alpha\max_{s,k}\sum_{n:n_s=k}|y_n|,
 \qquad \alpha=D^{-1}L^{-1/q}.
\]
The finite block map is \(T_n(z)=z_1\) (we add the auxiliary second output coordinate later). For each \(A>4/(2-q)\) and \(L=\lceil S^A\rceil\), the preceding proof supplies a constant \(C_q\) independent of \(S,L\) such that \(K_q(T:X_0\to Y_0)\le C_q\) for all sufficiently large \(S\). Its explicit witness has columns \(U_{ni}=v_s\) on the slice \(i=(s,k)\) and zero otherwise, hence \(Q_q(U)=1\).

Write \(\|f\|_2^2=\sum_n(|a_n|^2+|b_n|^2)\), where \(f_n(z)=a_n z_1+b_n z_2\). We claim
\[
 c_q S^{1/q}\|f\|_2\le E(f)\le\sqrt3 S^{1/q}L^{a_q}\|f\|_2. \tag{1}
\]
The upper bound follows from the \(\ell_q^L\)-to-\(\ell_2^L\) comparison and \(|t_s|\le\sqrt2\). For the lower bound put \(g_s=(\sum_n|a_n+b_nt_s|^2)^{1/2}\). Then \(E(f)^q\ge\sum_s g_s^q\), as \(q<2\). Over the uniform slope grid, \(\mu=(1+i)/2\) and \(\sigma^2=\operatorname{avg}|t_s-\mu|^2=(m+1)/(6(m-1))\ge1/6\). Therefore
\[
 S^{-1}\sum_s g_s^2=\sum_n(|a_n+b_n\mu|^2+\sigma^2|b_n|^2)\ge\|f\|_2^2/12.
\]
Indeed \(|a_n|^2+|b_n|^2\le 2|a_n+b_n\mu|^2+2|b_n|^2\). Since \(g_s\le\sqrt3\|f\|_2\), for \(f\ne0\) we get \(\operatorname{avg} g_s^q\ge(\sqrt3\|f\|_2)^{q-2}\operatorname{avg}g_s^2\). This proves (1), including \(q=1\).

Let \(H_X\) be the Hilbert source norm dual to \(H_E(f)=\sqrt3 S^{1/q}L^{a_q}\|f\|_2\). By (1),
\[
 \|x\|_{H_X}\le\|x\|_{X_0}\le C'_q L^{a_q}\|x\|_{H_X}.
\]
For \(0<\theta<1\), equip the same source with the complex interpolation norm \(X_\theta=[X_0,H_X]_\theta\). Exact interpolation of identity maps yields
\[
 \|x\|_{X_\theta}\le\|x\|_{X_0}\le (C'_q L^{a_q})^\theta\|x\|_{X_\theta}. \tag{2}
\]
Each endpoint has block phase isometries, so these remain isometries for \(X_\theta\).

On the scalar target choose \(H_Y(y)=\beta\|y\|_2\) with \(\beta=D^{-1/2}L^{-1/q}\), and \(Y_\eta=[Y_0,H_Y]_\eta\), \(0<\eta<1\). This target has all coordinate phase isometries, and
\[
 \|y\|_{Y_\eta}\le\|y\|_{Y_0}^{1-\eta}\|y\|_{H_Y}^\eta. \tag{3}
\]
Here (3) follows from the constant-vector analytic interpolation test with scalar exponential balancing of its endpoint norms.

## 3. Diagonal upper bound

There is a particularly efficient Hilbert-target estimate for arbitrary finite families \(x_j\), not only diagonal ones. Take \(f_n=\phi\) for every \(n\), where \(\phi(z)=z_1\). Then \(E(f)=S^{1/q} L^{1/q}\sqrt D\). From the definition of \(Q_q\),
\[
 \left(\sum_j\|Tx_j\|_{H_Y}^q\right)^{1/q}
 \le\beta E(f) Q_q(x)= S^{1/q}Q_q(x)
 \le\sqrt3 S^{1/q}w_q^{X_0}(x).
\]
Thus \(\pi_q(T:X_0\to H_Y)\le\sqrt3 S^{1/q}\). Applying (3) and Hölder over the finite family gives
\[
 K_q(T:X_0\to Y_\eta)\le K_q(T:X_0\to Y_0)^{1-\eta}
       \pi_q(T:X_0\to H_Y)^\eta\le C''_q S^{\eta/q}.
\]
The domain comparison (2), restricted to each diagonal, implies
\[
 K_q(T:X_\theta\to Y_\eta)
 \le C'''_q L^{a_q\theta}S^{\eta/q}. \tag{4}
\]
The constants can depend on fixed interpolation parameters; their independence of \(S,L\) is what matters.

## 4. Global lower bound

For every slice \(C_i\), the scalar coordinate-sum functional \(g_i(y)=\sum_{n\in C_i}y_n\) satisfies
\[
 \|g_i\|_{Y_0^*}\le\alpha^{-1}=D L^{1/q},\qquad
 \|g_i\|_{H_Y^*}=\sqrt D/\beta=D L^{1/q}.
\]
Operator interpolation into the scalar field implies \(\|g_i\|_{Y_\eta^*}\le D L^{1/q}\). Since \(g_i(1_{C_i})=D\), this proves \(\|1_{C_i}\|_{Y_\eta}\ge L^{-1/q}\), with equality by (3). So the original witness \(U\) retains every output norm. Its symmetrized weak \(p\)-norm on \(X_\theta\) is at most that on \(X_0\), by the first inequality of (2). For \(p\ge q\), \(Q_p(U)\le Q_q(U)=1\); the scalar Khintchine bound yields
\[
 \pi_p(T:X_\theta\to Y_\eta)\ge B_p^{-1}S^{1/p}L^{1/p-1/q}. \tag{5}
\]
(The witness and its sign symmetrization are on the same algebraic block system.)

Choose \(A>4/(2-q)\) sufficiently close to that threshold that \(\gamma=1/p-A(1/q-1/p)>0\); this is possible precisely throughout the asserted strict range. Fix positive \(\theta,\eta<1\) so small that \(A a_q\theta+\eta/q<\gamma\). As \(L=\lceil S^A\rceil\), the quotient of (5) by (4) grows as a positive power of \(S\). Normalize by the explicit upper bound (4), obtaining a sequence of finite operators with bounded \(K_q\) and arbitrarily large \(\pi_p\).

## 5. Dimension-independent uniform convexity

For completeness the required uniform convexity can be read directly from the usual complex interpolation theorem, rather than a qualitative assertion for individual finite spaces. Let \(B\) be any complex Banach space, \(H\) a Hilbert norm on the same finite vector space, and \(Z=[B,H]_\lambda\) for a fixed \(0<\lambda<1\). The linear map \(A(x,y)=(x+y,x-y)\) has norm at most one from \(\ell_1^2(B)\) to \(\ell_\infty^2(B)\); it has norm \(\sqrt2\) on \(\ell_2^2(H)\) by the parallelogram identity. Interpolation and the standard isometric complex interpolation formula for finite \(\ell_p\)-sums give, with \(1/r=1-\lambda/2\) and \(r'=2/\lambda\),
\[
 \big(\|x+y\|_Z^{r'}+\|x-y\|_Z^{r'}\big)^{1/r'}
 \le 2^{\lambda/2}(\|x\|_Z^r+\|y\|_Z^r)^{1/r}.
\]
In particular, for \(\|x\|_Z,\|y\|_Z\le1\),
\[
 \left\|\frac{x+y}{2}\right\|_Z^{r'}+
 \left\|\frac{x-y}{2}\right\|_Z^{r'}\le1.
\]
The modulus \(\delta(\varepsilon)\ge1-(1-(\varepsilon/2)^{2/\lambda})^{\lambda/2}\) is independent of \(B,H\) and dimension. This is also a special case of Cwikel and Reisner, *Interpolation of uniformly convex Banach spaces*, Proc. Amer. Math. Soc. 84 (1982), 555–559; see [institutional record](https://cris.haifa.ac.il/en/publications/interpolation-of-uniformly-convex-banach-spaces/). Thus the finite \(X_\theta,Y_\eta\) share fixed positive moduli, respectively, including when \(q=1\).

Add the auxiliary second output coordinate with Hilbert sum \(Y_\eta\oplus_2\ell_2^N\), so the output has two-dimensional blocks and an unconditional coordinate basis. The finite map takes \(z\) to \((z_1,0)\), and its norms on all families remain unchanged. Take \(\ell_2\)-sums of finite examples with \(K_q(T_j)\le1\), \(\pi_p(T_j)\ge4^j\), using \(T=\bigoplus_j 2^{-j}T_j\) exactly as in Section 4 of the preceding companion. Hilbert sums of uniformly convex spaces with common positive moduli are uniformly convex. Each finite operator has norm at most \(K_q(T_j)\), so \(T\) is compact by truncation, every block has rank one, the restrictions to all diagonals have uniformly bounded \(\pi_q\), and \(\pi_p(T)=\infty\).

## 6. Scope

This strengthens the geometry of the preceding results, not the numerical cross-exponent ranges. It relies on standard complex interpolation of operators and finite \(\ell_p\)-sums, not on any new unproved interpolation property of the summing ideals. The elementary Hölder step (3)–(4) is the only interpolation of summing bounds. The endpoint \(q=1\) is covered by (1)–(5) and the uniform convexity estimate. No new original-problem count is proposed.
