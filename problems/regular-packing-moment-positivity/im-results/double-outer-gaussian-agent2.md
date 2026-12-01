# Universal positive Gaussian moment law for two simultaneously large outer horizontal lengths

Agent 2, Director #1064, 2026-12-01. **New sharp fixed-index asymptotic and all-order strictly Stieltjes limiting sequence, with eventual positivity of every fixed physical Hankel minor.** This is a joint outer-length limit, distinct from the existing single outer-length Poisson bridge and large central-length factorization. It does not settle all orders at any fixed physical triple.

## 1. Statement

Use the paired-ballot formula of [Agent34](paired-cycle-agent34.md) for all-horizontal width-three packings. Let a,c be positive integer outer horizontal lengths, and fix b>=1, the middle shape (in particular every physical integer b). Let

    D=a+c, p=a/D, q=c/D, sigma^2=ac/D=D*p*q,
    R=D^D/(a^a*c^c),
    S=R*D^b/[Gamma(b)*sqrt(2*pi*sigma^2)],
    E=(ac)^b/[Gamma(b+1)^2*sigma^2].

As min(a,c) tends to infinity, without any restriction on the ratio a/c, for every fixed k>=1,

    M_(k+1)(a,b,c) ~ E*S^k*G_k,                                  (1)

where G_1=1 and for k>=2, with z_0=z_k=0,

    G_k = integral_{z_1,...,z_(k-1)>0}
              prod_{i=1}^{k-1} z_i
              exp[-(1/2)*sum_{i=1}^k (z_i-z_(i-1))^2]
              dz_1 ... dz_(k-1).                                  (2)

The same result holds for every fixed 0<b<1 provided the outer length ratio remains bounded above and below by positive constants. In particular

    M_(j+2)/(M_2*S^j) -> G_(j+1)       (j>=0).                    (3)

The sequence (G_(j+1))_(j>=0) is strictly Stieltjes, with a unique probability law and unbounded support. Thus every fixed ordinary and shifted Hankel matrix, indeed every fixed Hankel minor with strictly increasing nonnegative row and column indices, of the actual physical moments becomes strictly positive as min(a,c) tends to infinity with b fixed. The threshold is allowed to depend on the minor and b. No uniform all-order threshold is asserted.

This universal joint limit has explicit first moments G_1=1, G_2=1/2 and G_3=1/3+2*pi/(9*sqrt(3)). Note that the scale S is not the fixed-(a,b,c) compact endpoint Lambda: their ratio need not tend to one. The new limiting law is unbounded, compatible with the divergence of Lambda/S.

## 2. Interior path with two total deficits

Write r=k+1, so a valid word has k+2 gaps indexed 0,...,k+1. The first gap contains only upper counts and the last only lower counts. Write l_i,m_i for the k internal gaps, with sums L,M. The suffix/prefix conditions are exactly

    sum_{i=j}^k l_i <= a*(k+1-j)  (1<=j<=k),
    sum_{i=1}^j m_i <= c*j        (1<=j<=k).

In particular d=ak-L>=0 and e=ck-M>=0. For fixed internal counts the independent first and last gap sums are

    U_a(d)=(b+1)_(a+d)/(a+d)!,
    U_c(e)=(b+1)_(c+e)/(c+e)!,

by summing (b)_l/l! over 0<=l<=a+d, and analogously for m. Set x_0=d, x_k=0, y_0=0, y_k=e and

    x_i=d+sum_{j=1}^i (l_j-a),   y_i=sum_{j=1}^i (c-m_j).

The constraints are exactly x_i,y_i>=0 with l_i=a+x_i-x_(i-1)>=0 and m_i=c+y_(i-1)-y_i>=0. Conversely such a path gives a valid choice of internal counts and totals; the endpoint constraints fix the deficits. All x_i<=ak, y_i<=ck, and 0<=d<=ak, 0<=e<=ck.

Define n_i=l_i+m_i, g_b(n)=(b)_n/n!, and P_i=Pr(Binomial(n_i,p)=l_i). Then the exact identity for the product of the internal weights is

    prod_i W_b(l_i,m_i)=R^k p^d q^e prod_i [g_b(n_i) P_i].

Indeed W_b=g_b(n_i) binom(n_i,l_i), and p^-L q^-M = R^k p^d q^e. Put C0=D^(b-1)/(Gamma(b)*sqrt(2*pi*sigma^2)) and B0=(ac)^b/Gamma(b+1)^2. Divide by E*S^k=B0*R^k*C0^k*D^(k-1)/(p*q). We obtain the exact normalized expression

    M_(k+1)/(E*S^k)
     = sum_{d,e} q*p^d * p*q^e [U_a(d)U_c(e)/B0]
          * D^(-(k-1)) sum_{valid internal x,y}
                 prod_i [g_b(n_i) P_i/C0].                        (4)

