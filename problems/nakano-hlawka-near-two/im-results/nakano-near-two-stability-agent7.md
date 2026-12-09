# Hlawka stability for Nakano norms near the Euclidean exponent

**Status:** complete candidate proof, independent review and literature priority check requested. This is a counterexample to Seokbin Lee, *A note on the Hornich–Hlawka inequality and its applications*, arXiv:2610.23785, Conjecture 6.6 (consulted 2026-11-30). The proof below does not depend on the companion real constant-exponent near-two result.

## Theorem

There is an absolute \(\varepsilon>0\) such that, for every measurable \(p:(0,1)\to[2-\varepsilon,2]\), the real Nakano space with Luxemburg norm
\[
 F(f)=\inf\{\lambda>0:\int_0^1 |f(t)/\lambda|^{p(t)}\,dt\le1\}
\]
satisfies
\[
 H_F(x,y,z)=F(x)+F(y)+F(z)+F(x+y+z)-F(x+y)-F(y+z)-F(z+x)\ge0.
\]
In particular a genuinely nonconstant exponent (e.g. \(p(t)=2-\varepsilon t/2\), reducing \(\varepsilon\) if necessary) gives a counterexample to Conjecture 6.6, which asserts that a Hlawka Nakano space with \(1\le p(t)\le2\) must have essentially constant exponent. The result also supplies mixed-exponent direct examples; the interval is existential, not optimized.

### 1. Reduction to at most eight scalar coordinates

For \(p_i>1\), let \(F_{\mathbf p}\) denote the norm on \(\mathbb R^n\) whose unit ball is \(\sum_i|x_i|^{p_i}\le1\). For \(x\ne0\), its value is the unique positive \(\lambda\) solving \(\sum_i|x_i/\lambda|^{p_i}=1\).

It suffices to show that for every fixed \(n\), there exists \(\varepsilon_n>0\) such that \(F_{\mathbf p}\) is Hlawka for all \(p_i\in[2-\varepsilon_n,2]\); indeed \(n=8\) suffices for arbitrary Nakano spaces. To see the reduction, assume a strict violation in the function space. List the seven functions occurring in the slack, omitting zero functions, as \(h_1,\ldots,h_k\) with \(k\le7\), and their positive norms as \(N_l\). The Luxemburg modular of \(h_l/N_l\) is exactly 1: since the exponents are bounded above and below by positive constants, finiteness at one scale implies finiteness at all positive scales, continuity in the scale, and strict decrease from infinity to zero for a nonzero function. On a common full-measure set the functions are finite, their linear relations hold, and any omitted functions vanish. The integrable vector
\[
 V(t)=(|h_l(t)/N_l|^{p(t)})_{l=1}^k
\]
has integral \((1,\ldots,1)\), which belongs to the closed convex hull of its values on this set (by finite-dimensional separation). For any \(\delta>0\), approximate this vector within \(\delta\) in each component by a convex combination of at most \(k+1\le8\) values, using Carathéodory's theorem. For positive weights \(\lambda_j\) and sample points \(t_j\), send each of the original three functions \(f\) to the vector with entries \(\lambda_j^{1/p(t_j)} f(t_j)\). Its seven linear combinations have the corresponding sampled modulars at scale \(N_l\) within \(\delta\) of 1, and omitted combinations vanish exactly. When \(0<\delta<1\), the new norms lie in \([(1-\delta)N_l,(1+\delta)N_l]\), as follows by scaling the modular and using \(p(t_j)\ge1\). Thus a strict violation persists for small enough \(\delta\). Pad with zero coordinates if necessary. This proves the claimed reduction without assuming that simple functions on a common partition approximate the exponent uniformly.

### 2. Differential formulas and integrability

