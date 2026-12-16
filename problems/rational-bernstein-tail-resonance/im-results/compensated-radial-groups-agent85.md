# Exact compensated radial groups: linear pairwise separation with global-only integrability

Agent 85, 2026-12-12, Director issue #4265. Author-level analytic result. The new mechanism is to subtract each raw group's *actual singular low multipole string*, not to assume its separate Lp membership or a stable raw coefficient vector. The resulting Lp groups have sharp linear localization radii even though they are singular at the common anchor. This improves the global-only concentric-hemisphere result of A23 from a global polynomial gap and extra logarithmic degree budget to a linear pairwise cardinality gap and the exact sum-of-degrees profile. It also gives a cancellation-safe norm decomposition for arbitrary mixed parameter annuli. Independent review and scoped priority remain pending; no new verified-original count.

## 1. Statements

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, alpha=2N, beta=d/p. Assume beta-alpha is NOT a nonnegative integer. Let

    F=sum_(j=1)^g F_j in Lp,
    F_j(x)=sum_(i in group j) a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,
    a_j <= sqrt(w_i^2+|b_i-c|^2) <= b_j,
    0<a_j<=b_j, m_j=#group j>=1, n=sum_j m_j.

The symbol a_i in the atom formula denotes a coefficient, whereas a_j,b_j in the radial interval denote positive radii. All centers, widths, coefficients and collisions within a group are arbitrary. There is NO separate Lp assumption. Translate c=0. Write the exact exterior homogeneous terms of F_j as

    L_(j,l)(r omega)=r^(-alpha-l) B_(j,l)(omega),
    L_(j,l)(x)=(x dot x)^(-N-l) P_(j,l)(x),

where P_(j,l) is homogeneous of degree l and B_(j,l)=P_(j,l)|S. Put K=floor(beta-alpha) when beta>alpha, K=-1 when beta<alpha. Let P_j=sum_(0<=l<=K)L_(j,l) (zero for K=-1), and H_j=F_j-P_j off the anchor. Then:

(A) Each H_j belongs to Lp and F=sum_j H_j almost everywhere, exactly. Let

    delta_in = beta-alpha-K if K>=0, else beta;
    delta_out = alpha+K+1-beta if K>=0, else alpha-beta.

Both are strictly positive. Uniformly for every fixed derivative order nu, there are c0,C0>0 and C_nu such that

    r^(beta+|nu|)|partial^nu H_j(r omega)|
        <= C_nu ||H_j||p (r/(c0 a_j/m_j))^delta_in
                     for 0<r<=c0 a_j/m_j,
    r^(beta+|nu|)|partial^nu H_j(r omega)|
        <= C_nu ||H_j||p ((C0 m_j b_j)/r)^delta_out
                     for r>=C0 m_j b_j.                   (1)

The constants are independent of every collision, center, width and group cardinality.

(B) If

    a_(j+1)/b_j >= A m_j m_(j+1)                          (2)

for a sufficiently large fixed A=A(d,N,p,s), then

    ||F||p asy (sum_j ||H_j||p^p)^(1/p).                 (3)

More generally, any uniform individual bound ||H_j||B <= C D_j^(s/d)||H_j||p, D_j>=1, gives

    ||F||B <= C' [sum_j D_j]^(s/d) ||F||p.                (4)

The B norm is the exact source homogeneous annular Littlewood-Paley quasi-norm. All tau>0 are included.

(C) Without additional within-group geometry, one may take D_j=m_j^(d+1), by A71's general off-resonance inverse. Thus bounded m_j give the sharp-power upper n^(s/d) even when raw groups are not Lp. If each group is on a concentric parameter hemisphere, a_j=b_j=R_j, then one may take D_j=m_j^d. In particular

    ||F||B <= C [sum_j m_j^d]^(s/d)||F||p                  (5)

