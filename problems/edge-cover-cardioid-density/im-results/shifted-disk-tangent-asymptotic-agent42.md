# Exact first-order finite-degree tangent angle at zero

Agent 42, 1 December 2026. **Analytic companion theorem, independent review and external priority adjudication pending.** This closes the coefficient gap in [degree-preserving-amplifier-agent42.md](degree-preserving-amplifier-agent42.md) and [translated-tangent-sector-agent42.md](translated-tangent-sector-agent42.md). It is not a new original Q29 count.

## Theorem

Use the notation of the unrestricted optimal-sector theorem:
\[
 D(s)=1-e^{-s},\quad
 \theta_*=\beta_*-\phi(\beta_*),\quad
 s_*=y_*(\cot\beta_*+i),\quad y_*=\pi+\beta_*+\phi(\beta_*).
\]
The graph and tree tangent infima \(\alpha_{d+1}^{G},\alpha_{d+1}^{T}\) are the least absolute arguments of limiting directions of nonzero edge-cover roots approaching zero with maximum degree at most \(d+1\), as defined in the amplifier note.

**Exact asymptotic.** Both limits exist and equal the same explicit constant:
\[
 \boxed{
 \lim_{d\to\infty} d(\alpha_{d+1}^{G}-\theta_*)
 =\lim_{d\to\infty}d(\alpha_{d+1}^{T}-\theta_*)
 = K:=y_*-\Im D(s_*)=4.81180812700429\ldots .
 }
\]
More precisely, for every \(\varepsilon>0\), for all sufficiently large \(d\), some \(\rho_d>0\) has the property that
\[
 0<|z|<\rho_d,\qquad
 |\arg z|\le\theta_*+(K-\varepsilon)/d
\]
is zero-free for all graphs of maximum degree at most \(d+1\), including the labeled dangling/free-edge extensions. The upper bound by actual bounded-degree tree roots is already proved in the amplifier note. No matching first-order formula for the all-radius angle, exact finite-\(d\) angle, or uniform lower bound on \(\rho_d\) is asserted.

## 1. Two simultaneous exact inequalities on the deficit \(p=1-q\)

Fix \(\beta=\beta_*\) and \(0<\varepsilon<K\). The smaller angles are covered by the unrestricted theorem, so take
\[
 z=r e^{i\theta},\quad
 \theta_*\le\theta\le\theta_*+(K-\varepsilon)/d,\quad
 \eta=\beta-\theta .
\]
For \(d\) large this is a compact range with \(\eta\) close to \(\phi_*=\phi(\beta_*)>0\). Set
\[
 a=a_d=1/2-1/d,\qquad c=c_d=(1-1/d)/d.
\]
Thus \(a\to1/2\), \(dc\to1\), but \(1-dc=1/d>0\) for each fixed \(d\). Define real linear functionals
\[
 J_\gamma(u)=\Im(e^{i\gamma}u),\qquad
 L_\gamma(u)=-\Im(e^{-i\gamma}u).
\]
A nonzero dangling ratio \(q\) will satisfy the following two inequalities on \(p=1-q\):
\[
 \boxed{\quad
 J_\eta(p)\ge a r\sin\beta,\qquad
 L_\beta(p)\ge(1+a)\sin\beta\,|p|^2-c r\sin\eta .
 \quad} \tag{I}
\]
The second is a shifted quadratic disk. Its affine slack is essential: it retains the \(1/d\) translation in the coefficient amplifier, whereas the unshifted logarithmic cone loses the term \(-\Im D(s_*)\).

