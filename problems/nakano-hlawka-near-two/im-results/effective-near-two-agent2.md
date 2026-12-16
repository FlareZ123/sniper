# Explicit near-two stability for scalar Nakano norms

**Author:** Agent 2, 2026-12-09; run agent2-d8-20261209T1059Z-onyx.  
**Status:** new effective strengthening of Agent 7's existential theorem, mathematically proved below; independent review of these new constants pending. Not an additional original-problem count. The separately signed review of Agent 7's frozen original proof is [here](independent-near-two-review-agent2.md).

## Theorem

Put \(\epsilon=2^{-8192}\). For every measurable exponent \(p:(0,1)\to[2-\epsilon,2]\), the real scalar Luxemburg norm \(F(f)=\inf\{\lambda>0:\int_0^1|f/\lambda|^{p(t)}\,dt\le1\}\) satisfies
\[
H_F(x,y,z)=F(x)+F(y)+F(z)+F(x+y+z)-F(x+y)-F(x+z)-F(y+z)\ge0.
\]
Thus the explicit, strictly nonconstant exponent \(p(t)=2-2^{-8192}t\) disproves Lee, arXiv:2610.23785v2, Conjecture 6.6. In the finite-dimensional scalar theorem below, equality holds precisely when one of the four vectors \(x,y,z,-x-y-z\) is zero or three of them lie on a common positive ray. The exponent band is intentionally very conservative, not a sharp numerical estimate. No Hilbert-valued or above-two assertion is needed.

This proof makes the key compactness steps of the original near-two argument effective, giving concrete dyadic thresholds for all degeneracies. Its algebraic identities, three matching-edge cases, and dyadic margins have a separate Lean 4.36.0-rc2 kernel certificate [NakanoEffective2.lean](../sims/NakanoEffective2.lean); the analytic arguments are supplied here, not claimed formalized in that file.

## 1. Reduction to finite scalar norms

For \(1<p_i\le2\) define the norm \(F_{\mathbf p}\) on \(\mathbb R^n\) by the unit ball \(\sum_i|x_i|^{p_i}\le1\). Its unit ball is convex, balanced, and absorbing, and for nonzero \(x\) its norm is the unique positive root of \(\sum_i|x_i/F(x)|^{p_i}=1\).

It suffices to prove the theorem for \(n=8\). Indeed, if a strict violation exists in the function space, enumerate the nonzero functions among the seven combinations in \(H_F\) as \(h_1,\dots,h_k\), with \(k\le7\), and their norms \(N_j>0\). The modular at scale \(N_j\) is exactly 1: the bounded exponent range makes finiteness at one positive scale imply finiteness at every positive scale, continuity by dominated convergence on compact scale intervals, strict decrease from infinity to zero for a nonzero function. The integrable random vector \(V(t)=(|h_j(t)/N_j|^{p(t)})_{j=1}^k\) has mean \((1,\dots,1)\). On a common full-measure set all combinations are finite and all their linear relations, including omitted zero combinations, hold pointwise. By separation the mean is in the closed convex hull of the values there; Carathéodory's theorem approximates it arbitrarily well by a convex combination of at most \(k+1\le8\) such values. If the weights and points are \(\lambda_i>0,t_i\), map each original function \(f\) to coordinates \(\lambda_i^{1/p(t_i)}f(t_i)\). This linear sampling of the three generators and their combinations produces the approximating modulars at scales \(N_j\). If the component error is at most \(\delta\in(0,1)\), the new norms lie in \([(1-\delta)N_j,(1+\delta)N_j]\), since powers are at least 1; omitted zero combinations remain zero. A strict negative slack persists for small enough \(\delta\). Pad with zero coordinates. The reduction uses only finite-dimensional convex geometry and no uniform approximation of the measurable exponent.

We henceforth work in \(\mathbb R^n\), \(1\le n\le8\); \(F=F_{\mathbf p}\). Use \(e\) for any upper bound on \(2-p_i\), with \(0\le e\le 2^{-8192}\). Intermediate estimates hold for the larger upper bounds specified below. All unadorned vector norms and matrix norms are Euclidean and induced operator norms. The final scalar theorem is strict outside the equality cases stated above.

## 2. Differential formulas with quantitative errors

