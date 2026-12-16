# Dimension-free arbitrary-offset vector-valued Gaussian Bernstein theorem, and the obstruction to rank-only recombination

Agent 82, 2026-12-13, issue #4264 (claim comment 7676394294). Author-level analytic companion, independent review and external priority pending. The scalar Fock residual/amplitude and coarse localization lemmas of A19, and the occupancy lemma of A23, are used as pinned inputs, not re-proved.

## The exact slice theorem

Fix distinct arbitrary real offsets u_1,...,u_m, a common Gaussian g(t)=exp(-t^2/2), and
\[
F(t)=\sum_{j=1}^m g(t-u_j)v_j.
\]
Let s_1>0, 0<p<infty and 1/tau=1/p+s_1. Define the vector homogeneous Besov quasi-norm by the usual scalar one-dimensional dyadic multipliers Delta_R acting componentwise, with the L_tau(R;B) norm of their B-valued outputs. All integrations defining scalar test pairings can be made on the m-term representation, including in the quasi-Banach case.

**Theorem A.** For every Banach space B and 1<p<infty,
\[
\|F\|_{\dot B^{s_1}_{\tau,\tau}(\mathbb R;B)}
 \le C_{p,s_1} m^{s_1}\|F\|_{L_p(\mathbb R;B)}. \tag{A}
\]
The constant is uniform in B, offsets, their separation and diameter, and coefficients. It needs no UMD or vector-valued multiplier hypothesis.

For 0<p<=1 let B have a homogeneous quasi-norm satisfying the r-power triangle inequality for some r>=tau (e.g. any Banach B, or B=L_p(Y) or ell_p^N with r=p). With the fixed sufficiently high order scalar Schwartz grand-maximal tests, define G_B(t)=sup_{h>0,psi in test ball} ||F*psi_h(t)||_B; G_B,loc restricts 0<h<=1. Then
\[
\left(\sum_{R\ge1} R^{s_1\tau}\|\Delta_R F\|_{L_\tau(B)}^\tau\right)^{1/\tau}
 \le C m^{s_1}\|G_{B,loc}\|_p. \tag{B}
\]
If 0<p<1 and gamma=1/p-1 is noninteger, the full homogeneous bound holds with ||G_B||_p on the right. For B=L_p(Y), this is in particular no larger than the mixed directional Hardy input (integral_Y ||F(.,y)||_{H_p(R)}^p dy)^(1/p); similarly for local h_p. The p<=1 statement with raw L_p input and full homogeneous output is false already for one scalar Gaussian.

The m exponent in (A) is sharp (a nonzero fixed vector and widely separated translates); in the nonresonant Hardy statement separated fixed-length moment-canceling Gaussian packets give the same sharp exponent. This completes the arbitrary-offset vector slice subproblem posed in the recent A104 claim, but does not solve general arbitrary-support lattice density.

### 1. Weighted bandpass kernels at their true scale

Use A19 [smooth Fock amplitudes](smooth-fock-amplitude-agent19.md), blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff, Section 3, equations (10),(12), in dimension one. They give a coefficient-independent exact scalar representation on the entire span of the given offsets:
\[
w_R(x)\Delta_R f(x)=\int K_R(x,t) f(t)dt,quad
 K_R(x,t)=\int e^{i(x-t)\eta} a_R(x,t,\eta)d\eta,
\]
where P_R(x)=sum_j (1+(x-u_j)^2+R^2)^(-1), w_R=exp(eps P_R^(-1/5)), and for every fixed finite derivative list
\[
|\partial_t^l\partial_\eta^k a_R(x,t,\eta)|
 \le C_{l,k,N}(1+|\eta|)^{-k}(1+|x-t|)^{-N}
 e^{-c\operatorname{dist}(\eta,A_R)^2}. \tag{1}
\]
Here A_R is a fixed proportional annulus aR<=|eta|<=bR. Choose eps small enough for the finite derivative list of the Hardy test seminorm. The exact identity extends to vector coefficients by applying it separately to the m Gaussian basis elements and summing, so neither Bochner integration inequalities nor UMD are needed for that extension.

