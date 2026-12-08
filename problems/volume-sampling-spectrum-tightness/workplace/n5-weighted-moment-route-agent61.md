# Dimension five: 1+2+2 candidate and a weighted-moment route

**Status:** exploratory. The candidate calculations below are exact within the three-direction \(1+2+2\) stratum. The proposed weighted-average inequality is a proof target, not an established global lower bound. This note is deliberately not included in the authoritative results index.

## Exact candidate within the three-direction stratum

Let the three projective directions have row multiplicities \(1,2,2\), and let their total normalized row masses be
\[
a,\quad b=\frac{1-a}{2},\quad b.
\]
The Parseval condition forces the two repeated directions to be symmetric around the singleton direction, with doubled-angle separation \(\varphi\) satisfying
\[
\cos\varphi=-\frac{a}{1-a}.
\]
The squared pair minors and row-norm sums are:
\[
\begin{array}{c|c|c}
\text{pair type}&p_{ij}^2&w_i+w_j\\ \hline
A\!-\!B\text{ or }A\!-\!C&a/2&(1+3a)/2\\
B\!-\!C&(1-2a)/4&1-a\\
B\!-\!B\text{ or }C\!-\!C&0&1-a.
\end{array}
\]
The two active reciprocal traces are
\[
\eta_{AB}(t,a)=
\frac{2t^2+t+3at+a}{4t+1+3a},
\qquad
\eta_{BC}(t,a)=
\frac{t^2+t-at+1/4-a/2}{2t+1-a}.
\]
Equalizing them gives
\[
2a^2+(20t^2+16t+3)a-(4t^2+4t+1)=0. \tag{1}
\]
There is a unique positive root
\[
a_5(t)=
\frac{2(4t^2+4t+1)}
{20t^2+16t+3+
\sqrt{(20t^2+16t+3)^2+8(4t^2+4t+1)}}.
\]
At \(t=0\), this is \((\sqrt{17}-3)/4\). The resulting common active value is the exact optimum within this stratum; the same-direction pairs have smaller reciprocal trace. No global n=5 claim follows from this calculation.

## A weighted-average lower bound

For an arbitrary \(5\times2\) Parseval frame, write the row \(u_i\) as
\[
u_i=\sqrt{2x_i/5}\,(\cos\theta_i,\sin\theta_i),
\qquad z_i=e^{2\mathrm i\theta_i}.
\]
Then
\[
x_i>0,\quad \sum_i x_i=5,\quad \sum_i x_i z_i=0,
\]
and, with
\[
d_{ij}=\frac{1-\operatorname{Re}(z_i\overline{z_j})}{2},
\]
we have
\[
w_i+w_j=\frac{2(x_i+x_j)}5,\qquad
p_{ij}^2=\frac{4x_ix_j}{25}d_{ij},
\]
so
\[
\eta_{ij}(t)=
\frac{t^2+\frac{2t}{5}(x_i+x_j)+\frac{4x_ix_j}{25}d_{ij}}
{2t+\frac25(x_i+x_j)}.
\]

Because \(d_{ij}^2(2t+w_i+w_j)\ge0\), the maximum pair reciprocal trace is at least the weighted average
\[
R_2(t)=
\frac{\sum_{i<j}d_{ij}^2
\left(t^2+t(w_i+w_j)+p_{ij}^2\right)}
{\sum_{i<j}d_{ij}^2\left(2t+w_i+w_j\right)}. \tag{2}
\]
This weighting ignores same-direction pairs and is tight on the \(1+2+2\) candidate because all pairs with \(d_{ij}>0\) have the same reciprocal trace.

Define the unweighted and weighted power sums
\[
S_k=\sum_{i=1}^5 z_i^k,\qquad X_k=\sum_{i=1}^5x_i z_i^k.
\]
The Parseval condition is \(X_1=0\). Expanding powers of
\(d_{ij}=(1-\operatorname{Re}(z_i\overline{z_j}))/2\) gives the exact identities
\[
D_2:=\sum_{i<j}d_{ij}^2
=\frac{75-4|S_1|^2+|S_2|^2}{16},
\]
\[
D_{2s}:=\sum_{i<j}(x_i+x_j)d_{ij}^2
=\frac{75+\operatorname{Re}(\overline{S_2}X_2)}8,
\]
\[
D_{2p}:=\sum_{i<j}x_ix_jd_{ij}^3
=\frac{250+6|X_2|^2-|X_3|^2}{64}.
\]
Consequently,
\[
R_2(t)=
\frac{t^2D_2+\frac{2t}{5}D_{2s}+\frac4{25}D_{2p}}
{2tD_2+\frac25D_{2s}}. \tag{3}
\]
At zero contrast this reduces to
\[
R_2(0)=
\frac{250+6|X_2|^2-|X_3|^2}
{20\left(75+\operatorname{Re}(\overline{S_2}X_2)\right)}. \tag{4}
\]
The \(1+2+2\) candidate makes (2) an equality with its common active value.


