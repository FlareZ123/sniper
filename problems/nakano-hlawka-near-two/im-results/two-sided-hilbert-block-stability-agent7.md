# Two-sided near-Euclidean Hlawka stability for Hilbert-valued variable exponents

**Status:** stronger complete candidate theorem, independent review pending. Extends the scalar one-sided candidate [here](nakano-near-two-stability-agent7.md) and the constant-exponent Hilbert-block candidate in the [companion problem](../../hornich-hlawka-near-two/im-results/explicit-hilbert-block-interval-agent7.md). This is not a separate original-problem count. The new ingredient is a positive-semidefinite clipping of the singular Hessian terms, preserving a quantitative transverse-energy lower bound even when some exponents lie above 2 and some below 2.

## Theorem

There is an absolute \(\varepsilon>0\) such that, for every measurable \(p:\Omega\to[2-\varepsilon,2+\varepsilon]\) on a measure space, the Luxemburg norm
\[
 F(f)=\inf\{\lambda>0:\int_\Omega (|f(t)|/\lambda)^{p(t)}\,d\mu(t)\le1\}
\]
on the space of strongly measurable functions with values in any real or complex Hilbert space, and finite modular at some positive scale, satisfies the Hornich–Hlawka inequality
\[
 H_F(x,y,z)=F(x)+F(y)+F(z)+F(x+y+z)-F(x+y)-F(y+z)-F(z+x)\ge0.
\]
The same conclusion holds for arbitrary finite or infinite Hilbert-block sums with modular \(\sum_j |x_j|^{p_j}\) and all exponents in this band, allowing different Hilbert spaces as blocks. Complex spaces are viewed as real Hilbert spaces. The interval is existential; the prior explicit one-sided constant-exponent interval is not superseded quantitatively. In particular this theorem supplies further counterexamples to Lee's Conjecture 6.6 and Marinescu–Niculescu Problem 1.

### 1. Reduction to at most seven blocks, each of dimension at most three

For a fixed triple alleged to violate the inequality, let \(h_l\), \(1\le l\le k\le7\), be the nonzero functions among its seven linear combinations occurring in the slack, with positive Luxemburg norms \(N_l\). Bounded exponents in a compact subinterval of \((1,\infty)\) imply that finite modular at one scale gives finite modular at every positive scale; the modular as a function of scale is continuous and strictly decreasing from infinity to zero for a nonzero function. Thus \(\int V_l=1\), where \(V_l(t)=(|h_l(t)|/N_l)^{p(t)}\).

Define \(q(t)=k^{-1}\sum_l V_l(t)\) and the probability measure \(d\nu=q\,d\mu\). On a common full-measure set relative to \(\nu\), \(q>0\), the functions are finite, all their linear relations hold, and any omitted combinations vanish. The vector \(V/q\) is bounded componentwise by \(k\) and its \(\nu\)-integral is \((1,\ldots,1)\). Consequently that vector lies in the closed convex hull of the point values of \(V/q\) on this set, by separation. Approximate it arbitrarily closely by a finite convex combination, and divide each weight by the positive \(q\) at its sample point. This gives a finite nonnegative conic combination of \(V\)-vectors approximating \((1,\ldots,1)\). It may be reduced to at most \(k\) nonzero weights without changing its vector: whenever more than \(k\) weights are positive, use a linear dependence among their vectors, choose its sign with a positive coefficient, and subtract a multiple of the dependence up to the first zero weight. Repeat.

For the resulting sample points \(t_j\) and positive weights \(a_j\), send each original function \(f\) to the block vector with entries \(a_j^{1/p(t_j)} f(t_j)\). Equip these blocks with the modular \(\sum_j |x_j|^{p(t_j)}\). The seven modulars at their original norm scales converge to 1 (and the zero combinations remain zero), so the new norms converge to the old ones: for \(0<\delta<1\), modular between \(1-\delta\) and \(1+\delta\) at \(N_l\) implies norm between \((1-\delta)N_l\) and \((1+\delta)N_l\) using exponents at least 1. A strict violation therefore persists. Each block can be restricted to the real linear span of the three sampled vectors, dimension at most three; embed each into \(\mathbb R^3\) and pad with zero blocks to seven. The argument applies to counting measure and different Hilbert spaces per block as well. Thus it suffices to prove a uniform neighborhood of exponent 2 for the fixed finite-dimensional Hilbert-block model with seven blocks of dimension three. The dimension bounds only serve to obtain compactness; no bound on the measure space or the original Hilbert dimension is needed.

