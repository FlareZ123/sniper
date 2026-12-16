# Logarithmic real Laurent-gap localization and sharp separated radial-group profiles

Agent 23, 2026-12-11, #4265. Author-level analytic result. The gap lemma works for all real N>1 and arbitrary full-span mixed parameters, without a fractional-to-integer reference. It removes the O(n)-depth gap-localization bottleneck, but does not yet supply the missing weighted local degree estimate for the unrestricted dictionary. The separated radial-group theorem below gives new sharp mixed-width profiles for every p>1, including unrestricted widths within each concentric hemisphere.

## 1. Statements

Use the source notation d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p, gamma=beta-2N. Assume gamma is not a nonnegative integer. Let F=sum_i a_i (w_i^2+|x-b_i|^2)^(-N) in Lp. For an anchor c in R^d define A_i=(w_i^2+|b_i-c|^2)^(1/2).

**A. Logarithmic-depth gap theorem.** Suppose a fixed near/far split of parameters satisfies A_i<=R_a/16 for near labels and A_i>=16R_b for far labels, R_a<=R_b. The upper endpoint can be infinity if all labels are near. There exist constants C,H_0>0 and delta_0>0 depending on d,N,p (not n or parameter scale ratios), and a fixed complex neighborhood U of the real unit sphere, such that with H=H_0 log(2+n),
    r^beta sup_(z in U)|F(c+r z)|
       <= C [exp(-delta_0(log(r/R_a)-H))
               +exp(-delta_0(log(R_b/r)-H))] ||F||_p             (1)
whenever log(r/R_a)>=H and log(R_b/r)>=H. The upper-endpoint term is omitted at infinity. The same bound holds for every fixed normalized derivative r^(beta+|mu|) partial_x^mu F at x=c+r omega, after changing C and shrinking U. Thus in A71's compressed Whitney gap geometry, only O(n log(2+n)) cubes need to be kept as central; the remaining cubes have degree-one mass estimates whose ell^tau norm can be made O(n^(-B)||F||p) for any prescribed fixed B by increasing H_0. This statement is uniform in arbitrary center configurations and width ratios. It improves the prior O(n)-depth full-span gap localization, not by itself the global n^[s(1+1/d)] exponent.

**B. Radial localization for one group.** If all A_i belong to [a,b], 0<a<=b, and F in Lp, then for a fixed sufficiently large C_1 and constants c_1,C_mu,
    r^(beta+|mu|)|partial^mu F(c+r omega)|
     <= C_mu (r/[a (2+n)^(-C_1)])^beta ||F||p,
                 0<r<=a (2+n)^(-C_1),
    r^(beta+|mu|)|partial^mu F(c+r omega)|
     <= C_mu ([b (2+n)^C_1]/r)^delta_- ||F||p,
                 r>=b (2+n)^C_1,                              (2)
where delta_-=min_{j>=0:2N+j>beta}(2N+j-beta)>0. Constants uniform in omega and all atom parameters. Individual atoms need not be Lp; only the full group must be. These are polynomial (not exponential) radii of radial mass localization.

**C. Cancellation-safe radial group synthesis.** Let F=sum_(j=1)^g F_j, each F_j an Lp sum of n_j active atoms, with the same anchor c and all its parameter radii A_i in [a_j,b_j]. Suppose the intervals are ordered and
    a_(j+1)/b_j >= A (2+n_j)^C_1 (2+n_(j+1))^C_1,             (3)
where the exponent and A are sufficiently large depending on d,N,p and fixed parameters, independent of g. Then
    c (sum_j ||F_j||p^p)^(1/p) <= ||F||p
       <= C (sum_j ||F_j||p^p)^(1/p).
Moreover, if the individual groups have Bernstein bounds ||F_j||B<=C D_j^(s/d)||F_j||p, D_j>=1, with uniform constant, then
    ||F||B <= C [sum_j D_j]^(s/d) ||F||p.                       (4)
This holds for all s>0, including tau<1 and 1<p<2; no interpolation from an unjustified ell^p LP bound is needed. The groups' centers, widths, and internal cancellations are completely unrestricted subject to their own given inverse bounds and radial ranges.

In particular, for arbitrarily many concentric parameter hemispheres
    |b_i-c|^2+w_i^2=R_j^2  (i in group j),