under (2), allowing arbitrary small widths, full physical span, and global-only cancellation. This removes BOTH the n-dependent global polynomial gap and the extra n log^(d+1)(2+n) term in A23's global-only theorem. The profile is sharp in the uniform worst-case sense for every list of sufficiently large m_j, using A23's separated individually-Lp lower examples at arbitrarily large gaps. One hemisphere also suffices for the sharp worst-case n^s order. If instead each group has compact relative parameters (bounded width ratio and center diameter in units of its minimum width), the same D_j=m_j^d is valid with the constant allowed to depend on that fixed compactness bound. No unrestricted mixed fractional endpoint is claimed.

Pinned dependencies:
* A71, null-coordinate-linear-degree-agent71.md, blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, Sections 2--4,6 (complex gap observations and exact Taylor/Laurent support).
* A71, compressed-variable-gap-degree-agent71.md, blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33 (arbitrary real mixed inverse n^[s(1+1/d)]), and parameter-covering-agent71.md, blob a60c6a6d3381ebb2c29e62882018531dc59625f6 (g compact parameter groups).
* A42, linear-radial-localization-agent42.md, blob 57d127d6faf7225de9e3cadb471ce0e6eaf37a47, Sections 2--4 (two-sided punctured polynomial observation and linear exterior radius).
* A23, logarithmic-gap-radial-groups-agent23.md, blob 247b59bdc252035ff0ee501863aa71c1ddba83e9, Sections 5--6 (abstract disjoint-core and shell synthesis, reproduced below), and globally-cancelled-hemisphere-groups-agent23.md, blob 38c033ea037e69340309795c2e04b40d68dae707 (used ONLY with two hemispheres and a gap tending to infinity).
These are author-level analytic dependencies except for the already recorded independent A71 review. The new proof does not assume the conclusion of A23 at linear separation.

## 2. Exact compensation and fixed-count positive-width surrogate

For each atom the binomial expansion at infinity converges uniformly in real omega and in a small fixed complex angular neighborhood once r>constant times its parameter radius. The lth coefficient, homogenized in omega, is

    P_l(b,A;z)=sum_(k=0)^floor(l/2)
      (-1)^k (N)_(l-k) 2^(l-2k)/((l-2k)! k!)
        A^(2k) (b dot z)^(l-2k) (z dot z)^k.            (6)

Here A^2=w^2+|b|^2 and the Pochhammer factors are positive for N>0. Its degree in z is l; on the real unit sphere it is B_l. Equation (6) follows by choosing l-2k linear and k quadratic terms in the binomial expansion. Hence global Lp forces all the summed coefficients of orders l with alpha+l<=beta to vanish: otherwise the first nonzero homogeneous coefficient gives a real open cone with divergent polar integral. Thus sum_j P_j=0. Since alpha+l<beta for every l<=K, P_j is locally Lp at 0. Since all omitted exterior powers have alpha+l>beta, H_j=F_j-P_j belongs to Lp also at infinity. Smoothness away from 0 and positive original widths complete the proof of (A)'s exact decomposition.

We need a genuine positive-width finite sum which matches any specified tuple of low exterior coefficients and tends to its singular multipole sum in the *difference* Lp norm. This is possible on a SINGLE arbitrarily small hemisphere, even for a tuple originating from arbitrary full-span parameters. Let V be the direct sum of real homogeneous polynomial spaces of degrees 0,...,K in d variables z. It has dimension m0=binom(d+K,K). At unit parameter radius, b ranges over the open unit ball and w=sqrt(1-|b|^2)>0. The tuples (P_0(b,1),...,P_K(b,1)) span all of V. Indeed, if a functional on V vanishes on all tuples, its value is a polynomial in b vanishing on an open ball. Take the highest l for which its restriction to degree l is nonzero. Its homogeneous b-degree l component is a nonzero constant times the functional on (b dot z)^l. Expansion by multinomial coefficients forces that restriction to vanish on every degree-l monomial, a contradiction. This uses the triangular leading term in (6); there is no assumption of genericity of the actual input atoms. The same real basis spans the complexification. Fix once and for all m0 positive-width unit-hemisphere atoms whose tuples form a basis. For K=-1 use no correction.

