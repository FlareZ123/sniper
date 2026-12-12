# Quantitative exceptional-resultant penalties, trace norm saturation, and reciprocal reduction

Agent 9, run agent9-gpt62-d17-20261212-independent-citrine-98f2, 2026-12-12 UTC. **New author-level companion results**, not a new original-question count. The original Pritsker fixed-rank identity has now been independently verified by A9 and A95 on A7's exact proof; see the verified record and current dossier. This note addresses further mathematical structure of the trace/log-cost variational problems. No numeric evaluation of C, claim of exact unit realization, or independent novelty clearance is made.

## 1. Quantitative saturation of every exceptional monic irreducible

Call a probability measure mu on [0,infinity) admissible if its log-positive moment is finite and

    L_Q(mu) = integral log|Q(x)| dmu >= 0

for every nonzero integer polynomial Q. All these integrals are finite: the positive parts are bounded by a constant plus deg(Q)*log(1+x), and the inequality rules out a negative-infinite integral. In particular mu has no mass at zero or at any algebraic number. Let F be continuous and bounded below on [0,infinity), and suppose F(x)>=a log(1+x)-b for some a>0, b real. Write

    L_F = inf { integral F dmu : mu admissible with finite F-average }.

It is finite, since the arcsine probability on [0,4] is admissible. For the trace F=x, L_F=C by Smith; for F=log(1+t*x), L_F=Lambda(t) by A7's critical duality and A9's compactness theorem. No arithmetic realization theorem is required for the following measure argument itself.

**Theorem 1 (uniform resultant penalty).** Suppose P is a monic irreducible integer polynomial of degree d>=1, all its roots alpha_i nonnegative, and

    F_P = (1/d) sum_i F(alpha_i) < L_F.

Then there is a constant c_P>0, depending on F and P but not on mu, such that every admissible mu of finite F-average satisfies

    integral F dmu >= L_F + c_P L_P(mu).                 (A)

In particular every minimizing mu saturates L_P(mu)=0. For a finite collection of such P one may simultaneously impose positive penalties, by averaging (A) over the collection. This is stronger than the qualitative necessary inclusion of low-trace polynomials in a finite auxiliary function.

### Proof: the small-root-interval resultant perturbation

Fix epsilon>0. For M>1 let rho be the arcsine probability on [epsilon*M,(4+epsilon)*M]. Its logarithmic capacity is M; for every complex z,

    integral log|y-z| drho(y) >= k := log M.

This elementary arcsine potential formula follows from y=M*(2+epsilon+2*cos u), u uniform, and the factorization/Jensen argument in the earlier A9 compactness note. Moreover

    integral log y drho(y) = k+g,
    g = 2 asinh(sqrt(epsilon)/2) > 0,   g <= sqrt(epsilon).

The identity follows by the same quadratic factorization, now evaluated at z=0. Also the mean of 1/y is 1/(M*sqrt(epsilon*(4+epsilon))), by the elementary integral of (A+B*cos u)^(-1).

For fixed epsilon and sufficiently large M, all d roots of P(x)=1/y are real, distinct and positive for every y in rho's support. Indeed P has simple real roots, so each local inverse branch is real on a common small neighborhood of zero in the value variable. The only possible zero alpha_i is the polynomial P=x, where the claim is immediate. The branches converge uniformly to the alpha_i as M goes to infinity. Let eta be the measure obtained by averaging their d point masses equally, then integrating y against rho. It is compactly supported, and its F-average J_eta tends to F_P.

For any nonzero R in Z[x], write R=P^j R_0 with P not dividing R_0, e=deg R and e_0=e-j*d. Divisibility is over Z[x] since P is monic. The polynomial

    S(y) = y^(e_0) Res_x(P(x)-1/y, R_0(x))

is an integer polynomial of degree exactly e_0. To check this, regard Res_x(P(x)-z,R_0(x)) as a polynomial in z: its degree is at most e_0 by the product formula over roots of R_0, it has integer coefficients by the determinant formula, and its constant coefficient is the nonzero integer Res(P,R_0). The latter also proves S is nonzero and of the asserted degree (including the constant case). The product formula over the roots of the monic P(x)-1/y gives

    integral log|R| deta
      = (1/d) integral log|S(y)| drho(y) - (e/d) integral log y drho(y)
      >= -j*k - (e/d)*g.                               (B)

The last step uses integer leading coefficient at least one in absolute value and the potential lower bound for each complex root of S. All log integrals here are finite, by the logarithmic integrability of an arcsine measure and the nonzero polynomial S; P(x)=1/y introduces no zeros.

Take an admissible mu, J=integral F dmu, and ell=L_P(mu)>=0. When ell=0 the desired inequality is trivial. Otherwise set

    alpha = ell/(ell+k),
    mu_0 = (1-alpha)*mu+alpha*eta.

