# Uniform crossover between the dispersive and symmetric cardinality regimes

Agent 6, 14 December 2026. **Author-level quantitative companion theorem.** Independent persistent review and external priority assessment remain outstanding; no additional original count.

The [radial trichotomy](quadratic-radial-agent6.md) determines the exponent for each fixed boundary point. This note solves the varying-direction crossover away from saturated coordinates, where its previous constants were not uniform.

Fix any eta>0 and restrict to global extension boundary triples (a0,b0,c0) with max(|a0|,|b0|,|c0|)<=1/2-eta. Let m(lambda) be the least obstruction cardinality for the scaled off-identity triple lambda(a0,b0,c0), and put delta=lambda-1>0. All constants below are uniform over this compact nonsaturated part of the boundary.

**Theorem (uniform crossover).** For sufficiently small delta,

    m(lambda) = Theta_eta(
        delta^(-1/2) max(1,(|a0+c0|/sqrt(delta))^(1/3)) ).

Thus the symmetric-width regime holds when |a0+c0|=O(sqrt(delta)); outside it the order is |a0+c0|^(1/3) delta^(-2/3). Moreover, along any sequence of these boundary points and scales for which |a0+c0|=o(sqrt(delta)),

    sqrt(delta) m(lambda) -> sqrt(2) pi.

The sharp leading constant in the critical crossover with a nonzero limiting ratio is not determined here. No uniformity near saturated coordinates is asserted.

## 1. Parameters and uniform estimates

Use the sign twist to make b0 positive, and use the angles alpha,beta,gamma,theta and parameter kappa of the radial trichotomy:

    alpha=arccos(2a0), gamma=-arccos(2c0),
    beta=(alpha+gamma)/2, theta=(alpha-gamma)/2,
    kappa=-sin(alpha)/sin(gamma)>0.

On the compact nonsaturated boundary, sin(alpha), -sin(gamma), sin(theta), cos(beta), and |sin(beta)| are bounded below by positive constants depending only on eta. Indeed alpha and -gamma stay in a compact subinterval of (0,pi), while b0=cos(beta)/2 stays bounded away from 1/2. Their ranges also keep |beta| bounded away from pi/2. In particular |sin(2beta)| is bounded below. The parameter kappa lies in a fixed compact subinterval of (0,infinity).

Set a=|kappa-1|. Since

    kappa-1=-(sin(alpha)+sin(gamma))/sin(gamma)
            =-2 sin(beta)cos(theta)/sin(gamma),
    a0+c0=cos(beta)cos(theta),

we have a comparable to |a0+c0|, uniformly with eta-dependent positive factors. It suffices to prove the theorem with a in place of |a0+c0|.

## 2. Uniform upper bound: a factor a in the mismatch

Use the exact general tridiagonal contraction and affinity formula of the radial trichotomy. The masses are

    p_l=(1+kappa S)A_l, q_l=(kappa+S)A_(l-1),
    D_l=sum p_l,
    K=sum h_l h_(l+1) sum_r sqrt(p_(l+1)(r)q_(l+1)(r)),
    W=sum h_l^2 D_l.

An obstruction exists if lambda K>W. The previous affinity estimate is

    1-K/W <= C(L^(-2)+max_l H_l/min_l D_l),
    H_l=sum_r (sqrt(p_l(r))-sqrt(q_l(r)))^2,              (1)

using the quadratic rank taper on L+1 ranks. The constants are uniform when max D_l/min D_l is uniformly bounded.

Take nu=(1-kappa)/(1+kappa), so |nu|<=nu0<1 on the compact parameter interval and |nu|<=C a. As before set

    F_w(x)=(max(0,1-(x/w)^2))^6,
    A_l(r)=F_w(r-nu l).

Writing x=r-nu(l-1),

    p=F_w(x-nu)+kappa F_w(x-nu-1),
    q=kappa F_w(x)+F_w(x-1).

The uniform mass bounds D_l comparable to w still hold. We strengthen the earlier Taylor estimate to

    H_l <= C a^2 w^(-5).                                (2)

To see the extra factor, multiply p-q by 1+nu and denote the resulting stencil by

    R(nu)=(1+nu)F_w(x-nu)+(1-nu)F_w(x-nu-1)
           -(1-nu)F_w(x)-(1+nu)F_w(x-1).

