# Local Hlawka stability around every constant exponent in (1,2)

Agent 7, 2026-11-30. **Complete candidate theorem; independent review and literature priority pending.** This strengthens the earlier near-2 variable-exponent theorem, with a different local Jensen argument that does not require the radial Hessian exponents to be small. It does not claim another original-problem count.

## Theorem

For every \(p_0\in(1,2)\) there exists \(\epsilon(p_0)>0\) such that, on an arbitrary measure space and for an arbitrary real or complex Hilbert space, every Luxemburg norm
\[
 F(f)=\inf\{\lambda>0:\int (|f(t)|/\lambda)^{p(t)}d\mu(t)\le1\},\qquad
 |p(t)-p_0|\le\epsilon(p_0)
\]
satisfies
\[
 H_F(x,y,z)=F(x)+F(y)+F(z)+F(x+y+z)-F(x+y)-F(y+z)-F(z+x)\ge0.
\]
We take \(\epsilon(p_0)<\min(p_0-1,2-p_0)\). The same holds for sums of arbitrary different Hilbert blocks with modular \(\sum_j |x_j|^{p_j}\). Complex Hilbert spaces are viewed as real. In particular every constant exponent strictly between 1 and 2 has a nontrivial neighborhood of *all* variable exponent functions, including arbitrary measurable nonconstant exponents, satisfying Hlawka. Together with the [near-2 theorem](two-sided-hilbert-block-stability-agent7.md), for each \(d>0\) there is a uniform positive width on the entire compact diagonal segment \(1+d\le p_0\le2\). This last statement for \(0<d\le1\) follows by a finite subcover of the open exponent intervals, or a sequential compactness argument.

This strengthens the counterexamples to Lee, arXiv:2610.23785v2, Conjecture 6.6. No classification for wide ranges is claimed. In fact our [forbidden wedge](essential-range-forbidden-wedge-agent7.md) rules out some ranges approaching 1.

## 1. Finite reduction and differential formulas

It suffices to prove stability in the fixed real model with seven Hilbert blocks of dimension three. Here are the details to make the reduction explicit. For a strict violating triple, let \(h_l\) be its \(k\le7\) nonzero linear combinations in the inequality and \(N_l=F(h_l)>0\). Set \(V_l(t)=(|h_l(t)|/N_l)^{p(t)}\), so \(\int V_l=1\). These identities follow from continuity and strict decrease of the modular in the positive scale, since exponents are bounded above and bounded away from 1. With \(q(t)=\sum_l V_l(t)/k\), the probability measure \(q\,d\mu\) has bounded vector \(V/q\) on its full-measure set \(q>0\), with mean \((1,\ldots,1)\). Approximate the mean by finite convex combinations of point values, then divide each positive coefficient by the sampled \(q\). This produces conic combinations of the \(V\)-vectors arbitrarily close to the mean. Linear dependence eliminates excess vectors, leaving at most \(k\) positive coefficients (subtract a multiple of a dependence to the first zero coefficient). At a sample point \(t_j\) with coefficient \(c_j>0\), send each original function \(f\) to \(c_j^{1/p(t_j)}f(t_j)\) in block \(j\). The seven modulars at their original norm scales approach 1, so the resulting norms approach the original norms. Zero combinations remain zero by using a common full-measure set. A strict violation persists. Restrict each block to the real span of the three sampled vectors and pad with zero blocks. This applies also to counting measure and different block Hilbert spaces.

