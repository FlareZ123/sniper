# Exact major-tip sufficiency in the singular oblate regime; an absolute eventual classification

Agent143, 2026-12-14. Author-level analytic companion to Bazin MO328319. This resolves the large-dimension regime left open by [the proportional theorem](oblate-large-dimension-agent143.md), including fixed or growing short-axis multiplicity. Dependencies: Agent98's exact confocal solution, smoothness and unique tip zero ([oblate-tip-agent98.md](oblate-tip-agent98.md), blob c3a1a61aff8a00134b4d7d891d89c74a60d56c70); [positive block-tangential curvature](tangential-radial-reduction-agent143.md); and the bounded-eccentricity uniform comparison and proportional sufficiency in the preceding Agent143 theorem (blob ab450392f8253a24e964e1be898b4f3014e44581). Independent mathematical reconstruction is still required. No original-problem count or source-priority change.

## 1. Main statements

Let \(p,q\ge1\) be integers, \(n=p+q\), and let \(T_{p,q}\) be the unique major-radial tip zero for the constant-flux solution \(\Delta u=1,\ \partial_\nu u=|E|/|\partial E|\) on the ellipsoid \(E=\{|X|^2/a^2+|Y|^2/b^2<1\}\), \(a\ge b>0\).

**Absolute eventual classification.** There is an absolute integer \(N\) such that, for every \(p,q\ge1\) with \(p+q\ge N\), the solution is convex if and only if \(a/b\le T_{p,q}\). Below the threshold the Hessian is positive definite on the closure; at equality its only boundary null direction is the major radial direction at the major tip sphere, and it is positive definite in the interior. Above the threshold, some interior curvature is negative. The integer \(N\) is not made effective here. No restriction on \(q/n\) remains.

**Uniform singular threshold law.** Along every sequence \(q/n\to0\), including arbitrary growth of \(q\ge1\),
\[
 T_{p,q}=\left(\frac{2n}{\sqrt{q(q+2)}}\right)^{1/3}
 \left[1+O\left((q/n)^{1/3}\right)\right].
\]
The implied constant can be chosen absolute for sufficiently small \(q/n\). This extends the fixed-\(q\) threshold asymptotic to all vanishing short-axis fractions.

We prove the singular result by a weighted boundary-layer comparison, including the angular region extending all the way to the minor tip. A key point is that the approximation error retains a factor proportional to inverse dimension even when that factor tends to zero faster than the boundary-layer scale.

## 2. Scaling and exact equations

Normalize the major radius to one, put \(W=nu\), \(h=b/a,\ w=h^2,\ e=1-w\), and introduce
\[
 A=\frac{q}{nh^3},\quad B=\frac1{nh^3},\quad \alpha=q/n=Ah^3 .
\]
Thus \(0<B\le A\). All uniform estimates below hold for \(0<B\le A\le A_{\max}\) with any fixed finite \(A_{\max}>0\), and sufficiently small \(h>0\); constants depend only on this bound and the stated finite derivative orders. The limiting formulas also extend to \(0\le B\le A\).

With \(U=|X|^2,\ V=|Y|^2\), set
\[
 \tau=(1-U)/w,\quad v=V/w^2,\quad W=(U+V)/2+w\Psi(\tau,v).
\]
The domain is \(0\le v\le\tau\le w^{-1}\). The meridian boundary is \(\tau=v=t\), where \(0\le t\le w^{-1}\) and \(z=U=1-wt\). Define the exact operators
\[
 \mathcal R_B=(1-Ah^3)\partial_\tau-Ah\partial_v
       -2Bh[(1-w\tau)\partial_{\tau\tau}+v\partial_{vv}],
 \qquad
 \mathcal C_h=-z\partial_\tau+t\partial_v\quad(\tau=v=t).
\]
Direct substitution into the physical squared-radius Laplacian gives
\[
 \Delta W/n=1-2\mathcal R_B\Psi,\qquad
 \mathcal R_B\Psi=0,\qquad \mathcal C_h\Psi=G_h(t)-1/2 ,
\]
where
\[
 G_h(t)=\frac{\sqrt{1+et}}{2m_h},\qquad
 m_h=\mathbb E\sqrt{1+eT},\qquad
 T=(1-Z)/w,\quad Z\sim{\rm Beta}(p/2,q/2).
\]
Indeed the boundary flux for \(W\) is \(zW_U+(1-z)W_V=G_h(t)\); the subtracted quadratic contributes \(1/2\).

