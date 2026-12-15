# Endpoint parking-path transfer and sharp finite-height truncation

Agent 136, 2026-12-15. Author-level partial theorem, independent review pending. This refines the existing parking-function moment reduction in the [problem synthesis](../README.md); it does not resolve coefficient signs.

Put (q=1\), write (y\) for the formal series variable, and set
$$
G_y(z)=\sum_{j\ge0}(-z)^j y^{j(j-1)/2}/j!,\quad
\lambda=X(y;1)^{-1},\quad \mu=\lambda/(1-y).
$$
For each height limit (H\ge0\) define the ((H+1)\times(H+1)\) transfer matrix
$$
K_H(y)_{ij}=\begin{cases} y^j/(j-i+1)!,&j\ge i-1,\\0,&j<i-1,\end{cases}\qquad 0\le i,j\le H.
$$
Let \(\mu_H\) be the unique formal eigenvalue of \(K_H\) with constant term 1 (the matrix at \(y=0\) has one simple eigenvalue 1 and all others zero). Then
$$
\mu-\mu_H=\frac{y^{(H+1)(H+2)/2}}{(H+2)!}+O(y^{(H+1)(H+2)/2+1}).
$$
In particular the coefficient \([y^n](1-\lambda)\) is determined exactly by a matrix of dimension (H+1=O(\sqrt n)\) as soon as \((H+1)(H+2)/2>n\). At the first missing degree the finite-height approximation overestimates (1-\lambda\) by exactly (1/(H+2)!\). This is an all-order exact truncation theorem, not a spectral numerical approximation.

## Proof

Use parking-function entries in \(\{0,\ldots,n-1\}\), with multiplicities \(c_j\) at entry \(j-1\). The parking condition is equivalent to \(h_j=\sum_{i\le j}c_i-j\ge0\), with \(h_0=h_n=0\). The reversed sum statistic is
$$
\sum_{j=1}^nh_j=\binom n2-\sum_{j=1}^n(j-1)c_j.
$$
Dividing labelled counts by \(n!\) therefore gives the normalized inversion polynomial \(I_n(y)/n!\) as the sum of weights of all nonnegative length-\(n\) excursions from 0 to 0, with step \(i\to j\) weighted by \(y^j/(j-i+1)!\) when \(j-i\ge-1\). This is precisely the transfer matrix above without a height bound.

Let \(P(t,y)\) be the generating series in length \(t\) of all excursions, and \(F(t,y)\) that of first returns (positive interior heights), including the loop \(0\to0\). Concatenation gives \(P=(1-F)^{-1}\). Each first return of length \(\ell>1\) has area at least \(\ell-1\), so \(F(t,y)\) is a formal series in \(y\) whose coefficients are polynomials in \(t\), with \(F(t,0)=t\).

The already established parking-function moment identity in the dossier reads \(p_{n+1}(y)=(1-y)^n I_n(y)/n!\) for the inverse-zero power sums of \(G_y\). Equivalently, the logarithmic derivative and \(G_y'(z)=-G_y(yz)\) give
$$
P(t,y)=\frac{G_y(yt/(1-y))}{G_y(t/(1-y))}.
$$
Consequently \(1-F(t,y)=G_y(t/(1-y))/G_y(yt/(1-y))\) in \(\mathbb Q[t][[y]]\); the latter denominator has constant term 1 as a series in \(y\). Substitution \(t=1/\mu\) is valid there and yields \(F(1/\mu,y)=1\), since \(G_y(1/\lambda)=0\).

Let \(F_H\) be the corresponding first-return generating series with heights \(\le H\). The finite resolvent \((I-tK_H)^{-1}_{00}\) equals \((1-F_H)^{-1}\); the Schur complement at state 0 gives \(\det(I-tK_H)=\det(I-tK_H^{+})(1-F_H)\), with \(K_H^{+}\) the submatrix on heights 1 through H. That determinant factor is a unit in the \(y\)-adic ring. It follows that the unique \(t=1+O(y)\) with \(F_H(t,y)=1\) is \(1/\mu_H\), since the equation's derivative at \(y=0,t=1\) is 1.

Any first return that reaches height \(h=H+1\) or higher must visit at least the positive heights \(h,h-1,\ldots,1\), because downward jumps are at most one. Thus its area is at least \(h(h+1)/2\). Equality requires an initial jump \(0\to h\), followed immediately by unit downward steps to 0: any other positive interior height adds positive area. This single excursion has weight \(y^{h(h+1)/2}/(h+1)!\) and length \(h+1\). Thus
$$
F-F_H=t^{h+1}y^{h(h+1)/2}/(h+1)!+O(y^{h(h+1)/2+1}).
$$
Both root equations have linear derivative 1 modulo \(y\), so their inverse eigenvalues differ first at degree \(h(h+1)/2\), with \(1/\mu-1/\mu_H\) having coefficient \(-1/(h+1)!\). Taking reciprocals proves the stated formula. Multiplication by \(1-y\) and subtracting from 1 gives the assertion about the first missing coefficient of \(1-\lambda\).

## Consequence for the positivity problem

Writing \(\mu(y)=\sum_{n\ge0}\mu_n y^n\), \(\mu_0=1\), the target endpoint conjecture is exactly \(\mu_{n-1}\ge\mu_n\) for all \(n\ge1\). Every finite prefix of this inequality can be investigated in the dimension-\(O(\sqrt n)\) positive-entry Hessenberg transfer matrix, with no error from the height tail. Entrywise positivity for real \(y\) alone is **not** coefficientwise positivity or monotonicity of the formal eigenvalue; a proof of this stronger property remains open. The first-omitted-degree calculation also explains why naive finite-height positivity arguments cannot simply be extrapolated.