In the finite model fix a compact exponent interval \([1+\delta,2]\), with \(0<\delta<1\), containing a neighborhood of \(p_0\). Write \(r_j=p_j-2\in[-1+\delta,0]\), \(r_* = 1-\delta<1\). For \(F(x)>0\), put \(y=x/F(x)\),
\[
 L=\sum_j p_j|y_j|^{p_j},\qquad
 J=\nabla F=(p_j |y_j|^{r_j}y_j)_j/L .
\]
Let \(P_v\) be projection onto the line of \(v\ne0\), with \(P_0=0\). The exact norm Hessian in line derivatives is
\[
 M(x)[h,k]=\sum_j \gamma_j(x)|x_j|^{r_j}
 \left\langle (I+r_j P_{x_j})(R_xh)_j,(R_xk)_j\right\rangle,\quad
 R_xh=h-(J\cdot h)x/F,\quad
 \gamma_j=\frac{p_j}{L F^{1+r_j}}.                                      \tag{1}
\]
Indeed differentiate \(\sum_j |x_j/F(x)|^{p_j}=1\) twice along a line and polarize. Alternatively,
\[
 M=\bigoplus_j\gamma_j |x_j|^{r_j}(I+r_jP_{x_j})+B,\quad
 B=(FL)^{-1}\{- (Dy)J^T-J(Dy)^T+(y^TDy)JJ^T\},
\]
where \(D_j=p_j|y_j|^{r_j}(I+r_jP_{y_j})\). The factors \(D_j y_j=p_j(p_j-1)|y_j|^{r_j}y_j\) extend continuously to zero. On compact sets off zero, \(F,J,B,\gamma_j\) are continuous jointly in exponents and vectors; \(F,J\) converge uniformly to the corresponding constant-exponent quantities as \(p_j\to p_0\). This follows from uniform modular convergence on the Euclidean unit sphere and the displayed formulas.

We use Hessians only in line derivatives almost everywhere. The gradient is absolutely continuous on segments off zero. In fact each nonconstant affine block line \(z+s h\) has
\[
 \int_0^1 |z+s h|^r ds\le (2/\delta)|h|^r,\qquad -1+\delta\le r\le0, \quad h\ne0,           \tag{2}
\]
by projection onto its slope and integration of the scalar singular power. The derivative of \(|z+s h|^r(z+s h)\) is bounded by an integrable multiple of \(|z+s h|^r|h|\); the other factors are continuously differentiable. At a singular zero block identically zero on a line, the diagonal contraction with its line direction is zero, as is the corresponding residual of that direction. This is the actual line derivative, not a claim that the full Hessian is finite there.

## 2. A local weighted Jensen lemma for arbitrary subquadratic radial powers

Let a bounded convex chart carry a \(C^1\) function \(G\) whose gradient is absolutely continuous on segments. The reference \(G_0\) has a constant positive quadratic block (diagonalize it into scalar blocks) and radial power blocks with Hessian
\[
 K_j(z_j)=k_j(z_j)(I+r_jP_{z_j}),\qquad k_j=c_j |z_j|^{r_j},\qquad c_j>0,
\]
where \(-r_*\le r_j\le0\), \(r_*<1\), and \(r_j=0\) for quadratic entries. For negative exponents write \(\widetilde k_j=c_j\min(|z_j|^{r_j},1)\), taking the value \(c_j\) at zero, and use \(\widetilde k_j=c_j\) at \(r_j=0\). Put \(\widetilde K=\bigoplus_j\widetilde k_j I\). Assume along line derivatives
\[
 D^2G-D^2G_0=\bigoplus_j E_j+B_0,\qquad
 \|E_j\|\le\eta k_j,\qquad
 |B_0[h,k]|\le\eta\sqrt{\widetilde K[h,h]\widetilde K[k,k]}.               \tag{3}
\]
Use the preceding zero-line convention for singular diagonal contractions. Then for sufficiently small \(\eta>0\), depending on \(r_*\) and chart coordinate bound but not on the positive weights,
\[
 \Delta_G=\sum_i a_iG(x_i)+W G(\bar x)-\sum_{i<j}(a_i+a_j)G(\bar x_{ij})\ge0,\quad W=\sum a_i,                 \tag{4}
\]
where there are three points, \(\bar x\) is their weighted mean and \(\bar x_{ij}\) the pair mean.

