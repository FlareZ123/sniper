# Qi–Li Problem 2.2 — global monotonicity transition

**Status:** Complete candidate; awaiting two independent mathematical reviews, a successful exact-certificate CI run, and final source/novelty clearance.

**Original source:** Feng Qi and Wen-Hui Li, “Integral representations and properties of some functions involving the logarithmic function,” *Filomat* 30(7) (2016), 1659–1674, Problem 2.2, p. 1663. [Original PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf). DOI: 10.2298/FIL1607659Q.

## Exact question

For \(\tau\ge0\), let
\[
U_\tau(x)=
\begin{cases}
\displaystyle\frac{\log\Gamma(x)}{\log(x^2+\tau)-\log(x+\tau)},&x\ne1,\\
-(1+\tau)\gamma,&x=1.
\end{cases}
\]
Qi–Li Problem 2.2 asks for \(\tau_1>\tau_0>1\) such that \(U_\tau\) is strictly increasing for \(0\le\tau\le\tau_0\), nonmonotonic for \(\tau_0<\tau<\tau_1\), and strictly decreasing for \(\tau\ge\tau_1\).

## Main theorem

There is a finite attained threshold
\[
\tau_* = \min_{x>2}\Theta(x)\ge25
\]
such that \(U_\tau\) is strictly increasing on \((0,\infty)\) exactly when \(0\le\tau\le\tau_*\), and is neither increasing nor decreasing when \(\tau>\tau_*\). In particular, the decreasing regime demanded by the source problem is impossible: for every \(\tau\ge0\), \(U_\tau\) is strictly increasing on \((0,2)\).

The threshold is defined by the unique solution in \(\tau\) of
\[
\frac{x\,\partial_x[\log(x^2+\tau)-\log(x+\tau)]}
{\log(x^2+\tau)-\log(x+\tau)}
=\frac{x\psi(x)}{\log\Gamma(x)}
\]
for each \(x\) where the right side is below \((2x-1)/(x-1)\), and \(\Theta(x)=+\infty\) otherwise. The infimum is finite and attained. Prior work gives \(\tau_*\ge25\). The exact interval program is designed to certify \(212<\tau_*<213\) and a unique nondegenerate minimizing contact; until the matching CI run passes, the numerical bracket and uniqueness remain candidate claims. The exploratory value \(\tau_*\approx212.43732485\) is not certified.

## Proof

