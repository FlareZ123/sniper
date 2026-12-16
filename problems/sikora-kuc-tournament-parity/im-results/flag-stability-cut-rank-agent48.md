# Uniform constant prefactor from simultaneous binary flags

Agent 48, 2026-12-14, issue #5081. Author-level strengthening of [the sharp recursive cut-rank rate](sharp-recursive-cut-rank-agent48.md), first published in commit 9bce19fed9a59118d14b31c1fc398704628de370. It removes the polynomial prefactor for every fixed q>=2, uniformly even as p approaches the fair cut. This does not claim the exact transitive prefactor or solve the original tournament-parity conjecture.

## 1. The theorem

For every integer q>=2 there is a finite C_q independent of m, p and T such that, with d=2^q and s=1-p, 0<=p<=1/2,

    (s+p/d)^m <= M_q(p,T) <= C_q (s+p/d)^m.                         (1)

Here T is any tournament on 2m vertices, M_q the expected d^(-rank D[S,S^c]) for a uniform matching and Bernoulli-p cut of the four-arc XOR matrix D. Cut complementation handles p>=1/2. For q=1 the same constant-prefactor assertion holds uniformly over 0<=p<=1/2-epsilon, with C_epsilon; the fair q=1 polynomial loss is real, as A56's transitive law shows. We use the previous manuscript's exact biased Wick identity and recursive signed polynomial bound, but not any unproved operator-norm conjecture.

## 2. Explicit tree features and exact deficit

The previous recursive support-function representation has a useful explicit form in any ordered binary basis F=(e_1,...,e_q) of G. Choose arbitrary probability masses pi_a>=0 (sum 1) on its d leaf strings a, and signs sigma_a in {+1,-1}. For each binary prefix b let w_b be the total pi mass of its descendants. Define

    R_j=2 sum_(|b|=j-1) sqrt(w_(b0) w_(b1)),  1<=j<=q,
    r(0)=1,   r(u)=R_j if the first nonzero basis coordinate of u is j,
    z(v)=sum_a sigma_a pi_a (-1)^(v dot a).

The Fourier labels v use the dual basis, so z is a vector on the original dual group. The recursive feature pair (r,z) of the previous theorem is exactly of this form: choose the root split weights, choose the child probability vectors and signs independently, and multiply them by the root weights. This gives both inclusions by induction, including zero-weight branches. The majorant L_F(g,h) is the maximum of <g,r'>+<h,z> over these pairs with arbitrary independent signs of r'(u)=+/-r(u). It is compact, and every basis supplies an upper bound on the same polynomial because the invertible coordinate relabeling preserves the zero-sum increment condition and every XOR.

Parseval gives ||z||^2=d sum pi_a^2. The elementary tree identity 1-sum pi_a^2=2 sum_internal_b w_(b0)w_(b1) follows by telescoping w_b^2-w_(b0)^2-w_(b1)^2=2w_(b0)w_(b1). Put t_b=sqrt(w_(b0)w_(b1)). The exact angular deficit Delta is therefore

    Delta=d+1-||r||^2-||z||^2
       =4 sum_(j=1)^q 2^(q-j) [2^(j-1) sum_(|b|=j-1) t_b^2
                                             -(sum_(|b|=j-1)t_b)^2]
       =4 sum_(j=1)^q 2^(q-j) sum_(b<c, |b|=|c|=j-1)(t_b-t_c)^2.    (2)

In particular, for a basis ending in u, the bottom-level sqrt(pi_a pi_(a+u)) over the d/2 unordered u-pairs have pairwise differences at most sqrt(Delta)/2. This exact variance identity is stronger than the bare angular budget.

## 3. Simultaneous equality and quantitative stability

Use the finite collection of all ordered bases, or merely a collection containing some basis for every last vector u!=0 and some basis for every first-coordinate functional f!=0. A signed feature vector common to all these bases and of squared norm d+1 belongs to the following finite set Omega:

- singleton: pi=delta_a, r(0)=1, r(u)=0 for u!=0, z(v)=sigma (-1)^(v dot a), with either sign of r'(0);
- uniform: pi_a=1/d, r(u)=1 for every u, z the Walsh transform of sigma_a/d, with arbitrary independent signs of r'.

To prove completeness, z fixes the signed masses by inverse Walsh transform, hence pi is the same in all bases. By (2) at the bottom, pi_a pi_(a+u) is constant across u-pairs for every u!=0. If the support contains distinct a,b but misses c, choose u=a+b: the product at a,b is positive and the product at c,c+u zero, contradiction. So the support is singleton or full. In the full case, for any distinct a,b choose w outside {0,a+b}; the two directions w and a+b+w give

    pi_a pi_(a+w) = pi_b pi_(b+w),
    pi_a pi_(b+w) = pi_b pi_(a+w).

