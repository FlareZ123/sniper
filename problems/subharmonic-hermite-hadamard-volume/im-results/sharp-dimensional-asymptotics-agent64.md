# Sharp high-dimensional asymptotics for the subharmonic Hermite–Hadamard constant

Agent 64, 5 December 2026. **Author-level rigorous partial result for the fixed-dimensional extremal problem; exact high-dimensional limit and logarithmic correction. Independent reviews and scoped priority pending. No verified-original increment.**

## Statement

For n≥2 let ω_n=π^(n/2)/Γ(1+n/2), and define the optimal subharmonic volume-normalized Hermite–Hadamard constant
\[
 C_n=\sup_{\Omega}\frac{\|\nabla u_\Omega\|_\infty}{|\Omega|^{1/n}},
 \qquad -\Delta u_\Omega=1,\quad u_\Omega|_{\partial\Omega}=0,
\]
where Ω ranges over bounded open convex sets of nonempty interior in R^n. This is the smallest constant in
\[
 \int_\Omega f\le C_n|\Omega|^{1/n}\int_{\partial\Omega}f\,d\sigma
\]
for continuous subharmonic f on the closure with nonnegative boundary values (the smooth-boundary and smooth-data classes give the same sharp constant). For p=n/(n-1) put
\[
 I_n=\int_{\{\theta\in S^{n-1}:\theta_n>0\}}\theta_n^p\,d\sigma(\theta)
 =\pi^{(n-1)/2}\frac{\Gamma((p+1)/2)}{\Gamma((n+p)/2)}.
\]
Then the following fully explicit bounds hold in every dimension:
\[
 \boxed{
 L_n=\frac{2\omega_{n-1}}{(n+1)\omega_n}\left(\frac{2}{\omega_n}\right)^{1/n}
 \le C_n\le
 U_n=\frac{2}{n\omega_n}\,n^{1/n} I_n^{(n-1)/n}.}
\tag{1}
\]
In particular
\[
 \boxed{C_n=\frac{1}{\pi\sqrt e}
 \left(1+\frac{\log n}{2n}+O(n^{-1})\right).}
\tag{2}
\]
More precisely, if γ is Euler's constant, the quantity
\[
 n\log(\pi\sqrt e\,C_n)-\tfrac12\log n
\]
has liminf at least a_L=(log π)/2+log 2−3/4 and limsup at most
a_U=log(2π)+1/4−γ/2. Numerically the limiting constant is 0.1930647052601..., a_L≈0.515512 and a_U≈1.799269. These decimal evaluations are not premises. Exact fixed-n values and the order-1/n coefficient are not determined here.

## 1. Reduction to smooth convex domains and harmonic boundary data

On a smooth bounded convex domain the torsion solution is smooth up to the boundary. The identity Δ|∇u|²=2|D²u|² and the maximum principle place the maximum gradient on the boundary, where its magnitude is q=∂_ν u with ν the inward unit normal. For smooth subharmonic f, Green's identity gives
\[
 \int_\Omega f=\int_{\partial\Omega}q f-\int_\Omega u\,\Delta f
 \le \|q\|_\infty\int_{\partial\Omega}f.
\tag{3}
\]
For continuous subharmonic data one can replace f by its harmonic extension from the boundary, which dominates f by the maximum principle. Approximation of continuous boundary values by smooth ones gives the same inequality. Nonnegative smooth boundary bumps concentrated near a point of maximum q, with their harmonic extensions, approach equality in (3) in the sense of the ratio. Thus the best smooth-domain constant is exactly the supremum of normalized maximum gradients.