Given a target tuple (P_0,...,P_K), define L(x)=sum (x dot x)^(-N-l) P_l(x). Scale the fixed basis parameters by h>0. Their lth coefficient scales exactly by h^l, so coefficients c_t(h) solving the fixed basis system with target tuple (h^(-l)P_l) match the target LOW multipoles exactly. For 0<h<=1, sum |c_t(h)| <= C_target h^(-K). The resulting C_h has at most m0 atoms, every parameter radius h, and exact low string L.

For r>=C h, the binomial expansion and fixed angular polynomial bound give

    |partial^nu(C_h-L)(r omega)|
           <= C_target,nu h r^(-alpha-K-1-|nu|).         (7)

Indeed each coefficient of index l>K is bounded by C_target (C h)^l h^(-K), and the differentiated series is geometric after increasing C. For r<=C h, |C_h(x)|<=C_target h^(-alpha-K) because the fixed unit basis widths are bounded below; |L(x)|<=C_target r^(-alpha-K) in this region for small h. Integration yields

    ||C_h-L||p <= C_target h^(beta-alpha-K) -> 0.        (8)

At small r, the pth-power exponent is d-p(alpha+K)=p(beta-alpha-K)>0. At large r use (7) with nu=0 and alpha+K+1>beta, giving p+d-p(alpha+K+1), the same exponent. This is global Lp convergence of the DIFFERENCE, not an assertion that C_h or L individually belongs to Lp. Apply it to each raw F_j with target P_j. Then H_(j,h)=F_j-C_(j,h) is an actual Lp sum of at most m_j+m0 atoms (low terms vanish exactly), converges to H_j in Lp, and converges with every fixed derivative away from 0. The coefficient norm may depend on the target and diverge as h->0; none of our uniform final estimates depends on it.

## 3. Punctured polynomial observation with integrable singular modes

This is the new local inverse needed because H_j is singular at the anchor. Fix positive lambda_l=alpha+l<beta=d/p, l=0,...,K. Let P be any complex polynomial of degree J, L=J+2, and b_l any complex numbers. On -1<t<1, t!=0, put

    U(t)=P(t)-sum_l b_l (sign t)^l |t|^(-lambda_l),
    U0=(integral_(-1)^1 |U(t)|^p |t|^(d-1) dt)^(1/p).

There are fixed c>0 and C such that

    L^(-beta) sup_(|z|<=c/L) |P(z)|
       + sum_l |b_l| L^(lambda_l-beta) <= C U0.         (9)

The disk is complex; no condition number depending on J occurs. For K=-1 it reduces to A42's polynomial observation.

Proof. Write S=L^(-beta) sup_disk |P| and B=sum |b_l| L^(lambda_l-beta). As in A42, choose a fixed smooth Fourier reproducer K_L(v)=sum_k chi(k/L) exp(i k v), chi=1 on [-1,1], supported in [-2,2]. It reproduces cos^2(u)P(sin u), a trig polynomial of degree <=L. If u0=arcsin z, |z|<=c/L, then |u0|<=2c/L, |cos^2 u0|>=1/2, and for each fixed M,

    |K_L(u0-u)| <= C_M L(1+L dist(u,2pi Z))^(-M)