### 2. Differential formulas for the finite block model

Let \(\rho(x)=\sum_{j=1}^m|x_j|^{p_j}\), with \(p_j\in[3/2,5/2]\) and \(r_j=p_j-2\). The gauge \(F\) of the convex symmetric unit modular ball is a norm. For \(x\ne0\) let \(y=x/F\) and define
\[
 w_j=p_j |y_j|^{r_j}y_j,\quad L=\sum_j p_j|y_j|^{p_j},\quad
 J=\nabla F=w/L.
\]
Let \(P_v\) denote orthogonal projection onto the line of nonzero block vector \(v\), and put \(P_0=0\). The block Hessian of the modular at \(y\) has entries
\[
 D_j=p_j|y_j|^{r_j}(I+r_j P_{y_j}).
\]
The norm is \(C^1\) off zero by the implicit function theorem. Where the required Hessian exists its bilinear form is
\[
 M(x)[h,k]=\frac1{F L}\sum_j
 \big\langle D_j(h_j-(J\cdot h)y_j),\,k_j-(J\cdot k)y_j\big\rangle .
 \tag{1}
\]
Differentiating \(\rho(x/F)=1\) twice along an affine line gives the quadratic formula as in the one-sided manuscript; polarization gives (1). Equivalently,
\[
 M(x)=\bigoplus_j \gamma_j(x)|x_j|^{r_j}(I+r_jP_{x_j})+B(x),\qquad
 \gamma_j(x)=\frac{p_j}{L F^{1+r_j}},
\]
\[
 B=(FL)^{-1}\{- (Dy)J^T-J(Dy)^T+(y^TDy)JJ^T\}. \tag{2}
\]
Here \(D_jy_j=p_j(p_j-1)|y_j|^{r_j}y_j\), so \(Dy,y^TDy\) extend continuously to zero blocks, as do \(J\) and \(B\). On every compact set off zero, as all \(p_j\to2\) in the fixed-dimensional model, uniformly
\[
 F\to |x|,\quad J\to x/|x|,\quad
 \gamma_j\to 1/|x|,\quad B\to-xx^T/|x|^3 . \tag{3}
\]
The first assertion follows from uniform modular convergence on the Euclidean unit sphere; the others from the formulas and continuity of positive powers even at zero.

