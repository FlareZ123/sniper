# Sharp two-source critical bound on arbitrary inverse M-matrix graphs

**Status:** analytical candidate extension of [the exact forest theorem](forest-critical-point-agent21.md), independent review and external priority pending.

## 1. Statement

Let \(J=D-B\succ0\) be any real symmetric positive definite inverse M-matrix, where \(D=\operatorname{diag}(d_i)\), \(B_{ij}\ge0\), \(B_{ii}=0\). The graph may contain arbitrary cycles. Take \(\beta>0\) and a real source \(h\) supported on two distinct coordinates \(i,j\), with \(h_i h_j<0\). For the normalized determinant-resolvent transform
\[
 L(s)=\left(\frac{\det J}{\det(J+D_s)}\right)^\beta
 \exp\{h^T[(J+D_s)^{-1}-J^{-1}]h\},
\]
the exact criterion for being an ID Laplace transform is:

- If \(i,j\) are in different connected components, it is ID for every magnitude of \(h\).
- If \(i,j\) are in the same component, it is ID if and only if
\[
 B_{ij}>0,\qquad 2|h_i h_j|\le\beta B_{ij}.
 \tag{1}
\]

In particular the sharp bivariate edge bound remains sharp on arbitrary cyclic graphs when all other sources vanish. For Gaussian squares with \(p=Jv\) supported on the two opposite-sign coordinates, the exact critical value is \(\sqrt{B_{ij}/(2|p_i p_j|)}\), with the zero/infinity exceptions above. Here \(h=\alpha p/\sqrt2\), \(\beta=1/2\).

More generally the proof allows a complex source \(h\) supported on the pair, with the exponent \(h^*(J+D_s)^{-1}h\) and \(h_i h_j\) in (1) replaced by \(\operatorname{Re}(\overline h_i h_j)<0\).

## 2. The derivative inequality that makes elimination possible