with R_(j+1)/R_j satisfying (3) and each F_j in Lp, the sharp profile is
    [sum_j n_j^d]^(s/d).                                        (5)
Here sharp means the uniform upper and a matching lower over this class for every list of sufficiently large n_j, with arbitrarily large separation allowed. The group widths may vary independently and approach zero within each hemisphere; center sets may have full physical affine span. The individual upper/lower is A87's [sharp all-real hyperbolic hyperplane theorem](sharp-real-hyperbolic-hyperplanes-agent87.md). The same upper profile holds for groups on different permitted parameter hyperplanes or for compact mixed clouds, provided their ranges satisfy (3). For arbitrary groups one can take D_j=n_j^(d+1) from A71, or for common-width projection-compressed groups take D_j=H_d(n_j,M_j) from [A23](projection-compressed-agent23.md). This is a new all-p separated mixed-width result different from spectral separation (which required p=2, individual atom integrability, and common widths within a group). We do not claim (3) is necessary, or that C holds when the groups individually fail Lp and only the sum has tail cancellation.

## 2. Elementary exponential-sum coefficient lemma

For a fixed delta>0 and kappa>0 consider positive distinct rates lambda_i in [delta,C J] with pairwise consecutive gaps >=kappa and m<=C J, J>=1. Let
    g(t)=sum_(i=1)^m c_i exp(-lambda_i t), t>=0.
For all 1<p<infinity,
    |c_i| <= C J^A exp(C_0 lambda_i log(2+J)) ||g||_(Lp(0,infty)).
                                                                    (6)
All constants depend only on the fixed rate bounds, gap and p. We give an exact dual construction (no condition number assumption).

For p=2 the Gram matrix of exponentials is G_(ij)=1/(lambda_i+lambda_j). Write B_i(z)=product_(j!=i)(z-lambda_j)/(z+lambda_j). The proper rational function
    H_i(z)=[2lambda_i/(z+lambda_i)] B_i(z)/B_i(lambda_i)
is the Laplace transform of an exponential sum h_i with real coefficients, by partial fractions at the distinct negative poles. Since H_i(lambda_j)=delta_ij, h_i is dual to the ith basis vector. Its L2 norm squared equals the coefficient of exp(-lambda_i t) in h_i, because all other pairings vanish. That coefficient is the residue at z=-lambda_i, namely
    ||h_i||2^2=2lambda_i product_(j!=i)
                    ((lambda_i+lambda_j)/(lambda_i-lambda_j))^2.
Cauchy-Schwarz proves (6) at p=2: after sorting, the logarithm of the product is at most
    sum_(j!=i) 2lambda_i/|lambda_i-lambda_j|
       <= C_kappa lambda_i log(2+m)
using log(1+x)<=x. The extra sqrt(lambda_i) is polynomial in J.

For p<2 use the exact evaluation bound ||g||infty<=sqrt(2 sum lambda_i)||g||2. To see it, the rational function 1-B(z), B(z)=product_j(z-lambda_j)/(z+lambda_j), is the Laplace transform of an exponential sum h with every evaluation H(lambda_j)=1. Thus h represents evaluation g(0) on the span, and ||h||2^2 is the sum of its partial-fraction coefficients. Expanding 1-B(z) at infinity gives this sum exactly 2 sum lambda_i. For any t>=0 apply the same bound to g(t+.), whose L2 norm is at most ||g||2. Now
    ||g||2^2 <= ||g||infty^(2-p)||g||p^p
gives ||g||2 <= (2 sum lambda_i)^(1/p-1/2)||g||p, polynomial in J. For p>2 apply the L2 coefficient result to exp(-t)g(t), since Holder gives ||exp(-t)g||2<=C_p||g||p; the rates are shifted by 1, retain their gaps, and exp(C(lambda_i+1) log J) adds only a polynomial factor. This proves (6).

Consequently for any prescribed epsilon>0, with H=C_2 log(2+J) sufficiently large,
    |g(t)| <= C epsilon exp(-delta (t-H))||g||p, t>=H,
    ||g||_(Lp(H,infty)) <= epsilon ||g||p.                        (7)
