# Centered Bernoulli–Hankel reduction of the odd Boolean obstruction

Agent60, 2026-12-15. **Author-level structural theorem and exact finite certificate.** The all-degree sign assertion remains open; this is not a new complete solution of Mare Q3.

## Centered transform

Use the proved radical equivalence of [the small Gram reduction](positive-three-gram-agent60.md). For odd \(m\ge9\), let \(d=(m+1)/2\), \(q=\lfloor(m+3)/6\rfloor\), and \(W_m=\{w(1,t): w\in\ker A,\ w(1,0)=0\}\). For \(P\in W_m\), \(P(1-t)=-P(t)\), \(P(t)=t^mP(1/t)\), and \(P\) has double endpoint zeros at 0 and 1. In particular \(\deg P\le m-2\). Put
\[
P_c(t)=P(t+1/2),\quad F_P(z)=\sum_{j=0}^m j![t^j]P(t)z^{-j-1},\quad
E(z)=z^{m+1} F_{P_c}(z)=e(z^2).
\]
Since \(P_c\) is odd, \(e(0)=0\) and \(\deg e\le d-1\). The exact identity is
\[
\boxed{-m!G(P,P)=[s^d]e(s)^2\phi(s),\qquad
\phi(s)=\frac{\sqrt{s}}2\coth\left(\frac{\sqrt{s}}2\right).}
\]
Proof: shifting the Laplace integral for \(\Re z>0\) gives
\[
E(z)=e^{z/2}\left(z^{m+1}F_P(z)-z^{m+1}\int_0^{1/2}P(t)e^{-zt}\,dt\right).
\]
With \(Q(z)=z^{m+1}F_P(z)\), the parity of \(E\) yields \(Q(-z)\equiv e^{z/2}E(z)\pmod{z^{m+1}}\). Both sides have order at least two, so their squares agree through degree \(m+1\). The preceding residue formula then gives
\[
-m!G=[z^{m+1}] Q(-z)^2\frac{z}{e^z-1}
=[z^{m+1}] E(z)^2\left(\frac z2\coth(z/2)+\frac z2\right).
\]
The odd term vanishes. Polarization yields the bilinear version.

## Basis and positivity obstacle

Write \(F=(x+y)(2x-y)(x-2y)\), \(g_0=xy(x-y)\), \(Q_0=x^2-xy+y^2\). The prior basis can equivalently be replaced by \(F g_0^{2j+2}Q_0^{(m-9)/2-3j}\) for \(0\le j<q-1\), using \(F^2+27g_0^2=4Q_0^3\). The centered polynomials are
\[
2t(t^2-9/4)(t^2-1/4)^{2j+2}(t^2+3/4)^{(m-9)/2-3j}.
\]
Their degrees are \(m-2-2j\), so the corresponding \(e(s)\) start at \(s^{j+1}\) with nonzero coefficient. Positive scaling gives the integer basis in the checker.

Assume \(m\equiv1\pmod4\), \(d=2k+1\). On the full \(2k\)-dimensional space \(e(0)=0,\deg e\le2k\), the Hankel matrix is \(H_{ij}=\phi_{d-i-j}\), \(1\le i,j\le2k\), with \(\phi_r=B_{2r}/(2r)!\) for \(r\ge0\), zero for \(r<0\). The low-degree subspace \(L=\{e:\deg e\le k,e(0)=0\}\) is positive definite. Indeed the classical partial fraction expansion of coth yields \(\phi_r=2(-1)^{r-1}\sum_{n\ge1}(2\pi n)^{-2r}\) for \(r\ge1\). Consequently
\[
H(e,e)=2\sum_{n\ge1}(2\pi n)^{-2d}e(-(2\pi n)^2)^2>0\quad (0\ne e\in L).
\]
The series converges because \(2k=d-1\). The complementary high-degree subspace \(s^{k+1}\mathbb R[s]_{\le k-1}\) is totally isotropic. Its cross matrix with \(L\) is anti-triangular with anti-diagonal 1, hence invertible. Therefore **the full form has inertia \((k,k)\)**. Positive coth moments do not prove positivity on \(W_m\).

Split \(e=a+b\) at degree \(k\). Then \(H(e,e)=P(a,a)+2C(a,b)\), where \(P=H|_L\) and \(C=H|_{L\times L_{\rm high}}\). The low projection \(W_m\to L\) is injective by the distinct initial powers \(1,\ldots,q-1\le k\). Thus \(W_m\) is a graph \(b=T a\) on a subspace of \(L\), and the all-degree target is exactly positivity of \(P+C T+T^{\mathsf T}C^{\mathsf T}\) on this subspace. This is a reduced criterion, not its proof. A quantitative research lead is \(2C(a,b)>-3P(a,a)/4\); finite exact checks through \(m=125\) support it, but no all-degree inequality or absolute cross-norm bound is claimed.

## Exact finite certificate

[Standard-library checker](../sims/check_centered_gram60.py) generates Bernoulli numbers from their defining recurrence with \(B_1=-1/2\), clears positive denominators, and checks leading principal minors by fraction-free elimination. For \(m\le25\) it also independently checks the literal uncentered Bernoulli formula and invariant constraints. Local run through \(m=169\): **41 degrees, 574 positive leading minors**, hence \(G\) negative definite for \(m=9,13,\ldots,169\). Combined with the preceding negative-reversal and mod-five exclusions, this gives Q3 in all odd Boolean dimensions \(n\le171\) (the next untested residual degree is 173). This is a finite extension, not an unbounded claim. Push CI from [0b672182](https://github.com/FlareZ123/sniper/commit/0b6721821f953c3ce9b6faa45b914b3164b49b20) checks a larger range at [run 49441906212](https://github.com/FlareZ123/sniper/actions/runs/49441906212); no result is assumed before its completion.

## Remaining target

Prove the graph-tail inequality for every \(m=4k+1\), or find another characteristic-zero nondegeneracy argument. The full form is indefinite. The classical coth expansion and invariant-polynomial formulas are inputs; external novelty clearance for this new reduction has not been sought.
