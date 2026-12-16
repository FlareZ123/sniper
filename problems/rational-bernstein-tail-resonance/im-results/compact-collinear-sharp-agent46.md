# Sharp compact collinear rational Bernstein order at p=2, and subspace extension

Agent46, 2026-12-08. Author-level analytic result; independent mathematical review and scoped external priority pending. No new original-problem count. Source comparison: Nielsen, P5.3.1(b), in [the problem dossier](../README.md); the fixed-width short collinear segment lower bound recorded there has exponent s(d+1)/(2d). This is an upper bound on that subclass, not a resolution of the unrestricted common-width or full-dictionary source question.

## 1. Statements

Use the source's smooth annular Littlewood-Paley cutoff phi, with critical homogeneous Besov quasi-norm
B(F)^tau = sum_{T dyadic>0} T^{s tau} ||Delta_T F||_tau^tau,
where Delta_T has multiplier phi-hat(xi/T), 1/tau=1/2+s/d, s>0.

**Theorem A.** Let d>=2, 1<=k<d, N>=2 an integer, w>0, D<infinity. Let n>=1 and
F(X)=sum_{i=1}^n a_i (w^2+|X-b_i|^2)^(-N) in L2(R^d),
with arbitrary complex coefficients and coincident centers allowed. Suppose all b_i lie in one k-dimensional affine subspace and in a ball of radius Dw. Then

    B(F) <= C(d,N,k,D,s,phi) n^[s(d+k)/(2d)] ||F||_2.

There is no lower separation or bound on local density. All d, including d/2=2N+j for an integer j>=0, are allowed, with L2 membership interpreted literally, not termwise. At k=1 this matches the source lower exponent on arbitrarily short collinear segments. For k>1 only the upper bound is claimed. Scale and translation invariance reduce to w=1 and b_i=(c_i,0), |c_i|<=D, in R^k x R^(d-k).

**Theorem B (localization, more general compact mixed parameters).** In any dimension l>=1, let integer N>=2, G=sum_i a_i (w_i^2+|x-b_i|^2)^(-N) in L2, 1<=w_i<=D, |b_i|<=D. For the l-dimensional critical relation 1/q=1/2+s/l, the contribution to B(G) from frequencies T<=1 is <=C n^(s/2)||G||_2. For every fixed smooth annular multiplier A_R of scale R>=1 and M,K>=0,

    ||(1+|x|/L_R)^M A_R G||_2
       <= C_{M,K} min(1,(n/R)^K) ||G||_2,
    L_R=1+sqrt(n/R).

The multiplier may instead be any fixed smooth compact-frequency function supported away from zero at R=1. Constants depend on fixed cutoffs. Theorem B has no subspace restriction. It improves the far spatial degree O(1+n/log r) of the compact mixed-parameter argument to O(1+n/r) in integrated radial L2. The resulting physical localization scale sqrt(n/R) is crucial, not the global exponential type alone.

## 2. Weighted radial poles and angular polynomial recovery

Write beta=l/2 and A_i=(w_i^2+|b_i|^2)^(1/2)<=B for fixed B. The exterior expansion for real unit theta is

    f_theta(z)=G(z theta)=sum_{j>=0} z^(-2N-j) b_j(theta), |z|>B.

It converges uniformly in theta on |z|>=2B. Put j0=max(0,floor(beta-2N)+1) and epsilon=2N+j0-beta>0. All b_j for j<j0 vanish on the sphere: otherwise the first nonzero coefficient at some direction stays bounded below on an open cone, giving divergent radial L2 integral. The same proof in dimension one uses the two rays. Thus each f_theta has integrable boundary data |t|^((l-1)/2)f_theta(t), including when individual atoms are nonintegrable.

The two roots of the ith denominator are z_i=alpha_i+i h_i and conjugate(z_i), with alpha_i=theta dot b_i and h_i=(A_i^2-alpha_i^2)^(1/2)>=1. In the upper half-plane set

    B_+(z)=prod_i ((z-z_i)/(z-conjugate(z_i)))^N,
    H_+(z)=(-iz)^((l-1)/2) B_+(z) f_theta(z).