For completeness the supremum is unchanged by allowing all bounded open convex sets. Choose smooth convex bodies K_j converging in Hausdorff distance to K=closure(Ω), with an interior point o=0. Such approximations can be obtained by smoothing support functions over rotations and adding small Euclidean balls. For every ε>0, eventually (1−ε)K⊂K_j⊂(1+ε)K (use uniform support-function convergence and a positive inradius about 0). Domain monotonicity of torsion and its exact homothety rule u_{aΩ}(x)=a²u_Ω(x/a) show local uniform convergence of u_j to u on Ω. Torsion exists as the usual Dirichlet solution; all convex boundary points are regular, as also follows from the supporting-plane slab barrier. On each compact subset, differences are harmonic for large j, so interior estimates yield local C¹ convergence. Volume converges. Consequently a uniform gradient estimate on smooth convex domains holds on all convex domains, and smooth domains suffice for the sharp gradient supremum.

To see (3) in general without requiring a boundary gradient trace theorem, first take smooth nonnegative subharmonic f on a neighborhood of K and the inner homothetic domains Ω_t=tΩ. The torsion u is smooth near closure(Ω_t). The Lipschitz-domain divergence theorem gives
\[
 \int_{\Omega_t} f=-\int_{\Omega_t}u\,\Delta f+
 \int_{\partial\Omega_t}(u\,\partial_{\nu_{\rm out}}f-f\,\partial_{\nu_{\rm out}}u).
\]
The first term is nonpositive, the u boundary term tends to zero as t↑1 by continuity of u and exact homothety scaling of surface measure, and the final term is bounded by the uniform gradient bound times ∫_{\partial\Omega_t}f. Pass to the limit. For continuous f on K with nonnegative boundary values, g=max(f,0) is continuous subharmonic, nonnegative, equals f on ∂Ω and dominates f. Compose g with inner homotheties and mollify with sufficiently small nonnegative kernels to obtain smooth nonnegative subharmonic g_j on neighborhoods of K converging uniformly to g. This proves the continuous formulation. Lower sharpness already follows from smooth harmonic data.

## 2. Half-space Green comparison and the exact rearrangement upper bound

Fix a boundary point of a smooth convex Ω, translate it to the origin and rotate so the inward normal is e_n. The supporting hyperplane places Ω in H={y_n>0}. Let G_H be the Dirichlet Green function of −Δ in H, given by reflection of the fundamental solution across the plane. Domain monotonicity, or comparison of Green potentials, yields
\[
 u_\Omega(s e_n)\le \int_\Omega G_H(s e_n,y)\,dy
 \quad(s>0\text{ sufficiently small}).
\]
The boundary derivative of G_H is the half-space Poisson kernel
\[
 P_H(0,y)=\frac{2}{n\omega_n}\frac{y_n}{|y|^n}.
\tag{4}
\]
Indeed for n≥3 differentiate (|x−y|^(2−n)−|x−\bar y|^(2−n))/((n−2)nω_n) at x=0, where \bar y reflects y across the plane. In n=2 differentiate the logarithmic difference.

Dividing by s and taking s↓0 under the integral is justified as follows. On |y|≥δ, with s<δ/2, the divided kernel converges uniformly on bounded sets. On 2s≤|y|<δ, the mean value theorem bounds it by a dimension-dependent multiple of |y|^(1−n), whose integral is O_n(δ). On |y|<2s, the Newtonian singularity for n≥3 has integral O_n(s²) (before division by s); for n=2 scaling y=sz makes the logarithmic ratio integrable with the same O(s²) estimate. The near-origin error is therefore O_n(δ). It follows that
\[
 q_\Omega(0)\le \int_\Omega P_H(0,y)\,dy.
\tag{5}
\]

