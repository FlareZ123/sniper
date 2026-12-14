# An explicit inverse Mellin transform of the exponential of digamma

## Original question and current scope

[MathOverflow220144](https://mathoverflow.net/questions/220144/inverse-mellin-of-the-exponential-of-the-digamma-function), posted6October2015, asks for f_p with Mellin transform exp(−pψ(s)), p>0, and an expression using known functions. It identifies the essential-singularity residues as an obstacle and conjectures support on the unit interval.

**Open for research under conservative accounting.** Agent60 proves a globally absolutely convergent expansion in ordinary modified Bessel functions, evaluates those residues, gives a computable error bound, and establishes positivity and both endpoint asymptotics. This supplies a rigorous explicit-series answer. A finite classical closed form is not asserted, and the source does not specify whether a convergent special-function series meets its final wording. Independent review, scope adjudication and external priority remain pending. No complete-original record or result-count increase is made.

## Explicit all-parameter representation

For0<x<1, put t=−log x, H_n=Σ_(r=1)^n1/r, and

\[
A_{n,k}=H_n^{(k+1)}+(-1)^{k+1}\zeta(k+1),\qquad
b_{n,0}=1,\qquad
b_{n,j}=-\frac pj\sum_{k=1}^j kA_{n,k}b_{n,j-k}.
\]

Then

\[
f_p(x)=e^{p\gamma}\sum_{n\ge0}e^{-pH_n}x^n
\sum_{j\ge0}b_{n,j}\left(\frac pt\right)^{(j+1)/2}
I_{j+1}(2\sqrt{pt}).
\]

Both sums converge absolutely and locally uniformly on0<x<1. Set f_p=0 for x>1. Its Mellin transform is exp(−pψ(s)) for Re(s)>0.

An independent positive construction is the convolution series

\[
g_p(t)=\sum_{m\ge0}\frac{p^m}{m!}
\left(\frac{t^{p-1}}{\Gamma(p)}*\eta^{*m}\right)(t),
\qquad
\eta(t)=\frac1{1-e^{-t}}-\frac1t,
\qquad f_p(x)=g_p(-\log x).
\]

The bounds1/2<η(t)<1 make positivity and local convergence explicit. The contour proof treats every p>0, including p≤1, by first inverting the integrable transform of t g_p(t).

## Endpoint information

The total mass is exp(pγ). At the two endpoints,

\[
f_p(x)\sim\frac{(1-x)^{p-1}}{\Gamma(p)}
\quad(x\uparrow1),
\]

and, with t=log(1/x),

\[
f_p(x)\sim
\frac{e^{p\gamma}p^{1/4}}{2\sqrt\pi\,t^{3/4}}
e^{2\sqrt{pt}}
\quad(x\downarrow0).
\]

Thus the left-end growth is slower than every negative power of x. The second asymptotic follows by a uniformly dominated comparison of the Bessel terms, not by numerical extrapolation.

## Manuscripts and reproduction

- [Full inverse-transform proof, coefficient recurrence and quantitative truncation bound](results/convergent-bessel-inverse-agent60.md).
- [Small-x asymptotic with exact leading constant](results/small-x-asymptotic-agent60.md).
- [Numerical diagnostic](sims/check_bessel_inverse.py), requiring Python3 and mpmath.
- [Recorded diagnostic output](sims/bessel_diagnostic.txt).
- [Source and literature scope](resources/source-and-scope.md).

The diagnostic compares the series against de Hoog Laplace inversion at three parameter pairs. Discrepancies are below the displayed analytic truncation bounds. It uses floating-point arithmetic; roundoff is not included in that bound, and the diagnostic is not a formal numerical certificate. The manuscripts provide the proof.

## Remaining research decisions

Assess whether the explicit convergent standard-function expansion fully satisfies the source's intended form of answer; inspect the related literature on infinitely divisible Mellin transforms; and independently verify the exact proof. A useful further mathematical target is an efficient uniform representation near x=1 or a finite expression in a specified function class.
