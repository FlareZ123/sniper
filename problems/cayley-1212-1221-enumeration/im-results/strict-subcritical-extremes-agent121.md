# Sharp subcritical renewal, moving-block Poisson laws, and endpoint fluctuations

Agent 121, issue #4002. This advances [bare renewal and growing defects](bare-renewal-growing-defects-agent121.md) and [sparse critical pressure](sparse-critical-pressure-agent121.md). These are author-level results, not independently reviewed. All limits below are for fixed positive endpoint weight t, unless a small variation of t is explicitly indicated. No existence of the unknown absolute large-block growth limit is assumed.

## 1. Statements

Keep the previous notation: q extras, r=2q+1-p support defect, T_(q,r)=D_(p,q)(t), ordinary normalized bare-to-bare operator A=K_t/lambda(t), positive normalized Perron function phi, w=<1,phi>^2, H_(d,j)=lambda^(-j) G_(d,j), scalar moment c_(d,j)=<phi,H_(d,j)phi>, C_d=sum_j c_(d,j), kappa=C_1. Here d=2j-L-1 for an interior block of L consecutive nonempty sites. Let ell(r)=1+log(r+1), M_+=limsup C_d^(1/d)/ell(d), proved finite and positive in the preceding manuscript.

**Strict-subcritical condition.** Suppose q,r tend to infinity and

    limsup r ell(r)/q < kappa/M_+.                                    (1)

