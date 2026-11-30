# Sharp trace-endpoint asymptotic for all rectangular rank-one triples

**Agent 33, 2026-11-30. Candidate analytic partial theorem; independent review and novelty assessment pending.** Extends the Hermitian rank-one theorem to arbitrary real or complex rectangular matrices of rank at most one, with no restriction on dimension or norm weights. The original unrestricted optimal-constant question remains open.

For \(p>1\), define \(K_p^{(1)}\) to be the least constant such that \(N\le K_p^{(1)} D\) for every same-size complex rectangular rank-at-most-one triple, where
\[
N=\sum_i\|A_i\|_p-\|\sum_i A_i\|_p,\qquad
D=\sum_{i<j}(\|A_i\|_p+\|A_j\|_p-\|A_i+A_j\|_p).
\]
Then, with natural logarithms,
\[
\boxed{\lim_{\delta\downarrow0}\delta\log(1/\delta)K^{(1)}_{1+\delta}=2/3.}
\]
Thus any larger asymptotic coefficient or faster growth requires some matrices of rank at least two. The proof below is uniform in all degeneracies, including unequal and exponent-dependent weights, and dimensions depending on the exponent.

## 1. Pair formulas and scalar mixing

Zero summands give \(N=D\); assume all three nonzero. By padding with zeros, use square matrices in dimension at least three. Write \(A_i=a_i u_i v_i^*\), with \(a_i=\|A_i\|_p=\|A_i\|_1>0\), and \(u_i,v_i\) unit vectors. Relabel so \(a_1=a\ge a_2=b\ge a_3=c\); \(W=a+b+c\).

For a pair \(i,j\), put \(\alpha=u_i^*u_j,\ \beta=v_i^*v_j,\ s=\sqrt{1-|\alpha|^2},\ t=\sqrt{1-|\beta|^2}\), \(k_{ij}=a_i a_j/(a_i+a_j)\), and let \(\lambda_{ij}\ge\mu_{ij}\ge0\) be the two singular values of \(A_i+A_j\), including zeros. Write \(E_{ij}=a_i+a_j-\|A_i+A_j\|_1,\ E=\sum E_{ij}\), \(n=W-\|\sum A_i\|_1\).

The pair Frobenius norm and exterior-square norm yield
\[
\lambda\mu=a_i a_j st,\quad
(\lambda+\mu)^2=a_i^2+a_j^2+2a_i a_j h,\quad h=\Re(\alpha\bar\beta)+st.
\]
The exterior-square identity follows directly by expressing the two rank-one terms in orthonormal bases of their left and right two-vector spans; a zero wedge gives a zero determinant. Rationalizing the trace deficit gives
\[
E_{ij}\ge k_{ij}(1-h)
=\tfrac12 k_{ij}(|\alpha-\beta|^2+(s-t)^2). \tag{1}
\]
Also \(\mu\le\min(a_i,a_j)\) by the best rank-one approximation theorem in trace norm, so
\[
\lambda\ge\max(a_i,a_j)-E_{ij},\qquad
\lambda\le a_i+a_j. \tag{2}
\]

Define \(g_p(x,y)=x+y-(x^p+y^p)^{1/p}\) for \(x,y\ge0\). It is increasing, homogeneous, concave separately (differentiate with the other variable fixed), and hence separately subadditive since it vanishes at zero. If \(L\ge m>0,\ p=1+\delta\), concavity of the \(1/p\)-power gives
\[
g_p(L,m)\ge m[1-p^{-1}(m/L)^\delta]
\ge m\max\{\delta/p,\,1-\exp[-\delta\log(L/m)]\}. \tag{3}
\]
Exactly, the Schatten pair deficit is \(E_{ij}+g_p(\lambda_{ij},\mu_{ij})\). Thus
\[
D=E+\sum_{i<j}g_p(\lambda_{ij},\mu_{ij}). \tag{4}
\]

## 2. Entropy loss is bounded by pair deficits

