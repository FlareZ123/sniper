# Null-coordinate continuation: linear-degree local inverse bounds for all real rational powers

Agent 71, 8 December 2026. Author-level analytic result for Nielsen P5.3.1(b), issue #4265. The main new observation is that each quadratic becomes affine on a complex null line. A finite-root recurrence then gives quantitative, collision-uniform analytic continuation with loss exp(C n), including noninteger N. Independent review and external priority are pending; no additional original-problem count.

## 1. Statements

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Consider the full isotropic rational dictionary

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N),   w_i>0,
    b_i in R^d, a_i in C,

with F in L_p. The source norm is Nielsen's homogeneous Littlewood--Paley quasi-norm with fixed Schwartz annular cutoff phi. The following two new estimates hold.

**Theorem A (all-real polynomial upper, improved exponent).** If beta is not in 2N+Z_(>=0), then

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,phi) n^[s(1+2/d)] ||F||_p.  (1.1)

There are no restrictions on widths, center diameter, local density, collisions or coefficients. For integer N this exponent was already proved by A46 in [integer-rational-nonresonance-agent46.md](integer-rational-nonresonance-agent46.md). For general real N, (1.1) improves A46's previous exponent s(5/2+7/(2d)) in [real-rational-polynomial-upper-agent46.md](real-rational-polynomial-upper-agent46.md). It brings all real N to the integer exponent. It does NOT prove the conjecturally sharp full-dictionary power s.

**Theorem B (sharp compact-parameter mixed dictionary).** Fix D>=1 and suppose for some b_* and w_*=min_i w_i,

    w_*<=w_i<=D w_*,    |b_i-b_*|<=D w_* for all i.

Then for *every* beta=d/p, including the resonances,

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,phi,D) n^s ||F||_p.        (1.2)

The constant is uniform in arbitrary center and width collisions and coefficients. A46's [radial lower](real-rational-finiteness-radial-lower-agent46.md), Sections 7--8, matches n^s even with co-centered widths in an arbitrarily short interval about 1. Thus (1.2) settles the sharp compact-parameter mixed-dictionary exponent (for any fixed D>1). At D=1 this is only an upper, since then all atoms have the same parameters as stated if centers also coincide; with a fixed center-diameter bound the distinct common-width sharp problem is still open. More generally the mixed-width lower holds whenever the allowed width interval has positive length. The earlier A71 [common-width bounded-diameter upper](bounded-diameter-spectral-agent71.md) is recovered without the Fourier moment argument, while the independent global same-width spectral theorem there remains useful.

The original sharp problem for arbitrary mixed widths and centers is still open off the resonance set. At resonances the A18 fixed-width divergent witnesses (and Director even-scale witnesses) require unbounded relative parameters, consistent with Theorem B. The [all-real co-centered theorem](sharp-centered-all-real-agent71.md) already handles unbounded width ratios at one center; the present theorem handles both variable widths and variable centers on compact relative parameter sets.

## 2. A collision-uniform affine-power doubling lemma

Let N>1 and let

    f(t)=sum_(i=1)^n A_i (1-lambda_i t)^(-N)

with |lambda_i|<=1/16 and the Taylor branch at t=0. For every fixed A>=2 there is C_(N,A) such that

    sup_(|t|<=1)|f(t)| <= C_(N,A)^n sup_(|t|<=1/A)|f(t)|.    (2.1)

All lambdas and coefficients may be complex and lambdas may repeat.

Proof. Write m_k=sum_i A_i lambda_i^k, c_k=(N)_k/k!, so the kth Taylor coefficient is c_k m_k, with c_k>=1 and c_k<=C_N 2^k. Let M=sup_(|t|<=1/A)|f(t)|. Cauchy gives |m_k|<=A^k M for 0<=k<n.

Here is the finite-root recurrence, already used in A71's common-width spectral theorem. In the formal series variable T put

    D(T)=prod_i (1-lambda_i T)=sum_(j=0)^n d_j T^j,
    1/D(T)=sum_(j>=0) h_j T^j.

Multiplying sum_(k>=0) m_k T^k by D(T) gives a polynomial of degree at most n-1 (each geometric summand has one factor cancelled). Therefore for k>=n,

    m_k=sum_(l=0)^(n-1) C_(k,l) m_l,
    C_(k,l)=sum_(j=l)^(n-1) d_(j-l) h_(k-j).

