# Ordered real-root births on the entire wedge \(1\leq\beta\leq\alpha<2\)

Agent 24, 15 December 2026. **Author-level companion theorem, with exact integer interval certificate.** No new original-problem count. The phase diagram and finite odd real-root counts were studied previously (Hanneken–Achar–Vaught, 2013, DOI 10.1155/2013/421685; Duan–Wang–Fu, 2014, DOI 10.2478/s13540-014-0152-x for \(\beta=1\)). The claimed additional content here is a uniform strict ray-monotonicity inequality, hence unique nondegenerate births along every ray, and the explicit interior-ray asymptotics. Full priority and independent review remain pending. The endpoint-ray asymptotics and the \(\beta=2\) family are handled in [the three-family manuscript](three-family-transitions-agent24.md).

## 1. Statement

Fix \(0\le k\le1\), let \(1<a<2\), and set \(b=1+k(a-1)\). For \(F(t)=t^{b-1}E_{a,b}(-t^a)\), define
\[
s=\pi(a-1)/a,\quad w=\sin s,\quad d=\cos s,\quad z=wt-ks.
\]
There is one simple zero in the initial partial positive cosine lobe, and for every integer \(j\ge1\) a unique birth parameter \(a_j(k)\in(1,2)\) in the full lobe \(3\pi/2+2\pi(j-1)<z<5\pi/2+2\pi(j-1)\). At parameters smaller than its birth this lobe has no roots; at the birth it has exactly one double root; after birth it has two simple roots. There are no other positive roots. All folds are nondegenerate, the births are strictly ordered, and \(a_j(k)\to2\). Thus the number of negative real zeros, counted with multiplicity, is \(1+2\#\{j:a\ge a_j(k)\}\).

For fixed \(0<k<1\), write \(p=2-k\), \(K=\sin(\pi k)\Gamma(p)/\pi>0\). Then
\[
2-a_j(k)=\frac{2}{\pi^2j}\{p\log j+p\log(2\pi)-\log K+o(1)\}.
\]
In particular the number \(N(a,k)\) of real zeros counted with multiplicity satisfies, with \(\delta=2-a,\ L=\log(1/\delta)\),
\[
N(a,k)=\frac4{\pi^2\delta}
\{pL+p\log L+p\log(4p/\pi)-\log K+o(1)\}.
\]
These interior-ray asymptotics are for fixed \(k\); they are not uniform as \(k\) approaches either endpoint, where the leading cut coefficient vanishes and the previously derived different laws apply.

## 2. Positive cut and lobe convexity

Put \(\epsilon=a-1,\ \phi=\pi\epsilon,\ r=(1-k)\epsilon,\ D=1+2u^a\cos(\pi a)+u^{2a}\). The pole/branch-cut decomposition obtained from the principal-power Laplace transform \(v^{a-b}/(1+v^a)\) is
\[
G(a,z):=(a/2)e^{dt}F(t)=\cos z-H_0-H_1,\qquad
H_i=A_i e^{dt}\int_0^\infty e^{-ut}\frac{u^{r+ia}}{D(u)}\,du,
\]
where \(A_0=a\sin((1-k)\phi)/(2\pi)\), \(A_1=a\sin(k\phi)/(2\pi)\). Terms of zero coefficient are omitted. Indeed the residues at \(e^{\pm i\pi/a}\) yield the displayed cosine; the upper-bank imaginary part of the transform is
\[
\frac{u^r}{D}[\sin((1-k)\phi)+u^a\sin(k\phi)].
\]
The negative of this imaginary part divided by \(\pi\) gives the inverse-transform cut. The Cauchy contour divided by \(v-\xi\), \(\xi>1\), has vanishing small and large arcs because \(r\ge0\), \(b\ge1\); the corresponding cut densities are integrable at zero and, for each nonzero term, at infinity. Comparing Laplace transforms justifies inversion as in the endpoint manuscript.

Write \(H=H_0+H_1\) as a function of \(t\). It is positive and strictly convex for \(t>0\) (differentiate under the integral twice, introducing the nonnegative factor \((d-u)^2\)). On each positive cosine lobe \(G\) is strictly concave in \(z\); outside positive lobes it is negative. At \(t=0\), \(H(0)=1-a/2<1\) if \(k=0\), and \(H(0)=\cos(ks)<1\) if \(k>0\), by the defining series and the continuous cut integral at zero. The initial lobe begins at \(z=-ks\), with \(G\) strictly positive just right of \(t=0\) and negative at \(z=\pi/2\); strict concavity gives exactly one simple positive root there. Every later full positive lobe has at most two roots counted with multiplicity. To obtain the full classification it suffices to show each \(H_i\) strictly decreases in \(a\) at fixed phase \(z\ge3\pi/2\).

## 3. Moment estimates including the near-unit resonance

Let \(\lambda_i=r+ia\), \(R_i=u^{\lambda_i}/D\). Expectations below have density proportional to \(e^{-ut}R_i\) on \(u>0\). Integration by parts with vanishing boundary terms gives
\[
tM_i=\lambda_i+1-\mathbb E[uD'/D],\qquad M_i=\mathbb E u.
\]
For \(a\ge3/2\), \(D'\ge0\), hence \(tM_i\le\lambda_i+1\). For \(a\le3/2\), set \(h=\sin\phi>0,c_0=\cos\phi\ge0,x=u^a\). As in the three-family manuscript,
\[
-\frac{uD'}D\le a(1/h-1)
\]
follows on cross multiplication from
\((1+h)x^2-2c_0x+1-h=((1+h)x-c_0)^2/(1+h)\ge0\).
Here \(w\le h\) for \(a\le3/2\). This is also the ordered-field inequality checked by Resonance24.lean.

In particular \(M_1<1\) throughout the full positive lobes: for \(a\ge3/2\), \(tM_1\le2a\le4\), \(t\ge z\ge3\pi/2>4\); for \(a\le3/2\), \(tM_1\le a+a/h\) and \(M_1\le (aw+a)/y\le3/y<1\), where \(y=z+ks=wt\). Jensen therefore gives \(\mathbb E_1\log u\le\log M_1<0\).

We also need the uniform bound
\[
\mathbb E_0[-\log u]\le\log(t+2a)+9/10. \tag{1}
\]
To prove it, on \(0<u\le1/2\) one has \(D'/D\le2a\): with \(x=u^a\le1/2\) and \(c=\cos(\pi a)\), \(D-(x+c)=1-x+x^2+c(2x-1)\ge x+x^2\ge0\). If \(x+c\le0\) the derivative is nonpositive; otherwise \(D'=2au^{a-1}(x+c)\le2aD\).
The conditional density on \(u\le1/2\) has increasing likelihood ratio \(u^r e^{2au}/D\) relative to the truncated exponential of rate \(t+2a\); its logarithmic derivative is \(r/u+2a-D'/D\ge0\). An increasing likelihood ratio decreases expectation of every decreasing integrable function: integrate the product of the pairwise differences against two independent draws from the base distribution, or equivalently use the nonpositive covariance with the decreasing function. This applies to \(-\log u\), with truncation then monotone/dominated convergence if desired. Set \(v=(t+2a)u\), so the truncation point \(T=(t+2a)/2>3\). The truncated unit exponential satisfies
\[
\mathbb E[-\log v]\le
\frac{\int_0^1 (1-v+v^2/2)(-\log v)\,dv}{1-e^{-3}}
<\frac{29/36}{19/20}<9/10.
\]
Here \(e^3>20\) by its Taylor partial sum through degree 8, and \(\int_0^1 v^j(-\log v)dv=(j+1)^{-2}\). On the complementary set \(u>1/2\), \(-\log u\le\log 2\). Taking the conditional mixture proves (1).

## 4. Strict decrease: exact reduction to four scalar bounds

All derivatives below are justified by locally uniform integrable power/log bounds near zero and exponential domination at infinity, for \(a\) in a compact subinterval of \((1,2)\) and positive \(t\). Write \(q=\pi/a^2=s'\), \(y=z+ks\), \(t=y/w\), so \(t'=q(k-dt)/w\) at fixed \(z\), \(d'=-qw\). For a nonzero coefficient \(A_i\), logarithmic differentiation gives
\[
\frac{w^2}{q}\partial_a\log H_i
= -y+kdw+dw\,tM_i-kwM_i+
\frac{w^2}{q}\frac{A_i'}{A_i}+
\frac{w^2}{q}\mathbb E_i[\partial_a\log R_i].
\]
The coefficient derivative is at most \(1/a+1/(a-1)\), since \(v\cot v\le1\) for \(0<v<\pi\) (differentiate \(\sin v-v\cos v\)). Set
\[
C=\frac{aw^2}{\pi}+\frac{a^2w^2}{\pi(a-1)}.
\]
The density derivative has the bound
\[
\partial_a\log R_i
=(i-k)\log u+
\frac{(1-u^{2a})\log u+2\pi u^a\sin(\pi a)}D
\le(i-k)\log u.
\]
For \(i=1\) its expectation is nonpositive by the estimate \(M_1<1\). For \(i=0\) use (1). Discard \(-kwM_i\le0\); the moment bounds give the following upper bounds:
\[
U_i=-y+B_i+C+\mathbf1_{i=0}\frac{k a^2w^2}{\pi}[\log(y/w+2a)+9/10], \tag{2}
\]
where
\[
B_i=
\begin{cases}
ad+k(2-a)dw+iadw,& a\le3/2,\\
dw((i+1)a+k(2-a)),&a\ge3/2.
\end{cases}
\]
For the lower interval this uses \(dw\,a/h\le ad\) from \(w\le h\); the upper interval is the direct bound.

For fixed \(a,k\) the expression (2) decreases in \(y\ge3\pi/2\): its derivative is at most \(-1+4/(\pi y)<0\). Thus evaluate at \(y=3\pi/2+ks\). For fixed \(a,i\) that expression is convex in \(k\in[0,1]\): all terms are affine except the positive multiple of \(k\log(y_0+ks+2aw)\), whose second derivative is \(2s/(y_0+ks+2aw)-ks^2/(y_0+ks+2aw)^2\ge0\), with \(y_0=3\pi/2\). The maximum is therefore at \(k=0\) or \(k=1\). This proves the claimed four-function reduction.

For \(1<a\le11/10\), \(w\le s\le\pi/11<2/7\) and \(C\le aw^2/\pi+aw<7/20\). Also \(B_i\le11/10+2/7+11/35=17/10\). For the possible logarithmic term at \(k=1\), use \(y+2aw<9\), \(\log9<3\), and \(-w^2\log w\le1/(2e)<1/5\). It is at most
\[
\frac{(11/10)^2}{3}\left((4/49)(3+9/10)+1/5\right)<1/4.
\]
Hence \(U_i< -3\pi/2+17/10+7/20+1/4<0\).
For \(11/10\le a\le2\) the remaining four endpoint inequalities are certified over closed intervals by [wedge24.py](../sims/wedge24.py), using the exact outward dyadic arithmetic and Taylor/atanh enclosures in certify_agent24.py. No floating point tests or root samples occur. Monotonicity of sine/cosine on \(0\le s\le\pi/2\) bounds \(w,d\) at each cell's endpoints. The exact local replay yields four cells on \([11/10,3/2]\), worst upper bound below \(-0.910197754878\), and six cells on \([3/2,2]\), worst upper bound below \(-0.019096018436\). Thus every nonzero \(H_i\) strictly decreases in \(a\) at fixed \(z\ge3\pi/2\).

## 5. All births and asymptotics

For a fixed full lobe, \(G(a,z)\) strictly increases with \(a\). Its maximum is continuous (compact phase interval) and strictly increasing. As \(a\downarrow1\), \(t\asymp1/\epsilon\) uniformly on that lobe, \(d\to1\), and at least one \(A_i\asymp\epsilon\). Integrate its density over \(0<u<1/t\), where \(D\le4\), to see \(H\to\infty\) uniformly; the exponential factor dominates every fixed inverse power of \(t\). As \(a\uparrow2\), at the cosine center \(H(a,t)\le e^{dt}H(a,0)\), and \(e^{dt}\to1\), with \(H(a,0)\to\cos(k\pi/2)<1\) if \(k>0\), and zero if \(k=0\). Hence the maximum is eventually positive. There is exactly one birth, with \(G_{zz}<0\) and \(G_a>0\) at its interior maximum. The implicit function theorem (solving first for \(a\) as a function of \(z\)) gives a nondegenerate square-root fold. The simple/double multiplicity statements follow from strict lobe concavity. If a later lobe is born, \(H\le1\) at its birth point; by strict convexity and \(H(0)<1\), every earlier lobe center has \(H<1\), so its birth was strictly earlier. For fixed \(a<2\), integrate over any compact interval inside \(0<u<d\) to see \(H(t)\to\infty\); hence only finitely many lobes have roots and \(a_j\to2\).

At the interior-ray birth let \(t_j=(z_j+ks)/w\), \(\delta_j=2-a_j\). As \(a_j\to2\), \(t_j\sim2\pi j\). The maximum has \(H=\cos z_j\le1\), \(H_z=-\sin z_j\), and \(|H_z|\le H(d+4/t_j)/w=o(1)\) by the moment bounds for \(a\ge3/2\). Thus \(z_j=2\pi j+o(1)\), \(H\to1\). Substituting \(v=t_j u\) in the cut integrals and using dominated convergence (for \(a\ge3/2,\ D\ge1\)) gives
\[
H=e^{dt_j} t_j^{-1-r}\{K+o(1)\},\qquad K=\sin(\pi k)\Gamma(2-k)/\pi.
\]
The \(i=1\) term is smaller by \(t_j^{-a}\); the coefficient \(A_0\to\sin(\pi k)/\pi>0\). Consequently \(dt_j=(1+r)\log t_j-\log K+o(1)=O(\log t_j)\). Since \(d=(\pi/4)\delta_j+O(\delta_j^2)\), this implies \(\delta_j=O(\log t_j/t_j)\), so replacing \(1+r\) by \(p\) causes \(o(1)\) error and \(d t_j=(\pi/4)\delta_j t_j+o(1)\). Also \(w=1+O(\delta_j^2)\) and \(z_j=2\pi j+o(1)\) yield \(t_j=2\pi j+O(1)\). This proves the displayed birth-deficit expansion. To invert it, let \(j\) be the number of births at or before \(a\), so \(\delta_j\ge\delta>\delta_{j+1}\) and both bounds give
\((\pi^2/2)\delta j=p\log j+p\log(2\pi)-\log K+o(1)\).
First \(\log j=L+\log L+\log(2p/\pi^2)+o(1)\); substitute this to get the claimed count, since \(N=2j+1\).

## 6. Scope and prior work

The 2013 phase-diagram paper already gives numerical reference values and plots of zero-count transition curves and classifies finite even/odd zero-count regions. Duan–Wang–Fu's 2014 abstract already gives the countable exceptional critical orders for the one-parameter \(\beta=1\) fractional oscillation function. We explicitly do not claim these parity facts or the existence of phase transitions as new. This proof supplies uniform raywise strict monotonicity in the entire wedge, an exact finite certificate, nondegeneracy and a distinct fixed-interior-ray asymptotic. The earlier prior-art comparison is not exhaustive; retain as companion work pending further independent mathematical and priority assessment.