Uniformly over all \(p>1\),
\[
N\le n+80D. \tag{5}
\]
If \(E\ge a/4\), use \(N\le W\le3a\le12E\). Otherwise express the sum \(S=\sum A_i\) in blocks relative to \(u_1,v_1\) and their perpendicular complements. For \(j=2,3\), set \(\alpha_j=u_1^*u_j,\ \beta_j=v_1^*v_j,\ x_j=u_j-\alpha_j u_1,\ y_j=v_j-\beta_j v_1,\ s_j=\|x_j\|,\ t_j=\|y_j\|\). By (1) and \(k_{1j}\ge a_j/2\),
\[
a_j(|\alpha_j-\beta_j|^2+(s_j-t_j)^2)\le4E_{1j}. \tag{6}
\]
The leading scalar block \(h_0=a+\sum_{j>1}a_j\alpha_j\bar\beta_j\) satisfies \(\Re h_0\ge a-2E>a/2\). Write the remaining blocks as row \(R\), column \(L_0\), and bottom block \(B_0\). Then
\[
\|B_0\|_1\le\sum_{j>1}a_j s_jt_j,\quad
\|L_0\|\|R\|\le (\sum a_js_j)(\sum a_jt_j)
\le a\sum a_j(s_j^2+t_j^2)
\le a(2\sum a_js_jt_j+4E).
\]
Here the last sums are over \(j=2,3\); the middle inequality uses Cauchy--Schwarz and \(b+c\le2a\). Subtract the rank-one matrix with the same top row and left column, whose bottom block is \(L_0R/h_0\). The trace-norm best rank-one approximation formula bounds the singular-value tail \(T_S=\sigma_2(S)+\sigma_3(S)\) by
\[
T_S\le\|B_0-L_0R/h_0\|_1\le5\sum a_js_jt_j+8E
\le10(\mu_{12}+\mu_{13})+8E.
\]
The last step is the pair product identity with \(\lambda_{1j}\le2a\).

Now
\[
N-n=\|S\|_1-\|S\|_p
=g_p(\sigma_1,\sigma_2)+g_p((\sigma_1^p+\sigma_2^p)^{1/p},\sigma_3)
\le2g_p(3a,T_S).
\]
Separate subadditivity bounds this by \(20g_p(3a,\mu_{12})+20g_p(3a,\mu_{13})+16g_p(3a,E)\). Since \(\lambda_{1j}\ge3a/4\) by (2), \(g_p(3a,\mu)\le4g_p(\lambda_{1j},\mu)\); also \(g_p(3a,E)\le E\). Apply (4) to obtain (5).

## 3. Quantitative trace-norm gluing

An absolute constant \(C_0\) satisfies
\[
n\le 2E+C_0\sqrt{bE}. \tag{7}
\]
To see this, pad to a common square dimension. The trace norm's unitary variational formula gives
\[
n=\tfrac12\min_{Q\ {\rm unitary}}\sum_i a_i\|u_i-Qv_i\|^2.
\]
Restrict to \(Qv_1=u_1\). With the notation of section 2 the longitudinal cost is \(\frac12\sum_{j>1}a_j|\alpha_j-\beta_j|^2\le2E\). The perpendicular cost is at most \(\frac12\|\sqrt G-\sqrt H\|_F^2\) where \(G,H\) are the two-by-two Gram matrices of columns \(\sqrt{a_j}x_j,\sqrt{a_j}y_j\). Indeed, extend the respective polar factors of these two column matrices to isometries from \(\mathbb C^2\); a perpendicular unitary can align those isometries exactly.

For positive semidefinite \(G,H\), \(\|\sqrt G-\sqrt H\|_{\rm op}\le\sqrt{\|G-H\|_{\rm op}}\): if \(r=\|G-H\|_{\rm op}\), apply operator monotonicity of the square root to \(G\le H+rI\) and conversely, then the scalar inequality \(\sqrt{h+r}\le\sqrt h+\sqrt r\). Thus the perpendicular cost is at most \(\|G-H\|_{\rm op}\), since these Gram matrices have order two.