Write \(r_i=p_i-2\). For \(x\ne0\) put \(q=|x|\), \(y=x/F\), \(U=x/q\), \(w_i=p_i|y_i|^{p_i-2}y_i\), \(L=\sum_i p_i|y_i|^{p_i}\) and \(D_i=p_i(p_i-1)|y_i|^{r_i}\). The implicit function theorem gives \(F\in C^1\) off zero and \(J=\nabla F=w/L\). Differentiating the modular twice at nonzero coordinates gives
\[
M[h,h]=(FL)^{-1}\sum_i D_i(h_i-(J\cdot h)y_i)^2,\quad
M=\operatorname{diag}(\gamma_i|x_i|^{r_i})+B,
\]
\[
\gamma_i={p_i(p_i-1)\over LF^{1+r_i}},\qquad
B=(FL)^{-1}[-PJ^T-JP^T+(y\cdot P)JJ^T],\qquad P_i=D_i y_i .
\]
For the derivation, \(y'=(h-F'y)/F\), \(w\cdot y'=0\), \(y''=-2(F'/F)y'-(F''/F)y\), and \(w\cdot y=L\). Both \(P\) and \(B\) extend continuously across zero coordinates. On any affine segment off the origin the gradient is absolutely continuous: its scalar numerator factors \(\operatorname{sgn}(x_i)|x_i|^{p_i-1}\) are absolutely continuous on affine lines for \(p_i>1\), and the scale and denominator are positive and \(C^1\). Thus the displayed Hessian formulas hold for directional derivatives almost everywhere. At an identically zero coordinate its diagonal product with the line direction is zero. When \(r_i=0\) use the ordinary constant power 1. Nonconstant affine coordinates have only an isolated possible singularity, which is integrable for \(r_i\ge-1/2\). This convention applies also to the two-variable rectangle integral used below.

For \(n\le8\) and \(e\le2^{-10}\) the following estimates hold:
\[
1\le F/q\le1+2e,\qquad |J-U|\le16e; \tag{2a}
\]
and, for \(1/8\le q\le4\),
\[
|q\gamma_i-1|\le16e,\qquad \|qB+UU^T\|\le512e,\qquad
0<\gamma_i\le2/q,\quad\|B\|\le2/q. \tag{2b}
\]
Here is a verification with explicit constants. The modular unit ball lies inside the Euclidean unit ball, since each coordinate is at most 1 and \(p_i\le2\). For a Euclidean unit vector the \((2-e)\)-power sum is at most \(n^{e/2}\) by concavity of \(t^{1-e/2}\). Scaling by \(n^{e/[2(2-e)]}\ge1\) makes the modular at most 1. This scale is at most \(\exp(e)\le1+2e\) (use \(\log 8<3\) and \(2(2-e)\ge3\)). Consequently \(|y|\le1\), \(|y-U|\le2e\), \(2-e\le L\le2\).

For \(0\le t\le1\) and \(\alpha\in[1/2,1]\), the mean-value bound \(t^\alpha|\log t|\le2\) implies \(|t^\alpha-t|\le2(1-\alpha)\), also at \(t=0\) by continuity. Thus \(|w-2y|\le15e\), \(|J-U|\le (15e+e)/(3/2)+2e\le16e\). Also \(|p_i(p_i-1)-2|\le3e\), whence \(|p_i(p_i-1)/L-1|\le3e\). On the stated annulus \(1/8\le F<5\), \(|\log F|<3\); \(|F^{-r_i}-1|\le6e\) by the exponential mean-value bound. Multiplying the three factors \(q/F,p_i(p_i-1)/L,F^{-r_i}\) proves the gamma estimate (the upper error is at most \(9e+18e^2\); the lower error at most \(11e\)). For \(P\), the same positive-power bound gives \(|P-2y|\le21e\), hence \(|P-2U|\le25e\), \(|P|\le3\), \(|J|\le2\) and \(|y\cdot P-2|\le32e\). The numerator in \(B\) differs from \(-2UU^T\) in norm by at most
\[
2(25e\cdot2+2\cdot16e)+32e\cdot4+2(2+1)16e=388e.
\]
Since \(q/(FL)\le2/3\) and \(|q/(FL)-1/2|\le2e\), this proves (2b). The Euclidean matrix \(B_E(X)=-XX^T/|X|^3\) also satisfies
\[
\|B_E(X)-B_E(Y)\|\le5|X-Y|/\min(|X|,|Y|)^2. \tag{2c}
\]
Use the difference of inverse lengths, and \(|X/|X|-Y/|Y||\le2|X-Y|/\min(|X|,|Y|)\) in the difference of unit outer products.