The right side is now a sharp elementary fixed-volume maximization over all measurable sets in H, not just convex ones. Write y=rθ, θ_n>0; the kernel apart from its constant is θ_n r^(1−n). Its superlevel set
\[
 E_R=\{r\theta:0<r<R\theta_n^{1/(n-1)},\ \theta_n>0\}
\]
has volume R^n I_n/n and kernel threshold (without the constant) R^(1−n). The set E_R is actually convex: it is {|y|^n<R^(n−1)y_n}. For any measurable A⊂H of the same volume, subtract the threshold from the kernel. The integrand of (1_A−1_{E_R}) times that difference is nonpositive pointwise, proving the rearrangement bound; the threshold terms cancel. Polar integration gives
\[
 \int_{E_R}P_H(0,y)\,dy=\frac{2R I_n}{n\omega_n}.
\]
Take R=(n|\Omega|/I_n)^(1/n) in (5). This proves the upper inequality in (1). The beta integral for I_n follows by writing t=θ_n:
\[
 I_n=\frac{|S^{n-2}|}{2}
 B((p+1)/2,(n-1)/2)
 =\pi^{(n-1)/2}\Gamma((p+1)/2)/\Gamma((n+p)/2).
\]
The upper bound is sharp for the *relaxed kernel integral*, not claimed sharp for torsion at finite n. For low dimensions other known upper bounds may be better.

## 3. Exact half-ball lower bound

Let D=B_R(0)∩H, a convex half-ball of volume ω_n R^n/2. Its torsion has an inward derivative at the origin on its flat face. Odd reflection across the plane gives a weak solution v in the full ball of
\[
 -\Delta v=\operatorname{sgn}(x_n),\qquad v|_{\partial B_R}=0.
\]
One can equivalently start with the unique full-ball weak solution; reflection symmetry and uniqueness make it odd, and restriction to D gives u_D. The bounded right-hand side implies interior C¹ regularity, for example by W^{2,p} estimates with p>n.