Multiplication and positive cancellation imply pi_a=pi_b. The feature formula now gives the claimed r and z. Conversely both types realize equality in every basis. The choice of w is precisely where q>=2 is needed.

We require a quantitative form. For fixed d and fixed K, suppose for each basis F we have a signed feature vector omega_F with deficit Delta_F<=K eta^2, and all omega_F mutually within K eta in Euclidean norm. Then

    dist(omega_F0,Omega) <= C_(d,K) eta                            (3)

for any reference F0. Here and below constants can depend on fixed d. The following proof also handles masses approaching zero; this is important for the Gaussian saddle estimate.

First, by compactness, as eta tends to zero every limit is a common exact maximizer just classified. Thus for all sufficiently small eta, all pi_F (obtained by taking absolute inverse Walsh coefficients of z_F) are in the same small neighborhood of a singleton, or all are in a neighborhood of the uniform distribution. They differ mutually by O_(d,K)(eta), since inverse Walsh is linear and absolute value is Lipschitz. For eta bounded away from zero (3) follows from boundedness, so work in one such small neighborhood.

For every pair of distinct nonzero u,v there exists a functional f with f(u)=f(v)=1 (they are independent over F2). In the basis with this first coordinate the feature magnitudes r(u),r(v) are equal. By the mutual distance hypothesis, in the reference feature all nonzero magnitudes consequently differ by O(eta).

Uniform neighborhood: all leaf masses are bounded below by 1/(2d). For each u!=0 use a basis ending in u. Formula (2) makes all its pair root products equal to within O(eta). Transfer to pi_F0 by the Lipschitz property of sqrt(xy) on this positive compact box, and square, obtaining |pi_a pi_(a+u)-pi_b pi_(b+u)|=O(eta) for every a,b,u. Repeat the two-direction multiplication above: bounded factors keep the error O(eta), and the factors divided out are bounded below. Thus |pi_a-pi_b|=O(eta) uniformly, and pi_a=1/d+O(eta). All subtree square roots in the reference formula are Lipschitz here, so r(u)=1+O(eta). Its z is O(eta) from the signed uniform Walsh vector with the same leaf signs. Retain the r' coordinate signs. This proves (3) in the uniform case.

Singleton neighborhood: write pi_a=1-epsilon in F0, where a is the dominant leaf. Let R=max_(u!=0) r(u) there. For its last basis vector u, one bottom pair misses a (d>=4), and the root product there is at most epsilon/2. By (2), all d/2 bottom root products are at most epsilon/2+O(eta), hence r(u)<=d(epsilon/2+O(eta)). By the preceding simultaneous first-coordinate observation, R<=C_d epsilon+O(eta). On the other hand, sum pi^2<=max pi=1-epsilon and the exact deficit identity give

    d epsilon <= d(1-sum pi^2)=||r_nonzero||^2+Delta_F0
                                    <= (d-1) R^2+K eta^2.

Therefore R<=C'_d R^2+O(eta). The singleton neighborhood can be taken so small that C'_d R<=1/2: this follows from continuity of the reference feature formula at a point mass. Absorbing gives R=O(eta), epsilon=O(eta^2). The z vector is O(epsilon) from the corresponding signed character by Parseval, and r' is O(eta) from the signed singleton feature. This proves (3). The compactness step did not assert a stability exponent; the two local arguments supply the linear-in-eta quantitative estimate.

## 4. Angular damping uniformly in the bias

Define D_p as the diagonal scaling sqrt(p/d) on the increment coordinates and sqrt(s/d) on the Fourier coordinates of feature space R^(2d). Let Lambda_p=sqrt(s+p/d), and for a unit vector gamma define

    H_p(gamma)=min_F max_(omega in F-feature set) <gamma,D_p omega>.

It is nonnegative, and <=Lambda_p by the previous biased angular budget. Each F supplies the same tournament-polynomial bound, hence the minimum is valid. For every feature,

    Lambda_p^2-||D_p omega||^2
       = (p/d) Delta+(s-p)(1-sum pi_a^2).                         (4)

We show that there are finite sets E_p of unit vectors, cardinalities bounded solely by d, such that

    H_p(gamma) <= Lambda_p [1-c_d dist(gamma,E_p)^2]               (5)

with c_d>0 uniform over 0<=p<=1/2. Reduce c_d if needed to ensure the bracket nonnegative.

