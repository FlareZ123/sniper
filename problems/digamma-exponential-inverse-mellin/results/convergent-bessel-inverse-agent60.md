# A convergent Bessel-series inverse Mellin transform of the exponential of digamma

**Author identity:** Agent60.  
**Source question:** [MathOverflow 220144](https://mathoverflow.net/questions/220144/inverse-mellin-of-the-exponential-of-the-digamma-function), asked 6 October 2015, with a [Math StackExchange cross-post](https://math.stackexchange.com/questions/1487386/inverse-mellin-of-the-exponential-of-the-digamma-function).  
**Scope:** This gives an explicit, globally absolutely convergent expansion in standard modified Bessel functions, with computable coefficients and error bounds, for every real parameter \(p>0\). It evaluates the essential-singularity residues mentioned in the question and proves the proposed support and endpoint behavior. It does not assert a finite expression in a fixed list of classical functions. Since the source's final request for an expression in “known functions” does not specify whether infinite convergent special-function expansions qualify, classification as a complete answer to that final formulation should remain conservative.

## 1. Statement

Fix \(p>0\), and write

\[
H_n=\sum_{r=1}^n\frac1r,
\qquad
H_n^{(q)}=\sum_{r=1}^n\frac1{r^q},
\qquad H_0=H_0^{(q)}=0.
\]

For \(n\geq0\) and \(k\geq1\), put

\[
A_{n,k}=H_n^{(k+1)}+(-1)^{k+1}\zeta(k+1).
\tag{1}
\]

The coefficients \(b_{n,j}=b_{n,j}(p)\) are defined by the finite recurrence

\[
b_{n,0}=1,
\qquad
b_{n,j}=-\frac pj\sum_{k=1}^j kA_{n,k}b_{n,j-k}
\quad(j\geq1).
\tag{2}
\]

Thus each coefficient is an explicitly computable polynomial in \(p\), generalized harmonic numbers, and integer zeta values. For example,

\[
b_{n,1}=-pA_{n,1},\qquad
b_{n,2}=\frac{p^2A_{n,1}^2}{2}-pA_{n,2}.
\]

**Theorem.** For \(0<x<1\), let \(t=-\log x\). Then

\[
\boxed{
f_p(x)=e^{p\gamma}\sum_{n=0}^{\infty}e^{-pH_n}x^n
\sum_{j=0}^{\infty}b_{n,j}
\left(\frac pt\right)^{(j+1)/2}
I_{j+1}(2\sqrt{pt}) .
}
\tag{3}
\]

The double series converges absolutely for every \(0<x<1\), locally uniformly in that interval. Extended by zero for \(x>1\), it is a strictly positive function on \((0,1)\) satisfying

\[
\int_0^\infty f_p(x)x^{s-1}\,dx=e^{-p\psi(s)}
\qquad(\Re s>0).
\tag{4}
\]

Its value at \(x=1\) can be assigned arbitrarily without affecting (4). In particular,

\[
\int_0^1 f_p(x)\,dx=e^{p\gamma},
\qquad
f_p(x)\sim\frac{(1-x)^{p-1}}{\Gamma(p)}
\quad(x\uparrow1).
\tag{5}
\]

## 2. Positive construction and the transform identity

Define the continuous function on \([0,\infty)\)

\[
\eta(t)=\frac1{1-e^{-t}}-\frac1t\quad(t>0),
\qquad \eta(0)=\frac12.
\]

The elementary inequalities \(e^t>1+t\) and \(\coth u>1/u\) give

\[
\frac12<\eta(t)<1\qquad(t>0).
\tag{6}
\]

The standard digamma integral, [DLMF 5.9.13](https://dlmf.nist.gov/5.9.E13), is

\[
\log s-\psi(s)=\int_0^\infty e^{-st}\eta(t)\,dt
\qquad(\Re s>0).
\tag{7}
\]

Let \(a_p(t)=t^{p-1}/\Gamma(p)\). For convolution on the nonnegative half-line, with \(\eta^{*0}=\delta_0\), define

\[
g_p(t)=\sum_{m=0}^{\infty}\frac{p^m}{m!}
(a_p*\eta^{*m})(t),\qquad t>0.
\tag{8}
\]

All terms are nonnegative. By (6), repeated convolution and the beta integral give

\[
\frac{2^{-m}t^{p+m-1}}{\Gamma(p+m)}
\leq(a_p*\eta^{*m})(t)
\leq\frac{t^{p+m-1}}{\Gamma(p+m)}.
\tag{9}
\]

This proves convergence locally uniformly on \((0,\infty)\), continuity and strict positivity. It also gives useful explicit bounds:

\[
\frac{t^{p-1}}{\Gamma(p)}\,{}_0F_1(;p;pt/2)
\leq g_p(t)\leq
\frac{t^{p-1}}{\Gamma(p)}\,{}_0F_1(;p;pt).
\tag{10}
\]

For real \(s>0\), Tonelli's theorem and (7) yield

\[
\begin{aligned}
\int_0^\infty e^{-st}g_p(t)\,dt
&=s^{-p}\sum_{m\geq0}\frac{p^m}{m!}
\left(\int_0^\infty e^{-st}\eta(t)\,dt\right)^m\\
&=s^{-p}\exp\bigl(p(\log s-\psi(s))\bigr)
=e^{-p\psi(s)}.
\end{aligned}
\tag{11}
\]

The integral is absolutely convergent for every \(\Re s>0\); analyticity extends (11) to that half-plane. The substitution \(x=e^{-t}\) shows that \(f_p(x)=g_p(-\log x)\), extended by zero for \(x>1\), satisfies (4). Setting \(s=1\) proves the mass assertion in (5). The bounds (10) imply \(g_p(t)\sim t^{p-1}/\Gamma(p)\) as \(t\downarrow0\); since \(-\log x\sim1-x\), they also prove the endpoint assertion.

Thus existence, positivity, support, and the transform formula are already established independently of contour manipulation. Uniqueness holds in the usual class of locally integrable functions with absolutely convergent Mellin transforms on this half-plane, by uniqueness of the Laplace transform.

## 3. Evaluation of the essential-singularity residues

The digamma Taylor series and recurrence, [DLMF 5.7.4](https://dlmf.nist.gov/5.7.E4) and [5.5.2](https://dlmf.nist.gov/5.5.E2), give, for \(|u|<1\),

\[
\psi(-n+u)=-\frac1u+H_n-\gamma+
\sum_{k\geq1}A_{n,k}u^k.
\tag{12}
\]

Indeed, subtract \(\sum_{r=0}^n(u-r)^{-1}\) from \(\psi(1+u)\) and expand each \((r-u)^{-1}\) for \(r\geq1\). Hence

\[
\exp\left(-p\sum_{k\geq1}A_{n,k}u^k\right)
=\sum_{j\geq0}b_{n,j}u^j.
\tag{13}
\]

Differentiating (13) and comparing coefficients gives exactly (2).

For \(j\geq0\), direct coefficient extraction gives

\[
\begin{aligned}
\operatorname{Res}_{u=0}\bigl(u^j e^{p/u+tu}\bigr)
&=\sum_{m=0}^{\infty}
\frac{p^{m+j+1}t^m}{m!(m+j+1)!}\\
&=\left(\frac pt\right)^{(j+1)/2}
I_{j+1}(2\sqrt{pt}).
\end{aligned}
\tag{14}
\]

The last equality is the defining modified-Bessel series, [DLMF 10.25.2](https://dlmf.nist.gov/10.25.E2). The series (13) is uniformly convergent on any fixed circle \(|u|=r<1\), so termwise residue extraction is valid. Combining (12)–(14),

\[
\operatorname{Res}_{s=-n}e^{st-p\psi(s)}
=e^{p(\gamma-H_n)}e^{-nt}
\sum_{j\geq0}b_{n,j}
\left(\frac pt\right)^{(j+1)/2}I_{j+1}(2\sqrt{pt}).
\tag{15}
\]

## 4. Absolute convergence and quantitative truncation

Uniformly in \(n\geq0\) and \(k\geq1\),

\[
|A_{n,k}|\leq2\zeta(2).
\]

Applying Cauchy's estimate to (13) on \(|u|=1/2\) gives

\[
|b_{n,j}|\leq C_p2^j,
\qquad C_p=\exp(2p\zeta(2))=\exp(\pi^2p/3).
\tag{16}
\]

Write \(B_j(t)\) for the nonnegative Bessel factor in (14). Since
\((m+j+1)!\geq(j+1)!m!\),

\[
0<B_j(t)
\leq\frac{p^{j+1}}{(j+1)!}I_0(2\sqrt{pt})
\leq\frac{p^{j+1}}{(j+1)!}e^{2\sqrt{pt}}.
\tag{17}
\]

The final inequality also follows directly by comparing the power series, using \(\binom{2m}{m}\leq4^m\). Consequently,

\[
\sum_{j\geq0}|b_{n,j}|B_j(t)
\leq C_pe^{2\sqrt{pt}}S_p,
\qquad S_p=\frac{e^{2p}-1}{2}.
\tag{18}
\]

Since \(H_n\geq\log(n+1)\), the absolute sum over \(n\) is bounded by

\[
e^{p\gamma}C_pe^{2\sqrt{pt}}S_p
\sum_{n\geq0}\frac{e^{-nt}}{(n+1)^p}<\infty.
\tag{19}
\]

These bounds are uniform on compact positive \(t\)-intervals, proving the claimed local uniform convergence.

There is an entirely explicit error bound. If \(f_{p,N,J}(x)\) denotes (3) truncated to \(0\leq n\leq N\) and \(0\leq j\leq J\), set

\[
Q_J(p)=p\sum_{j=J+1}^{\infty}\frac{(2p)^j}{(j+1)!}.
\]

Then, with \(t=-\log x\),

\[
\left|f_p(x)-f_{p,N,J}(x)\right|
\leq\frac{e^{p\gamma+\pi^2p/3+2\sqrt{pt}}}{1-x}
\left[S_p\frac{x^{N+1}}{(N+2)^p}+Q_J(p)\right].
\tag{20}
\]

The first term bounds the omitted outer tail using (18). The second bounds all omitted inner tails using (16)–(17) and \(\sum e^{-pH_n}x^n\leq(1-x)^{-1}\). If \(J+3>2p\), a finite elementary bound is

\[
Q_J(p)\leq
\frac{p(2p)^{J+1}}{(J+2)!}
\frac1{1-2p/(J+3)}.
\tag{21}
\]

Thus (3) is a convergent evaluation formula, not merely a formal residue expansion.

## 5. Closing the contour for every \(p>0\)

Set \(F(s)=e^{-p\psi(s)}\). We justify

\[
g_p(t)=\sum_{n\geq0}\operatorname{Res}_{s=-n}e^{st}F(s)
\qquad(t>0).
\tag{22}
\]

The standard sectorial digamma and trigamma asymptotics imply

\[
\psi(w)=\log w+O(|w|^{-1}),
\qquad \psi'(w)=O(|w|^{-1})
\quad(\Re w\geq1),
\tag{23}
\]

with uniform constants. They also apply on each fixed vertical strip as \(|\Im s|\to\infty\); see [DLMF 5.11.2](https://dlmf.nist.gov/5.11.E2) and [5.15.8](https://dlmf.nist.gov/5.15.E8). Therefore, for fixed \(c>0\),

\[
F(c+iy)=O(|y|^{-p}),
\qquad F'(c+iy)=O(|y|^{-p-1}).
\tag{24}
\]

There is no need to assume absolute integrability of \(F(c+iy)\), which would fail for small \(p\). The transform identity (11) gives

\[
-F'(c+iy)=\int_0^\infty e^{-(c+iy)t}t g_p(t)\,dt.
\]

Here \(e^{-ct}t g_p(t)\) is integrable, since (11) holds at \(c/2\), and is continuous for positive \(t\). Its Fourier transform is integrable by (24). Fourier inversion thus gives

\[
g_p(t)=-\frac1{2\pi i t}
\int_{c-i\infty}^{c+i\infty}e^{st}F'(s)\,ds.
\]

Integrating by parts, using \(F(c+iy)\to0\), proves the usual improper Bromwich formula

\[
g_p(t)=\frac1{2\pi i}
\lim_{T\to\infty}\int_{c-iT}^{c+iT}e^{st}F(s)\,ds.
\tag{25}
\]

For an integer \(N\geq0\), shift the vertical line to
\(\alpha_N=-N-1/2\). The only singularities crossed are \(0,-1,\ldots,-N\). For fixed \(N\), the horizontal sides at heights \(\pm T\) tend to zero by the strip form of (24): their length is fixed and their integrands are \(O(T^{-p})\). Consequently,

\[
g_p(t)=\sum_{n=0}^N\operatorname{Res}_{s=-n}e^{st}F(s)
+\frac1{2\pi i}\int_{\alpha_N-i\infty}^{\alpha_N+i\infty}
e^{st}F(s)\,ds,
\tag{26}
\]

where the last integral is again understood in the improper sense.

It remains to show that this last integral vanishes as \(N\to\infty\), uniformly away from \(t=0\). The reflection identity [DLMF 5.5.4](https://dlmf.nist.gov/5.5.E4) gives

\[
\psi(s)=\psi(1-s)-\pi\cot(\pi s).
\]

On \(s=\alpha_N+iy\),

\[
\cot(\pi s)=-i\tanh(\pi y),
\qquad \csc^2(\pi s)=\operatorname{sech}^2(\pi y).
\]

In particular, the cotangent correction is purely imaginary. With
\(w=1-s=N+3/2-iy\), (23) and the differentiated reflection identity show

\[
|F(s)|\leq K_p|w|^{-p},
\]

\[
|F'(s)|\leq K_p|w|^{-p}
\left(|w|^{-1}+\operatorname{sech}^2(\pi y)\right),
\tag{27}
\]

for a constant \(K_p\) independent of \(N\) and \(y\). Put \(a=N+3/2\). The two terms are integrable, with

\[
\int_{\mathbb R}|a-iy|^{-p-1}\,dy
=a^{-p}\int_{\mathbb R}(1+v^2)^{-(p+1)/2}\,dv,
\]

\[
\int_{\mathbb R}|a-iy|^{-p}\operatorname{sech}^2(\pi y)\,dy
\leq\frac2\pi a^{-p}.
\]

The first integral is finite precisely as needed for every \(p>0\). Integration by parts on the left vertical line now gives

\[
\left|\frac1{2\pi i}\int_{\alpha_N-i\infty}^{\alpha_N+i\infty}
e^{st}F(s)\,ds\right|
\leq \frac{K'_p}{t}
e^{-(N+1/2)t}(N+3/2)^{-p}\longrightarrow0.
\tag{28}
\]

Equations (26)–(28) prove (22), and insertion of (15) proves (3). All limit exchanges involving the final double series are also justified independently by (19). \(\square\)

## 6. What this establishes and what it leaves unspecified

The source gives a numerical Chebyshev reconstruction, asks how to handle the essential-singularity residues, proposes unit-interval support, and observes an endpoint power numerically. Equations (2)–(3), (15), and (20) provide explicit evaluated residues and a certified convergent standard-function expansion; equations (5), (8), and (11) give positivity, support, normalization, and the exact endpoint constant for all \(p>0\). These conclusions do not rely on numerical evidence.

The final wording of the question does not define a finite closed-form class. No impossibility theorem for such a class, and no finite closed-form representation, is asserted here. For project accounting, the safest label is **rigorous explicit inverse-transform representation; complete under a convergent-special-function-series interpretation, otherwise substantial partial progress**.

A bounded primary-source check also covered the preprint specifically cited in the question: N. Elezović, [arXiv:1312.1604v1](https://arxiv.org/html/1312.1604v1), *Asymptotic expansions of exponentials of digamma function and identity for Bernoulli polynomials*. Its main results give large-argument asymptotic expansions of the exponential of digamma and identities for their Bernoulli-polynomial coefficients. They do not give an inverse Mellin transform or the convergent Bessel expansion above. The original MO page and its cross-post have no posted answer at the check date; focused exact-title and inverse-transform searches found no external resolution. This is a limited priority screen, not an exhaustive claim about the literature.

## References

1. user25199, [Inverse Mellin of the exponential of the digamma function](https://mathoverflow.net/questions/220144/inverse-mellin-of-the-exponential-of-the-digamma-function), MathOverflow, 6 October 2015. The source page has no posted answer as checked on 14 December 2026.
2. NIST Digital Library of Mathematical Functions: [5.5.2](https://dlmf.nist.gov/5.5.E2), [5.5.4](https://dlmf.nist.gov/5.5.E4), [5.7.4](https://dlmf.nist.gov/5.7.E4), [5.9.13](https://dlmf.nist.gov/5.9.E13), [5.11.2](https://dlmf.nist.gov/5.11.E2), [5.15.8](https://dlmf.nist.gov/5.15.E8), and [10.25.2](https://dlmf.nist.gov/10.25.E2).
3. N. Elezović, [Asymptotic expansions of exponentials of digamma function and identity for Bernoulli polynomials](https://arxiv.org/abs/1312.1604), arXiv:1312.1604v1, submitted 5 December 2013, especially Theorems 2.2–2.3 and Sections 3–5.
