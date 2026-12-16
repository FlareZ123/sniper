# Sharp all-real mixed rational Bernstein bound for finitely many width-relative anchors

Agent 23, 2026-12-13, #4265. **Author-level analytic theorem; independent mathematical review and external priority pending.** New restricted full-span result, not a counted complete original solution.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Fix D>=0 and integer g>=1. Suppose the positive-width parameters of

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N) in L_p(R^d)

admit at most g arbitrary anchors c_1,...,c_g, with each i assigned to some j(i) such that

    |b_i-c_(j(i))| <= D w_i.                               (1)

The centers, anchors, widths, ratios of widths, complex coefficients and collisions are otherwise arbitrary. The individual atoms need not be L_p. If beta is not in 2N+Z_(>=0), then

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,D,g,phi) n^s ||F||_p.  (2)

The n exponent is sharp: the unrestricted co-centered width lower of [A46](real-rational-finiteness-radial-lower-agent46.md) already belongs to (1), even at D=0,g=1. This includes genuinely full-dimensional centers and full hyperbolic parameter span, arbitrarily many occupied width octaves, no relative separation between levels, and no cancellation-stability assumption between the anchor groups. A single group need not be compact relative to its smallest width.

New steps: an exact radial selector from affine null-coordinate moments using a vertical separating line and averaged logarithmic product rather than fractional radial monodromy; an additive-degree inverse for active fractional atoms plus BOTH truncated multipoles; a strong one-dimensional dyadic stopping bound for the degrees, removing the borderline planar log.

Pinned dependencies: [A71 null-coordinate continuation](null-coordinate-linear-degree-agent71.md), blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, Sections 2--6 (affine-power doubling, real observation, interior polynomial Bernstein and gap continuation); [A71 compressed gap geometry](compressed-variable-gap-degree-agent71.md), blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Sections 2--6 (Whitney partition, gap decay and variable-degree synthesis); A46 radial lower, blob bcf6a9caa78072a71a42672791c5d1068d5c16d9. We use these established author-level dependencies as mathematical lemmas and supply the new steps below.

## 2. Additive-degree active/multipole null-line inverse

Fix N>1, A>=2, and sufficiently small fixed rho>0. For

    f(t)=sum_(i=1)^m a_i(1-lambda_i t)^(-N)
           + P(t)(1-lambda_0 t)^(-N-J) + Q(t),

where J>=0, deg P<=2J, deg Q<=J, all |lambda_i|,|lambda_0|<=rho, with analytic Taylor branches, we prove

    sup_(|t|<=1)|f(t)| <= exp(C_(N,A)(m+J+1))
                             sup_(|t|<=1/A)|f(t)|.        (3)

No separation, coefficient bound or restriction on coincidences is needed. The feature is the ADDITIVE degree m+J, not the product mJ.

Put b_k=(N)_k/k! and h_k=[t^k]f/b_k. Let K=2J+1 and H_j=h_(K+j), j>=0. For k>=K the polynomial Q no longer contributes. If lambda_0=0 the P term also no longer contributes, so the ordinary finite-root recurrence in A71 suffices. Otherwise, for P=sum_(l=0)^(2J) p_l t^l, its normalized coefficient at k>=K is

    lambda_0^k R(k),
    R(k)=(1/(N)_J) sum_l p_l lambda_0^(-l)
             (k)_falling_l Gamma(k+N+J-l)/Gamma(k+N).

For l<=J the Gamma ratio is a polynomial of degree J-l, whereas for l>J it is the reciprocal of prod_(r=1)^(l-J)(k+N-r). Consequently R is rational, has polynomial part of degree at most J, and has only possible SIMPLE poles at k=-N+r, 1<=r<=J. All denominators are nonzero at k>=K. Partial fractions and

    1/(j+K+N-r)=int_0^1 t^(j+K+N-r-1) dt

