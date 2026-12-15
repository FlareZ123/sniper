# Effective marked interpolation: every adjacent cap s >= 150

Agent 37, 2026-12-15. **Conditional on the strengthened saturated mesh and scalar certificate passing**: [CI run 49439831086](https://github.com/FlareZ123/sniper/actions/runs/49439831086), test commit fb1510e5da98fe04dcfdce3c9cff4436f21956e5. This is a new quantitative reduction of the optional finite-order companion; no original-problem count. The earlier universal positivity contour passed independently on run 49436167417 (cutoff 365). Independent mathematical review pending.

## 1. Statement and marked derivative

For every integer \(s\ge150\), every \(n\ge s+1\), we prove
\[
 R_{n,s}>R_{n,s-1}.
\]
Thus only adjacent caps \(3\le s\le149\) remain, plus the elementary cap-one case. (The first nonsaturated order is \(n=s+1\).)

Use the weighted interpolation of [A37's limiting theorem](adjacent-critical-colour-monotonicity-agent37.md): cap \(s\), weight \(\lambda^k\) for \(k\) vertices with exactly \(s\) groups, \(0\le\lambda\le1\). Denote its tree/forest series by \(T_\lambda,F_\lambda\), critical pair in tree variable by \((\rho_\lambda,\tau_\lambda)\), and \(L_\lambda=1/(\rho_\lambda F_\lambda(\rho_\lambda))\). By that theorem \(L_\lambda\) increases. Write \(E_\lambda(x)=\sum_{j\ge2}T_{\lambda^j}(x^j)/j\),
\[
 P_\lambda(x,Y;u)=\exp\left(u(Y-1)+\sum_{j\ge2}u^j(F_{\lambda^j}(x^j)-1)/j\right),\quad
 a_j=[u^j]P_\lambda,\quad h=\sum_{j<s}a_j+\lambda a_s .
\]
Then \(\Psi_\lambda(x,y)=xh(x,e^{y+E_\lambda(x)},\lambda)\), \(G_\lambda=y-\Psi_\lambda\), \(T_\lambda=\Psi_\lambda(x,T_\lambda)\), \(F_\lambda=e^{T_\lambda+E_\lambda}\). Dot means partial \(\lambda\) derivative at fixed \(x,Y\) for \(h\) and at fixed \(x\) for \(E,T,F\). Implicit differentiation gives the exact normalized derivative
\[
 D_{s,\lambda}(x)=\frac{\dot T_\lambda-L_\lambda x\dot F_\lambda}{x^{s+1}}
 =\frac{(1-L_\lambda xF_\lambda)U_\lambda+F_\lambda(h_Y-L_\lambda)V_\lambda}{1-(\Psi_\lambda)_y},
 \quad U_\lambda=\dot h/x^s,\ V_\lambda=\dot E_\lambda/x^s.                 \tag{1}
\]
At the critical point \(xF_\lambda h_Y=1\) and \(h_Y=L_\lambda\). Both numerator terms vanish there. The zero of the denominator is simple in the local square-root variable, so (1) is bounded at the critical point. The division at \(x=0\) is removable: every marked vertex consumes at least \(s+1\) vertices including itself and its children. The coefficients of the derivative are exact derivatives of finite weight polynomials, including at the endpoints.

Let subscript \(\infty\) denote saturated quantities. The limiting function is the [universal defect](universal-cut-extension-agent37.md),
\[
 D_\infty=(1-L_\infty xF_\infty)M/(1-T_\infty F_\infty),\quad
 M=\exp((F_\infty-1-x)/x+\sum_{j\ge2}(F_\infty(x^j)-1-x^j)/(j x^j)).
\]

## 2. Saturated analytic domain and explicit margins

The strengthened certificate [uniform_marked_tail_agent37.py](../sims/uniform_marked_tail_agent37.py) reuses the A7 dyadic covering and A37 universal contour, with \(Q=2^{72}\), \(R\) the downward-rounded \(11r_0/10\), and \(c_a,c_b\) as in those proofs. It requires the following stronger data:
- every nonlocal cell has \(|1-T_\infty F_\infty|\ge1/1000\) throughout its parameter cell;
- on every nonlocal real cut interval \(\Im D_\infty\ge1/1000\) (the real positive higher-argument multiplier can only increase the certified jump);
- the local two-root disk has radius at least \(1/10000\) in \(x\) and radius \(3/50\) in \(y\), with \(v=\Im T_\infty>0\) on its upper bank;
- \(|T_\infty|<3/5\) on the outer circle, and its dyadic upper bound on \(|D_\infty|\), plus 1, is less than \(2^{22}\).
These are outward-rounded tests on a glued covering, not sampled estimates.

We also need a bound throughout the slit disk. For real \(x\in(\rho,R]\), \(T_\infty=u+iv\), \(Y=e^{u+E_\infty}\). The analytic trapping argument in the extended-cut proof works with the enlarged box \(0.48<u<0.56,\ 0<v<0.3\). Indeed \(R<0.263,\ R-\rho<0.025,\ R/\rho<1.101\). Within the box \(\arctan(v/u)=Y\sin v\) (both arguments in \((0,1)\)); the same arctangent estimate gives \(1-v^2/(3u^2)\le Yu\le1\), hence \(u\le\tau\). At \(u=0.48\), \(u e^{u+0.071}<1-0.3^2/(3(0.48)^2)\), excluding that boundary. Put \(d=\tau-u\le0.08,\ b=E_\infty(x)-E_\infty(\rho)\le0.54(0.025)\). At \(v=0.3\), the modulus identity from the extended-cut proof gives
\[
 \log(x/\rho)+A_0(x)-A_0(\rho)
 \ge \tfrac12(z^2-z^4/2)+(31/20)(0.3^2/2-0.3^4/24)
 -\left({d^2\over2\tau^2(1-d/\tau)}+{d^2\over2\tau}+{b\over\tau(1-b)}\right),
\]
where \(A_0=\sum_{j\ge2}(F_\infty(x^j)-1)/j,\ z=0.3/0.56\).
The right side exceeds 0.12 by the scalar test, whereas the left side is less than 0.12 using \(A_0'\le2x/(1-x)\). Continuity excludes this last boundary. Thus \(|T_\infty|^2<0.56^2+0.3^2<(2/3)^2\) on the cut. The maximum modulus principle applied on the slit disk, with the bounded local endpoint and the outer-circle bounds, proves \(|T_\infty|<2/3\) throughout.

On the base local disk let \(w=x-\rho,\ z=T_\infty(x)-\tau\), \(\alpha=(\Psi_\infty)_x(\rho,\tau)>11/5,\ \beta=(\Psi_\infty)_{yy}=1+1/\tau\in(27/10,3)\). The scalar test checks derivative majorants \(M_{xx}<32,M_{xy}<10,M_{yyy}<20,M_{yy}<5\) on \(|x|\le0.251,|y|\le0.62\). Taylor's theorem at a root gives
\[
 (\alpha-M_{xx}|w|/2-M_{xy}|z|)|w|
 \le(\beta/2+M_{yyy}|z|/6)|z|^2 .
\]
Since \(|w|\le1/5000,\ |z|\le3/50\), the scalar inequalities imply \(|z|>(9/10)\sqrt{|w|}\). Then
\[
 |G_{\infty,y}|\ge(\beta-M_{yyy}|z|/2)|z|-M_{xy}|w|>\sqrt{|w|}.
\]
In particular, on the full saturated slit disk away from \(|x-\rho|<10^{-6}\), the denominator is larger than \(2^{-10}\): use this inequality for local cells and the strengthened mesh for all other cells. The local estimates apply in complex \(x\), not just on the real cut.

## 3. Uniform perturbation at large s

All estimates here are for real \(\lambda\in[0,1]\), uniformly in it. Use \(r=0.27\) and \(|y|\le1.1\). The weighted counts lie between cap \(s-1\) and saturation and agree through degree \(s\). The elementary bound \(f_n\le6^{n-1}\) gives, for \(j\ge2\), \(q=|x|^j\),
\[
 |T_{\lambda^j}(x^j)-T_\infty(x^j)|,\ |F_{\lambda^j}(x^j)-F_\infty(x^j)|
 \le {q(6q)^s\over1-6q}\le 2q\,2^{-s}r^{j-2}.
\]
Here \(6r^2<1/2\), and \(s\ge1\). Hence the summed subordinate exponent errors are less than \(2^{-s}\). The subordinate exponent bounds are \(|E_\lambda|<0.075\), \(|A_0|<0.1\); \(F=e^{y+E_\lambda}\) at fixed \(y\) has \(|F|<4,\ |F-1|<3\). The group generating function \(P_\lambda\) on \(|u|=2\) has modulus at most \(e^8<2^{12}\), since \(|F_{\lambda^j}(x^j)-1|\le2r^j\). Its omitted group tail beyond \(s-1\), including the fractional term at \(s\), is at most \(2^{13-s}\). At \(u=1\) the exponent difference versus saturation is \(<5\,2^{-s}\), and both exponent moduli are less than 4. Thus
\[
 |G_\lambda-G_\infty|<2^{20-s}.
\]
On the smaller domain \(|x|\le0.265,\ |y|\le1.05\), Cauchy's estimates on radii 0.005,0.05 give the \(y\)-derivative error \(<2^{25-s}\) and every mixed derivative of order at most three error \(<2^{50-s}\). The same estimates from \(|\Psi_\lambda|<2^5\) give absolute derivative bounds \(2^{40}\) for \(G_\lambda,G_\infty\) up to order three. The sharper real positive-coefficient majorants apply to the weighted \(\Psi_\lambda\) as well, since its coefficients are dominated by saturation.

On \(0.22\le |x|\le0.27,\ |y|\le1.1\), separate the singleton pole exactly:
\[
 P_\lambda(x,e^{y+E_\lambda};u/x)=(1-u)^{-1}
 \exp(u V_1+\sum_{j\ge2}u^j V_j/j),
 \quad V_1=(e^{y+E_\lambda}-1-x)/x,\quad
 V_j=(F_{\lambda^j}(x^j)-1-x^j)/x^j .
\]
The right exponential, denoted \(C_\lambda(u)\), has \(|V_1|<15,\ |V_j|\le11r^j\). On \(|u|=2\), \(|C_\lambda|<e^{34}<2^{52}\); on \(|u|=1\), \(|C_\lambda|<e^{17}<2^{25}\). The identity says \(a_s/x^s=\sum_{j\le s}[u^j]C_\lambda\), whose tail error is \(<2^{52-s}\). The normalized subordinate exponent difference from \(C_\infty(1)\) is at most \((4/0.22+2/(1-r))2^{-s}<2^{6-s}\); exponential comparison adds at most \(2^{31-s}\). Thus the first source term \(a_s/x^s\) differs from \(C_\infty(1)=M_\infty(x,y)\) by \(<(2^{52}+2^{31})2^{-s}\).

For the remaining source use the marked-count inequality from the limiting theorem, \(|\partial_\lambda F_{\lambda^j}(x^j)/j|,|\partial_\lambda T_{\lambda^j}(x^j)/j|\le2|x|^{js}\). It applies by \(r^2<3/40\), and coefficient positivity extends the real bounds to complex \(x\). The sum of absolute group coefficients is \(<e^4<2^6\). Therefore the higher-argument part of \(\dot h\) has modulus \(<2^8 |x|^{2s}\), and \(|\dot E_\lambda|<4|x|^{2s}\). Since \(|x|<1/2\), we obtain
\[
 |U_\lambda-M_\infty(x,y)|<2^{54-s},\quad
 |V_\lambda|<2^{2-s},\quad |h_Y|<2^6.
                                                               \tag{2}
\]
The normalized source is evaluated at fixed \(x,y\) here. Also \(|M_\infty|<2^{25}\), and on \(|x|\ge0.23\), its \(y\)-derivative is \(M_\infty e^{y+E_\infty}/x\), with modulus \(<2^{30}\). All these constants have generous explicit scalar margins.

## 4. Moving critical point and local chart

Fix \(s\ge150\), \(\eta=2^{-120}\). The map \((G,G_y)\) has at the saturated critical point Jacobian \(\begin{pmatrix}-\alpha&0\\G_{xy}&-\beta\end{pmatrix}\); its inverse has maximum-row-sum norm less than 4 by the local majorants. On the closed real maximum-norm box of radius \(\eta\) about that point, the map \(z\mapsto z-J_\infty^{-1}(G_\lambda(z),G_{\lambda,y}(z))\) is a contraction: its displacement at the center is \(<4\,2^{25-s}<\eta/2\), and its derivative norm is bounded by \(4(2^{50-s}+2^{42}\eta)<1/2\). The derivative bound follows by integrating the uniformly bounded derivatives of order at most three along line segments (the factor 4 in \(2^{42}\) accounts for row sums). It maps the box into itself, giving a real positive critical pair within \(\eta\). The uniqueness proof in the limiting theorem identifies it with the actual pair. The critical forest value changes by \(<16\eta\) using \(|E_\infty'|<1\), its subordinate error \(2^{-s}\), and the exponential derivative bound 4. Hence \(|L_\lambda-L_\infty|<2^{10}\eta\), since both critical products are \(>1/3\); also \(|L_\lambda|<3\).

For local coordinates put \(x_\lambda(t)=\rho_\lambda(1-t^2)\), \(y_\lambda(t,u)=\tau_\lambda+tu\), and \(K_\lambda=G_\lambda(x_\lambda(t),y_\lambda(t,u))/t^2\), analytic at \(t=0\) by the critical equations. Let \(a=(2\rho\alpha/\beta)^{1/2}\in(0.6,0.8)\). The upper bound follows from \(\alpha=\tau/\rho+E_\infty'+\tau A_0'<7/2\), and the lower from \(\rho\alpha>\tau\). On \(|t|\le1/100,\ |u+a|\le1/10\), the saturated Taylor error relative to \(\rho\alpha-\beta u^2/2\) is bounded by
\[
 M_{xx}\rho^2|t|^2/2+M_{xy}\rho |t||u|+M_{yyy}|t||u|^3/6<1/20 .
\]
This is smaller than the quadratic modulus even on \(|u+a|=1/20\). Thus there is exactly one simple root \(u_\infty(t)\) inside that circle, analytic in \(t\). At that root \(|K_{\infty,u}|>1\) by
\[
 |K_{\infty,u}+\beta u|\le10\rho |t|+20|t||u|^2/2
\]
and \(|u|>1/2\).

The critical-pair shifts change the numerator of \(K\) by at most \(32\eta+2^{20-s}\) on \(|t|=1/100\): both local first derivatives of \(G_\infty\) are less than 8 in modulus by the displayed majorants, and \(|x_\lambda-x_\infty|\le2\eta,\ |y_\lambda-y_\infty|\le\eta\). Divide by \(|t|^2\) and use the maximum modulus principle to obtain \(|K_\lambda-K_\infty|<2^{-100}\) on the disk, uniformly in \(u\) above. Rouché on the radius \(2^{-95}\) circle about \(u_\infty(t)\), using \(|K_{\infty,u}|>1\) and \(|K_{\infty,uu}|\le2^{40}\), gives the unique perturbed negative-branch root with \(|u_\lambda(t)-u_\infty(t)|<2^{-95}\). Thus the tree values at their corresponding local coordinates differ by \(<\eta+|t|2^{-95}<2^{-100}\). The simple roots and real coefficients give a real Taylor series in \(t\) and the upper cut corresponds to \(t=-i w,\ w>0\). Identification with the global continuation is given next.

## 5. Global continuation and closeness of D

Away from \(|x-\rho|<10^{-6}\) in the saturated slit disk, the saturated derivative is at least \(2^{-10}\). Apply Rouché at its actual root on a \(y\)-circle of radius \(\epsilon=2^{-90}\). The linear term dominates \(2^{20-s}+2^{40}\epsilon^2/2\), so the unique simple root of \(G_\lambda\) lies within \(\epsilon\). These disks centered at the analytic saturated root glue by uniqueness and continuity; the branch through zero is the weighted series, since \(G_\lambda(0,y)=y\). On the local-chart overlap below the real critical point, take \(x=\rho(1-(1/200)^2)\). The corresponding real \(t_\lambda\) differs from \(1/200\) by \(<2^{11}\eta\) (difference of square roots). On \(|t|\le0.006\), the derivative of \(u_\infty\) is \(<2^8\) by Cauchy on its 0.01 disk. Thus the local chart value at this \(x\) differs from the saturated value by \(<2^{-100}+4(2^{11}\eta)<\epsilon\). The local and global roots coincide by uniqueness, hence glue by the identity theorem on their connected overlap; the local chart covers the omitted disk and the interval between the two critical radii. Conjugation gives the lower side. This yields a single weighted continuation on \(|x|<R\) slit from \(\rho_\lambda\), with bounded critical chart. In particular there are no other zeros of the denominator of (1).

For \(|x|\ge0.23\) in the global region, the tree error is \(<\epsilon\). At these roots the \(y\)-derivative majorant \(M_{yy}(0.27,0.7)<16\) applies (since \(|T_\infty|<2/3\)). Thus the denominator error is \(<2^{25-s}+16\epsilon<2^{-85}\); the weighted denominator is \(>2^{-11}\). The source error relative to \(M_\infty(x,T_\infty)\) is \(<2^{54-s}+2^{30}\epsilon<2^{-59}\); the forest error \(<4(\epsilon+2^{-s})<2^{-87}\). The factor \(1-LxF\) has modulus \(<8\) and changes by \(<2^{-86}\). The second normalized numerator term in (1) is \(<2^{11-s}\), by (2). Therefore its full numerator differs from the universal numerator by \(<2^{-55}\), and the universal numerator has modulus \(<2^{28}\). Dividing gives
\[
 |D_{s,\lambda}(x)-D_\infty(x)|<
 2^{11}2^{-55}+2^{28+21}2^{-85}<2^{-35}.                  \tag{3}
\]

On the local \(t\)-circle \(|t|=1/100\), the corresponding denominator moduli are \(>2^{-7}\) and \(>2^{-8}\), using \(G_{\infty,y}=t K_{\infty,u}\) and the perturbation bounds. The local numerator difference is \(<2^{-58}\), denominator difference \(<2^{-60}\): the \(x,y\) shifts are \(<2^{-119},2^{-100}\), respectively; the universal numerator \((1-L_\infty x e^{y+E_\infty})M_\infty(x,y)\) has modulus \(<2^{28}\) on the annulus and \(x,y\) derivative bounds \(2^{40}\) by Cauchy on the smaller annulus/domain. Add the source error \(8\,2^{54-s}\), the \(L\) shift \(2^{10}\eta\) times \(|xF M|<2^{26}\), and the subordinate numerator error \(2^{11-s}\); these give the stated numerator difference (forest subordinate changes also contribute less than \(2^{28-s}\)). The denominator derivative majorants \(10,5\) and \(2^{25-s}\) suffice for the stated denominator difference. Hence
\[
 |D_{s,\lambda}(x_\lambda(t))-D_\infty(x_\infty(t))|
 <2^8 2^{-58}+2^{28+15}2^{-60}<2^{-16}.
\]
Each function is analytic in the full local \(t\)-disk, including zero by the cancellation in (1); their difference is real at zero. For \(0<w\le1/200\), Cauchy's coefficient bound gives its imaginary part at \(t=-iw\) in absolute value at most \(200\,2^{-16}w\). The extended-cut theorem gives \(\Im D_\infty>v/13\ge w/26\) (the saturated local root has \(-\Re u_\infty>1/2\)). Since \(200\,2^{-16}<1/26\), the weighted jump is positive on this entire moving local cut.

For the remainder of the real cut, \(x-\rho_\lambda\ge\rho_\lambda(1/200)^2>10^{-6}\), and \(\rho_\lambda\ge\rho\). Estimate (3) applies. In a base local cell the saturated jump is \(>v/13\), with \(x-\rho<0.7v^2\) by the extended-cut proof, giving \(v>0.001\). In a nonlocal cell the strengthened mesh gives jump at least 0.001. In both cases (3) preserves positivity. On \([c_a,c_b]\) it gives jump at least \(1/2000\). On the outer circle it gives \(|D_{s,\lambda}|<2^{22}\) from the certified universal outer bound. This proves positive jump everywhere, including arbitrarily near the actual moving singularity, without subtracting two almost equal unnormalized series.

## 6. All coefficients and integration

For \(k\ge380\), the slit integral and the bounded local chart imply
\[
 [x^k]D_{s,\lambda}>
 {c_b^{-k}\over2000000}-2^{22}R^{-k}>0.
\]
The exact scalar test verifies \((R/c_b)^{380}/2000000>2^{22}\). For \(1\le k\le380\), apply (3) on the circle \(|x|=23/100\) strictly inside both radii. Cauchy's formula bounds the absolute coefficient difference by \(2^{-35}(23/100)^{-k}\). The finite exact universal recurrence verifies
\[
 (23/100)^k\big(a_k-(1161/500)b_{k-1}\big)>2^{-34}
\]
for every one of these indices; \(L_\infty<1161/500\) from the existing critical bracket. So \([x^k]D_{s,\lambda}>0\) also there. The \(k=0\) coefficient is 1 by the first marked object.

For \(n=s+1+k\), all these inequalities mean \(\dot t_n>L_\lambda\dot f_{n-1}\ge L_0\dot f_{n-1}\), since the coefficient derivative of the forest polynomial is nonnegative and \(L_\lambda\ge L_0\). Integrate in \(\lambda\) from 0 to 1:
\[
 t_n^{(s)}-t_n^{(s-1)}>L_{s-1}(f_{n-1}^{(s)}-f_{n-1}^{(s-1)}).
\]
The prior sharp all-size upper theorem says \(R_{n,s-1}<L_{s-1}\). Cross multiplication now proves the claimed adjacent comparison for every \(s\ge150,n\ge s+1\). Orders \(n\le s\) stabilize exactly.

## 7. Scope

This replaces the previously noneffective large-cap cutoff by 150 if the exact strengthened certificate passes. It also gives a direct uniform proof of the stronger marked coefficient inequality throughout that tail, rather than relying on the polynomial transfer and compression overlap. No theorem for the remaining finite caps \(3\le s\le149\) beyond their known eventual comparison and exact near-saturation band is claimed here. The finite cap residual still needs a practical effective order cutoff and exact closure. The numerical constants are deliberately conservative; the analytic argument is not Lean formalized.