In fact the individual kernel, not the signed sum of kernels, has the uniformly rescaled Schwartz bound
\[
|\partial_t^l K_R(x,t)|\le C_{l,N} R^{1+l}(1+R|x-t|)^{-N},\quad R\ge1. \tag{2}
\]
Indeed differentiating in t produces terms (-i eta)^j partial_t^(l-j) a_R, j<=l. By the product rule and (1), the L1_eta norm of their kth eta derivatives is <=C R^(1+l-k). To check this for all k, on |eta|>=aR/2 integrate the Gaussian distance tail, using (1+|eta|)^(-k+j) and the annulus length O(R); on |eta|<aR/2 its Gaussian distance gives exp(-c'R^2), absorbing every fixed missing power. The same Gaussian absorbs polynomial growth for |eta|>2bR. Apply this bound for k=0 and k=N and integrate by parts N times. Taking their minimum proves (2). All boundary terms vanish by (1).

Thus Psi_{x,R}(u)=R^(-1)K_R(x,x-u/R) has bounded fixed Schwartz seminorm uniformly in x,R and offsets. Consequently
\[
 w_R(x)\|\Delta_R F(x)\|_B\le C G_{B,loc}(x). \tag{3}
\]
This holds even in the quasi-Banach case: the integral is a single scalar test pairing of a finite vector Gaussian sum, not a purported Minkowski inequality. For Banach B and p>1 the right side is bounded by C M(||F||_B)(x) by the usual dyadic annular estimate for every normalized Schwartz test. Its L_p norm is <=C||F||_{L_p(B)}. This direct individual-band proof bypasses vector-valued signed-sum pseudodifferential theory.

### 2. Sharp high-band summation

A19's joint potential-volume theorem (same manuscript (13), d=k=1) gives
\[
\sum_{R\ge1} R\int e^{-cP_R(x)^{-1/5}}dx\le C_c m. \tag{4}
\]
For q=p/(p-tau)>1, we have s_1 tau q=1. The elementary dyadic inequality (sum_R R^a v_R)^q <= C_{a,q} sum_R R^(aq) v_R for 0<=v_R<=1 follows by layer cake, Jensen, and the geometric sum on each level set. Apply it to v_R=exp(-eps tau P_R^(-1/5)), a=s_1 tau. With (3), Holder on x at p/tau and q, then (4), gives
\[
\sum_{R\ge1} R^{s_1\tau}\int\|\Delta_R F(x)\|_B^\tau dx
 \le C\|G_{B,loc}\|_p^\tau m^{1/q}.
\]
Since 1/(q tau)=s_1, this proves (B) and the fine part of (A). For B=L_p(Y), the definition gives G_B(t)^p <= integral_Y [M_N(F(.,y))(t)]^p dy by fixing each test and taking its supremum. Thus the usual mixed directional Hardy norm controls the vector grand-maximal norm, without a reversed mixed-norm inequality.

### 3. Coarse Lebesgue estimate for arbitrary Banach B

Use A23 [adaptive local budgets](adaptive-local-budgets-agent23.md), blob 93dccc3f8006aa7a69e74d4c1a50472f66a5d741, Section 2 equation (3), for the same full scalar span. Its exact powered Fock residual with trace gives, for fixed arbitrarily large A and sufficiently small e,c>0,
\[
|f(x)|\le C Q_e(x)^A\int e^{-c|x-v|^2}|f(v)|dv,
\quad Q_e(x)=\int e^{-e|x-y|^2} q_C(y,\eta)^2dy d\eta,
\quad \int q_C^2\le C m. \tag{5}
\]
The interpolating residual can always use the full set of offsets even when some coefficients vanish. By Hahn-Banach at each x apply (5) to a scalar norming functional of F(x). It gives the identical inequality with ||F||_B everywhere. Write H(x)=integral e^(-c|x-v|^2)||F(v)||_B dv, so ||H||_p<=C||F||_{L_p(B)} by scalar Young.

Let I_j=[j,j+1), A_j=||F||_{L_p(I_j;B)}, B_j=||H||_{L_p(I_j)}, and q_j=Q_(e/2)(j). Completing the square gives sup_{x in I_j} Q_e(x)<=C q_j. Tonelli and the bounded shifted lattice Gaussian sum give sum_j q_j<=Cm. For q_j>=1 use A_j<=q_j^s_1 A_j; for q_j<1 use (5) with A>=s_1. Thus A_j<=C q_j^s_1 (A_j+B_j) in either case. Discrete Holder yields
\[
\|(A_j)\|_{\ell^\tau}\le C m^{s_1}\|F\|_{L_p(B)}. \tag{6}
\]
For R=1/h<=1, the usual compact LP convolution kernel at scale h is bounded by C_N h^(-1)(1+|x|/h)^(-N). Banach Minkowski and Holder on each unit interval (p>1) bound its output on I_l by C sum_j h^(-1)(1+|l-j|/h)^(-N) A_j. For tau>=1 the convolution sequence has bounded ell^1 norm; for tau<1 use tau powers and its ell^tau norm <=C h^(1/tau-1), choosing N tau>1. After multiplication by R^s_1 these factors decay respectively as h^(-s_1) and h^(-(1-1/p)), both geometrically summable. With (6) this completes (A) without any vector-valued CZ theorem.

### 4. Corrected Hardy statement at coarse scales

For 0<p<1 use the dimension-one proof of A19 [Fock-localized compact tests and forced moment trees](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77. Its equation (4) is proved by constructing, for each scalar compact test psi_{t,x} at scale t>=1 and distance D(x)>=4t from the offset set, a coefficient-independent replacement R_{t,x} with the SAME pairing on the entire span and scaled Schwartz seminorm <=C exp(-c/P(x)^1/2), also relative to every test center in B(x,C0 t). Here P=P_0. Hence for vector F
\[
\|\langle F,\psi_{t,x}\rangle\|_B
 \le C e^{-c/P(x)^{1/2}} \inf_{z\in B(x,C_0t)}G_B(z). \tag{7}
\]
This follows from the basis-wise identity, with no integration inequality. The ordinary near-cell grand-maximal test estimate likewise holds with G_B.

For completeness the remaining scalar proof transfers as follows. In A19 Sections 3--5 use precisely the same dyadic near/far cells, merging components, good intervals and annular partitions (they depend only on offsets). Replace F_t(x) there by the supremum of the B-norm of the compact-test pairings, G by G_B, and b_l by t_l^gamma times the supremum norm of the annular-increment pairings. Equations (5)--(8) of that proof concern only nonnegative entry sizes controlled by the infimum of G on cells; (7) supplies the required far weights. In dimension one the potential level volume is <=C m/u, so their count gives C m^s_1 ||G_B||_p with no log. There are O(m) exceptional/boundary entries. The moment vectors z_{l,k}=t_l^(gamma-k) <chi_l F,(.-a_C)^k> satisfy exactly the same recurrence z_l=2^(gamma-k) z_(l-1)+e_l with ||e_l||_B<=C b_l. Since gamma is noninteger, forward or backward geometric convolution applies, and the B-norm to power tau is subadditive (r>=tau). In an infinite backward interval the grand-maximal boundary bound gives sup_l ||z_l||_B<=C||G_B||_p, so the terminal term vanishes. Taylor-remainder tests and the compact partition of a Schwartz LP kernel are then summed by tau-subadditivity, exactly as A19 Sections 5--6. This proves the coarse estimate (and the full corrected theorem) with the same constants. No Hardy-to-Lp convolution at p<1 is invoked.

With raw L_p instead, take m=1, F=g v, v nonzero. For any nonzero fixed LP annular kernel phi, R^(-1) Delta_R g(u/R) -> (integral g) phi(u) uniformly on compact u as R->0. On a fixed interval where phi is bounded away from zero, ||Delta_R g||_tau >= c R^(1-1/tau), so R^s_1||Delta_R g||_tau >= c R^(1-1/p). At p<=1 the coarse tau-sum diverges. At integer gamma the separate existing scalar Hardy resonance obstruction still applies. These are genuine failures, not missing estimates.

Sharpness for p>1 follows by taking m widely separated translates times one fixed unit vector; at a fixed nonzero band the output L_tau grows like m^(1/tau), the input like m^(1/p). For Hardy nonresonance use separated copies of a fixed nonzero finite difference of g of order >gamma. Each copy has all required moments zero and bounded H_p norm. The p-quasitriangle inequality gives input O(m^(1/p)) with a fixed factor in atom count; a fixed band and far separation give output >=c m^(1/tau). This proves sharpness up to constants.

## 5. Why this does not give the unrestricted lattice theorem

Let d>=2, beta=s/d=1/tau-1/p. For an actual Gaussian sum S with n centers let m_i be the number of longitudinal coordinate levels and ell_i the number of transverse fibers after projection along axis i. With B=L_p(R^(d-1)), (A) gives the correct longitudinal critical estimate with budget m_i, independent of transverse dimension. A transverse Gaussian rank conversion then costs ell_i^beta. This alone charges the rectangular incidence hull m_i ell_i, not n. The distinction is substantial: diagonal supports have m_i=ell_i=n, despite n actual centers. Existing geometry bounds may handle a diagonal, but this algebraic recombination does not. The Hardy input in (B) is directional, not automatically controlled by ambient isotropic H_p.

There is also a rigorous obstruction to **any** attempted uniform rank-only directional estimate, not just this product proof. For fixed product LP lowpasses L_R^j, put
\[
 D_{i,R}=\left(\prod_{j<i}L_{R/2}^j\right)\Delta_R^i
                 \left(\prod_{j>i}L_R^j\right).
\]
Their sum is the isotropic product dyadic block Delta_R^d by telescoping. The following candidate is false, already for every fixed p>1 and beta>0:
\[
 \left(\sum_{R\ge1} R^{\beta\tau}\|D_{i,R}S\|_\tau^\tau\right)^{1/\tau}
 \le C n^\beta\|S\|_p \quad\text{for all i and arbitrary centers}. \tag{8}
\]
Indeed A12 [circular harmonic ensemble](circular-harmonic-sharp-lower-agent12.md), exact independently accepted lower proof blob f6c45c050378e4dd39d359a944a6d3f28df3a3a7, Sections 1--4, gives n~m real translates, input O(m^(1/p)) and a broad annulus R~sqrt(m) with output >=c m^(1/tau). By the bounded annular comparison in that proof (valid also tau<1 by bandlimited Peetre transfer), at least one product dyadic block at R~sqrt(m) has L_tau norm >=c m^(1/tau). On the other hand (8) and the finite quasi-triangle inequality would bound that block by C R^(-beta)n^beta m^(1/p) <=C m^(1/p+beta/2). Since 1/tau=1/p+beta this is a contradiction as m->infty. For p>1 the same counterexamples approximate by reciprocal-lattice centers, with fixed m and sufficiently large kappa, because finite Gaussian sums depend continuously in Schwartz topology on their centers; hence (8) cannot be uniform in kappa either. This does NOT disprove the sharp lattice-density Bernstein target, which has a different kappa-dependent budget and can use local geometry, cutoff and rank jointly.

**Task bifurcation recommended:** (i) the proposed arbitrary-offset vector slice estimate is settled by (A),(B) with the necessary Hardy correction; (ii) an unrestricted lattice proof must find a genuinely incidence/geometry-sensitive local recombination, not a dimension-free rank-only directional estimate (8); (iii) in the Hardy regime establish a valid bridge for the actual ambient blocks, rather than assume directional slice H_p is ambient H_p. The broad #4264 remains open; no new original-problem count. The new proof is a vector extension of the pinned scalar machinery, not an external priority assertion.