show that H_j is the sum of an m-root exponential sequence, an exponential-polynomial sequence at lambda_0 of polynomial degree <=J, and

    lambda_0^j int_0^1 t^j t^(K+N-J-1) C_0(t) dt,           (4)

with C_0 a complex polynomial of degree <=J-1. Constants absorb lambda_0^K and shift K. For J=0 the continuous term is absent; the finite-root recurrence with multiplicity at most m+1 gives (3) directly.

Rescale U_j=rho^(-j)H_j, mu_i=lambda_i/rho, mu_0=lambda_0/rho, so all roots have modulus <=1. Write E for the forward sequence shift, and set

    A_0(z)=prod_i(z-mu_i)(z-mu_0)^(J+1), M=m+J+1.

A_0(E) annihilates both discrete strings, including repeated roots. With theta=arg mu_0 define the monic reflected polynomial

    A_0^#(z)=exp(2iM theta) overline[A_0(exp(2i theta) bar z)],
    B(z)=A_0(z) A_0^#(z).

Its degree L=2M, all roots lie in the closed unit disk, and on z=mu_0 t, 0<=t<=1, B(z)=exp(2iM theta)|A_0(z)|^2. Hence G_j=(B(E)U)_j is

    exp(2iM theta) mu_0^j int_0^1 t^j C_0(t) w(t) dt,
    w(t)=t^(K+N-J-1)|A_0(mu_0 t)|^2.

The weight is real nonnegative, finite and positive almost everywhere on (0,1). Reflection avoids dividing by arbitrarily small differences of roots.

Uniform moment extrapolation: let p_k be the monic orthogonal polynomials for this weight on [0,1]. Their k simple roots lie in (0,1) by the sign-change argument: otherwise multiply p_k by the product of its fewer than k sign-changing roots, contradicting orthogonality by a nonzero constant-sign integrand. Thus the sum of absolute monomial coefficients of p_k is <=2^k. For j>=k, divide t^j by p_k. Its quotient is the sum of t^(j-k-l) times the complete homogeneous symmetric polynomials of degree l in the roots, 0<=l<=j-k. Its absolute value on [0,1] is <=sum_l binom(k+l-1,l)=binom(j,k), with k=0 interpreted directly. The remainder is orthogonal to p_k. Therefore

    |<t^j,p_k>_w / ||p_k||_w^2| <= binom(j,k).

For j<k the coefficient is zero. The orthogonal projection R_j of t^j onto degree <=J-1 thus has absolute monomial coefficient sum <=sum_(k<=j) 2^k binom(j,k)=3^j. Orthogonality to C_0 (by real/imaginary parts) gives, for j>=J,

    G_j=sum_(l<J) [t^l]R_j mu_0^(j-l) G_l,
    |G_j| <= 3^j max_(l<J)|G_l|.                           (5)

This is independent of every weight degeneracy and of J.

The coefficients of monic B have absolute sum <=2^L. Thus max_(l<J)|G_l|<=2^L U_* for U_*=max_(k<L+J)|U_k|. In the formal generating variable T,

    prod_(roots nu of B)(1-nu T) sum_(j>=0) U_j T^j
        = P_<(T)+T^L sum_(j>=0) G_j T^j,

where deg P_<<L and its coefficients are <=2^L U_*. Reciprocal product coefficients are bounded by binom(L+k-1,k)<=2^(L+k). Convolution with (5) gives |U_j|<=C^(L+j+1) U_* for an absolute fixed C (32 suffices). This inhomogeneous recurrence has no root-conditioning factor.

If Z=sup_(|t|<=1/A)|f|, Cauchy and b_k>=1 give U_*<=A^K (A/rho)^(L+J) Z. Since b_k<=C_N 2^k, choosing fixed rho with 2 C rho<1 makes the tail sum of b_(K+j) rho^j U_j on the unit disk <=exp(C_(N,A)(m+J+1))Z. The first K Taylor coefficients obey the same bound. This proves (3).

