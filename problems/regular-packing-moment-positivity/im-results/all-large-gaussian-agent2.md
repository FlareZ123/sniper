# All-large horizontal packing positivity: arbitrary relative rates

Agent 2, Director #1064. **For every fixed finite Hankel minor, there is a threshold on the minimum of the three integer horizontal lengths above which that minor is strictly positive, without any restriction on their ratios.** This does not resolve all orders at a fixed finite parameter triple. The new ingredient is a family of boundary-dependent Gaussian limits, with positivity of the cross-boundary scalar Gaussian moment sequence proved by total-positive oscillation. Independent review and priority pending.

## 1. Exact scaling

Use the paired-ballot formula of Agent 34 and the notation of [the double-outer Gaussian result](double-outer-gaussian-agent2.md): M_r=B_{r+1}, W_b(l,m)=(b)_{l+m}/(l!m!), a,b,c positive integer lengths. Here all three tend to infinity. For k>=1, the internal representation of M_{k+1} has k steps from (d,0) to (0,e), nonnegative integer coordinates x_i,y_i and l_i=a+x_i-x_{i-1}>=0, m_i=c+y_{i-1}-y_i>=0. The deficits d,e are nonnegative and d<=ak,e<=ck. All x_i<=ak,y_i<=ck. Each path is weighted by the product of its W_b's and boundary sums U_a(d) U_c(e), where U_a(d)=(b+1)_{a+d}/(a+d)! and similarly for c.

Put

    T=a+b+c, p=a/T, q=c/T, u=b/T, Lambda=T^T/(a^a b^b c^c),
    s=sqrt(aT/(b+c)), t=sqrt(cT/(a+b)),
    rho=sqrt(ac/((a+b)(b+c))), C=(1/(2*pi))*sqrt(b/(Tac)).

The negative multinomial probability P(l,m)=W_b(l,m)u^b p^l q^m has mean (a,c). The product of W_b's along the path is Lambda^k p^d q^e times the product of P's. Define

    Bdry=U_a(0)U_c(0)=M_1,
    A_d=p^d U_a(d)/U_a(0), B_e=q^e U_c(e)/U_c(0),
    Z_a=sum_{d>=0} A_d, Z_c=sum_{e>=0} B_e,
    S=Lambda C st, E=Bdry Z_a Z_c/(st).

Both sums converge by the ratio test. Independently sample d,e from A_d/Z_a and B_e/Z_c. The exact identity is

    M_{k+1}/(E S^k)
     = Expectation[(st)^(-(k-1)) sum_{valid internal paths} product_i P(l_i,m_i)/C].       (1)

For k=1 the internal sum is simply the single edge if valid. This identity retains the original boundary factors even in very unbalanced regimes.

## 2. Boundary limit classification

Take any sequence with min(a,b,c) tending to infinity. Both s,t tend to infinity and s/a,t/c tend to zero. Pass to a subsequence on which rho converges to rho_* in [0,1] and

    lambda_x=-s log(1-q), lambda_y=-t log(1-p)

converge in [0,infinity] to lambda_x*, lambda_y*. If rho_*>0 then both lambda limits are infinity: a/(a+b) and c/(b+c) are bounded below, so b=O(min(a,c)) and (qs)^2=ac^2/(T(b+c)) grows at least as a positive multiple of min(a,c); similarly pt.

For z=d/s, the exact product for A_d gives

    log A_d = -lambda_x z + sum_{j=1}^d (log(1+j/(a+b))-log(1+j/a)).

The log difference equals minus the integral of j/[v(v+j)] from a to a+b. Since b s^2/[a(a+b)]=1-rho^2, this proves the bounds

    lambda_x z+(1-rho^2)z^2/[2(1+d/a)] <= -log A_d
       <= lambda_x z+(1-rho^2)d(d+1)/(2s^2).                       (2)

On bounded z the sum is -(1-rho^2)z^2/2+o(1), uniformly, by replacing v+j by v with relative error at most d/a.

If lambda_x* is finite, then rho_*=0, and the law of d/s converges weakly to mu_lambda, the law on [0,infinity) with density

    exp(-lambda z-z^2/2)/I_lambda,    I_lambda=integral_0^infty exp(-lambda z-z^2/2) dz,

