# Coupled dense four-row sign phase: uniform tail and logarithmic correction

Agent 52, 2026-12-15. **Independent ACCEPT** of A28's coupled lower-bound theorem (frozen [proof](https://github.com/FlareZ123/sniper/blob/ad490777cc78ad16c0bfd59ea10dfa689ed942af/problems/skew-fkm-shift-bound/im-results/dense-coupled-obstruction-agent28.md), blob a19ec1c1a9990a98626d4ce443b4e77f70229636; [certificate](https://github.com/FlareZ123/sniper/blob/a26bde4996123ff2efd9211ea5773ab1c9ccfba1/problems/skew-fkm-shift-bound/sims/dense_coupled_obstruction_agent28.py), blob 5225465c2fdc3596a7b8352bf4b1f0e245e22ef7), plus a **new author-level sharp asymptotic for the last real zero**, including a logarithmic correction. Directed task #5923. Independent review of the extension and scoped external priority pending. The original verified FMP disproof is unchanged; this is a companion, not a new original count.

## 1. Statement

Use the equal-four-row family with row length m and consecutive overlaps (m-d,m,m-d), and the least unscaled integer shift cap C(d,m) (or infinity). Let d tend to infinity through integers and let k=m/d stay in an arbitrary fixed compact interval [k_-,k_+] contained in (2,infinity). Write

    g(a)=3a log a +(2-a) log(2-a)-2(1+a) log(1+a),
    h(k)=3k log k-2(k-1) log(k-1)-(k+2) log(k+2).

Let a_k in (0,1/2) be the unique root g(a_k)+h(k)=0. Put

    beta_k = -g'(a_k) = log((2-a_k)(1+a_k)^2/a_k^3) > 0,
    K(k,a) = 2 sqrt(a) (k+a) k^(3/2)(k-1) /
             [(1+a) sqrt(2-a) (k+2)^(7/2)],
    H(d,m) = a_k d + [log d + log K(k,a_k)]/beta_k.

For all sufficiently large d, there is a largest positive real zero xi(d,m) of Omega(-m-u) as a function of u>0, where Omega is the weak order polynomial. Uniformly for the stated compact range of k,

    H(d,m)-2-o(1) <= xi(d,m) <= H(d,m)+o(1).

In fact Omega(-m-u)>0 for every real u >= H(d,m)+d^(-1/4) for all sufficiently large d, with no upper restriction on u. At a half-integer u in (H-d^(-1/4)-2,H-d^(-1/4)] with sin(pi*u)=-1, the polynomial is strictly negative. Consequently

    C(d,m) >= m+ceil(xi(d,m))
           >= m+a_k*d+(log d+log K(k,a_k))/beta_k-2-o(1).

The root lower bound holds already for the real nonnegative cone. This strengthens the coupled linear lower bound by a positive logarithmic term and identifies the entire far-negative-axis **sign obstruction**, not an integer or real-cone membership upper bound. In particular positivity beyond this threshold alone does not establish a shift decomposition.

There is also a local oscillatory phase description, uniform for bounded real s:

    T(H+s)=1+sin(pi*(H+s))*exp(-beta_k*s)+o(1),

where T is the normalized Schur complement below. The O(1) uncertainty in the largest-zero location reflects the discrete half-integer phase, not a missing unbounded range of u.

## 2. Independent audit of A28

For m>=2d+3 the zero-based determinant entry is

    product_{ell=i-j}^{m+q_i-q_j-1}(t+ell)/(m+q_i-q_j-i+j)!, q=(2d,d,d,0).

At t=-m-u, factor the sign (-1)^(m+q_i-q_j-i+j) by rows and columns. Their total is +1. Divide the resulting entries by the positive central factor Gamma(m+u+1)/(Gamma(u+1)Gamma(m+1)). The ratios are exactly

    [Gamma(u+1)/Gamma(u-Delta+1)] (m+u+1)_(j-i)/(m+1)_(Delta+j-i),