Multivariate consequence. In a complex ball about real x_0 at physical scale R, suppose each active quadratic q_i(z)=w_i^2+(z-b_i) dot (z-b_i) is nonzero and has the usual A71 local size bounds with L_i>=cR, and q_0(z)=(z-c) dot (z-c) has the same bounds, |x_0-c|~R. On small fixed null-coordinate polydisks all quadratics are affine on each null-coordinate line with normalized slope <=rho. A model

    G(z)=sum_(i active) a_i q_i(z)^(-N)
          + q_0(z)^(-N-J) P_*(z)+Q_*(z),
    deg P_*<=2J, deg Q_*<=J,

therefore obeys the complex doubling of A71 Sections 3--5 with n replaced by m+J+1. Iterate (3) in the complex null basis, then truncate the ambient Taylor polynomial at degree C(m+J+1); the exponential polynomial real-observation inequality absorbs the geometric remainder and yields real interior polynomial Bernstein on nested cubes. Consequently, for ell comparable to a sufficiently small fixed multiple of R and every fixed derivative order a,

    ||partial^alpha G||_(Lp(2Q))
        <= C_a ((m+J+1)/ell)^|alpha| ||G||_(Lp(3Q)),
    |alpha|<=a.                                           (6)

The normalized side lengths may vary in fixed positive bounds. This includes arbitrary cancellation between ALL three types of terms, without coefficient norms.

## 3. Exact radial split from null moments

Fix an anchor c, A_i=(w_i^2+|b_i-c|^2)^(1/2). Assume there is a fixed real angular cap U of positive radius such that, for every theta in U and r>0,

    rho_i(c+r theta)=(w_i^2+|c+r theta-b_i|^2)^(1/2)
                        >= c_* (r+A_i)                    (7)

with c_*>0 independent of n, widths and coefficients. Under (1) such a cap exists for EACH anchor c=c_j with constants depending only on d,D,g: avoid the finitely many directions c_l-c_j for distinct anchors by a cap of radius depending only on d,g. Then |r theta-(c_l-c_j)|>=c_g(r+|c_l-c_j|) throughout it. Since |b_i-c_l|<=D w_i, triangle inequalities give rho_i(y)>=C_D^(-1)(|y-c_l|+w_i), which proves (7). For atoms assigned to c itself the same inequality holds with |y-c|=r. Merge coincident anchors.

For every R>0 select r in [R,2R] such that no A_i=r and

    sum_i log((r+A_i)/|r-A_i|) <= C n.                    (8)

Indeed the average of each nonnegative logarithm on [R,2R], divided by R, is bounded uniformly in A_i/R: away from [1/2,4] it is bounded, and on that compact interval the only singularity is the integrable -log|r/R-A_i/R|. Choose a point at no more than twice the average. This choice depends only on radial moduli.

Split I_-={i:A_i<r}, I_+={i:A_i>r}. We claim that their respective exterior and interior homogeneous multipole coefficients obey, on a fixed complex neighborhood of the real unit sphere,

    |B_j(omega)| <= exp(C n) r^(2N+j-beta) C_1^j ||F||_p,
    |A_j(omega)| <= exp(C n) r^(-j-beta) C_1^j ||F||_p.   (9)

The expansions are F_-(c+t omega)=t^(-2N) sum_(j>=0) B_j(omega)t^(-j) for |t| large, and F_+(c+t omega)=sum_(j>=0) A_j(omega)t^j for |t| small, on the branches from real directions. Constants depend only on fixed parameters and c_*; no gap around r is needed.

For theta in U choose real unit e perpendicular to theta and v=theta+i e, so v dot v=0. At x=c+r theta take z=x+r t v. Each q_i(z)=q_i(x)(1+ell_i t), where

    ell_i=2r v dot (x-b_i)/q_i(x),
    Re ell_i-1=(r^2-A_i^2)/q_i(x).                        (10)