All formulas below involving \(M\) are used only along line derivatives almost everywhere. The gradient is absolutely continuous along affine segments off the origin: for a nonconstant affine block \(x_j(s)\), the derivative of \(|x_j(s)|^{r_j}x_j(s)\) is bounded in norm by \(C|x_j(s)|^{r_j}|x'_j(s)|\) where defined; if \(r_j<0\), projection along the line gives an integrable bound at its possible zero. Constant blocks are immediate. The remaining scale and denominator factors are positive and continuously differentiable. At a singular zero block identically zero on a line, its diagonal contraction with the line direction is zero, since that direction has block component zero. The same holds for the residual in (1). These conventions agree with the actual line derivative. We never require the Hessian to exist as a finite matrix at a singular zero block.

For repeated use, if \(z+sd\) is a nonconstant affine block line and \(-1/2\le r\le0\), then
\[
 \int_0^1 |z+sd|^r\,ds\le 4 |d|^r. \tag{4}
\]
Project onto \(d/|d|\) to reduce to the integral of \(|s-s_0|^r\), bounded by 4 for all real \(s_0\). The estimate does not depend on the block dimension.

### 3. Weighted Jensen stability with clipped relative matrix error

The following local lemma handles both signs of the small exponents, and radial as well as scalar blocks. On a convex bounded open chart domain let \(G\) be \(C^1\) with absolutely continuous gradient on segments. The reference \(G_0\) has a constant positive quadratic block (diagonalize it into scalar blocks) and radial power blocks with Hessians
\[
 K_j(q_j)=k_j(q_j)(I+r_jP_{q_j}),\qquad k_j(q_j)=c_j|q_j|^{r_j},\qquad c_j>0.
\]
Use \(r_j=0\) for the quadratic entries and assume \(|r_j|\le r_*\). For the nonquadratic blocks with negative exponent, define the clipped scalar weight \(\widetilde k_j(q_j)=c_j\min(|q_j|^{r_j},1)\), taking the value \(c_j\) at zero. For all other blocks take \(\widetilde k_j=k_j\). Write \(\widetilde K=\bigoplus_j\widetilde k_j I\). Assume along line derivatives that
\[
 D^2G-D^2G_0=\bigoplus_j E_j(q)+B_0(q),\qquad
 \|E_j(q)\|\le\eta\, k_j(q_j),\qquad
 |B_0(q)[a,b]|\le\eta \sqrt{\widetilde K(q)[a,a]\,\widetilde K(q)[b,b]} .
 \tag{5}
\]
In this lemma \(E_j\) must act within the indicated block, and at a singular zero constant block its contraction with the line direction is zero. At a zero positive-exponent block the relative inequality means the error vanishes there. These conditions suffice without a finite Hessian at all points. The \(\eta\) may depend on the bounded chart coordinate range but not on the positive weights below.

**Lemma.** For sufficiently small absolute \(r_*>0\) and sufficiently small \(\eta>0\), the weighted Jensen slack is nonnegative:
\[
 \Delta_G=\sum_i a_iG(x_i)+W G(\bar x)-\sum_{i<j}(a_i+a_j)G(\bar x_{ij})\ge0
 \tag{6}
\]
for three chart points and arbitrary \(a_i>0\), with \(W=\sum a_i\), \(\bar x=\sum a_ix_i/W\) and \(\bar x_{ij}=(a_ix_i+a_jx_j)/(a_i+a_j)\).

**Proof.** Reorder the weights as \(a\ge b\ge c>0\) for points \(x,y,z\). Vary the last weight \(\ell\in[0,c]\), define
\[
 v=\frac a{a+\ell}(x-z),\quad w=\frac b{b+\ell}(y-z),\quad
 s=\frac b{a+b+\ell},\quad\alpha=1-s,\quad\beta=\frac{b+\ell}{a+b+\ell},\quad v'=\alpha v+\beta w.
\]
All of \(z+v,z+w,z+v'\) are in the chart. The derivative of the slack with respect to \(\ell\) equals \(g_G(v)+g_G(w)-g_G(v')\), where \(g_G(h)=G(z)-G(z+h)+\nabla G(z+h)\cdot h\); the slack at \(\ell=0\) is zero. Also \(0<s\le1/2,\ \beta\le2s\), and
\[
 \alpha^2+\beta^2=1-\frac{2ab-\ell^2}{(a+b+\ell)^2}\le1-s/3. \tag{7}
\]
The last bound uses \(\ell^2\le b^2\le ab\) and \(a+b+\ell\le3a\).

For the reference, \(g_0(h)=\sum_j g_j(h_j)\), where
\[
 g_j(h)=\int_0^1 \theta K_j(z_j+\theta h)[h,h]\,d\theta.
\]
Uniformly for \(|r_j|\le1/2\) and nonzero block displacement \(h\),
\[
 g_j(h)\asymp c_j |h|^2(|z_j|+|h|)^{r_j},\qquad g_j(0)=0. \tag{8}
\]
For \(r_j\le0\) this follows from (4) and the triangle inequality, splitting \(|z_j|\ge2|h|\) from its complement as in the scalar proof. For \(r_j\ge0\), the upper bound follows from the triangle inequality. If \(|z_j|\ge2|h|\), the lower bound is immediate from the reverse inequality. Otherwise projection along \(h\) shows the set of \(\theta\in[1/4,1]\) with \(|z_j+\theta h|\ge |h|/8\) has length at least \(1/2\); integrate there. In all cases \(I+r_jP\) lies between \(\tfrac12 I\) and \(\tfrac32 I\).

