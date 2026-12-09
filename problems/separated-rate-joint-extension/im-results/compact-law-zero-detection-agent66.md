# Sharp unrestricted linear Schur detection for every compact scalar law

Agent66, 2026-12-05, issue #3821. Author-level mathematical companion; independent reviews and external priority pending. No new original-problem count. Generalizes [the shifted-Bernoulli all-shape theorem](all-shape-linear-threshold-agent66.md), exact 753468db57e41d79cb42cf721401aca8c3c47a8d, to arbitrary compactly supported scalar probability laws, including continuous laws and multiple complex zeros.

## 1. Statement

Let X be any nonconstant real random variable of compact support. Adding a fixed constant to X only changes the shift c by that constant, so assume without loss that its essential support is in [0,M], with essential infimum 0 and supremum M>0. Define its entire moment generating function
$$
F(z)=\mathbb E e^{zX}.
$$
For real t>=0 let
$$
f_t(z)=F(z-t)/F(-t),\quad
g_t(z)=1/f_t(-z),\quad
H(z)=e^{cz}f_t(z),\quad E(z)=e^{cz}g_t(z).
$$
This is the Schur specialization for Y=c+X under the scalar Laplace tilt t. Let D_all(c;X) be the least degree of a strictly negative Schur value at some t>0, with arbitrary partition shape and complex dimension. Let D_col be the analogous first column degree.

For each zero zeta=a+ib of F, with b>0, and t>=0 put T=t+a, R=sqrt(T^2+b^2). Let A_b(T)>R be the unique root
$$
A_b(T)(\log(A_b(T)/R)-1)=T.
$$
Define the zero threshold
$$
\Lambda_X=\inf_{\zeta=a+ib:\ F(\zeta)=0,\ b>0,\ t\ge0} A_b(t+a).
\tag{1}
$$

**Theorem.** This infimum is finite, positive, and attained. For every fixed compactly supported nonconstant X,
$$
\lim_{c\to\infty}\frac{D_{\rm all}(c;X)}{c}
=\lim_{c\to\infty}\frac{D_{\rm col}(c;X)}{c}
=\Lambda_X.
\tag{2}
$$
For every fixed 0<A<Lambda_X, all Schur values of every shape of degree n<=Ac are strictly positive at every t>=0 for sufficiently large c. For every A>Lambda_X, some column of degree below Ac is strictly negative at some t>0 for all sufficiently large c. There is no fixed dimension/width/height/Durfee-rank restriction. Multiplicities of the zeros do not change the root formula (1).

More generally, for fixed total-degree bound N and B<Lambda_X, every partition of n<=Nc with greatest Frobenius leg <=Bc is eventually positive uniformly in t>=0. In particular any near-optimal negative shape is one macroscopic column plus o(c) boxes.

**Extremal corollary.** Let u_* be the unique root in (0,1) of -log(1-u)=2u. Among all nonconstant laws with support diameter M,
$$
\Lambda_X\ge\frac{\pi}{M}\frac{e^{u_*}}{\sqrt{u_*}}.
\tag{3}
$$
Equality occurs exactly for two-point endpoint laws X in {0,M} whose upper-atom weight p satisfies p>=1/(1+exp(-pi sqrt((1-u_*)/u_*))), up to translation. This is an exact characterization, not merely an example.

## 2. Zeros, tilted compactness, and attainment

For any t>=0, f_t(z) is the mgf of the tilted law of X, still supported in [0,M]. For real y with |y|<pi/M, rotation by exp(-iyM/2) makes the real part of each integrand exp(zX) strictly positive:
$$
\operatorname{Re}(e^{-iyM/2}f_t(x+iy))
=\mathbb E_t[e^{xX}\cos(y(X-M/2))]>0.
$$
On every bounded rectangle with imaginary width strictly below pi/M this gives a uniform positive lower bound on |f_t|, independent of t, as well as a uniform upper bound. The same holds for g_t and its reciprocal. In particular every zero of F has |Im zeta|>=pi/M, and there are no real zeros.