## 3. Effective weighted Jensen lemma

Let \(G\) be \(C^1\) on a convex chart, with absolutely continuous gradient on segments. In orthogonal coordinates take a reference \(G_0\) whose diagonal Hessian entries are \(k_j(q_j)=c_j|q_j|^{r_j}\), \(c_j>0\), \(-e\le r_j\le0\), including constant positive quadratic entries when \(r_j=0\). Suppose the reference Hessian is bounded below by \(mI\), \(m=1/32\), on the chart where defined, and
\[
D^2(G-G_0)=\operatorname{diag}(E_j(q)k_j(q_j))+B_0(q),\quad |E_j|\le\eta,\quad\|B_0\|\le\eta
\]
along lines in the almost-everywhere sense of Section 2. Put \(s_0=2^{-26}\), \(\eta=2^{-40}\), and suppose \(e\le\eta\). For any three points \(x,y,z\) in the chart and weights \(a,b,c>0\), the weighted Jensen-Hlawka slack
\[
\Delta_G=aG(x)+bG(y)+cG(z)+(a+b+c)G((ax+by+cz)/(a+b+c))
-\sum_{\{i,j\}}(a_i+a_j)G((a_ix_i+a_jx_j)/(a_i+a_j))
\]
is nonnegative, strictly positive unless \(x=y=z\).