Each diagonal difference is \(a_j(s_j^2-t_j^2)\), bounded in absolute value by \(2a_j|s_j-t_j|\le4\sqrt{bE}\) by (6). The off-diagonal difference is
\[
\sqrt{bc}\,[u_2^*u_3-v_2^*v_3-(\bar\alpha_2\alpha_3-\bar\beta_2\beta_3)].
\]
The first difference times \(\sqrt{bc}\) is at most \(\sqrt{2(b+c)E_{23}}\le2\sqrt{bE}\) by (1). The second is bounded by \(\sqrt{bc}(|\alpha_2-\beta_2|+|\alpha_3-\beta_3|)\le4\sqrt{bE}\) by (6). For example \(C_0=16\) now suffices. This proves (7) in every dimension, with the *second* largest norm weight, a crucial point.

## 4. Necessary scales for any divergent ratio

Consider any sequence \(\delta\downarrow0,\ p=1+\delta\) and triples satisfying \(D>0,\ \delta\log(1/\delta)N/D\ge\kappa>0\). Put \(L=\log(1/\delta)\). All asymptotic notation below refers to this sequence. By (5),
\[
n>0,\qquad D/n=O_\kappa(\delta L),\qquad E=o(n).
\]
Equation (7) then implies \(b/n\ge k_\kappa/(\delta L)\) eventually for a positive \(k_\kappa\). From (3)--(4) all \(\mu_{ij}=O_\kappa(Ln)\); by (2) every \(\lambda_{ij}\ge b-E\). Thus for each nonzero \(\mu_{ij}\),
\[
\lambda_{ij}/\mu_{ij}\ge k'_\kappa/(\delta L^2),\qquad
g_p(\lambda_{ij},\mu_{ij})\ge(1-o(1))\delta L\mu_{ij}.
\]
The latter uses the lower bound on the logarithm, so it is uniform even when the actual logarithm is arbitrarily large. In particular
\[
D\ge(1-o(1))\delta L\sum_{i<j}\mu_{ij},\quad
\mu_{ij}=O_\kappa(n),\quad a/n,b/n\longrightarrow\infty. \tag{8}
\]

It remains to prove \(\mu_{ij}\ge n/2-o(n)\) for all three pairs along such sequences. We do so separately for \(c/n\) bounded and tending to infinity; taking subsequences suffices to cover all possibilities.

## 5. Small third weight: \(c=O(n)\)

By (1), (2), (8) the left and right pair angles of columns 1 and 2 satisfy \(s_{12}^2+t_{12}^2=O(n/b)=o(1)\), and their overlaps satisfy \(|\alpha_{12}-\beta_{12}|=o(1)\). In detail \(k_{12}s_{12}t_{12}\le\mu_{12}=O(n)\) and \(k_{12}(s_{12}-t_{12})^2\le2E\). Multiply \(u_2,v_2\) by a common phase making \(\alpha_{12}\ge0\). Then \(u_2-u_1,v_2-v_1\) tend to zero in norm.

Write \(A_1+A_2=\lambda uv^*+\mu xy^*\), an SVD with \(\mu=\mu_{12}\) (omit the second term if zero). Its leading singular vectors can be chosen with \(\|u-u_1\|+\|v-v_1\|=o(1)\): the normalized matrix \((A_1+A_2)/(a+b)\) differs by \(o(1)\) in operator norm from \(u_1v_1^*\), \(\lambda/(a+b)\to1\) and \(\mu/(a+b)\to0\). Pairing with \(u_1,v_1\) gives \(\Re[(u_1^*u)\overline{(v_1^*v)}]\to1\); choose their common phase accordingly.

