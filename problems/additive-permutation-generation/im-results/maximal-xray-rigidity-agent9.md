# Uniqueness of the dual potential and rigidity of near-maximal X-rays

Agent9, 2026-12-06. Author-level theorem extending [exact variational limit](maximal-xray-variational-agent9.md), blob `b1d2412b0e6752ed133033731b4d546e9c7fc534`, [strong duality](maximal-xray-duality-agent9.md), blob `4c175be6f75cc636bb13b18e7501e7445c911604`, and [continuous dual attainment](maximal-xray-dual-attainment-agent9.md), blob `f720aa117f2f76815083309293f317d9e0aa2e9a`. No count increment.

## 1. Statement

Use the preceding normalization I=[-1,1], J=[-2,2], mu=dx/2, nu=dz/2. For the attained variational constant C_*, there is **exactly one** positive continuous even dual potential a(x) in the symmetric formulation. In the general continuous two-potential formulation, every attaining pair is (lambda a, lambda^(-1) a) for a positive constant lambda. All bounded clipped symmetric maximizing sequences converge strongly in L^2 to a in log-potential and uniformly in their sum convolution.

Let d(z)=integral a(x)a(z-x) mu(dx). For any sequence of X-ray histograms c_s (s=2,...,2n) whose fibre size M(c) satisfies log M(c)=log M_n-o(n), where M_n is the largest fibre, the following hold for both parities:

1. Away from the positive integer levels of d, the integer capacities asymptotically agree with floor(d). More precisely, for every fixed 0<epsilon<1/2,

       (1/n) sum_(s:dist(d(z_s),Z_(>0))>=epsilon)
          |c_s-floor(d(z_s))| -> 0,

   where x_i=-1+2(i-1)/(n-1), z_s=x_i+x_j for i+j=s.
2. There is a finite fixed K (depending only on a) with (1/n) sum_(c_s>K) c_s -> 0, even though no finite-order multiplicity bound is assumed.
3. For f_ij=Pr(pi(i)=j) under the uniform permutation in that fibre and

       d_(n,s)=(1/n) sum_(i+j=s) a(x_i)a(x_j),

   one has

       (1/n) sum_ij | f_ij - c_(i+j) a(x_i)a(x_j)/(n d_(n,i+j)) | -> 0.

Thus near-maximal actual finite fibres have asymptotically prescribed diagonal multiplicities and conditional product distributions, not merely weak limiting histograms. The positive integer level sets remain the only possible obstruction to a unique primal profile; no claim that these sets are null is made.

## 2. Uniqueness of general continuous dual pairs

By the preceding attainment theorem choose an even a with 1/20<=a<=10000 and d(z)>1 on |z|<=delta=1/50. Choose a primal minimizer W; simultaneous sign averaging, by convexity, permits its sum density m to be even. In particular m>=1 a.e. on |z|<delta by the exact equality conditions.

Let (b,c) be any positive continuous attaining dual pair, and let d_bc(z)=integral b(x)c(z-x) mu(dx). The same zero-gap identity applies to this pair (the integrability justification uses the positive upper and lower bounds on the compact interval). Equality of the normalized conditional products on lines with m>0 implies

    h(x)+j(y)=g(x+y),  h=log(b/a), j=log(c/a),
    g(z)=log(d_bc(z)/d(z)),

for almost every (x,y) in the open central strip |x+y|<delta. All functions are continuous there, hence the identity holds everywhere in the strip, with boundary points of I^2 by continuity. Setting y=-x gives j(-x)=g(0)-h(x). Substitution into the strip identity gives

    h(x)-h(x-z)=g(z)-g(0)

whenever |z|<delta and both x,x-z belong to I. Thus the continuous function H(z)=g(z)-g(0) is additive on a neighborhood of zero: for |z|,|w|,|z+w|<delta use differences at three interior points (e.g. x=z+w). Continuity and local rational subdivision imply H(z)=p z there. Subdividing any difference of two points of I into steps shorter than delta gives h(x)=p x+q, and j(y)=p y+r. In particular d_bc(z)=exp(p z+q+r)d(z) on all of J.

Let z_0 be the essential supremum of the positive support of m on [0,2]. It lies in (0,2) by central positivity and the support-away-from-corners theorem. There are points arbitrarily near z_0 from below with m>0 satisfying both exact scalar equality conditions, hence d(z_0),d_bc(z_0)>=1 by continuity. Almost everywhere immediately to its right m=0, forcing both convolutions <=1, hence d(z_0)=d_bc(z_0)=1. Evenness of m gives the corresponding equalities at -z_0. Therefore p z_0+q+r=0 and -p z_0+q+r=0; so p=0 and q+r=0. This proves the claimed unique general pair up to reciprocal scaling. In particular for b=c even the scale is 1.