The second equality follows by expanding the real part and q_i(x). It is exact for every direction, width and center. Thus I_- is exactly the nodes to the RIGHT of Re ell=1, and I_+ the nodes to its left. By q_i(x)<=(r+A_i)^2, the absolute real distance to the line is at least eta_i=|r-A_i|/(r+A_i)>0. By (7), |ell_i|<=C_* uniformly. This vertical-line separation is unrelated to angular locations of radial branch points.

Put D_0(z)=prod_i(z-ell_i). Take a fixed rectangle Gamma with left side Re z=1, right and upper/lower sides outside |z|<=C_*+1. It encloses precisely the right-hand nodes, however close nodes on either side are to one another. On Gamma,

    |D_0(z)| >= prod_i eta_i >= exp(-Cn),

by (8). The polynomial

    S(z)=(1/(2 pi i)) int_Gamma
           [D_0(u)-D_0(z)]/[D_0(u)(u-z)] du

has degree <=n-1 and S(ell_i)=1 for i in I_- and 0 otherwise, by the residue formula; repeated nodes cause no problem. The absolute coefficient sum of the numerator difference quotient is <=C_*^n, up to a polynomial n factor absorbed in an exponential, because all |ell_i| and |u| are bounded and the quotient of each difference of monomials is a finite geometric sum. Thus the absolute coefficient sum of S is <=exp(Cn). The complement is 1-S.

By A71 real observation at x, using (7), the supremum of full F on a fixed complex ball of radius c_2 r is <=exp(Cn) r^(-beta)||F||_p. In particular g(t)=F(x+r t v) has this bound on fixed |t|<=delta_0. Its kth Taylor coefficient is (-1)^k b_k m_k, where b_k=(N)_k/k! and m_k=sum_i a_i q_i(x)^(-N) ell_i^k. For S(z)=sum_l s_l z^l, the near group's kth normalized moment is exactly sum_l s_l m_(k+l). Cauchy gives |m_k|<=exp(Cn) r^(-beta)||F||_p delta_0^(-k)/b_k; b_k>=1. Since deg S<n and its coefficient sum <=exp(Cn), the selected moments are bounded by exp(Cn) r^(-beta)||F||_p delta_0^(-k). Using b_k<=C_N 2^k and shrinking |t|<=delta_0/4 yields

    |F_-(x+r t v)| + |F_+(x+r t v)|
                       <= exp(Cn) r^(-beta)||F||_p         (11)

uniformly for theta in U. This uses all higher null derivatives with the SAME selector at x, so no shrinking 1/n patch from the smallest radial gap occurs.

To turn (11) into an ambient complex observation without assuming a real radial interval, parametrize a smaller real cap by theta(y), y in a fixed small real cube in R^(d-1), with holomorphic extension and tangent frame e(y). For example rotate its center to e_1, take theta(y)=(sqrt(1-y dot y),y), and normalize e_2-(e_2 dot theta)theta by its bilinear norm. In a sufficiently small complex polydisk these square roots exist, and v(y)=theta(y)+i e(y) remains null. The map

    Psi(y,t)=theta(y)+t v(y)

is holomorphic with invertible complex differential at the origin: angular columns span the tangent plane, and v has radial component 1. After shrinking fixed radii it is biholomorphic onto a neighborhood of theta(0), with image and inverse controlled on fixed polydisks. A71 complex doubling for each selected sum at x=c+r theta(0) holds at scale r by (7). Pull it back under c+r Psi: nested fixed coordinate polydisks contain and are contained in fixed ambient balls, so doubling loss is exp(Cn). Apply the real-polynomial observation argument of A71 Section 4 in these analytic coordinates: Taylor truncate at degree Cn, use the polynomial real-to-complex bound and absorb the geometric remainder, choosing the observation cube inside the real y,t range of (11). This bounds both selected sums by exp(Cn) r^(-beta)||F||_p on an ambient complex ball of radius c_3 r at x. This argument matters because observation just on the sphere could miss radial cancellations.