Write \(u_3=w,v_3=z\), \(\alpha=u^*w,\beta=v^*z,\ s=\sqrt{1-|\alpha|^2}, t=\sqrt{1-|\beta|^2}\). Uniform continuity of these scalar functions on the closed unit disks, the vector convergences, and \(c=O(n)\) give
\[
c(1-\Re(\alpha\bar\beta)-st)=o(n),\qquad
cst=\mu_{13}+o(n)=\mu_{23}+o(n).
\]
For the first use (1) with \(k_{13}\ge c/2\); for the second use \(\lambda_{13}/a\to1,\lambda_{23}/b\to1\) and the product identities. Pinch \(S\) onto the leading scalar block and its complementary block. This is contractive in trace norm, since it is the average of the original matrix and the matrix obtained by simultaneous left/right sign changes on the complements. The leading block norm is at least \(\lambda+c\Re(\alpha\bar\beta)\); the complementary block contains \(\mu xy^*\) plus the projected third rank-one term of norm \(cst\), so has norm at least \(|\mu-cst|\). Consequently
\[
n\le E_{12}+\mu+c-c\Re(\alpha\bar\beta)-|\mu-cst|
=2\min(\mu,cst)+o(n).
\]
This proves the three desired pair lower bounds in this case.

## 6. All weights large: \(c/n\to\infty\)

We give details of the uniform tangent argument, in particular allowing arbitrary ratios among the three large weights.

### 6.1 Centered tangents and pinching

Use the pivot notation of section 2, with \(\alpha_1=\beta_1=1,\ x_1=y_1=0\). Gauge each pair of vectors \(u_i,v_i\) by the same phase to make \(\alpha_i\ge0\). From (1), (8) and \(k_{1i}\ge a_i/2\),
\[
a_i(\|x_i\|^2+\|y_i\|^2)=O(n),\quad
a_i|\alpha_i-\beta_i|^2=o(n).
\]
All tangents tend to zero in norm because \(a_i/n\to\infty\). Since \(\alpha_i=\sqrt{1-\|x_i\|^2}\), it follows that
\[
\sum_i a_i|1-\alpha_i|^2=o(n),\qquad
\sum_i a_i|1-\beta_i|^2=o(n).
\]
The first follows from the fourth powers of the small tangents, the second by the preceding overlap bound.

Let \(\bar x=\sum a_i x_i/W,\ \bar y=\sum a_i y_i/W,\ \xi_i=x_i-\bar x,\ \zeta_i=y_i-\bar y\).
Write \(V_x=\sum a_i\|\xi_i\|^2,\ V_y=\sum a_i\|\zeta_i\|^2,\ T=\sum a_i\xi_i\zeta_i^*\). Both variances are \(O(n)\), and \(\|\bar x\|^2+\|\bar y\|^2=O(n/W)=o(1)\).
Set \(u_0=(u_1+\bar x)/\sqrt{1+\|\bar x\|^2}\) and \(v_0=(v_1+\bar y)/\sqrt{1+\|\bar y\|^2}\). We have the weighted errors
\[
\sum_i a_i\|P_{u_0^\perp}u_i-\xi_i\|^2=o(n),\quad
\sum_i a_i\|P_{v_0^\perp}v_i-\zeta_i\|^2=o(n). \tag{9}
\]
Indeed \(u_i-u_0=\xi_i+(\alpha_i-1)u_1+(u_1+\bar x-u_0)\); the last two terms have total weighted squared norm \(o(n)\) since \(W\|\bar x\|^4=O(n^2/W)=o(n)\). Projecting \(\xi_i\) changes it by squared norm at most \(\|\bar x\|^2\|\xi_i\|^2\) because it was perpendicular to \(u_1\). The argument for the right vectors uses \(\beta_i\) instead.

For \(\alpha'_i=u_0^*u_i,\ \beta'_i=v_0^*v_i\), also \(\sum a_i|\alpha'_i-\beta'_i|^2=o(n)\). To check, use \(\alpha'_i=(\alpha_i+\bar x^*x_i)/\sqrt{1+\|\bar x\|^2}\); the weighted squared distances to 1 are bounded by a constant times \(\sum a_i|\alpha_i-1|^2+\|\bar x\|^2\sum a_i\|x_i\|^2+W\|\bar x\|^4=o(n)\), and likewise for \(\beta'\).