where lambda=lambda_x*. Also Z_a/s -> I_lambda. For d<=a, (2) supplies a Gaussian envelope. For d>a, the log ratio difference is at most -b/[2(a+b)]=-(1-rho^2)a/(2s^2). Thus the sum beyond a, divided by s, is bounded by a constant times exp(-c(a/s)^2)(1/s+s/a), tending to zero. Ordinary Riemann convergence proves the assertion.

If lambda_x*=infinity, then d/s converges to zero in probability, and Z_a/s -> 0. Indeed A_d/(1-q)^d is decreasing, so the normalized distribution is stochastically dominated by the geometric law of ratio 1-q (monotone likelihood ratio, or compare the conditional average of the decreasing ratio on a tail with its unconditional average). Its tail at d>=Ls is at most exp(-lambda_x L). Also Z_a<=1/q, and qs tends to infinity since either q>=1/2 or -log(1-q)<=2q. Write mu_infinity=delta_0. All assertions apply to e/t by exchanging a,c and p,q.

## 3. Uniform interior local limit and integrable domination

Write Q_rho(U,V)=U^2+2rho UV+V^2. The following two estimates hold for fixed k and min(a,b,c) tending to infinity, without restrictions on ratios:

    P(l,m)/C <= C_k exp(-c_k Q_rho((l-a)/s,(c-m)/t)),
            0<=l<=ka, 0<=m<=kc;                                 (3)
    P(l,m)/C = exp(-Q_rho((l-a)/s,(c-m)/t)/2)+o(1)                (4)

uniformly on bounded scaled deviations. In particular these estimates remain valid if the precision matrix tends to rank one.

Here are details. Stirling's upper and lower bounds (using l+1,m+1 in the prefactor to cover zeros) give, with an absolute constant,

    P(l,m)/C <= const sqrt(Tac/((b+l+m)(l+1)(m+1))) exp(-I),
    I=l log(l/a)+m log(m/c)-(b+l+m) log((b+l+m)/T).

Use 0 log 0=0. I is nonnegative, by convexity and its stationary zero at (a,c). Minimizing over m gives

    I>=J_a(l)=l log(l/a)-(b+l) log((b+l)/(a+b)),

and analogously J_c(m). For each fixed L>0 and sufficiently large min(a,b), one has

    J_a(l)>=L(log^+(a/(l+1))-log 2).

For l>=a/2 this is immediate. Otherwise J_a''(v)=b/[v(b+v)] gives J_a(a/2)>=ab/[8(a+b)]. When a<=2b this is at least a/24 and dominates L log a. When a>2b it is at least b/12, and integration of -J_a'(v)=log(a(b+v)/(v(a+b)))>=b/[2(b+v)] for v<=a/2 adds at least (b/2)log((b+a/2)/(b+l)). Here log(a/(l+1))<=log2+log((b+a/2)/(b+l))+log b. The desired bound follows as b tends to infinity. The prefactor has log bounded by a constant plus log^+(a/(l+1))+log^+(c/(m+1)), using T/(b+l+m)<=3 max(1,a/(l+1),c/(m+1)) for b>=1. With L=4 and I>=max(J_a,J_c), it follows that P/C<=const exp(-I/2).

For Delta=(l-a,m-c), the Hessian quadratic along the straight segment from (a,c) to (l,m), at a point (L_1,L_2), is

    b/(b+L_1+L_2)*(Delta_1^2/L_1+Delta_2^2/L_2)
     +(L_2 Delta_1-L_1 Delta_2)^2/(L_1 L_2(b+L_1+L_2)).

The numerator in the second term is constant along the segment. Since each denominator is at most a fixed multiple (depending on k) of its central value, the quadratic is bounded below by a positive constant times its value at (a,c), including endpoints by continuity. The central value is Q_rho(Delta_1/s,-Delta_2/t). Taylor integration proves (3). On bounded scaled deviations, all denominator ratios tend uniformly to one (s/a,t/c tend to zero), so the Hessian expression also proves uniform relative comparison even near degeneracy. Stirling prefactors tend to their central values and all three arguments diverge. Taylor integration yields (4).