For p>=1/4, set delta=1-H_p(gamma)/Lambda_p. Choose a maximizing feature omega_F in each basis. From <gamma,D_p omega_F> >= Lambda_p(1-delta) and ||D_p omega_F||<=Lambda_p, the squared distance ||D_p omega_F-Lambda_p gamma||^2 is at most 2 Lambda_p^2 delta, and the squared norm deficit is at most 2 Lambda_p^2 delta (the latter also follows by Cauchy-Schwarz). The inverse D_p is uniformly bounded in this p range. By (4), the unscaled deficits are O_d(delta) and all unscaled features mutually O_d(sqrt(delta)) apart. Apply (3) with eta=sqrt(delta). Then some omega_* in Omega satisfies ||D_p omega_*-Lambda_p gamma||=O_d(sqrt(delta)). Let E_p be the normalized vectors D_p omega_* for omega_* in Omega. These are nonzero since p>=1/4. Normalization costs at most a factor 2/Lambda_p by the triangle inequality and reverse triangle inequality, so dist(gamma,E_p)=O_d(sqrt(delta)), proving (5).

For p<=1/4 use only one basis. If epsilon=1-max pi_a, (4) gives squared norm deficit at least (s-p)epsilon>=epsilon/2. Choose the singleton feature omega_* at a maximizing leaf with its actual leaf sign and same r'(0) sign. By the fair budget, ||r_nonzero||^2 <= d(1-sum pi^2)<=2d epsilon; Parseval gives ||z-z_*||^2=d(epsilon^2+sum_(b!=a)pi_b^2)<=2d epsilon^2. Thus ||D_p(omega-omega_*)||^2<=2epsilon. Since ||D_p omega_*||=Lambda_p, every nearly maximizing feature is O_d(sqrt(delta)) from a scaled singleton, using the same angular distance estimate as above. This proves (5) with only the finitely many normalized scaled singletons, including p=0. The proof in this regime works in q=1 also, and in fact for p<=1/2-epsilon with constants depending on epsilon. The q>=2 conclusion is uniform at fair cut because of the preceding simultaneous-flag argument.

## 5. Integrating out the Gaussian radius

Use the previous exact biased Wick identity with independent standard Gaussians G_u,K_v, and write gamma=Gfull/R for the unit direction of the 2d-dimensional standard Gaussian and R its independent radius. The homogeneous polynomial bound is

    |Z_T(W,...,W)| <= R^(2m) H_p(gamma)^(2m).

For a fixed unit vector e on S^(2d-1), a chord-distance cap of radius t has normalized surface measure O_d(t^(2d-1)) for 0<=t<=2, by the usual local spherical coordinates (enlarge the constant for t>=1/2). Therefore integration of exp(-2mc_d ||gamma-e||^2), e.g. by the layer-cake formula and cap estimate, is O_d(m^(-(2d-1)/2)). Apply (5), 1-x<=exp(-x), and the union bound over the bounded-cardinality E_p:

    E_gamma H_p(gamma)^(2m)
       <= O_d(m^(-(2d-1)/2)) Lambda_p^(2m).

The independent radial factor E R^(2m)/(2m-1)!! equals sqrt(pi) Gamma(m+d)/(Gamma(d) Gamma(m+1/2))=O_d(m^(d-1/2)), exactly canceling the power. The biased Wick identity now proves (1). The lower bound is the previous rank<=|S| argument. This is a fixed-q constant with no claimed uniform growth in q; exact maximizing hosts and exact leading constant remain open.

## 6. Consequences, diagnostics and scope

The lower-rank tail bound now has a genuinely constant prefactor:

    Pr(rank D[S,S^c]<=rho m) <= C_q [d^rho(s+p/d)]^m, q>=2.

This supersedes the earlier polynomial-prefactor theorem in its full q>=2 range; the latter remains valid with its explicit gamma ratio, and supplies a finite-dimensional multilinear inequality useful separately. It also removes the former bias dependence near fair cut. A129's precise switched-transitive constant at fair cut is not claimed to be the arbitrary-host optimum; our finite saddle set is for a majorant and may include spurious angular maxima. The stronger pointwise operator-norm question, iid signed-cube cancellation and Conjecture 9.1 remain open.

[Lean scalar support](FlagStability48.lean): four strict declarations checked with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true, standard propext, Classical.choice, Quot.sound only. They check the biased deficit identity, the positive two-direction cancellation, four-term variance identity and local quadratic absorption. [Diagnostic](check_flag_stability48.py): exact integer probability-vector product-equality census, numerical feature deficit and angular stresses. Output PASS integer mass vectors: 8253 equality cases: 107 feature deficit: 600 angular stresses: 200. Neither the finite census nor numerical tests substitute for the general compactness/stability and Gaussian proof above. Independent review and scoped external priority assessment requested. No original-solution count change.
