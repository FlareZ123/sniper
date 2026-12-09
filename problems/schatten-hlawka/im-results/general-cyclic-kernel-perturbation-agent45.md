# General cyclic-kernel perturbation lemma: exact local unequal-norm descent

Agent 45, 2026-11-30. Candidate analytic result, with an exact scalar application to Schatten–8. It avoids new anisotropic semidefinite searches for local existence. The remaining octic global exterior problem is not claimed solved.

## 1. Trace-range lemma

Let \(p=2d\), \(d\ge2\), and \(w(x)\) be the vector of all length-\(d\) words on three self-adjoint letters. A real symmetric Gram matrix represents the real trace polynomial \(\operatorname{tr}(w^*G w)\), with word coefficients aggregated over rotation and reversal. Let \(R\) be any invertible real \(3\times3\) matrix with columns \(r_i\), and \(W=[w(r_i)]_{i=1}^3\). A homogeneous real trace polynomial of degree \(p\) (represented by coefficients on dihedral word classes) can be represented by a real symmetric Gram \(G\) satisfying \(GW=0\) if and only if its scalar specialization and its scalar gradient vanish at all \(r_i\).

Proof: change variables \(x=Ry\) with the tensor power \(T_d(R)\) on words. The three columns of \(W\) correspond to the three pure words \(y_i^d\), and the condition becomes that the Gram in \(y\)-coordinates has zero rows and columns on those words. Its image under the trace map consists exactly of the span of every degree-\(2d\) dihedral class except the three pure powers and six almost-pure classes (one letter occurs \(2d-1\) times). Necessity is clear from concatenation of two mixed words. For sufficiency, any other circular word can be split into two mixed consecutive words of length \(d\). Indeed there are \(d\) splits into opposite length-\(d\) windows. If the word has no constant run of length at least \(d\), every split works. If it has just one such run of length \(\ell\), then \(\ell\le2d-2\) by exclusion of pure/almost-pure words. At most \(\ell-d+1\le d-1\) splits are obstructed by a constant window. If it has two such runs, each has length \(d\), and the two constant windows obstruct only the same split. Thus a mixed/mixed split exists in all cases. For each class choose such a split, reverse its first word to get a Gram row index, and place a symmetric entry with its coefficient divided by two (or a diagonal entry with the full coefficient). This gives a linear right inverse on the allowed classes. The excluded classes' coefficients are precisely the scalar values and coordinate gradients on the axes, by homogeneity. The invertible linear substitution preserves this characterization.

A useful extension: if a symmetric matrix \(M\) is prescribed as \(W^T G W\), the sole necessary restriction is that the scalar polynomial take value \(M_{ii}\) at \(r_i\). It is sufficient. In changed coordinates set the pure/pure Gram block equal to \(M\). Correct the six almost-pure classes by one pure/mixed entry each (use \(y_i^d\) and \(y_i^{d-1}y_j\)), then correct all remaining classes by the mixed/mixed construction. Both right inverses may be chosen continuously in \(R\) and in the coefficients, since the finite class selections in changed coordinates are fixed and the inverse tensor-power transform depends continuously on \(R\).

## 2. A local perturbation theorem for all even powers

For \(t\) in a compact interval \(I\subset(0,1)\), put
\[
 A=\frac{2^{p-1}-(1-t)^{p-1}}{1+t^{p-1}},\quad
 V=\frac{At^{p-1}+2(1-t)^{p-1}}{(2-t)^{p-1}},\quad
 h=(1-t)^p,\ B=2^p-h,\ C=2^p+2h,\ \lambda=(t^p-1)/B.
\]
Let \(r_i=\mathbf1-(1+t)e_i\). Suppose the trace polynomial
\[
 q_0=A\sum_i x_i^p+V(\sum_i x_i)^p-\sum_i(\sum_{j\ne i}x_j)^p
\]
admits a continuous family of real symmetric PSD trace Grams \(G_0(t)\) whose kernels are precisely \(\operatorname{im}W(t)\). It is enough to have finitely many compact subintervals with continuous families, as in the octic certificate.