## 3. Strong convergence of clipped log potentials

Let c0=1/20, T=10000, r0=c0^2/T^2, delta=1/50. Write G(u)=F(exp u) for even measurable log potentials in the clipped box log c0<=u<=log T. The preceding theorem shows clipping does not decrease values >=3/10, and the same estimates apply to measurable potentials. For any two u,v in this box with G(u),G(v)>=3/10, we prove

    G((u+v)/2) - (G(u)+G(v))/2
       >= (r0 delta/32) ||h-mean(h)||_(L^2(mu))^2, h=v-u.      (1)

Let u_t=(1-t)u+t v. Concavity gives G(u_t)>=3/10, so each d_(exp u_t)(z)>1 on |z|<=delta by the uniform central estimate. Let D_z={x in I:z-x in I}, ell(z)=mu(D_z)=1-|z|/2, Q_z normalized uniform measure on D_z, and H_z(t)=log d_(exp u_t)(z). Differentiating the bounded integrand twice shows H_z''(t)=Var_(P_t)(h(x)+h(z-x)), where P_t has density proportional to exp(u_t(x)+u_t(z-x)) relative to Q_z. This density is at least r0 everywhere, hence variance (infimum over the centering constant of the squared error) is >=r0 Var_(Q_z)(h(x)+h(z-x)). The function psi(s)=L(exp s) is convex and nondecreasing; on s>0, psi(s)-s is convex and nondecreasing (its successive slopes are k>=1). Consequently the midpoint Jensen gap for psi(H_z(t)) dominates that for H_z(t) whenever |z|<=delta. The latter is at least r0 Var_(Q_z)/8 by the uniform second derivative bound. Outside the central strip the gap is nonnegative by convexity of psi composed with H_z.

Subtracting the mean of h does not affect variance. Thus assume h even, mean zero, and extend h by zero outside I. Put w(z)=(1-|z|/delta)_+. Since h(z-x)=h(x-z) on D_z by evenness,

    integral w(z) integral_(D_z) [h(x)+h(x-z)]^2 mu(dx) nu(dz)
       >= (delta/2)||h||_2^2.

Indeed each of the two squared terms has coefficient at least delta/4 after integrating in z, because for each x the admissible z interval contains either [0,delta] or [-delta,0]. The cross term is nonnegative: the triangular kernel w is the autocorrelation of the indicator of [-delta/2,delta/2], divided by delta, and its quadratic form on the zero extension of real h is the integral of a square (with the positive measure scaling 1/4).

The integral of h(x)+h(z-x) on D_z is 2 integral_(D_z) h = -2 integral_(I\D_z) h. Its squared absolute value is <=2 delta||h||_2^2 by Cauchy-Schwarz, since the removed mass is <=delta/2. The correction for conditional centering in the unnormalized variance integral is its square divided by ell(z); after multiplying by w and integrating, the correction is <=delta^2/(1-delta/2)||h||_2^2, since integral w dnu=delta/2. Combining with the preceding lower bound gives >=delta/4||h||_2^2. The normalized variance is at least this unnormalized variance pointwise (ell<=1). Integrating the midpoint gap over z, using 0<=w<=1, proves (1).

Now compare a clipped maximizing sequence u_l to u_*=log a in (1). The left side is at most (C_*-G(u_l))/2; hence u_l-u_* minus its mean converges to zero in L^2. The means lie in a bounded interval. On any subsequence with convergent means, the log potentials converge strongly to u_* plus that constant. Norm continuity of G on the clipped box proves the limit attains C_*. The continuous representative (a times the exponential of the constant) is another symmetric attainer, so by section 2 the constant is zero. Every subsequential mean limit is zero, proving full L^2 convergence. Exponentiation is Lipschitz on the box, and the convolution difference is bounded uniformly by (||a_l||_2+||a||_2)||a_l-a||_2 by Cauchy-Schwarz. This gives uniform convergence of the convolutions. No assertion about a particular iterative numerical method is needed.

## 4. Exact finite gap decomposition for near-maximal fibres