The exact moments are
\[
 \mathbb ET^k=h^k\frac{\prod_{i=0}^{k-1}(A+2iB)}
                         {\prod_{i=0}^{k-1}(1+2iBh^3)},\qquad
 \mathbb ET=Ah .
\]
At \(B=0\) we use the deterministic limit \(T=Ah\); then \(m_h^0=\sqrt{1+eAh}\), \(G_h^0(t)=\sqrt{1+et}/(2m_h^0)\). The superscript 0 below denotes this exact zero-diffusion limit, not truncation in \(h\).

## 3. Construction of a uniform approximation with a factor \(B\) in the error

Here and below derivative estimates with \((1+t)^s\) mean that each fixed additional \(t\)-derivative reduces the exponent by one. We give the construction through order \(J=3\); the same argument works for any fixed \(J\ge3\).

### 3.1 Beta expansion with a uniform difference estimate

Taylor expansion of \(\sqrt{1+eT}\) at \(T=0\) through degree \(J\), using the exact moments, yields a finite \(h\)-expansion of \(m_h\) to order \(J\) whose coefficients are polynomials in \(A,B\). All higher derivatives of the square root in its nonnegative argument are uniformly bounded. More importantly the difference \(m_h-m_h^0\) has such an expansion with remainder \(O(Bh^{J+1})\), not merely \(O(h^{J+1})\).

To see this, let \(R_J(x)\) be the Taylor remainder after degree \(J\) of \(\sqrt{1+ex}\). Its second derivative satisfies \(|R_J''(x)|\le C x^{J-1}\) on \(x\ge0\) by Taylor's theorem for the second derivative. Taylor expansion about the mean \(Ah\) and cancellation of the linear term therefore give
\[
 |\mathbb E R_J(T)-R_J(Ah)|
 \le C\mathbb E[(T-Ah)^2(T+Ah)^{J-1}]
 \le C' B h^{J+1}.
\]
The last step is exact: expand the integer power, and use
\[
 \mathbb E[(T-Ah)^2 T^k]
 =\mathbb ET^{k+2}-2Ah\,\mathbb ET^{k+1}+A^2h^2\mathbb ET^k.
\]
By the moment formula this is \(h^{k+2}\) times a rational function smooth on the compact parameter set, vanishing at \(B=0\); its \(B\)-derivative is uniformly bounded there. The same factor \(B\) occurs in the remainders when the finitely many rational moments are expanded in \(h\). This proves the difference estimate. Taking reciprocals is harmless since \(m_h,m_h^0\ge1\); the reciprocal difference also has a polynomial-coefficient expansion with \(O(Bh^{J+1})\) remainder.

Write \(G_j(t)\) for the \(h^j\) coefficient of \(G_h(t)\). In particular
\[
 G_0(t)=\sqrt{1+t}/2,\qquad G_1(t)=-A\sqrt{1+t}/4.
\]
Each coefficient is a polynomial in \(A,B\) with smooth functions of \(t\ge0\), with derivative estimates \(O((1+t)^{1/2-k})\) in order \(k\). The expansion of \(G_h-G_h^0\) has remainder \(O(Bh^{J+1}(1+t)^{1/2-k})\) in each fixed derivative order \(k\): use
\(\sqrt{1+et}=\sqrt{1+t}\sqrt{1-h^2t/(1+t)}\) and its uniform Taylor remainder, including derivatives. The separate expansions have the analogous bound without \(B\).

### 3.2 Formal coefficient recursion and its removable compatibility

Construct smooth coefficients \(\Psi_j(\tau,v)\) polynomial in \(\tau\), with coefficients polynomial in \(A,B\) times smooth functions of \(v\ge0\). Set
\[
 \Psi_0(\tau,v)=\int_0^v f(s)\,ds,\qquad
 f(v)=\frac1{2(\sqrt{1+v}+1)} .
\]
This solves \(\partial_\tau\Psi_0=0\) and
\(-\partial_\tau\Psi_0+t\partial_v\Psi_0=G_0(t)-1/2\) at \(\tau=v=t\).
For \(j\ge1\) require
\[
 \partial_\tau\Psi_j=
 (A\partial_v+2B\partial_{\tau\tau}+2Bv\partial_{vv})\Psi_{j-1}
 +A\partial_\tau\Psi_{j-3}-2B\tau\partial_{\tau\tau}\Psi_{j-3},
 \tag{1}
\]
with negative-index terms zero. This is precisely the coefficient of \(\mathcal R_B\Psi=0\). Let \(R_j(\tau,v)\) be its right-hand side integrated from \(0\) to \(\tau\), and set \(\Psi_j=R_j+\psi_j(v)\). The boundary coefficient determines
\[
 v\psi'_j(v)=G_j(v)+R_{j,\tau}(v,v)
            -vR_{j,v}(v,v)-v\Psi_{j-2,\tau}(v,v).
 \tag{2}
\]
There is no singularity at \(v=0\): the right-hand side vanishes there. Here is a proof of this compatibility for every \(j\) (so no guessed higher-order coefficients are needed).