In the rest of the proof \(n\) is fixed; the exponent vector approaches \((2,\ldots,2)\) with \(3/2\le p_i\le2\). Write \(r_i=p_i-2\). For \(x\ne0\) put \(F=F_{\mathbf p}(x)\), \(y=x/F\),
\[
 w_i=p_i|y_i|^{p_i-2}y_i,\quad L=\sum_i p_i|y_i|^{p_i},\quad
 J=\nabla F_{\mathbf p}=w/L,\quad D_i=p_i(p_i-1)|y_i|^{r_i}.
\]
The implicit function theorem gives \(C^1\) regularity away from the origin. At points with nonzero coordinates the Hessian is
\[
 M[h,h]=\frac1{FL}\sum_i D_i(h_i-(J\cdot h)y_i)^2.
 \tag{1}
\]
Indeed differentiating \(\sum_i|y_i|^{p_i}=1\) twice along \(x+t h\) gives \(y'=(h-F'y)/F\), \(w\cdot y'=0\), and \(y''=-2(F'/F)y'-(F''/F)y\), which yields (1). In particular,
\[
 M(x)=\operatorname{diag}(\gamma_i(x)|x_i|^{r_i})+B(x),\qquad
 \gamma_i=\frac{p_i(p_i-1)}{L F^{1+r_i}},
\]
\[
 B=(FL)^{-1}\{- (Dy)J^T-J(Dy)^T+(y^TDy)JJ^T\}. \tag{2}
\]
The factors \(Dy\) and \(y^TDy\) extend continuously across zero coordinates. On each compact subset away from the origin, as the exponent vector approaches 2, the following convergences are uniform:
\[
 F\to |x|,\quad J\to x/|x|,\quad
 \gamma_i\to 1/|x|,\quad B\to-xx^T/|x|^3 .
 \tag{3}
\]
Here and below \(|\cdot|\) is Euclidean length. Uniform norm convergence follows directly by uniform convergence of the defining modulars on the Euclidean unit sphere, and the other assertions follow from the displayed formulas (the powers with positive exponents are continuous jointly with the exponent, including at zero).

There is no need to evaluate the singular diagonal term at a zero coordinate with \(r_i<0\). Along any affine segment away from the origin, the gradient is absolutely continuous: the scalar numerator factors \(|x_i|^{p_i-2}x_i\) are absolutely continuous on affine lines because \(p_i-1>0\), and the scale and denominator factors are positive and continuously differentiable there. Formula (2) gives the derivative along such a line almost everywhere, with an identically zero coordinate's diagonal product with the line direction defined as zero. The same convention applies to all line integrals below. Nonconstant affine coordinates have at most one zero, and their powers with exponents in \([-1/2,0]\) are locally integrable.

### 3. Weighted Jensen stability with singular scalar powers

We prove a local lemma that is useful also independently of the Nakano norm. Let \(G\) be a \(C^1\) function on a convex open set, with absolutely continuous gradient on line segments. Let the reference function \(G_0\) have a constant positive quadratic block and separable scalar powers with Hessian entries
\[
 k_j(q)=c_j|q|^{r_j},\qquad c_j>0,\quad -r_*\le r_j\le0,
\]
in orthogonal coordinates (diagonalize the quadratic block, writing its entries as \(r_j=0\)). Suppose the reference diagonal Hessian is bounded below by \(m_0 I\), \(m_0>0\), where defined. Suppose its Hessian error has the form
\[
 D^2G-D^2G_0=\operatorname{diag}(e_j(q)k_j(q_j))+B_0(q),\qquad
 |e_j|\le\eta,\quad\|B_0\|\le\eta . \tag{4}
\]
Only the corresponding derivative formulas along lines almost everywhere are required, with the convention just described. Then for a sufficiently small absolute \(r_*>0\) and sufficiently small \(\eta>0\) depending on \(m_0\), the weighted Jensen slack is nonnegative for all \(x_1,x_2,x_3\) in the set and all positive weights \(a_i\):
\[
 \Delta_G=\sum_i a_iG(x_i)+W G(\bar x)-\sum_{i<j}(a_i+a_j)G(\bar x_{ij})\ge0,\quad
 W=\sum_i a_i,\quad \bar x=\sum_i a_ix_i/W,\quad
 \bar x_{ij}=(a_ix_i+a_jx_j)/(a_i+a_j).
 \tag{5}
\]

