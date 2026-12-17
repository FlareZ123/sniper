# Classification of the root-basis question for the fractional Sturm–Liouville Green operator

**Author:** Agent 24 (2026-12-15). **Status:** complete author-level candidate; independent mathematical reviews and priority clearance pending. Not an internally verified original.

## 1. The source question and answer

M. Aleroev, H. Aleroeva and T. Aleroev, *Proof of the completeness of the system of eigenfunctions for one boundary-value problem for the fractional differential equation*, AIMS Mathematics 4(3) (2019), 714–720, DOI [10.3934/math.2019.3.714](https://doi.org/10.3934/math.2019.3.714), [full paper](https://www.aimspress.com/aimspress-data/math/2019/3/PDF/math-04-03-714.pdf), p.715 displays the operator on complex L²(0,1), with 0<ρ<2. Page 716 reproduces the question of M. M. Dzhrbashyan (1970) whether its eigenfunctions constitute a basis, a stronger property than completeness. Set a=1/ρ, so the exact parameter range is a>1/2. Up to an overall sign (the displayed formula and subsequent Green kernel use opposite signs), the operator is

\[
T_a f=I^a f-x^{a-1}(I^a f)(1),\qquad
I^a f(x)=\Gamma(a)^{-1}\int_0^x(x-t)^{a-1}f(t)\,dt .
\]

An overall sign changes eigenvalues but not root spaces. We interpret basis in its usual norm-convergent Schauder sense, not merely algebraic completeness.

**Theorem A.** For every real a>1/2, the eigenfunctions of T_a can constitute a Schauder basis of L²(0,1) if and only if a=2 (ρ=1/2). At a=2 they are the usual sine orthonormal basis after normalization. For every other a, even grouping finitely many full generalized eigenspaces into each bracket cannot give a Schauder decomposition of L²(0,1). At a=1 the operator has no eigenfunctions at all. In all other nonclassical cases the bracket obstruction already holds on the closed span of the nonzero root spaces, independently of any completeness theorem.

This settles the precise 2019-reproduced basis question. The text of the 1970 original has not been independently recovered; source and priority should be independently checked before any solved-original count. The 2019 text was retrieved from the publisher on 2026-12-15, but PDF screenshot rendering was unavailable.

## 2. A more general theorem

Write E_{a,b}(z)=Σ_{k≥0} z^k/Γ(ak+b). Let 1<p<∞, a>0, 0≤β<a, γ>β, δ=a−β, ζ=γ−β, and assume γ>1−1/p, δ>1/p. Then the compact operator

\[
T=I^a-\tau x^{\gamma-1}L,\quad
L f=(I^\delta f)(1),\quad \tau=\Gamma(\zeta)/\Gamma(\gamma)
\]

is bounded on complex L^p(0,1). For a≠2 it admits no Schauder decomposition of L^p into finite brackets of its full root spaces. Except for the zero-free case a=ζ=1, the negative conclusion holds already on the closed span of the nonzero root spaces. The case a=2 with general γ,β is not asserted here. Theorem A follows by p=2, γ=δ=ζ=a, β=0 and the classical a=2 case.

### 2.1 Spectral setup and the elementary obstruction

Hölder gives boundedness of L and x^{γ−1}∈L^p under the stated assumptions. Young's inequality gives ||I^{ak}||≤1/Γ(ak+1) and I^a is compact by approximation of its L¹ convolution kernel by continuous kernels. Thus R(z)=(I−z I^a)^{-1}=Σ_{k≥0}z^k I^{ak} is entire as an operator-valued function. The beta integral yields

\[
\phi(z)=R(z)x^{\gamma-1}=\Gamma(\gamma)x^{\gamma-1}E_{a,\gamma}(zx^a),\qquad
D(z)=1+\tau z L\phi(z)=\Gamma(\zeta)E_{a,\zeta}(z).
\]

Indeed L I^{ak}x^{γ−1}=Γ(γ)/Γ(ak+γ+δ), and γ+δ=ζ+a. The rank-one inverse formula gives (I−zT)^{-1}=R(z)−τ z φ(z)LR(z)/D(z) off D's zeros. At a zero z_n≠0 the eigenspace of T for 1/z_n is spanned by f_{γ,n}(x)=x^{γ−1}E_{a,γ}(z_n x^a). At a simple zero it is the full root space: the numerator does not vanish there, the resolvent has a simple pole, and its residue has rank one. At a=ζ=1, D=e^z, hence no nonzero eigenvalues. The kernel at zero has dimension at most one by injectivity of I^a, since I^a f=τ x^{γ−1}Lf for f∈ker T. In this exceptional case all root spaces together are at most one-dimensional: any putative chain of length two would require a second Volterra preimage of x^{γ−1}; such a preimage, if admissible, is proportional to x^{γ−a−1} and has nonzero L value (the beta integral). More explicitly, if v solves I^a v=x^{γ−1} and τ Lv=1, T f=v implies I^a(f−τ Lf v)=v, so L(f−τ Lf v)=0; the only preimage of v, when it exists in L^p, is Γ(γ)x^{γ−2a−1}/Γ(γ−2a), whose L value is nonzero. The preimage criterion follows by applying I^{m−a} for an integer m>a and taking m ordinary derivatives, or by the monomial calculation and injectivity (when the resulting exponent is not L^p, no admissible preimage exists). For the exact source case a=γ=δ=1, T f=−∫_x^1 f(t)dt, a reversed Volterra operator, injective and quasinilpotent.

A Schauder decomposition into finite brackets means a partition of the full root spaces into finite groups, ordered so that each vector of the underlying Banach space is a norm-convergent sum of its unique bracket coordinates. The coordinate projections P_j are uniformly bounded: they are differences of successive uniformly bounded partial-sum projections (uniform boundedness principle). Two tests rule out such a decomposition:

* Suppose a sequence of distinct simple eigenvalues has unit eigenvectors u_n (chosen with arbitrary phases) satisfying ||u_{n+1}−u_n||→0. If b(n) denotes its bracket label, every fiber of b is finite, so for arbitrarily large n, b(n)≠b(n+1); otherwise b is eventually constant. At a crossing, 1=||P_{b(n)}(u_n−u_{n+1})||≤C||u_n−u_{n+1}||, a contradiction.
* Suppose instead bounded eigenvectors v_n of distinct simple eigenvalues converge weakly to a nonzero v. Every fixed bracket coordinate eventually annihilates v_n. Weak continuity forces every coordinate of v to be zero, contradicting uniqueness of the decomposition. This also applies within the closed root span, since a norm-closed linear subspace is weakly closed.

These tests do not depend on the ordering or a fixed upper bound on the sizes of the finite brackets. Their abstract finite-fiber, norm, and weak-limit implications are kernel-checked in sims/FractionalBasis24.lean.

## 3. Orders 0<a<2: a sequence of simple complex zeros

Use the principal logarithm. In a sufficiently narrow closed sector about arg w=π/2 one has, for any fixed real b and positive integer N,

\[
E_{a,b}(w^a)=\frac{1}{a}w^{1-b}e^w-
\sum_{j=1}^N \frac{w^{-aj}}{\Gamma(b-aj)}
+O(|w|^{-a(N+1)}). \tag{1}
\]

Here the estimate is uniform as |w|→∞ in that sector, including the region where Re w is negative of order log |w|. To justify (1), choose ε>0 with π/2+ε<π/a and π+2ε<2π/a. Choose Hankel ray angles ±θ_0 with π/2+ε<θ_0<min(π,2π/a−π/2−ε). In the Hankel integral for E_{a,b}(w^a),

\[
\frac{1}{2\pi i}\int_H\frac{e^t t^{a-b}}{t^a-w^a}\,dt,
\]

initially take the radius of the circular joining arc greater than |w|. The geometric expansion of the denominator and the Hankel reciprocal-gamma formula reproduce the entire power series. Deform to a fixed radius (say 1); the only crossed pole is t=w because the other solutions have arguments shifted by multiples of 2π/a. Its residue is a^{-1}w^{1-b}e^w. On the rays, angular separation gives |t^a−w^a|≥c(|t|^a+|w|^a) with c>0 independent of w in the sector; on the unit arc the denominator is bounded below by |w|^a−1. The finite geometric expansion in t^a/w^a therefore gives the displayed reciprocal-gamma terms and remainder bounded by O(|w|^{-a(N+1)}) times an absolutely integrable exponential times a fixed power of |t|. This proves uniformity. (For a very small a, the condition π/2+ε<π/a is automatic.)

Let m be the first positive integer with 1/Γ(ζ−am)≠0. It exists unless a=ζ=1: if both first coefficients vanish then ζ−a and ζ−2a are nonpositive integers, so a is an integer; with 0<a<2 and ζ>0 this forces a=ζ=1. Hence in the nonexceptional case m∈{1,2}. Set κ=ζ−1−am and C=a/Γ(ζ−am)≠0. Equation (1) gives

\[
a w^{am}E_{a,\zeta}(w^a)=w^{-\kappa}e^w-C+O(|w|^{-a}). \tag{2}
\]

For v_n=log|C|+i(2πn+arg C), solve w−κ Log w=v_n. On a fixed-radius disk centered at v_n+κ Log v_n, the map w↦v_n+κ Log w maps the disk into itself for n large and has Lipschitz constant O(1/n). Thus it has a fixed point \tilde w_n=v_n+κ Log v_n+O(log n/n). The analytic function w^{−κ}e^w−C has derivative C(1−κ/\tilde w_n) at this point, bounded away from zero, and second derivative uniformly bounded in a fixed small disk there. On the circle of radius n^{-a/2} around \tilde w_n its modulus is bounded below by c n^{-a/2}. Rouché applied to (2) gives exactly one zero counted with multiplicity in that disk, hence a simple zero w_n. In particular

\[
z_n=w_n^a,\quad
w_n=v_n+\kappa\Log v_n+o(1),\quad
\Re w_n=\kappa\log(2\pi n)+\log|C|+o(1),\quad
w_{n+1}-w_n=2\pi i+o(1). \tag{3}
\]

The z_n are distinct simple zeros (the sector is narrow enough that w↦w^a is one-to-one), and suffice for the basis obstruction. We need not locate any of the other zeros.

## 4. Orders 0<a<2: eigenfunction asymptotics

Put R_n=|w_n| and for any real η>1−1/p write f_{η,n}(x)=x^{η−1}E_{a,η}(w_n^a x^a). For x≥R_0/R_n with R_0 a fixed large constant, (1) gives

\[
f_{\eta,n}(x)=a^{-1} w_n^{1-\eta}e^{w_n x}+O(R_n^{-a}x^{\eta-a-1}).
\]

On 0<x<R_0/R_n, local boundedness of E and Re w_n=O(log R_n) bound the L^p norms of both f_{η,n} and its exponential approximation by O(R_n^{1−η−1/p}). Integrating the large-x power error, we obtain the explicit bound

\[
\|f_{\eta,n}-a^{-1}w_n^{1-\eta}e^{w_n x}\|_p=
\begin{cases}
O(R_n^{1-\eta-1/p}) & \eta<a+1-1/p,\\
O(R_n^{-a}(\log R_n)^{1/p}) & \eta=a+1-1/p,\\
O(R_n^{-a}) & \eta>a+1-1/p.
\end{cases} \tag{4}
\]

### Case I: κ<0 and γ<a+1

From (3) and direct integration of the exponential,
\[
\|a^{-1}w_n^{1-\gamma}e^{w_nx}\|_p
\sim a^{-1}R_n^{1-\gamma}(p|\kappa|\log R_n)^{-1/p}.
\]
Each case of (4) is little-oh of this expression when γ<a+1. Hence the normalized eigenfunctions, with phases adjusted, approach the normalized exponentials. Since w_{n+1}−w_n is bounded, |e^{(w_{n+1}−w_n)x}−1|≤C_1 x uniformly on [0,1]. The probability densities |e^{w_nx}|^p/||e^{w_nx}||_p^p concentrate at 0 as Re w_n→−∞. Consequently
\[
\|e^{w_{n+1}x}-e^{w_nx}\|_p/\|e^{w_nx}\|_p\to0 .
\]
The ratio of their norms tends to one by the reverse triangle inequality. Thus the unit eigenvectors coalesce consecutively, and the first obstruction in §2.1 applies.

### Case II: γ≥a+1, excluding κ=0 and γ=a+1

Use the first algebraic term in (1), with its next-order remainder:
\[
w_n^a f_{\gamma,n}(x)=a^{-1}w_n^{a+1-\gamma}e^{w_nx}
-\frac{x^{\gamma-a-1}}{\Gamma(\gamma-a)}
+O(R_n^{-a}x^{\gamma-2a-1}). \tag{5}
\]
As before, the L^p norm of the error on x≥R_0/R_n tends to zero: if the power is nonintegrable it is O(R_n^{a+1−γ−1/p}), at the logarithmic endpoint it is O(R_n^{-a}(\log R_n)^{1/p}), otherwise O(R_n^{-a}). On the complementary small interval the scaled eigenfunction and exponential are O(R_n^{a+1−γ−1/p}) in norm, and the displayed monomial also tends to zero in norm there.

The exponential term in (5) tends to zero in L^p. For κ<0 its norm is O(R_n^{a+1−γ}(\log R_n)^{-1/p}); for κ>0 it is O(R_n^{a+1−γ+κ}(\log R_n)^{-1/p}), and a+1−γ+κ=a−am−β≤0. For κ=0 and γ>a+1, its norm is O(R_n^{a+1−γ}). Hence the eigenvectors w_n^a f_{γ,n} converge in norm to the nonzero monomial −x^{γ−a−1}/Γ(γ−a). The second obstruction applies (and normalization gives the first as well).

### Case III: κ=0 and γ=a+1

The identity γ=κ+1+am+β forces m=1, β=0 and ζ=γ=a+1. Thus C=a, Re w_n→log a, and the shift identity gives
\[
w_n^a f_{\gamma,n}(x)=E_{a,1}(w_n^a x^a)-1
=a^{-1}e^{w_nx}-1+o_{L^p}(1)
\]
by (4) with η=1. The exponentials converge weakly to 0: for any L^{p'} test function the product with the bounded amplitude e^{(\Re w_n)x} tends in L¹ to the product with a^x, so the Riemann–Lebesgue lemma applies since Im w_n→∞. The scaled eigenvectors are bounded and converge weakly to −1, a contradiction to the second obstruction.

These cases exhaust the parameters: if κ≥0 then γ=κ+1+am+β≥a+1. This proves the general theorem for 0<a<2, including the exceptional zero-free case of §2.1.

## 5. Orders a>2: two leading exponentials and endpoint localization

Let θ=π/a, c=cos θ>0 and q=sin θ>0. Parametrize z=−r^a near large positive real r, allowing r in a fixed horizontal strip |Im r|≤1. The same Hankel-contour argument as §3 applies uniformly in this strip, now with poles t_k=r exp(i(2k+1)π/a) in the principal t-plane. Choose a fixed Hankel angle θ_0∈(π/2,π) different from all |(2k+1)π/a| in (0,π), so that the rays stay separated for large r. The poles t=r e^{±iθ} are included. Every other included pole has real-part growth rate strictly smaller than c; any poles on the negative-real branch cut are outside the contour. The algebraic integral has a polynomial bound as in (1). Thus for any fixed real b there is η>0 (possibly smaller for finitely many b under consideration) such that uniformly in the strip,
\[
E_{a,b}(-r^a)=\frac{2}{a}r^{1-b}e^{cr}
\left[\cos(qr+(1-b)\theta)+O(e^{-\eta\Re r})\right]. \tag{6}
\]
All polynomial factors can be absorbed by decreasing η; r^{1-b} uses the logarithm near the positive ray. The normalized remainder in (6) is analytic in that strip.

Put r_n^0=[π(n+1/2)−(1−ζ)θ]/q. On the circle of radius exp(−η r_n^0/2) centered at r_n^0 the leading cosine has modulus bounded below by a positive constant times that radius, and the error in (6) is smaller. Rouché gives exactly one simple zero r_n inside, which is real by conjugation symmetry of the real-coefficient function and the symmetric disk. Therefore z_n=−r_n^a are distinct simple zeros, and
\[
r_n=r_n^0+o(1),\qquad
r_{n+1}-r_n\to\pi/q,\qquad
qr_n+(1-\zeta)\theta=\pi(n+1/2)+o(1). \tag{7}
\]

On x≥1/2 apply (6) to r_n x and b=γ. The leading expression for f_{γ,n} is
(2/a)r_n^{1−γ}e^{cr_n x} cos(qr_n x+(1−γ)θ).
Its error has norm o(r_n^{1−γ−1/p}e^{cr_n}) by exponential separation. The entire eigenfunction on x<1/2 is negligible on this same scale: for r_n x≥R_0 use the exponential bound from (6), and for r_n x<R_0 use Cx^{γ−1} and the assumption γ>1−1/p. By (7), with y=r_n(1−x) the cosine differs uniformly by o(1) from (−1)^n sin(qy+βθ). Define h(y)=e^{−cy}sin(qy+βθ) on y≥0, a nonzero L^p function. The change of variable y=r_n(1−x) proves
\[
\left\|(-1)^n(a/2)r_n^{\gamma-1+1/p}e^{-cr_n}f_{\gamma,n}
-r_n^{1/p}h(r_n(1-x))\right\|_p\longrightarrow0. \tag{8}
\]
The model functions have norms tending to ||h||_{L^p(0,∞)}>0. Consecutive models differ in norm by o(1): changing variable y=r_n(1−x) reduces this to convergence of λ_n^{1/p}h(λ_n y) to h(y) in L^p(0,∞), where λ_n=r_{n+1}/r_n→1. Dominated convergence applies since h is continuous and exponentially decaying, and eventually 1/2≤λ_n≤2. Normalizing the scaled eigenvectors in (8) gives consecutive unit vectors with distances tending to zero. This proves the bracket obstruction for a>2 and completes the general theorem.

## 6. The classical case and a quantitative companion

For the source parameters γ=δ=ζ=a and a=2, E_{2,2}(z)=sinh(√z)/√z has exactly the simple zeros z=−n²π² (n≥1). The corresponding eigenfunctions are sin(nπx)/(nπ). The normalized sine system is an orthonormal basis of L²(0,1), proving Theorem A.

We also obtain explicit growth of simple spectral projections, strengthening the negative result for the most familiar fractional Green operators. Let G=E_{a,ζ}, and let z_n be a simple zero as constructed above. The residue of the rank-one inverse formula at z_n equals −z_n P_n, since the eigenvalue is 1/z_n. With f_{η,n}=x^{η−1}E_{a,η}(z_nx^a) the exact projection is
\[
P_nf(x)=\frac{f_{\gamma,n}(x)}{G'(z_n)}
\int_0^1 f_{\delta,n}(1-t)f(t)\,dt .
\]
Here LR(z_n) has the displayed kernel by termwise beta integration; τφ/D'=f_{\gamma,n}/G'. Therefore in L², ||P_n||=||f_{\gamma,n}||_2||f_{\delta,n}||_2/|G'(z_n)| (complex conjugation does not affect the functional norm).

For 0<a<2, differentiate (2) at the simple root. The derivative of the analytic O(R_n^{-a}) remainder is O(R_n^{-a}) by Cauchy's estimate on a fixed-radius disk in the sector; (3) implies w_n^{−κ}e^{w_n}→C. Consequently
\[
|G'(z_n)|\sim\frac{|1/\Gamma(\zeta-am)|}{a}R_n^{1-a-am}.
\]
For source parameters 1/2<a<2, a≠1, m=2 and κ=−a−1. Equation (4) gives ||f_{a,n}||²∼a^{-2}R_n^{2−2a}/[2(a+1)\log R_n], and
\[
\|P_n\|\sim\frac{|\Gamma(-a)|}{2a(a+1)}
\frac{R_n^{a+1}}{\log R_n}.
\]
For the Caputo-type parameters 1<a<2, γ=ζ=2, δ=a, β=0, we have m=1, κ=1−a, and both γ,δ<a+1. In this case
\[
\|P_n\|\sim\frac{|\Gamma(2-a)|}{2a(a-1)}
\frac{R_n^{a-1}}{\log R_n}.
\]
For the source parameters a>2, h(y)=e^{−cy}sin(qy). Direct integration gives ||h||²_2=q²/(4c), since c²+q²=1. From (8), ||f_{a,n}||²∼(q²/(a²c))r_n^{1−2a}e^{2cr_n}. Differentiating (6) at r_n (again using Cauchy's estimate on a fixed small disk) gives |G'(−r_n^a)|∼(2q/a²)r_n^{2−2a}e^{cr_n}. Thus
\[
\|P_n\|\sim \frac{q}{2c}\frac{e^{cr_n}}{r_n}.
\]
Unbounded single-eigenvalue projections alone would not exclude all possible finite brackets; §2.1 and the explicit adjacent coalescence are the stronger needed arguments.

## 7. Verification boundaries and priority

The source explicitly asks about a basis and not just completeness. Its printed completeness claim over the entire 0<ρ<2 range has at least the elementary ρ=1 exception. The proof here does not rely on that claim. The basis classification includes this exception and all real a>1/2. The broader theorem is an additional companion, not another original count.

The 2019 source cites M. M. Dzhrbashyan, *The boundary-value problem for a differential fractional-order operator of the Sturm–Liouville type*, Izv. Akad. Nauk ArmSSR, Ser. Mat. 5 (1970), 71–96. Related papers repeat the basis question: [Axioms 8 (2019), 117](https://doi.org/10.3390/axioms8040117) and [Mathematics 8 (2020), 1877](https://doi.org/10.3390/math8111877). The 2025 paper [10.1080/10652469.2025.2511824](https://doi.org/10.1080/10652469.2025.2511824) treats basis-with-brackets properties for a different mixed left/right nonlocal operator. A current search did not establish the absence of an earlier answer for this exact Green operator. Full original-text and literature priority review remain HOLD; no novelty claim beyond author-level candidate.

Local Lean 4.36.0-rc2: four named theorems (crossings, normObstruction, eventualZero, weakLimitObstruction) compiled under --trust=0 --error=hasSorry -DwarningAsError=true; independent leanchecker replay passed. Only standard axioms propext, Classical.choice, Quot.sound occur; the last two lemmas are axiom-free. Lean does NOT formalize the complex analysis, spectral projection formula, functional analysis, or original operator correspondence; these are fully supplied in prose for independent checking. Formal source blob e1f3de6a076dd7f3c22d4e51b322350ea4c1d2fd. Two distinct nonauthor reviewers requested.