**Proof.** Write the weights \(a\ge b\ge c>0\) and corresponding points \(x,y,z\). Vary the third weight \(\ell\in[0,c]\) and define
\[
 v=\frac a{a+\ell}(x-z),\ w=\frac b{b+\ell}(y-z),\
 s=\frac b{a+b+\ell},\ \alpha=1-s,\ \beta=\frac{b+\ell}{a+b+\ell},\
 v'=\alpha v+\beta w .
\]
Thus \(s\le1/2,\beta\le2s\). The derivative of the slack with respect to \(\ell\) is \(g_G(v)+g_G(w)-g_G(v')\), where
\(g_G(h)=G(z)-G(z+h)+\nabla G(z+h)\cdot h\); the initial slack is zero. For reference blocks
\[
 g_j(h)=\int_0^1\theta K_j(z_j+\theta h)[h,h]\,d\theta
 \asymp c_j|h|^2(|z_j|+|h|)^{r_j},\quad g_j(0)=0.                  \tag{5}
\]
The lower bound uses \(I+r_jP\ge(1-r_*)I\) and the upper bound follows from (2) if \(|z_j|\le2|h|\), or reverse triangle inequality otherwise. The same comparison holds with kernel \(1-\theta\), giving the forward Bregman remainder. All constants are uniform on the exponent interval. The error \(g_{G-G_0}(h)\) has magnitude at most \(C\eta g_0(h)\), \(g_0=\sum_jg_j\), by (3), integration and \(\widetilde k_j\le k_j\). The same bound in terms of \(g_0(h)\) holds for the forward Bregman remainder of the error.

We split into three weight regimes.

### Regime A: one weight much larger than the other two

Let \(m=1-r_*>0\) and fix \(0<\kappa_0\le m/32\). We show the derivative is nonnegative whenever \(s<s_0\) for a sufficiently small fixed \(s_0>0\).

Put \(d=v'-v=-s v+\beta w\), \(u(\theta)=v+\theta d\), \(0\le\theta\le1\). A block is good if \(|w_j|\le\kappa_0|v_j|\); otherwise it is bad. On a nonzero good block, \(|d_j|\le(1+2\kappa_0)s|v_j|\), so \(|u_j|\ge |v_j|/2\) if \(s_0\) is small. Write
\[
 d_j=-s u_j+e_j,\qquad |e_j|\le 2s\kappa_0|v_j|+s|d_j|.
\]
Choosing \(s_0\le m/32\) gives \(|e_j|\le(m/2)s|u_j|\). Since \(m k_j I\le K_j\le k_j I\), this proves
\[
 -K_j(z_j+u_j)[u_j,d_j]\ge(m/2)s k_j(z_j+u_j)|u_j|^2,\qquad
 |K_j[u_j,d_j]|\le C s k_j|u_j|^2.
\]
In particular nonzero good blocks have nonzero slope \(d_j\). Let \(A=\sum_{\rm good}\int_0^1 k_j(z_j+u_j)|u_j|^2d\theta\), finite by (2), and zero for identically zero displacements.

For bad blocks, \(|u_j|\le C|w_j|\), \(|d_j|\le C s|w_j|\), with constants depending on \(\kappa_0\). Then
\[
 \int_0^1 k_j(z_j+u_j)|u_j||d_j|d\theta\le C s^{1-r_*}g_j(w_j).        \tag{6}
\]
When \(|z_j|\) is larger than twice the bound for \(|u_j|\), reverse triangle inequality and (5) give even a bound \(Cs g_j(w_j)\). Otherwise, for \(d_j\ne0\), (2) bounds the integral by \(C c_j|w_j||d_j|^{1+r_j}\le C s^{1-r_*}c_j |w_j|^{2+r_j}\), comparable to the asserted bound. If \(d_j=0\) its contribution is zero. All these estimates include quadratic blocks.

Differentiate \(g_0(u(\theta))\) along the segment, obtaining \(\sum K_j(z_j+u_j)[u_j,d_j]\). By (6), shrinking \(s_0\) so \(Cs_0^{1-r_*}<1/2\), the reference derivative of the weight slack is at least
\[
 (m/2)s A+\tfrac12g_0(w).
\]
The block-diagonal errors in \(g_{G-G_0}(v')-g_{G-G_0}(v)\) cost at most \(C\eta s A+C\eta s^{1-r_*}g_0(w)\). For the coupled error, on good blocks \(\widetilde k_j\le k_j\) and \(|d_j|\le C s|u_j|\); on bad blocks, since \(\widetilde k_j\le c_j\) and chart coordinates are bounded,
\[
 \int\widetilde k_j|u_j|^2\le C_R g_j(w_j),\qquad
 \int\widetilde k_j|d_j|^2\le C_R s^2 g_j(w_j)
\]
by (5). Cauchy–Schwarz in the path parameter and (3) bound the coupled error by \(C_R\eta s(A+g_0(w))\). Finally the error at \(w\) costs \(C\eta g_0(w)\). Absorption proves the derivative claim.

### Regime B: two comparable weights and a much smaller third

For scalar reference power functions, for every \(\alpha+\beta=1\) with \(\alpha,\beta\in[s_0,1-s_0]\) there exists a uniform \(\kappa>0\) such that
\[
 g_j(v)+g_j(w)-g_j(\alpha v+\beta w)\ge\kappa(g_j(v)+g_j(w)).          \tag{7}
\]
Here \(g_j\) is scalar and \(z,v,w\) are arbitrary real numbers. To prove this, \(g_j(h)\) is strictly increasing with displacement away from zero on each half-line, since its derivative is \(h K_j(z+h)\) almost everywhere. Thus at a convex combination of two scalars, \(g_j\) is at most the larger endpoint value. If both displacements are nonzero this gives strict slack, and if exactly one is zero strict monotonicity on its half-line gives strict slack. The uniform relative bound follows by dividing out \(c_j\), normalizing \(|z|+|v|+|w|=1\) by homogeneity, and compactness in exponents and \(\alpha,\beta\). The function \(g_j\) is continuous jointly by its defining value-and-gradient formula. The only possible zero denominator limit has \(v,w\to0\), hence \(|z|\to1\); then the functions are uniformly quadratic to relative error \(o(1)\), and \((\alpha v+\beta w)^2\le(\alpha^2+\beta^2)(v^2+w^2)\), with \(\alpha^2+\beta^2\le1-2s_0(1-s_0)\). The same argument by compactness proves (7), with a possibly smaller \(\kappa\), for \(\alpha=1-s,\beta=s+t\), \(s\in[s_0,1/2]\), \(0\le t\le d_0\) for some sufficiently small \(d_0>0\). Otherwise a sequence \(t\to0\) contradicts the preceding strict or quadratic limit argument.

A radial block function \(c_j|h|^{2+r_j}/(2+r_j)\) is a positive constant times the spherical average of the same scalar power on linear projections; this follows from rotational invariance and evaluation at any unit vector. Its \(g_j\) is the same average of scalar \(g_j\)'s (differentiate under the bounded-direction integral). Therefore (7) holds unchanged in every Hilbert block, also for quadratic entries. If \(s\ge s_0\) and \(c/W\le d_0\), then \(t=\ell/(a+b+\ell)\le d_0\). Sum (7) over blocks. By (5), \(g_0(v')\le C(g_0(v)+g_0(w))\), since \(|v'_j|\le 2(|v_j|+|w_j|)\) and the expression in (5) is increasing in \(|h|\) and has a uniform doubling bound. The three error terms are then absorbed for small enough \(\eta\).

### Regime C: all three weights comparable

It remains to consider \(c/W\ge d_0\), so all three normalized weights are in a fixed compact subset of the positive simplex. We prove directly for scalar reference powers
\[
 \Delta_{G_0}\ge \kappa' W\,[g_0(x-z)+g_0(y-z)]                     \tag{8}
\]
and then average over spherical projections for radial blocks.

For any scalar strictly convex power \(\phi(t)=|t|^p\), \(1<p\le2\), its weighted slack is strictly positive unless the three points coincide. Indeed represent \(\phi\) on a bounded interval containing all points as an affine function plus a positive integral of \(|t-h|\) with density \(\phi''(h)/2>0\) almost everywhere; its derivative is absolutely continuous. The slack of each hinge is precisely scalar Hlawka for the three numbers \(a_i(x_i-h)\), hence nonnegative. For four numbers summing to zero the scalar slack is zero when there is at most one positive or at most one negative, and is twice the smallest magnitude when there are two strictly positive and two strictly negative. To obtain strict slack on an open interval of \(h\) when the three chart points are not equal, order them. If \(x_1<x_2\), take \(h\in(x_1,\min(x_2,\bar x))\), giving one negative, two positive and a positive weighted sum. If \(x_1=x_2<x_3\), take \(h\in(\bar x,x_3)\), giving two negative, one positive and a negative weighted sum. In either case the fourth number, minus the sum, gives two of each sign. Integrating gives strict positivity.

Normalize \(|z|+|x-z|+|y-z|=1\), \(W=1\), and use compactness exactly as in Regime B. The nonzero denominator case is strict by the hinge argument. In the zero denominator limit the chart displacements vanish and \(|z|\to1\); uniform quadratic expansion gives a relative positive slack because for \(\phi(t)=t^2\)
\[
 \Delta_\phi=\sum_{i<j}\frac{a_i a_j a_k}{W(a_i+a_j)}(x_i-x_j)^2,\quad k\notin\{i,j\}.
\]
This follows by subtracting the pair variances from the total variance. The coefficients are bounded below after normalizing \(W=1\). This proves (8) uniformly; summing the scalar or radial block inequalities gives (8) for the full reference.

For the error subtract its affine Taylor polynomial at \(z\), which has zero slack. At each point or weighted mean, the displacement \(h\) from \(z\) is a convex combination of \(0,x-z,y-z\). Its forward Bregman error is bounded by \(C\eta g_0(h)\), hence by \(C\eta[g_0(x-z)+g_0(y-z)]\) from (5). The sum of the absolute slack coefficients is \(4W\), so the error is absorbed by (8).

Regimes A and B prove nonnegativity of the derivative for every \(\ell\in[0,c]\) when \(c/W\le d_0\), and integration gives (4). Regime C covers the rest. The choice of \(\eta\) is the minimum of the three positive admissible bounds. This completes the local lemma.

## 3. Application near a common positive ray

Fix a nonzero direction \(x_*\) in the finite model. Rotate a nonzero block so a distinguished coordinate is positive, and use the homogeneous chart \(G(t)=F(1,t)\), centered at \(t_*\). Let \(I\) be the remaining coordinates of blocks nonzero at the center (including transverse coordinates of the distinguished block), and \(S\) the full blocks zero there.

Use as constant reference Hessian on \(I\) the \(II\) Hessian of the constant-exponent \(p_0\) norm chart at the center. This is positive definite on \(I\): formula (1) shows its quadratic form can vanish only for a direction parallel to \((1,t_*)\), and a chart tangent has distinguished coordinate zero. On \(j\in S\) choose radial reference coefficient \(c_j=\gamma_j(1,t_*)\) evaluated at the constant exponents \(p_0\), but use the actual exponent \(r_j\). An empty \(I\) is simply omitted.

On a sufficiently small bounded convex neighborhood, the \(I\)-blocks stay away from zero; by the continuity following (1), the actual \(II\) Hessian approaches the constant reference as \(t\to t_*,p_j\to p_0\). The diagonal singular block error on \(S\) is \((\gamma_j-c_j)|t_j|^{r_j}(I+r_jP_{t_j})\), bounded by \(\eta k_j\). The remaining coupled error consists of the \(II\) difference and off-diagonal or \(SS\) terms of \(B\). For a zero-center block, the components of \(J,Dy\) are bounded by \(C |t_j|^{1+r_j}\), tending uniformly to zero as \(t_j\to0\) since \(1+r_j\ge\delta\). Thus the relevant terms of \(B\) tend uniformly to zero. Shrink the chart so \(|t_j|\le1\) on \(S\); all clipped weights on \(S\) are then the fixed positive constants \(c_j\), and the quadratic reference on \(I\) has fixed positive eigenvalues. In this fixed dimension the remaining error satisfies the relative coupled estimate (3) for arbitrarily small \(\eta\). Hence the local lemma applies. By homogeneity, (4) is exactly Hlawka for any three vectors on rays in this chart, with the three positive distinguished coordinates as their weights. The chart and exponent neighborhood do not depend on these lengths.

## 4. Constant-exponent Hlawka, equality, and gradient strictness

We need all equality degenerations at the limiting constant exponent \(p=p_0\), rather than at Euclidean length alone. Write \(N(x)=(\sum_j |x_j|^p)^{1/p}\).

There is a full-support measure on real linear functionals \(Z\), assigning zero mass to every proper linear hyperplane, with \(N(x)=C\,\mathbb E|\langle Z,x\rangle|\) and \(\mathbb E|Z|<\infty\). For completeness construct it as follows. Put \(\alpha=p/2\in(1/2,1)\). The elementary integral
\[
 s^\alpha=c_\alpha\int_0^\infty(1-e^{-st})\,t^{-1-\alpha}dt
\]
follows by substitution, with a finite positive normalizing constant. On the disjoint dyadic intervals of \((0,\infty)\), take independent Poisson numbers of points with intensity \(c_\alpha t^{-1-\alpha}dt\), and conditional independent locations with normalized intensity. Their sum \(T\) is finite almost surely: the expected sum of points below 1 is finite and the number above 1 is finite almost surely. It is positive almost surely since the intensity below 1 is infinite. The elementary Poisson generating function and monotone convergence give \(\mathbb E e^{-sT}=e^{-s^\alpha}\). In each block take independent copies \(T_j\) and standard Gaussian vectors \(G_j\), and put \(Z_j=\sqrt{2T_j}G_j\). Conditional on the positive \(T_j\), the combined Gaussian is nonsingular and has full support. The characteristic function of \(\langle Z,x\rangle\) is \(\exp(-|t|^p N(x)^p)\). For any real random variable \(Y\), the positive integral identity
\[
 \int_0^\infty(1-\mathbb E\cos(tY))\,t^{-2}dt=K\,\mathbb E |Y|,
 \qquad K=\int_0^\infty(1-\cos t)t^{-2}dt\in(0,\infty)
\]
follows from Tonelli and substitution. Applying it to this characteristic function gives the asserted norm representation, with a finite constant since \(p>1\). Applying it to each coordinate gives \(\mathbb E|Z|<\infty\). This construction also avoids any assumption about a stable-law density beyond the nonsingular Gaussian mixture.

Scalar Hlawka and the representation give Hlawka for \(N\). If its slack for four zero-sum vectors is zero, then the scalar slack is identically zero as a function of the linear functional, since it is continuous, nonnegative, and integrated against a full-support measure. In particular integration against a standard Gaussian shows that Euclidean Hlawka has equality for those vectors. For four vectors \(f_i\) summing to zero, let \(S=\sum_i|f_i|\), \(d_{ij}=|f_i|+|f_j|-|f_i+f_j|\). The exact Euclidean identity is
\[
 S H_2=\sum_{ij|kl} d_{ij}d_{kl}.                                   \tag{9}
\]
It follows from expansion, since the three squared pair-sum lengths add to \(\sum_i|f_i|^2\). If all four vectors are nonzero, equality selects one zero-deficit edge from each complementary pair partition. The three edges intersect pairwise and form a triangle or a star. A star would put all four vectors on the same positive ray, contrary to zero sum. A triangle puts three vectors on a common positive ray. Thus every all-nonzero equality of \(N\) has three vectors on a common positive ray.

We also need the strict gradient inequality when \(x,y\) are noncollinear. The representation gives
\[
 J_N(x)=C\,\mathbb E[\operatorname{sgn}(\langle Z,x\rangle)Z]
\]
for \(x\ne0\), by dominated differentiation since \(\mathbb E|Z|<\infty\) and hyperplanes have zero mass. For noncollinear \(x,y\), put \(A(Z)=\operatorname{sgn}(Z\cdot x)+\operatorname{sgn}(Z\cdot y)-\operatorname{sgn}(Z\cdot(x+y))\). Away from the three hyperplanes it is always \(+1\) or \(-1\). For any nonzero \(h\),
\[
 [J_N(x)+J_N(y)-J_N(x+y)]\cdot h
   =C\mathbb E[A(Z)(Z\cdot h)]<N(h).                              \tag{10}
\]
Indeed equality would force the sign of \(Z\cdot h\) to match \(A(Z)\) almost everywhere outside the hyperplanes. By full support and openness, it must then match everywhere off the hyperplanes of \(x,y,x+y,h\). On the nonempty relatively open subset \(Z\cdot x=0,\,Z\cdot y>0\) of the hyperplane of \(x\), the sign \(A\) flips across that hyperplane: near any such point \(A(Z)=\operatorname{sgn}(Z\cdot x)\). Continuity forces \(Z\cdot h=0\) on that subset. Hence \(h\) is parallel to \(x\). Interchanging \(x,y\) gives parallelism to \(y\), contradiction. If \(x,y\) are on a common positive ray, the combination in (10) is simply \(J_N(x)\); equality in its supporting functional bound forces \(h\) on that same positive ray by strict convexity of \(N\). These are the required first-order strictness statements.

## 5. Two small vectors: direct uniform estimate on every compact subquadratic exponent interval

Let \(x\) stay near a fixed nonzero vector, and let \(y,z\to0\), nonzero. Interchange them if necessary to put \(a=F(y)\ge b=F(z)>0\), \(u=y/a,\ v=z/b,\ d=v-u\). All block lengths of \(u,v\) are at most 1; all constants below are uniform in the finite model and the compact exponent interval. Set
\[
 Q=\sum_j |d_j|^2(|u_j|+|v_j|)^{r_j},\quad
 g=a+b-F(y+z),\quad C_x=F(x)+F(x+y+z)-F(x+y)-F(x+z).
\]
Use zero summands when both block vectors vanish. The modular midpoint gap and the norm triangle deficit satisfy
\[
 g\ge c b Q,\qquad Q\ge c' |d|^2.                                 \tag{11}
\]
To see this, integrate the lower Hessian bound for the convex block function \(|h|^{p_j}\) along the midpoint segment; its Hessian is at least \(\delta(1+\delta)(|u_j|+|v_j|)^{r_j}I\) almost everywhere. The triangular integration kernel has positive integral. Sum the modular gaps and use that \(\rho(u)=\rho(v)=1\) and \(1-F(h)\ge (1-\rho(h))/2\) for \(F(h)\le1\), since \(p_j\le2\). Concavity of the norm deficit along the segment gives the weight factor \(2b\) from the midpoint deficit. The second bound uses \(|u_j|+|v_j|\le2\) and \(r_j\ge-r_*\).

Integrate (1) on the unit rectangle \(X=x+s a u+t b v\), which stays in a compact set off zero:
\[
 C_x=ab\int M(X)[u,v]\,ds\,dt.
\]
Indeed integrate the \(v\)-direction gradient and then its \(u\)-direction line derivative. The possibly singular diagonal terms are integrable by (2) when \(u_j\ne0\), and zero when its diagonal contraction has \(u_j=0\); the remaining matrix \(B\) is continuous. Thus the iterated integral agrees with the bilinear formula (1) almost everywhere with the zero-line convention.

Let \(M_c\) be the positive-semidefinite form (1) with scalar weights \(|X_j|^{r_j}\) clipped at 1 for \(r_j<0\), using weight 1 at singular zero blocks, and leaving quadratic blocks unchanged. Its operator norm is uniformly bounded. Polarization therefore gives \(\int M_c[u,v]\ge -C |d|^2\). We claim
\[
 \int (M-M_c)[u,v]\ge -C a^{-r_*}Q-C|d|^2.                        \tag{12}
\]
Here are the details of the singular remainder. In a negative-exponent block set \(\omega=(|X_j|^{r_j}-1)_+\). The coefficients \(\gamma_j,R_X\) are uniformly bounded. By polarization the block remainder is bounded below by
\[
 -C\omega (|d_j|^2+|X_j|^2|d|^2).
\]
The second term costs at most \(C|d|^2\) everywhere as \(2+r_j>0\). If \(|u_j|\ge |v_j|/2\) and \(u_j\ne0\), integrate the first term in \(s\) using (2) with slope \(a u_j\); its cost is at most \(C a^{r_j}|d_j|^2(|u_j|+|v_j|)^{r_j}\). If both block vectors are zero the first term vanishes. Otherwise \(|u_j|<|v_j|/2\), and \(T=|u_j|+|v_j|\le3|d_j|\). On \(|X_j|\ge|d_j|\), the first cost is at most \(C |d_j|^{2+r_j}\le C Q_j\). On \(|X_j|<|d_j|\), expand the residual product in (1) directly; its magnitude is bounded by
\[
 C |X_j|^{r_j}(|u_j||v_j|+|X_j|T+|X_j|^2).
\]
The last two terms cost at most \(C|d_j|^{2+r_j}\) since \(1+r_j>0\). If \(u_j\ne0\), the first integrates in \(s\) to at most \(C a^{r_j}|u_j|^{1+r_j}|v_j|\le C a^{r_j}T^{2+r_j}\le C a^{r_j}Q_j\), by enlarging the integration region and applying (2). If \(u_j=0\) this product vanishes. The estimates use the actual zero-line convention on an identically zero block, for which the \(u\)-residual also vanishes. Sum over blocks and use \(a<1,\ a^{r_j}\le a^{-r_*}\). This proves (12).

Now
\[
 H_F(x,y,z)=g+C_x\ge cbQ-Cab(a^{-r_*}Q+|d|^2)
             \ge bQ[c-C'(a^{1-r_*}+a)]\ge0
\]
for sufficiently small \(a\), since \(r_*<1\). If \(Q=0\) the same nonnegative bound applies. No transverse-energy lower bound or near-quadratic assumption is needed in this subquadratic regime.

## 6. Global compactness

Suppose no exponent neighborhood works in the fixed finite model. Take strict violations with \(p_j\to p_0\) and all exponents in \([1+\delta,2]\). Use four zero-sum vectors \(f_1=x,f_2=y,f_3=z,f_4=-x-y-z\). The Hlawka slack equals the sum of their four norms minus the three complementary pair-sum norms and is invariant under every permutation. Normalize \(\sum_i|f_i|=1\) and pass to convergent subsequences. No actual \(f_i\) is zero in a strict violation. Uniform convergence of the norm shows the limiting quadruple has equality for \(N\), by Section 4.

If all four limiting vectors are nonzero, Section 4 puts three on one positive ray, and the local chart of Section 3 applies for large indices, contradiction.

If precisely one limiting vector is zero, label it \(z\). Among the other three choose \(x,y\) with noncollinear limits if possible, otherwise two on a common positive ray. Their limits and their sum are nonzero. Use
\[
 H_F=F(z)+\int_0^1[J(x+y+t z)-J(x+t z)-J(y+t z)]\cdot z\,dt.
\]
After dividing by \(|z|\) and passing to a limit \(h=\lim z/|z|\), uniform gradient convergence shows
\[
 N(h)\le[J_N(x_0)+J_N(y_0)-J_N(x_0+y_0)]\cdot h.
\]
Noncollinear limits contradict (10); common positive limits force \(h\) onto their positive ray, and then Section 3 applies to the actual triple.

There are at least two nonzero limiting vectors by the normalization and zero sum. If exactly two, choose \(x\) tending to a nonzero vector and the other two \(y,z\) small. Section 5 excludes strict violations.

All compactness cases are impossible, proving the existence of a neighborhood of \(p_0\) in the finite model. Section 1 transfers it to arbitrary Hilbert-valued Luxemburg spaces. The proof uses no computational approximation beyond the finite reduction of a hypothetical strict violation.

## Review and next obligations

The main new obligations are the three-regime local lemma (especially uniformity when the smallest weight tends to zero) and the strict gradient inequality from full support. The singular Hessian bound is simpler than the prior near-2 mixed-sign bound because all actual exponents are subquadratic. The result is existential; effective widths, the precise admissible ranges, and the sharp threshold at the near-one corner remain open. No verified-solution count increment is claimed.