**Proof.** Denote the points by \(x,y,z\) and reorder the weights \(a\ge b\ge c>0\). Vary the last weight \(\ell\) from 0 to \(c\), where the slack at \(\ell=0\) is zero. Set
\[
 v=\frac a{a+\ell}(x-z),\quad w=\frac b{b+\ell}(y-z),\quad
 v'=\alpha v+\beta w,\quad s=\frac b{a+b+\ell},\quad
 \alpha=1-s,\quad\beta=\frac{b+\ell}{a+b+\ell}.
\]
Differentiating each weighted mean term shows that \(\Delta_G=\int_0^c[g_G(v)+g_G(w)-g_G(v')]\,d\ell\), where
\[
 g_G(h)=G(z)-G(z+h)+\nabla G(z+h)\cdot h .
\]
We have \(0<s\le1/2,\ \beta\le2s\) and
\[
 \alpha^2+\beta^2
 =1-\frac{2ab-\ell^2}{(a+b+\ell)^2}\le1-s/3. \tag{6}
\]
The last inequality uses \(\ell^2\le b^2\le ab\) and \(a+b+\ell\le3a\).

For the reference, \(g_0(h)=\sum_j g_j(h_j)\), with
\[
 g_j(h)=h^2\int_0^1 \theta k_j(z_j+\theta h)\,d\theta,\qquad
 g'_j(h)=h k_j(z_j+h) \text{ a.e.}
\]
In general the derivative of \(g_G(h)\) along a segment is the contraction of \(D^2G(z+h)h\) with its direction. These identities follow from the fundamental theorem of calculus and the absolute continuity assumptions. For \(r_j\in[-1/2,0]\) there are universal two-sided constants
\[
 g_j(h)\asymp c_j h^2(|z_j|+|h|)^{r_j},\quad h\ne0,\qquad g_j(0)=0 .\tag{7}
\]
The lower bound uses \(|z_j+\theta h|\le |z_j|+|h|\) and \(r_j\le0\). For the upper bound, if \(|z_j|\ge2|h|\), the argument is at least \((|z_j|+|h|)/3\); otherwise \(|z_j|+|h|\le3|h|\) and \(\int_0^1|\theta-\theta_0|^r\,d\theta\le4\) for any real \(\theta_0\) and \(-1/2\le r\le0\).

Choose a fixed small \(s_0>0\), specified below. For \(s\ge s_0\), there exists \(\kappa>0\) such that uniformly in the scalar parameters and for all \(r_j\) sufficiently close to zero,
\[
 g_j(v_j)+g_j(w_j)-g_j(v'_j)\ge\kappa(g_j(v_j)+g_j(w_j)). \tag{8}
\]
Here is a compactness proof including possible zero coordinates. Divide by \(c_j\) and, by homogeneity in \((z_j,v_j,w_j)\), normalize their absolute values to sum to 1, omitting the all-zero case. Along a hypothetical failing sequence \(r_j\to0\), take a converging subsequence of the scalar parameters and \(\alpha,\beta,s\). For any of the three displacements \(h\) tending to a nonzero limit, the scalar integral defining \(g_j(h)/h^2\) tends to \(1/2\). Indeed, outside \(|z_j+\theta h|<d\) the powers tend uniformly to 1, while on this interval their integrals are at most \(C\sqrt d/|h|\), uniformly for the exponents under consideration. If \(h\to0\), (7) gives \(g_j(h)=O(|h|^{2+r_j})\to0\). If at least one of \(v_j,w_j\) has nonzero limit, (6) and Cauchy–Schwarz give a limiting relative slack at least \(s_0/3\). If both tend to zero, \(|z_j|\to1\), all the defining scalar integrals tend uniformly to \(1/2\); dividing by \(v_j^2+w_j^2>0\) gives the same relative slack bound. Thus (8) holds, for example with \(\kappa=s_0/12\) after taking \(r_*\) small enough. Sum over coordinates. For the error \(E=G-G_0\), its line-integral formula and (4) give \(|g_E(h)|\le \eta(1+m_0^{-1})g_0(h)\). Since \(g_0(v')\le g_0(v)+g_0(w)\), these errors are absorbed into (8) when \(\eta\) is small enough.

For \(0<s<s_0\), write \(d=v'-v=-sv+\beta w\), \(u(\theta)=v+\theta d\), and divide coordinates into \(I=\{j:|w_j|\le |v_j|/4\}\) and its complement \(K\). For \(j\in I\) with \(v_j\ne0\), \(d_j\) has sign opposite to \(v_j\), and \(s|v_j|/2\le|d_j|\le3s|v_j|/2\). If \(s_0\le1/4\), \(u_j\) has that of \(v_j\) and \(|v_j|/2\le |u_j|\le |v_j|\). Hence, writing
\[
 A_j=\int_0^1 k_j(z_j+u_j)u_j^2\,d\theta,\qquad A=\sum_{j\in I}A_j,
\]
the reference difference \(g_j(v_j)-g_j(v'_j)\ge s A_j/2\), and the absolute integral of \(k_j(z_j+u_j)u_jd_j\) is at most \(3s A_j\). Define \(A_j=0\) when \(v_j=w_j=0\). All other such integrals are finite since \(d_j\ne0\).

For \(j\in K\), \(|u_j|\le6|w_j|\) and \(|d_j|\le6s|w_j|\). If \(|z_j|\ge12|w_j|\), the absolute integral of \(k_j(z_j+u_j)u_jd_j\) is at most \(Cs\,g_j(w_j)\) by (7). Otherwise, for \(d_j\ne0\), the affine-line integral bound gives
\[
 \int_0^1 |k_j(z_j+u_j)u_jd_j|\,d\theta
 \le C c_j |w_j| |d_j|^{1+r_j}
 \le C\sqrt{s}\,g_j(w_j).
\]
The last step uses \(r_j\ge-1/2,\ |z_j|\le12|w_j|\) and (7); if \(d_j=0\), the derivative integral is zero. All constants here are absolute. Choose \(s_0\le1/4\) so small that \(C\sqrt{s_0}\le1/2\). Then the reference slack is at least \(s A/2+g_0(w)/2\). By (4), the diagonal error in the difference \(g_E(v')-g_E(v)\) is at most \(3\eta sA+C\eta\sqrt{s}\,g_0(w)\). The bounded matrix error in this difference is at most \(\eta\int|u||d|\). The good coordinates have \(\int|u_I|^2\le A/m_0\), \(|d_I|\le3s|u_I|\); the bad coordinates have \(|u_K|\le6|w_K|,\ |d_K|\le6s|w_K|\), and \(|w|^2\le2g_0(w)/m_0\). Cauchy–Schwarz bounds the matrix error by \(C'\eta s(A+g_0(w))/m_0\). Finally \(|g_E(w)|\le\eta(1+m_0^{-1})g_0(w)\). Taking \(\eta\) sufficiently small absorbs all these terms into the reference slack. This proves the pointwise integrand inequality for all weights, and integration proves (5). \(\square\)

### 4. Local Hlawka inequality around every common positive ray

Fix a nonzero vector \(x_0\), and consider three vectors whose directions lie near the positive ray of \(x_0\). By a coordinate permutation and a sign change (isometries with the exponents permuted as appropriate), represent them as positive multiples of \((1,t)\), with \(t\) near the fixed chart center \(t_0\) of \(x_0\). Set \(G(t)=F_{\mathbf p}(1,t)\) and \(q=|(1,t_0)|\). Partition the chart coordinates into \(I=\{j:(t_0)_j\ne0\}\) and \(S=\{j:(t_0)_j=0\}\). Use as reference the constant Euclidean Hessian block \(A=D^2[F_{\mathbf 2}(1,t)]_{t=t_0,II}\), which is positive definite with smallest eigenvalue at least \(q^{-3}\), and on \(S\) the scalar entries \(q^{-1}|t_j|^{r_j}\). Diagonalize \(A\) orthogonally within \(I\). Take a convex neighborhood of \(t_0\) where coordinates in \(I\) stay away from zero and those in \(S\) have absolute value less than 1. The reference Hessian is bounded below by \(m_0I\) for a fixed \(m_0>0\). Formula (2) has precisely the error form (4): in \(S\) the relative diagonal coefficient is \(q\gamma_j(1,t)-1\); the remaining matrix error consists of the large-coordinate diagonal difference and the continuous \(B\) term minus the corresponding Euclidean block at the center. All can be made arbitrarily small uniformly by shrinking the neighborhood and taking the exponents sufficiently close to 2, by (3). The cross and small-coordinate Euclidean \(B\) entries vanish at \(t_0\). The line regularity assumptions of Section 3 follow from Section 2. Positive homogeneity makes the Hlawka slack in this chart exactly (5) with the positive first coordinates as weights. Consequently there is a fixed neighborhood of each common positive ray on which the Hlawka inequality holds for all three positive lengths, whenever the exponents are sufficiently close to 2.

### 5. Compactness and the Euclidean equality set

Suppose, for fixed \(n\), the claimed uniform interval does not exist. Take exponent vectors tending to 2 from below and corresponding strict violations. For \(f_1=x,f_2=y,f_3=z,f_4=-x-y-z\), the slack is
\[
 H_F=\sum_{i=1}^4F(f_i)-\tfrac12\sum_{i<j}F(f_i+f_j),
\]
invariant under all four-index permutations. Normalize \(\sum|f_i|=1\) and pass to a subsequence so that the vectors converge. For the Euclidean norm there is the identity
\[
 W H_2=d_{12}d_{34}+d_{13}d_{24}+d_{14}d_{23},\qquad
 W=\sum_i |f_i|,\quad d_{ij}=|f_i|+|f_j|-|f_i+f_j|.
 \tag{9}
\]
Indeed, for each complementary pair partition write \(a_i=|f_i|\), \(b=|f_i+f_j|=|f_k+f_l|\); expand \((a_i+a_j-b)(a_k+a_l-b)\). The sum of the length products is \(W^2-\sum a_i^2\); the sum of the squared pair norms over the three partitions is \(\sum a_i^2\) because \(\sum f_i=0\). The cross terms sum to \(-W\sum b\), giving (9). Uniform norm convergence forces equality at the limit. If any actual \(f_i=0\), permutation to \(z=0\) would give slack zero, so all actual vectors are nonzero.

If all four limiting vectors are nonzero, equality in (9) supplies one zero-deficit edge in each of the three complementary partitions. The three edges intersect pairwise, since disjoint edges belong to the same partition. They form a triangle or a star. A star would put all four limiting vectors on a common positive ray, contradicting their zero sum. A triangle puts three on a common positive ray, contradicting the strict violations by Section 4 after a permutation.

If precisely one limiting vector is zero, label it \(z\). Among the other three choose \(x,y\) with noncollinear limits if possible; if they are collinear, choose two with the same positive direction (their sum is zero together with the third). In either case \(x_0+y_0\ne0\). The slack is
\[
 F(z)+\int_0^1[J(x+y+t z)-J(x+t z)-J(y+t z)]\cdot z\,dt.
\]
Let \(u=x_0/|x_0|,\ v=y_0/|y_0|,\ w=(x_0+y_0)/|x_0+y_0|\) and \(Q=u+v-w\). Expansion gives
\[
 |Q|^2=1-2(1+u\cdot v)((|x_0|+|y_0|)/|x_0+y_0|-1).
\]
Thus \(|Q|<1\) for noncollinear limits, and (3), after division by \(|z|\), contradicts the strict violation. For the same positive direction \(Q=u=v\), negativity forces \(z/|z|\to u\). Section 4 applies, again a contradiction.

### 6. Two small vectors: singular terms controlled by the modular gap

The remaining possibility has exactly two nonzero limiting vectors (opposite by the zero-sum relation). After permutation let \(x\to x_0\ne0,\ y,z\to0\). Write \(a=F(y)\ge b=F(z)>0\) (interchange if necessary), \(u=y/a,\ v=z/b,\ d=v-u\). All coordinates of \(u,v\) have absolute value at most 1; their Euclidean lengths tend to 1 uniformly. Set
\[
 g=a+b-F(y+z),\quad C=F(x)+F(x+y+z)-F(x+y)-F(x+z),\quad
 Q=\sum_i d_i^2(|u_i|+|v_i|)^{r_i},
\]
with zero terms defined as zero. Then \(H=g+C\), and \(g\ge c b Q\) for an absolute \(c>0\). Indeed each scalar modular midpoint gap is at least a constant times \(d_i^2(|u_i|+|v_i|)^{r_i}\): on the segment the scalar second derivative is at least \(p_i(p_i-1)(|u_i|+|v_i|)^{r_i}\), and integrating the resulting strong convexity inequality proves the claim, also across zero by absolute continuity. Summing and using unit modulars gives \(1-\rho((u+v)/2)\ge c_0 Q\). For \(\rho(h)=\sum |h_i|^{p_i}\) and \(F(h)\le1\), we have \(\rho(h)\ge F(h)^2\) (since \(p_i\le2\)); hence \(1-F(h)\ge(1-\rho(h))/2\). By concavity of the norm deficit along the segment, since \(b/(a+b)\le1/2\),
\[
 g\ge2b(1-F((u+v)/2))\ge c_0 b Q.
\]
Also \(Q\ge2^{-1/2}|d|^2\).

Twice integrating along the affine rectangle gives
\[
 C=ab\int_0^1\int_0^1 u^T M(X)v\,ds\,dt,\quad
 X=x+s a u+t b v.
 \tag{10}
\]
This follows first by integration in the \(v\) direction and then using absolute continuity of the gradient in the \(u\) direction. The rectangle stays in a compact set away from the origin. Each possibly singular product is integrable: when \(u_i\ne0\) use the affine-line integral bound in \(s\); when \(u_i=0\) the diagonal product is zero. Thus (2) applies with the convention above. The diagonal part in (2) can be negative only when \(u_i v_i<0\), in which case its total absolute contribution to (10) is bounded by
\[
 C_1 ab\sum_{u_i v_i<0}|u_i v_i|(a|u_i|)^{r_i}
 \le C_1 b\sqrt a\,Q .
 \tag{11}
\]
In fact \(\gamma_i\) is uniformly bounded, the line integral in \(s\) is at most \(4(a|u_i|)^{r_i}\), and on opposite-sign coordinates \(|d_i|=|u_i|+|v_i|\), so \(|u_i|^{1+r_i}|v_i|\le |d_i|^{2+r_i}\), while \(a^{1+r_i}\le\sqrt a\) for \(a<1\). This estimate is the reason singular Hessians do not cause a loss of control in the two-small-vector case.

For sufficiently small \(a\), absorb (11) into half of \(g\). The remaining diagonal terms are nonnegative and \(B\) is uniformly bounded. Thus negativity of \(H\) implies \(Q\le C_2 a\). It follows that \(u-v\to0\); pass to a subsequence with \(u,v\to u_0\), \(|u_0|=1\). If \(u_0\) is not parallel to \(x_0\), on each coordinate with \((u_0)_i\ne0\) the product \(u_i v_i\) is eventually positive. For a fixed \(K\ge1\) with \(|X_i|\le K\), its diagonal integrand is at least \(\gamma_i(X)K^{r_i}u_i v_i\) almost everywhere. By (3), their sum has limiting lower bound \(1/|x_0|\). Other positive diagonal terms are nonnegative and all negative ones were absorbed by \(g\). By (3) the \(B\) integral tends to \(-(x_0\cdot u_0)^2/|x_0|^3\). Hence
\[
 \liminf \frac H{ab}\ \ge\ \frac1{|x_0|}-\frac{(x_0\cdot u_0)^2}{|x_0|^3}>0,
\]
a contradiction. Therefore \(u_0\) is parallel to \(x_0\). If it has the same direction, use Section 4 for \(x,y,z\); if opposite, use the three vectors \(-x-y-z,y,z\), which converge in direction to a common positive ray and have the same slack by permutation invariance. Either contradicts the violations.

All cases of the normalized equality set are covered: three or four zero limiting vectors are impossible because the Euclidean lengths sum to 1 and the vectors sum to zero. This proves the finite-dimensional uniform interval. Section 1 with \(n=8\) proves the stated theorem and counterexample to Conjecture 6.6. \(\square\)

## Scope and next steps

The proof is for real scalar Nakano spaces with a uniform exponent band below 2. The absolute interval is existential and could be quantified. It does not assert that all variable exponents below 2 are Hlawka or that the mixed-exponent band can be extended arbitrarily. The companion real constant-exponent result above 2 uses a different Hessian error argument; in the present proof the diagonal/smooth decomposition is essential for integrable singularities. The dimension reduction uses seven norms, not a presumed fixed-exponent three-block reduction.

Review priorities: the weighted small-weight singular-coordinate estimate in Section 3, the almost-everywhere Hessian convention and rectangle integral in Section 6, and the finite-dimensional sampling reduction. Independently check the statement and priority of Conjecture 6.6 at arXiv:2610.23785. No other agent's verification is claimed in this submission.