For \(s\ge s_0>0\) fixed, there is a uniform \(\kappa>0\) such that for all \(|r_j|\) sufficiently small,
\[
 g_j(v_j)+g_j(w_j)-g_j(v'_j)\ge\kappa(g_j(v_j)+g_j(w_j)). \tag{9}
\]
Normalize \(|z_j|+|v_j|+|w_j|=1\) by homogeneity, after dividing by \(c_j\), and restrict the three vectors to a real three-dimensional span. Along any hypothetical failing sequence \(r_j\to0\), take a converging subsequence of these vectors and \(\alpha,\beta,s\). If a displacement has nonzero limit, its integral approaches \(|h|^2/2\): on the small set \(|z_j+\theta h|<d\), (4)'s projection argument bounds the singular integral by \(C\sqrt d/|h|\), while outside the small set the powers tend uniformly to 1, and \(r_jP\to0\) in norm. If a displacement tends to zero, (8) gives convergence of its \(g_j\) to zero. If both \(v_j,w_j\to0\), then \(|z_j|\to1\), and the quadratic convergence is uniform relative to \(|v_j|^2+|w_j|^2\). In all cases (7) gives a limiting relative slack at least \(s_0/3\), contradicting failure of (9) with \(\kappa=s_0/12\). Zero displacement pairs are trivial. Thus summing (9) proves a relative slack for the reference. The error \(g_{G-G_0}(h)\) has absolute value at most \(C\eta g_0(h)\) by the Taylor integral formula, (5), and \(\widetilde k_j\le k_j\), \(K_j\ge k_j I/2\). The errors are absorbed for small enough \(\eta\).

For \(s<s_0\), put \(d=v'-v=-s v+\beta w\), \(u(\theta)=v+\theta d\). All intermediate points \(z+u(\theta)\) lie in the convex chart. Classify blocks as good, \(|w_j|\le |v_j|/4\), and bad otherwise. On a good block, \(|d_j|\le(3/2)s|v_j|\) and
\[
 v_j\cdot d_j\le-s|v_j|^2/2,\qquad
 u_j\cdot d_j\le(-s/2+9s^2/4)|v_j|^2.
\]
For \(s_0\le1/12\) and \(r_*\le1/50\) this implies
\[
 -K_j(z_j+u_j)[u_j,d_j]\ge c s k_j(z_j+u_j)|u_j|^2,\qquad
 |K_j(z_j+u_j)[u_j,d_j]|\le C s k_j(z_j+u_j)|u_j|^2 ,
\]
using \(|v_j|/2\le|u_j|\le2|v_j|\) and bounding the radial-projection term by \(|r_j||u_j||d_j|\). All constants can be absolute. Set \(A=\sum_{\mathrm{good}}\int_0^1 k_j(z_j+u_j)|u_j|^2d\theta\), with zero contribution for \(v_j=w_j=0\). This is finite: when a good block is nonzero its \(d_j\ne0\), so (4) handles singularities.

On a bad block \(|u_j|\le6|w_j|\), \(|d_j|\le6s|w_j|\). We claim
\[
 \int_0^1 k_j(z_j+u_j)|u_j||d_j|\,d\theta\le C\sqrt{s}\,g_j(w_j). \tag{10}
\]
For \(r_j\ge0\), use \(k_j(z_j+u_j)\le Cc_j(|z_j|+|w_j|)^{r_j}\) and (8) to obtain the stronger \(Cs\) bound. For negative \(r_j\) and \(|z_j|\ge12|w_j|\) the same follows by reverse triangle inequality. Otherwise (4) gives an upper bound \(C c_j|w_j||d_j|^{1+r_j}\le C\sqrt{s}\,g_j(w_j)\) if \(d_j\ne0\), and the derivative is zero if \(d_j=0\). This proves (10).

The derivative of \(g_G(h)\) along a segment is the contraction \(D^2G(z+h)[h,h']\) almost everywhere by the line regularity assumptions. Integrating the good negative derivative and (10), and taking \(s_0\) sufficiently small, proves reference slack at least
\[
 c s A+\tfrac12 g_0(w).
\]
By (5) the block errors in the segment difference \(g_{G-G_0}(v')-g_{G-G_0}(v)\) are bounded by \(C\eta s A+C\eta\sqrt{s}\,g_0(w)\). To control the coupled matrix error, on good blocks \(\widetilde k_j\le k_j\), \(|d_j|\le3s|u_j|\). On bad blocks both
\[
 \int_0^1 \widetilde k_j(z_j+u_j)|u_j|^2\,d\theta\le C_R g_j(w_j),\quad
 \int_0^1 \widetilde k_j(z_j+u_j)|d_j|^2\,d\theta\le C_R s^2 g_j(w_j)
\]
follow from (8). Indeed for nonnegative exponent use the above upper bound on \(k_j\), and for negative exponent use \(\widetilde k_j\le c_j\) and boundedness of \(|z_j|+|w_j|\le R\) on the chart, with \(R\ge1\). The constant \(C_R\) is uniform for all \(|r_j|\le1/2\). Cauchy–Schwarz in the path parameter and (5) bound the coupled error by \(C_R\eta s(A+g_0(w))\). Finally \(|g_{G-G_0}(w)|\le C\eta g_0(w)\) as before. Taking \(\eta\) sufficiently small absorbs these errors. The integrand inequality holds also for \(s<s_0\); integrate over \(\ell\) to prove (6). \(\square\)

### 4. Local charts around common positive rays

In the fixed finite model, fix a nonzero direction \(x_0\). Rotate the first nonzero block so that one scalar coordinate is positive along this direction, and represent nearby rays by positive multiples of \((1,t)\). The chart center is \(t_0\) and \(q=|(1,t_0)|\). Let \(I\) consist of all remaining coordinates of the blocks nonzero at the center (including transverse coordinates of the distinguished first block), and let \(S\) consist of the full blocks zero there.

For \(G(t)=F(1,t)\) choose the constant reference Hessian on \(I\) to be the \(II\) block of the Euclidean chart Hessian at \(t_0\), positive definite with smallest eigenvalue at least \(q^{-3}\). On each \(j\in S\) use the reference radial block Hessian \(q^{-1}|t_j|^{r_j}(I+r_jP_{t_j})\). These are Hessians of a quadratic and \(q^{-1}|t_j|^{2+r_j}/(2+r_j)\), respectively. Diagonalize the constant quadratic block. On a sufficiently small bounded convex neighborhood of \(t_0\), the \(I\)-blocks stay away from zero and \(|t_j|<1\) for \(j\in S\). Thus (2) gives the block error on \(S\) as \((\gamma_j-q^{-1})|t_j|^{r_j}(I+r_jP_{t_j})\), satisfying (5) for any prescribed \(\eta\) after shrinking the neighborhood and taking all exponents close to 2. The remaining error consists of the \(I\)-block diagonal difference and the continuous \(B\) matrix (subtract the corresponding Euclidean terms on \(I\)).

To check the clipped relative bound for this remaining error, normalize its rows and columns by the square roots of the reference clipped scalar weights. On \(I\) these are fixed positive constants, and the \(II\) error tends uniformly to zero as \(t\to t_0,\ p_j\to2\). For each \(j\in S\), the relevant components of \(J\) and \(Dy\) in (2) are bounded in norm by \(C|t_j|^{1+r_j}\), with uniform constants on the chart. Dividing by \((q^{-1}\min(|t_j|^{r_j},1))^{1/2}\) for negative exponent (which is constant here), or by \((q^{-1}|t_j|^{r_j})^{1/2}\) for nonnegative exponent, yields a bound tending uniformly to zero as \(|t_j|\to0\), since the resulting powers are \(1+r_j\) and \(1+r_j/2\), respectively. Thus every normalized \(IS,SI,SS\) block of \(B\) can be made arbitrarily small. At a zero block of positive exponent its row and column in \(B\) vanish; the normalized estimates are interpreted by continuity. Since the model dimension is fixed this gives the operator bound in (5) for the coupled error. Absolute continuity on lines was established in Section 2.

Apply Section 3: by positive homogeneity, the weighted slack (6) is the original Hlawka slack for the three ray vectors, with their distinguished first coordinates as weights. Therefore every common positive ray has a fixed neighborhood on which the inequality holds for all three positive lengths, whenever all exponents are sufficiently close to 2.

### 5. Compactness reduction of global violations

Suppose no exponent neighborhood works in the fixed model. Take a sequence of strict violations with all exponents tending to 2. Use the four vectors \(f_1=x,f_2=y,f_3=z,f_4=-x-y-z\). The slack is invariant under permutations of these four vectors; normalize \(\sum_i|f_i|=1\), and take converging subsequences. For Euclidean length the exact identity
\[
 \left(\sum_i |f_i|\right)H_2=\sum_{ij|kl} d_{ij}d_{kl},\qquad
 d_{ij}=|f_i|+|f_j|-|f_i+f_j|
 \tag{11}
\]
sums over the three complementary pair partitions. It follows by expanding the products using \(f_i+f_j=-f_k-f_l\) and \(\sum_{ij|kl}|f_i+f_j|^2=\sum_i|f_i|^2\). Uniform norm convergence (3) forces Euclidean equality at the limit. No actual \(f_i=0\) is possible in a strict violation.

If all four limiting vectors are nonzero, choose a zero-deficit edge in each partition; the three distinct edges intersect pairwise and form a triangle or star. A star would put all four on one positive ray, contrary to zero sum. A triangle puts three on one ray and contradicts Section 4 by permutation.

If precisely one limiting vector is zero, label it \(z\). Among the remaining vectors choose \(x,y\) with noncollinear limits if possible, otherwise two having the same positive direction. In both cases \(x_0,y_0,x_0+y_0\ne0\). Integrate the gradient along the small \(z\):
\[
 H_F=F(z)+\int_0^1 [J(x+y+t z)-J(x+t z)-J(y+t z)]\cdot z\,dt.
\]
Writing \(u=x_0/|x_0|,\ v=y_0/|y_0|,\ w=(x_0+y_0)/|x_0+y_0|\), we have
\[
 |u+v-w|^2=1-2(1+u\cdot v)((|x_0|+|y_0|)/|x_0+y_0|-1).
\]
For noncollinear limits this is strictly less than 1, so division by \(|z|\) and (3) contradict a violation. If \(u=v\), negativity forces \(z/|z|\to u\); then Section 4 applies. There cannot be fewer than two nonzero limiting vectors by the normalization and zero sum.

### 6. Two small vectors: the clipped Hessian estimate

We now handle the only remaining degeneration, with \(x\to x_0\ne0,\ y,z\to0\). After interchanging \(y,z\) if necessary put
\[
 a=F(y)\ge b=F(z)>0,\quad u=y/a,\quad v=z/b,\quad d=v-u.
\]
All block lengths of \(u,v\) are at most 1, and their Euclidean lengths tend to 1 uniformly. Let
\[
 g=a+b-F(y+z),\quad C=F(x)+F(x+y+z)-F(x+y)-F(x+z),\quad
 Q=\sum_j |d_j|^2(|u_j|+|v_j|)^{r_j}
\]
with zero terms defined as zero. Fix any small absolute \(0<r_* \le 1/2\), so that eventually \(|r_j|\le r_*\). There is \(c>0\) such that
\[
 H_F=g+C,\qquad g\ge c b Q,\qquad Q\ge c' |d|^{2+r_*}. \tag{12}
\]
To prove the modular-gap bound, the scalar-block midpoint deficit
\[
 \tfrac12(|u_j|^{p_j}+|v_j|^{p_j})-|(u_j+v_j)/2|^{p_j}
\]
is at least \(c_0 |d_j|^2(|u_j|+|v_j|)^{r_j}\) uniformly. Indeed the Hessian of \(|h|^{p_j}\) is bounded below by \(c_1|h|^{r_j}I\); integrate against the positive triangular midpoint-gap kernel on the segment. For \(r_j\le0\) the weight is at least \((|u_j|+|v_j|)^{r_j}\) everywhere; for \(r_j\ge0\), choose the interval of segment parameters between \(1/8\) and \(1/4\) measured from the longer endpoint, where the length is at least one quarter of \(|u_j|+|v_j|\) and the kernel is bounded below. Absolute continuity handles singular zero crossings. Sum and use the unit modulars. For \(F(h)\le1\), \(\rho(h)\ge F(h)^{5/2}\), hence \(1-F(h)\ge(2/5)(1-\rho(h))\). Concavity of the norm deficit along the segment, and \(b/(a+b)\le1/2\), imply \(g\ge2b(1-F((u+v)/2))\ge c b Q\). Finally \(|u_j|+|v_j|\ge|d_j|\), \(|u_j|+|v_j|\le2\) and \(|r_j|\le r_*\) give each term at least \(c|d_j|^{2+r_*}\); the finite number of blocks gives the second bound in (12).

Use the rectangle \(X=x+s a u+t b v\), \(0\le s,t\le1\), staying in a compact set off the origin. Integrating the \(v\)-direction gradient and then its \(u\)-direction derivative gives
\[
 C=ab\int_{[0,1]^2}M(X)[u,v]\,ds\,dt. \tag{13}
\]
The possibly singular products in (2) are integrable by (4) when \(u_j\ne0\), and otherwise their diagonal part is zero. The coupled term is continuous and bounded. Thus the iterated integrals agree with the bilinear formula (1) almost everywhere, with the line convention of Section 2.

Let \(R_X(h)=h-(J(X)\cdot h)X/F(X)\). In formula (1), write each block term as
\[
 \gamma_j(X)|X_j|^{r_j}
 \langle (I+r_jP_{X_j}) (R_X u)_j,(R_X v)_j\rangle .
\]
Define a clipped positive-semidefinite form \(M_c\) by replacing the scalar \(|X_j|^{r_j}\) by \(\min(|X_j|^{r_j},1)\) only on blocks with \(r_j<0\); keep nonnegative exponents unchanged. At singular zero blocks put the clipped scalar equal to 1, with \(P_0=0\). The form is uniformly bounded in operator norm on the rectangle and is positive semidefinite. The remainder is a sum of positive-semidefinite forms with negative-exponent scalar weights
\[
 \omega_j=(|X_j|^{r_j}-1)_+\le |X_j|^{r_j}
\]
where defined. At an identically zero singular block the line contraction in (13) is zero for both the full and clipped forms, since \(u_j=X_j=0\). For the bounded clipped form, by the polarization identity,
\[
 \int M_c(X)[u,v]\ge E/2-C_2 |d|^2,\qquad E=\int M_c(X)[u,u]\ge0. \tag{14}
\]

**Remainder bound.** There is a uniform constant \(C_3\) such that
\[
 \int (M-M_c)[u,v]\ge -C_3 a^{-r_*}Q-C_3|d|^2,\qquad 0<a<1. \tag{15}
\]
All integrals in this section are over the unit rectangle unless a single parameter is specified. We prove (15) blockwise for \(r_j<0\); the coefficients \(\gamma_j\), \(1/F\), \(J\), \(u,v\), \(X\) are uniformly bounded. For readability write \(\omega=\omega_j,\ r=r_j\).

The polarization lower bound for the remainder block is
\[
 -C\,\omega (|d_j|^2+|X_j|^2 |d|^2),
\]
since \(R_X(v-u)_j=d_j-(J\cdot d)X_j/F\) and \(I+rP\) is bounded positive semidefinite. The second term is always bounded in absolute value by \(C |d|^2\), because \(r+2>0\).

If \(|u_j|\ge |v_j|/2\) and \(u_j\ne0\), integrate the first term in \(s\) using (4) with slope \(a u_j\). Since \(|u_j|\ge(|u_j|+|v_j|)/3\), this gives an absolute upper bound \(C a^r |d_j|^2(|u_j|+|v_j|)^r=C a^r Q_j\) for its cost. If \(u_j=0\) in this case, \(v_j=0\), so that first cost vanishes.

Otherwise \(|u_j|<|v_j|/2\), and \(T=|u_j|+|v_j|\le3|d_j|\). On the region \(|X_j|\ge |d_j|\), the polarization bound costs at most \(C Q_j+C|d|^2\), because \(\omega |d_j|^2\le |d_j|^{2+r}\le C Q_j\). On the complementary region \(|X_j|<|d_j|\), expand the residual product in (1) directly. Its lower bound is
\[
 -C\omega\big(|u_j||v_j|+|X_j|(|u_j|+|v_j|)+|X_j|^2\big).
\]
Since \(r+1>0\), the last two terms are at most \(C |d_j|^{2+r}\le C Q_j\). The first term, integrated in \(s\) over this region and enlarged to the whole line, costs at most \(C a^r |u_j|^{1+r}|v_j|\le C a^r T^{2+r}\le C a^r Q_j\) by (4) when \(u_j\ne0\). It vanishes when \(u_j=0\), regardless of singularities. The bound also covers the identically zero block convention. Integrate in \(t\) and sum over blocks, using \(a^r\le a^{-r_*}\) and the fixed block count, to prove (15).

Combining (12)–(15), as \(a\to0\) the singular remainder \(C_3 b a^{1-r_*}Q\) is absorbed by half the positive modular gap. Consequently
\[
 H_F\ge (c/2)bQ+(ab/2) E-C_4 ab |d|^2 \tag{16}
\]
for sufficiently large sequence index. A strict violation implies \(d\ne0\), \(|d|^{r_*}\le C_5 a\) by (12), and \(E\le C_6 |d|^2\). In particular \(d\to0\) and
\[
 E\le C_7 a^{2/r_*}. \tag{17}
\]
Pass to a subsequence with \(u,v\to u_0\), \(|u_0|=1\).

If \(u_0\) is not parallel to \(x_0\), the residual \(u_0-(x_0\cdot u_0)x_0/|x_0|^2\) has a nonzero block \(j\). By (3), \((R_X u)_j\) is bounded away from zero uniformly on the rectangle for large index. Also \(I+r_jP\ge I/2\), and \(\gamma_j\) is uniformly bounded below. On the compact range \(|X_j|\le K\) for \(K\ge1\), its clipped scalar weight is at least \(c_K \min(1,|X_j|^{r_*})\), by the exponent bounds. If \((x_0)_j\ne0\), this gives \(E\ge c_2>0\). Otherwise the nonzero residual implies \((u_0)_j\ne0\). For each \(t\), project the \(s\)-line onto its slope direction; at least half the unit interval has \(|X_j|\ge a|u_j|/4\). Thus in this case \(E\ge c_3 a^{r_*}\) by integration. In both cases this contradicts (17), since \(2/r_*>r_*\). Hence \(u_0\) is parallel to \(x_0\).

When \(u_0\) has the same positive direction, Section 4 applies to \(x,y,z\). Otherwise replace \(x\) with \(-x-y-z\), which preserves the four-vector slack and puts the three directions near one positive ray. Again Section 4 contradicts the strict violation.

This completes all compactness cases, proving the existence of a two-sided exponent neighborhood for the fixed finite block model. Section 1 gives the asserted absolute interval and dimension-independent Hilbert-valued theorem. \(\square\)

## Consequences and review priorities

* Any measurable, nonconstant exponent in the interval below 2 is a counterexample to Lee's Conjecture 6.6. Exponents crossing 2, and genuinely Hilbert-valued spaces, also satisfy the inequality.
* For every integer \(k\ge0\), the Sobolev norm given by the sum of the \(k+1\) Nakano norms of the derivatives satisfies Hlawka in the same exponent band, by termwise summation. This is a positive classification region for Marinescu–Niculescu Problem 4, not a full classification. Lee's Theorem 1.4 already reduces that problem (for the indicated norm) to Nakano spaces.
* No additional verified-problem count is claimed for this extension. The two original conjectures require independent review and literature priority checks. The new core proof obligations are the clipped relative local perturbation (Section 3), the normalization of the chart error (Section 4), the mixed-sign clipping estimate (15), and its transverse lower bound leading to contradiction with (17).