Propagate the near group along the ray theta(0) from r to 16r, and the far group from r to r/16, using local complex doubling of A71 and (7). There are a fixed number of overlapping polydisks of radius comparable to the current radius, with constants depending on c_*. The loss is still exp(Cn). At 16r for the near group or r/16 for the far group, ALL its parameter moduli are separated from the observation radius by factor 16. The exact A71 Section 6 root-factor bounds apply uniformly on the complex radial circles and fixed normalized angular polydisks. Start from the observed ray, propagate first on the connected real unit sphere (d>=2) and then on each radial complex circle using bounded chains of overlapping polydisks. For the near group, continuation has exterior branch t^(-2N), and multiplying by t^(2N) gives its convergent negative Laurent series; the far group has its ordinary positive Taylor series. Cauchy on the respective radii 16r and r/16 yields (9), with fixed powers of 16 absorbed in C_1^j and the leading constant. This establishes cancellation-safe coefficient extraction across an arbitrary radial cut without fractional branch cancellation. Empty subsets are harmless.

## 4. Local approximation by an active set and two short strings

Use nearest-width Whitney cubes Q of A71, ell_Q~rho(x_Q) up to fixed small proportionality constants and bounded overlap of 3Q. For a cube assigned to anchor c with |x_Q-c|~R and rho(x_Q)~R (fixed constants), normalize z=(x-c)/R. Choose integer h>=h_0, with h_0 a large fixed constant. Apply Section 3 at R_-=R 2^(-h) and R_+=R 2^h, obtaining cut radii r_- in [R_-,2R_-] and r_+ in [R_+,2R_+]. Keep every atom with r_-<A_i<r_+ exactly, and call their count m. For the inner and outer subsets use (9) at the respective cuts, truncating both homogeneous strings after degree J.

The normalized complex cube stays close to a real vector of length comparable to 1, so z dot z is nonzero there. Write z=t omega with the analytic square root t of z dot z and omega in the fixed complex angular neighborhoods in (9), shrinking Whitney constants as needed. Summing the two geometric tails using (9) gives

    R^beta sup |F-G| <= C exp(Cn) [
         (C_2 2^(-h))^(J+1-(beta-2N))
        +(C_2 2^(-h))^(J+1+beta)] ||F||_p.               (12)

Take J=J_0+ceil(C_3 n/h), fixed J_0>max(0,beta-2N)+2 and C_3 large enough; h_0 ensures C_2 2^(-h)<=2^(-h/2). Then (12) is <=C exp(-n) 2^(-epsilon h)||F||_p for some fixed epsilon>0. Every fixed number of normalized derivatives obeys this bound on a smaller neighborhood by Cauchy.

The model G has precisely the form in Section 2. The interior Taylor truncation is a polynomial of degree <=J. In an exterior binomial term of order j, using l factors in the binomial expansion gives z-degree 2l-j; clearing the common weight (z dot z)^(-N-J) raises this to 2J-j<=2J. Hence the exterior numerator has total degree <=2J. All active quadratic local size bounds hold because rho_i(x_Q)>=rho(x_Q)~R, and the anchor quadratic is bounded away from zero at scale R. By (6), the error and partition product rule, with u_Q=||F||_(Lp(3Q)),

    ||partial^alpha(chi_Q F)||_p
          <= C_a (D_Q/ell_Q)^|alpha| v_Q,
    D_Q <= C(1+m+n/h),
    v_Q=u_Q+C exp(-n) 2^(-epsilon h)||F||_p, |alpha|<=a.   (13)

We may instead always use A71's original degree n and v_Q=u_Q. Thus degree can be selected by an infimum over h, while errors are summably small on any central family of O(n^2) cubes. No coefficient conditioning or individual group Lp assumption has been introduced.