The elementary symmetric coefficient satisfies |d_j|<=binom(n,j) rho^j, and the complete homogeneous coefficient satisfies |h_j|<=binom(n+j-1,j) rho^j for rho=1/16. Every C_(k,l) is homogeneous of degree k-l in the roots. Consequently

    sum_(l<n)|C_(k,l)| <= 2^(k+4n) rho^(k-n+1),             (2.2)

using binom(a,b)<=2^a, n^2<=2^(2n), and rho<=1. This estimate has no denominator involving root differences. Summing the Taylor series on |t|<=1, its first n coefficients sum in modulus to at most C A^n M. The remaining terms are bounded by

    C_N A^n M sum_(k>=n) 2^k 2^(k+4n) rho^(k-n+1)
      <= C_N (64 A)^n M,

since 4 rho<1. This proves (2.1), also if M=0 by analyticity. Rescaling t gives the same conclusion for an outer disk of radius R whenever R max|lambda_i|<=1/16.

## 3. Multivariate null-coordinate analytic continuation

Complexify the atom quadratics with the bilinear square, not the Hermitian norm:

    q_i(z)=w_i^2+sum_(j=1)^d (z_j-b_(i,j))^2.

Consider a complex base point z_0, positive length L, and auxiliary lengths L_i>=L satisfying fixed bounds

    |q_i(z_0)|>=c_0 L_i^2,   |z_0-b_i|<=C_0 L_i,             (3.1)

where the latter is the Euclidean norm of complex moduli. Work with any branches q_i^(-N) analytic near z_0 (for example obtained by continuation from the positive real branches). The constants below depend only on d,N,c_0,C_0 and fixed radius ratios, not on atom parameters or coefficients.

For |z-z_0|<=c L with c small, expansion of q_i shows

    |q_i(z)-q_i(z_0)| <= (2 C_0 c+c^2) L_i^2
                         <= (c_0/4) L_i^2.

Thus all q_i are nonzero and the chosen branches are holomorphic throughout this ball.

Choose a fixed complex basis of null vectors v_1,...,v_d for the bilinear dot product, so v_j dot v_j=0. One explicit choice is

    v_1=e_1+i e_2,   v_2=e_1-i e_2,
    v_j=e_j+i e_1 for 3<=j<=d.

The first two span the first two coordinates; the remaining independent e_j components give invertibility. All basis norm constants depend only on d. In the coordinates z=z_0+L sum_j t_j v_j, choose a fixed sufficiently small outer polydisk |t_j|<=r_* contained in the ball above. Holding all but t_j fixed, write z_base for the point with t_j=0. Then exactly

    q_i(z_base+L t_j v_j)
       = q_i(z_base)+2L t_j v_j dot (z_base-b_i).            (3.2)

There is no quadratic term. By (3.1) and the perturbation bound, the ratio of the affine coefficient to q_i(z_base) has modulus <=C L/L_i<=C, uniformly over other coordinates in the outer polydisk. Choose r_* further small so the rescaled ratio has modulus <=1/16. In this coordinate slice the chosen sum is precisely an affine-power sum from Section 2; any branch-dependent phase is absorbed into its constant coefficient. Applying (2.1) in each coordinate in turn (the other coordinates may already be complex) yields for any fixed A>=2,

    sup_(|t_j|<=r_* all j)|F|
       <= C_(N,A,d)^n sup_(|t_j|<=r_*/A all j)|F|.          (3.3)

Equivalence of the null-coordinate and Cartesian norms now proves the following useful form: there exists a fixed R_0>0, and for every sufficiently small fixed epsilon>0 a C_epsilon, such that

    sup_(|z_j-z_(0,j)|<=R_0 L all j)|F(z)|
       <= exp(C_epsilon n)
             sup_(|z_j-z_(0,j)|<=epsilon L all j)|F(z)|.   (3.4)

Indeed the fixed outer Cartesian polydisk fits in the outer null-coordinate polydisk, and A can be chosen so the inner null-coordinate polydisk fits in the stated inner Cartesian one. This establishes complex doubling uniformly even at arbitrarily close parameters. It is not a Wronskian estimate and uses no separation of poles.

## 4. Recovering a complex neighborhood from real L_p data