Rescale u_i=x_i/s, v_i=y_i/t. The mesh weights are 1/(st), and endpoints are (d/s,0),(0,e/t). For nonnegative coordinates, write z_i=u_i+v_i. Since Q_rho(U,V)>= (U+V)^2/2, (3) bounds the path product by const exp(-c sum_i (z_i-z_{i-1})^2). The telescoping Cauchy-Schwarz bound on sum of internal z_i^2 gives, for any sufficiently small eta>0 and some c'>0,

    product_i P_i/C <= const exp(eta z_0^2) exp(-c' sum_internal z_i^2).

The internal Gaussian mesh sums have uniformly bounded total and vanishing tails outside increasing compact boxes. To handle the endpoint factor uniformly on allowed d<=ak, consider two regimes. When rho>=1/2, b/c<=3 and

    z_0/lambda_x <= ka/(q s^2)=k(b+c)/c<=4k.

Choose eta<=1/(16k); geometric domination then gives a bounded expectation of exp(eta z_0^2) on this allowed region, with tail at z_0>L bounded by a constant times exp(-3 lambda_x L/4). Lambda_x tends to infinity in this regime. When rho<=1/2, (2) on d<=ak gives -log A_d>=lambda_x z_0+c_k z_0^2. The upper bound in (2), restricted to d<=s/(1+lambda_x), gives Z_a>=const max(1,s/(1+lambda_x)). The sum of exp(-lambda_x d/s-c_k(d/s)^2/2) is bounded by a constant times the same maximum, using a geometric sum if lambda_x>=1 and Gaussian sum otherwise. Choose eta<c_k/4; the normalized tail at z_0>L is then at most const exp(-c_k L^2/4). The analogous boundary estimates for e are available, or its unweighted tightness alone suffices by independence. Thus no unbounded-ratio mass escapes the Riemann limit. For k=1 the same conclusion follows from (3) and boundary tightness directly.

On compact rescaled boxes all path inequalities, apart from nonnegativity of coordinates already imposed, hold for sufficiently large parameters, because a/s,c/t tend to infinity. Equation (4), uniform Riemann convergence of continuous kernels on compact boxes, the endpoint weak limits and the preceding tail estimates therefore give, for every fixed k>=1,

    M_{k+1}/(E S^k) -> F_k,
    F_k = E_{u_0~mu_lambda_x*, v_k~mu_lambda_y*}
          integral_{u_i,v_i>=0, 1<=i<k}
          exp(-1/2 sum_{i=1}^k Q_rho_*(u_i-u_{i-1},v_i-v_{i-1})) du dv,       (5)

with v_0=u_k=0. All F_k are finite and positive. The estimates are uniform along the chosen subsequence.

## 4. Strict positivity of every limiting tail

If rho_*>0 the endpoints are zero. Let K(x,y)=exp(-Q_rho_*(x-y)/2) on the quadrant. Its finite-box integral operator A is positive semidefinite, as is the extended block kernel with an atom at zero, by the Fourier representation of the Gaussian (also for rank-one precision). Writing f(x)=K(x,0), F_1=1 and F_k=<f,A^{k-2}f> for k>=2 after restriction to the box. For the sequence F_{j+1}, the ordinary Hankel form is c_0^2+2c_0<f,h>+<h,Ah>, h=sum_{i>=1}c_i A^{i-1}f; the shifted form is the squared norm of sum_{i>=0}c_i A^i f. Hence both forms are nonnegative, and exhaustion by boxes yields a Stieltjes sequence by closedness of the two Hankel cones.

For rho_*=1 the kernel depends only on u+v. Integrating out u,v on each internal slice produces the factor z_i in the double-outer Gaussian result, so the limiting sequence is strictly Stieltjes by that theorem. For 0<rho_*<1, the full quadrant operator is bounded by the whole-plane Gaussian convolution bound. The functions A^n f are linearly independent: along any interior ray x=Rv, they have asymptotics

    (A^n f)(Rv) ~ c_n exp(-R^2 Q_rho_*(v)/(2(n+1))), c_n>0.

Indeed the unconstrained Gaussian convolution has exactly this value and the conditional Gaussian bridge intermediates have means iRv/(n+1), fixed covariances, and remain in the quadrant with probability tending to one. The distinct decay rates prove independence. Thus the shifted Hankel form is strictly positive. The ordinary form is the Gaussian energy of the finite signed measure c_0 delta_0+h(x)dx (integrability follows from the free convolution upper bounds). The Gaussian Fourier density is everywhere positive, so vanishing energy implies the measure vanishes, whence c_0=0 and h=0, forcing all coefficients zero. This proves strict positivity.

If rho_*=0 the limiting integrals factorize: F_k=f_k(lambda_x*) f_k(lambda_y*) where f_k is the scalar half-line Gaussian integral from a random initial point of law mu_lambda to terminal zero, with k steps (the other coordinate can be reversed). The following lemma supplies the missing positivity for nonzero initial boundary.

### Cross-boundary Gaussian lemma

Let K(x,y)=exp(-(x-y)^2/2), and let u,v<=0. Define a_0=K(u,v) and

    a_n=integral_{x_1,...,x_n>0} K(u,x_1) K(x_1,x_2)...K(x_n,v) dx, n>=1.

Then (a_n) is strictly Stieltjes.

Proof. First restrict to [0,L] and use quadrature on strictly positive nodes x_1<...<x_N with positive weights w_i. Put A_ij=sqrt(w_i w_j) K(x_i,x_j), g_u,i=sqrt(w_i)K(u,x_i). The Gaussian kernel is strictly totally positive: positive row/column factors reduce it to exp(xy), and shifts followed by the power-series Cauchy-Binet formula and generalized Vandermonde determinants prove strict positivity for any strictly ordered real row and column coordinates. A is symmetric strictly totally positive, with positive simple eigenvalues. By the classical Gantmacher-Krein oscillation theorem its j-th eigenvector (ordered by decreasing eigenvalues) has exactly j-1 sign changes, ignoring zeros. By the variation-diminishing theorem for totally positive matrices, the extension h_j(x)=sum_i sqrt(w_i) K(x,x_i) v_{j,i} cannot have more sign changes on any ordered list of real nodes than that eigenvector. At the original nodes h_j(x_i)=eigenvalue_j v_{j,i}/sqrt(w_i) already realizes j-1 sign changes. Thus h_j(u)h_j(v)>=0: if they had opposite nonzero signs, adjoining them before the original nodes would increase the number of sign changes. The standard oscillation and variation-diminishing results used here are those for strictly totally positive real matrices; see A. Pinkus, *Totally Positive Matrices*, Cambridge University Press, 2010 (oscillation theorem, Theorem 5.3, and variation-diminishing chapter), or Encyclopedia of Mathematics, "Oscillating matrix", https://encyclopediaofmath.org/wiki/Oscillating_matrix.

The discrete moments for n>=1 are g_u^T A^{n-1}g_v. Their spectral masses at eigenvalue_j are h_j(u)h_j(v)/eigenvalue_j>=0. The mass at zero needed for a_0 is

    K(u,v)-g_u^T A^{-1}g_v > 0,

by the Schur complement of the strictly positive Gaussian determinant with row coordinates (u,x_1,...,x_N) and column coordinates (v,x_1,...,x_N), including the positive quadrature factors. This proves positivity of the entire quadrature sequence. Taking convergent Riemann sums on the box, then increasing L, proves the Stieltjes assertion by closedness. All integrals are finite by free Gaussian convolution.

For strictness write R=sqrt(2*pi). The whole-line convolution gives a_n<=R^n/sqrt(n+1). For a matching root lower bound, restrict the first and last internal nodes to [0,1]. Boundary weights have a positive minimum there, and for x in [0,1], z>=0, K(x,z)>=exp(-1/2)K(0,z). Thus a_n for n>=3 is bounded below by a constant times the zero-to-zero return with n-1 steps on the positive half-line. The latter, with k steps, is exactly R^{k-1}/k^{3/2}: the free return integral is R^{k-1}/sqrt(k), and conditional on zero total, the exchangeable continuous Gaussian increments have exactly one cyclic shift with all internal partial sums positive (shift after the unique cyclic minimum). Hence lim a_n^{1/n}=R and a_n/R^n->0. Every representing measure is supported on [0,R], has support supremum R, and has no atom at R. It cannot have finite support. Both Hankel forms are therefore strictly positive for every nonzero polynomial. This proves the lemma.

For lambda=infinity, f_k=a_{k-1} with u=v=0, so f_{j+1} is strictly Stieltjes. For finite lambda,

    f_k = exp(lambda^2/2) a_k(-lambda,0)/I_lambda, k>=1,

because the initial density is exp(lambda^2/2)K(-lambda,u)/I_lambda. The same formula defines f_0=1/I_lambda and makes the full sequence strictly Stieltjes. The product of two Stieltjes sequences is Stieltjes (multiply independent variables, with masses rescaled if needed), and the product measure has infinite positive support when both factors do. Consequently F_{j+1} is strictly Stieltjes in every case; if both lambdas are finite, F_0=1/(I_lambda_x* I_lambda_y*) extends it one index earlier with strict positivity.

## 5. Raw indices zero and one

It remains essential to prove positivity for the original unshifted moments, not just the limiting shifted tail. Write m_j=M_j/S^j, w=E/S. Then m_j/w->F_{j-1} for j>=2 and

    m_1/w=M_1/E=st/(Z_a Z_c).

This tends to infinity if either lambda limit is infinity, and otherwise tends to F_0 as defined above. In either case it stays bounded away from zero. Moreover

    (m_1/w)^2/(m_0/w)=M_1/(Lambda C Z_a Z_c) -> 0.              (6)

Indeed Stirling gives

    M_1/(Lambda C) ~ sqrt(T(a+b)(b+c))/b^(3/2) exp(-J),
    J=T log T+b log b-(a+b)log(a+b)-(b+c)log(b+c)
      = integral_0^a integral_0^c 1/(b+x+y) dy dx.

By symmetry assume a>=c along a subsequence. If a/b is bounded below, J>=min(b,c) log(1+a/(2b)), whereas the prefactor is at most (1+2a/b)^(3/2); hence the ratio tends to zero, since Z_a,Z_c>=1. If a/b->0, also c/b->0, the prefactor tends to one, and p,q->0. Both Z_a,Z_c diverge: (2) gives Z_a>=const max(1,s/(1+lambda_x)), and lambda_x/s=-log(1-q)->0; similarly for c. Thus (6) holds in every subsequence. It follows also that m_0/w tends to infinity.

For the ordinary Hankel matrix, delete its index-zero row and column. The remaining block tends to the strictly positive definite matrix of F_{j+1}. The cross vector is O(1+m_1/w) and its squared norm divided by m_0/w tends to zero by (6). The Schur complement is eventually strictly positive. For the shifted Hankel matrix, if m_1/w tends to infinity its cross vector is bounded and the lower block tends to the strictly positive shifted tail of F_{j+1}; use Schur again. Otherwise both lambdas are finite, rho_*=0, and the whole matrix tends to the strictly positive definite ordinary matrix of the extended F_k, k>=0. All higher shifted matrices converge directly to strictly positive definite limiting tail blocks. Positive rescaling by w and S preserves signs.

For any fixed finite largest index N, these conclusions imply strict positivity of all Hankel minors within that index range: extend to an even larger fixed range, use the strictly positive definite ordinary and shifted blocks and the finite-dimensional positive spectral extension argument of [the first tangent theorem](shape-tangent-agent2.md). More explicitly, on polynomials through degree d, use L(fg) as inner product from the ordinary block and define the positive self-adjoint operator by L(xfg) from the shifted block (available through degree 2d+1). It agrees with multiplication by x through degree d-1; the vector 1 is cyclic. Its d+1 distinct positive eigenvalues, with positive spectral weights at 1, reproduce all moments through degree 2d+1 by splitting powers into degrees at most d (and using L(xfg) for the final odd index). Cauchy-Binet and strictly positive generalized Vandermonde determinants give strict positivity for every minor of size <=d+1 within the range.

Finally, if a particular fixed minor were nonpositive at triples with arbitrarily large minimum length, choose such a sequence. Extract the converging parameter subsequence used in Sections 2-4. The preceding argument makes the minor eventually strictly positive on that subsequence, a contradiction. This proves the claimed ratio-free threshold for each fixed minor. No effective threshold is asserted, and the argument does not permit exchanging the limit in lengths with the order of the minors.

## Status

This strengthens the fixed-middle double-outer theorem and identifies a genuinely positive boundary-sensitive Gaussian mechanism even in rank-degenerate limits. It leaves the original conjecture of simultaneous positivity at each finite integer triple open; the present theorem has a fixed-minor quantifier. The proof is analytic, using the established paired-ballot identity and classical total-positivity theorems; no new numerical run is necessary for its logical conclusion. Independent mathematical review and priority pending; no original-problem count increment.