For \(z\in\mathbb R^3,\sum z_i=0,\|z\|_2=1\), let
\[
 q_1=-\sum_i z_i x_i^p+\lambda\sum_i z_i(\sum_{j\ne i}x_j)^p.
\]
Its scalar value at every \(r_i\) is zero. Let \(J_i\) be the derivative of \(w(x)\) at \(r_i\); let \(g_i\) and \(H_i\) be the scalar gradient of \(q_1\) and Hessian of \(q_0\) there. Then \(H_i=2J_i^TG_0J_i\), since \(G_0w(r_i)=0\). Its kernel is exactly the radial line: in the ray coordinates a derivative in a nonradial direction has a nonzero mixed-word component (one nonpure letter), while the kernel contains only pure-word components. Euler homogeneity gives \(g_i^T r_i=0\). Consequently choose \(v_i\) solving \(H_i v_i=g_i\) and \((v_i)_i=0\); the latter slice is transverse to the radial line since \((r_i)_i=-t\ne0\).

Set \(X_i=G_0J_i v_i\), and let \(X\) have these columns. We have \(W^T X=0\). Set \(E=W(W^TW)^{-1}\). The symmetric cross Gram \(X E^T+E X^T\) maps \(W\) to \(X\); it has scalar value zero at \(r_i\), and gradient \(2J_i^T X_i=g_i\). By the trace-range lemma, the residual trace polynomial is represented by a symmetric matrix annihilating \(W\). Adding it gives \(G_1\) representing \(q_1\), with \(G_1 W=X\) and \(W^TG_1W=0\). No positivity of \(G_1\) is needed.

Define
\[
 S_{ij}=v_i^T J_i^T G_0 J_j v_j,\qquad
 M=S+\eta I_3,\quad\eta>0,\qquad
 d_i=\frac{-C M_{ii}+h\operatorname{tr}M}{BC}.
\]
Then \(\sum_i d_i=-\operatorname{tr}M/C\). The trace polynomial \(q_2=-\sum_i d_i(\sum_{j\ne i}x_j)^p\) has scalar value \(M_{ii}\) at \(r_i\), because the missing-\(i\) sum is 2 there and the other two sums are \(1-t\). The extended trace-range lemma gives a symmetric \(G_2\) representing \(q_2\) with \(W^TG_2W=M\).

Now \(G(\delta)=G_0+\delta G_1+\delta^2G_2\) is positive semidefinite for all sufficiently small \(\delta\), uniformly in \(t,z\). To see this, take a continuous complementary basis \(U(t)\) for \(W\) (e.g. transform the mixed-word coordinate basis by the inverse-transpose ray tensor matrix, or choose local complements and a finite compact cover). Use congruence by \([W/\delta,U]\) for \(\delta\ne0\). At \(\delta=0\) the resulting block matrix has lower block \(U^TG_0U\succ0\), cross block \(X^T U\), and upper block \(M\). The Schur complement is \(M-X^T U(U^TG_0U)^{-1}U^T X=M-S=\eta I_3\). The equality follows from \(X_i=G_0J_i v_i\) and the complementary decomposition: \(U(U^TG_0U)^{-1}U^TG_0\) projects onto a complement along the kernel. Thus the limit is positive definite, and continuity on the compact parameter set gives a uniform nonzero radius. At \(\delta=0\) use the base Gram itself.

It follows for all Hermitian triples, and by dilation for arbitrary complex rectangular triples, that for small \(\delta\)
\[
 \sum_i \beta_i\,\|\sum_{j\ne i}X_j\|_p^p\le \sum_i\alpha_i\|X_i\|_p^p+V\|\sum_iX_i\|_p^p,
\quad
 \alpha_i=A-\delta z_i,\quad\beta_i=1-\delta\lambda z_i+\delta^2d_i.
\]
In this displayed inequality \(X_i\) denotes the input matrices, not the auxiliary cross-Gram columns. All coefficients are strictly positive for small \(\delta\).

## 3. Scalar curvature, independent of the high-dimensional Gram