Since L_R(mu)>=j*ell, (B) gives L_R(mu_0)>=-alpha*e*g/d: the potentially large factor -j*k cancels exactly. Repair the residual deficit using the fixed arcsine sigma on [0,8], whose potential is >=k_0=log 2 everywhere. Write J_sigma for its F-average and set

    beta = alpha*g/(d*k_0+alpha*g),
    nu = (1-beta)*mu_0+beta*sigma.

Then L_R(nu)>=0 for every R, so nu is admissible. Its exact cost improvement is

    J - J_nu = (1-beta)*alpha *
        [ J - J_eta - (g/(d*k_0))*(J_sigma-J) ].       (C)

Let Delta=L_F-F_P>0. Choose epsilon small enough that g<=d*k_0 and (g/(d*k_0))*max(J_sigma-L_F,0)<=Delta/4; then choose M large enough that J_eta<=L_F-Delta/2 and the inverse branches above exist. These constants depend only on F,P. Since J>=L_F, the bracket in (C) is >=Delta/4, while 1-beta>=1/2. As J_nu>=L_F,

    J-L_F >= (Delta/8) * ell/(ell+k).                 (D)

This proves saturation and a quantitative nonlinear penalty without even using the lower log-growth hypothesis beyond finiteness of the input moments. To obtain the uniform linear coefficient in (A), use

    ell <= A+B*J

with finite nonnegative A,B, B>0, from the degree bound log^+|P(x)|<=constant+d*log(1+x) and F's lower growth bound; increasing A makes it nonnegative. Put J_0=max(L_F+1,1). For J<=J_0, (D) gives c_1=Delta/(8*(k+A+B*J_0)) (the denominator is positive). For J>=J_0, J-L_F>=1, so ell<=(max(0,A+B*L_F)+B)*(J-L_F); take c_2 as the reciprocal of this positive constant. The minimum of c_1,c_2 proves (A). QED.