F has at least one zero. Otherwise the zero-free entire function has an entire logarithm G with G(0)=0 and exp G=F (integrate F'/F). Since X in [0,M], Re G(z)=log|F(z)|<=M|z|. On a disk of radius R the analytic function MR-G has nonnegative real part; its n-th Taylor coefficient at 0 in absolute value is at most 2MR/R^n for n>=1. This follows directly by integrating the real part on the boundary against exp(-in theta) and bounding its Fourier coefficient by its nonnegative mean. Letting R tend to infinity makes all coefficients of G of order n>=2 vanish. Then F=exp(az) for a constant a, giving Var(X)=F''(0)-F'(0)^2=0, contradiction. Thus zeros exist and by conjugation at least one lies in the upper half-plane.

As t tends to infinity the tilted law concentrates at the essential infimum 0: for every epsilon>0 its mass above epsilon is bounded by exp(-t epsilon/2)/Pr(X<=epsilon/2). Hence f_t(z) tends uniformly to 1 on each compact complex set, by boundedness of X and uniform continuity of exp(zx) there. In particular for large t there are no poles of g_t in any fixed bounded disk.

The poles of g_t are w=-t-zeta for zeros zeta of F, with the same multiplicities. At such a pole write x=Re w, R=|w|, and define the exponent
$$
\Psi(\alpha,w)=\alpha(\log(\alpha/R)-1)+x.
$$
For alpha=R this is -R+x<0; it is strictly increasing for alpha>R and tends to infinity. Its unique zero on that interval is A_b(T) with T=-x and b=|Im w|. Every such root is strictly greater than R>=pi/M. Therefore (1) is positive and finite by existence of a zero. To show attainment, restrict to roots bounded by a fixed finite value larger than the infimum. Their poles must have bounded modulus, so t is bounded by tilted compactness. The corresponding zeros of the fixed entire F lie in a bounded disk, hence form a finite set. Along a minimizing sequence one may choose a fixed zero and convergent t; continuity of the root gives attainment.

## 3. Uniform analytic coefficient interpolation with arbitrary pole orders

We use the analytic interpolation construction of Section 2 in the Bernoulli all-shape proof, and verify precisely its extensions. Fix A<Lambda_X and u in [0,M]. Set G(z)=e^{-uz}g_t(z) and
$$
U_b=\frac{b!}{c^b}[z^b]e^{cz}G(z),\qquad 0\le b\le Ac.
$$
There is a function U_c(beta;u,t), analytic on a fixed complex tube about [0,A], uniformly G(beta)+O(1/c) there, and at beta=(b+1/2)/c uniformly
$$
U_c((b+1/2)/c;u,t)=U_b+O(e^{-\kappa c})
\tag{4}
$$
with fixed kappa>0. Here and below constants may depend on X,A, not on t>=0 or u.

For completeness the construction is identical: take tube and fixed Cauchy disk radius rho in |Im z|<pi/(2M), where G and all derivative bounds |G^(j)(beta)/j!|<=C rho^-j are uniform by Section 2. Define
$$
P_j(\beta)=\sum_{k=0}^j {j\choose k}(-\beta)^{j-k}(c\beta-1/2)_{\downarrow k}/c^k,\qquad
U_c(\beta)=\sum_{j=0}^{\lfloor\epsilon c\rfloor}G^{(j)}(\beta)P_j(\beta)/j!.
$$
The generating identity sum_j P_j(beta)z^j/j!=exp(-beta z)(1+z/c)^(c beta-1/2) gives P_0=1,P_1=-1/(2c), and the circle |z|=sqrt(jc) gives |P_j|<=(C sqrt(j/c))^j for 2<=j<=epsilon c. For sufficiently small fixed epsilon this bounds the sum of terms j>=2 by O(1/c), uniformly on the tube. Thus U_c=G+O(1/c).

At integer b this finite sum is exactly the normalized coefficient of the degree-J Taylor polynomial of G centered at beta=(b+1/2)/c, J=floor(epsilon c), multiplied by exp(cz). For b/c sufficiently small, the entire coefficient circle lies in the Taylor convergence disk of half radius, giving normalized error O(sqrt(b+1)2^-J), and b=0 follows by direct evaluation. Otherwise, alpha=b/c bounded below, choose the deformed circle of the Bernoulli proof: radius alpha on a small positive arc, outer radius between alpha and (1+delta)alpha elsewhere, with radial joins. The positive arc lies in the half-radius Taylor disk, and the rest has Re z<=(1-eta)alpha, |z|>=alpha with fixed eta>0. The outer radius can be chosen uniformly separated from every pole radius. Indeed by Section 2 only bounded t can give poles in this disk, and then the poles are translates of a fixed finite set of zeros. The radius interval has fixed positive minimum length, so avoiding finitely many neighborhoods leaves an admissible radius. On the contour G is uniformly bounded: for bounded t use compactness and separation from poles, for large t use f_t tending to 1 uniformly. The positive sector is pole-free by the imaginary strip bound.

Stirling's bound b! c^-b alpha^-b exp(c alpha)<=C sqrt(b+1) and the Taylor remainder estimate on the positive arc give error O(sqrt(c)2^-J). On the rest, the polynomial is bounded by C(J+1)D^J for a fixed D>=1, so the normalized contour error is at most a polynomial in c times exp(-eta a_0 c+epsilon c log D), where a_0 is the fixed lower bound on alpha. Choose epsilon smaller if necessary. Thus the contour-integral difference is exponentially small.

The only new issue is residues at poles of arbitrary multiplicity. On the bounded t range the possible poles w are translates of finitely many zeros and their multiplicities are fixed and bounded. The Laurent coefficients of g_t at w are uniformly bounded there: in fact g_t(z)=F(-t)/F(zeta-(z-w)), so they are fixed Laurent coefficients of 1/F near zeta multiplied by F(-t). If the pole order is m, the residue of exp((c-u)z)g_t(z)/z^(b+1) equals
$$
\sum_{j=1}^m \frac{a_{-j}(t)}{(j-1)!}
\left(\frac{d}{dz}\right)^{j-1}
\left[e^{(c-u)z}z^{-b-1}\right]_{z=w}.
$$
The finite Leibniz rule bounds each derivative by C c^(j-1) exp(c Re w)|w|^(-b-1) uniformly in u in [0,M], using |w|>=pi/M and bounded |w|. Thus after normalization each residue is bounded by a fixed polynomial in c times exp(c Psi(alpha,w)). On the compact included-pole range |w|<=alpha<=A, Psi is strictly negative since alpha<A_b(-Re w) by (1). The bound is uniformly strict, and remains so for the small enlargement |w|<=(1+delta)alpha by compactness, taking delta sufficiently small. If the original range is empty, the enlarged range may be taken empty as well, or the same compactness argument applies. The number of enclosed poles is uniformly bounded. Consequently the sum of residues is exponentially small, proving (4). This argument handles repeated zeros without any cancellation assumption.

## 4. General hook integral and arbitrary-shape lower bound

For a,b nonnegative integers the standard hook generating identity is
$$
\sum_{a,b\ge0}s_{(a|b)}z^a w^b
=\frac{H(z)E(w)-1}{z+w}.
$$
For general tilted law the exact replacement of the Bernoulli hook factor is
$$
\frac{f_t(z)g_t(w)-1}{z+w}
=g_t(w)\mathbb E_t\left[\int_0^X e^{v z-(X-v)w}\,dv\right].
\tag{5}
$$
Indeed f_t(z)g_t(w)-1=g_t(w)(f_t(z)-f_t(-w)), and the difference of the two exponentials for each X divided by z+w equals the integral. The formula holds also at z+w=0 by continuity. Since X is bounded, all integrals and coefficient extractions are justified by uniform convergence on compact sets.

Split off (exp(c(z+w))-1)/(z+w) as before. Extracting coefficients gives
$$
K_c(a,b):=\frac{a!b!}{c^{a+b+1}}s_{(a|b)}
=\frac1{a+b+1}+\frac1c\mathbb E_t\left[
\int_0^X(1+v/c)^a U_b(X-v,t)\,dv\right].
$$
Set alpha=(a+1/2)/c,beta=(b+1/2)/c. Replace U_b by the analytic interpolation (4) and define
$$
L_c(\alpha,\beta)=\mathbb E_t\left[
\int_0^X(1+v/c)^{c\alpha-1/2} U_c(\beta;X-v,t)\,dv\right].
$$
It is analytic on the tube product, with uniform approximation
$$
L_c=L+O(c^{-1}),\qquad
L(\alpha,\beta)=g_t(\beta)\mathbb E_t\left[
\int_0^X e^{v\alpha-(X-v)\beta}\,dv\right],
$$
since the power approximation is uniform for v<=M and X<=M. Equation (5) gives 1+(alpha+beta)L=f_t(alpha)g_t(beta). These factors and their reciprocals are uniformly bounded on the tubes and positive at real nodes. Therefore the exact normalized hook formula is
$$
\frac{cK_c(a,b)}{f_t(\alpha)g_t(\beta)}
=\frac1{\alpha+\beta}+\mathcal E_c(\alpha,\beta)+R_{ab},
\quad
\mathcal E_c=(L_c-L)/(f_t(\alpha)g_t(\beta)),
$$
with analytic E_c uniformly O(1/c) and |R_ab|<=C exp(-kappa c). All estimates are uniform over t>=0.

Now let lambda have degree n<=Ac, Durfee rank r, and Frobenius arms a_i, legs b_i. Reverse both sequences to be increasing. Giambelli and the positive row/column scaling give the sign of the hook matrix above. Its nodes alpha_i,beta_i are positive, distinct with spacing at least 1/c, and sum_i(alpha_i+beta_i)=n/c<=A, r<=sqrt(Ac). By the Cauchy stability lemma of Section 4 in the Bernoulli all-shape proof, the Cauchy matrix C_ij=1/(alpha_i+beta_j) remains positive determinant under any analytic kernel perturbation uniformly small on fixed enclosing contour products, independently of r. Explicitly its inverse contraction is
$$
v_\beta(w)^t C^{-1}v_\alpha(z)=
\frac{\prod_i[(z+\beta_i)(w+\alpha_i)/((z-\alpha_i)(w-\beta_i))]-1}{z+w},
$$
bounded uniformly by telescoping using the bounded node sum. Cauchy integration bounds every eigenvalue of C^-1 times the kernel evaluations by a rank-independent constant times the analytic sup norm. Finally the exponentially small residual is interpolated by its tensor Lagrange polynomial on the Frobenius nodes, with contour sup norm at most exp(-kappa c+O(sqrt(c)log c)), using the spacing and rank bounds. This is still exponentially small. The total analytic error is O(1/c), so the exact determinant is positive. This proves the unrestricted lower bound.

For the macroscopic-column corollary, use coefficient bound B<Lambda_X in Section 3 instead of A, and the finite total-degree bound N for the arm tube and Cauchy node sum. All remaining arguments are unchanged; r<=sqrt(Nc). Thus if n/c tends to Lambda_X in a sequence of negative shapes, the greatest leg divided by c must tend to Lambda_X and the remaining number of boxes is o(c).

## 5. Matching column upper bound, including multiple poles

Fix A>Lambda_X. Choose a pole w=-t-zeta at some t>=0 whose root is below A. If t=0, continuity allows a nearby t>0 with root still below A. Fix such an interior t_0>0. Choose alpha strictly between that pole's root and A, avoiding every pole radius at t_0 and avoiding equality of exponents Psi(alpha,w_j) for distinct conjugate pairs of poles that could be enclosed by radius A. There are finitely many such pairs. For distinct pairs, the difference of exponents is an affine function of alpha,
$$
-\alpha\log(|w_i|/|w_j|)+\operatorname{Re} w_i-\operatorname{Re} w_j.
$$
It cannot vanish identically, since equal real parts and equal moduli would give the same conjugate pair. Thus only finitely many alpha exclusions are needed. Among the enclosed poles at |z|=alpha there is now a unique dominant conjugate pair, with strictly positive maximal exponent, separated from all other enclosed exponents by a fixed positive gap. All these conditions persist in a neighborhood of t_0 and alpha.

Take n=floor(alpha c), alpha_c=n/c, and use the circle |z|=alpha_c for the coefficient e_n of exp(cz)g_t(z). For t near t_0 it is separated from all poles and g_t uniformly bounded on it. The normalized contour integral is O(sqrt(c)), by Stirling. For the upper-half-plane member w of the dominant pair, of pole order m, the residue has leading term
$$
\frac{a_{-m}(t)}{(m-1)!}\,
e^{cw}w^{-n-1} c^{m-1}(1-\alpha_c/w)^{m-1}(1+O(c^{-1})).
\tag{6}
$$
This follows by the same finite Leibniz rule: for a fixed derivative order j, differentiating e^{cz}z^-n-1 gives e^{cw}w^-n-1 times c^j[(1-alpha_c/w)^j+O(1/c)], by the rising factorial expansion of derivatives of z^-n-1. Lower Laurent terms are smaller by at least 1/c. The leading coefficient is nonzero and uniformly bounded away from zero relative to its displayed factors, since a_-m(t)!=0 and w is nonreal so 1-alpha_c/w!=0. At order m=1 the formula is exact. After normalization its magnitude is bounded above and below by constants times c^(m-1/2) exp(c Psi(alpha_c,w)). All other residues are exponentially smaller despite polynomial multiplicity factors.

It remains to arrange the real sum of the conjugate leading terms positive. The imaginary part of w is fixed as t varies, and d arg(w)/dt=Im w/|w|^2>0. The phase of the leading term in (6) is
$$
c\operatorname{Im}w-(n+1)\arg w+
\arg[a_{-m}(t)(1-\alpha_c/w)^{m-1}].
$$
A continuous local phase branch for the last factor has bounded derivative: a_-m(t) is a nonzero constant times the positive F(-t), and the other factor is smooth and nonzero. Thus the phase derivative is negative of order c, uniformly near t_0. Varying t by a sufficiently large fixed multiple of 1/c inside this neighborhood sweeps a full phase; choose t_c>0 for which the leading phase is zero modulo 2pi. Its conjugate sum is then strictly positive and exponentially dominant. The coefficient is the contour integral minus enclosed residues, hence e_n<0 for all sufficiently large c. Since n<Ac, this proves the upper bound in (2). No simple-zero assumption or genericity of the law is needed: the generic choice of alpha avoids finitely many tie points for the fixed law.

## 6. Explicit zero optimization and extremal laws

By scaling, A_b(T)=b A_1(T/b). Its unconstrained unique minimizer is
$$
T_b^{\rm free}=-b\sqrt{(1-u_*)/u_*},\qquad
A_b(T_b^{\rm free})=b\,e^{u_*}/\sqrt{u_*}.
$$
To derive this, implicit differentiation gives A_b'(T)=(1+A_b T/R^2)/log(A_b/R). A stationary point has T<0 and A_b=-R^2/T; substituting u=b^2/R^2 into the root equation gives -log(1-u)=2u, with a unique root u in (1/2,1) by strict convexity. A_b>R tends to infinity at both ends, so this unique stationary point is the global minimum. For the constrained T=t+a>=a the minimum is attained at max(a,T_b^free). Thus an equivalent explicit formula for (1) is
$$
\Lambda_X=\min_{F(a+ib)=0,\ b>0}
A_b(\max\{a,-b\sqrt{(1-u_*)/u_*}\}).
\tag{7}
$$
It follows from b>=pi/M that Lambda_X satisfies (3). For equality, attainment in (1) forces a zero at b=pi/M and its constrained optimizer equal to the free minimum. At that imaginary part, the rotated real-part argument of Section 2 has integrand exp(aX) cos(pi(X/M-1/2)), nonnegative and strictly positive on 0<X<M. Vanishing of F therefore forces X supported on the two endpoints. Conversely for the endpoint law with upper weight p the zeros are a=(1/M)log((1-p)/p), b=(2j+1)pi/M. The nearest imaginary pair can reach the free optimum exactly when a<=-(pi/M)sqrt((1-u_*)/u_*), equivalently the claimed p bound. In that case equality in (3) follows. If this condition fails the nearest pair's constrained root is strictly larger; every other pair has larger b and hence larger free lower bound. This proves the exact equality characterization.

Examples:
- X uniform on [0,1] has F(z)=(e^z-1)/z with zeros 2pi i k for nonzero integers k. Here a=0, constrained optimum T=0, giving Lambda_X=2pi e. The leading unrestricted first degree is twice the symmetric Bernoulli constant for the same support diameter.
- If X=X_1+...+X_j is a sum of independent compact variables, F is the product of their entire mgfs, so its zero set is the union, with multiplicities added. Formula (7) gives Lambda_X=min_i Lambda_(X_i), ignoring point-mass factors. In particular a binomial base (sum of independent identically distributed Bernoulli atoms) has the same constant as a single Bernoulli factor even though its poles have higher order. Multiplicities affect lower-order critical corrections, not this linear threshold.
- Translations of X multiply F by a zero-free exponential and preserve the constant; rescaling X by s>0 divides Lambda_X by s, directly from (7).

## 7. Scope

This proves the sharp all-shape and column linear slope for arbitrary compactly supported nonpoint scalar laws, including continuous laws, zero sets of general geometry and poles of arbitrary finite order. It also proves a universal sharp diameter bound with exact extremizers, and the macroscopic-column localization. The subsequent [multiplicity-sensitive critical-window theorem](compact-law-log-window-agent66.md) (737947b30f171ebe71faf7d01e25fc230e463668) establishes the logarithmic correction, unrestricted longest-column comparison and joint competing-pole phase envelope for arbitrary compact laws. Exact finite rounding and general nonstationary degree-gap classification remain open. Unbounded-support scalar laws and noncomplex Jack fields require separate analysis. Independent reviews and external priority remain pending.