The principal two-coordinate Hessian block (delete coordinate \(i\)) has eigenvalues
\[
 H_+=p(p-1)[A+2V(2-t)^{p-2}-2^{p-1}-(1-t)^{p-2}],
\qquad H_-=p(p-1)[A-(1-t)^{p-2}].
\]
The two corresponding gradient coordinates have sum
\(p z_i[1+\lambda(2^p-(1-t)^{p-1})]\)
and difference
\(-p(z_j-z_k)[1+\lambda(1-t)^{p-1}]\).
Since \(\sum_i(z_j-z_k)^2=3\|z\|_2^2=3\), the exact trace of \(S\) is
\[
 s_p(t)=\frac{p^2}{4}\left(
 \frac{[1+\lambda(2^p-(1-t)^{p-1})]^2}{H_+}
 +\frac{3[1+\lambda(1-t)^{p-1}]^2}{H_-}
 \right).
\]
Here each \(S_{ii}=\tfrac12 v_i^T H_i v_i\), by the Hessian identity. This is the least Schur cost compatible with these scalar gradient constraints, and no numerical Gram optimization enters the formula.

Normalize the input norms to \(a_i=1/3+\epsilon z_i\). At fixed total norm \(s\) satisfying
\[
 s^p=(2-t)^p/[3^{p-1}(2+t^p)],
\]
put \(\delta=k\epsilon\) for \(k>0\). At \(\epsilon=0\), the right side of the trace support is \(F_0=C/[3^{p-1}(2+t^p)]\), as seen by evaluating on the three cyclic rays with equal weights and normalizing the norm sum. Write \(F=\sum\alpha_i a_i^p+Vs^p\). Weighted Hölder gives
\[
 P^p\le F\Big(\sum_i\beta_i^{-1/(p-1)}\Big)^{p-1}.
\]
Taylor expansion, uniform in \(t,z\), gives
\[
 F\Big(\tfrac13\sum_i\beta_i^{-1/(p-1)}\Big)^{p-1}
 =F_0+\epsilon^2 L_p(t;k,\eta)+O(\epsilon^3),
\]
where
\[
 L_p=A\binom p2\,3^{-(p-2)}-kp\,3^{-(p-1)}
 +F_0k^2\left(\frac{s_p(t)}{3C}+\frac{\eta}{C}
       +\frac{p\lambda^2}{6(p-1)}\right).
\]
For clarity, the first two terms are the quadratic coefficient of \(F\), and the last comes from \(\sum d_i=-(s_p+3\eta)/C\) and \(\sum z_i^2=1\). If \(L_p<0\) throughout \(I\), compactness gives strict uniform descent from the equal-norm cyclic bound for all sufficiently small nonzero \(\epsilon\). In particular, if the equal-norm constant is the maximum of the cyclic ratio, no such nearby unequal-norm triple exceeds it at these total norms. This is an existence theorem for a local neighborhood, not an explicit certified numerical radius.

## 4. Exact octic application

The accompanying sharp equal-norm octic certificate supplies precisely the base cyclic-kernel Grams on \(I=[37/50,19/25]\). Choose \(p=8,k=2600,\eta=1/20000\). The script
`../sims/check-octic-local-descent-agent45.py`
certifies \(H_+>0,H_->0,-L_8>0\) over the entire interval, by exact rational power-to-Bernstein conversion. All three rational expressions pass on a single interval (positive numerator and denominator Bernstein coefficients), without any subdivisions. Therefore the exact sharp equal-norm octic constant remains a valid strict upper bound for sufficiently close unequal norms in the critical total-norm region. A full unrestricted sharp proof still requires an explicit local radius and exterior coverage (or another global argument). 

This general construction explains why anisotropic semidefinite feasibility near a cyclic extremizer is controlled by a two-dimensional scalar Hessian. It is not a claim that the required base trace Gram or the sign of the curvature holds at every even exponent. It can be applied independently when those hypotheses are certified. Independent review and novelty assessment pending.


## 5. Universal analytic curvature sign for the critical parameter range

**Strengthening.** For every real \(p\ge4\) and \(2/3\le t\le1\), the scalar curvature quadratic \(L_p(t;k,0)\) has a strictly negative minimum over \(k>0\). Consequently for every even \(p\ge4\), on any compact base-Gram interval contained in \([2/3,1)\), the local strict unequal-norm descent theorem holds automatically whenever the base Grams have exactly the cyclic kernel. No further scalar certificate or anisotropic SDP is required. (The trace-Gram existence assumption is still essential.)