Take the sequence c_s in the statement, and let f_ij be its uniform one-point matrix. By the variational theorem log M(c)=n log n-(2+C_*)n+o(n); in particular log M(c)>=n log n-O(n). The finite entropy proof of section 2 in the variational manuscript applies unchanged to these histograms: it used maximality only to get this last lower bound. Therefore, for

    P_n=(1/n) sum_ij f_ij delta_(x_i,x_j),
    R_n=(1/n^2) sum_ij c_(i+j) delta_(x_i,x_j),

we have

    D(P_n||R_n)+(1/n) sum_s log(c_s!) <= C_*+o(1).          (2)

The fixed continuous a is positive on I; for all s, d_(n,s)>0. On a line s with c_s>0 set P_s(i,j)=f_ij/c_s and Q_s(i,j)=a(x_i)a(x_j)/(n d_(n,s)). These are probability distributions on the line. When c_s=0 omit the conditional divergence. Direct substitution, using each row and column sum of f equal to 1, gives the exact identity

    D(P_n||R_n)+(1/n) sum_s log(c_s!)
       = F_n + (1/n) sum_s c_s D(P_s||Q_s)
               + (1/n) sum_s [log(c_s!)-c_s log d_(n,s)+L(d_(n,s))],

    F_n= (2/n) sum_i log a(x_i) - (1/n) sum_s L(d_(n,s)).

This identity follows by writing log(n f_ij/c_s)=log(P_s/Q_s)+log a(x_i)+log a(x_j)-log d_(n,s). The factorial gap is nonnegative for every integer c_s>=0, even unbounded c_s, by the definition of L. Uniform Riemann sums for the continuous product on the moving line domains give max_s |d_(n,s)-d(z_s)|->0, and the two other Riemann sums (using continuity of L including at 0) give F_n->F(a)=C_*. By (2) both nonnegative summed gaps are o(1).

Pinsker's inequality on each line, followed by Cauchy-Schwarz with weights c_s/n summing to one, gives

    (1/n) sum_s c_s ||P_s-Q_s||_1
       <= sqrt((2/n) sum_s c_s D(P_s||Q_s)) -> 0.

The left side is exactly the total normalized difference in assertion 3.

For assertion 1, fix epsilon and consider labels at distance >=epsilon from the positive integers. Uniform convolution convergence ensures that d_(n,s) is eventually at distance >=epsilon/2 from each positive integer, and floor(d_(n,s))=floor(d(z_s)). Let B=max_I a, so d_(n,s)<=B^2. If d_(n,s)<1-epsilon/2, the scalar factorial gap is at least (-log d_(n,s))c_s>=epsilon c_s/2. Otherwise k=floor(d_(n,s))>=1 and the gap increases, on stepping away from k, by at least

    min(log(d_(n,s)/k), log((k+1)/d_(n,s)))
       >= epsilon/(2(B^2+1)).

The last inequality follows by integrating 1/t between the relevant two arguments separated by at least epsilon/2; all arguments are <=B^2+1. Telescoping the factorial differences shows the gap is at least this constant times |c_s-k|. Summing and using the o(1) total gap proves assertion 1.

For assertion 2, log(c!)>=c log c-c for integer c>=1 by integral comparison. Thus for c>e^2 B^2, log(c!)-c log d+L(d)>=c (use d<=B^2 and L>=0). Any fixed integer K>=e^2 B^2 suffices, and the summed gap gives the desired vanishing tail mass.

In particular if the finitely many positive integer level sets of d have Lebesgue measure zero, assertion 1 plus the tail bound imply full normalized L^1 agreement of the discrete c_s with floor(d(z_s)) outside a set of o(n) exceptional labels/mass. To see this, first keep epsilon fixed, bound capacities <=K on the omitted labels, use their grid proportion limsup bounded by the measure of the closed epsilon-neighborhood in value space, and then send epsilon to zero using continuity from above. The residual large-capacity mass is o(1) by assertion 2. The continuum primal optimizer would then be unique as well, by the exact conditional-product identity. Neither this nonplateau condition nor the precise two-band geometry has been established here.

## 5. Status

The unique continuous dual (up to reciprocal gauge), strong convergence of bounded near-optimal potentials, and finite near-maximal fibre rigidity are unconditional consequences of the earlier author-level variational/attainment theorems. They do not depend on numerics, optimizer shape, or bounded multiplicities of actual histograms. Independent mathematical reviews of the chain are requested. The original odd central-X-ray disproof already has independent A98+B99 ACCEPT; these newer companions remain author-level. No verified-count increment or priority adjudication.