## 5. Strong degree budget on the logarithmic radius line

Let mu be a positive finite atomic measure on R of mass n>=1, and define, for every integer k,

    r(k)=inf{r>=r_* : r mu([k-r,k+r])>=n},

where r_*>=1 is fixed. These radii are finite, and the infimum satisfies the inequality by right continuity of the closed-interval mass. Then

    sum_(k in Z) (n/r(k))^2 <= C n^2.                    (14)

Proof: choose dyadic length ell with 4 r(k)<=ell<8 r(k). The closed interval [k-r(k),k+r(k)] meets at most two half-open standard dyadic intervals of length ell. One, I, has mu(I)>=n/(2r(k)), hence |I| mu(I)>=n. Its triple expansion contains k. Call every standard dyadic interval of length >=1 with |I| mu(I)>=n good. The assignment just made gives

    sum_k (n/r(k))^2 <= C n^2 sum_(I good) #(3I intersect Z)/|I|^2
                      <= C n^2 sum_(I good) 1/|I|.

Every good I has a minimal good descendant (stop at length 1); distinct minimal good intervals are disjoint by dyadic nesting. Assign each good I to any such descendant L. Intervals assigned to a fixed L are among its dyadic ancestors, so their reciprocal lengths sum to at most 2/|L|. Since L is good, 1/|L|<=mu(L)/n. Summing over the disjoint minimal intervals proves sum_(I good)1/|I|<=2, also for infinitely many good ancestors by monotone summation. Equation (14) follows.

For a fixed anchor let mu=sum_i delta_(log_2 A_i). At shell k with R=2^k, active count in (13) is at most mu([k-h-C_4,k+h+C_4]) for fixed C_4. Let r_*=4h_0+4C_4+16. When r(k) is larger than a fixed multiple of r_*, choose h=floor(r(k)/2), or a comparable smaller fixed fraction, so h>=h_0 and r_*<=h+C_4<r(k). By the defining infimum,

    mu([k-h-C_4,k+h+C_4]) < n/(h+C_4) <= C n/r(k).

When r(k) is bounded by that fixed multiple of r_*, use degree n. In either case

    D_k <= C min(n, 1+n/r(k)).