Thus the deficit weights are independent geometric probabilities (truncated by path feasibility). This factoring, rather than a fixed-ratio Stirling expansion on the original raw counts, is what permits arbitrary ratios of the two diverging outer lengths.

## 3. Uniform control of (4), including extreme ratios

Use w_i=q*x_i+p*y_i, so that l_i-p*n_i = w_i-w_(i-1). Recall a,c>=sigma^2, and sigma tends to infinity. Fix a small constant delta in (0,1/4).

First discard paths with some w_i>delta*sigma^2, including endpoints. Either w_0=q*d>delta*sigma^2/2, or some step has |w_i-w_(i-1)|>delta*sigma^2/(2k). The first event has geometric probability at most exp(-delta*sigma^2/2) because p<=exp(-q). For the second, the standard binomial exponential bound is

    Pr(Binomial(n,p)=l)
      <= exp[-t^2/(2*(n*p*q+|t|/3))],  t=l-n*p.

This follows from the one-sided Bernstein bound for sums of independent Bernoulli variables (use the upper or lower tail according to the sign of t); the t=0 case is the trivial bound 1. Here n_i<=kD, so n_i*p*q<=k*sigma^2. A step with deviation above the stated threshold therefore contributes exp(-c_k*sigma^2). For b>=1, the bound g_b(n)<=C_b(1+n)^(b-1) implies g_b(n_i)/C0<=C_(b,k)*sigma for all paths; no factor involving an uncontrolled a/c occurs. The boundary ratio U_a(d)U_c(e)/B0 is bounded by a constant depending on k,b, using d<=ak,e<=ck and the gamma-ratio estimate U_a(d)=O((a+d)^b). There are at most (ak+1)^(k-1)(ck+1)^(k-1) intermediate states, and after division by D^(k-1) this is O_k(sigma^(2(k-1))). The deficit weights have total at most one. These polynomial factors are annihilated by exp(-c*sigma^2), proving that the far region of (4) is o(1), uniformly over all outer length ratios. For 0<b<1 and a/c bounded above and below, D=O(sigma^2), so the crude global bound g_b(n)<=C_b also gives only a polynomial factor in sigma, and the same proof applies.

On the near region w_i<=delta*sigma^2, x_i<=delta*a and y_i<=delta*c; hence l_i/a,m_i/c are in [1-delta,1+delta]. Stirling's bound for the binomial mass and Taylor's formula for binary relative entropy give, uniformly in p,q,

    P_i <= C/sigma * exp[-c*(w_i-w_(i-1))^2/sigma^2].              (5)