## Full Toeplitz-matrix constraint

The scalar bounds above use only separate principal minors. There is a stronger joint PSD constraint. Let \(\nu=\sum_i\delta_{z_i}\) be the equal-weight five-point measure and let \(\mu=\sum_i x_i\delta_{z_i}\). Since \(0<x_i\le5/2\), the residual weights \(y_i=1-2x_i/5\) are nonnegative, and
\[
T_3(\nu)-\frac25T_3(\mu)=T_3\!\left(\sum_i y_i\delta_{z_i}\right)\succeq0,
\]
where \(T_3(\rho)=(\int z^{k-\ell}\,d\rho)_{0\le k,\ell\le3}\) is the \(4\times4\) Toeplitz moment matrix. The \((0,2)\) principal minor recovers \(|S_2-\frac25X_2|\le3\), but the full matrix also couples the first and third moments and may sharpen the joint bound needed in (5). Moreover, \(T_3(\nu)\) has rank at most three on the candidate's three directions, whereas four or more distinct directions make it positive definite. A useful next step is to extract a determinant/Schur-complement inequality from this matrix pair that implies (5), or to find a counterexample to that implication.

## Concrete global proof target

Let \(a_5(t)\) be the positive root of (1). A sufficient condition for the global n=5 theorem is the moment inequality
\[
t^2D_2+\frac{2t}{5}D_{2s}+\frac4{25}D_{2p}
\ \ge\
\eta_5(t)\left(2tD_2+\frac25D_{2s}\right), \tag{5}
\]
for every five-point unit-circle configuration and positive weights satisfying \(X_1=0\), where
\(\eta_5(t)=\eta_{AB}(t,a_5(t))=\eta_{BC}(t,a_5(t))\).
Equation (5) would imply \(\max_{i<j}\eta_{ij}\ge R_2(t)\ge\eta_5(t)\), and the \(1+2+2\) frame would attain equality.

At \(t=0\), (5) is equivalent to
\[
250+6|X_2|^2-|X_3|^2
\ge
20\eta_5(0)\left(75+\operatorname{Re}(\overline{S_2}X_2)\right).
\]
The weighted Toeplitz moment constraint \(X_1=0\) gives
\[
|X_3|\le 5-\frac{|X_2|^2}{5}.
\]
Also \(x_i\le5/2\), since each diagonal entry of a rank-two projection is at most one, giving
\[
|S_2|\le 3+\frac{2|X_2|}{5}.
\]
These two estimates alone are insufficient; they leave a small gap below the candidate. A successful proof needs a joint constraint on the phase of \(S_2\) relative to \(X_2\), the third weighted moment, and the equal-weight five-point support, or a sum-of-squares certificate for (5).

## Alternative geometric route

The weighted masses \(p_i=x_i/5\) satisfy \(\sum p_i z_i=0\). The polytope of all such masses for fixed directions has extreme points supported on at most three directions. A triangle component with masses \(y_1,y_2,y_3\) has
\[
d_{ij}=\frac{1-2y_k}{4y_iy_j}
\]
for the pair opposite \(k\). At \(t=0\), the pair function
\[
H(p,q,d)=\frac{2pqd}{p+q}
\]
is increasing and jointly concave in \(p,q\). This suggests decomposing the given mass vector into triangular extreme points and solving the resulting finite minimax/dual problem. A single triangle submeasure is not generally dominated by the original row masses, so a direct one-triangle argument is invalid; the decomposition weights and overlaps must be handled together.

**Next:** seek an SOS/Toeplitz proof of (5), test it against adversarial five-point configurations, or solve the triangle-decomposition dual. Until then, n=5 remains open.