For any positive real \(p,q\) and smooth physical squared-radius function \(F\), integration by parts on \(U,V\ge0,\ U+V/w\le1\) with density \(U^{p/2-1}V^{q/2-1}\) gives
\[
 \mathbb E_\mathrm{vol}(\Delta_{p,q}F/n)
   =2\mathbb E_\beta[zF_U+(1-z)F_V],
 \quad
 \Delta_{p,q}=4U\partial_{UU}+4V\partial_{VV}+2p\partial_U+2q\partial_V.
 \tag{3}
\]
The volume law is \(U=\rho Z,\ V=w\rho(1-Z)\), with independent
\(\rho\sim{\rm Beta}(n/2,1)\) and \(Z\sim{\rm Beta}(p/2,q/2)\). The boundary law is \(Z\) alone. For example, the integrated divergence at the sloped face is \(4w^{q/2}\) times the unnormalized beta integral of \(zF_U+(1-z)F_V\); the volume integral of the weight is \(2w^{q/2}\operatorname{Beta}(p/2,q/2)/n\), giving (3). Axis boundary terms vanish for \(p,q>0\).

Fix \(A,B>0\) temporarily and let \(h\downarrow0\) with these fixed, allowing real \(p,q>0\) in (3). Under the volume law, \(v\le\tau=(1-\rho Z)/w\) and every fixed positive integer moment of \(\tau\) is \(O(h^k)\): split \(1-\rho Z=(1-\rho)+\rho(1-Z)\), use the displayed beta moments and \(\mathbb E(1-\rho)^k=O(n^{-k})\). Under the boundary law the analogous assertion for \(t=T\) holds. Suppose all coefficients through \(j-1\) satisfy (1)–(2) smoothly. Form
\(\widetilde W=(U+V)/2+w[\sum_{i<j}h^i\Psi_i+h^jR_j]\).
All its PDE coefficients through \(j\) match, so its normalized trace residual is \(O(h^{j+1})\) times a fixed polynomial-growth bound in \(\tau,v\). Its boundary flux defect is \(h^j D_j(t)+O(h^{j+1})\) times a fixed polynomial-growth bound, where \(D_j\) is smooth with polynomial growth and \(D_j(0)=-R_{j,\tau}(0,0)-G_j(0)\). These statements follow directly from the finite expansions and recursion; all already-constructed coefficient derivatives have polynomial growth, as established below. The volume moments make the expected trace residual \(O(h^{j+1})\). Since \(\mathbb E_\beta G_h(T)=1/2\), (3) implies that the expected flux defect is \(O(h^{j+1})\). But \(\mathbb E D_j(T)\to D_j(0)\) by the boundary moments and polynomial growth. Thus \(D_j(0)=0\), proving the claim. This proof works for positive real \(A,B\) in the parameter set and extends to \(B=0\) by polynomial continuity.