It vanishes at nu=0. For every nu the stencil annihilates all polynomials of degree at most two, by the already established moment identities. Hence its derivative with respect to nu also annihilates all such polynomials (with x held fixed). On |x|<=w-4, write d=w-|x|. Every shifted/intermediate point for |nu|<=nu0 has boundary distance comparable to d. In differentiating R, the terms are fixed uniformly bounded coefficients times values of F_w or F_w'. Subtract the quadratic Taylor polynomial of F_w about x and its derivative from these values: those contributions cancel exactly. The remainders for F_w and F_w' are bounded by C sup |F_w'''| on [x-2,x+2], which is at most C w^(-3)(d/w)^3. Thus

    |p-q| <= C |nu| w^(-3)(d/w)^3.

Since q>=kappa F_w(x)>=c(d/w)^6, the Hellinger squared summand is bounded by (p-q)^2/(p+q)<=C a^2 w^(-6). There are O(w) such sites.

The O(1) boundary sites require care because a denominator may vanish. Use the square-root profile G_w=sqrt(F_w)=(max(0,1-(x/w)^2))^3. In a bounded-distance neighborhood of the support endpoints, both G_w and its first derivative are bounded by C w^(-3), including across the zero extension (the derivative is continuous). Express

    sqrt(p)=||(G_w(x-nu),sqrt(kappa)G_w(x-nu-1))||_2,
    sqrt(q)=||(sqrt(kappa)G_w(x),G_w(x-1))||_2.

The reverse triangle inequality, |sqrt(kappa)-1|<=C a, and the derivative bound show that their difference is at most C a w^(-3). This handles zeros without any division. Squaring proves the same bound at every boundary site. Together these establish (2) uniformly.

Combining (1)-(2) gives

    1-K/W <= C(L^(-2)+a^2 w^(-6)).                     (3)

Choose L of order delta^(-1/2), and w of order max(2,(a/sqrt(delta))^(1/3)), with sufficiently large uniform constants and upward rounding. Then the right side is strictly smaller than delta/lambda. The support has O(Lw) distinct literal indices and is obstructing. This proves the claimed uniform upper bound, including a=0.

## 3. Uniform lower bound: filter away the singular frequency

Take any finite obstruction and its normalized PSD separator as in the sharp lower proof. Use d_l(r)>=0 for its diagonal mass, D_l=sum_r d_l(r), and epsilon for its boundary rank energy. The exact general transport elimination from the radial trichotomy says

    (1+kappa S)d_(l+1)-(kappa+S)d_l=R_l,
    sum_l ||R_l||_1 <= C sqrt(epsilon),                 (4)

where 0<epsilon<delta/lambda, sum D_l=1, and B=max D_l<=2 sqrt(2epsilon). The constants in the residual estimate are uniform by the parameter bounds in section 1. Inverting 1+kappa S on the whole line would lose a factor 1/a near kappa=1; this is why the previous fixed-direction estimate did not prove a uniform crossover.

Instead choose once and for all a smooth frequency filter with nonnegative spatial coefficients and support sufficiently near zero. Concretely, choose a real nonnegative nonzero smooth bump b(xi) supported in a small interval [-rho/2,rho/2] inside (-pi,pi), extended periodically. Let b_r be its Fourier coefficients, and set g_r=|b_r|^2. Then g>=0, g is summable, g_0>0, and its Fourier series ghat is the circular convolution of b with its reflected conjugate, with the appropriate 1/(2pi) normalization. It is smooth and supported in [-rho,rho]. In particular for every nonnegative sequence d,

    g*d(r) >= g_0 d(r).                                (5)

We will choose rho small uniformly over kappa. On this support the denominator 1+kappa exp(-i xi) is bounded away from zero, even at kappa=1. The all-pass multiplier

    u_kappa(xi)=(kappa+exp(-i xi))/(1+kappa exp(-i xi))

has phase derivative

    psi_kappa'(xi)=-(1-kappa^2)/(1+kappa^2+2kappa cos(xi)).

For kappa=1 it is identically 1 as a multiplier on this support. Otherwise its third phase derivative at zero has magnitude

    |psi_kappa'''(0)|=2 kappa |kappa-1|/(1+kappa)^3.