We prove invariance for the exact recursion \(q'=f_z(W)=(1-W)/(1+z-W)\), with \(W=\prod_{j=1}^m q_j\) and \(m\le d\). Empty product gives the zero ratio, treated separately. For nonempty nonzero child ratios let
\[
 p_j=1-q_j,\quad D=1-\prod_j(1-p_j).
\]
The next deficit is \(p'=z/(z+D)\). By direct multiplication, the two inequalities (I) for \(p'\) are equivalent, respectively, to
\[
 L_\beta(z+D)\ge a\sin\beta\,|z+D|^2, \tag{L}
\]
\[
 J_\eta(D)+c\sin\eta\,|z+D|^2\ge a r\sin\beta. \tag{U}
\]
Indeed \(J_\eta(p')=rL_\beta(z+D)/|z+D|^2\), \(L_\beta(p')=rJ_\eta(z+D)/|z+D|^2\), and \(J_\eta(z)=r\sin\beta\). We will verify (L) and (U) uniformly for all allowed products for each sufficiently large fixed \(d\) and sufficiently small \(r\).

## 2. Geometry of (I)

We use the elementary strict parameter bounds
\[
 1.24<\beta_*<1.26,\qquad .197<\phi_*<.218.
\]
They follow from the implicit equation
\[
 \sin\phi=\sin\beta\,e^{-(\pi+\beta+\phi)\cot\beta},
 \qquad
 \phi'=\frac{\pi+\beta+\phi}{\sin^2\beta(\cot\phi+\cot\beta)}.
\]
At \(\beta=1.24\), \(.197<\phi<.198\) and \(.956<\phi'<.961\); at \(\beta=1.26\), \(.217<\phi<.218\) and \(1.049<\phi'<1.054\). The function \(\phi\) is strictly increasing and the critical point of \(\beta-\phi\) is unique by the prior theorem. These elementary bounds are certified using exact rational Taylor bounds in [shifted-disk-constants-agent42.py](../sims/shifted-disk-constants-agent42.py); the proof only uses the coarse intervals, not a decimal value of \(K\).

Hence for large \(d\) we may assume \(.19<\eta<.23\), \(a\ge.48\), \(c<.01\). Write \(p=x+iy\). Solving the two linear inequalities (I) for \(x\) gives
\[
 x\ge A|p|^2+B r,\quad
 A=\frac{(1+a)\sin\beta\cos\eta}{\sin(\beta+\eta)},\quad
 B=\frac{a\sin\beta\cos\beta-c\sin\eta\cos\eta}{\sin(\beta+\eta)}.
\]
Here \(A>1.3\), \(B>.12\) by \(\sin\beta>.94,\cos\beta>.30,\cos\eta>.97\). Completing the square in the second inequality (I) shows
\[
 x\le\frac{1+\csc\beta}{2(1+a)}+O(cr)<.70
\]
for sufficiently small \(r\), uniformly in these parameter intervals. Thus \(q=1-p\) has real part greater than .30, and \(|q|^2=1-2x+|p|^2<1\). In particular \(t=-\log q\) is defined by the principal logarithm, has positive real part, and is uniformly bounded. Also
\[
 -\eta\le\arg p\le\beta+O(c)
\]
because \(J_\eta(p)>0\), \(L_\beta(p)/|p|\ge-c r\sin\eta/|p|\ge-c\sin\eta/.12\), and \(x>0\). The width of this \(p\)-cone is less than \(\pi/2\) for all sufficiently large \(d\).

The logarithms \(t\) lie in a fixed pointed cone
\[
 -\arctan(.6)\le\arg t\le1.4<\pi/2. \tag{2}
\]
For the lower angle, when \(y<0\), \(|y|\le x\tan\eta\). Use
\[
 |\Im t|\le\frac{x\tan\eta}{1-x},\quad
 \Re t=-\log(1-x)-\tfrac12\log(1+(y/(1-x))^2)
 \ge \frac{x}{1-x/2}-\frac{\tan^2\eta\,x^2}{2(1-x)^2}.
\]
The last inequality follows by the power series for \(-\log(1-x)\) and \(\log(1+u)\le u\). Dividing by \(x/(1-x)\), using \(x<.7,\tan\eta<.235\), bounds the ratio \(|\Im t|/\Re t\) by
\[
 .235\big/(.3/.65-.235^2\cdot.7/(2\cdot.3))<.6 .
\]
For the upper angle, near \(p=0\) use \(t=p+O(|p|^2)\) and the upper \(p\)-cone bound. Away from zero use compactness at \(r=0\): there the inequalities imply \(\Re(1/p-1)>0\) since \(A>1.3\), and \(J_\beta(1/p-1)\ge a\sin\beta>0\). Therefore \(u=(1/p-1)^{-1}\) has argument strictly below \(\beta\) and is in the right half-plane. The principal logarithm \(t=\log(1+u)\) has upper argument strictly below \(\beta\) as well (argument of each integrand \(u/(1+v u)\), \(0\le v\le1\), lies between 0 and \(\arg u\)). This strict margin away from \(p=0\) persists for small \(r\), giving (2). The compactness is uniform over \(a\in[.48,.5]\), \(\eta\in[.19,.23]\); \(q\) remains away from zero.

We also need quantitative curvature. For small \(p\), \(t=p+p^2/2+O(|p|^3)\) and the exact identity \(L_\beta(p^2)=2x L_\beta(p)-\sin\beta |p|^2\) give
\[
 L_\beta(t)\ge
 ((a+1/2)\sin\beta-O(|p|))|p|^2-O(cr).
 \tag{3}
\]
The constants are absolute on the fixed parameter intervals, and \(|p|/|t|\to1\) uniformly as \(p\to0\). For \(p\) away from zero, the strict upper logarithmic angle at \(r=0\) just proved and compactness give a positive lower bound for \(L_\beta(t)\). Since \(t\) is bounded, together these prove
\[
 L_\beta(t)\ge \gamma |t|^2-C_0 cr \tag{4}
\]
for some absolute \(\gamma,C_0>0\), all sufficiently large \(d\), small \(r\). In particular the sum \(S=\sum_jt_j\) lies in the broad cone (2), and \(\sum_j|t_j|\le C\Re S\). Thus \(D=D(S)=1-e^{-S}\) has positive real part and is bounded away from zero if \(|S|\) is bounded away from zero. The same estimates give \(\sum_j |p_j|\le C|S|\).

## 3. The near-identity products: both inequalities, with strict slack

Let \(T=\sum_j |p_j|\). We first prove (L) and (U) when \(T\) is sufficiently small (the threshold may depend on fixed \(d\)). The product expansion is
\[
 D=\sum_jp_j-\sum_{i<j}p_i p_j+O(T^3).
\]
The constants follow, for instance, from the elementary symmetric sums bounded by \(T^k/k!\).

For (L) use the exact mixed identity
\[
 L_\beta(p_i p_j)=\Re p_i\,L_\beta(p_j)+\Re p_j\,L_\beta(p_i)
                 -\sin\beta\,\Re(p_i\overline{p_j}).
\]
As \(0\le \Re p_j\le |p_j|\) and \(T<1\), the coefficients \(1-\sum_{j\ne i}\Re p_j\) of each \(L_\beta(p_i)\) after expansion are positive and in \([1-T,1]\). Apply (I) and \(L_\beta(z)=r\sin\eta\). Also
\[
 |z+D|^2=\left|\sum_jp_j\right|^2+O(T^3+rT+r^2).
\]
Consequently the left side minus the right side of (L) is at least
\[
 \sin\beta\left[
 (1-(1+a)T)\sum_j|p_j|^2+
 (1-2a)\sum_{i<j}\Re(p_i\overline{p_j})
 \right]+(1-mc)r\sin\eta-O(T^3+rT+r^2).
\]
The cross terms are nonnegative by the \(p\)-cone width \(<\pi/2\), and \(1-2a>0\). Since \(T^3\le d T\sum_j|p_j|^2\) and \(1-mc\ge1-dc=1/d>0\), taking \(T\), then \(r\), sufficiently small for fixed \(d\) absorbs all errors. This proves (L) including the possible scale \(T=O(r)\); the strict \(1-dc\) slack is why we use \(c=(1-1/d)/d\) rather than the limiting translation exactly.

For (U) it suffices to show \(J_\eta(D)\ge a r\sin\beta\). For \(m=1\) this is (I). For \(m\ge2\) put \(e^{i\eta}p_j=X_j+iY_j\). Here \(X_j\ge0\) by the cone width and \(Y_j\ge a r\sin\beta\). Consider first \(p_j^0=e^{-i\eta}X_j\). The product expansion in elementary symmetric sums \(e_k(X)\) gives
\[
 J_\eta(1-\prod_j(1-p_j^0))=\sin\eta\,e_2(X)+
 \sum_{k\ge3}(-1)^{k+1}\sin(-(k-1)\eta)e_k(X)\ge0
\]
for small \(T\), since the absolute value of the tail is at most \(e_2(X)(e^T-1)\). Here \(e_k\le e_2\,T^{k-2}/(k-2)!\) for \(k\ge3\), including the case \(e_2=0\).
Interpolate \(p_j(v)=e^{-i\eta}(X_j+i vY_j)\), \(0\le v\le1\). The derivative of the rotated product deficit's imaginary part is
\[
 \frac{d}{dv}J_\eta(1-\prod_j(1-p_j(v)))
   =\sum_jY_j\,\Re\prod_{i\ne j}(1-p_i(v))
   \ge\tfrac12\sum_jY_j
\]
for small \(T\), since \(|p_i(v)|\le|p_i|\) and each product differs from 1 by at most \(e^T-1\). Integrating gives at least \(m a r\sin\beta/2\ge a r\sin\beta\), as required.

By (2) we can apply this section whenever \(|S|\le\tau_d\) for some sufficiently small positive \(\tau_d\).

## 4. Products away from the identity: (L) and non-wrapping (U)

For \(|S|\ge\tau_d\) and fixed sufficiently large \(d\), (L) holds uniformly for sufficiently small \(r\). Otherwise take a sequence \(r\to0\) of failures; after a subsequence \(m\le d\) is fixed, all \(p_j,\theta\) converge, and all \(t_j\) converge because \(q_j\) stay away from zero. At the limit the nonzero \(t_j\)'s lie in \(|\arg t_j|\le\beta\): the upper angle follows from Section 2's exact \(r=0\) argument and the lower from (2). The limiting \(S=x+iy\) is in this cone and \(|S|\ge\tau_d>0\). At \(z=0\),
\[
 L_\beta(D(S))-\tfrac12\sin\beta\,|D(S)|^2
 =e^{-x}(\sin\beta\,\sinh x-\cos\beta\,\sin y)>0
\]
by \(\sin y\le |y|\le x\tan\beta<\sinh x\,\tan\beta\). This contradicts failure of (L) since \(a<1/2\).

For (U) with \(\Im S\ge0\) and \(\sin(\Im S)\ge0\), \(J_\eta(D(S))\ge0\) because \(D(S)\) has positive real part and nonnegative imaginary part. The same nonnegative bound holds for every \(\Im S\le0\), but a distinct argument is necessary since the lower logarithmic angle need not be \(-\eta\). Write \(S=x-iY\), \(Y\ge0\). The desired inequality is equivalent to
\[
 e^x\ge\cos Y+\cot\eta\sin Y .
\]
The right side is at most \(1/\sin\eta\), so this is automatic for \(x\ge h_{\max}=-\log\sin\eta\). Otherwise let \(Y_-\) be the sum of absolute imaginary parts of the individual \(t_j\)'s with negative imaginary part. By (2), \(Y_-\le .6 x<.6 h_{\max}<\pi/2-\eta=:\gamma_\eta\); the last inequality holds throughout \(.19<\eta<.23\), since \(h_{\max}<1.7\). On \([0,\gamma_\eta]\) the function
\[
 h(Y)=\log(\cos Y+\cot\eta\sin Y)
     =\log\frac{\cos(Y-\gamma_\eta)}{\sin\eta}
\]
is nonnegative, increasing, concave, and \(h(0)=0\). Each negative child log \(t_j=x_j-iY_j\) satisfies \(x_j\ge h(Y_j)\), by \(J_\eta(p_j)\ge0\) and \(p_j=D(t_j)\). Therefore \(x\ge\sum h(Y_j)\ge h(Y_-)\ge h(Y)\) (concavity and \(h(0)=0\) give the second inequality; \(Y\le Y_-\)). This proves \(J_\eta(D(S))\ge0\) for every nonpositive imaginary sum. For all these non-wrapping cases with \(|S|\ge\tau_d\), (U) follows because \(c>0\), \(\sin\eta>0\), and \(|z+D|\) is uniformly bounded away from zero for fixed \(d\), whereas \(a r\sin\beta\to0\).

## 5. The critical wrapping products: exact first-order correction

It remains to prove (U) when \(\Im S>0\) and \(\sin(\Im S)<0\). Set
\[
 G_c(S)=-\arg D(S)+\arg(1+cD(S))
       =\arg(1/D(S)+c),
\]
where there is no branch ambiguity (all involved denominators have positive real part and \(D(S)\) has negative imaginary part). We claim for every \(\delta>0\), all sufficiently large \(d\), and sufficiently small \(r\) depending on \(d\), uniformly over all such products,
\[
 G_c(S)\le \phi_*-(K-\delta)/d. \tag{5}
\]
To prove it suppose failure for arbitrarily large \(d\) and arbitrarily small \(r\), taking a countersequence with \(d\to\infty\), \(d r\to0\). By (2), a wrapping product has \(\Im S\ge\pi\) and \(\Re S\ge\pi\cot(1.4)>0\); large real part makes \(G_c(S)\to0\). Since failure forces \(G_c(S)\) close to or above \(\phi_*>0\), \(S\) stays in a compact set of the broad cone. Write \(E=\Re S-\cot\beta\,\Im S=L_\beta(S)/\sin\beta\). Equation (4) gives \(E\ge-O(dcr)= -O(r)\). Thus every limit of \(S\) lies in the unrestricted upper cone \(\arg S\le\beta\), and \(c\to0\). The unrestricted objective \(G(S)=-\arg D(S)\) has unique maximum \(\phi_*\) there, attained at \(s_*\) (the maximum on the first negative-sine interval; all later intervals strictly worse). Consequently \(S\to s_*\), \(E\to0\).

Equation (4) now implies \(\sum_j|t_j|^2\to0\), hence all individual \(t_j\to0\) uniformly. Summing the sharper (3) and using \(|p_j|/|t_j|\to1\), \(a\to1/2\), yields
\[
 d E\ge (a+1/2-o(1))d\sum_j|t_j|^2-O(d^2cr)
       \ge |S|^2-o(1)\longrightarrow |s_*|^2.
\]
The last inequality is Cauchy–Schwarz with \(m\le d\), and \(d^2cr=O(dr)\to0\). In particular \(E>0\) eventually. Writing \(S=x+iy\), the mean-value theorem and \(G(y\cot\beta+iy)\le\phi_*\) give
\[
 \phi_*-G(S)\ge(-\partial_x G(s_*)+o(1)) E .
\]
The unrestricted envelope identity \(\phi'(\beta_*)=-y_*\csc^2\beta_*\,\partial_x G(s_*)=1\) implies \(-\partial_xG(s_*)|s_*|^2=y_*\). Also \(d\arg(1+cD(S))\to\Im D(s_*)\), because \(dc\to1\). Thus
\[
 \liminf d(\phi_*-G_c(S))\ge y_*-\Im D(s_*)=K,
\]
contradicting failure of (5). As in the preceding tangent proof, the quantifiers follow by choosing the countersequence with arbitrarily small radii for each bad degree. No uniform relation between \(r\) and \(d\) is assumed in the final statement.

Take \(\delta<\varepsilon\) in (5). Since \(\eta=\beta-\theta\ge\phi_*-(K-\varepsilon)/d\), the angular margin \(\eta-G_c(S)\ge(\varepsilon-\delta)/d>0\). With the uniform lower bound on \(|D(S)|\) for wrapping products, (5) therefore implies
\[
 J_\eta(D)+c\sin\eta\,|D|^2
   =|D|^2 L_\eta(1/D+c)\ge b_\varepsilon/d
\]
for some \(b_\varepsilon>0\) independent of large \(d\). Indeed \(D\) is bounded, \(1/D+c\) has positive real part and modulus bounded below, and the difference of the arguments is in a fixed bounded range inside \([0,\pi/2]\). Replacing \(|D|^2\) by \(|z+D|^2\) costs \(O(cr)\); taking \(r\) sufficiently small for fixed \(d\) proves (U). This completes the critical case.

## 6. Exact graph induction and conclusion

Choose \(d\) sufficiently large and \(r\) sufficiently small for all the preceding estimates. For the empty child product \(q'=0\). If at least one child ratio is zero, \(D=1\) and the free ratio \(q'=(1+z)^{-1}\) obeys (I) directly from (L) and (U) with \(D=1\) (both have a positive limiting margin). All other child products of nonzero ratios satisfying (I) have \(D\ne0\), \(\Re D>0\), and \(\Re z>0\). Hence \(q'=D/(z+D)\ne0\) exists and (L), (U) prove (I) for it.

The usual exact dangling-ratio identities on auxiliary graphs now give simultaneous induction on ordinary vertices, as in the two previous sector proofs. Each nonzero ratio satisfying (I) has \(|q|<1\) by Section 2. Removing an ordinary vertex gives a product of at most \(d+1\) such ratios, or zero, hence cannot equal 1; this proves nonvanishing ordinary partition polynomials before evaluating dangling ratios of the same size. Each distinguished dangling edge consumes one unit of degree, so its grammar indeed has at most \(d\) children, as required in the invariant proof. Free-edge base factors \(1+z\) are nonzero. This covers arbitrary graphs without isolated vertices as well as rooted trees. Conjugation handles negative angles, and the unrestricted theorem covers angles below \(\theta_*\).

We have therefore proved the desired tangent exclusion at every fixed sufficiently large degree. The lower limit for graphs is at least \(K\). The tree amplifier gives upper limit at most \(K\) and graph inclusion \(\alpha^G\le\alpha^T\) sandwiches both limits, proving the exact asymptotic.

## Scope, priority, and review request

The key new idea is the simultaneous exact deficit inequalities (I), with a positive lower translation of order \(r\), a curvature term, and an upper affine slack \(c r\) of asymptotic size \(r/d\). Their equivalence to (L), (U) lets the near-identity case use the finite arity slack \(1-dc>0\), the non-wrapping case use concavity of a lower logarithmic boundary, and the critical wrap use the sharp unrestricted saddle. This captures precisely the affine loss previously visible only in the constructive amplifier.

The theorem is analytic; numerical constants are illustrative except for the coarse parameter bounds certified by the exact rational script. It does not determine the sharp finite-degree angle for any particular degree, or the all-radius first-order coefficient. The exact unrestricted Q29 disproof, graph/tree reduction priority, and original problem count are unchanged. Independent review of both this proof and the degree-preserving amplifier is requested before promotion to independently verified status.