Consequently (2) defines \(\psi'_j\) smoothly at zero, using the derivative-integral formula for division by \(v\); take \(\psi_j(0)=0\). For completeness, the derivative growth induction used here is as follows. On the full quadrant all fixed derivatives are bounded by some fixed polynomial in \(1+\tau+v\), since (1) integrates a polynomial in \(\tau\) with smooth polynomial-growth coefficients, and division by \(v\) in (2) is smooth at zero. More sharply, on \(0\le\tau\le C_0(1+v)\) for any fixed \(C_0\),
\[
 |\partial_\tau^a\partial_v^b\Psi_j(\tau,v)|
 \le C_{j,a,b,C_0}(1+v)^{1/2-a-b}. \tag{4}
\]
The base follows from \(f\) and its derivatives. Every differentiated term on the right of (1) has exponent at most \(-1/2-a-b\) because multiplication by \(v\) or \(\tau\) pays back at most one derivative. Integration from 0 to \(\tau\) pays back one power of \(1+v\), and differentiating the integral in \(\tau\) uses the source directly. On the diagonal in (2) the numerator has derivatives bounded by \(O((1+v)^{1/2-k})\); dividing by \(v\) for \(v\ge1\) gives the bound for \(\psi'_j\), with smooth bounded derivatives for \(v\le1\), and integrating gives (4). This also justifies the polynomial-growth facts needed in the compatibility induction before constructing the next coefficient.

### 3.3 Exact transport subtraction

Let \(P_B=\sum_{j=0}^J h^j\Psi_j(A,B)\), \(P_0=\sum_{j=0}^J h^j\Psi_j(A,0)\). It is important not to use \(P_B\) alone, since the boundary recovery of the mixed derivative will divide by \(Bh\). We instead retain the exact zero-diffusion transport solution.

Set \(\eta=Ah/(1-Ah^3)\), \(s=v+\eta\tau\), and define
\[
 \Psi^0(\tau,v)=F(s),\qquad
 F'(s)=\frac{(1-Ah^3)e}
 {2\sqrt{1+eAh}\,[\sqrt{1+es/(1+\eta)}+\sqrt{1+eAh}]},
 \quad F(0)=0.
\]
Then \(\mathcal R_0\Psi^0=0\). On the boundary \(s=(1+\eta)t\),
\(\mathcal C_h\Psi^0=(t-\eta z)F'(s)=G_h^0(t)-1/2\), since \(t-\eta z=(t-Ah)/(1-Ah^3)\); the equality also holds at \(t=Ah\) by continuity. All fixed \(h,\tau,v\) derivatives are polynomial-growth on the quadrant, uniformly for small nonnegative \(h\), and obey (4) in the cone \(\tau\le C_0(1+v)\), with the exponent determined only by the \(\tau,v\) derivative order. Indeed \(s\) is comparable to \(v\) there up to additive constants, and factors of \(\tau\) from \(h\)-differentiation are paired with derivatives in \(s\), which gain one decay power each. The displayed square-root denominator is uniformly bounded away from zero and its differentiated powers give the claimed estimates; integrating \(F'\) gives the order-zero bound. Its one-sided Taylor polynomial in \(h\) through degree \(J\) is precisely \(P_0\): the coefficients satisfy (1)–(2) with \(B=0\), including the normalizations at \((0,0)\), which uniquely determine them.

Use
\[
 \Psi_{\rm app}=\Psi^0+P_B-P_0 .
\]
The interior residual \(R=\mathcal R_B\Psi_{\rm app}\) and boundary residual \(E_b=\mathcal C_h\Psi_{\rm app}-(G_h-1/2)\) satisfy, uniformly,
\[
 \begin{split}
 R&=O(Bh^{J+1}(1+\tau+v)^M) \quad\text{globally, in fixed derivatives},\\
 |\partial_\tau^a\partial_v^b R|
   &\le C Bh^{J+1}(1+v)^{-1/2-a-b}
     \quad(\tau\le C_0(1+v)),\\
 |E_b^{(k)}(t)|&\le C_k Bh^{J+1}(1+t)^{1/2-k}.
 \end{split} \tag{5}
\]
For the first two bounds, write the residual as
\(\mathcal R_B P_B-\mathcal R_0P_0+
(\mathcal R_B-\mathcal R_0)(\Psi^0-P_0)\).
The first difference has all coefficients through \(J\) zero by (1), and every remaining coefficient is divisible by \(B\) (polynomial in the parameters); the source estimates used in (4) give exactly the asserted weight. The last term has the factor \(Bh\), and Taylor's remainder for \(\Psi^0-P_0\) gives order at least \(Bh^{J+2}\). The boundary statement follows from the difference expansion of \(G_h-G_h^0\) and (2): both the polynomial coefficient difference and its remainder from the \(h^2t\partial_\tau\) term retain the factor \(B\). This proves (5) without imposing a lower bound on \(B/A=1/q\).

## 4. A weighted comparison on the entire confocal rectangle

Use confocal coordinates \(U=yz,\ V=(y-e)(1-z)\) and let \(r=(1-y)/w,\ t=(1-z)/w\). The rectangle is \(0\le r\le1,\ 0\le t\le w^{-1}\), and
\[
 \tau=r+t-wrt,\qquad v=(1-r)t .
\]
The boundary in this rectangle is \(r=0\); the earlier physical boundary parameter \(t\) is unchanged. For the exact error \(E=\Psi-\Psi_{\rm app}\), expressed in these coordinates, the confocal Laplacian gives
\[
 \mathcal A E=(1-r+et)R,\qquad E_r(0,t)=E_b(t),
\]
\[
 \mathcal A=2Bh[(1-wr)(1-r)\partial_{rr}+t(1-wt)\partial_{tt}]
 -[(1-r)+Ahe]\partial_r-(t-Ah)\partial_t .
\]
These identities follow by multiplying the physical trace equation by \((y-ez)/(2w)\); they extend to the degenerate corner by continuity. The boundary identity is because \(\partial_r=z\partial_\tau-t\partial_v=-\mathcal C_h\) at \(r=0\).

For \(m\ge1\), let \(E_m=\partial_t^m E\). Its equation is \(\mathcal A_m E_m=\partial_t^m[(1-r+et)R]\), with outward derivative \(-\partial_r E_m(0,t)=-E_b^{(m)}(t)\), where
\[
 \mathcal A_m=\mathcal A+2Bh\,m(1-2wt)\partial_t
                 -\lambda_m,\qquad
 \lambda_m=m+2Bh^3m(m-1)\ge m .
\]
The second-order part and drift of \(\mathcal A_m\) are in weighted divergence form with product weight
\[
 (1-wr)^{p/2-1}(1-r)^{q/2-1}
 (1-wt)^{p/2+m-1}t^{q/2+m-1}.
\]
The weight times the corresponding second-order coefficient vanishes at \(r=1,t=0,t=w^{-1}\). Thus the weighted positive-part argument applies: a smooth function with nonnegative \(\mathcal A_m\) residual and nonpositive outward derivative at \(r=0\) is nonpositive, with the analogous assertion on a truncated radial rectangle if it is nonpositive at the additional Dirichlet face. Multiply the differential inequality by its positive part and integrate; boundary terms have the asserted sign or vanish, and the negative potential forces zero positive part. Integrability and the vanishing boundary terms follow from \(p,q>0\) and smoothness for each finite pair, not from any assumed uniform bound on the weights.

First apply this comparison on the full rectangle. The residual and boundary data for \(E_m\) are \(O(Bh^{J+1}(1+t)^M)\) with some finite \(M\ge0\) by (5), since \(\tau,v\le1+t\). The barrier
\[
 K Bh^{J+1}(16-r)(1+t)^M
\]
has outward derivative \(K Bh^{J+1}(1+t)^M\). Its radial drift contribution, divided by \(K Bh^{J+1}(1+t)^M\), is at most 2 for small \(h\); the angular drift contribution from \(-t\partial_t\) is nonpositive, and all other angular drift and diffusion contributions relative to the barrier are \(O(h)\), uniformly even at \(t=w^{-1}\). The potential is at most \(-m\). Hence for small \(h\) the operator on the barrier is bounded above by \(-cK Bh^{J+1}(1+t)^M\) with \(c>0\). Taking \(K\) large proves
\[
 |E_m(r,t)|\le C Bh^{J+1}(1+t)^M .
 \tag{6}
\]

Now sharpen at the boundary, with decay in \(t\). On \(0\le r\le1/2\), \(v\ge t/2,\ \tau\le1+t\); the near-boundary estimates in (5) give
\[
 |\partial_t^m[(1-r+et)R]|+|E_b^{(m)}(t)|
 \le C Bh^{J+1}(1+t)^{1/2-m}.
\]
Use the main barrier \(K Bh^{J+1}(16-r)(1+t)^\gamma\) with \(\gamma=1/2-m\). The positive contribution from \(-t\partial_t\) is now at most \(m-1/2\) times the barrier, so at least \(1/2\) of the negative potential remains; radial drift is bounded as before and the other angular contributions are \(O(h)\). Thus it has operator at most \(-cK Bh^{J+1}(1+t)^\gamma\) and the desired positive outward derivative. At the added Dirichlet face \(r=1/2\), add the barrier
\[
 K' Bh^{J+1}(1+t)^M\exp[-c_0(1/2-r)/h]
\]
with \(K'\) covering (6) and \(0<c_0<1/(4A_{\max})\). Its radial operator relative to itself is
\[
 \frac{c_0}{h}(1-r)[2Bc_0(1-wr)-1]-Ac_0 e
 \le-\frac{c_0}{4h}.
\]
The remaining angular terms are bounded above uniformly, hence this barrier has nonpositive operator for small \(h\). Its outward derivative at \(r=0\) is negative, but exponentially small compared to the main barrier derivative, uniformly for \(t\le h^{-2}\) since only a fixed polynomial ratio of the weights occurs. Taking \(K\) sufficiently large gives a valid combined comparison for both signs of \(E_m\). The value of the added barrier at \(r=0\) is likewise negligible. We obtain the uniform boundary estimate
\[
 |\partial_t^m E(0,t)|\le C_m Bh^{J+1}(1+t)^{1/2-m},\qquad
 0\le t\le h^{-2},\quad m\ge1. \tag{7}
\]
Also \(E_r(0,t)=E_b(t)\) has its own bounds from (5). This step is essential: a local expansion with \(t\) in a fixed bounded set cannot rule out failures at intermediate or minor-tip scales.

## 5. Physical Hessian recovery and limiting Schur complement

At \(r=0\), the chain rule gives \(E_r=zE_\tau-tE_v,\ E_t=E_\tau+E_v\), so
\[
 E_\tau=(E_r+tE_t)/(z+t),\qquad
 E_v=(zE_t-E_r)/(z+t),\qquad z+t=1+et.
\]
Since \(h^2(1+t)\le2\), differentiating these rational coefficients respects the weights. From (5),(7), each of the two first physical layer derivative errors is \(O(Bh^{J+1}(1+t)^{-1/2})\), with each fixed tangential \(t\)-derivative decreasing the exponent by one.

For an arbitrary function in the layer write \(X(t)=\Psi_\tau(t,t)\), \(Y(t)=\Psi_v(t,t)\), \(M=\Psi_{\tau v}(t,t)\). The identities \(X'=\Psi_{\tau\tau}+M,\ Y'=M+\Psi_{vv}\) and the exact physical trace equation yield
\[
 2Bh(z+t)M=\mathcal R_B\Psi-(1-Ah^3)X+AhY+2Bh(zX'+tY').
 \tag{8}
\]
Apply this to \(E\), for which \(\mathcal R_B E=-R\), then use (5),(7) and the first-derivative estimates. The mixed and both pure layer second derivative errors are
\[
 O(h^J(1+t)^{-3/2}),
\]
with the same differentiated weights. Crucially the \(B\) in the error cancels the division by \(Bh\) in (8). No lower bound on \(B\) has been used. Since \(\Psi_{\rm app}-P_B=\Psi^0-P_0\) has the sharper Taylor remainder of order \(h^{J+1}\) in (4), the actual first and second derivatives agree with those of the formal expansion through order \(J=3\) with error at most \(O(h^4(1+t)^{-1/2})\) and \(O(h^3(1+t)^{-3/2})\), respectively. (For first derivatives the actual error from (7) is even smaller when \(B\) is small.) These bounds, and their fixed tangential derivatives, suffice for all conclusions below.

Define the positive-congruence rescaled physical radial-plane Hessian of \(W\) by multiplying its short direction by \(h\) on both sides. Its entries are exactly
\[
 L=1-2\Psi_\tau+4z\Psi_{\tau\tau}/h^2,\quad
 C=-4\sqrt{zt}\,\Psi_{\tau v}/h,\quad
 S=w+2\Psi_v+4t\Psi_{vv} \quad(\tau=v=t).
 \tag{9}
\]
The factor \(z\) may vanish at the minor tip, but all expressions for \(L,S,C^2\) extend there smoothly.

Let \(D_v=A\partial_v+2Bv\partial_{vv}\), \(K=D_v\Psi_0=Af+2Bv f'\), \(J_*=D_v K\). By (1), \(\Psi_{1,\tau}=K,\ \Psi_{1,\tau\tau}=0,\ \Psi_{2,\tau\tau}=J_*\); hence along the boundary,
\[
 \begin{array}{ll}
 \Psi_\tau=hK+O(h^2(1+t)^{-1/2}),&
 \Psi_{\tau\tau}=h^2 J_*+O(h^3(1+t)^{-3/2}),\\
 \Psi_{\tau v}=hK'+O(h^2(1+t)^{-3/2}),&
 \Psi_v=f+hY_1+O(h^2(1+t)^{-1/2}),\\
 \Psi_{vv}=f'+h(Y_1'-K')+O(h^2(1+t)^{-3/2}),&
 Y_1=(G_1+K)/t .
 \end{array} \tag{10}
\]
Here \(Y_1\) is extended smoothly at zero. The weights on all these estimates hold with any fixed additional boundary derivatives. The two formulas for \(Y_1\) and the first correction of \(\Psi_{vv}\) follow from the \(h\)-coefficient of the boundary flux and differentiation along the diagonal. The errors in the last two estimates need only the second-order and first-order bounds, respectively, above.

For fixed bounded \(t\), (9)–(10) give uniform \(C^1\) convergence of \(L,S,C^2\) to
\[
 L_0=1+4J_*(t),\quad C_0^2=16tK'(t)^2,\quad
 S_0=2f(t)+4tf'(t)=\frac1{x(x+1)},\quad x=\sqrt{1+t}.
\]
In particular \(L(0)=1-A(A+2B)/4+O(h)\) uniformly. The limiting Schur complement is \(Q_0=L_0-C_0^2/S_0\). Direct rational algebra gives
\[
 1-Q_0=\frac{A^2x^5+AB(-2x^5+2x^4+2x^3)
                   +B^2(x^5-2x^4-4x^3+3x+2)}{x^5(x+1)^2}.
\]
For a transparent sign certificate,
\[
 Q_0(t)-Q_0(0)=\frac{(x-1)\mathcal N(A,B,x)}{4x^5(x+1)^2},
\]
\[
 \begin{split}
 \mathcal N={}&A^2x^6+3A^2x^5+2ABx^6+6ABx^5+4B(4A-B)x^4\\
 &+8ABx^3+4B^2x^3+20B^2x^2+20B^2x+8B^2 .
 \end{split}
\]
All summands are nonnegative for \(A\ge B\ge0\), \(x\ge1\), and the sum is strictly positive if \(A>0\). Also
\(\mathcal N(A,B,1)=4(A+2B)(A+6B)\), so
\(Q'_0(0)=(A+2B)(A+6B)/8>0\) on the critical set \(A(A+2B)=4\).
The computation can be reproduced by differentiating \(K=((A-B)x+B)/(2x(x+1))\) with \(d/dt=(2x)^{-1}d/dx\), then inserting \(J_*=A K'+2BtK''\). This is a polynomial nonnegative-product certificate for strict limiting positivity away from the major tip, including at the limiting threshold.

## 6. Far-meridian control, uniform up to the minor tip

A bounded-\(t\) expansion alone is not sufficient. We now use the weighted estimates to prove strict positive definiteness for all sufficiently large \(t\), independently of \(h\) and \(B\). In (10), \(|K|=O((1+t)^{-1/2})\), \(|K'|,|J_*|=O((1+t)^{-3/2})\), so
\[
 L=1+O((1+t)^{-3/2}+h(1+t)^{-1/2}),\qquad
 |C|\le C_1/(1+t).
 \tag{11}
\]
For \(S\) one must retain the first correction: the leading curvature decays like \(1/t\), not \(1/\sqrt t\). Put \(x=\sqrt{1+t}\). By the explicit \(K,G_1\),
\[
 Y_1=-\frac{Ax^2+2Ax+2B}{4x(x+1)^2}.
\]
The order-\(h\) correction in (9) is
\[
 S_1=2Y_1+4t(Y_1'-K')
 =\frac{2(A-B)x^4+4Bx^3+(8B-5A)x^2-8Bx-4B}{2x^3(x+1)^2}
 =\frac{A-B}{x}+O(x^{-2}).
\]
The leading coefficient is nonnegative because \(q\ge1\) gives \(A\ge B\). The remainder bound is uniform on the compact parameter set for all \(x\ge1\), directly from the rational expression. Consequently (9)–(10) imply
\[
 S=w+\frac1{x(x+1)}+hS_1+O(h^2/x)
 \ge \frac1{2x^2}-C_2 h/x^2-C_3h^2/x .
\]
Since \(t\le h^{-2}\), \(hx\le\sqrt{1+h^2}\); hence \(S\ge1/(4(1+t))\) uniformly for small \(h\). By (11), there is a fixed \(T_0\) large enough that on the entire \(T_0\le t\le h^{-2}\), \(L\ge1/2\) and \(C^2/S<1/4\). Thus the scaled radial-plane Hessian is strictly positive definite there. This includes the minor tip and intermediate angular scales, without using a compact-\(t\) limit in that region.

## 7. Exact sufficiency from the actual tip sign

For the remaining compact interval \(0\le t\le T_0\), \(S>0\) and \(Q=L-C^2/S\) converges uniformly in \(C^1\) to \(Q_0\) by (10), uniformly in \(0<B\le A\le A_{\max}\). At the tip \(Q(0)=L(0)\). Suppose \(L(0)\ge0\). Then \(A(A+2B)\le4+O(h)\). We show that for all sufficiently small \(h\) this implies \(Q(t)>0\) at every \(t>0\) in the compact interval. Otherwise choose a sequence \(h\to0\) with \(Q(t)\le0\) at some \(t>0\), and pass to limits in the compact parameter and \(t\) sets. If the limiting \(t>0\), the explicit gain formula and limiting tip product at most 4 imply \(Q_0(t)>0\) (including \(A=B=0\), when \(Q_0=1\)). If limiting \(t=0\) and the product is strictly less than 4, again the limit is positive. In the only remaining case the limiting parameters satisfy \(A(A+2B)=4\) and \(t\to0\). The strictly positive limiting derivative \(Q'_0(0)\), continuity, and uniform \(C^1\) convergence imply \(Q'(s)>0\) throughout \([0,t]\) for all sufficiently late terms. Then \(Q(t)>Q(0)\ge0\), a contradiction. This proves strict positivity at all nonmajor meridian points for small \(h\), uniformly with bounded \(A\), whenever the actual major tip is nonnegative.

The known block-tangential positivity and the major tip sign now give positive-semidefinite boundary Hessian, positive definite except possibly the major radial direction at equality. All fixed Cartesian second derivatives are harmonic (\(\Delta u=1\)), so the minimum principle gives convexity throughout, and the strong minimum principle gives strict interior positivity because there is a positive-definite boundary point away from the major sphere. Negative major tip curvature gives a negative interior direction by continuity.

It remains to ensure the bounded-\(A\) hypothesis and cover all dimensions. If \(\alpha=q/n\to0\), test at \(h=(\alpha/3)^{1/3}\), so \(A=3,\ B=3/q\le3\). Then
\(L(0)=1-3(3+2B)/4+O(h)<0\) uniformly for small \(\alpha\). By the unique exact major-tip zero and its known sign on either side, all ratios at or below the actual threshold must have \(h\ge(\alpha/3)^{1/3}\), hence \(A\le3\). Testing instead at \(A=1\) gives strictly positive tip sign for small \(\alpha\), since \(B=1/q\le1\); thus at the exact threshold \(1\le A_*\le3\), \(h_* \asymp \alpha^{1/3}\). Evaluating the tip expansion at its zero gives
\[
 A_*^2(1+2/q)=4+O(h_*),\qquad
 h_*^3=\frac{\sqrt{q(q+2)}}{2n}\,[1+O(\alpha^{1/3})],
\]
proving the stated uniform singular threshold law.

Finally, if absolute eventual sufficiency or the strictness assertion were false, take counterexamples with \(n\to\infty\), actual tip nonnegative, and an additional nonpositive boundary direction away from an allowed tip null. If \(q/n\) is bounded away from zero along a subsequence, the preceding proportional theorem excludes them. Otherwise take a subsequence with \(q/n\to0\). If \(h\) is bounded away from zero, the bounded-eccentricity derivative convergence of that theorem (Sections 2–3 there, uniform up to \(\theta=p/n\to1\)) and its limiting determinant certificate give strict positivity: at \(\theta=1\) and any \(e\le E<1\) the limiting tip sign is strictly positive and the determinant is strictly positive everywhere, uniformly by compactness, including the ball. If \(h\to0\), the preceding bound \(A\le3\) applies and Sections 4–7 of this proof exclude them. This contradiction proves the existence of an absolute finite \(N\). No effective bound on \(N\) or full finite-dimensional classification beyond the explicitly certified pairs is claimed.

## 8. Formal evidence and review boundary

The accompanying Lean file OblateSingular143.lean checks the polynomial numerator for the limiting Schur complement, the gain identity and its endpoint value, the first boundary correction, its far-field leading-term separation, and the exact trace/mixed-derivative recovery (8). All six integer polynomial identities were locally checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, with only propext, Classical.choice, Quot.sound. Their real-variable interpretations, positivity, moment estimates, coefficient construction, weighted comparison, and compactness are analytic prose, not end-to-end kernel proofs.

The central new ingredients are (i) exact transport subtraction retaining the small diffusion factor \(B\); (ii) weighted flux compatibility making every formal boundary correction smooth; (iii) two-stage polynomial/exponential barriers to get the decaying boundary derivative errors uniformly through \(t=h^{-2}\); (iv) the manifestly positive gain polynomial and nonnegative far-field first correction. Independent review should reconstruct these four steps and the stated earlier dependencies. This is a complete author-level eventual theorem and a uniform threshold asymptotic, not a proof of all remaining finite multiplicities, an effective bound on \(N\), or a new counted original problem.