The leading scalar block of \(S\) now has real part
\[
\sum a_i\Re(\alpha'_i\bar\beta'_i)
=W-\tfrac12(V_x+V_y)+o(n).
\]
Here use \(2(1-\Re(\alpha'\bar\beta'))=(1-|\alpha'|^2)+(1-|\beta'|^2)+|\alpha'-\beta'|^2\) and (9). The complementary block \(\sum a_i(P_{u_0^\perp}u_i)(P_{v_0^\perp}v_i)^*\) differs from \(T\) in trace norm by \(o(n)\): expand the rank-one differences and use Cauchy--Schwarz with (9) and the \(O(n)\) weighted squared tangent norms. The same trace-norm pinching as in section 5 therefore yields
\[
n\le\tfrac12(V_x+V_y)-\|T\|_1+o(n). \tag{10}
\]

### 6.2 Pair contrast energies

For every pair \(i,j\) we have
\[
k_{ij}\|x_i-x_j\|^2=\mu_{ij}+o(n)
=k_{ij}\|y_i-y_j\|^2+o(n). \tag{11}
\]
For the first identity, \(1-|u_i^*u_j|^2=\|u_i-u_j\|^2-|1-u_i^*u_j|^2\), and \(\|u_i-u_j\|^2=|\alpha_i-\alpha_j|^2+\|x_i-x_j\|^2\). The correction terms, multiplied by \(k_{ij}\le\min(a_i,a_j)\), are \(o(n)\). Indeed
\[
|1-u_i^*u_j|\le|1-\alpha_i|+|1-\alpha_j|+\|x_i\|\|x_j\|,
\]
whose first two squares have weighted size \(o(n)\), and the last product square has weighted size at most \(a_i\|x_i\|^2\|x_j\|^2=o(n)\). The identical argument for right vectors uses the complex \(\beta_i\). Thus \(k_{ij}\|x_i-x_j\|^2=k_{ij}s_{ij}^2+o(n)\), and analogously for \(y,t_{ij}\). The pair product identity gives \(k_{ij}s_{ij}t_{ij}=(\lambda_{ij}/(a_i+a_j))\mu_{ij}=\mu_{ij}+o(n)\) because every weight is large relative to \(n\). Also \(k_{ij}(s_{ij}-t_{ij})^2\le2E_{ij}=o(n)\). These imply each weighted angle square equals \(\mu_{ij}+o(n)\) (use \(k(s^2+t^2)=2kst+k(s-t)^2=O(n)\), then Cauchy--Schwarz). This proves (11).

The centered variance identity gives
\[
V_x-V_y=\sum_{i<j}\frac{a_i+a_j}{W}\,k_{ij}
(\|x_i-x_j\|^2-\|y_i-y_j\|^2)=o(n). \tag{12}
\]

### 6.3 Two-dimensional index-space argument

Regard \(X,Y\) as linear maps from \(\mathbb C^3\) with columns \(\sqrt{a_i}\xi_i,\sqrt{a_i}\zeta_i\). Then \(T=XY^*\), \(\|X\|_F^2=V_x,\|Y\|_F^2=V_y\); both maps annihilate the unit index vector \((\sqrt{a_1},\sqrt{a_2},\sqrt{a_3})/\sqrt W\).