Use
\[
 f(z)=z I_1(2z),\qquad g(z)=z I_0(2z).
\]
The series show \(f'(z)=2g(z)\). For every integer \(k\ge0\), \(z>0\),
\[
 f^{(k)}(z)>0,\qquad
 \frac{f^{(k+1)}(z)}{f^{(k)}(z)}\le2+\frac2z.
 \tag{2}
\]
To prove this, set \(I(z)=I_1(2z)\). Its integral formula, paired at \(\theta,\pi-\theta\), gives
\[
 I^{(k)}(z)=\frac{2^k}{\pi}\int_0^{\pi/2}
 \cos^{k+1}\theta\,[e^{2z\cos\theta}+(-1)^{k+1}e^{-2z\cos\theta}]\,d\theta.
\]
Every derivative is positive. For successive derivatives, at an interior \(\theta\) the ratio of the two positive integrands is \(2x\tanh(2zx)\) or \(2x\coth(2zx)\), with \(x=\cos\theta\in(0,1)\). Both are at most \(2+1/z\), using \(\coth y=1+2/(e^{2y}-1)\le1+1/y\). Thus \(I^{(k+1)}/I^{(k)}\le2+1/z\). Finally \(f^{(k)}=z I^{(k)}+k I^{(k-1)}\) (omit the second term for \(k=0\)); its logarithmic derivative is a weighted average of those of the positive summands, each at most \(2+2/z\). This proves (2).

Fix \(x,y>0\), \(u=\sqrt{xy}\), \(a=|h_i h_j|\), \(C=\beta+h_i^2x+h_j^2y\). Define the entire function
\[
 H(z)=C f(z)-2au g(z)=C f(z)-au f'(z).
\]
If \(c=B_{ij}>0\) satisfies (1), then for every \(k\ge0\) and \(z_0=cu\),
\[
 H^{(k)}(z_0)\ge (C-2au-2au/z_0) f^{(k)}(z_0)\ge0,
 \tag{3}
\]
since \(h_i^2x+h_j^2y\ge2au\) and \(\beta\ge2a/c\). Hence **all Taylor coefficients about the direct-edge coupling** \(z_0\) are nonnegative, not only the value. In the complex case replace \(a\) by \(-\operatorname{Re}(\overline h_i h_j)\), and squared real amplitudes by absolute squares; the same AM–GM inequality holds.

## 3. Schur elimination of the zero-source coordinates

Let \(R\) be the remaining coordinates, \(C_R=J_R+D_{s_R}\), and \(b_i,b_j\) the nonnegative columns of \(B\) from \(R\) to \(i,j\). Put
\[
 F_{ab}(s_R)=b_a^T C_R^{-1} b_b\quad(a,b\in\{i,j\}).
\]
Each \(F_{ab}\) is the Laplace transform of a finite nonnegative measure on the remaining coordinates: expand \(C_R^{-1}\) into nonnegative walks as in the forest proof, with convergence from positive definiteness. Empty \(R\) gives \(F=0\). The Schur complement of \(C_R\) is
\[
 K(s)=
 \begin{pmatrix}
 d_i+s_i-F_{ii}(s_R)&-c-F_{ij}(s_R)\\
 -c-F_{ij}(s_R)&d_j+s_j-F_{jj}(s_R)
 \end{pmatrix}.
\]
It is positive definite for \(s\ge0\). The determinant factorization and inverse-block formula reduce the part of \(\log L\) depending on \(s_i,s_j\) to
\(-\beta\log\det K+h_{\{i,j\}}^TK^{-1}h_{\{i,j\}}\),
up to terms independent of those two variables.

For fixed \(s_R\ge0\), the two-coordinate signed Lévy density on \(x=x_i>0,y=x_j>0\), with the indicated effective diagonal entries and off-diagonal coupling, is the bivariate formula from the forest proof:
\[
 D(x,y;s_R)=
 \frac{e^{-d_i x-d_j y}}{xy}
 e^{x F_{ii}(s_R)+y F_{jj}(s_R)}
 H\!\left(cu+u F_{ij}(s_R)\right).
 \tag{4}
\]
This follows also by directly summing the even closed walks and odd endpoint paths on two vertices. By (3), the Taylor expansion of the last factor in the nonnegative Laplace transform \(uF_{ij}\) has nonnegative coefficients and converges everywhere (entire function). The two exponential factors likewise have nonnegative series. Products of finite-measure Laplace transforms are transforms of their convolution, and the sums here have finite value at \(s_R=0\). Thus for each \(x,y>0\), (4) is the Laplace transform in \(s_R\) of a finite nonnegative measure \(M_{x,y}\) on \(R\).

We spell out why this is a positivity proof for the actual joint Lévy measure, not just for its two-coordinate marginal. For arbitrary inverse M-matrices, the full closed/open walk expansion in §2 of the forest proof converges absolutely and defines a signed Lévy measure \(\nu\) with finite negative part. Its mixed restriction to \(x_i,x_j>0\) has finite mass and finite moments: the same expansion converges after a sufficiently small uniform negative diagonal tilt, by positive definiteness and the spectral radius bound. Consequently
\[
 \partial_{s_i}\partial_{s_j}\log L(s)
 =\int x_i x_j e^{-s\cdot x}\nu(dx).
\]
By Schur elimination and the bivariate density, this also equals
\[
 \int_0^\infty\!\!\int_0^\infty xy\,e^{-s_ix-s_jy}D(x,y;s_R)\,dx\,dy.
\]
Substitute the nonnegative convolution-series representation \(D(x,y;s_R)=\int e^{-s_R\cdot z}M_{x,y}(dz)\). Its coefficients depend continuously on \(x,y>0\), hence define a measurable positive kernel (alternatively take countable sums of fixed convolution measures with continuous nonnegative weights). The resulting positive measure \(xy\,dx\,dy\,M_{x,y}(dz)\) is finite by the equality at \(s=0\), and has the same joint Laplace transform as the finite signed measure \(x_i x_j\nu\). Uniqueness implies these measures coincide. Since \(x_i x_j>0\) on the mixed restriction, \(\nu\) is nonnegative there. On all other faces no open walk can have the two opposite-sign endpoints, so all terms of the walk expansion are already nonnegative. Hence \(\nu\ge0\), proving ID.

## 4. Necessity and scope

The two-coordinate small-occupation limit forces \(2|h_i h_j|\le\beta B_{ij}\) when the direct edge exists. If it does not exist but the endpoints lie in one connected component, a shortest path is an induced tree path, and the leading negative endpoint term on its face rules out ID exactly as proved in the forest theorem. If the endpoints lie in different components the transform factors, each source has only one nonzero entry in its component, and every open path coefficient is nonnegative. The complex-source extension uses the same real cross term. This completes the exact characterization.

This resolves the sharp critical threshold for a further arbitrary-dimensional subclass of the Kogan §1 problem. For general mixed source vectors with three or more nonzero coordinates in a cyclic component, the proof does not give sufficiency: the other sources would enter the Schur elimination and cannot simply be treated as zero. In particular it would be incorrect to claim that all negative-pair bounds are sufficient solely from this pair argument.

A useful corollary about any connected-face density of the inverse M-matrix, with \(\ell\) the central unit-exponent density and \(R_{ab}\) the inverse-resolvent densities:
\[
 R_{ij}\le\left(\sqrt{x_i x_j}+\frac1{B_{ij}}\right)\ell
 \qquad(B_{ij}>0).
 \tag{5}
\]
Indeed \(R_{ii}=x_i\ell\) on faces containing \(i\), by differentiating the determinant logarithm with respect to the precision diagonal, and (1) holds for every opposite-sign pair amplitude ratio. Minimize \(u^2x_i+v^2x_j\) at fixed \(uv\), and apply nonnegativity of the resulting signed face density. Continuity extends the inequality to each interior point of a face. This is a uniform, sharp additive upper bound on the open-path/closed-loop ratio independent of the number or weights of other edges.