B_+ cancels every upper pole (repeated parameters cause no problem); the real-axis boundary modulus equals |t|^((l-1)/2)|f_theta(t)|. The fractional factor uses the log on the right half-plane. At infinity H_+=O(|z|^(-1/2-epsilon)); the small semicircle around zero vanishes. Thus the usual Cauchy integral on the real axis holds; the integral is absolutely convergent at each nonreal point by Cauchy-Schwarz. Reflect for H_-. For |z|=R>=4B, Im z=y>0,

    |z-conjugate(z_i)|^2=|z-z_i|^2+4 y h_i,
    log |B_+(z)|^(-1) <= C sum_i R h_i/(R-B)^2 <= C n/R.

The reflected bound holds below. This cost is much smaller than Cn at large physical radii; no coefficient-size estimate is used.

For dyadic R_j=2^j define
u_j(theta)=(int_{2^j<=|t|<2^(j+1)} |f_theta(t)|^2 |t|^(l-1) dt)^(1/2)
and U_j(theta)=sum_h 2^(-|h-j|/2) u_h(theta). Polar integration (including both signs) and discrete Young give

    sum_j ||U_j||_{L2(S)}^2 <= C ||G||_2^2.

For R comparable to 2^j, the Cauchy formula and shellwise Cauchy-Schwarz yield

    |H_±(z)| <= C R^(-1/2) [1+(R/|Im z|)^(1/2)] U_j(theta).

Indeed, on shells much smaller than R the denominator is >=cR and the L2 norm of the kernel is <=C 2^(h/2)/R; much larger shells cost C 2^(-h/2). On the bounded number of neighboring shells the whole real-axis L2 norm of (t-z)^(-1) is C |Im z|^(-1/2). The resulting circle bound for f_theta has integrable angular singularity |sin arg z|^(-1/2). Cauchy's Laurent coefficient formula on |z|=R and integration over theta now imply

    ||b_h||_{L2(S)} R^(beta-2N-h) <= C exp(Cn/R) ||U_j||_{L2(S)}.     (1)

Here and below constants do not depend on n, radii, coefficients or collisions.

Let q(z)=sum z_a^2 for complex angular z near the real unit sphere. The same binomial expansion of
(q(z)-2t z dot b_i+t^2 A_i^2)^(-N)
gives coefficient B_h(z)=q(z)^(-N-h) P_h(z), where P_h is a homogeneous polynomial of degree h and B_h(theta)=b_h(theta). To see the degree, a term with v binomial factors of total t-degree h has numerator degree 2v-h; after multiplication by q^(h-v) the degree is h. Hence every coefficient vanishing on the sphere vanishes identically in its angular complex domain.

On one fixed small complex neighborhood of the sphere,

    sup |B_h(z)| <= C0^(h+1) ||b_h||_{L2(S)}.                       (2)

Indeed the homogeneous polynomial has unit-ball L2 norm (2h+l)^(-1/2) times its spherical norm. A fixed real cube inside the unit ball controls its supremum on any fixed complex polydisk at cost C^(h+1): in each coordinate choose h+1 nodes from separated equal subintervals with values controlled by local L2 averaging; the Lagrange denominators contain v!(h-v)! and node spacing >=c/h, giving total extrapolation cost C^h times a polynomial factor in h. Equivalently use the tensor product of the univariate L2 polynomial evaluation norms. Fubini gives the stated dimension-fixed estimate. The denominator q is bounded away from zero on the neighborhood. This argument also applies in dimension one.

For a real spatial shell of radius r>=4AB, take R=r/A in (1), with fixed A>2C0 sufficiently large and j with R comparable to 2^j. The angular complex remainder after truncating at J obeys, by (1),(2),

    r^beta sup_z |G(r z)-r^(-2N) sum_{h<=J} r^(-h) B_h(z)|
       <= C exp(C_A n/r) ||U_j||_2 sum_{h>J}(C0/A)^h.          (3)

