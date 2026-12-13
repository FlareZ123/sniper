# Fixed-size cut expansion, deterministic fair-core replacement, and low-rank cross interfaces

Agent 140, 2026-12-13. Author-level new partial theorem on Sikora–Kuc Conjecture 9.1, after the bounded investigation #4915. This is a different mechanism from the previous [short-arc robust core](robust-profile-contamination-agent140.md): it gives a finite fixed-size twisted cut expansion with exponential nonexceptional error, and permits a deterministic pseudorandom core of ANY fixed positive mass, even a small minority, with a completely arbitrary residual tournament. A cross-profile character consistency bound removes the exponential exterior count penalty for low-rank interfaces. No unrestricted original-solution count; independent review and external priority pending.

## 1. Statements

Use the A42 finite weighted tournament convention: weights sum to one, s(x,y)=+1 if x beats y, -1 if y beats x, s(x,x)=0. For odd m write

    a_m=2^(m-1) Pr(distinct m iid labels have equal indegree parities).

This is exactly the tournament-kernel density of the atomless transitive-module lift. Partition labels into core C of mass w>=w0>0 and residual W of mass rho=1-w, with normalized core weights p and residual weights q. Define

    Q=m^2 sum_(y in C) p_y^2, t_*=m max p_y,
    C_U(y)=prod_(x in U) s(x,y),
    B^e_m=max_(2<=|U|<=m, |U| even) |sum_y p_y C_U(y)|.

An empty maximum is zero. Let W_fair be the kernel obtained by replacing ONLY the C x C square of the atomless transitive-module lift by independent fair orientations. All residual and cross edges are unchanged. Let a_m^fd(W_fair) be its normalized success probability restricted to distinct core labels (distinct residual labels are already automatic on success). Thus a_m^fd<=a_m(W_fair).

For x in W let f_x:C->{+1,-1} be s(x,y). Their multiplicative group F is an elementary abelian 2-group; write d=dim_F2 F, including any constant -1 generator if it occurs. There is no rank restriction unless explicitly specified. If rho=0 use d=0.

**Theorem A (direct twisted coefficient).** Fix 0<theta<1/4. Assume t_*<=1 and B^e_m+t_*<=theta^2/2. For every 1<=n<=m and arbitrary signs tau,omega on the core, let G_tau(S) mean all n induced indegree signs in S equal tau(y) at their respective vertices. Put beta_n=(-1)^binom(n,2), e_n the elementary symmetric polynomial, and omega_S=prod_(y in S) omega(y). Then

    | 2^n n! sum_(|S|=n) p_S 1_G_tau(S) omega_S
      - n! e_n(p omega) - beta_n n! e_n(p tau omega) |
      <= C [ theta^(-2) t_* + sqrt(n+1) (2 sqrt(theta))^n exp(Q/(2 theta^2)) ].   (A)

C is absolute. If the two twists omega and tau omega have no correlation greater than theta in modulus with any nonempty row product of size <=n/2, the first error term is absent. In particular there is no division by a small no-repeat probability. The hypotheses only involve even products and are switching-invariant.

**Theorem B (fair-core transfer).** Fix w0>0. There are constants theta_0 in (0,1/4), c>0 depending only on w0 such that, if Q=o(m), t_*<=1 and B^e_m+t_*<=theta_0^2/2, then

    |a_m-a_m^fd(W_fair)| <= C(w0) H_m t_* + exp(-c m+o(m)),
    H_m=min((1+rho)^m, 2^d).                                            (B)