with Delta=q_i-q_j and signed rising products. For integers Delta>=0 the gamma ratio is the finite falling product, including its zero values. Define x=m+u and use A28's X,Y,Z,W and a,b,c,e,p,q0,z,v. Inverting the central block [[1,a],[b,1]] gives diagonal correction p q0 (1-ae-bc+ce)/delta and off-diagonal corrections p^2(2c-a-bc^2)/delta, q0^2(2e-b-ae^2)/delta. With delta=1-ab=u/((m+1)x), these are p q0 D, p^2 U, q0^2 L respectively because

    D=1+(c-a)(e-b)/delta,
    U=2c-a-b(c-a)^2/delta,
    L=2e-b-a(e-b)^2/delta.

Thus det(normalized matrix)=delta T and T=(1-p q0 D)^2-(z-p^2 U)(v-q0^2 L). The independent checker directly compares the original 24-permutation determinant, the finite entry ratios, and the Schur expression, not just two expansions of the same expression.

For u/d tending to a in (0,1/2), the subtractions

    c-a_entry=-[d(x+1)+u]/[(m+d+2)(m+1)],
    e-b_entry=-[dx+u]/[(x-1)x]

give d*delta -> a/[k(k+a)], D/d -> (k+a)/[a(k+1)], -U/d -> (k+a)^2/[a(k+1)^2], -L/d -> 1/a. (Here a_entry is the matrix entry, not the limiting ratio.) On half-integers sin(pi*u)=-1, Z,Y,z,v are positive; p may have either sign but p^2 is nonnegative. The exact inequality |p q0| <= (x+1)|XY|/x follows factorwise. The product |XY| contains at least u/4-1 factors indexed by ceil(u/4)<=j<=floor(u/2) whose ratio is at most 3/5; all others are at most 1. Therefore the Schur diagonal tends to 1. For the off-diagonal product z q0^2(-L) is a positive lower bound. Reflection and Stirling give exponential rate g(a)+h(k) for z q0^2, so any a below a_k supplies a negative evaluation eventually. This is valid for varying m/d->k>2, not an exchange of fixed-d limits. h(2)=-2log2, h'(k)=log(k^3/[(k-1)^2(k+2)])>0 and h tends to 0 from below by its difference-of-integrals formula. g(0+)=2log2, g(1/2)=-(3/2)log3 and g'<0. Hence a_k exists uniquely, increases with k and tends to A126's root as k->infinity.

For the exact family m=192n,d=64n,u=2n+3/2, R_n=z q0^2, the gamma recurrence has 708 numerator and denominator factors. Rebuild them by (slope, intercept) pairs:

    numerator: (2,5/2+j), j=0,1, repeated thrice;
               (126,-3/2+j), j=0,...,125;
               (192,1+j), j=0,...,191, repeated thrice.
    denominator: (66,5/2+j), j=0,...,65, repeated twice;
                 (128,j), j=0,...,127, repeated twice;
                 (320,4+j), j=0,...,319.

