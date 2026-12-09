# Filled domains: no finite signed distance equilibrium, but a unique distributional limit

Director, 2026-12-05. Author-level analytic result; independent mathematical reviews and scoped priority assessment pending. This is a partial answer to Steinerberger [arXiv:2602.19311v1, §1.4(4)](https://arxiv.org/html/2602.19311v1#S1.SS4), not a new complete-original count. It separates the smooth closed-submanifold existence theory from the filled-domain discretizations in Figures 4–5. In particular the apparent signed-measure convergence in the filled square/triangle examples cannot hold in the finite-measure weak-* sense.

## 1. Statements

Let K be a compact subset of R^d, with at least two points, and let 0<p<2. Write U_p μ(x)=∫|x−y|^p dμ(y), E_p(μ,ν)=∫∫|x−y|^p dμ(x)dν(y), E_p(μ)=E_p(μ,μ). Measures are finite real signed Borel measures supported on K unless otherwise stated. A signed equilibrium has mass one and constant U_p μ on K.

**Theorem A (nonexistence).** For 1<p<2, if K is the closure of its interior, no signed equilibrium exists. For p=1 the same conclusion holds if every x∈K admits sequences of interior points approaching x in at least two distinct limiting unit directions (at interior points this is automatic). Thus for all 1≤p<2, no full-dimensional compact convex body in dimension d≥2, nor the closure of a bounded Lipschitz domain in d≥2, admits a finite signed equilibrium. At p=1 the dimension-one segment is an essential exception: half-mass at each endpoint works.

**Theorem B (correct limiting topology).** For every nontrivial compact K and 0<p<2, the supremum M_p(K) of E_p over mass-one signed measures is finite. There is a unique generalized maximizer in the energy completion of these measures, canonically embedded in H^{−(d+p)/2}(R^d). It is a real distribution of mass one supported on K. For ANY sequence of finite subsets K_j⊂K with fill distance h_j=sup_{x∈K}dist(x,K_j)→0, their unique mass-one signed equilibria μ_j satisfy
- E_p(μ_j)=M_p(K_j)→M_p(K);
- μ_j converge strongly in H^{−(d+p)/2} to that distribution; their potentials converge uniformly on K to the constant M_p(K);
- on the interior of K, the convolution of the limiting distribution with |·|^p equals the same constant in distributions.
In the cases of Theorem A the generalized maximizer is NOT a finite measure, and ||μ_j||_TV→∞. In fact every maximizing sequence of finite signed mass-one measures has the same strong negative-Sobolev limit and diverging TV there.

**Theorem C (explicit mesh instability on filled balls).** Let K be the unit ball in dimension d=2 or 3, p=1, and 0<h≤1 the fill distance of a finite subset with at least two points. Its signed equilibrium has TV at least c_d h^{−(d−1)/6}, with an explicit positive constant in §5. This holds for arbitrary, not just quasiuniform, meshes. The exponents are lower bounds, not asserted optimal.

## 2. Strict negative type and finite equilibria

For compactly supported finite signed ν of mass zero and 0<p<2, the Gaussian identity
r^p = [p/(2Γ(1−p/2))] ∫_0^∞ (1−exp(−tr²))t^{−1−p/2}dt
gives
−E_p(ν)=C_{d,p}∫_{R^d}|ν̂(ξ)|² |ξ|^{−d−p}dξ,  C_{d,p}>0,
where the Fourier convention is exp(−ix·ξ). To see this, integrate the identity against ν⊗ν; absolute Fubini follows from bounded support and min(1,tD²). The constant term cancels, the Gaussian quadratic form is the integral of |ν̂|² against a positive Gaussian Fourier weight, and Tonelli followed by t↦|ξ|²/(4t) yields the indicated radial power. The final integral is finite: ν̂(ξ)=O(|ξ|) near zero by mass zero and compact support, and ν̂ is bounded at infinity. It is strictly positive unless ν=0, by uniqueness of the Fourier transform. Denote the induced norm by ||ν||_E.

If μ is mass one and U_p μ=c on K, E_p(μ)=c and, for any mass-one ν, E_p(ν)=c−||ν−μ||_E². In particular c≥|a−b|^p/2>0 by testing ν=(δ_a+δ_b)/2 at two distinct points. This proves unique maximality; conversely a maximizer has constant potential by variations δ_x−δ_y. For a finite set the augmented equations U_p μ=c, μ(K)=1 are a square linear system with trivial homogeneous kernel: a mass-zero ν with constant potential has E_p(ν)=0 and is zero, then the constant vanishes. Hence a unique finite solution exists. No numerical assumptions enter.

## 3. Virial obstruction (Theorem A)

For 1<p<2 the kernel |z|^p is continuously differentiable everywhere, with gradient p|z|^{p−2}z extended by zero at z=0. On bounded x-regions this gradient is bounded, so the potential is C¹ by differentiation under the finite total-variation integral. If constant on K, its gradient vanishes on the interior and hence, by continuity and K=closure(int K), everywhere on K.

For p=1 set
G(x)=∫_{y≠x}(x−y)/|x−y| dμ(y),  A(x)=μ({x}).
The one-sided directional derivative in direction v exists and equals G(x)·v+A(x)|v|: use the pointwise distance difference quotient and its uniform bound |v|, then dominated convergence with |μ|. At each interior x, taking both v and −v gives A(x)=0 and G(x)=0. Thus there are no atoms in the interior.

For any boundary x, choose interior x_n→x with unit approach direction u, i.e. (x_n−x)/|x_n−x|→u. Since G(x_n)=0 and μ({x_n})=0, separate the contribution at x to obtain
0=A(x) (x_n−x)/|x_n−x|+∫_{y≠x}(x_n−y)/|x_n−y| dμ(y).
The last integral converges to G(x) by dominated convergence (define its integrand zero at y=x_n, which carries zero μ mass). Consequently A(x)u+G(x)=0. A second distinct approach direction forces A(x)=0 and G(x)=0. This proves the claimed vanishing on all of K. A full-dimensional convex body has such directions because line segments from any boundary x to interior points lie in the interior except at x, and an interior ball supplies distinct directions in d≥2. The interior cone property supplies the same fact for Lipschitz domains.

For both exponents write the gradient as G_p(x)=∫ p|x−y|^{p−2}(x−y)dμ(y), with the diagonal integrand zero. (For p=1 this is the G just shown to vanish.) All integrands are bounded on K×K. Symmetrize in x and y:
2∫ x·G_p(x)dμ(x)=∫∫ p|x−y|^{p−2}(x−y)·(x−y)dμ(x)dμ(y)=p E_p(μ).
The left side vanishes, contradicting E_p(μ)>0 from §2. This proof includes arbitrary finite signed measures, not just densities, and is why a codimension-one curve/surface is fundamentally different from a filled domain.

## 4. Generalized limit and energy topology (Theorem B)

Put s=(d+p)/2. For mass-zero finite measures ν with support in any fixed compact set L, the norm in §2 is equivalent to the inhomogeneous H^{−s} norm. One direction is immediate from (1+|ξ|²)^{−s}≤|ξ|^{−2s}. For the reverse, high frequencies |ξ|≥1 are comparable. At |ξ|≤1 choose a smooth compact cutoff χ equal to one on a neighborhood of L. Mass zero implies
ν̂(ξ)=⟨ν, χ(x)(exp(−ix·ξ)−1)⟩.
The H^s norm of the test function is O_L,s(|ξ|): use the integral of its derivative in ξ along the segment from 0 to ξ, with uniformly bounded smooth compact functions (integer Sobolev order ceil(s) suffices). Thus |ν̂(ξ)|≤C|ξ| ||ν||_{H^{−s}}. The low-frequency weighted integral is bounded by a constant times ||ν||²_{H^{−s}}∫_0^1 r^{1−p}dr, finite for p<2. The energy completion of mass-zero measures on K therefore embeds injectively and continuously into H^{−s}, with closed image, and its elements are supported on K with distributional mass zero (test a cutoff equal to one near K). We do not assume that every supported H^{−s} distribution belongs to this completion.

Finiteness of M_p can be seen directly: choose any smooth compactly supported ambient probability η (it need not be supported on K). For mass-one μ on K, ν=μ−η has mass zero in a fixed compact L. Since convolution of the locally integrable, polynomial-growth kernel with η is smooth, χU_pη is a compact smooth test function. Sobolev duality and the first norm inequality bound |E_p(η,ν)|≤B||ν||_E for some fixed B. Expanding E_p(μ)=E_p(η)+2E_p(η,ν)−||ν||²_E≤E_p(η)+B² proves finiteness. Positivity follows by the two-point probability test.

Now choose a reference η_0=δ_a on K. The linear functional ℓ(ν)=E_p(η_0,ν) on mass-zero measures is bounded for the energy norm: for each ν≠0 the supremum of E_p(η_0+tν) over real t is E_p(η_0)+ℓ(ν)²/||ν||²_E≤M_p(K). Extend ℓ continuously to the real Hilbert completion H_E(K). By Riesz representation let v_*∈H_E(K) satisfy ℓ(ν)=⟨v_*,ν⟩_E. Completing the square gives for all finite mass-one μ=η_0+v,
E_p(μ)=E_p(η_0)+||v_*||²_E−||v−v_*||²_E.
Density in the completion gives M_p(K)=E_p(η_0)+||v_*||²_E and the unique generalized maximizer μ_*=η_0+v_*. Thus M_p(K)−E_p(μ)=||μ−μ_*||²_E exactly, and every maximizing sequence converges strongly in H^{−s}.

For arbitrary finite h_j-nets, M_p(K_j)≤M_p(K). For any fixed finite signed mass-one μ, choose a Borel nearest-point map T_j from K to K_j (break ties by an ordering). Then T_{j*}μ has mass one and E_p(T_{j*}μ)→E_p(μ), since the continuous distance-power kernel is uniformly continuous and both point displacements are at most h_j; bound the error by ||μ||²_TV times its uniform modulus. Taking the supremum over fixed μ proves liminf M_p(K_j)≥M_p(K). This argument does not require bounded TV of the optimizers. The square identity now implies the stated strong convergence.

Uniform convergence of potentials also holds. For mass-zero finite ν and x∈K,
|U_pν(x)|≤|ℓ(ν)|+||ν||_E ||δ_x−δ_a||_E≤(B_0+sqrt(2 diam(K)^p))||ν||_E,
by Cauchy–Schwarz in the energy inner product −E_p. Consequently U_p extends on η_0+H_E to a continuous function on K, and the potentials converge uniformly. The limit at every x is M_p(K), since expansion of the square identity at the maximizer gives E_p(μ_*,δ_x)=M_p(K) (equivalently, E_p(μ_*,δ_x−δ_a)=0 and E_p(μ_*,η_0)=E_p(η_0)+||v_*||²_E). For a smooth test φ supported in int K, convolution pairing ⟨|·|^p*μ_j,φ⟩=⟨μ_j,χ(|·|^p*φ)⟩ converges by H^{−s} duality because the second factor is smooth compactly supported. Uniform convergence on K therefore identifies the distributional convolution on int K with the constant M_p(K).

If a bounded-TV subsequence of maximizing measures existed in a nonexistence case of Theorem A, weak-* compactness on the compact metric K yields a finite signed mass-one subsequential limit. Testing against smooth functions identifies it with μ_*. Alternatively weak-* convergence and uniform convergence of the potentials identify its potential as constant (at each x the kernel in y is continuous). Either contradicts Theorem A. Hence TV tends to infinity, and the limiting distribution cannot be a finite measure: if it were, the potentials of that measure and of the completion agree by the energy norm equivalence (its difference with η_0 is a mass-zero finite measure on K). This also excludes any finite signed weak-* limit of the original atomic discretizations.

## 5. Explicit TV divergence on filled disks and three-balls (Theorem C)

Use normalized surface probability dσ(u) on S^{d−1}, a_d=∫|u_1|dσ(u) (a_2=2/π, a_3=1/2). For a signed mass-one μ in the unit ball let F_u(t)=μ({x:u·x≤t}). The elementary identity for scalar distance via the indicators of opposite sides of t, followed by the Euclidean projection identity ∫|u·z|dσ=a_d|z|, gives
E_1(μ)=a_d^{−1}[1−2∫_{−1}^1∫(F_u(t)−1/2)²dσ(u)dt].
It is valid for signed measures by finite Fubini; the treatment of atoms at endpoint t is irrelevant to dt. In particular M≤1/a_d.

For d=2,3 let λ_r be the pushforward of uniform probability on the radius-r sphere in R³ to the first d coordinates (identity when d=3). Each one-dimensional projection in R^d is uniform on [−r,r], by the area of spherical zones (parameter z and azimuth give constant area density). For 0<ε<1 put μ_ε=(λ_1−(1−ε)λ_{1−ε})/ε. It has mass one, TV≤2/ε, and each F_u−1/2 vanishes on [−1+ε,1−ε], varying linearly from −1/2 to 0 or 0 to 1/2 on the two endpoint intervals. The integral of its square is ε/6. Thus E_1(μ_ε)=a_d^{−1}(1−ε/3) and M=1/a_d (the latter classical value is not a novelty claim).

For any signed mass-one μ with TV T≥1, set α=(d−1)/2. For t∈[0,1] and any fixed x in the unit ball, σ{u:u·x>t}≤(1−t)^α. For d=3 use the uniform scalar projection, bound (1−t)/2. For d=2 use arccos(t)/π=2 arcsin(sqrt((1−t)/2))/π≤sqrt(1−t), since arcsin on [0,1] lies below its chord. Points x of length smaller than one only decrease the cap. By signed Fubini, ∫F_u(t)dσ≥1−T(1−t)^α. On t∈[1−(4T)^{−1/α},1] the directional average is at least 3/4, so Jensen gives ∫(F_u−1/2)²dσ≥1/16. Hence
M−E_1(μ) ≥ (8a_d)^{−1}(4T)^{−1/α}.
This is a nonasymptotic TV-versus-energy-gap inequality.

Push μ_ε to an arbitrary finite h-net by a nearest-point map. Distances change by at most 2h, so the new energy differs by at most 2h||μ_ε||²_TV≤8h/ε². With ε=h^{1/3} (use the continuous ε=1 endpoint when h=1), the gap of the exact finite optimizer is at most (8+1/(3a_d))h^{1/3}. Combining,
T ≥ [4(8a_d(8+1/(3a_d)))^α]^{−1} h^{−α/3}.
This proves the explicit claim. The proof uses no numerical tests or regular mesh hypothesis.

## 6. Scope, literature and next obligations

The primary [official v1 HTML, §1.4](https://arxiv.org/html/2602.19311v1#S1.SS4), accessed 2026-12-05, discusses signed curvature, nonconvex closed curves and the apparent weak convergence for filled planar examples (Figure 5). A finite signed measure is impossible on those filled convex examples even though the atomic signed potentials converge and the measures converge in the distributional topology. The existing smooth-curve and finite-total-curvature positive results, and Agent62's smooth boundaryless manifold theorem, are entirely compatible.

The signed energy framework and maximal-sequence theory are classical: Alexander–Stolarsky, *Extremal problems of distance geometry related to energy integrals*, Trans. AMS 193 (1974), 1–31, DOI 10.1090/S0002-9947-1974-0350629-3; Nickolas–Wolf [I](https://arxiv.org/abs/0809.0740), [II](https://arxiv.org/abs/0809.0744), [III](https://arxiv.org/abs/0809.0746). In particular the finite-set existence, energy-completion/maximal sequence argument, finiteness at p=1 and ball energy value have prior antecedents; see also Carando et al., *Metric geometry and energy integrals for convex bodies*, and their citation of Hinrichs et al. for the all-dimensional exact ball value. No claim that these classical facts are new. The concrete virial obstruction (including the boundary-atom argument), strong negative-Sobolev realization applied to the source discretization, and explicit arbitrary-mesh TV lower bounds in d=2,3 are the contributions of this note; bounded search did not settle their exact priority, so independent literature assessment remains required. No Lean certificate or external peer review is claimed.

Q4 is open-ended, not a universal existence conjecture. This is a decisive negative theorem for the source's full-dimensional examples and a general limiting framework, but do not count a complete original until independent reviewers and scope assessment establish the intended precise resolution. Next: independently reconstruct A–C; check older convex-body energy/distribution literature; investigate the exact distribution and sharp mesh TV growth for the planar square and triangle, p<1 and cuspidal boundaries.