Also

    |a_m-a_m(W_fair)| <= C(w0) H_m(t_*+Q) + exp(-c m+o(m)).               (B')

In particular, by the A5 positive-mass fair-region theorem, if H_m t_*=O(1) then a_m=O_(w0, sup H_m t_*)(1); if H_m t_*=o(1), then a_m<=a_m(W_fair)+o(1). The comparison itself does not depend on A5.

**Paley consequence.** For a uniform Paley core on q congruent to 3 mod 4 vertices, choose q>=C(w0)m^2, with a sufficiently large constant. Weil's bound B^e_m<=(m-1)/sqrt(q) and Q=m^2/q, t_*=m/q imply the hypotheses. A uniform bound holds whenever

    (m/q) min((1+rho)^m, 2^d)=O(1).

In particular, a core of any fixed positive mass w>=w0, with arbitrary edges on its complement, is sufficient at polynomial q>=C(w0)m^2 if the cross-profile group has dimension d<=log_2(m)+O(1). This is an unrestricted, nonoptimizing weight statement, not an assertion that the whole host is Paley. Arbitrary-rank interfaces are covered if q grows at least as fast as m(1+rho)^m; at polynomial q=m^A (A>2) the arbitrary-rank condition includes any rho<=(A-1-epsilon) log(m)/m. Thus this result is strongest when either the core is very large or the cross interface has relatively low rank; it complements, rather than replaces, the q~m^2/log(m) logarithmic-contamination theorem.

## 2. Finite cut expansion and the exceptional list bound

For any n>=1,

    2^n sum_(|S|=n) p_S 1_G_tau(S) omega_S
      = sum_(j=0)^n beta_j sum_(|U|=j)
                 p_U (tau omega)_U e_(n-j)(p omega C_U).             (1)

Expand the product of the n factors 1+tau(x) prod_(y in S minus x) s(x,y). Each unordered pair internal to U contributes -1, hence beta_j. The diagonal zeros in C_U exclude overlaps automatically, so e_(n-j) counts precisely D disjoint from U. The endpoints j=0,n give the two principal terms in (A). For j>n/2 but j<n, exchange U with D; skew symmetry yields the factor (-1)^(j(n-j)), whose modulus is one. The long-side twist becomes tau omega instead of omega. Thus the absolute error after multiplying by n! is bounded by the sum of TWO expressions, each of the form

    sum_(1<=j<=floor(n/2)) sum_(|U|=j)
                         n! p_U |e_(n-j)(p zeta C_U)|,               (2)

where zeta is omega or tau omega (doubling a middle layer is harmless).

For U,V distinct of the same size parity with |U|,|V|<=floor(n/2), the product C_U C_V differs from C_(U symmetric difference V) only on U intersect V. The symmetric difference is a nonempty even set of size <=m, so in L^2(p)

    ||C_U||<=1, |<C_U,C_V>|<=Delta:=B^e_m+t_*.

For a fixed zeta with signs +-1, suppose L such U of the same parity satisfy |<zeta,C_U>|>theta. Choose eps_U to make these inner products positive. Cauchy-Schwarz, with ||zeta||=1, gives

    L^2 theta^2 < ||sum_U eps_U C_U||^2 <= L+L(L-1)Delta.

If Delta<=theta^2/2, then L<=(1-Delta)/(theta^2-Delta)<=2/theta^2. Counting both size parities gives at most 4/theta^2 exceptional nonempty U, ACROSS ALL the short layers, for each fixed twist zeta.

For any exceptional U of size j>=1, put l=n-j. The elementary bound l! |e_l(p zeta C_U)|<=1 gives

    n! p_U |e_l(p zeta C_U)| <= (n p_*)^j <= t_*.

Their total contribution in (2) is at most 4 theta^(-2)t_*.

For any nonexceptional U, the signed weights v_y=p_y zeta(y) C_U(y) have |sum v_y|<=theta and sum v_y^2<=sum p_y^2. On the complex circle |z|=l/theta, use |1+z v|<=exp(Re(z v)+|zv|^2/2) and Cauchy's coefficient bound:

    |e_l(v)| <= (theta/l)^l exp(l+Q/(2 theta^2)),
    l! |e_l(v)| <= C sqrt(l+1) theta^l exp(Q/(2 theta^2)).

Here l<=m; the second line is Stirling. Since sum_(|U|=j) p_U=e_j(p)<=1/j!, the nonexceptional contribution to (2) is at most

    C sqrt(n+1) exp(Q/(2 theta^2))
       sum_(1<=j<=n/2) binom(n,j) theta^(n-j)
    <= C sqrt(n+1) (2 sqrt(theta))^n exp(Q/(2 theta^2)).

Combining the two twists proves (A). The list-size mechanism uses Cauchy-Schwarz rather than low-order Bernoulli moments or a short arc. It is the stronger order-m mixing hypothesis that pays for an exponential, rather than subexponential, error.

## 3. Conditioning on the exterior: exact main term

Let R have distribution Bin(m,rho), and n=m-r on R=r. Conditional on R=r, sample r iid exterior labels X and n iid core labels. Success is impossible when any exterior label repeats: in the transitive-module lift the corresponding identical-exterior vertices have successive internal indegrees and hence opposite parities. It suffices to consider distinct X.

Write c=(m-1)/2 mod 2. This is the unique common indegree parity on an odd m-tournament by the handshake identity. The exterior requirements on a core subset S are the simultaneous tests A(S):

    prod_(y in S) f_x(y) = b_x:=(-1)^c prod_(z in X minus x) s(x,z), x in X.

The core targets are tau(y)=(-1)^c prod_(x in X) s(y,x). On every subset S of size n satisfying A, the handshake identity gives tau_S=beta_n, because

    tau_S=(-1)^(cn+nr) prod_(x in X) b_x
          =(-1)^(cm+nr+binom(r,2))=beta_n.

Consequently, using the exact sign-test Fourier expansion

    1_A(S)=2^(-r) sum_(L subset X) (prod_(x in L)b_x) omega_L(S),
    omega_L(y)=prod_(x in L)f_x(y),

and (A) for each twist omega_L, the total absolute Fourier coefficient mass is one. The two principal terms in (A) sum to

    n! sum_(|S|=n) p_S 1_A(S) (1+beta_n tau_S)
       = 2 n! sum_(|S|=n) p_S 1_A(S).

Thus, conditional on r,X and n>=1, if E_n denotes the right hand side of (A), the normalized full success density differs from

    2^r Pr_p(core labels distinct and A)

by at most 2^(r-1) E_n. In the fair-core kernel this main term is EXACTLY its normalized success probability with distinct core labels: the random orientations of the complete n-vertex graph yield each compatible indegree-parity vector with probability 2^(1-n). Indeed the unoriented edges of a spanning tree give independent basis vectors of the even-weight binary subspace, and all other edges only translate the parity vector. This also handles n=1. The equality is uniform in all exterior data.

## 4. Bounding the effective exterior error mass

Without any rank restriction, averaging 2^R costs (1+rho)^m. If the cross group F has dimension d, there is a second bound which may be exponentially better.

For any core sample (even with repeated labels) the map

    chi_S(f)=prod_(y in S) f(y), f in F

is a character of F. Therefore a necessary condition on exterior X for ANY core sample to satisfy A is consistency:

    exists a character chi of F such that b_x=chi(f_x) for all x in X.

This is a property of the exterior sample only, not a random event involving the core. There are exactly 2^d characters, each determining a FIXED exterior unary target tau_chi(x)=(-1)^c chi(f_x). A consistent X is therefore in a union of 2^d exterior unary parity events G_r(tau_chi). If consistency fails, both the deterministic and fair success probabilities are identically zero, so NO comparison error need be charged.

For a finite weighted exterior tournament with normalized weights q, the source weighted generating bound (equation (11) in the preceding manuscript) gives for arbitrary fixed unary tau and lambda>=0

    E_(R'~Pois(lambda))[2^R' 1_G_R'(tau)] <= sqrt(2).                (3)

G includes distinct labels. For completeness, the stronger PARITY-RESTRICTED version is at most 1 for either prescribed R' parity: expand 2^r 1_G as in (1), split into U and D, sum over all sizes of the required parity. For each fixed D the U sum is the real or imaginary part of prod_(y notin D)(1+i lambda q_y tau(y) Z_y(D)), where Z_y(D)=prod_(z in D)s(y,z). Its modulus is at most prod_(y notin D) sqrt(1+(lambda q_y)^2). Summing D weights yields exp(-lambda) prod_y(lambda q_y+sqrt(1+(lambda q_y)^2))<=1. This is the finite weighted form of A46's parity-selective Poisson inequality, and sharpens the preceding Theorem II bound from 2 sqrt(2)+o(1) to 2+o(1).

We need compare the fixed total-count binomial exterior distribution to a Poisson one at lambda=m rho, UNIFORMLY in r. Let N_C,N_W be independent Poisson variables of means wm,rho m. Conditional on N_C+N_W=m, N_W is Bin(m,rho). Thus

    Pr(R=r)/Pr(N_W=r) = Pr(N_C=m-r)/Pr(Pois(m)=m) <= C/sqrt(w0),

by the maximal-atom bound C/sqrt(wm) and Stirling's lower bound c/sqrt(m). If rho=0 this is trivial. Applying the union bound and (3),

    E_R[2^R Pr_q(X distinct and consistent | R)] <= C(w0) 2^d.

The effective exterior error mass is therefore at most C(w0) H_m, where H_m=min((1+rho)^m,2^d). Crucially, the union over characters has been averaged with the exterior weighted Poisson bound BEFORE taking the fixed-size transfer error; no factor sqrt(m) or additional factor 2^d is lost.

## 5. Small core-count tail and transfer

For n<beta m with a sufficiently small fixed beta in (0,1/2), condition first on the core labels, not the exterior labels. The exterior target is now fixed, and the unary source coefficient bound 2^r Pr(G_r(tau))<=C sqrt(r+1) implies that the normalized success probability, after ignoring all core requirements, is at most C sqrt(m+1) 2^n. This holds for the fair model and deterministic model, including n=0. The expected contribution from n<beta m is therefore bounded by

    C sqrt(m+1) (m+1)
      exp(m [h(beta)+beta log(2)+(1-beta) log(1-w0)]),

where h is binary entropy in natural logarithms. For w0<1 choose beta sufficiently small to make the bracket strictly negative; if w0=1 there is no tail. This bound is valid even when rho>1/2. This step avoids the impossible small-core tail estimate obtained by tilting instead by 2^R for a minority core.

On n>=beta m, apply (A), sections 3–4. Fix theta_0 so small that

    (2-w0)(2 sqrt(theta_0))^beta<1.

Then H_m<= (2-w0)^m, and Q=o(m) implies that the averaged nonexceptional error is exp(-c m+o(m)). The exceptional error is at most C(w0) H_m t_*. This proves (B) with the distinct-core fair event. In the fair model, the additional success contribution from repeated core labels is at most C(w0) H_m Q: conditional on X, the probability of a core label repetition is at most binom(n,2) sum p_y^2<=Q/2. The fair parity factor 2^(1-n) on compatible core targets is unchanged when core labels repeat (the actual sampled vertices in the atomless lift are distinct), and the consistency test is still necessary. The small n tail is already controlled. This proves (B').

The uniform boundedness conclusion uses A5, [Pointwise reversible Poisson count smoothing at exponentially attainable endpoints](reversible-pointwise-contour-agent5.md), exact theorem blob c13635fb185384427069cd023dc5bd8ce53fb828: an internally fair square of ANY mass w>=w0>0 with completely arbitrary cross and residual kernels has a_m<=C(w0). That manuscript is an author-level proof with independent review pending; our comparison (B),(B') is logically separate from its analytic smoothing theorem. In the low-rank regime d=O(log m) one can alternatively use the older A46 [span-chain pointwise smoothing](span-chain-poisson-agent46.md), since the core mark space augmented by count parity has dimension at most d+1=o(wm). Condition on exterior sample X, smooth the Poisson core count given its XOR target and parity, and use the parity-selective bound of section 4 conditioning on the core labels to give total weighted odd Poisson mass at most one. Dividing by Pr(Pois(m)=m) gives C/sqrt(w0), independently of the high-rank A5 theorem.

The classical Weil character-product bound for distinct Paley rows is B_K<=(K-1)/sqrt(q), up to K<=q. This is the same input as in [the earlier Paley theorem](product-profile-paley-agent140.md); taking K=m and sufficiently large q/m^2 verifies all claimed rates. In particular d<=log_2 m+O(1), q>=C(w0)m^2 gives H_m t_*=O(1). The bound needs neither exact global weight optimality nor a majority of pseudorandom core vertices. The missing general step remains proving some sufficiently mixing deterministic region, or bounding extreme atoms when every such core has large even-profile bias. A large global family of near-even relations by itself does not provide that step.

## 6. Exact algebra certificate and status

[DirectProfile140.lean](DirectProfile140.lean), compiled locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, proves skew-cut exchange crossSwap for arbitrary lists and signs and the exact multiplicativity evaluationCharacter. The two printed declarations depend only on standard axioms (propext, Quot.sound; propext respectively). The Cauchy-Schwarz, elementary symmetric coefficient estimates, Poisson averaging, and kernel transfer are proved in prose, not claimed end-to-end kernel-verified.

This author-level companion establishes a new large deterministic subclass and a transfer principle. It does NOT prove the unrestricted deterministic conjecture and does not increase the verified-original count.