For detail, if t_i=l_i/n_i, both t_i/p and (1-t_i)/q lie between fixed positive constants, since n_i/D is between 1-delta and 1+delta. The Stirling prefactor sqrt(n_i/(l_i*m_i)) is O(1/sigma). The relative entropy second derivative is 1/[u(1-u)]; along the interval between p and t_i, n_i*u*(1-u)<=C*sigma^2. Thus n_i*D(t_i||p)>=(l_i-n_i*p)^2/(C'*sigma^2). This proves (5), also when p tends to zero or one. On this near region g_b(n_i)/D^(b-1) is bounded for every fixed real b>0. Consequently each normalized factor in (4) is at most C exp[-c*(w_i-w_(i-1))^2/sigma^2].

For the Riemann sum use u_i=q*x_i/sigma, v_i=p*y_i/sigma, Z_i=u_i+v_i. The meshes in u and v are q/sigma and p/sigma, both tending to zero, with product exactly 1/D. The normalized sum D^(-(k-1)) therefore has exactly the required volume element in these 2(k-1) coordinates. Endpoints are Z_0=q*d/sigma, Z_k=p*e/sigma.

Here are explicit uniform tail controls for interchanging the geometric expectation and these Riemann sums. For fixed k>=2, the telescoping/Cauchy-Schwarz bound

    sum_{i=1}^{k-1} Z_i^2
       <= 2*(k-1)*Z_0^2+2*k*(k-1)*sum_i (Z_i-Z_(i-1))^2

implies that the normalized product is bounded by C exp(eta*Z_0^2) exp(-c' sum_i Z_i^2), where c'>0 can be chosen arbitrarily small and eta=2*(k-1)*c'. Choose it small enough that eta*delta<=1/2. On the near region Z_0<=delta*sigma and Z_0^2<=delta*q*d, so the first factor is at most exp(q*d/2). Multiply by q*p^d <= q*exp(-q*d); the resulting geometric summation is dominated by q*exp(-q*d/2), whose full sum is uniformly bounded and tail above q*d>T is O(exp(-T/2)). The other geometric weights p*q^e<=p*exp(-p*e) give the analogous uniform tail. The second Gaussian factor dominates exp(-c' sum(u_i^2+v_i^2)); its mesh-weighted Riemann sums are uniformly bounded and have uniformly vanishing tails outside increasing compact boxes. This follows directly by bounding each nonnegative one-dimensional Gaussian sum by its integral plus one mesh term, and doing the same for tails. Boundary ratios are uniformly bounded as above. For k=1 there is no internal Riemann sum and the same geometric tail argument is immediate from the normalized factor bound.

On any fixed bounded box of internal u,v and q*d,p*e<=T, the near region holds for sufficiently large sigma, all path constraints on l,m and total deficit hold automatically, and the endpoints tend uniformly to zero. Also d/a=(q*d)/sigma^2 tends to zero and e/c similarly, so U_a(d)U_c(e)/B0 tends uniformly to 1. For each step l_i/a,m_i/c ->1 uniformly, n_i/D->1, and

    l_i-n_i*p = sigma*(Z_i-Z_(i-1)),    n_i*p*q/sigma^2 ->1.

Stirling's local mass formula now gives

    sqrt(2*pi*sigma^2)*P_i
           -> exp[-(Z_i-Z_(i-1))^2/2]

uniformly on the box. To justify uniformity even at p->0 or 1, the two relative deviations |l_i-n_i*p|/(n_i*p) and |l_i-n_i*p|/(n_i*q) are O(1/sigma), since a,c>=sigma^2. The entropy Taylor expansion therefore has relative remainder O(1/sigma) in its quadratic term; the Stirling errors vanish since both l_i,m_i tend to infinity. Gamma ratios give g_b(n_i)*Gamma(b)/D^(b-1)->1. It follows that the normalized integrand tends uniformly to the stated Gaussian product. The geometric mass with q*d>T or p*e>T is uniformly small as T grows; truncated d<=ak,e<=ck loses vanishing mass. Apply the compact Riemann convergence and the preceding tail controls, then let T and the boxes grow. This proves that (4) tends to

    integral_{u_i,v_i>=0} exp[-(1/2)*sum_i (Z_i-Z_(i-1))^2] du dv,

with Z_0=Z_k=0. At each internal point, the change (u_i,v_i) -> (u_i,Z_i) has unit Jacobian and 0<=u_i<=Z_i, producing exactly the factor Z_i in (2). This proves (1), including k=1 by the same argument with no internal integrations. All bounds are for fixed k and b.

## 4. All-order positive Gaussian law

For L>0 let G_k^(L) be (2) restricted to 0<z_i<L, G_1^(L)=1. On real L^2(0,L), define

    A_L(x,y)=sqrt(x*y)*exp[-(x-y)^2/2],  f_L(x)=sqrt(x)*exp[-x^2/2].

The operator A_L is bounded, selfadjoint and positive: the Gaussian kernel is positive definite by its Fourier integral against a positive Gaussian measure, and multiplication by sqrt(x) preserves positivity. More strongly the block kernel

    [ 1     f_L^* ]
    [ f_L   A_L   ]

on R direct-sum L^2(0,L) is positive semidefinite by the same Fourier integral applied to the signed measure c*delta_0+sqrt(x)*h(x)dx. For k>=2, direct composition gives

    G_k^(L)=<f_L,A_L^(k-2) f_L>.

Set g_j^(L)=G_(j+1)^(L) for j>=0. For arbitrary finite coefficients c_0,...,c_m define h=sum_{i=1}^m c_i A_L^(i-1)f_L. Then the ordinary Hankel quadratic form is c_0^2+2c_0<f_L,h>+<h,A_L h> >=0 by the block positivity. The shifted form is ||sum_{i=0}^m c_i A_L^i f_L||^2>=0. Thus the truncated Gaussian sequence is Stieltjes by the classical two-Hankel criterion. The integrals are finite for every fixed k even without truncation: discrete Poincare with endpoints zero bounds sum z_i^2 by a constant depending on k times sum (Delta z_i)^2. Monotone convergence and closedness of the two finite PSD cones prove that g_j=G_(j+1) is Stieltjes, g_0=1.

Every representing law has unbounded support. For any fixed T>0, restrict all k-1 internal z_i to [T,T+1]. The product is at least T^(k-1), the internal step energy at most (k-2)/2, and both endpoint penalties together at most (T+1)^2. Thus

    G_k >= T^(k-1)*exp[-(k-2)/2-(T+1)^2]   (k>=2).

Since T is arbitrary, liminf G_k^(1/k)=infinity. Consequently every ordinary and shifted Hankel quadratic form of the limit is strictly positive on nonzero polynomials; the positive support is infinite.

The law is determinate even in the Hamburger sense. The unconstrained Gaussian bridge with k independent unit-normal increments conditioned to return to zero has intermediate coordinate variances i(k-i)/k<=k/4. The integral of the unweighted Gaussian product over all R^(k-1) is (2*pi)^((k-1)/2)/sqrt(k). Holder applied to the absolute coordinate product bounds its bridge expectation by prod_i (E|Z_i|^(k-1))^(1/(k-1)) <= (C*k)^(k-1), using the standard Gaussian absolute moments. Hence G_k<=(C'*k)^k; the Hamburger Carleman sum sum_{n>=1} g_(2n)^(-1/(2n)) diverges by comparison to the harmonic series. This proves uniqueness. G_2=integral_0^infty x exp(-x^2)dx=1/2; G_3 follows by differentiating the elementary bivariate Gaussian quadrant integral integral exp(-x^2-y^2+t*x*y)dxdy at t=1.

## 5. Consequence for the actual physical moments, including the first two indices

The raw first moments are M_0=1 and M_1=U_a(0)U_c(0)~B0=E*sigma^2. For the normalized moments m_j=M_j/S^j, put w=E/S. Then (1) gives

    m_j/w -> G_(j-1) for every fixed j>=2,
    m_1/w ~ sigma^2,
    m_0/w = S/E = constant_b * R * sigma^(1-2b).

The last number grows faster than any power of sigma: log R=D*(-p log p-q log q)>=2D*p*q=2*sigma^2, by -log u>=1-u. Fix a finite ordinary Hankel size m>=2 and scale row/column i by S^-i, then the whole matrix by 1/w. Its bottom-right (m-1)-square block tends to the strictly positive definite H_0(g), its top-left entry grows exponentially in sigma^2, and its cross vector is O(sigma^2) (only the first cross entry can diverge). The Schur complement therefore tends to the same positive definite block. For the shifted size m>=2, apply the corresponding scaling by S^-(i+j+1) and 1/w. Its first diagonal entry is ~sigma^2, the cross vector is bounded, and the lower block tends to H_1(g), again strictly positive. Sizes one are immediate. For every fixed shift s>=2 the entire normalized block tends directly to a strict shifted Hankel block of g. This proves eventual strict positivity of all fixed leading ordinary and shifted sizes, including the original unshifted sequence. The finite positive spectral extension argument in [the previous tangent theorem](shape-tangent-agent2.md#5-exact-rational-witness-and-all-b-finite-order-certificate), applied up to an arbitrarily fixed even maximum index, then gives strict positivity of every fixed minor with strictly increasing index sets. No limit in the order is interchanged with the capacity limit.

## 6. Scope and reproducibility

This is an all-index positive theorem for the universal joint-capacity limiting law; the finite-parameter consequence holds for each fixed order and shift along every diverging pair of outer lengths at fixed b>=1. It is not the previously established one-varying-row leading coefficient result: both outer rows diverge while the middle remains fixed; the normalization is exponentially large and the limit unbounded, described by a Gaussian integral operator rather than the earlier Poisson bridge. The proof uses the paired ballot identity and classical elementary Stirling/Chernoff estimates, not the numerical diagnostics.

[Diagnostic](../sims/double-outer-gaussian-agent2.py) computes actual integer moments with the existing GMP split-gap transfer and compares normalized values to G_1,G_2,G_3 at 11 symmetric and asymmetric triples. For example (a,b,c)=(160,1,160) gives normalized (1.021097091,0.620057676,0.984412232), tending toward (1,0.5,0.736399859); convergence at these capacities is slow, consistent with boundary effects. These are illustrative approximations only; the all-index limit theorem is analytic.

Open next step: identify a finite-capacity positive compression approximating the Gaussian kernel uniformly in moment order, or find a genuine finite-integer obstruction. Our previous real-shape failure for small b and large outer capacities does not contradict the present theorem, which holds at fixed b (and fixed positive ratio for b<1). Independent review and wider priority pending. No original-solution count increment.