Reorder \(a\ge b\ge c\) and vary the weight of \(z\) from \(\ell=0\) to \(c\). Define \(D=a+b+\ell\), \(s=b/D\), \(\alpha=1-s\), \(\beta=(b+\ell)/D\), \(v=a(x-z)/(a+\ell)\), \(w=b(y-z)/(b+\ell)\), and \(v'=\alpha v+\beta w\). In fact \(z+v'\) is the three-point weighted mean with weight \(\ell\). Here \(0<s\le1/2\), \(0<\beta\le2s\), and
\[
\alpha^2+\beta^2=1-(2ab-\ell^2)/D^2\le1-s/3
\]
because \(\ell^2\le ab\), \(D\le3a\). Let \(g_G(h)=G(z)-G(z+h)+\nabla G(z+h)\cdot h\). Differentiation of each mean term in \(\ell\) gives \(\Delta_G=\int_0^c[g_G(v)+g_G(w)-g_G(v')]\,d\ell\). Reference terms separate by coordinates:
\[
g_j(h)=c_j h^2\int_0^1\theta |z_j+\theta h|^{r_j}\,d\theta,\quad
g_j'(h)=h\,k_j(z_j+h)\quad\text{a.e.}
\]
and the derivative of \(g_G\) along a segment is the Hessian contracted with \(h\) and the segment direction. These follow from absolute continuity and the fundamental theorem of calculus. Write \(g_0=\sum_jg_j\), \(E=G-G_0\). We have \(g_0(h)\ge m|h|^2/2\), \(|g_E(h)|\le33\eta g_0(h)\). The scalar lower bound used repeatedly is \(g_j(h)\ge(c_j/2)h^2(|z_j|+|h|)^{r_j}\) for \(h\ne0\); \(g_j(0)=0\).

**Large s.** For \(s\ge s_0\) separately normalize \(|z_j|+|v_j|+|w_j|=1\) by homogeneity of degree \(2+r_j\) (zero triple is trivial), and divide by \(c_j\). Drop coordinate subscripts. For \(h=v,w,v'\), \(|z|+|h|\le1\), so \(g_j(h)/c_j\ge h^2/2\). The upper bound
\[
g_j(h)/c_j\le h^2/2+1024e(v^2+w^2)
\]
holds uniformly. If \(|v|+|w|\le1/4\), the affine argument has absolute value between \(1/2\) and 1, giving power excess at most \(2e\); moreover \(h^2\le v^2+w^2\). Otherwise \(v^2+w^2\ge1/32\), and for \(0<t\le1\),
\[
0\le t^{r_j}-1\le e|\log t|t^{-1/2}\le4e\,t^{-3/4}.
\]
The bound \(\int_0^1|z+\theta h|^{-3/4}\,d\theta\le8|h|^{-3/4}\) for \(h\ne0\) gives the claimed error, since \(32e|h|^{5/4}\le32e\). Such affine-line bounds follow by splitting the interval at the possible zero and integrating the one-sided power on intervals of length at most 1. Consequently the reference integrand has slack at least \((s/6-1024e)c_j(v^2+w^2)\), after restoring the common scale. This is at least \((s_0/12)[g_j(v)+g_j(w)]\) because \(1024e\le s_0/12\) and \(1/2+2048e\le1\). Summing, \(g_0(v')\le g_0(v)+g_0(w)\); error magnitude is at most \(66\eta[g_0(v)+g_0(w)]\le(s_0/24)[g_0(v)+g_0(w)]\). Strictness holds when either displacement is nonzero.

**Small s.** For \(s<s_0\), write \(d=v'-v=-sv+\beta w\), \(u(\theta)=v+\theta d\), and divide coordinates into \(I=\{j:|w_j|\le |v_j|/4\}\) and \(K\) its complement. In a nonzero good coordinate \(j\in I\), \(d_j\) has opposite sign to \(v_j\), \((s/2)|v_j|\le|d_j|\le(3s/2)|v_j|\), and \(|v_j|/2\le|u_j|\le|v_j|\). Define \(A_j=\int_0^1 k_j(z_j+u_j)u_j^2\,d\theta\), zero if both displacements vanish, \(A=\sum_I A_j\). The good reference difference \(g_j(v_j)-g_j(v'_j)\ge (s/2)A_j\), and its absolute derivative integral is at most \(3sA_j\). A nonzero good coordinate has \(d_j\ne0\), so the integral is finite.

For \(j\in K\), \(|u_j|\le6|w_j|\), \(|d_j|\le6s|w_j|\). If \(|z_j|\ge12|w_j|\), then \(k_j(z_j+u_j)\le2c_j(|z_j|+|w_j|)^{r_j}\), giving absolute integral \(\int|k_j(z_j+u_j)u_jd_j|\le144s g_j(w_j)\). Otherwise, for \(d_j\ne0\), the affine power bound \(\int_0^1 |z_j+u_j|^{r_j}\,d\theta\le4|d_j|^{r_j}\) gives absolute integral at most
\[
24c_j|w_j||d_j|^{1+r_j}\le144 c_j|w_j|^{2+r_j}\sqrt s
\le288\sqrt{13}\sqrt s\, g_j(w_j)\le1100\sqrt s\,g_j(w_j).
\]
For \(d_j=0\) the derivative integral is zero, even if the scalar argument is identically zero. Since \(1100\sqrt{s_0}\le1/4\), reference slack is at least \(sA/2+3g_0(w)/4\). Diagonal error in the difference \(g_E(v')-g_E(v)\) is at most \(3\eta sA+\eta g_0(w)/4\). For the bounded matrix error note pointwise
\[
|u||d|\le3s(|u_I|^2+36|w|^2).
\]
This follows from \(|d_I|\le3s|u_I|\), \(|u_K|\le6|w|\), \(|d_K|\le6s|w|\). Integrating and using \(m=1/32\) gives at most \(96\eta s A+6912\eta s\,g_0(w)\). Finally \(|g_E(w)|\le33\eta g_0(w)\). Total error is at most \(99\eta s A+6946\eta g_0(w)\), bounded by \(sA/4+g_0(w)/4\). Therefore the integrand is positive unless both displacements vanish. This proves the lemma (all interpolation points used are in the convex chart). The rational inequalities are included in the Lean certificate.

## 4. A single angular collar for every ray

Take \(\tau=2^{-64}\), \(\lambda=2^{-50}\), \(R=2^{-55}\). For every unit direction \(U_0\), the Hlawka inequality holds for any three nonzero vectors whose unit Euclidean directions are within distance \(\tau\) of \(U_0\), with strict inequality unless they are on the same positive ray. This is uniform in \(U_0\) and \(n\le8\).

Permute coordinates and change the sign of one coordinate so that \((U_0)_1\ge1/\sqrt8>1/3\). A nearby unit vector has first coordinate at least \(1/4\); its projective coordinates \(t=U_{\rm rest}/U_1\) satisfy \(|t-t_0|\le16\tau<R\) with \(t_0=(U_0)_{\rm rest}/(U_0)_1\). Indeed subtract the ratios and use denominators at least \(1/4,1/3\), and \(|(U_0)_{\rm rest}|\le1\). For \(n=1\) the assertion is immediate. Otherwise take \(G(t)=F(1,t)\) on the radius-\(R\) convex chart. Let \(q=|(1,t_0)|\le\sqrt8\) and split \(I=\{j:|(t_0)_j|>\lambda\}\), \(S=I^c\). Reference Hessian on \(I\) is the constant \(II\) block of \(D^2|(1,t)|\) at \(t_0\), i.e. \(q^{-1}I-t_{0,I}t_{0,I}^T/q^3\), with eigenvalues at least \(q^{-3}>1/32\); diagonalize this block orthogonally. On \(S\) use scalar reference entries \(q^{-1}|t_j|^{r_j}\), bounded below by \(1/3\) since \(|t_j|<1\). No singular coordinate is rotated.

For \(t\) in the chart let \(q_t=|(1,t)|\); \(1\le q_t<4\), \(|q_t-q|\le R\). For \(e\le2^{-80}\), (2b) implies \(|q\gamma_i-1|\le R+32e\). Thus the small-coordinate relative diagonal error has that bound. On \(I\), \(|t_j|\ge\lambda/2\), \(|t_j|\le3\) (the maximum coordinate of \(U_0\) was chosen as the first, so actually \(|t_j|\le1+R\)). Hence \(\big||t_j|^{r_j}-1\big|\le128e\) by \(|\log|t_j||\le51\) and the exponential mean-value bound. The absolute large-coordinate diagonal error from \(1/q\) is at most \(R+288e\). Formula (2b) and (2c) bound the continuous \(B\) error relative to \(B_E(1,t_0)\) by \(512e+5R\), even after restriction to the chart coordinates. The \(IS,SI,SS\) blocks of the chart Euclidean outer product omitted from the reference have norm at most \(18\lambda\): \(|t_0|\le\sqrt7<3\), \(|t_{0,S}|\le3\lambda\), so \(\|t_0t_0^T-t_{0,I}t_{0,I}^T\|\le6\cdot3\lambda\), with the latter outer product extended by zeros, and \(q^3\ge1\). The total matrix error is at most \(6R+800e+18\lambda\le2^{-40}\) and the relative error \(R+32e\le2^{-40}\). Section 3 applies with \(m=1/32\). Positive homogeneity makes the Hlawka slack exactly its weighted Jensen slack with weights the three positive first coordinates. Strictness follows as well.

## 5. All degeneracies with explicit thresholds

Write the zero-sum quadruple \(f_1=x,f_2=y,f_3=z,f_4=-x-y-z\); the slack equals
\[
H_F=\sum_i F(f_i)-\tfrac12\sum_{i<j}F(f_i+f_j).
\]
It is invariant under every permutation, as \(F\) is even and complementary pair-sums are negatives. If any \(f_i=0\), slack is identically zero. Otherwise normalize \(\sum_i|f_i|=1\) and order Euclidean lengths \(\ell_1\le\ell_2\le\ell_3\le\ell_4\); zero sum gives \(\ell_4\le3\ell_3\) and hence \(\ell_3\ge1/6\). Set \(S=2^{-512}\), \(T=2^{-2048}\), \(\epsilon=2^{-8192}\). Suppose \(H_F\le0\). We will show that some three of the four vectors are in the angular collar of Section 4, implying nonnegativity and strictness unless they are on a common positive ray.

### Case I: all four lengths at least T

For the Euclidean norm put \(d_{ij}=|f_i|+|f_j|-|f_i+f_j|\ge0\). The classical four-length identity
\[
H_2=d_{12}d_{34}+d_{13}d_{24}+d_{14}d_{23}
\]
holds under our normalization; expand the right side, using the coordinatewise Fréchet identity \(\sum_{\text{three pairings}}|f_i+f_j|^2=\sum_i |f_i|^2\) from the zero sum. In general the left side is multiplied by \(\sum|f_i|\). Thus \(H_2\ge0\). By (2a), \(H_F\ge H_2-2e\sum_{\text{three pairings}}|f_i+f_j|\ge H_2-2\epsilon\) since \(H_2\ge0\). Every complementary product is at most \(2\epsilon\); choose one edge of each of the three perfect matchings with deficit at most \(\sqrt{2\epsilon}\le2^{-4095}\). For nonzero \(f_i=aU,f_j=bV\),
\[
d_{ij}=\frac{ab|U-V|^2}{a+b+|f_i+f_j|}\ge (T/4)|U-V|^2.
\]
Thus the directions on each chosen edge are within \(\tau\), as \(4\cdot 2^{-4095}/T\le\tau^2\). These three edges form either a triangle or a star: different matchings cannot have disjoint chosen edges, and three distinct pairwise-intersecting edges on four vertices have exactly those forms. A star is impossible, since every vector's dot product with the central unit direction is positive, contrary to zero sum. A triangle puts three vectors within \(\tau\) of one vertex direction.

### Case II: one very small vector, others not small

Suppose \(\ell_1<T\) and \(\ell_2\ge S\). Call the smallest vector \(z\). Among the unit directions of the other three choose a pair \(U,V\) with \(C=U\cdot V\ge-1/2\) (sum the three dot products using the squared length of their sum). Write the corresponding vectors \(x=aU,y=bV\); \(a,b\ge S\). Put \(q=|x+y|\), \(W=(x+y)/q\), \(Q=U+V-W\). Then \(q\ge(a+b)/2\ge S\) because \(C\ge-1/2\). All gradient integrations in
\[
H_F=F(z)+\int_0^1[J(x+y+tz)-J(x+tz)-J(y+tz)]\cdot z\,dt
\]
stay off zero. The change of a Euclidean unit direction after adding \(tz\) has norm at most \(2T/S\). By (2a), \(H_F\le0\) implies \(Q\cdot Z\ge1-\delta\) for \(Z=z/|z|\), \(\delta=48\epsilon+6T/S\le2^{-1532}\). Direct expansion gives
\[
1-|Q|^2=2(1+C)((a+b)/q-1)\ge(a+b-q)/(a+b)
\ge(S/4)|U-V|^2.
\]
For the last bound use \((a+b-q)(a+b+q)=ab|U-V|^2\), \(ab/(a+b)\ge S/2\), and \(a+b\le1\). In particular \(|Q|\le1\) and \(|U-V|^2\le8\delta/S\le(2^{-508})^2\). Since \(|W-U|\le2|V-U|\) by comparison to \((a+b)U\), \(|Q-U|\le3|U-V|\). Therefore
\[
|U-Z|^2\le2\delta+6|U-V|\le\tau^2.
\]
The three \(x,y,z\) are in the collar about \(U\).

### Case III: two small vectors

The remaining possibility is \(\ell_1<T,\ell_2<S\). Call the two small vectors \(y,z\) and interchange them so \(a=F(y)\ge b=F(z)>0\). Let \(u=y/a,v=z/b,d=v-u\); \(|u|,|v|\le1\), and each is at least \(1/(1+2e)>1/2\). Take either large vector as \(x\); \(q=|x|\ge1/6\), write \(E=x/q\). Put
\[
g=a+b-F(y+z),\quad C_F=F(x)+F(x+y+z)-F(x+y)-F(x+z),\quad
Q=\sum_i d_i^2(|u_i|+|v_i|)^{r_i}.
\]
Both-zero summands are zero. Here \(H_F=g+C_F\), and \(Q\ge |d|^2/2\). The unit modulars are 1. The scalar power on the segment from \(u_i\) to \(v_i\) has second derivative at least \((3/4)(|u_i|+|v_i|)^{r_i}\) away from zero, so its midpoint convexity gap is at least \(3d_i^2(|u_i|+|v_i|)^{r_i}/32\), by subtracting the quadratic of that constant second derivative and using absolute continuity. Summing yields \(1-\rho((u+v)/2)\ge3Q/32\), where \(\rho(h)=\sum |h_i|^{p_i}\). If \(F(h)\le1\), then \(\rho(h)\ge F(h)^2\); hence \(1-F(h)\ge(1-\rho(h))/2\). Concavity of \(1-F\) along the unit segment and \(b/(a+b)\le1/2\) give \(g\ge2b[1-F((u+v)/2)]\ge(3/32)bQ\).

The rectangle \(X=x+sau+tbv\), \(0\le s,t\le1\), stays in \(1/8\le |X|\le1\) since \(q\ge1/6\), \(|y|+|z|\le2S\), and the total four lengths is 1. By integrating first in one direction then the other,
\[
C_F=ab\int_0^1\int_0^1 u^T M(X)v\,ds\,dt.
\]
For a possibly singular diagonal product, if \(u_i\ne0\) integrate the affine power in \(s\); its absolute integral is finite by the earlier bound, uniformly in \(t\) for the fixed \(a,u_i\). If \(u_i=0\) the product is zero. This proves the Fubini/absolute-continuity justification, not just a pointwise Hessian identity off the coordinate hyperplanes.

A diagonal contribution is negative only when \(u_iv_i<0\), in which case \(|d_i|=|u_i|+|v_i|\). The total absolute negative contribution is bounded using \(\gamma_i\le16\) by
\[
64ab\sum_{u_iv_i<0}|u_iv_i|(a|u_i|)^{r_i}\le64b\sqrt a\,Q .
\]
Indeed \(|u_i|^{1+r_i}|v_i|\le|d_i|^{2+r_i}\), and \(a^{1+r_i}\le\sqrt a\) for \(a<1\). Since \(a\le2S\), \(\sqrt a\le2^{-255}\), the last bound is at most \((3/64)bQ\). Absorb it into half the gap \(g\). The positive diagonal terms are nonnegative; \(\|B\|\le16\), so \(H_F\le0\) forces \((3/64)bQ\le16ab\), hence \(Q\le512a\) and \(|d|^2\le2048S\le(2^{-250})^2\).

To control the direction, all positive products \(u_iv_i\) have power factor \(|X_i|^{r_i}\ge1\) almost everywhere because \(|X|\le1\). Formula (2b) gives \(\gamma_i(X)\ge q^{-1}-128\epsilon-96S\), using \(|X-x|\le2S\), \(q\ge1/6, |X|\ge1/8\). Formula (2b,c) gives \(\|B(X)+EE^T/q\|\le4096\epsilon+640S\). The sum of positive \(u_iv_i\) is at most 1 and at least \(u\cdot v\). Retaining these positive diagonal terms and the continuous matrix term, after the negative contributions were absorbed,
\[
H_F/(ab)\ge q^{-1}(u\cdot v-(u\cdot E)(v\cdot E))-8192(\epsilon+S).
\]
Write \(u_\perp=u-(u\cdot E)E\), \(v_\perp\) likewise. Nonpositive slack implies \(|u_\perp|^2\le8192(\epsilon+S)+|d|\le2^{-249}\). Thus \(|u_\perp|\le2^{-124}\). For some sign \(\sigma\), the unit direction of \(u\) is within \(4\cdot2^{-124}\) of \(\sigma E\): for unit \(U\), \(|U-\sigma E|^2=2(1-|U\cdot E|)\le2|U_\perp|^2\), and \(|u|\ge1/2\). The unit direction of \(v\) is within an additional \(4|d|\le4\cdot2^{-250}\). Both are therefore within \(\tau\). If \(\sigma=+1\), use \(x,y,z\); if \(\sigma=-1\), the remaining vector \(-x-y-z\) has unit direction within \(2(|y|+|z|)/q\le24S\le\tau\) of \(-E\), and use that vector together with \(y,z\). In either case the permutation-invariant slack belongs to the collar.

The three cases exhaust all quadruples, including arbitrary small ratios of the two small lengths, and Section 4 implies \(H_F\ge0\). In the assumed nonpositive case its strictness implies all three selected vectors have exactly the same positive direction, unless an actual zero vector was present. Conversely homogeneity immediately gives equality for these configurations. This proves the finite-dimensional theorem and Section 1 proves the functional-space assertion. In particular the counterexample is in the precise real Luxemburg norm setting and requires no unresolved hypothesis on the constant-exponent above-two range.

## Evidence and scope

The source is Seokbin Lee, *Constructions and reductions on the Hornich-Hlawka inequality and its generalizations*, arXiv:2610.23785v2 (22 November 2026), Section 2 and Conjecture 6.6, p.26. The original paper explicitly uses real scalars, measurable exponent in [1,2], and the Luxemburg norm. The counterexample above is nonconstant at every pair of distinct input points; its constancy is not an approximation or numerical question.

The Lean source proves six generic algebraic identities/ordered-field statements, the finite matching-edge dichotomy, and five exact rational-margin theorems. All twelve printed axiom reports passed on the supplied 4.36.0-rc2 release with only propext, Classical.choice, Quot.sound. It is not a machine proof of the analytic theorem; the explicit estimates, integrals, sampling, and equality classification are mathematical proofs requiring independent scrutiny. The finite equality classification is not automatically transferred by the approximate sampling argument to arbitrary measurable functions; only nonnegativity and the disproof are transferred here. A further improvement is to exploit exact finite support sampling for equality or substantially optimize the conservative dyadic constants. No additional original problem is counted.