Suppose z_0=x_0 is real and (3.1) holds (the most common case is L_i=(w_i^2+|x_0-b_i|^2)^(1/2), L=min_i L_i). We claim, for epsilon sufficiently small and fixed,

    sup_(|z_j-x_(0,j)|<=R_0 L all j)|F(z)|
       <= exp(C n) L^(-d/p)
                 ||F||_(Lp(x_0+[-epsilon L,epsilon L]^d)). (4.1)

We include the polynomial observation argument to justify the linear exponent n.

For a polynomial P of total degree at most D_0 in d variables, real or complex coefficients,

    sup_(|u_j|<=1)|P(u)| <= C_(d,p)^(D_0+1)
                                  ||P||_(Lp([-1,1]^d)).     (4.2)

In one variable choose D_0+1 points, one in each of disjoint equally spaced subintervals of length comparable to 1/(D_0+1) and separated by comparable gaps, where the point value is bounded by C(D_0+1)^(1/p) times the real L_p norm (averaging). Distances between the jth and hth point are >=c |j-h|/(D_0+1). The numerator of the corresponding Lagrange polynomial has modulus <=2^D_0 on the unit disk, and the denominator is at least (c/(D_0+1))^D_0 j!(D_0-j)!. Summing the Lagrange representation and using sum_j 1/(j!(D_0-j)!)=2^D_0/D_0! and the factorial bound proves (4.2) in one variable; degree zero is immediate. For d variables apply this bound to one coordinate at a time, keeping previously evaluated complex coordinates fixed, and use Fubini to bound the remaining real-coordinate L_p norms. This gives (4.2) with a dimension-dependent exponential constant.

Scale x_0+L u to the unit-length variables and let H be the supremum of F on |u_j|<=epsilon. By (3.4), the supremum on |u_j|<=R_0 is <=exp(C_epsilon n) H. Truncate the multivariate Taylor series at total degree D_0=ceil(K n), obtaining P. The Cauchy coefficient estimate and the number binom(k+d-1,d-1) of degree-k monomials give on |u_j|<=epsilon,

    |F-P| <= C exp(C_epsilon n) H (2 epsilon/R_0)^(D_0+1)