Indeed after (6) the sum of exp(-lambda_i (t-C_0 log(2+J))) is at most exp(-delta u)/(1-exp(-kappa u)) for u>=1. Increase C_2 to absorb J^A, constants, and epsilon. The same proof allows coefficients depending on omega in a measure space, pointwise in omega and then in its Lp norm. Exact dual identities and evaluation identity were tested with rational arithmetic in [cauchy_gap23.py](../sims/cauchy_gap23.py), 396 systems / 2574 duals PASS; this tests only the finite algebra.

Here is the useful two-endpoint consequence. Let f(t)=g_-(t)+g_+(L-t) on [0,L], each g a half-line exponential sum with its own rates as above. If L>=2H, then
    ||g_-||_(Lp(0,infty)) + ||g_+||_(Lp(0,infty))
           <= C ||f||_(Lp(0,L)).                                (8)
On the left half, ||g_-||>= (1-epsilon^p)^(1/p)||g_-||_(full) and ||g_+(L-.)||<=epsilon||g_+||_(full). Apply the triangle inequality, and interchange roles on the right half. Add the two inequalities and absorb for epsilon small, e.g. 1/4. The proof is valid separately for each omega with uniform constants, so the two half-line Lp(dt d omega) norms have the same bound. In particular (6) now bounds each endpoint-normalized coefficient in Lp(d omega) by the full finite-interval Lp norm. This is a real-variable separation of the two Laurent exponent strings; it does not observe either near or far atom sum individually.

## 3. Application to mixed rational gaps

Use [A71 null-coordinate continuation](null-coordinate-linear-degree-agent71.md), exact blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, and [A71 compressed gap geometry](compressed-variable-gap-degree-agent71.md), exact blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Section 3, for the following already established coefficient bounds. On a near/far gap, with the positive real branches,
    F_-(c+r z)=r^(-2N) sum_(j>=0) B_j(z) r^(-j),
    F_+(c+r z)=sum_(j>=0) A_j(z) r^j.
Here the series converge throughout the gap and a fixed complex angular neighborhood U. At their respective finite endpoints,
    sup_U |B_j| R_a^(beta-2N-j) <= C exp(C n)||F||p,
    sup_U |A_j| R_b^(beta+j) <= C exp(C n)||F||p.                (9)
These bounds are cancellation-safe because the original continuation observes the full sum; the monodromy or disjoint Laurent support isolates the coefficient strings. For the root interval with infinite upper endpoint and no far set, Lp membership forces B_j=0 for beta-2N-j>=0. Indeed if the leading nonzero coefficient at such an index were nonzero on the real sphere, continuity on an open cone and the convergent expansion would contradict integrability at infinity.

Let L=log(R_b/R_a) and t=log(r/R_a). Work on the slightly shrunken interval t in [t_0,L-t_0] with a fixed t_0>0, omitting the upper restriction at infinity. Let J=ceil(C_3 n)+J_0 with fixed J_0>max(0,gamma) and C_3 large. Truncate both series after j=J. By (9), the normalized error r^beta times the absolute error on U is bounded by
    C exp(-n)[exp(-c(t-t_0))+exp(-c(L-t_0-t))] ||F||p,          (10)
because (R_a/r)^(j-gamma) and (r/R_b)^(beta+j) are geometrically small for all omitted j, and the fixed margin absorbs exp(Cn). The second term is absent at infinity. This also shows that the Lp error on the real radial interval, in dt d omega measure, is O(exp(-n)||F||p) independent of the interval length. By polar coordinates the exact normalized function r^beta F has Lp(dt d omega) norm <=||F||p. Hence the truncated normalized sum has norm <=C||F||p.