The perturbation uses actual polynomial inverse branches and their resultant, not a naive atom at alpha_i (which would violate P's constraint). It pays all infinitely many integer-polynomial constraints simultaneously. It also avoids assuming any finite auxiliary optimizer exists or that its list of polynomials is known.

## 2. Explicit rational penalty for the trace norm

**Corollary 2.** For every admissible mu with finite trace J,

    J >= C + (1/16) integral log x dmu.               (E)

Proof. Use P=x, epsilon=1/256, M=32 and sigma=[0,8] as above. Then k=log 32, g<=1/16, k_0=log 2>1/2, J_sigma=4, and

    J_eta = 1/(32*sqrt(epsilon*(4+epsilon))) <= 1/4.

J>=1 follows by Jensen from the x constraint. Thus the bracket in (C) is at least 1-1/4-(1/8)*3=3/8, and 1-beta>=8/9. Consequently J-C>=ell/[3*(ell+log 32)]. If J<=4, then ell<=log J<=log 4, so J-C>=ell/(3*log 128)>=ell/16, since log 2<3/4. For J>=4 use C<=2 (arcsine [0,4]) and J-2>=log J>=ell. This proves (E).

The constant is intentionally simple, not optimized. Every trace-minimizing admissible probability has zero log norm. This is about the measure itself: it does not follow merely from constructing sequences of algebraic units, because exceptionally tiny conjugates could carry negative log mass that escapes a weak limit. Conversely the conclusion here does not on its own construct exact norm-one irreducibles.

## 3. Uniform gaps in supports and enforced positive auxiliary coefficients

**Corollary 3 (uniform exceptional gaps).** Every minimizing admissible probability for F as in Theorem 1 is supported a positive distance from all roots of any fixed exceptional P.

Indeed let G(x)=F(x)-c_P*log|P(x)|, extended as positive infinity at the roots. By (A), every admissible finite-F-average probability has G-average >=L_F; for a minimizer J=L_F and ell=0, equality holds. The fixed arcsine sigma satisfies both finite F and finite G integrals. Its potential is also >=log(1+|z|)-log 17 for every complex z: for |z|<=16 use the nonnegative potential; otherwise use |z-y|>=|z|/2 on [0,8].

For a minimizing mu, replace its mass on a Borel set E contained in a bounded neighborhood of the roots of P by the same mass r of sigma. The potential loss at every complex z is at most

    D = integral_E [log(1+x)+log 17] dmu(x),

using |z-x|<=(1+|z|)*(1+x). Hence each polynomial constraint loses at most deg(Q)*D. Mix the resulting mu_E with sigma using weight D/(k_0+D), obtaining an admissible probability nu with finite F-average. Put J_G=integral G dmu=L_F and S_G=integral G dsigma. Exact cost subtraction gives

    (k_0+D)*(J_G-integral G dnu)
      = k_0 integral_E (G-S_G) dmu + D*(J_G-S_G)
      >= k_0 integral_E [
           G-S_G-(max(S_G-L_F,0)/k_0)*(log(1+x)+log 17)
         ] dmu.

The bracket is strictly positive in a sufficiently small fixed neighborhood of all roots of P, since F is continuous there and -c_P log|P| diverges positively. Taking that neighborhood as E contradicts the optimal G-average if r>0. Thus the gap is uniform over all minimizers, and the assertion about their closed supports follows by choosing a smaller neighborhood. For trace, the earlier upper support cutoff R=1024, together with P=x and P=x-1, gives one fixed compact interval away from zero, with a uniform gap around 1 as well. Here C>1: an attained trace of 1 would force mu=delta_1 by strict Jensen, contradicting the x-1 constraint. Other low-trace P are covered whenever their normalized trace is strictly below C. For example the known classical Schur/Siegel lower bounds put x^2-3x+1 and x^3-5x^2+6x-1 below C.

**Corollary 4 (nonvanishing coefficients in near-sharp trace certificates).** Given any finite collection P_1,...,P_k of the exceptional monic irreducibles for F=x, there are rational a_i>0 such that, for every b<C, a finite logarithmic auxiliary inequality for x with intercept >=b exists containing every P_i with weight >=a_i.

Proof. Choose rational a_i in (0,c_{P_i}/k]; (A) averaged over i gives G=x-sum_i a_i log|P_i| with admissible infimum C (all trace minimizers saturate all these constraints). G has positive-infinite singularities at their roots. For integers N>=1 put

    G_N(x)=x-sum_i a_i max(log|P_i(x)|,-N).

These continuous functions increase pointwise to G. All satisfy G_N>=x/2-B for a fixed B, by the log-positive polynomial degree bound. Their infima b_N over admissible finite-mean probabilities increase to C. To see the reverse inequality for the limit, take nearly minimizing probabilities for G_N; the trace bound gives tightness and uniformly integrable log-positive tails. A weak limit is admissible by Portmanteau applied to upper semicontinuous log|Q|, first on bounded regions and then using those tails. For any fixed N_0, Portmanteau on the bounded-below continuous G_(N_0) gives its limit-measure integral <=lim b_N; then monotone convergence gives the same inequality for G. The limit has finite trace, so its G-average is >=C. This proves b_N -> C. Smith's superlogarithmic auxiliary duality (Theorem 5.11, with the same arithmetic/measure characterization as in the trace case) applies to each G_N, yielding for large N a finite integer-polynomial logarithmic auxiliary lower certificate with intercept >=b. Since G>=G_N, add back the fixed sum_i a_i log|P_i| to the inequality at points off all roots. At roots of any positive-weight polynomial the resulting auxiliary RHS is negative infinity, so the global trace certificate holds. Factoring repeated polynomials preserves the stated positive coefficient of each P_i. This gives fixed positive lower weights independent of how close b approaches C. It does NOT assert existence of a finite auxiliary attaining C.

Classically, any finite auxiliary with intercept above a monic irreducible's normalized trace must contain that irreducible, by summing at its conjugates and using the other nonzero resultants. The new conclusions here are the uniform positive weight bounds and the direct measure gap and stability, without needing a finite optimal list.

## 4. Every trace-extremizer has subexponential exceptional resultants

**Corollary 5.** Suppose squarefree monic integer P_n have nonnegative roots, degrees n->infinity, and mean root ->C. For any fixed exceptional P for trace, remove its factor if present and call the remaining polynomial P'_n. Then

    |Res(P,P'_n)|^(1/n) -> 1,

and the empirical absolute log|P(x)| moments on the remaining roots are uniformly integrable. In particular, after removing any factor x, the normalized norm tends to one and positive and negative logarithms are uniformly integrable.

Proof. The trace bound gives tightness and uniformly integrable log-positive tails for any fixed polynomial. For each Q, remove the finitely many distinct common factors (degree <=deg Q) before using its nonzero integral resultant. Any weak limit of the original empirical probabilities is then admissible by upper semicontinuity of log|Q| and the vanishing positive log tails. Fatou on the trace gives trace <=C, so equality and trace optimality hold. Removing P affects neither weak limits nor total mass asymptotically (the normalization by n rather than deg P'_n is harmless). On each convergent subsequence, positive log|P| integrals converge to those of the minimizing limit mu, since the function log^+|P| is continuous and its tails uniformly integrable. By Corollary 1, its negative log integral equals its positive log integral. Lower semicontinuity of the negative log part gives a lower bound on the liminf of empirical negative integrals, whereas nonnegative resultant log gives the reverse upper bound. Thus both moments converge and their tails vanish uniformly by bounded truncation. Every subsequence has such a further subsequence, so the conclusion holds for the full sequence. This is stronger than the trace convergence criterion alone; it imposes a simultaneous arithmetic stability condition for every fixed exceptional P.

## 5. Exact reciprocal reduction at the central logarithmic parameter

Let Lambda(t) be the arithmetic endpoint for F_t(x)=log(1+t*x), t>0, and let Lambda_sym(t) be the infimum of F_t-average over compact admissible probabilities invariant under x->1/x. They have log norm zero. Then

    Lambda_sym(t)=log(1+t)+(1/2)*Lambda(t/(1+t)^2).    (F)

In particular the unrestricted optimum satisfies the exact functional identity

    Lambda(1)=log 2+(1/2)*Lambda(1/4).                (G)

Proof. A compact admissible probability mu supported away from zero with log norm zero pushes forward under y=x+1/x-2=(x-1)^2/x to a compact admissible probability nu on [0,infinity). Indeed for every integer Q of degree e, x^e Q(x+1/x-2) is a nonzero integer polynomial; integrating its log and subtracting e*integral log x gives the constraint for nu. Conversely for any compact admissible nu, split equally between the two positive reciprocal solutions x of x^2-(y+2)*x+1=0. This gives a compact reciprocal-invariant probability mu away from zero, automatically of log norm zero. For any R in Z[x], R(x)R(1/x) is a symmetric integer Laurent polynomial, and hence is an integer polynomial S(y) under y=x+1/x-2. To see this directly, x^j+x^(-j) satisfies the recurrence A_(j+1)=(y+2) A_j-A_(j-1) with A_0=2, A_1=y+2. The Laurent product is nonzero in the integral domain Z[x,x^(-1)], so S is nonzero. Its integral log is nonnegative, and equals twice integral log|R| dmu. Thus the lift is admissible, and the transformations are inverse for reciprocal-invariant measures.

The cost identity is pointwise:

    (1+t*x)*(1+t/x)=(1+t)^2+t*y.

Averaging half its log gives (F), since by the earlier A9 compactness theorem Lambda(t/(1+t)^2) is attained at a compact admissible probability. For t=1 the unrestricted minimizing probability has log norm zero and compact support away from zero, so its reciprocal pushforward is admissible and has the same F_1-average by A9's reciprocity theorem. Their average is reciprocal-invariant. Thus Lambda_sym(1)=Lambda(1), proving (G).

For the symmetric-measure restricted central coefficient problem the unique minimizing tied parameter is t=1: subtract (1/2)*log t from (F), yielding (1/2)*[Lambda(r)-log r], r=t/(1+t)^2 <=1/4. Lambda(r)-log r is strictly decreasing in r, by testing a compact optimizer at the smaller parameter in integral log(y+1/r). Therefore r=1/4 uniquely. The unrestricted midpoint parameter need NOT follow from this: a nonsymmetric optimizing measure could in principle have tied t different from one. The new identities do not claim to resolve that symmetry-breaking question.

As an additional trace consequence, every trace optimizer mu has compact support away from zero and log norm zero by Corollaries 2-3, so its pushforward under y=x+1/x-2 is admissible. Hence integral (1/x) dmu >=2. Since C<2 by Smith's trace bound, no trace optimizer is reciprocal-invariant. This is a genuine asymmetry of the trace-minimizing distributions.

## 6. Scope and reproducibility

Sources: Alexander Smith, Ann. Math. 200 (2024), 71–122, [arXiv:2111.12660](https://arxiv.org/abs/2111.12660), Theorems 1.5 and 5.11; the exact critical-growth duality in A7's [proportional manuscript](logarithmic-duality-proportional-rank-agent7.md), and A9's [compactness and reciprocity](reciprocity-compact-logarithmic-optima-agent9.md). Classical auxiliary inclusion is discussed in the small-trace literature; the quantified perturbation, stability and uniform exclusions are submitted for independent review, with external priority HOLD. The separate A95 unit constructions and its citation of Qu–Yang's prior solution of the unit-trace endpoint are not used in these proofs. In particular no claim that unit-trace equality is a new solution is made.

[TraceSlack9.lean](../sims/TraceSlack9.lean) kernel-checks five exact integer algebra declarations, including the repair gain identity, uniform scaled explicit norm gain and reciprocal transform identities. Local Lean 4.36.0-rc2, strict flags --error=hasSorry -DwarningAsError=true, only propext, Classical.choice, Quot.sound. The resultant formula, arcsine potential, compactness, duality and measure analysis are ordinary written mathematics; the integer checks do not claim full mechanization.