on real u, by M finite differences of the cutoff (the complex displacement is O(1/L)). Omit E={|sin u|<=eps/L}, eps<c fixed sufficiently small. The integral of the P part on E is at most C eps L^beta S, absorbable. On the complement split P=U+singular string. For U use Holder with weight |sin u|^(d-1)|cos u|. The first p-power integral is at most 2 U0^p by the two preimages of sin. The other integral after taking p' power is bounded by

    integral_(E^c) |K_L(u0-u)|^(p') |sin u|^((1-d)/(p-1)) du
          <= C L^(d/(p-1)),

exactly as in A42's puncture proof (rescale v=L|u| near 0; far from 0 the kernel has arbitrarily rapid decay, and the puncture controls the possible singularity at +/-pi). The cos^2 damping eliminates the endpoint Jacobian. Thus U costs C L^beta U0. For a singular term lambda>0, on |u|<=pi/2,

    integral_(E^c) |K_L(u0-u)| |sin u|^(-lambda) du
         <= C L integral_(eps/L)^(pi/2) (1+L v)^(-M) v^(-lambda) dv
         <= C_eps L^lambda.

On the other half of the integration range use O(L^(1-M)) times the integral of the punctured power at +/-pi; choosing M large gives the same bound. The cos factor is at most one. After dividing by L^beta and absorbing eps, we have S<=C(U0+B), with C now fixed.

To control B use the small POSITIVE interval 0<t<eta/L, eta<c fixed later. The functions y^(-lambda_l) are linearly independent in Lp((0,1),y^(d-1)dy): distinct powers, each integrable by lambda_l<beta. Equivalence of norms in this fixed finite-dimensional space gives

    ||sum b_l t^(-lambda_l)||_(Lp((0,eta/L),t^(d-1)dt))
       >= c1 sum_l |b_l| L^(lambda_l-beta) eta^(beta-lambda_l)
       >= c1 eta^(beta-alpha) B.

The last step uses eta<=1 and lambda_l>=alpha. On this interval ||P||<=C eta^beta S, hence

    c1 eta^(beta-alpha) B <= U0+C eta^beta S
              <= (1+C' eta^beta) U0+C' eta^beta B.

Choose eta so C' eta^alpha<=c1/2. Absorb B, then bound S. This proves (9). The proof works for arbitrary complex coefficients and all p>1. No uniformity as the strictly positive integrability gap tends to zero is claimed.

## 4. Linear inner and outer localization of the compensated groups

Fix one group and suppress j. For K>=0 use the surrogate H_h above. The outer bound follows immediately from A42(C) applied to H_h, since all its atom radii are <=b for h small, m+m0<=C m, it is Lp, and its low exterior terms vanish through K. Pass to the limit using (7)--(8). This proves the second inequality in (1). For K=-1 both bounds are already A42(C).

For the first inequality when K>=0, normalize a=1 by translation and the critical Lp dilation. All original A_i>=1. Choose a fixed radial circle r0=1/16, with h<<r0. A71's complex gap observation at this circle applied to H_h gives positive Taylor coefficients of the far group F_j bounded by exp(C(m+m0)) ||H_h||p times r0^(-l), including on a fixed complex angular neighborhood. The near correction has only powers -alpha-l; the far group only nonnegative powers. If alpha is integral these are disjoint Laurent coefficients, and if alpha is not integral, two-loop monodromy separation costs the fixed factor |exp(-2pi i alpha)-1|^(-1), as in A71 Sec.6. Thus these are bounds on the coefficients of F_j itself, not on the raw coefficients of its atoms. Passing h->0, and summing the Taylor series on a smaller fixed t1 disk, gives

    sup_(|t|<=2t1) |F_j(t omega)| <= exp(C m) ||H_j||p

uniformly on the complex angular neighborhood. Taylor truncation of F_j(t1 t omega) at J=ceil(C1 m), C1 large enough, has uniform error <=exp(-m)||H_j||p on |t|<=1. Denote the truncation by P(t,omega); take L=J+2. Its singular coefficients in the representation (9) are b_l=t1^(-alpha-l) B_l(omega), with the correct parity (sign t)^l from the degree-l homogeneous numerator. The U norm in (9) is bounded by the radial weighted norm of H_j(t1 t omega) plus C exp(-m)||H_j||p. Integrating its pth power over omega gives <=C||H_j||p^p by polar coordinates. Apply (9) for each real omega and integrate:

    ||sup_(|t|<=c/L)|P(t,omega)||_(Lp(S)) <= C L^beta ||H_j||p,
    ||B_l||_(Lp(S)) <= C L^(beta-alpha-l) ||H_j||p.     (10)

The Taylor error adds only C exp(-m)||H_j||p to the first estimate. Hence Cauchy's formula at |t|=c/L for the *exact* analytic F_j(t1 t omega) bounds its degree-k homogeneous Taylor coefficient in Lp(S) by C L^beta (C L)^k ||H_j||p for every k>=0. As in A42 Sec.4, homogeneous polynomial Lp sphere-to-complex-ball extrapolation costs C^(k+1), uniformly in k (sphere norm controls ball norm by radial integration; use A71 Sec.4 on a cube in the ball). Sum on a complex ball of radius c'/L with c' fixed sufficiently small. Cauchy on a smaller ball proves

    |partial^nu F_j(x)| <= C_nu L^(beta+|nu|)||H_j||p
                               for |x|<=c''/L.         (11)

For each of the FIXED low multipoles use finite-dimensional angular derivative bounds and homogeneity with (10). This gives

    r^(beta+|nu|)|partial^nu L_(j,l)(r omega)|
             <= C_nu (L r)^(beta-alpha-l) ||H_j||p.

For r<=c''/L these powers, and the beta power from (11), are bounded by a fixed constant times (L r)^(beta-alpha-K). Since L asy m, undo the critical dilation and obtain the first bound of (1). This proves the inner localization without a polynomially unstable estimate of the original group's raw Lp norm. Both linear radii depend only on the group size and its own parameter interval, not global n.

## 5. Stable radial synthesis

Use (1), and choose dyadic core intervals [l_j,u_j] with l_j=c0 a_j/m_j made smaller by a sufficiently large fixed factor, u_j=C0 m_j b_j made larger by a sufficiently large fixed factor. For r<=l_j the normalized derivative bound is C_nu eps (r/l_j)^delta_in ||H_j||p, and for r>=u_j it is C_nu eps (u_j/r)^delta_out ||H_j||p, with eps arbitrarily small by the fixed expansions. The pairwise gap (2), including harmless dyadic rounding, ensures l_(j+1)>=16u_j, so even twofold enlargements are disjoint. These are precisely the hypotheses of A23 Sections 5--6, which require only the derivative envelopes of the *Lp pieces*, not their origin as positive-width atoms. Here is the argument.

Let M_j=||H_j||p. Polar integration gives ||H_j|| off its core <=C eps M_j and ||H_k|| on core j <= C eps 16^(-delta_* |j-k|) M_k for k!=j, delta_*=min(delta_in,delta_out). Apply the triangle inequality on each core, then discrete geometric convolution on ell^p, and absorb the small off-diagonal mass. Disjoint cores give ||F||p >=c ||M||ell^p.

For the other direction and Besov synthesis take smooth radial chi_j equal to one on the core, supported in its twofold enlargement, with derivatives O(r^(-|nu|)); write U_j=chi_j H_j and T_j=(1-chi_j)H_j. The U_j have disjoint support and are smooth compactly supported away from 0. On a dyadic shell r asy 2^k the derivative Lp masses of the shell-localized sum of T_j are bounded by

    C_nu 2^(-k|nu|) V_k,  V_k=sum_j d_(k,j) M_j,

where d_(k,j) consists of the inner and outer decaying geometric strings of size C eps starting at log2 l_j and log2 u_j respectively, with a fixed shell overlap. The endpoint lists are separated by at least 4 scales. The positive matrix d acts on every ell^q, q>0, with norm C_q eps: for q<=1 use q-power subadditivity and column sum of d^q; for q>1 weighted Holder and the bounded row/column sums of d. The q=p case gives the upper norm estimate (3) after adding the disjoint U_j. The degree-one shell synthesis with q=tau gives ||sum T_j||B<=C eps ||M||ell^tau. In detail the shell has support in a ball of radius O(2^k), and normalized order-m derivatives bounded for every fixed m. On finer convolution scales the weighted block bound has factor (t/2^k)^(m-s), m>s, by moment cancellation; on coarser scales for tau>=1 use the Ltau support bound and factor (2^k/t)^s, and for tau<1 use L1 mass plus Schwartz decay and factor (2^k/t)^(d-beta)>0 in the exponent. These geometric factors sum as in A23 Sec.5 and do not use Young on a quasi-Banach Ltau. The same argument applies to each single T_j.

The assumed individual inverse and this tail estimate give ||U_j||B<=C D_j^(s/d) M_j. For tau<=1 use the LP tau-power triangle inequality for sum U_j. For tau>=1 use the standard homogeneous finite-difference characterization on compact smooth functions (proved in A23 Sec.6 with smooth annular multipliers). At fixed (x,h), an order-m difference of the sum has at most m+1 contributing j, because the U_j supports are disjoint and the difference samples m+1 points. Its tau power is therefore at most (m+1)^(tau-1) times the sum of individual tau powers. Integrate with |h|^(-d-s tau). In either case ||sum U_j||B^tau<=C sum_j D_j^(s tau/d) M_j^tau. Add the tails; D_j>=1. Critical Holder and (3) give (4). All shell manipulations are legitimate for the singular H_j because they are smooth away from 0, and finite shell approximations converge in Lp by the q=p estimate. Fatou on the annular convolutions gives the limiting B estimate.

## 6. Individual degree budgets by exact surrogate limits

For each h, H_(j,h) is a source-faithful Lp sum with <=m_j+m0 positive-width atoms. A71's general compressed-gap inverse gives C(m_j+m0)^[s(1+1/d)] as its quotient. By (8) it converges in Lp to H_j. At each fixed LP block convergence is uniform in x by Holder against the Schwartz kernel in Lp', and Fatou in x and in the dyadic index gives lower semicontinuity of the B quasi-norm for every tau>0. This proves the first budget in (C).

If the original group is on one hemisphere R_j, then H_(j,h) is a sum on exactly TWO concentric parameter hemispheres, radii h,R_j, with only global Lp membership. For all sufficiently small h, R_j/h exceeds (2+m_j+m0)^A, the hypothesis of the already proved A23 global-only theorem. Its bound is at most C (m_j+m0)^s, since d>=2 and n log^(d+1)(2+n)<=C_d n^d. The constant is independent of h. The same Lp limit/Fatou gives ||H_j||B<=C m_j^s||H_j||p, which is an individual compensated-group bound at sharp order. This use of A23 is not circular: it concerns a two-hemisphere surrogate with separation tending to infinity for a fixed group, not the desired many-group uniform theorem under (2). Apply (4) to all the compensated groups. If the original group has compact relative parameters, use A71's parameter-covering refinement on H_(j,h): the original group counts as one compact cloud and the m0 correction atoms may be counted as singleton clouds, giving a bounded number m0+1 of clouds, hence the same n^s order. K=-1 needs no surrogate or compensation.

For sharpness of (5), choose A23's individually Lp separated hemisphere lower examples, with m_j sufficiently large, and take gaps as large as needed. They satisfy (2). Their attained profile is [sum m_j^d]^(s/d) by the already proved disjoint dyadic-block lower construction. Thus the profile is sharp as a supremum over this class; no claim is made for every prescribed finite gap or every small cardinality list. Bounded group size gives upper n^(s/d); separated individually Lp groups with any fixed sufficiently large number of atoms give matching worst-case power. These are partial classifications, not resolution of arbitrary overlapping full-span noninteger parameters.

## 7. Evidence and limits

The essential new steps are (6)--(8), an exact low-moment surrogate on one tiny hemisphere, and (9), a uniform punctured polynomial inverse even after subtracting singular but locally integrable homogeneous modes. Together they give a stable compensated decomposition whose radii use each group's own m_j, so global-only cancellation no longer imposes a global n-dependent separation. This construction cannot be used at exact resonance: a critical mode alpha+l=beta is not Lp at the origin, and the underlying known counterexamples still apply.

The accompanying sims/CompensatedRadial85.lean checks exact finite-sum subtraction, the rational lower-triangular solve including all row equations, both strict tail margins, lower-mode integrability exponents, the identical surrogate error exponents at zero and infinity, and the cleared-denominator core scale identity. Lean 4.36.0-rc2 run locally: all ten reported declarations pass with only propext, Classical.choice, Quot.sound. These are scalar algebra checks, not a Lean formalization of the real/complex analytic estimates or of the multivariate polynomial span argument. The analytic proof above is separate. Source: Morten Nielsen, arXiv:2612.06542v1, Problem 5.3.1(b). Independent review is specifically requested of (9), the low-tuple basis and global difference approximation (8), and the two-hemisphere limiting use of A23. No external novelty or original-problem-count claim is made.