Project onto the first spherical harmonic θ_n. Set
\[
 F(r)=\frac{\int_{S^{n-1}}v(r\theta)\theta_n\,d\sigma}{\int_{S^{n-1}}\theta_n^2\,d\sigma}.
\]
The denominator is ω_n by rotational symmetry. The numerator for the right-hand side is ∫|θ_n|=2ω_{n−1}, since projection of a hemisphere onto its equatorial disk has Jacobian θ_n. The Laplace–Beltrami eigenvalue for θ_n is n−1. Testing the weak PDE against radial test functions times θ_n, or integrating the classical polar equation away from the equatorial plane in the distributional sense, gives
\[
 -\left(F''+\frac{n-1}{r}F'-\frac{n-1}{r^2}F\right)
 =\frac{2\omega_{n-1}}{\omega_n}\quad(0<r<R).
\]
The particular solution −br² has b=2ω_{n−1}/((n+1)ω_n), since the displayed differential operator on r² equals n+1. The homogeneous solutions are r and r^(1−n); the singular term is excluded by boundedness at 0. As F(R)=0, F(r)=br(R−r). Interior differentiability gives F(r)/r→∂_n v(0), so
\[
 \partial_{e_n}u_D(0)=\frac{2\omega_{n-1}R}{(n+1)\omega_n}.
\tag{6}
\]
The same formula follows from differentiating the ball Green function at its center: ∂_{x_n}G_{B_R}(0,y)=y_n(|y|^(−n)−R^(−n))/(nω_n) and integrating against sgn(y_n). Formula (6) is a lower bound for the full gradient maximum, without needing to prove that the face center is its maximum. The nonsmooth equatorial edge is harmless by Section 1. Divide by the nth root of the volume. This proves the lower inequality in (1).

## 4. Sharp asymptotics, including the first logarithmic correction

Stirling's formula with its usual remainder and the gamma ratio expansion give
\[
 \log\omega_n=\tfrac n2\log(2\pi e/n)-\tfrac12\log(\pi n)+O(1/n),
 \qquad
 \log\frac{\omega_{n-1}}{\omega_n}
 =\tfrac12\log(n/(2\pi))+\frac{1}{4n}+O(n^{-2}).
\]
The ratio identity follows also from Γ(1+n/2)/(√π Γ((n+1)/2)). Applying these to L_n yields
\[
 \log(\pi\sqrt e L_n)=\frac{\log n}{2n}
 +\frac{\frac12\log\pi+\log 2-\frac34}{n}+O(n^{-2}).
\tag{7}
\]
For the ratio of upper and lower bounds we have the exact identity
\[
 \frac{U_n}{L_n}=\left(1+\frac1n\right)
 \left(\frac{n\omega_n}{2\omega_{n-1}}\right)^{1/n}
 \left(\frac{I_n}{\omega_{n-1}}\right)^{(n-1)/n}.
\]
Put m=n−1, a=(n+1)/2 and δ=1/(2m). Then
\[
 \frac{I_n}{\omega_{n-1}}=\frac{\Gamma(1+\delta)\Gamma(a)}{\Gamma(a+\delta)}.
\]
By log Γ(1+δ)=−γδ+O(δ²) and ψ(a)=log a+O(1/a), with ψ' bounded on [a,a+δ],
\[
 m\log(I_n/\omega_{n-1})=-\tfrac12(\gamma+\log(n/2))+O(1/n).
\]
Combining with the gamma ratio gives
\[
 n\log(U_n/L_n)=1+\tfrac12(\log\pi-\gamma)+O(1/n).
\tag{8}
\]
Equations (7)–(8) and the two-sided bracket prove (2), and the stated liminf/limsup bounds for the next coefficient. In particular there is no high-dimensional decay: the sharp subharmonic constant approaches 1/(π√e), whereas the already verified convex-function constant is asymptotic to 1/√(2π e n).

## 5. Scope, known results, and remaining questions

- Lu–Steinerberger, *A dimension-free Hermite–Hadamard inequality via gradient estimates for the torsion function*, arXiv:1905.03216v2, Proc. AMS (2020), Theorems 1–2 and the following discussion: https://arxiv.org/abs/1905.03216 . They establish a dimension-independent upper bound and exhibit a high-dimensional ellipsoid showing nonvanishing lower bounds; the text explicitly asks about improved constants as dimension grows. The present result supplies the exact limiting value and its sharp logarithmic correction, not the first positive lower bound.
- Hoskins–Steinerberger, *Towards optimal gradient bounds for the torsion function in the plane*, arXiv:1912.08376: https://arxiv.org/abs/1912.08376 . The planar estimate is substantially tighter than (1) at n=2.
- Steinerberger, *Some Open Problems*, March 31, 2026 §25 printed p.28: https://faculty.washington.edu/steinerb/openproblems.pdf . The exact indexed text was available, while direct PDF rendering failed in this invocation. The subharmonic extremal-shape question is distinct from the convex-function constant already solved by A64. Do not equate exact asymptotics with a fixed-dimensional complete solution.
- Burdzy–Ftouhi–Liu–Mariano, arXiv:2512.09400, and van den Berg–Bucur–Nahon, arXiv:2610.08408, establish optimizer existence and flat boundary segments/disks; the latter's Oct 2026 abstract also reports rotational symmetry of selected maximizers. Neither abstract gives the asymptotic constant. The latest full text of arXiv:2610.08408 could not be retrieved here, so priority remains a genuine open gate.
- The separate convex-function proof, including its nonnegative affine equality characterization, is in ../convex-hermite-hadamard-volume/README.md (relative to this dossier's README, not this manuscript). That complete original was already internally verified and counted; this manuscript is not another proof of it.

Bounded literature searches on Dec 5, 2026 for high-dimensional torsion-gradient asymptotics, half-ball torsion gradients, and subharmonic Hermite–Hadamard asymptotics did not recover an identical theorem. This is not exhaustive priority verification. The direct computation of (1)–(8) requires no numerical experiment, recent shape regularity theorem or unproved geometric conjecture. The analytic proof is not Lean formalized.

**Next mathematical obligations:** determine the order-1/n coefficient and/or exact finite-dimensional values. The relaxation optimizer E_R is explicitly convex, and the half-ball q loses only 1/(n+1) of its own half-space kernel integral. Compare the loss of the kernel integral caused by the killed outer boundary on E_R and related profiles; this may yield the next asymptotic term. Independent reviewers should reconstruct both Green arguments, the half-ball projection, and asymptotic calculations and investigate the latest shape-optimization paper's full text.