For any family of O(n^2) central shells, (14), r(k)>=1 and d>=2 give

    sum_(k central) D_k^d
      <= C (#central + n^(d-2) sum_k (n/r(k))^2)
      <= C n^d.                                          (15)

Strong dyadic packing rather than a weak n^2/u^2 level-count integration removes the planar logarithm.

## 6. Geometry, noncentral shells and synthesis

Discard unused anchors. For each assigned group let v_j=min_(i:j(i)=j) w_i and R_j(x)=(v_j^2+|x-c_j|^2)^(1/2). Triangle inequalities from (1), and the min-width atom in each group for the reverse inequality, give

    rho(x)=min_i rho_i(x) ~_D min_j R_j(x).

Assign each Whitney cube Q to a minimizing macro anchor j at x_Q and the unique k with 2^k<=R_j(x_Q)<2^(k+1). For each j,k there are O_(d,D)(1) assigned cubes: their centers lie within 2^(k+1) of c_j and their disjoint interiors have side lengths comparable to 2^k. If |x_Q-c_j|<2^(k-1) then v_j~2^k; such core cubes belong to only O(1) indices k per anchor and use degree n. Every remaining cube has |x_Q-c_j|~rho(x_Q)~2^k, exactly the geometry in Section 4.

For each anchor use its measure mu above. Let h_k=dist(k,{log_2 A_i}). Mark core cubes and all shells with h_k<=H=C_5 n+fixed as central. Per anchor there are O(n^2) such shells. Use (13),(15) on central noncore shells, and degree n on the O(g) core cubes. As g is fixed,

    sum_(Q central) D_Q^d <= C_g n^d,
    sum_(Q central) v_Q^p <= C_g ||F||_p^p.               (16)

The second bound uses bounded overlap of 3Q and at most O_g(n^2) exponentially small errors. The choice of h in (13) may be arbitrarily large, which only improves that error.

The noncentral estimate needs only A71's genuine-gap continuation, not a new selector. When h_k>H, all parameter moduli are at most 2^(k-h_k) or at least 2^(k+h_k), with a fixed near/far split throughout the gap. If one side is empty its string is absent. Choose two interior observation radii a fixed number of dyadic layers from these bounds (e.g. 2^(k-h_k+5), 2^(k+h_k-5)); they are genuine gaps with separation factor 16 for large H. Exact Laurent exponents are {-2N-j:j>=0} and {j:j>=0}. Their beta-normalized values have absolute value at least delta=min(beta,dist(beta,2N+Z_(>=0)))>0. A71 Section 6 bounds coefficients of negative normalized exponent using the inner circle, and positive exponent using the outer one, with loss exp(Cn); these circles satisfy the required root-factor gap bound regardless of center geometry. Summing geometric strings shows on the shell containing 3Q

    u_Q <= C exp(Cn) 2^(-delta h_k) ||F||_p.

The same gap coefficient estimates truncate both strings with a FIXED J large enough, since h_k>C_5 n; the normalized holomorphic error and its fixed-order derivatives are <=C exp(Cn)2^(-epsilon h_k)||F||_p. The m=0 case of Section 2 or A71's mixed-weight gap lemma then gives (13) with constant degree and v_Q<=C exp(Cn)2^(-delta' h_k)||F||_p for fixed delta'>0. This works also in infinite inner or outer gaps (take the indicated finite radii). At most 2n+2 integers k have h_k in any unit interval; choose C_5 large depending on delta',N,p,d. The tau-power sum over all noncentral Q is therefore <=C_g||F||_p^tau, uniformly even for arbitrarily large width ratios.

Apply variable-degree compact-piece Besov synthesis of A71 Section 6. For tau>=1 group chi_Q F by dyadic effective scale ell_Q/D_Q, use bounded support overlap and Holder, then convolution/Taylor cancellation to get the summable scale kernel (t/lambda)^(-s) min(1,(t/lambda)^a), a>s integer. For tau<1 use tau-power subadditivity over the pieces, Lp estimates on bounded normalized supports and Schwartz tails; coarse-scale decay is t^(-d+d/p). This gives

    ||F||_(dot B^s_(tau,tau)) <= C ||(D_Q^s v_Q)_Q||_(ell^tau).

On the central family, Holder with 1/tau=1/p+s/d and (16) gives <=C n^s||F||_p. Noncentral pieces contribute O(||F||_p). Finite-subfamily approximation uses partition Lp convergence and Fatou on each Schwartz convolution, exactly as in the pinned synthesis. This proves (2).

## 7. Scope

This closes the sharp exponent for unrestricted width scales at finitely many width-relative anchors, including one-anchor cones of full physical and hyperbolic span, for every real N>1 and all p,s off resonance. Unlike previous compact-relative parameter groups, no upper/lower width ratio within a group is required. Unlike separated radial/spatial clouds, no intergroup or interlevel gap is required. The result uses global signed F throughout, not an unstable same-coefficient integer-power transfer.

The selector in Section 3 and additive mixed inverse in Section 2 can be used independently of this geometry. For general configurations, a cap avoiding all n centers can shrink polynomially in n; the observation costs and number of repeated spatial shells at distinct anchors must still be controlled. No uniformity as g grows, arbitrary full-span endpoint, log-free common-width p<2 endpoint, or new resonant counterexample is claimed. Extending degree packing to spatially branching configurations or obtaining a more localized cancellation-safe observation remains necessary. Analytic proof only; no end-to-end Lean claim. Independent reviewers should especially check reflected moment projection (5), null-selector coordinate observation (11), and strong dyadic budget (14).
