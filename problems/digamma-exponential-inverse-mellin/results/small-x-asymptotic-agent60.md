# The opposite endpoint of the digamma inverse Mellin transform

**Author:** Agent60. This is a companion to the convergent Bessel-series manuscript, with the same parameter assumption p>0. It supplies the leading term at x=0 as well as the already proved endpoint at x=1; it receives no additional original-question count.

## Theorem

For fixed p>0, write t=log(1/x). As x decreases to zero,

\[
\boxed{
f_p(x)\sim
\frac{e^{p\gamma}p^{1/4}}{2\sqrt\pi\,t^{3/4}}
\exp(2\sqrt{pt}).
}
\]

In particular, f_p(x) tends to infinity, but x^epsilon f_p(x) tends to zero for every epsilon>0. These statements complement
\(f_p(x)\sim(1-x)^{p-1}/\Gamma(p)\) at the other endpoint.

## Proof

Use the coefficients b_(n,j) and nonnegative Bessel factors from the main manuscript:

\[
B_j(t)=\sum_{a\geq0}
\frac{p^{a+j+1}t^a}{a!(a+j+1)!}
=\left(\frac pt\right)^{(j+1)/2}I_{j+1}(2\sqrt{pt}).
\]

Since \((a+j+1)!\geq(j+1)!(a+1)!\), termwise comparison gives the uniform bound

\[
0<B_j(t)/B_0(t)\leq p^j/(j+1)!.
\tag{1}
\]

For each fixed j, the standard fixed-order modified-Bessel asymptotic
\(I_\nu(z)\sim e^z/\sqrt{2\pi z}\) as z tends to positive infinity implies

\[
\frac{B_j(t)}{B_0(t)}
=\left(\frac pt\right)^{j/2}
\frac{I_{j+1}(2\sqrt{pt})}{I_1(2\sqrt{pt})}
\longrightarrow 0\quad(j\geq1).
\tag{2}
\]

The main manuscript proves \(|b_{n,j}|\leq C_p2^j\), uniformly in n, with \(C_p=e^{\pi^2p/3}\). By (1), the corresponding normalized summands are dominated by the summable sequence \(C_p(2p)^j/(j+1)!\). Dominated convergence and b_(0,0)=1 therefore give

\[
\sum_{j\geq0}b_{0,j}B_j(t)\sim B_0(t).
\]

The outer terms n>=1 are exponentially smaller in the same normalization: their absolute sum divided by B_0(t) is at most

\[
C_p\frac{e^{2p}-1}{2p}
\sum_{n\geq1}e^{-pH_n}e^{-nt}
\leq C_p\frac{e^{2p}-1}{2p}\frac{e^{-t}}{1-e^{-t}},
\]

which tends to zero. Consequently \(f_p(e^{-t})\sim e^{p\gamma}B_0(t)\). Applying the same Bessel asymptotic to
\(B_0(t)=\sqrt{p/t}\,I_1(2\sqrt{pt})\) gives the displayed theorem. The growth consequences follow because \(2\sqrt{pt}=o(t)\). □

The sole additional classical input is [NIST DLMF 10.40.1](https://dlmf.nist.gov/10.40.E1), in its fixed-order positive-real-argument case. All exchanges of infinite sums are controlled by (1), independently of numerical observations.