Write \(x=t^{p-1}\), \(u=tx=t^p\), \(e=(1-t)^{p-2}/2^{p-1}\), \(v=(1-t)^p/2^p=e(1-t)^2/2\), and \(\rho=(1-t)^{p-2}/A=e(1+x)/(1-(1-t)e)\). The endpoint \(t=1\) is interpreted by continuity. Set \(g_+=1+\lambda(2^p-(1-t)^{p-1})\), \(g_-=1+\lambda(1-t)^{p-1}\). The definitions of \(A,V\) give the useful exact simplifications
\[
 \frac{H_+}{p(p-1)A}=\frac{u-t^2\rho}{2-t},\qquad
 \frac{H_-}{p(p-1)A}=1-\rho.
\]
Indeed \(2^{p-1}=A(1+x)+(1-t)^{p-1}\); substitution into \(H_+\) and collecting the two powers of \(1-t\) gives the first identity.

The discriminant condition for the quadratic \(L_p(t;k,0)\), after division by strictly positive factors, is precisely
\[
 D:=2(2+u)-\frac{(2-t)g_+^2}{u-t^2\rho}
 -\frac{3g_-^2}{1-\rho}-2AC\lambda^2>0.
\]
For \(e=0\) the corresponding expression simplifies exactly to
\[
 D_0=2(2+u)-(2-t)u-3-\frac{(1-u)^2}{1+x}
 =\frac{x(1+t)^2}{1+x}\ge\frac{25}{18}x.
\]
The following direct bounds control the difference for the actual \(e\).

For \(p\ge4\), \(2/3\le t\le1\),
\[
 e\le1/72,\quad e/x\le3/64,\quad
 0\le\rho\le3e\le1/24,\quad t^2\rho/u\le9/64<1/4,\quad e/u<1.
\]
The second bound follows by writing \(e/x=(2t)^{-1}[(1-t)/(2t)]^{p-2}\); the others follow from their definitions. In particular both Hessian eigenvalues above are positive. Since \(v\le e/18\), the formulas
\[
 g_+=\frac{u-v}{1-v}+\frac{(1-u)e(1-t)}{2(1-v)},\qquad
 g_-=1-\frac{(1-u)e(1-t)}{2(1-v)}
\]
imply \(0\le g_+\le u+e/4\) and \(0\le g_-\le1\). Thus
\[
 \frac{(2-t)g_+^2}{u-t^2\rho}-(2-t)u
 \le\frac{2-t}{1-t^2\rho/u}
 \left(\frac e2+\frac{e^2}{16u}+t^2\rho\right)
 \le\frac{16}{9}\left(\frac12+\frac1{16}+3\right)e<7e,
\]
and
\[
 \frac{3g_-^2}{1-\rho}-3\le\frac{3\rho}{1-\rho}<10e
\]
for \(e>0\) (use non-strict bounds at \(e=0\)). Finally
\[
 2AC\lambda^2=\frac{(1-u)^2}{1+x}
 \frac{(1+2v)(1-2v/(1-t))}{(1-v)^2}
 \le\frac{(1-u)^2}{1+x}.
\]
The last comparison follows because the numerator minus \((1-v)^2\) is
\(2v(2-1/(1-t))-(4/(1-t)+1)v^2\le0\) for \(t\ge1/2\).

Combining,
\[
 D\ge D_0-17e
 \ge \left(\frac{25}{18}-\frac{51}{64}\right)x>0.
\]
This proves the discriminant claim by elementary inequalities only.

For the local theorem, allow \(k=k(t)\) to be the positive minimizer of \(L_p(t;k,0)\), a continuous positive function on the compact interval. The strict negative minimum is uniform there. Choose a sufficiently small fixed \(\eta>0\); the curvature remains uniformly negative by continuity. The proof of Sections 2–3 is unchanged with \(\delta=k(t)\epsilon\), since \(k(t)\) is bounded on the compact interval. This yields a uniform local radius. This analytic criterion applies in particular to the certified quartic, sextic, and octic critical parameter ranges whenever the corresponding base-Gram kernel hypothesis has been established. It does not certify the full global exterior for higher powers.