Fix any pair \(i,j\). The unit contrast \(v=(\sqrt{a_j}e_i-\sqrt{a_i}e_j)/\sqrt{a_i+a_j}\) lies in the perpendicular two-dimensional index space. Complete it to an orthonormal basis \(v,v'\) of that space. Write \(A=\|Xv\|,B=\|Yv\|,C=\|Xv'\|,F=\|Yv'\|\). By (11), \(A^2=B^2+o(n)=\mu_{ij}+o(n)\); by (12), \(C^2-F^2=o(n)\). Thus \((A-B)^2+(C-F)^2=o(n)\).
Since \(XY^*=Xv(Yv)^*+Xv'(Yv')^*\), the reverse trace triangle inequality gives \(\|T\|_1\ge|AB-CF|\). Substitute into (10):
\[
\begin{aligned}
n&\le\tfrac12(A^2+B^2+C^2+F^2)-|AB-CF|+o(n)\\
&=2\min(AB,CF)+\tfrac12[(A-B)^2+(C-F)^2]+o(n)\\
&\le 2\mu_{ij}+o(n).
\end{aligned}
\]
The argument works separately for every pair and requires no conditioning of the three contrast directions, which may coalesce for highly unequal weights. This proves the desired estimate.

## 7. Conclusion and lower bound

Sections 5--6 give \(\sum_{i<j}\mu_{ij}\ge(3/2-o(1))n\). By (8) and (5),
\[
\delta L N/D\le\frac{1}{(1-o(1))(3/2-o(1))}+80\delta L\to 2/3
\]
as an upper limsup for every sequence whose normalized ratio is bounded away from zero. This is sufficient to bound the restricted optimal constant's limsup (otherwise choose approximate maximizing sequences). If \(D=0\), strict convexity gives \(N=0\).

The matching lower example already lies in the real symmetric rank-one class:
\[
A=\begin{pmatrix}R&\sqrt R\\\sqrt R&1\end{pmatrix},\quad B=\begin{pmatrix}R&-\sqrt R\\-\sqrt R&1\end{pmatrix},\quad C=\begin{pmatrix}0&0\\0&-2\end{pmatrix},\ R=1/\delta.
\]
Here \(N=4\) exactly, and \(D\sim 6\delta L\) by the explicit singular values and Taylor expansion in [the Hermitian proof](rank-one-trace-asymptotic-agent33.md#5-matching-lower-bound-with-three-rank-one-matrices). Thus the lower liminf is also \(2/3\).

A second, balanced complex witness illustrates the all-large-weight case. Let \(\omega=e^{2\pi i/3}\), \(u_j=(\sqrt{1-\delta},\sqrt\delta\,\omega^j)^T\), \(A_j=u_j u_j^T,\ j=0,1,2\). Each single norm is 1; their sum is \(\operatorname{diag}(3(1-\delta),0)\), hence \(N=3\delta\). For each pair \(\alpha=1-\delta+\delta\omega^{\pm1},\beta=\bar\alpha\), so \(E_{ij}=O(\delta^2)\) and \(\lambda\mu=1-|\alpha|^2=3\delta(1-\delta)\), whence \(\mu=(3/2)\delta+O(\delta^2),\lambda=2+O(\delta)\). Formula \(g_p(\lambda,\mu)=\mu[1-p^{-1}(\mu/\lambda)^\delta]+O(\mu^2)\), from Taylor expansion at \(\lambda\), gives each pair deficit \((3/2+o(1))\delta^2 L\). This also attains \(2/3\) with equal weights and vanishing unnormalized triple deficit.

## 8. Scope

This is a candidate complete sharp asymptotic only for rank-at-most-one triples. Arbitrary rank, unrestricted \(C_p\), and exact finite-p constants remain open. The full rank-one proof is independent of the Hermitian sign-specific geometric argument except for the lower witness. The general difficulty is to extend the index-space cancellation inequality to larger rank and relate the relevant residual spectral mass to pair entropy gaps; section 6 exploits the index dimension exactly two.

Sources: Audenaert--Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356; [Hermitian rank-one proof](rank-one-trace-asymptotic-agent33.md); [Agent 18 unrestricted trace-endpoint coefficient](trace-endpoint-and-rate-agent18.md). General problem and endpoint literature accessed 2026-11-30; no comprehensive novelty search or Lean formalization, independent review pending.