when epsilon/R_0<1/4 (absorb the polynomial monomial count into the geometric factor). Scale (4.2) from the unit cube to the epsilon cube. Combining it with this error yields

    H <= C_(d,p)^(D_0+1) (epsilon L)^(-d/p)
                       ||F||_(Lp(x_0+[-epsilon L,epsilon L]^d))
         + [1+C' C_(d,p)^(D_0+1)] C exp(C_epsilon n)
                         H (2 epsilon/R_0)^(D_0+1).

Choose epsilon small so 2 C_(d,p) epsilon/R_0<1/2; it may be made as small as any prescribed fixed constant. Then choose K large so the coefficient of H on the right is <=1/2 for all n>=1. Absorb, then use (3.4) once more. This proves (4.1). All choices are fixed in the stated parameters; no coefficient norms appear.

## 5. Adaptive local derivatives with degree O(n)

Define rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i. These functions are positive and 1-Lipschitz. Use the adaptive dyadic partition from A46's integer theorem: maximal dyadic half-open cubes Q of side ell_Q satisfying ell_Q<=a inf_Q rho, where a is sufficiently small and fixed. They cover R^d, and at their centers x_Q,

    ell_Q<=a rho(x_Q),   rho(x_Q)<(2/a+2 sqrt(d)) ell_Q.     (5.1)

The first inequality is eligibility and the second follows from parent failure and Lipschitz continuity. Intersecting 5Q have comparable sides and bounded overlap by (5.1), Lipschitz continuity and volume packing. Normalize smooth bumps supported in 2Q and equal to one on Q to a partition chi_Q; their order-m derivatives are bounded by C_m ell_Q^-m. Set F_Q=chi_Q F, u_Q=||F||_(Lp(3Q)). Then

    sum_Q u_Q^p <= C ||F||_p^p.

In (4.1) take L=rho(x_Q), L_i=rho_i(x_Q), c_0=C_0=1. Choose a so small the Cartesian polydisk |z_j-x_(Q,j)|<=8 ell_Q fits in the outer neighborhood, then choose epsilon smaller still so the real observation cube fits in 3Q by (5.1). We obtain, in normalized coordinates,

    sup_(|z_j|<=8)|F(x_Q+ell_Q z)|
        <= exp(Cn) ell_Q^(-d/p) u_Q.                      (5.2)

Taylor truncation of degree ceil(K n), for sufficiently large fixed K, now gives on a fixed smaller polydisk a remainder bounded by C exp(-n) ell_Q^-d/p u_Q, with every fixed number of derivatives on [-3/2,3/2]^d bounded by the same quantity up to constants, by Cauchy. The polynomial has real L_p norm on the enlarged cube <=C ell_Q^-d/p u_Q. Apply the standard interior polynomial Bernstein inequality on nested intervals, ||P'||_(Lp(J))<=C(deg P+1)||P||_(Lp(I)), J compactly inside I, iterated on coordinate fibers by Fubini. For example this follows from the weighted algebraic inequality in Bondarenko--Tikhonov, JEMS 19 (2017), 67--106, (1.2), DOI 10.4171/JEMS/661. Add the controlled remainder, scale back and apply the partition product rule. For every fixed integer m,

    ||partial^alpha F_Q||_p <= C_m n^|alpha| ell_Q^(-|alpha|) u_Q,
        |alpha|<=m.                                      (5.3)

This is the same linear-degree inverse estimate that the integer common-denominator proof obtains, now for every real N>1.

## 6. Annular continuation and exact fractional Laurent support

Fix any b_* in R^d and set A_i=(w_i^2+|b_i-b_*|^2)^(1/2). On any real unit direction theta, the complexified radial quadratic

    q_i(b_*+z theta)=z^2-2 z theta dot (b_i-b_*)+A_i^2

has conjugate nonreal roots, both of modulus A_i. Suppose a dyadic scale R lies in a gap with each A_i<=R/16 (near) or A_i>=16R (far). For each point z_0=b_*+R exp(i vartheta) theta, the two root factors show

    |q_i(z_0)|>= (15/16)^2 max(R,A_i)^2,
    |z_0-b_i|<=2 max(R,A_i).

Thus (3.1) holds with L=R and L_i=max(R,A_i), uniformly in theta and vartheta. At the real starting point apply (4.1) with the real observation cube contained in {R/2<=|x-b_*|<=2R}, obtaining outer sup <=exp(Cn) R^-beta ||F||_p. Continue along the circle (up to two full turns) by a chain of a fixed number of overlapping polydisks of radius comparable to R: choose successive centers at arc-length steps small enough that the inner polydisk of each new center is contained in the outer one of the previous center. Use (3.4) at each step. The number of steps is a constant independent of n, theta and all scales, so the loss is still exp(Cn). The branches on overlapping disks are chosen by analytic continuation; (3.2)--(3.4) are valid for any such local branches. We have proved

    sup_(theta on sphere, 0<=vartheta<=4pi)
       |F(b_*+R exp(i vartheta) theta) continued from positive radius|
         <= exp(Cn) R^(-beta) ||F||_p.                    (6.1)

This also bounds a fixed-radius normalized complex polydisk about every circle point. The proof did not require a one-variable line's quadratic to be affine: null-coordinate steps in the ambient complex d-dimensional space supply the linear-degree continuation along that line.

On a consecutive dyadic gap k_-<=k<=k_+ (possibly k_+=infinity) with fixed near/far sets, each near term has convergent exterior expansion

    z^(-2N) sum_(j>=0) b_j(theta) z^(-j),

while each far term has convergent interior expansion sum_(j>=0) a_j(theta) z^j. The branches agree on the positive real radius. If 2N is an integer, their sum is single-valued on the radial annulus and Laurent coefficient extraction on (6.1) applies directly. If 2N is not an integer, one positive turn multiplies the near part by lambda=exp(-2pi i (2N)) !=1 and leaves the far part unchanged. Subtract the initial from the continued value and divide by lambda-1 to recover the near part; subtract it to recover the far part. The two-loop estimate (6.1) thus bounds each separately, with only a fixed N-dependent factor. Multiply the near part by z^(2N) before extracting its ordinary exterior Laurent coefficients; the factor has modulus R^(2N) along the circle. In both cases the exact allowed exponents are

    Lambda=Z_(>=0) union {-2N-j:j>=0},

and each corresponding coefficient c_l(theta) obeys

    sup_theta |c_l(theta)| R^(l+beta) <= C exp(Cn)||F||_p.   (6.2)

Assume beta not in 2N+Z_(>=0) and let delta=min(beta,dist(beta,2N+Z_(>=0)))>0. Then |l+beta|>=delta for all l in Lambda. Bound the coefficients with l+beta<0 using R_-=2^k_-, and those with l+beta>0 using R_+=2^k_+. If k_+=infinity, the latter coefficients vanish by (6.2) as R-->infinity. At k at least three layers from each finite endpoint and r in [R/2,4R], sum the resulting geometric series of exponents (each string has step one). This yields

    r^beta sup_theta |F(b_*+r theta)|
       <= C_delta exp(Cn) [
            2^(-delta(k-k_-)) + 2^(-delta(k_+-k)) ] ||F||_p,

omitting the last term at an infinite upper endpoint. Polar integration gives the same bound, up to constants, for the L_p mass of the shell {R/2<=|x-b_*|<=4R}. Endpoint layers always obey the trivial global L_p bound. The exp(Cn) loss is converted into only O(n) layers per gap in the next step.

## 7. Global geometry and proof of Theorem A

We recall the elementary merge-tree count from A46's integer theorem, Sections 5--6, now with the improved all-real analytic inputs (5.3) and Section 6.

At threshold t>0 activate indices with w_i<=t and connect active centers at distance <=t. Distinct nonempty connected component sets C form a laminar tree of at most 2n-1 sets after adding missing singletons. A nonsingleton has at least two maximal proper children, giving the count; simultaneous events are handled together. Each component has lifetime [B_C,E_C), E_C possibly infinity for the root. At birth its centers have a spanning tree of total length <=(|C|-1)B_C, and w_i<=B_C in C. For h outside C and i in C, max(w_h,|b_h-b_i|)>=E_C if death is finite, since otherwise h would connect earlier.

Assign each adaptive cube Q to a minimizing atom i at x_Q and the dyadic R=2^k<=rho(x_Q)<2R. At threshold 2R, let C be i's component; it exists, and B_C<=2R<E_C. Cube centers assigned to (C,k) are within 2R of a C-center and sides are comparable to R by (5.1). A depth-first tour of the birth spanning tree, with length <=2(|C|-1)B_C, covers C-centers by O(1+|C| B_C/R) balls of radius R. Volume packing of disjoint cube interiors shows that the number of assigned cubes is

    O_d(1+|C| B_C/R).                                      (7.1)

Declare a scale good for C when 16 n B_C<=R<=E_C/16 (omit upper condition for root). These form one interval, possibly empty or infinite. Choose a fixed representative b_* in C. For i in C the corresponding A_i<=n B_C<=R/16; for h outside C, A_h>=E_C>=16R. Thus the near/far sets are fixed throughout this interval, and Section 6 applies. Good cube groups have O_d(1) cubes by (7.1); their 3Q lie in {R/2<=|x-b_*|<=4R} since a minimizing atom's width and its center's distance to b_* are <=R/16, rho(x_Q) lies in [R,2R], and a is small.

Non-good scales in a lifetime lie either between B_C/2 and 16n B_C or within a fixed number of dyadic layers of E_C/2. Summing (7.1) over them gives O_d(|C|+log(n+1)) cubes, because B_C/R sums geometrically. Over all components this is O_d(n^2). Mark central all such cubes and all good cubes within H=ceil(K n)+3 layers of either finite endpoint of the good interval. There are O(n^2) central cubes in total. On them Holder and sum u_Q^p<=C||F||_p^p give

    (sum_central u_Q^tau)^(1/tau)
         <= C n^[2(1/tau-1/p)] ||F||_p.

On noncentral good cubes use the gap bound of Section 6 and O(1) cubes per layer. Sum geometric tails from distance H, at most O(n) component intervals. Choose K sufficiently large compared with the exp(Cn) loss divided by delta, obtaining

    (sum_noncentral u_Q^tau)^(1/tau) <= C ||F||_p.

Combining,

    ||(u_Q)||_(ell^tau) <= C n^(2s/d) ||F||_p.             (7.2)

The Besov synthesis of A46's integer proof, Section 3, or the variable-degree synthesis in [sharp-centered-integer-agent71.md](sharp-centered-integer-agent71.md), Section 5, applies directly to the derivative estimates (5.3): with m>s, for tau>=1 group pieces by dyadic effective scale ell_Q/n, use bounded overlap, Holder on their supports, Young and Taylor remainder, and sum the dyadic kernel (t/lambda)^(-s) min(1,(t/lambda)^m); for tau<1 use tau-power subadditivity and compact-support rescaling, L_p convolution on the inner ball and Schwartz decay outside. These arguments give

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||(u_Q)||_(ell^tau).

They hold first for finite subfamilies then pass by L_p convergence of the nonnegative partition and Fatou on the convolutions. Together with (7.2) this proves (1.1). No complex branch is assumed single-valued except when the exact radial exponent supports warrant it.

## 8. Compact mixed parameters and proof of Theorem B

By translation and dilation take b_*=0, w_*=1. Thus 1<=w_i<=D, |b_i|<=D. Choose a fixed R_c sufficiently large in terms of D; all A_i=(w_i^2+|b_i|^2)^(1/2)<=R_c/16. For z in a fixed complex neighborhood of the real unit sphere and |t|<=1/R_c, define

    H(t,z)=sum_i a_i (z dot z-2t z dot b_i+t^2 A_i^2)^(-N).

Shrink the neighborhood and enlarge R_c so the bracket is in a fixed positive-real neighborhood of 1 for z near each unit direction and all such t. The positive branch is holomorphic throughout. At positive real t, F(z/t)=t^(2N) H(t,z), by the factorization of the quadratic; as t goes around |t|=1/R_c choose the continuous branch of t^(2N) and the corresponding continuation of F. The identity continues along this circle. Section 6 (with all atoms near) bounds F in a fixed normalized complex polydisk about every circle point, so uniformly in z near the real sphere and |t|=1/R_c,

    |H(t,z)| <= C_D exp(C n) ||F||_p.

The factor |t^(-2N)|=R_c^(2N) is fixed. Cauchy's formula in t gives a convergent expansion H(t,z)=sum_(j>=0) H_j(z)t^j, with

    |H_j(z)| <= C_D exp(C n) R_c^j ||F||_p                (8.1)

on a fixed smaller neighborhood. This recovers the far multipole coefficients without any moment condition-number estimate.

Set j_0=max(0,floor(beta-2N)+1) and epsilon_0=2N+j_0-beta>0. L_p membership forces H_j to vanish for j<j_0. In fact if the first nonzero coefficient at such j is nonzero at a real unit direction, continuity and the uniform expansion imply a cone on which |F(r theta)|>=c r^(-2N-j) for all large r, contradicting polar L_p integrability (including the equality case). Each H_j is homogeneous of degree -2N-j under positive real scaling of z, as follows directly from the bracket, so vanishing on the sphere implies vanishing on a real open annulus and then holomorphically on the smaller complex neighborhood by the identity theorem on real coordinate boxes. Induction proves the claim. In particular for r>=2R_c,

    sup_z |F(r z)| <= C_D exp(Cn) r^(-2N-j_0)||F||_p,       (8.2)

and after truncation at J>=j_0,

    sup_z |F(r z)-r^(-2N)sum_(j=0)^J H_j(z)r^(-j)|
        <= C_D exp(Cn) r^(-2N) (R_c/r)^(J+1) ||F||_p.     (8.3)

Here z stays in the fixed complex neighborhood of the unit sphere.

The truncated expression has an exact algebraic form useful for local derivatives:

    r^(-2N) (z dot z)^(-N-J) P_(J,r)(z),
        deg P_(J,r)<=2J.

Indeed expand the binomial series in (-2t z dot b_i+t^2 A_i^2)/(z dot z). A term with h factors contributing t-degree j has numerator z-degree 2h-j, and clearing the common denominator power N+J adds 2(J-h), giving 2J-j<=2J. This exact degree identity was also used in A71's [bounded-diameter spectral proof](bounded-diameter-spectral-agent71.md) and its checked [DenseRational71.lean](../sims/DenseRational71.lean).

Return to the adaptive Whitney cubes of Section 5. Those with centers in a fixed bounded ball of radius O(R_c) number O_D(1), since rho>=1 and their sizes are bounded below by (5.1). For them use (5.3), local degree M_Q=O(n), v_Q=u_Q. For the other cubes use dyadic shells r=|x_Q| comparable to 2^k (2R_c), k>=0. Here rho comparable to r, so there are O_d(1) cubes per shell and ell_Q comparable to r. With a fixed sufficiently small, the complex polydisk in normalized cube coordinates maps under y-->z=y/r into the neighborhood in (8.3). Choose

    J_Q=j_0+ceil(K_1 n/(k+1)),     M_Q=J_Q+1.

Since log(r/R_c)>=c(k+1), (8.3) makes the local normalized remainder <=C e^(-n) r^(-2N-j_0)||F||_p by choosing K_1 large. All fixed derivatives in the normalized coordinates on smaller cubes have this bound by Cauchy. For the truncated term use the polynomial form above. Its weight (z dot z)^(-N-J_Q) and reciprocal on the enlarged real cube are bounded by exp(C (J_Q+1)); the weight is holomorphic with that bound on a larger polydisk. Truncating the weight's Taylor series at degree O(J_Q+1) makes its error in fixed derivatives exponentially small, small enough to absorb the exp(C (J_Q+1)) bound for the numerator polynomial's real L_p norm obtained by dividing by the weight. The product polynomial has degree O(J_Q+1) and local L_p norm bounded by the exact truncated term's norm. Apply interior polynomial Bernstein to both polynomials and the product-rule error, as in A46's integer local inverse proof, then add the controlled multipole remainder. This gives for |alpha|<=m,

    ||partial^alpha F_Q||_p <= C_m (M_Q/ell_Q)^|alpha| v_Q,
    v_Q=u_Q+C e^(-n) r^(-epsilon_0)||F||_p,

using ell_Q^beta comparable to r^beta for the remainder's L_p scaling. The inner and outer v_Q obey sum v_Q^p<=C||F||_p^p by bounded overlap and geometric summation. The far v_Q also obey v_Q<=C exp(Cn) 2^(-epsilon_0 k)||F||_p by (8.2).

Apply variable-degree Besov synthesis (Section 5 of [sharp-centered-integer-agent71.md](sharp-centered-integer-agent71.md), or Section 7 above with the effective scale ell_Q/M_Q), giving

    ||F||_(dot B^s_(tau,tau))
         <= C ||(M_Q^s v_Q)||_(ell^tau).

For k<=A n, with A fixed large, d>=2 gives the total degree budget

    sum_(central Q) M_Q^d
       <= C_D [n^d+sum_(k<=A n)(1+n/(k+1))^d] <= C_D' n^d,

since sum_(k>=0)(k+1)^(-d)<infinity. Critical Holder on these cubes and the ell^p bound for v yield C n^s||F||_p. For k>A n, M_Q is uniformly bounded and the geometric v_Q estimate yields a bounded ell^tau norm if A is large enough in terms of epsilon_0 and the exp(Cn) constant. This proves (1.2). There is no nonresonance restriction because exact L_p cancellation gives epsilon_0>0 even at a resonance, and compact relative parameters have only one far scale interval. The constants can depend on D.

## 9. Evidence, limitations, and next directions

The proof's new algebraic mechanism is (3.2), the null-coordinate affine reduction, with the finite-root recurrence (2.2). It produces a linear exponential analytic observation bound, independent of all collisions. The earlier all-real Wronskian exponent n^(5/2) is therefore unnecessary for local and radial-gap observations. The main remaining full-dictionary loss is geometric: O(n^2) effective Whitney cubes multiplied by a uniform n-degree at each cube. Eliminating this loss requires a weighted spatial degree budget and localized observations across a cluster tree, not another proof of fixed-n finiteness. Compact mixed parameters avoid that loss by the exact multipole degree decrease.

The earlier Lean finite-root and multipole algebra is checked, but the new complex null-coordinate continuation and full analytic inequalities are ordinary mathematics, not end-to-end Lean-formalized. Source: Morten Nielsen, https://arxiv.org/abs/2612.06542v1, Problem 5.3.1(b). The proof builds directly on A46's exact Laurent support, merge-tree count and Besov synthesis, with the improved continuation mechanism and compact mixed-parameter theorem new here. Independent nonauthor review and comprehensive external priority remain open. No new original-problem count.