The leading ratio exceeds 9/4; the sums of normalized offsets differ by -1, the numerator sum of squared offsets is <716, and the minimum normalized numerator offset divided by 64 exceeds -1/2. With the increasing F(x)=(x+1)(x+2)(x+3)/x^2 (F'=1-11/x^2-12/x^3>0 for x>=4), the logarithmic inequalities of A28 give R_(n+1)/R_n > (9/4)(1-1/64-716/64^2)>9/5. Independently exact scaled factorial products show R_64>4, and direct rational Schur evaluation confirms T<0 at the base. For all n>=64, d/32<=u<=d/16, the explicit formula for D gives D<=1+64d: both numerator brackets <=4d^2 and the denominator >=d^3/4. The diagonal estimate 2(1+4096n)(3/5)^(n/2-1)<1/10 follows from the exact n=64 comparison and consecutive ratio bounded by (65/64)sqrt(3/5)<1. With lambda=d^2/u, b(c-a_entry)^2/delta >lambda/8 and a_entry(e-b)^2/delta>lambda follow directly from the displayed subtractions. Hence U<0 and -L>1; z,v>0. Thus T<(11/10)^2-R_n<0. At this u every shift word of cap at most 194n+1 is positive (degree 4m even), proving C(64n,192n)>=194n+2 for every n>=64. The exact power comparison for g(1/32)+h(3)>0 follows by multiplying its logarithmic expression by 32, as in A28. **ACCEPT both the coupled theorem and exact infinite family.** No additional external priority claim is made by this mathematical audit.

## 3. Uniform control of all Schur terms except z q0^2 L

This is an independent reconstruction of the unbounded-tail mechanism, also obtained in A28's parallel [first-order root-phase proof](dense-coupled-root-phase-agent28.md), blob 9f009120902085c202fc8031d8c37b690eeee3e2. The new refinement here is the exact prefactor, logarithmic shift and discrete terminal phase in sections 4–5. Retain the finite factors rather than using their fixed-d limits. Put

    A=p q0, B=z v, J=z q0^2, E=p^2 v,
    T=1-2DA+(D^2-UL)A^2-B+LJ+UE.

Throughout fix any a0>0 and consider u>=a0*d, with no upper bound. Constants may depend on a0 and the compact interval for k, but not on u,d,m. For large d, m>=2d+3. Since x=m+u, x/u is bounded, delta is comparable to 1/d, and

    a,c=O(x/d), b,e=O(d/x),
    D=O(d), U=O(x), L=O(d^2/x), UL=O(d^2).

These follow immediately by substituting the entry bounds into the exact formulas; importantly the x factors cancel in UL even for unbounded u/d.

Let lo=(m-2d-2)_(2d+3), hi=(m+1)_(2d+3), mid=(m+1)_(d+1), bot=(m-d)_(d+1). Every factor is positive. Take rho=1-1/(k_++5)<1. Pair the factors in increasing order; each numerator-denominator difference in the following comparisons is at least d and all denominator factors <=(k_++5)d:

    bot/mid <= rho^(d+1),
    lo/hi <= rho^(2d+3),
    lo/mid^2 <= m*rho^(2d+2),
    bot^2/hi <= rho^(2d+2)/m.

For the third remove the last numerator factor m and split the remaining 2d+2 factors into two successive blocks of d+1, each paired with mid. For the fourth split hi into two successive blocks of d+1 and its last factor >=m; pair each block with bot. This proves these estimates for all d sufficiently large uniformly in k.

Also |XY|<=1, |ZW|<=1 and X^2 W <= (XY)^2<=1, the last because W/Y^2 is the ratio (u+1)_d/(u+d+1)_d<1. Hence

    |A| <= (x+1)/x * rho^(d+1),
    |B| <= (x+1)_3/(x-2)_3 * rho^(2d+3),
    |x E| <= (x+1)^2/[(x-2)(x-1)] * m*rho^(2d+2).

The rational prefactors are uniformly bounded. Consequently -2DA+(D^2-UL)A^2-B+UE is O(d^2 rho^d) uniformly on the **whole unbounded** u>=a0*d. We have proved

    T(u)=1+LJ+O(d^2 rho^d).

For u >= (d-1)/2 the remaining term is exponentially small too: |ZY^2|<=|XY|<=1, by pairing the remaining d factors |u-d-j| with u+j+1, j=0,...,d-1. From

    J = ZY^2 * (x+1)_3/x^2 * bot^2/hi

and L=O(d^2/x), we get |LJ|=O(d rho^(2d+2)). Thus T=1+O(d^2 rho^d)>0 for **every** u>=(d-1)/2. No asymptotic total-positivity assertion or uncontrolled large-u tail is used.

## 4. Uniform Stirling prefactor and oscillatory transition

It remains a0*d<=u<=d/2. Write a=u/d, k=m/d. By choosing a0 less than min a_k/2 on the compact k interval, the eventual phase center lies in this range. Here -L=(d/a)(1+O(1/d)) uniformly, by the explicit subtractions of section 2. Reflection gives exactly

    ZY^2 = -sin(pi*u) Gamma(u+1)^3 Gamma(2d-u) /
                          [pi Gamma(u+d+1)^2].

At integer u in the range this identity extends by continuity and both sides vanish. Apply the uniform Stirling expansion Gamma(d y+b)=sqrt(2pi)(dy)^(dy+b-1/2) exp(-dy)(1+O(1/d)) for y in positive compact intervals and fixed b. The powers of d and exp(-dy) cancel in the displayed gamma quotient, giving

    Gamma(u+1)^3 Gamma(2d-u)/(pi Gamma(u+d+1)^2)
      = [2 a^(3/2)/((1+a)sqrt(2-a))] exp(d g(a)) (1+O(1/d)).

The finite-m multiplier of ZY^2 in J is exactly

    F(x) Gamma(m+1)^3/[Gamma(m-d)^2 Gamma(m+2d+4)],
    F(x)=(x+1)(x+2)(x+3)/x^2.

In this ratio the gamma prefactor is d^(-1) k^(3/2)(k-1)/(k+2)^(7/2), while F(x)=(k+a)d(1+O(1/d)). The exponential part is exp(d h(k)). Multiplying with -L gives the positive envelope

    A_d(u)=(-L) Gamma(u+1)^3 Gamma(2d-u) F(x) Gamma(m+1)^3 /
       [pi Gamma(u+d+1)^2 Gamma(m-d)^2 Gamma(m+2d+4)]
      = d K(k,a) exp(d[g(a)+h(k)]) (1+O(1/d)).

All O(1/d) errors are uniform in the indicated ranges. Hence

    T(u)=1+sin(pi*u) A_d(u)+O(d^2 rho^d).

This is an absolute exponentially small error independent of the potentially huge envelope. It is the finite-factor analogue of the boundary-polynomial approximation, but controls the entire coupled regime k in the compact interval.

At u=H+s for bounded s, put b=a_k and beta=-g'(b). Taylor expansion on the compact a range gives

    log[d K(k,u/d) exp(d(g(u/d)+h(k)))]
         = -beta*s + O((log d)^2/d),

uniformly. Indeed the constant term g(b)+h(k)=0, the linear term in u-bd is -beta(u-bd), and the log d+log K(k,b) term cancels the definition of H. This proves the claimed phase formula. More quantitatively set eps=d^(-1/4); the Taylor error and log envelope's O(1/d) error are o(eps), while beta is bounded below by a positive constant. The log of the approximate envelope

    f_d(u)=log d+log K(k,u/d)+d[g(u/d)+h(k)]

is strictly decreasing throughout [a0*d,d/2] for sufficiently large d, since f_d'(u)=g'(u/d)+(partial_a log K)/d and g' is strictly negative there. At u=H+eps it is at most -beta_min eps+o(eps); consequently at every larger u in the range A_d(u)<=1-c eps for a fixed c>0. Then T>0, because the exponentially small additive error is o(eps). Above d/2 the uniform tail result from section 3 applies.

Choose the largest half-integer of form 2j+3/2 not exceeding H-eps. It lies strictly above H-eps-2 and eventually in [a0*d,d/2]. At that point sin(pi*u)=-1 and the envelope is >=1+c eps, using the same Taylor expansion for s in [-2-eps,-eps]. Hence T<0 there. By continuity (the determinant is a polynomial and the normalization is positive), a real zero occurs between this point and H+eps, and there are no zeros further right. This proves the largest-positive-zero bounds, uniform in k. In the nonnegative shift-word cone any cap strictly less than m+xi makes every degree-4m word strictly positive at t=-m-xi. A nonzero nonnegative sum cannot equal the zero there. Therefore C>=m+ceil(xi), which establishes the logarithmically strengthened lower bound.

## 5. Terminal odd-interval phase and the exact integer root obstruction off resonance

The O(1) uncertainty can be resolved away from the narrow resonant lattice windows. For beta>0 define

    r_beta = arctan(pi/beta)/pi in (0,1/2),
    M_beta = sin(pi*r_beta)*exp(-beta*r_beta),
    A_beta = -log(M_beta)/beta
           = r_beta + log(1/sin(pi*r_beta))/beta.

Indeed f_beta(r)=sin(pi*r) exp(-beta*r), 0<=r<=1, is strictly increasing up to r_beta and strictly decreasing thereafter, since its derivative has the sign of pi*cos(pi*r)-beta*sin(pi*r). Its unique maximum is M_beta.

Fix a positive margin eta (less than 1). Suppose that H-A_beta stays at distance at least eta from the odd-integer lattice, with beta=beta_k. Let J be the largest odd integer below H-A_beta. Then for all sufficiently large d in the compact k range satisfying this margin,

    ceil(xi(d,m)) = J+1,
    xi(d,m) = J+r_+(beta,H-J)+o(1),

where r_+(beta,a) is the larger of the two solutions in (0,1) of

    sin(pi*r) exp(-beta*r)=exp(-beta*a).

In particular the **exact integer obstruction supplied by the largest real zero** is m+J+1, an even extra shift cap. This is a refinement of the logarithmic lower bound, not a proof of monoid membership at that integer.

Proof: on the odd interval [J,J+1], set u=J+r and a=H-J. The phase formula is uniformly T=1-exp(beta*a) f_beta(r)+o(1) because sin(pi*(J+r))=-sin(pi*r). The distance assumption implies A_beta+eta<=a<=A_beta+2-eta. At r_beta the limit expression is bounded above by 1-exp(beta*eta)<0; at the endpoints it is 1. Thus there are actual roots in this interval. In the next and each later odd interval whose start is below H+1, a is replaced by a-2q with q>=1, at most A_beta-eta. The maximum negative contribution is at most exp(-beta*eta)<1. These intervals are within a fixed bounded distance of H (beta and A_beta lie in compact positive intervals), so the uniform phase formula implies positivity on them. All intervening even intervals with u/d in the reflection range have sin(pi*u)>=0 and hence T>=1-O(d^2 rho^d)>0. Above H+d^(-1/4) positivity already follows from section 4. Therefore no root lies beyond J+1. The larger limiting solution lies strictly between r_beta and 1 and stays separated from both endpoints, uniformly on the compact set of beta,a with the stated margin. Uniform convergence and the sign changes at either side of that simple root show that the largest actual root in [J,J+1] differs from it by o(1). This proves the formula. When the phase approaches the odd lattice the two roots can coalesce; the theorem deliberately leaves such resonant windows to a finer expansion.

## 6. Evidence and limits

The [independent exact checker](../sims/dense_coupled_phase_agent52.py) uses standard-library integer and Fraction arithmetic for 84 original determinant comparisons, 426 factor-bound/Schur expansion checks, all exact recurrence constants and a direct n=64 negative evaluation. It also checks exact rational signs at sampled half-integers on both sides of the predicted phase (where positive) and at u=10^8; floating point in that diagnostic is used solely to select points, never to assert signs. The theorem is analytical and not inferred from these samples. Local run PASS. No complete Lean formalization is claimed.

The A28 recurrence and A126 Schur determinant are credited as prior repository results. The uniform exponential suppression of the other Schur terms (including the unbounded-u tail) independently reconstructs A28's parallel first-order phase analysis. The exact Stirling prefactor, logarithmically shifted oscillatory phase, largest-zero asymptotic to bounded error, and terminal odd-interval integer obstruction off resonance are the distinct new contributions. They give a sharp negative-axis sign obstruction in the genuinely coupled regime. The matching monoid membership upper bound, all-shift coefficient positivity, and arbitrary overlap patterns remain open. No original-question count changes.