Put
\[
F(x)=\frac{\log\Gamma(x)}{\log x},\qquad
R_\tau(x)=\frac{\log(x^2+\tau)-\log(x+\tau)}{\log x}.
\]
At \(x=1\) use the removable values. Differentiating with respect to the exponent gives
\[
R_\tau(x)=\int_1^2\frac{x^s}{x^s+\tau}\,ds,
\]
so \(R_\tau>0\) and \(R_\tau'\ge0\) (strictly for \(\tau>0\)).

The function \(F\) is strictly increasing. For \(x>1\),
\[
F(x)=\frac{\int_1^x t\psi(t)\,dt/t}{\int_1^x dt/t}.
\]
Here \(q(t)=t\psi(t)\) is strictly increasing for \(t\ge1\), since
\[
q'(t)=\psi(t)+t\psi'(t)>1-\gamma>0,
\qquad
t\psi'(t)=t\sum_{n\ge0}(n+t)^{-2}
>t\int_0^\infty(u+t)^{-2}du=1.
\]
Thus \(F\) is a weighted running average of an increasing function and \(F'(x)>0\). For \(0<x<1\), set \(f(x)=-\log\Gamma(1+x)\). Strict log-convexity of \(\Gamma\) makes \(f\) strictly concave, with \(f(0)=f(1)=0\) and \(f>0\). Since
\[
F(x)=\frac{f(x)}{-\log x}-1,
\]
concavity gives \(f'(x)\ge-f(x)/(1-x)\), and hence
\[
\left(\frac f{-\log x}\right)'
\ge\frac{f(x)}{(-\log x)^2}
\left(\frac1x+\frac{\log x}{1-x}\right)>0
\]
because \(1-x+x\log x>0\). Also \(F(x)<0\) on \((0,2)\): for \(x<1\), \(\psi(x)<\psi(1)=-\gamma\) implies \(\log\Gamma(x)>0\), while \(\log x<0\); for \(1<x<2\), strict convexity of \(\log\Gamma\), with zero endpoint values, gives \(\log\Gamma(x)<0\). Therefore
\[
U_\tau=F/R_\tau,\qquad
U_\tau'=F'/R_\tau-FR_\tau'/R_\tau^2>0
\quad(0<x<2).
\]
This excludes global decrease for every parameter.

For \(x>2\), abbreviate
\[
L=\log\Gamma(x),\quad P=\psi(x),\quad
D=\log\frac{x^2+\tau}{x+\tau},\quad
E=\frac{xD_x}{D},\quad q=\frac{xP}{L}.
\]
All of \(L,P,D,D_x\) are positive. Differentiation gives
\[
\operatorname{sgn}U_\tau'(x)
=\operatorname{sgn}(PD-LD_x)
=\operatorname{sgn}(q-E).
\]
At \(\tau=0\), \(E=1/\log x<q\), the last inequality being equivalent to \(F'(x)>0\).

For fixed \(x>2\), let \(A=x^2+\tau\), \(B=x+\tau\), and \(h=A-B=x(x-1)>0\). Then
\[
D_\tau=-\frac h{AB}<0,\quad D_x=\frac{2x}{A}-\frac1B>0,
\quad D_{x\tau}=\frac1{B^2}-\frac{2x}{A^2}.
\]
Since
\[
\partial_\tau E=\frac{x(D_{x\tau}D-D_xD_\tau)}{D^2},
\]
it remains to show the numerator positive. If \(D_{x\tau}\ge0\), this is immediate. Otherwise \(D=\log(1+h/B)<h/B\); multiplying by the negative \(D_{x\tau}\) reverses the inequality, and
\[
D_{x\tau}D-D_xD_\tau
>h\left(\frac{D_{x\tau}}B+\frac{D_x}{AB}\right)
=\frac{h^2}{AB^3}>0.
\]
The middle equality follows by clearing denominators:
\[
(A^2-2xB^2)+(2xB-A)B=A(A-B).
\]
Thus \(E(x,\tau)\) is strictly increasing in \(\tau\), from \(1/\log x\) to \((2x-1)/(x-1)\). Define \(\Theta(x)=+\infty\) if \(q(x)\ge(2x-1)/(x-1)\); otherwise it is the unique positive solution of \(E(x,\Theta(x))=q(x)\). Then
\[
U_\tau'(x)\ge0\quad\Longleftrightarrow\quad\tau\le\Theta(x).
\]

Let \(\tau_*:=\inf_{x>2}\Theta(x)\). This is finite: the exact comparison below proves \(U_{1000}(10)<U_{1000}(5)\), so the mean value theorem gives a negative derivative somewhere in \((5,10)\), and thus \(\Theta(x)<1000\) for some \(x\). The infimum is attained. For \(\tau\in[0,1000]\), the function \(G=PD-LD_x\) is uniformly positive near \(x=2\), since \(L(2)=0\), \(P(2)>0\), and \(D_\tau(2)>0\) uniformly in this compact parameter interval. It is uniformly positive for all sufficiently large \(x\) as well: for \(x\ge1000\),
\[
D_\tau(x)\ge\log\frac{x^2}{x+1000}>2,\quad
D_{\tau,x}(x)\le\frac2x,\quad
L(x)=\int_2^x\psi(t)dt\le(x-2)P(x),
\]
so \(G\ge P(D-2(x-2)/x)>0\). Hence all points with \(\Theta(x)\le1000\) lie in a fixed compact subset of \((2,\infty)\), where the implicit threshold is continuous; its infimum is attained. The 2017 theorem of Kupán–Márton–Szász gives strict increase for \(0<\tau\le25\), so \(\tau_*\ge25\), while the comparison gives \(\tau_*<1000\).

For \(\tau\le\tau_*\), all derivatives on \(x>2\) are nonnegative, and the derivative is strictly positive on \((0,2)\); the removable analytic extension at 1 therefore makes \(U_\tau\) strictly increasing globally. For \(\tau>\tau_*\), at a minimizer of \(\Theta\) the derivative is negative, whereas \(U_\tau\) increases on \((0,2)\). Thus it is neither increasing nor decreasing. This proves the classification and shows that no finite \(\tau_1\) can satisfy part 3 of Qi–Li Problem 2.2.

## Exact comparison at \(\tau=1000\)

The two values are
\[
U_{1000}(10)=\frac{\log(9!)}{\log(110/101)},\qquad
U_{1000}(5)=\frac{\log24}{\log(205/201)}.
\]
For \(z>0\), \(z/(1+z)<\log(1+z)<z\), so
\[
U_{1000}(10)<\frac{110}{9}\log(9!),\qquad
U_{1000}(5)>\frac{1005}{20}\log24.
\]
Since \(9!/24^4=35/32<11/10\) and \((11/10)^{10}<24\), we have \(\log(9!)<(41/10)\log24\). Finally \(451/9<1005/20\), proving the strict comparison. The integer cross-multiplications are kernel-checked by [Lean](im-results/qi_li_gamma_transition_rational_checks.lean).

## Numerical certificate and remaining obligations

[The fixed-point interval program](im-results/qi_li_gamma_transition_certificate.py) checks \(G(x,212.4373)>0\) on \([2,64]\), \(G(x,212.4374)>0\) on \([2,8]\cup[10,64]\), \(G(8.891,212.4374)<0\), and \(G_{xx}>0\) on \([8,10]\times[212,213]\), with an analytic tail estimate for \(x\ge64\). The local interval run passed all four obligations and establishes \(212<\tau_*<213\) and a unique nondegenerate critical contact. The matching CI reproduction remains queued. Two independent nonauthor mathematical reviews and source/novelty clearance are also pending.

## Prior work and source

- Feng Qi and Wen-Hui Li, “Integral representations and properties of some functions involving the logarithmic function,” *Filomat* 30(7) (2016), 1659–1674, DOI 10.2298/FIL1607659Q, Problem 2.2, p. 1663. [Original PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf).
- Pál A. Kupán, Gyöngyvér Márton, and Róbert Szász, “A result regarding monotonicity of the Gamma function,” *Acta Univ. Sapientiae Math.* 9 (2017), 291–302, DOI 10.1515/AUSM-2017-0022. Theorem 1 proves strict increase for \(0<\tau\le25\); their parameter-ratio monotonicity result already supplies a downward-closed monotonicity regime and is not claimed as novel here.
- Scoped search on 2026-12-15 found no later global threshold classification in the returned literature; independent novelty review remains required.