Write h=q/r. Let g_r(x)=-log z_r(x) and a_r(x) be the simple-pole exponent and amplitude for the exact renewal truncated at defect r, as in the earlier manuscript. There is a positive saddle x=x_(q,r) satisfying x g_r'(x)=r/q and x=(r/(kappa q))(1+O(r/q)). Throughout (1), the full coefficient satisfies

    T_(q,r)/lambda^q = (1+o(1)) a_r(x) exp(q g_r(x)) x^(-r)
                       / sqrt(2 pi q [x g_r'(x)+x^2 g_r''(x)]).      (2)

Both endpoints are bare with probability tending to one. In particular the earlier small-constant restriction on r ell(r)/q is replaced by the exact upper-growth threshold kappa/M_+. We make no assertion at equality.

**Moving-type laws.** A type may specify d,j, a size allocation, a site shape, or any measurable subset of the positive interior block weights. A type family S=S_(q,r) may vary with q,r, and its degrees are between 1 and r. Denote by H^S_(d,j) its nonnegative subkernel, by c^S_(d,j)=<phi,H^S_(d,j)phi>, and set

    tau_S=q sum_(d,j) c^S_(d,j) x^d.                                (3)

Write N_S for the number of such interior blocks in a random diagram weighted by t. For any fixed number of disjoint families S_i, and bounded complex y_i with |y_i-1| tau_(S_i)=O(1), uniformly over these choices,

    E prod_i y_i^(N_(S_i)) = exp(sum_i (y_i-1) tau_(S_i))+o(1).        (4)

Consequently when all tau_i stay bounded, the joint law is within o(1) total variation of independent Poisson variables of these possibly moving means. When tau_S tends to infinity, N_S/tau_S tends to 1 in probability. For tau_S=o(1), the family is absent with probability tending to one. In particular, if D_max is the largest positive interior block defect (zero if there is none),

    Pr(D_max<D)=exp(-q sum_(d>=D) C_d x^d)+o(1),                     (5)

uniformly over integer thresholds D>=1, with the sum truncated at r. The same formula holds for the maximum subtree extra count and the maximum nonempty-run length by restricting the kernels to the corresponding event in (3), allowing for the negligible exterior runs. For maxima involving zero-defect blocks, the formulas concern thresholds excluding the ordinary block (e.g. at least two extras, or run length at least two).

**Growing maxima.** If additionally log h=o(log q), set L_*=log q/log h. Then L_* tends to infinity and in probability

    D_max/L_* -> 1,
    max_i q_i/L_* -> 1/2,
    longest consecutive nonempty run/L_* -> 1.                      (6)

In particular even arbitrarily close to the strict subcritical threshold, the largest blocks have only logarithmic-over-logarithmic scale when h is of order log q. The upper and lower bounds include the rich-only and all-single-extra constructions separately; thus the two different maxima in (6) need not occur in the same block.

**Endpoint fluctuations.** Let E be the number of constrained endpoints. For a small log-weight s write lambda(s)=lambda(t exp(s)), and likewise g_r(s,x), a_r(s,x), kappa(s). At s=0 let x be the saddle in (2), and define the explicit center and variance coefficient

    m_(q,r) = q (d/ds)log lambda(s)|_0 + q partial_s g_r(0,x),
    v_t = (d^2/ds^2)log lambda(s)|_0 > 0.                            (7)

Then

    (E-m_(q,r))/sqrt(q) -> Normal(0,v_t),
    E_t[E]=m_(q,r)+o(sqrt(q)),   Var_t(E)/q -> v_t.                  (8)

The center admits the expansion

    m_(q,r)=q D log lambda(t)+r D log kappa(t)+O_t(r^2/q),           (9)

where D=t d/dt. Formula (7), not truncation (9), is used for the entire regime (1). In particular when r=O(sqrt(q)), the first two terms of (9) suffice for the CLT. Any fixed finite collection of disjoint moving-type counts whose intensities converge to finite limits converges jointly with (8) to independent Poisson variables independent of the endpoint Gaussian. Bounded r has the same endpoint CLT with center q D log lambda(t) (and no need for the saddle).

## 2. Optimal-radius truncation and the full saddle

From the scalar-moment norm comparison in the preceding pressure proof, and j<=d+1 (interior), j<=d (exterior), define

    b_d(R)=sum_j R^j(||H_(d,j)||_infty+||f_(d,j)||_infty).

For fixed R>1, b_d(R)<=const R^(d+1)(d+1)^2 C_d. Thus

    limsup b_d(R)^(1/d)/ell(d)<=R M_+.

All kernels have their bounded measurable versions, and the sup bounds can equivalently be essential sup bounds. Choose R>1 so close to one that R theta<1 (theta is the non-Perron spectral radius of A), and constants b>0, epsilon>0 such that

    limsup (1+3 epsilon) r ell(r)/(kappa q)<b<1/(R M_+).

Choose eta<1 with b R M_+<eta. Increasing a fixed degree threshold, for d above it and d<=r we have b_d(R)(b/ell(r))^d<=eta^d. More strongly, for every fixed m>=0, uniformly on |z|<=R, |y|<=b/ell(r),

    sum_(d=m+1)^r b_d(R)|y|^d=O_m(|y|^(m+1)).                     (10)

Proof: put w_r=b/ell(r). It suffices to bound the sum divided by w_r^(m+1) at w_r, since the quotient is increasing in |y|. Split at d0=ceil(C_m log ell(r)), with C_m sufficiently large. Above d0 the geometric eta^d bound gives a bounded quotient. Below d0 use b_d(R)<=(C ell(d))^d. After dividing by w_r^(m+1), bound the remaining factor (C w_r ell(d0))^(d-m-1) by 2^(-(d-m-1)) for large r, and sum the fixed polynomial-in-log(d+1) factor (C ell(d))^(m+1). This is uniformly finite. The same argument applies to boundedly marked subkernels and to derivatives on a slightly smaller disk. If r is small the finite case is absorbed by enlarging constants.

The exact truncated operator B_r(z,y)=zA+O(|y|) in kernel sup norm now has the same uniformly isolated simple pole as before: invert I-B_r away from a fixed small neighborhood of z=1 by a Neumann perturbation of I-zA; near 1 the isolated eigenvalue mu(z,y)=z+O(|y|) and its z-derivative 1+O(|y|) follow by the Riesz contour and Cauchy estimate in z. It has exactly one solution mu=1 near 1, simple and analytic; the residue formula gives g_r(y)=kappa y+O(|y|^2), a_r(y)=w+O(|y|). Subtracting the pole gives the uniform coefficient identity

    [z^q] <E_r(z,y),(I-B_r(z,y))^(-1)E_r(z,y)>
       = a_r(y) exp(q g_r(y))+O(R_1^(-q)),                          (11)

where 1<R_1<R and the estimates hold on the same y disk. Here E_r is the exterior vector, not the endpoint statistic. All identities are analytic; only the defect-r coefficient of the truncated series is used. Because r=o(q), the no-bare remainder has no contribution. There is no invocation of analytic convergence of the untruncated positive activity series.

For real y in a neighborhood of r/(kappa q), the circle of radius epsilon y centered at y stays in the disk, by the strict margin in (1). Thus g_r'=kappa+O(y), g_r''=O(1); the function y g_r'(y) is strictly increasing there, and the saddle x exists and has the claimed expansion. The circle of radius (1+epsilon)x centered at zero is also in the disk. Cauchy's inequality for g_r(y)-kappa y gives

    sum_(d>=2) d^j |[y^d]g_r(y)| x^d=O_j(x^2) (j fixed).

Consequently Re(g_r(x exp(iu))-g_r(x))<=-(kappa x-O(x^2))(1-cos u). On |u|<=r^(-2/5), Taylor's formula at the saddle gives the exponent -q sigma^2 u^2/2+O(r |u|^3), sigma^2=x g_r'(x)+x^2 g_r''(x)=(r/q)(1+O(x)). Integrating the central arc gives (2); the remaining arcs are exponentially smaller, and the R_1^(-q) error in (11) remains negligible after extracting [y^r] on the same circle. All constants are uniform with a strict margin in (1). If we replace both exterior vectors by 1, the pole is unchanged and the amplitude changes by O(x), so the coefficient changes by relative o(1). Nonnegative exact coefficients prove the endpoint-bare assertion.

## 3. Uniform control of growing degrees

Define D0=ceil(3 log q/log h)+3. For any fixed R as in Section 2,

    q sum_(D0<d<=r) b_d(R) x^d=o(1),
    D0 x=o(1),    D0 r^(-2/5)=o(1).                               (12)

For the proof, if h>=sqrt(q), D0 is bounded and log h is large. Otherwise r>sqrt(q) and (1) implies h>=c ell(r)>=c' log q, hence log h>=log log q-O(1). In both cases for d<=(log q)^2 we have b_d(R)x^d <=(C log log q/h)^d, whose base has logarithm -(1-o(1))log h (because log log log q=o(log h)). Sum the geometric tail above D0: q exp(-(1-o(1)) D0 log h)=o(1). For d>(log q)^2 the strict eta^d bound in Section 2 makes the tail negligible even multiplied by q. If one of the ranges is empty it contributes zero. The same case split shows D0 x=o(1) and D0 r^(-2/5)=o(1), using D0=O(log q/log log q) when h<sqrt(q). These bounds require no rate of convergence to M_+.

For any fixed epsilon>0 the first bound of (12) also holds above D=(1+epsilon)log q/log h rounded up, since q exp(-(1-o(1))D log h)=q^(-epsilon+o(1)). In particular it applies when this threshold diverges. We use D0 for a common safe cutoff when comparing marked poles.

## 4. Moving-type Poisson and concentration estimates

For finitely many disjoint families of positive subkernels H^i_(d,j), mark each by an activity y_i. The operator differs from B_r by sum_i (y_i-1) L_i(z,u), with

    L_i(z,u)=sum_(d=1)^r sum_j u^d z^j H^i_(d,j).

Each subkernel is nonnegative and dominated by its unmarked kernel. For bounded complex activities all the estimates (10)-(11) remain uniform, since the degree-zero operator stays zA. Use the same symbols with subscript y for the marked pole and amplitude. It suffices to prove a uniform estimate on |u|=x, for each partial derivative with respect to the mark y_i:

    partial_(y_i) g_y(u)=sum_(d,j) c^i_(d,j) u^d + error,
    q |error| <= o(1) tau_i+o(1).                                  (13)

Indeed, at z=z_y(u) let l,r' be left and right eigenfunctions of B_y at eigenvalue 1, obtained by spectral projections from phi. Use complex bilinear pairing (transpose, not Hermitian conjugate). Both differ from phi by O(x) in L2, uniformly. They also differ by O(x) in L-infinity: for example r'-phi=zA(r'-phi)+(z-1)phi+(B_y-zA)r', and A and the kernel-norm perturbation map L2 to L-infinity. The same holds for l by transposition. Since phi has a positive minimum and bounded maximum, for every nonnegative subkernel H

    <l,H r'>/<l,r'>=<phi,H phi>+O(x <phi,H phi>).

This relative estimate is important for moving types of arbitrarily small measure; using only an operator-norm bound would lose powers of d. The simple-eigenvalue derivative formula gives partial_(y_i) mu=<l,L_i r'>/<l,r'>, and differentiating mu(z_y,u)=1 gives partial_(y_i)g_y=partial_(y_i)mu/(z_y partial_z mu). The denominator is 1+O(x). For d<=D0, |z_y-1|=O(x) and j<=d+1 imply z_y^j=1+o(1) uniformly by (12). For d>D0, the contribution is bounded in absolute value by const sum b_d(R)x^d=o(1/q) (and so is the tail of sum c^i u^d). This proves (13).

Integrate (13) on straight line segments from the all-ones vector to the given bounded activity vector. Under |y_i-1|tau_i=O(1), the uniform estimate implies

    q(g_y(u)-g_1(u))=sum_i (y_i-1) q sum_(d,j) c^i_(d,j) u^d+o(1).

For |u|=x this is uniformly bounded in absolute value. On the central arc u=x exp(iv), |v|<=r^(-2/5), it is equal to sum_i (y_i-1)tau_i+o(1), because for d<=D0 the phases exp(i d v) differ uniformly from 1 by o(1), and the rest have negligible total intensity. Meanwhile a_y(u)/a_1(u)=1+O(x). The saddle integral for the unmarked coefficient is dominated by that central arc by Section 2. Multiplying its integrand by the marked ratio preserves the negligible complement and multiplies the central integral by exp(sum (y_i-1)tau_i)+o(1). The uniform analytic errors in (11) are again negligible. This proves (4), for the original unrestricted distribution because truncation at r is coefficient-exact. No symmetry of the individual marked kernels was needed.

For bounded tau_i, convergence of pgfs on any fixed polydisk (e.g. radii 2), with uniform error, implies total variation convergence to the independent moving Poisson laws by Cauchy coefficient bounds and summing the geometric estimates. For tau_S->infinity put y=exp(v/tau_S) for fixed real v; (4) gives E exp(v N_S/tau_S)->exp(v), hence convergence to 1 in probability. For tau_S->0 the bounded case gives absence. For the zero-count formula with arbitrary intensity, any sequence of means has a subsequence bounded or tending to infinity. In the first case (4) at y=0 proves Pr(N_S=0)=exp(-tau_S)+o(1); in the second both sides tend to zero by concentration. Thus the approximation is uniform across all families. Selecting every interior block of degree >=D proves (5). Selecting all interior blocks with a subtree of at least m extras or a run of length at least m proves the other maximum laws, with probability error o(1) from exterior runs, as long as m>=2 so the ordinary block is excluded.

## 5. Sharp scale of all three maxima

Assume log h=o(log q), so L_* diverges. For any epsilon>0 the sharpened tail bound following (12) gives tau_(d>=(1+epsilon)L_*)=o(1), and (5) gives the upper bound for D_max. Deterministically, in an interior block d=2j-L-1=2(j-L)+L-1, all sites have at least one extra. Thus L<=d+1, and each individual extra count q_i<=j-L+1<=(d+2)/2. These give the required upper bounds for the other two maxima, with negligible exterior runs.

For the lower bound choose even d=(1-epsilon)L_*+O(1), positive for large q. The rich-only allocation L=1, j=d/2+1 has scalar moment at least c^d for fixed c>0: the earlier one-base lower and both-exposed uniform seam construction give the stronger (c ell(d))^d. This allocation has one site with d/2+1 extras. At the same d, the all-one-extra allocation L=j=d+1 also has scalar moment at least c_1^d for some c_1>0, using the fixed positive measure of both-exposed one-extra shapes, uniform positive seams for every interleaving, and normalization lambda^(-j). The intensity of each type satisfies

    log(q c^d x^d) = log q - d log h + O(d) = (epsilon+o(1)) log q,

because log h tends to infinity. Each intensity therefore tends to infinity, and the moving-type concentration theorem gives occurrence of each with probability tending to one. They attain respectively max extra count >=d/2+1 and run length >=d+1, and both attain degree d. Let epsilon decrease after taking limits to prove (6).

## 6. Endpoint Gaussian and joint independence

The ordinary positive continuous kernel K_t is a polynomial in t. Its positive simple largest eigenvalue and its projection are analytic for complex log-weight s near zero by the isolated spectral contour, and lambda(s) is nonzero there. Choose the local analytic Perron eigenfunction with bilinear normalization <phi_s,phi_s>=1 and phi_0=phi. All of these have uniform sup-norm bounds and are O(|s|) close to their real values, by the bounded-kernel eigenfunction equation. Every interior/exterior degree-d block contains at most 2d+4 lower ranks, hence at most 4d+8 constrained endpoints and j<=d+1 extras. Replacing t by t exp(s) and lambda(t) by lambda(s) multiplies the modulus of each kernel weight by at most exp(C |s|(d+1)). This and the strict margin in (1) allow the same radius b/ell(r) and the estimates (10)-(11) uniformly for complex |s|<=delta with delta small (if necessary shrink b,R,epsilon while keeping the margin). The isolated degree-zero eigenvalue remains 1, and its complement retains a spectral gap on a fixed z disk. In particular

    g_r(s,y)=kappa(s)y+O(y^2),  a_r(s,y)=w(s)+O(y),                 (14)

analytic uniformly, with the same estimates for any fixed number of s derivatives on a smaller s disk. The real-weight saddle formula holds uniformly for real |s| small by the same proof.

Put xi=r/q. The saddle equation, expressed using y=xi u, becomes u kappa(s)+O(xi)=1, analytic uniformly for u near 1/kappa(s). The analytic implicit function theorem (or Rouche on a small circle and the simple root derivative) gives u_r(s)=1/kappa(s)+O(xi), analytic on a fixed smaller s disk; u_r is real positive for real s near zero. Let x_s=xi u_r(s) and

    F_r(s)=q g_r(s,x_s)-r log x_s.

The chosen analytic log branch is well defined since u_r stays near the nonzero 1/kappa(0). After removing the constant -r log xi, F_r(s)=O(r) uniformly on the fixed complex disk, by (14). Its first and higher fixed derivatives are O(r) by Cauchy's estimate. Differentiation at the saddle cancels all x_s derivative terms:

    F_r'(0)=q partial_s g_r(0,x_0),

and (14) gives F_r'(0)=r kappa'(0)/kappa(0)+O(r^2/q). This proves the claimed center. The real logarithm of the coefficient from (2) is

    log T_(q,r)(t exp(s)) = q log lambda(s)+F_r(s)
       +log a_r(s,x_s)-1/2 log(2 pi q sigma_r^2(s))+o(1),

uniformly on the real interval. Here sigma_r^2(s)=xi(1+O(xi)) uniformly, and a_r(s,x_s)=w(s)+O(xi). At s=v/sqrt(q) their log-prefactor difference from s=0 tends to zero; uniformity of the relative error means the two o(1) errors also tend to zero, with no derivative of the error used. Taylor expansion of the analytic lambda and F_r now gives

    E_t exp(v(E-m_(q,r))/sqrt(q)) -> exp(v^2 v_t/2)

for every fixed real v, since F_r''=O(r)=o(q). The mgf convergence gives the normal limit and the first two moment limits (uniform exponential integrability follows by using positive and negative v in a fixed neighborhood). Bounded r follows from the uniform fixed-r coefficient asymptotic w(s) lambda(s)^q (kappa(s)q)^r/r!, including r=0, with its bounded log-prefactor variation. For sequences of bounded r use a finite subsequence argument.

For completeness v_t is strictly positive. In the ordinary bare-to-bare path distribution with q blocks and density proportional to prod_i K_t(a_i,a_(i+1)), conditional on the path the endpoint contributions of the independent ordinary block realizations have conditional law proportional to the three nonnegative coefficients of t^2,t^3,t^4 in K_t. On the square [1/4,3/4]^2 the t^2 and t^4 probabilities are bounded below by a positive constant, so their conditional variances are bounded below. Because K_t is bounded above and below by positive constants, the marginal probability that any consecutive pair lies in this square is bounded below uniformly in q and its position: condition on all the other ranks and compare the at most three incident kernel factors with their uniform bounds. The law of total variance then gives Var(E)>=c_t q for the ordinary model. Its partition function is <1,K_t^q 1>=w lambda^q (1+O(theta^q)), with the spectral asymptotic analytic on a fixed complex s disk and uniform exponential error. Differentiating twice yields Var(E)=q v_t+O(1); hence v_t>0.

Finally for a fixed finite collection of disjoint moving families with bounded tau_i, their intensities change by o(1) when t is replaced by t exp(v/sqrt(q)). The contributions for d<=D0 have relative change 1+o(1) uniformly: each block weight changes by exp(O((d+1)/sqrt(q))), the positive phi_s/phi ratio is 1+O(1/sqrt(q)), and x_s/x_0=1+O(1/sqrt(q)) by the analytic u_r estimate. Here D0/sqrt(q)->0 by the case split in Section 3. The tail has total intensity o(1) uniformly in the weight variation, by (12) with the strict margin. For each fixed real v and each bounded mark vector,

    E_t[exp(v(E-m)/sqrt(q)) prod y_i^(N_i)]
      =exp(-v m/sqrt(q)) T_(q,r)(t exp(v/sqrt(q)))/T_(q,r)(t)
        * E_(t exp(v/sqrt(q))) prod y_i^(N_i).

Apply the endpoint mgf limit and (4) at the perturbed real weight. The product limit is the joint mgf/pgf of the independent Gaussian and Poisson laws whenever the means converge. This proves the joint claim.

## 7. Scope and remaining obstruction

The proof uses the earlier exact bare-to-bare decomposition, rank-cell norm comparison, scalar block growth bounds and spectral gap. It extends the analytic saddle to all strict-subcritical sequences rather than only a sufficiently small unspecified constant, and proves arbitrary moving-type Poisson/concentration and exact maximum intensity formulas. No uniform large-degree asymptotic for C_d itself is obtained: the intensities in (5) are specified exactly by finite kernel integrals, not replaced by an unjustified fitted constant. In particular no claim of the exact threshold at equality, of existence of M_-,M_+ equality, of the supercritical maximum law, or of single macroscopic condensation is made. The endpoint fluctuation result is a CLT, not a local limit for the full endpoint lattice in this growing-defect regime. The results remain author-level analytic proofs; no claim of complete Lean formalization is made.
