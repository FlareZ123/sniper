# Complex rank-two comparison in dimension four

**Status:** complete theorem for the complex-field variant. This is a comparison result, not a solution count for the repository's real-frame problem, and no claim is made here that the complex variant was open in the literature.

Let \(U\in\mathbb C^{4\times2}\) satisfy \(U^*U=I_2\), put \(P=UU^*\), and for each pair \(I=\{i,j\}\) let \(P_I\) be the \(2\times2\) principal block. For \(t>0\), define
\[
\eta_{ij}=\left(\operatorname{tr}((tI_2+P_{\{i,j\}})^{-1})\right)^{-1}.
\]
Then
\[
\inf_{U^*U=I_2}\max_{i<j}\eta_{ij}
=\frac{t^2+t+1/6}{2t+1}.
\]
Equivalently, the supremum of the minimum pair inverse trace is
\[
\frac{2t+1}{t^2+t+1/6}.
\]

## Lower bound

Let \(p_{ij}\) be the \(2\times2\) minors of \(U\), \(w_i=\|u_i\|^2\), and \(a_{ij}=|p_{ij}|^2\). Cauchy--Binet gives
\[
\sum_{i<j}a_{ij}=1.
\]
The complex row-norm identity \(w_i=\sum_{j\ne i}a_{ij}\) follows by expanding the minors and using \(U^*U=I_2\). Hence if \(\{k,l\}\) complements \(\{i,j\}\),
\[
w_i+w_j=1+a_{ij}-a_{kl}.
\]
The \(2\times2\) inverse formula therefore gives, with \(a=a_{ij}\), \(b=a_{kl}\),
\[
\eta_{ij}=
\frac{t^2+t(1+a-b)+a}{2t+1+a-b}.
\]
The larger of the two reciprocal traces in a complementary pair is
\[
F_t(\sigma,\delta)=
\frac{t^2+t+\sigma/2+(t+1/2)\delta}
{2t+1+\delta},
\quad \sigma=a+b,\quad\delta=|a-b|.
\]
For \(t>0\), this is strictly increasing in both \(\sigma\) and \(\delta\): its partial derivatives have numerators \(1/2\) and \(t^2+t+(1-\sigma)/2\), respectively. The three complementary-pair sums \(\sigma_1,\sigma_2,\sigma_3\) add to one, so at least one is at least \(1/3\). Consequently
\[
\max_{i<j}\eta_{ij}\ge F_t(1/3,0)
=\frac{t^2+t+1/6}{2t+1}.
\]

## Attainment by the complex qubit SIC frame

Let \(\omega=e^{2\pi i/3}\) and take the four unit vectors
\[
\psi_1=(1,0),\quad
\psi_2=(1/\sqrt3,\sqrt{2/3}),\quad
\psi_3=(1/\sqrt3,\sqrt{2/3}\omega),\quad
\psi_4=(1/\sqrt3,\sqrt{2/3}\omega^2).
\]
Their projectors sum to \(2I_2\), and every distinct pair satisfies
\(|\langle\psi_i,\psi_j\rangle|^2=1/3\). Taking the rows of \(U\) to be
\(u_i=\psi_i/\sqrt2\) gives \(U^*U=I_2\), \(w_i=1/2\), and
\[
|p_{ij}|^2=w_iw_j-|\langle u_i,u_j\rangle|^2
=\frac14-\frac1{12}=\frac16
\]
for all six pairs. Thus every pair has reciprocal trace \(F_t(1/3,0)\), attaining the lower bound.

## Relation to the real theorem

The real n=4 optimum proved in [the real Pluecker manuscript](../im-results/n4-planar-exact-agent61.md) is
\[
\eta_{\mathbb R}(t)=\frac{t^2+t+\gamma(t)/2}{2t+1},
\qquad \gamma(t)>\frac13.
\]
The complex optimum is strictly smaller by
\[
\eta_{\mathbb R}(t)-\eta_{\mathbb C}(t)
=\frac{3\gamma(t)-1}{6(2t+1)}>0.
\]
The difference is exactly the additional restriction that the real Pluecker relation forces the three complementary product magnitudes to form a degenerate triangle; the complex Pluecker relation permits a nondegenerate triangle. This comparison is included for structural context only.