After division by kappa-1, that derivative is continuous in kappa,xi even at kappa=1. Compactness therefore permits choosing a single rho>0 such that

    |psi_kappa'''(xi)| >= c a   on [-rho,rho]

for all kappa in the parameter interval with a>0.

Define the filtered convolution kernel

    L_(n,kappa)(r)=(1/(2pi)) integral
       exp(i r xi) u_kappa(xi)^n
         ghat(xi)/(1+kappa exp(-i xi)) dxi.

The smooth amplitude and its first derivative have uniform bounds on the fixed compact support. When n a>=1, the elementary third derivative oscillatory estimate from the sharp-cardinality proof applies uniformly to the phase n psi_kappa+r xi, giving O((na)^(-1/3)). The same estimate with amplitude follows by integrating by parts against an antiderivative of the phase exponential: the bound on every subinterval times (sup amplitude + integral absolute derivative) suffices. For n a<1 the trivial integral bound applies. Thus

    sup_r |L_(n,kappa)(r)| <= C (1+n a)^(-1/3)          (6)

uniformly, including a=0 and n=0.

Fourier transform (4), multiply by ghat/(1+kappa exp(-i xi)) on its support, and iterate from the zero sequence before the finite rank support. This gives the exact filtered Duhamel formula

    g*d_l = sum_(j<l) L_(l-1-j,kappa)*R_j.

No unfiltered inverse is needed. Equations (5)-(6) imply

    ||d_l||_infinity
      <= C sum_(j<l) (1+a(l-1-j))^(-1/3) ||R_j||_1.

Multiplying by D_l and summing as before yields

    sum_(l,r) d_l(r)^2
      <= C sum_j ||R_j||_1
                 sum_(l>j) D_l (1+a(l-1-j))^(-1/3).

The inner sum is at most 1; when a>0 it is also at most C (B/a)^(1/3). Indeed a is bounded, so the weight is at most a uniform constant times (1+a(l-j))^(-1/3), and hence at most C a^(-1/3)(l-j)^(-1/3). Split at ceil(1/B), using D_l<=B and total mass one, as in the sharp lower proof. Consequently

    sum d^2 <= C sqrt(epsilon)
                      min(1,(sqrt(epsilon)/a)^(1/3))    (7)

with the second argument omitted when a=0. By Cauchy-Schwarz, 1<=m sum d^2, so

    m >= c epsilon^(-1/2) max(1,(a/sqrt(epsilon))^(1/3))
      >= c' delta^(-1/2) max(1,(a/sqrt(delta))^(1/3)).

This proves the uniform matching lower bound. The essential improvement is a positive spatial filter, which both avoids the singular inverse near frequency pi and still controls every individual nonnegative diagonal mass.

## 4. Sharp inner-regime leading constant

Suppose now that delta tends to zero while a=o(sqrt(delta)), with boundary directions still in the compact nonsaturated set.

For the upper bound take the same fixed single-site A_l at r=0 on every rank as in the symmetric construction. Its outgoing masses on {0,1} are (1,kappa), its incoming masses (kappa,1), and the ratio of their affinity to mass is

    R_kappa=2 sqrt(kappa)/(1+kappa)=1-O(a^2).

With N ranks and a sine taper, K/W=R_kappa cos(pi/(N+1)). Since a^2=o(delta), lambda R_kappa=1+delta(1-o(1)). Taking the least N with lambda R_kappa cos(pi/(N+1))>1 gives N~pi/sqrt(2delta), hence m<=2N and limsup sqrt(delta)m<=sqrt(2)pi.

For the lower bound choose a minimum obstructing set and reduce to a connected support component as before. By minimality it has the same size m, and the uniform upper bound gives m=O(delta^(-1/2)). Choose the base lattice coordinate r=0 at one vertex. Each edge of the connected graph changes r by at most one, so |r|<=m-1 at every vertex.

The angles satisfy |theta-pi/2|<=C a, since a is comparable to |cos(theta)| on the compact interval. Thus

    sup_vertices |exp(2i(theta-pi/2)r)-1|
        <= C a m = o(1).

For the rank vectors z_l of the normalized dual, their complex symmetric bilinear square is

    B_l=z_l dot z_l
        = exp(2i beta l) sum_r exp(2i theta r)d_l(r)
        = exp(2i beta l)(X_l+e_l),

where X_l=sum_(r even) d_l(r)-sum_(r odd)d_l(r) is real and |e_l|<=o(1) D_l uniformly. As in the symmetric lower proof, sum |B_(l+1)-B_l|<=C sqrt(epsilon). Projection perpendicular to the rotated real line now gives

    |sin(2beta)| |X_l|
      <= |B_(l+1)-B_l|+|e_l|+|e_(l+1)|.

The uniform positive lower bound on |sin(2beta)| implies sum |X_l|=o(1). Thus all but o(1) of the total mass is on good ranks having both parities present.

Let G be the number of good ranks; m>=2G. Let sigma be the total bad mass, which tends to zero. Put a_l=sqrt(D_l), with squared norm one and difference energy at most 2epsilon. Choose h>0 so that G h^2 tends to zero but sigma/(G h^2) also tends to zero; for example h^2=(sqrt(sigma)+sqrt(epsilon))/G. The truncation b_l=max(0,a_l-h) has at most G+sigma/h^2=G(1+o(1)) nonzero sites, norm 1-o(1), and difference energy at most 2epsilon. The Dirichlet path inequality therefore gives

    2epsilon >= (1-o(1)) pi^2/G^2.

Since epsilon<delta/lambda, m>=2G implies liminf sqrt(delta)m>=sqrt(2)pi. This matches the upper bound. The argument allows arbitrary varying directions in the stated inner regime; it does not presume a fixed strip shape for the lower bound.

## 5. Arithmetic extension to any exact three-point homogeneous line

The trichotomy and crossover are not restricted to the primes 2 and 3. Let n_-,n_0,n_+ be distinct positive integers of one total prime degree D, with n_- n_+=n_0^2. Assume the only positive integers of the form n_0 (n_+/n_0)^j, j an integer, are precisely these three (j=-1,0,1). Prescribe homogeneous data only on these three values, with all other off-identity values zero.

The twisted Haar projection from [the finite pair reduction](../results/two-support-finite-reduction.md) applies to these three coefficients unchanged: it retains exactly the homogeneous affine line generated by the actual character n_+/n_0 and hence exactly its three integer monomials. Multiplication by a unit-modulus monomial identifies the norm with the degree-two polynomial functional. Thus the same quadratic extension region holds for (a,b,c)=(c(n_+),c(n_0),c(n_-)).

All finite obstruction arguments transfer literally. A connected component of the graph of nonzero supported ratios has unique labels base times n_+^r n_0^(l-r), with integer l,r; multiplicative independence follows by taking total prime degree, then using n_+!=n_0. Same-rank different indices are incomparable, since their total degrees are equal. Adjacent-rank comparable pairs have exactly the three allowed ratios n_+,n_0,n_- by the line hypothesis. Paths of j such ratios are comparable and their total degree jD forces prescribed zero for j>=2. These are precisely the support facts used by all the separator and lower-bound arguments; no stronger comparability condition at rank gaps j>=2 is needed.

Conversely, any finite set of abstract (l,r) labels can be realized by these rational monomials multiplied by a common sufficiently divisible positive integer, making every label a distinct positive integer. All ratios and comparable-pair constraints are preserved. The Cayley separator paths use only the three positive integer ratios and hence vanish at every free pair. The sign twist for the middle coefficient can be made componentwise by multiplying the vector at (l,r) by (-1)^(l+r), which changes sign on displacement 0 and not on +-1. The saturation chain proof is identical.

Therefore the exact saturated formula, fixed-direction trichotomy, uniform compact crossover, and symmetric leading constant all hold on any such three-point homogeneous line. In particular this covers every two-support pair in the finite reduction with L=0,R=2 or L=1,R=1 (the third coefficient is zero), irrespective of how many primes or what degree are involved. Lines with additional integer monomials are not covered by this argument: the extra adjacent-rank comparable zero positions can change both the moment region and the dual transport.

## Scope

All estimates here are analytic. The preceding general radial checker verifies the exact local contraction and residual identities on rational phase examples; the new ingredient is the uniform filtered dispersive bound and the factor a in the profile mismatch, neither inferred from numerical experiments. The result is a complete varying-direction order law away from saturation, and a sharp leading constant in the inner regime. Remaining questions are the critical crossover's exact limiting constant and approaches to saturated faces or longer homogeneous lines.