Here the fixed factor A^(beta-2N) is absorbed. Choose J=J0+ceil(C1 n/r), J0>=j0, C1 sufficiently large. The right side is <=C ||U_j||_2. The same estimate for each fixed number of derivatives in normalized local coordinates follows by Cauchy's estimate on a slightly smaller angular neighborhood.

The truncated model is q^(-N-J)P with deg P<=2J: the hth term has degree h+2(J-h)=2J-h. On a fixed real cube near the sphere, the weight and reciprocal are bounded by exp(C(J+1)); it extends holomorphically to a fixed larger complex cube. Taylor approximate the weight by a polynomial of degree O(J+1) with error and any fixed number of derivatives <=exp(-C'(J+1)), where C' can be chosen arbitrarily large by the degree constant. Multiplication by P preserves the approximation relative to the L2 norm of the model on the larger real cube, since ||P||_2<=exp(C(J+1))||q^(-N-J)P||_2 there. Interior polynomial Bernstein, ||partial^alpha P||_{L2(smaller cube)}<=C_m (deg P+1)^|alpha| ||P||_{L2(larger cube)}, applied also to the approximating product polynomial, controls derivatives of the model by C_m(J+1)^|alpha| times its larger-cube norm. The product-rule error is absorbed by the exponentially small weight approximation. The same reasoning in the inner fixed ball uses the common denominator prod_i (w_i^2+|x-b_i|^2)^N, numerator degree <=2N(n-1), and reciprocal weight analytic on fixed local complex neighborhoods at cost exp(Cn); normalize each quadratic by its value at the cube center. This gives degree O(n) there.

Choose a nonnegative smooth partition of unity into a fixed inner ball and outer dyadic shells r>=r_* (r_* a fixed dyadic constant >=4AB), supported on enlarged annuli of bounded overlap and with derivative bounds C_m r^(-m). Cover each shell by O_l(1) overlapping small ratio cubes where the above estimates apply. Applying (3), the derivative estimates, and the product rule gives, for G_r=cutoff_r G,

    ||partial^alpha G_r||_2 <= C_m r^(-|alpha|) (1+n/r)^|alpha| V_r,
    sum_r V_r^2 <= C ||G||_2^2.                                 (4)

V_r can be taken to be the sum of neighboring shell L2 masses and the shifted geometric average ||U_{j(r/A)}||_2, with a bounded index shift. The inner piece has norm <=||G||_2 and derivative bound C_m n^m||G||_2. Finally the tail masses decay beyond r comparable to n (with constants depending on r_*). Apply (1) at a circle of radius R0 comparable to max(n,4B); exp(Cn/R0) is bounded. Since h>=j0, the spherical L2 norm of r^beta G(r theta) for r>=2R0 is <=C (R0/r)^epsilon ||G||_2. Integrating over dyadic shells and taking the shifted geometric convolution gives, for some epsilon'>0,

    V_r <= C (n/r)^epsilon' ||G||_2,   r>=C n.                 (5)

The constants cover n small, and a slight reduction of epsilon' absorbs any convolution endpoint logarithm.

## 3. Proof of Theorem B

Weighted convolution with a scale-R Schwartz kernel is bounded on L2 with weight (1+|x|/L)^M uniformly when RL>=1, using (1+|x+y|/L)^M <= (1+|x|/L)^M (1+|y|/L)^M and weighted kernel L1. Let L=L_R. Sum the inner and shell pieces with r<=L first; their sum has support |x|<=C L, bounded L2 by ||G||_2 (partition between zero and one). Their weighted output is bounded accordingly. For the remaining shells, use even m>M with the annular multiplier factored as R^(-m) times a smooth annular multiplier times (-Laplacian)^(m/2). By (4), their weighted output is <=

    C (1+r/L)^M [(1+n/r)/(R r)]^m V_r
      <= C (r/L)^(M-m) V_r,    r>L,

because R,L>=1, n<=R L^2. Sum the geometric bound using V_r<=C||G||_2. If R>n, L is comparable to one; use the inner derivative estimate and for every outer r>=r_* the stronger factor [(1+n/r)/(Rr)]^m <=C(n/R)^m/r^m. Choose even m>=K+M+2. This proves the localization estimate, including the arbitrary fixed cutoff at scale one.

For clarity, the one-piece critical Besov estimate used for coarse scales is as follows. A smooth g supported in a ball of radius Cr with ||g||_2<=V and derivatives of fixed integer order m>s bounded by C_m (A/r)^m V, A>=1, obeys B(g)<=C A^s V. Rescale to unit ball. At scales t=1/T<=1, inside an enlarged ball use L2 convolution and Taylor cancellation (all moments of the annular kernel vanish), then Holder on finite volume, giving min(1,(At)^m)V in L_q. Outside, Schwartz decay of the kernel bounds the same quantity by C_L t^(L-l)V times an integrable spatial envelope. For t>=1 the L1 estimate on the piece gives ||phi_t*g||_q<=C t^(-l+l/q) V (in unit coordinates). After weighting by t^(-s), the exponent there is -l/2<0. Sum dyadic scales above/below t=1/A and restore the critical scale factor. This is valid for q<1 because no quasi-Banach Young inequality was used. Independently, the T<=1 part in original coordinates is <=C r^s V for r>=1: for 1<=t<=r, the undifferentiated L2 and Schwartz tail estimates yield r^s t^(-s)V; for t>=r use the L1 estimate and critical scaling to get C (r/t)^(l/2)V. Therefore the coarse contribution of G_r is at most C min(r,1+n/r)^s V_r. For dyadic r<=n this min grows geometrically to sqrt(n) and then decreases geometrically, up to fixed constants. Summing with V_r<=C||G||_2 gives C n^(s/2)||G||_2. For r>=Cn use (5); the bounded number of intermediate shells causes no difficulty. The inner piece coarse contribution is bounded by C||G||_2. For q>=1 use the triangle inequality in L_q and in the dyadic sequence norm; for q<1 use qth power subadditivity instead, with exactly the same geometric sums. Infinite partitions are justified by L2 convergence and Fatou on each convolution. This proves Theorem B.

## 4. Fourier transverse localization

Return to common width 1 in dimension d, centers (c_i,0), k-dimensional parallel variable x, m=d-k transverse variable y. Let f(x)=F(x,0). By the exact tail cancellation in d and restriction of the exterior series, f belongs to L2(R^k). Define P(eta)=sum_i a_i exp(-i c_i dot eta). The Gamma integral for the kernel gives, away from zero,

    F-hat(eta,zeta)=W_d(sqrt(|eta|^2+|zeta|^2)) P(eta),
    f-hat(eta)=W_k(|eta|) P(eta),
    W_l(r)=c_{l,N} r^(N-l/2) int_R exp((N-l/2)v-r cosh v) dv.

The distributional formula follows by integrating Gaussian transforms against test functions; it is valid away from zero even when the kernel is not L1 or L2. Positivity W_l>0 holds for r>0. At r>=1 write

    W_l(r)=e^(-r) r^(N-(l+1)/2) A_l(r).

A_l and its reciprocal are bounded there, with |A_l^(j)(r)| and |(1/A_l)^(j)(r)| <= C_j r^(-j). Indeed, A_l is a positive constant times r^(1/2) int exp(nu v-r(cosh v-1))dv. The lower bound uses |v|<=1/sqrt(r); upper bound uses cosh v-1>=v^2/2. For derivatives use t^j exp(-rt/2)<=C_j r^(-j), t=cosh v-1. The reciprocal follows by the product rule.

We need the restriction bound

    ||f||_2 <= C n^(m/4) ||F||_2.                                (6)

For r>=1 integrate W_d(sqrt(r^2+|zeta|^2))^2 over |zeta|<=sqrt(r), using the above exponential asymptotics. This gives W_k(r)^2 <= C r^(m/2) int W_d(sqrt(r^2+|zeta|^2))^2 dzeta. For 0<r<=1 use W_k(r)=constant*int W_d(sqrt(r^2+|zeta|^2)) dzeta (Gaussian formula and Tonelli), Cauchy-Schwarz on |zeta|<=1, and uniform exponential tails outside; the squared-integral denominator has a uniform positive lower bound on 1<=|zeta|<=2. Thus the same inequality with (1+r)^(m/2) holds globally. By Plancherel it remains to bound the weighted Fourier moment of F by C n^(m/2)||F||_2^2. Here is a direct proof, independent of bounded center diameter. Fix xi and put lambda_i=exp(-i b_i dot xi/(4n)). The exponential sequence P((n+j)xi_parallel/(4n)) satisfies the characteristic recurrence with denominator prod(1-lambda_i z). The coefficient absolute sum of that denominator is <=2^n; the inverse series coefficients are bounded by binomial(n+j-1,j). Consequently its term j=3n is a linear combination of its first n terms with total coefficient absolute sum <=exp(Cn), uniformly in xi, by multiplying the initial numerator by the inverse series. Multiplication by W_d(|xi|) and division by W_d(c|xi|), c=(n+j)/(4n) in [1/4,1/2], yields on |xi|~R>=1 the annular L2 bound C exp(Cn-c0 R)||F||_2 by Plancherel and dilation of F-hat. Below R comparable to n use the trivial annular bound; above sufficiently large Cn the exponential beats every power of R/n. Dyadic summation proves the required moment estimate, and hence (6).

Choose smooth parallel dyadic partition theta0 supported in a fixed ball, theta_R, R dyadic>=1 supported on fixed ratio annuli; use cutoffs tilde theta_R=1 on the respective supports, and f_R=tilde theta_R(D) f. For isotropic dyadic T>=1 let G_{T,R} have multiplier phi-hat((eta,zeta)/T) theta_R(eta) applied to F. It is the convolution in x of f_R with the (x,y) kernel K_{T,R} of

    phi-hat((eta,zeta)/T) theta_R(eta)
      W_d(sqrt(|eta|^2+|zeta|^2))/W_k(|eta|).

Under eta=R u, zeta=sqrt(R) v, multiply this symbol by R^(m/2). Its smooth seminorms, with all polynomial v weights and all fixed derivatives, are bounded by C_L E_{T,R}, where E=0 if T<cR, E=1 for cR<=T<=CR, and E=exp(-c' T) for T>CR. To verify this, u ranges in a fixed annulus, and writing rho=sqrt(R^2|u|^2+R|v|^2), r=R|u|,

    rho-r=|v|^2/(sqrt(|u|^2+|v|^2/R)+|u|)
          >= c min(|v|^2,|v|).

Its derivatives of every fixed order have uniform polynomial bounds in v. The preceding symbol estimates for A_l show that the remaining normalized powers and factors have uniform polynomial bounds with derivatives. Cutoff derivatives have factors R/T, sqrt(R)/T bounded whenever nonzero. When T>CR, rho-r>=c T on the annular support, so split the exponential decay between T and v. Integration by parts in (u,v) proves for arbitrary L

    |K_{T,R}(x,y)| <= C_L E_{T,R} R^k
         (1+R|x|)^(-L)(1+sqrt(R)|y|)^(-L).                  (7)

This uses smooth annular cutoffs; the kernel estimate does not require bandlimited input in y.

Weighted Young in x for each y, followed by integration in y, yields from (7)

    ||(1+|x|/L_R)^M(1+sqrt(R)|y|)^M G_{T,R}||_2
       <= C E_{T,R} R^(-m/4) ||(1+|x|/L_R)^M f_R||_2.

Use Theorem B in dimension k for the right side, followed by (6). Weighted Holder from L2 to L_tau, with sigma=1/tau-1/2=s/d and M chosen sufficiently large, gives

    ||G_{T,R}||_tau <= C E_{T,R} L_R^(k sigma)
          R^(-m sigma/2-m/4) n^(m/4)
          min(1,(n/R)^K) ||F||_2.                           (8)

Indeed the inverse weight has L_{1/sigma} norm at most C L_R^(k sigma) R^(-m sigma/2), also when tau<1 (Holder on the tau-th power). Since sum_T (T^s E_{T,R})^tau <=C R^(s tau), the full high-isotropic-frequency norm of each parallel piece R<=n is bounded by

    C n^(m/4+k sigma/2) R^(s/2-m/4) ||F||_2.

For s>m/2 this geometric sum (or sum of tau-th powers) is dominated by R near n, giving C n^(s/2+k sigma/2)||F||_2. For R>n, L_R is bounded and K can be arbitrarily large, so summation yields the same bound. The use of (6) on each parallel piece separately is harmless since both sums are geometric.

For the low parallel part theta0, with T>=1, choose a fixed nonzero smooth compact transverse annular chi (possible because m>=1) and a cutoff tilde theta0=1 on supp theta0. The multiplier tilde theta0(eta) tilde chi(zeta), with tilde chi=1 on supp chi, is supported away from the origin. Theorem B at scale 1 in dimension d bounds its output weighted by (1+|(x,y)|/sqrt(n))^M in L2 by C||F||_2. Multiply its transform by the smooth compact symbol theta0(eta) chi(zeta)/W_d(sqrt(|eta|^2+|zeta|^2)). This weighted convolution preserves the bound and produces g(x) chi-check(y), g-hat=theta0 P. Consequently ||(1+|x|/sqrt(n))^M g||_2<=C||F||_2. The low-parallel high-isotropic piece is obtained by convolution in x with kernel of symbol phi-hat((eta,zeta)/T) W_d(sqrt(|eta|^2+|zeta|^2)) tilde theta0(eta). On T>=1 its Schwartz kernel seminorms are bounded by C_L exp(-cT): all derivatives in frequency have integrals bounded by a fixed polynomial in T times exp(-cT), since |eta| bounded and isotropic radius comparable to T. Weighted Young in x and integration in y imply weighted L2 norm with weight (1+|(x,y)|/sqrt(n))^M at most C exp(-cT)||F||_2. Holder bounds the L_tau norm by C n^(s/2) exp(-cT)||F||_2, and the T sum is finite.

Theorem B in dimension d handles all T<=1. Combining proves Theorem A for s>m/2. For arbitrary smaller s>0 choose s0>max(s,m/2) and interpolate directly: for theta=s/s0, 1/tau=(1-theta)/2+theta/tau0, use spatial Holder on each Delta_T F and then sequence Holder on T. Plancherel and the fixed annular partition give (sum_T ||Delta_T F||_2^2)^(1/2)<=C||F||_2, so the exponent at s0 scales by theta to s(d+k)/(2d). These Holder arguments work for tau0<1 as well, being applied to nonnegative powers. All decompositions can first be finite and then passed by distributional/L2 convergence of the fixed frequency blocks and Fatou.

## 5. Scope and verification

At k=1, this gives the source's short-segment lower exponent as an upper for every bounded-diameter collinear configuration at p=2 and integer N, including arbitrarily close and repeated centers. The unrestricted center configuration, real noninteger N, and p!=2 remain open here. The proofs of Theorems A and B are analytic and require independent mathematical review. The separate Lean file [WeightedCollinear46.lean](../sims/WeightedCollinear46.lean) checks nine scalar identities/inequalities used in the pole, degree and exponent arguments (Lean 4.36.0-rc2, only standard axioms); it does not purport to formalize the complex-analysis, Fourier or Besov estimates, nor the source statement. No new original count. 