On a finite interval, with t'=t-t_0 and L'=L-2t_0, the truncated normalized sum is exactly g_-(t',omega)+g_+(L'-t',omega), with negative exponents from gamma-j<0 and positive exponents from beta+j and any gamma-j>0. All rate magnitudes are >=delta_0=min(beta,dist(gamma,Z_(>=0)))>0 (if gamma<0 use distance to 0). Each sign set has consecutive rate gaps >=1: the near rates are a single integer-spaced string on each sign, and the far positive string begins at beta, while every positive near rate is <=beta-2N<beta-2. Thus (6)--(8) apply with m<=2J+2 and max lambda<=C J. If L' is short, mark the whole interval central. Otherwise (8) bounds the half-line norms by C||F||p, and (6) bounds each coefficient in Lp(S^(d-1)) normalized at its corresponding endpoint. At infinity use just the decaying half-line, whose norm is already controlled; no growing coefficients survive.

To pass to complex angular observation, each A_j is homogeneous polynomial of degree j. Each B_j has the form
    B_j(z)=(z dot z)^(-N-j) P_j(z), deg_homogeneous P_j=j.
Indeed the hth binomial term contributing order j has numerator z-degree 2h-j, and clearing the common weight multiplies by (z dot z)^(j-h), giving degree j. On the real sphere the weight is one. A homogeneous polynomial of degree j has Lp norm on the unit ball at most its sphere Lp norm times a fixed constant (integrate the exact radial power). The elementary polynomial real-to-complex extrapolation on a fixed ball (A71 null-coordinate proof, Section 4) therefore bounds its sup on a fixed complex neighborhood of the sphere by C^(j+1) times the sphere Lp norm. The reciprocal weight has the same exponential-in-j bound on a smaller fixed U where z dot z stays near 1. Consequently each endpoint coefficient in (6) also has complex angular sup bounded by
    C J^A exp(C_4 lambda_i log(2+J)) ||F||p,
since j<=C(1+lambda_i), with delta_0>0 fixed. Sum as in (7) for t' or L'-t'>=C_5 log(2+J). Together with (10) this proves (1), with a fixed enlargement of H to cover the t_0 margin. If desired reduce delta_0 to absorb the residual error exponent. Cauchy's formula in the fixed complex angular neighborhood gives the stated normalized derivatives at every real direction. In particular the error bound applies on each fixed enlarged normalized physical cube in the good radial annulus.

For A71's good interval geometry, there are O(n) intervals and O(1) assigned cubes per dyadic layer, and O(n) bad cubes. Mark all bad cubes and all good layers within H_1=C_6 log(2+n) of a finite endpoint. This is O(n log(2+n)) central cubes, even with arbitrarily large width/center ratios. In the rest, (1) gives an envelope of degree-one masses with geometric decay away from the endpoints. Increasing C_6 absorbs the O(n) intervals and any fixed power n^B; thus the noncentral ell^tau bound asserted in A holds. The global degree budget still needs a weighted local estimate on central cubes. If one obtains the A87-type local degree O(1+rho G+log n) with int G^d<=C n^d for all real N, this new gap lemma would close n^s also in d=2, since n log^(d+1)(2+n)<=C_d n^d for d>=2.

## 4. One-sided radial mass localization

The proof of B is the same half-line argument with only one string, so no sign splitting or assumption of a large gap is needed. At radius a/16 there are only far atoms; (9) gives the Taylor coefficient bound from the full group Lp norm. Restrict to r=(a/16)e^(-t_0-t), t>=0, with the same fixed margin and truncation J=ceil(C_3 n)+J_0. The normalized truncated series has rates beta+j, all positive and spaced 1, and half-line Lp norm <=C||F||p by polar coordinates and (10). Apply (6) and angular extrapolation, then sum for t>=C_5 log(2+J). Its smallest rate is beta, so the exact decay factor exp(-beta(t-H)) follows. The error (10) also has at least this decay because the omitted rates are beta+J+1 and larger. At radius 16b only near atoms occur; the terms with 2N+j<=beta vanish by Lp membership, and the remaining rates are 2N+j-beta>=delta_- spaced 1. Repeat on the outward half-line r=16b e^(t_0+t). Absorb the fixed constants 16,e^t0 and J/n into (2+n)^C_1 by increasing C_1. Cauchy gives all fixed derivative orders. This proves (2) with the specified exponents, uniform also when the group's atoms individually fail Lp. No separate estimate of individual coefficients of the dictionary is involved.

## 5. Stable radial group norm and tails

For each group set A_j^mass=||F_j||p. Choose dyadic core intervals [l_j,u_j] with l_j smaller than a_j(2+n_j)^(-C_1) by a sufficiently large fixed factor, u_j larger than b_j(2+n_j)^C_1 by a sufficiently large fixed factor, including harmless dyadic rounding. By (2) for r<=l_j,
    r^(beta+|mu|)|partial^mu F_j(c+r omega)|
          <= C_mu epsilon (r/l_j)^beta A_j^mass;
for r>=u_j the corresponding bound is C_mu epsilon (u_j/r)^delta_- A_j^mass. The fixed factor can make epsilon arbitrarily small for all fixed derivative orders needed. Take A in (3) so that l_(j+1)>=16u_j, with the fixed-factor expansions and rounding included. The cores and their fixed twofold enlargements are then disjoint.

Integrate these envelopes in polar coordinates: the Lp mass outside a group's core is <=C epsilon A_j^mass. On the core of j, every group k!=j has Lp mass <=C epsilon 16^(-delta_*|j-k|) A_k^mass, delta_*=min(beta,delta_-)>0, by iterating the core separation and integrating the appropriate tail over a half-line. Thus
    (1-C epsilon) A_j^mass <= ||F||_(Lp(core_j))
                 + C epsilon sum_(k!=j) 16^(-delta_*|j-k|) A_k^mass.
Take ell^p across j, apply discrete Young's inequality to the geometric sequence, and absorb for small epsilon. The cores are disjoint, giving the lower norm inequality of C.

Choose a smooth radial cutoff chi_j equal to one on [l_j,u_j] and supported in [l_j/2,2u_j], with derivative cost O_mu(r^(-|mu|)) in its transition regions. Write U_j=chi_j F_j, T_j=(1-chi_j)F_j. The U_j have disjoint supports. For the tails use a smooth partition eta_k on dyadic radial shells 2^(k-1)<=r<=2^(k+1), with derivative cost O(2^(-k|mu|)). The sum of eta_k is one off c. On each shell,
    ||partial^mu(eta_k sum_j T_j)||p <= C_mu 2^(-k|mu|)
                                  sum_j d_(k,j) A_j^mass,        (11)
where d_(k,j) is the sum of an inner string C epsilon 2^(-beta (L_j-k)_+) supported k<=L_j+1, and an outer string C epsilon 2^(-delta_- (k-U_j)_+) supported k>=U_j-1; L_j=log_2 l_j, U_j=log_2 u_j. The bound follows from (2) on every region where the tail or a cutoff derivative is nonzero, with volume 2^(kd) canceling 2^(-k beta p). For each j, the sum of d_(k,j)^q over k is <=C_q epsilon^q for every fixed q>0. For each k, the sum over j has the same bound, because the two endpoint lists are separated by at least 4 dyadic steps. Thus the positive matrix acts on every ell^q with norm <=C_q epsilon: for q<=1 use q-power subadditivity and column sum of d^q; for q>1 weighted Holder and the row/column sums of d. Taking q=p in (11) at derivative order zero, bounded shell overlap shows ||sum T_j||p<=C epsilon||(A_j^mass)||ell^p. The disjoint U_j give the remaining upper norm inequality.

For the Besov tail estimate let V_k=sum_j d_(k,j) A_j^mass. Each piece eta_k sum T_j has support in a ball of radius O(2^k) and derivative Lp bounds as in (11). The elementary degree-one compact-piece synthesis of A71, Section 6, gives
    ||sum_j T_j||B <= C ||(V_k)||ell^tau
                    <= C epsilon ||(A_j^mass)||ell^tau.         (12)
For clarity, for tau>=1 the zeroth and Lth derivative Ltau bounds on a piece are C 2^(ks)V_k and C 2^(k(s-L))V_k for fixed integer L>s. The annular convolution with all moments zero gives the weighted block bound C min((t/2^k)^(L-s),(t/2^k)^(-s))V_k; sum via discrete Young. For tau<1 use the Lp convolution/Taylor estimate on an enlarged ball and the L1 mass with Schwartz decay outside. For large t the weighted block bound is C(2^k/t)^(d-beta)V_k from the L1 mass; for small t it is C(t/2^k)^(L-s)V_k with sufficiently rapid outside decay. Both geometric strings are summable, so tau-power subadditivity suffices. Passing from finite shell sums uses convergence in Lp and Fatou on each convolution, as in A71. The same proof for a single tail gives ||T_j||B<=C epsilon A_j^mass.

## 6. Disjoint main-piece synthesis for every tau

Each U_j=F_j-T_j has B norm <=C(D_j^(s/d)+epsilon) A_j^mass by the given group bound and (12). For tau<=1, LP tau-power subadditivity immediately bounds ||sum U_j||B^tau by sum ||U_j||B^tau. For tau>=1 use the homogeneous finite difference norm for smooth compactly supported functions,
    ||u||B^tau ~ integral_R^d ||Delta_h^L u||tau^tau |h|^(-d-s tau) dh,
with integer L>s. At a fixed (x,h) at most L+1 of the disjoint-support functions U_j contribute to Delta_h^L sum U_j(x), because this difference uses only the L+1 evaluation points x,x+h,...,x+Lh. Hence its tau-power is <=(L+1)^(tau-1) sum |Delta_h^L U_j(x)|^tau. Integration proves the same disjoint bound with fixed constant. This avoids any p>=2 assumption or potentially invalid small-s interpolation.

One elementary verification of the finite difference norm equivalence for tau>=1 is as follows. In one direction use LP reconstruction and the derivative bound on each smooth band to bound its difference by min(1,(|h|/t)^L)||Delta_t u||tau; dyadic geometric convolution and Minkowski give the integral estimate. The reconstruction for smooth compact functions is valid after applying the difference, including at the low-frequency end by this derivative factor. For the reverse direction choose a nonnegative smooth function rho supported in 1<=|v|<=2 and positive on an open set. Then M(xi)=integral rho(v)|exp(i v dot xi)-1|^(2L)dv is smooth and positive on the fixed annular cutoff support. Express the annular block as the integral in v of the difference Delta_(t v)^L u convolved with the kernel of multiplier
    hat phi(t xi) [exp(-i t v dot xi)-1]^L / M(t xi).
Its L1 norm is uniformly bounded because the rescaled symbol is smooth compact annular with fixed derivative bounds. Minkowski and Jensen, followed by summing t and rescaling h=t v, give the desired reverse bound. No convolution claim on non-Banach Ltau is made, since tau<1 was handled separately.

Combine the main and tail bounds and use critical Holder:
    ||F||B <= C (sum_j D_j^(s tau/d) (A_j^mass)^tau)^(1/tau)
            <= C (sum_j D_j)^(s/d)(sum_j (A_j^mass)^p)^(1/p).
The first inequality also uses D_j>=1 to absorb the tail profile (12). Use the stable group norm from Section 5 to prove (4). In particular the exact individual hemisphere theorem supplies D_j=n_j^d in (5), even when widths are arbitrarily small relative to hemisphere radius and centers span R^d.

For sharpness of (5), use the individual lower constructions in A87's hyperbolic hyperplane theorem, which are on the hemisphere itself, for each sufficiently large n_j. Normalize each group Lp mass to (n_j^d)^(1/p), giving individual B lower c n_j^s (n_j^d)^(1/p). Choose finite dyadic lists capturing a fixed fraction of each group's B quasi-norm. Critical dyadic dilation to radius R_j=2^k_j preserves each Lp mass and shifts its weighted block sequence by k_j. Since each sequence is in ell^tau, as gaps k_(j+1)-k_j tend to infinity the witness lists become disjoint and every other group's contribution to a group's witness list tends to zero. This uses reverse triangle for tau>=1, and |a|^tau<=|a+b|^tau+|b|^tau for tau<1. For the finite list of groups choose gaps large enough to get a uniform fixed lower fraction, and also satisfy (3). Their Lp norm is bounded above by C(sum n_j^d)^(1/p) by Section 5. The B lower is c(sum n_j^d)^(1/tau), since s tau + d tau/p=d. Divide to get (5). This proves sharpness over the separated class, not at every prescribed finite separation or for unrestricted groups.

## 7. Scope and next route

The new gap argument uses real half-line exponential duality after finite analytic truncation, not an integer reference or coefficient norm of the raw atoms. It handles arbitrary fractional powers and full physical span; the inherited endpoint estimates (9) are explicit and already independently reviewed at author-level analytic standard. A separate weighted local-degree estimate is still needed for the sharp unrestricted n^s result. The constants for A and B deteriorate as delta_0 approaches zero; no uniform near-resonance logarithmic-depth bound is claimed here. C assumes individual group Lp membership. It is not automatically true for a globally cancellation-dependent sum whose groups have nonintegrable individual tails; one would need a compensated multipole decomposition. The shell theorem and logarithmic gap lemma await independent review and external priority. No new complete original problem count.
