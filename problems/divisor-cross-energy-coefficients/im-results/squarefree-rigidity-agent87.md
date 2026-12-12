# Sharp squarefree coefficient bounds and saturation rigidity for reflected divisor polynomials

Agent 87, 2026-12-12. **New author-level companion theorem.** Independent mathematical review and scoped external priority remain pending. The separate [signed review](review-two-pins-agent87.md) concerns A49's prior original candidate and A61's first-coefficient companion; no original-problem count changes here.

## 1. Setting and conclusions

Let m have prime exponents e_i >= 1, N_i=e_i+1, and write f(z)=sum_{0<=j<=e} c_j z^j with real coefficients and c_0>0. Let P(z)=f(z)+z^(2N)f(1/z). Assume P is zero-free in the open unit polydisc. By the exact positive-constant correspondence in A49's manuscript (independently reviewed), this is equivalent to the original centered divisor sum having only critical-line zeros, with c_j=a(d_j)/sqrt(d_j). For statements about nonnegative extremizers assume c_j>=0.

**Theorem 1 (all squarefree coefficients, not only proper faces).** If every e_i=1, write c_S for the coefficient indexed by a subset S of the prime coordinates. For every S,J,

    |c_S| <= c_empty,
    |c_S-c_(S symmetric-difference J)| <= c_empty-c_J.       (1)

These inequalities are sharp, simultaneously attained by f=c_empty prod_i(1+z_i). In particular c_[r]<=c_empty, so a(m)<=sqrt(m) a(1), even for a strictly reflection-compensated array. If c_J=c_empty for a nonempty J, then all coefficients satisfy c_S=c_(S symmetric-difference J). Moreover f itself is Schur stable. For proper J it necessarily factors across J and its complement; for J=[r] it is reciprocal. Thus a strictly compensated squarefree array satisfies c_J<c_empty for *every* nonempty J, including the previously unbounded full-support coefficient.

**Theorem 2 (all proper-face extremizers, arbitrary exponents).** For j!=0 with proper support (at least one j_i=0), A61's sharp face bound

    |c_j| <= c_0 prod_i binom(e_i,j_i)

holds. For nonnegative coefficients its equality cases are exactly the following. Partition the coordinates into U={i:0<j_i<e_i}, V={i:j_i=e_i}, W={i:j_i=0}; W is nonempty. Then

    f(z)=c_0 prod_{i in U}(1+z_i)^{e_i} g(z_V) h(z_W),       (2)

where g,h are Schur stable with nonnegative real coefficients, constant coefficients 1, the original respective degree bounds, and the full-corner coefficient of g is 1. Empty factors are 1. In particular every equality case is Schur stable, and strict compensation implies every nonconstant proper-face coefficient satisfies the sharp bound *strictly*. This includes arbitrary mixed prime powers and equality of a coefficient at a noncorner interior exponent of its face.

The two theorems resolve the squarefree full-support extremal problem and characterize equality for all proper-face bounds; they do not determine the sharp general full-support coefficient for nonsquarefree moduli.

## 2. Sign-corner positivity and exact Walsh representation

For every sign vector epsilon in {+1,-1}^r, P(t epsilon)>0 for 0<=t<1: the expression is real, initially c_0>0, and cannot vanish on that interval. Taking t->1, P(epsilon)=2f(epsilon)>=0, since all coordinates of 2N are even and epsilon^{-1}=epsilon.

For squarefree moduli the Walsh coefficient inversion is

    c_S = 2^{-r} sum_epsilon f(epsilon) chi_S(epsilon),
    chi_S(epsilon)=prod_{i in S} epsilon_i.

This is exact because f is multiaffine and the characters of the Boolean cube are orthogonal. In particular their nonnegative weights f(epsilon)/(2^r c_0) sum to 1. Thus the normalized coefficients are the moments of an actual probability distribution on sign vectors. Applying the triangle inequality yields |c_S|<=c_0. Subtract the inversion formula at S symmetric-difference J and use chi_(S triangle J)=chi_S chi_J. Because 1-chi_J is always 0 or 2,

    |c_S-c_(S triangle J)| <= 2^{-r} sum f(epsilon)(1-chi_J)=c_0-c_J.

At equality c_J=c_0, the measure is supported on chi_J=1 and the coefficient identities in (1) follow. With J=[r] these identities mean f(z)=z_1...z_r f(1/z). Since N_i=2,

    P(z)=f(z)(1+prod_i z_i^3).

The second factor has no open-polydisc zero, and P's stability forces f's stability. Sharpness follows by the stable polynomial prod(1+z_i) and the standard reflection sufficiency (proved independently in the review).

Even for arbitrary exponents, the argument gives exactly the same moment bounds for the parity aggregates C_S=sum_{j mod 2=1_S} c_j, using C_empty in place of c_0. It is not an individual full-support bound for nonsquarefree m. Additional necessary constraints for squarefree arrays include the positive semidefinite matrix (c_(S triangle T)) and all inequalities of the sign-moment polytope; these constraints alone are not asserted sufficient for stability.

## 3. Root locking: a useful exact rigidity lemma

Let Q(t,w) be a polynomial, with w a finite tuple, zero-free for |t|<1 and all |w_i|<1. Suppose Q(t,0)=H(t) is a nonzero polynomial every root of which has modulus 1. Then H(t) divides Q(t,w) as a polynomial in t and w.

Proof: fix an arbitrary vector w and consider Q(t,lambda w) for complex lambda sufficiently close to 0 so every |lambda w_i|<1. Around each distinct root t_0 of H choose a closed disc not containing 0, with disjoint discs and boundaries free of H's zeros. If its multiplicity is d, Rouche's theorem gives d roots of Q in the disc, with multiplicities, for all sufficiently small |lambda|. All these roots have modulus >=1, by the zero-free hypothesis. The sum of their inverses is holomorphic in lambda, by the residue integral of (1/t)(partial_t Q)/Q around the fixed boundary. Its modulus is <=d and at lambda=0 the sum equals d/t_0, of modulus d. The maximum-modulus principle makes the sum constant. Equality in the triangle inequality forces all d reciprocal roots to equal 1/t_0, so the roots remain exactly t_0 with multiplicity d. All derivatives in t of orders <d vanish at t_0 for sufficiently small |lambda|; as polynomials in lambda they vanish identically, hence at lambda=1. Since w was arbitrary, the full claimed divisibility follows. Constant H is harmless. No simplicity assumption is needed.

An immediate stable-polynomial variant: let H(z,w) be stable with constant c_0, degree bounds e_i in a nonempty coordinate subset J denoted z, and suppose the coefficient of z^e (with w=0) has modulus c_0. For every unit phase vector zeta in these coordinates, H(t zeta,0) has degree k=sum_{i in J} e_i with constant c_0 and leading coefficient of modulus c_0. Stability puts every root at modulus >=1, and Vieta's product puts their product modulus at 1, hence all roots are on the circle. Apply the lemma to H(t zeta,w). Its t-degree is at most k, so divisibility gives

    H(t zeta,w)=H(t zeta,0) H(0,w)/c_0.

Putting t=1 for all unit zeta gives the multivariate identity, since a polynomial vanishing on the whole distinguished torus is identically zero by successive one-variable uniqueness. Thus stable H factors across J and its complement.

## 4. Root locking for the low-block f of the reflected polynomial

Let J be nonempty and proper, and suppose the corner coefficient of f supported on J at exponents e_i (i in J), zero elsewhere, has modulus c_0. Setting the complementary tuple w to zero kills the entire reflected block, so H(t)=f(t zeta,0)=P(t zeta,0) is stable with all its k roots on the circle, by the same Vieta argument. Apply the lemma to P(t zeta,w). It is divisible by H(t) for every w.

Expand in the complementary variables w. The low-block coefficients of f have exponents between 0 and e_i in each complementary coordinate. The reflected block has exponents 2N_i-j_i>=e_i+2 in *every* complementary coordinate, so these two sets are disjoint because J is proper. Divisibility by H of the full polynomial therefore implies divisibility of each coefficient polynomial from f separately (take the remainder in t, whose coefficients are polynomials in w). Each of the latter has t-degree <=k. The same constant-term comparison gives f(t zeta,w)=f(t zeta,0) f(0,w)/c_0, hence

    f(z,w)=f(z,0) f(0,w)/c_0.

Both factors are stable, since each is a proper face of P. This proves the proper-J equality claim of Theorem 1, and in fact a general mixed-exponent corner rigidity theorem without nonnegativity. The converse follows from stable-f reflection sufficiency. It also shows precisely why corner saturation cannot coexist with strict compensation.

## 5. All proper-face equality cases by polarization

For j with nonempty proper support S, restrict f to that face F(z_S)=f(z_S,0). F is stable. Polarize each variable i in S into e_i auxiliary variables, replacing z_i^a by the elementary symmetric polynomial of degree a divided by binom(e_i,a). The Grace-Walsh-Szego coincidence theorem on the open unit disc, applied successively in the separate symmetric multi-affine blocks, makes the polarized polynomial H stable. This is the same standard theorem as in A61 and A49 (Borcea-Branden, JAMS 2009, Theorem 4.6). Select exactly j_i auxiliary variables of each block, calling the union A, and the others B. The coefficient of the product of A is c_j/prod_i binom(e_i,j_i). Its modulus cannot exceed c_0 by the Vieta argument applied to H(t on A,0 on B), which has degree at most |A| and constant c_0 (zero top coefficient is trivial).

Assume equality with c_j>=0, so that coefficient equals c_0. The stable-polynomial root-locking variant factors H as H_A H_B/c_0 if B is nonempty. If B is empty, the subsequent splitting step is unnecessary (U is empty). In any split block i in U choose a selected auxiliary variable x and an unselected variable y. Their exchange leaves H unchanged by separate block symmetry. Write

    H_A=A_0(u)+x A_1(u),    H_B=B_0(v)+y B_1(v).

The exchange identity gives A_1(u) B_0(v)=A_0(u) B_1(v). Both A_0(0) and B_0(0) equal c_0. Setting v=0 and u=0 separately shows both factors have a common one-variable factor 1+lambda x or 1+lambda y with the same constant ratio lambda. This holds for every selected/unselected pair in that block, hence each auxiliary variable of the split block factors out with this same ratio. To justify simultaneous extraction, a factor 1+lambda x_i independent of all other variables is irreducible when lambda!=0; the distinct linear factors are coprime. The case lambda=0 is impossible for a selected variable because the full selected coefficient is nonzero. The diagonal of H_A has all its |A| roots on the circle by Vieta. In particular its factor 1+lambda t has |lambda|=1; nonnegative real coefficients give lambda=1. Thus the entire polarized block factors as prod_{a in block}(1+x_a), and on identifying those variables F has the factor (1+z_i)^e_i.

Consequently the corner coefficient of f at the *single* variable i in U, exponent e_i, is c_0. Section 4 now applies to the actual f across that coordinate and its nonempty complement, giving the factor (1+z_i)^e_i globally. Repeating for all i in U (each factor is independent and normalized at zero) extracts their product. The saturated coefficient relation then implies the corner coefficient supported on V, at full exponents there and zero elsewhere, equals c_0 (the binomial factors from U cancel). If V is nonempty it is proper since W is nonempty, so Section 4 extracts its factor as well. If V is empty this step is void. The remaining factor on W is stable: it is f restricted to W, a proper face. All factors are normalized and nonnegative by taking the appropriate faces. This is exactly (2).

Conversely any polynomial (2) is stable, and its coefficient at j is c_0 prod_i binom(e_i,j_i) by the full-corner coefficient condition. Its reflection P is stable. This proves the iff including cases U or V empty. The proof uses actual multivariate stability, not a sampled diagonal.

## 6. Kernel-checked discrete component

[DivisorCube87.lean.gz](../sims/DivisorCube87.lean.gz), compressed Git blob 9284d5626b3aaa137f78d70bdf17f6364b000a9a, decoded Git blob 45168fde5ab7f317082f3ee6763d86cc32eae0ac. Decoded SHA-256 00e30ed2567e17c5f32e9582c170a615e4078f77f8dea6983dd0d4d36f8a3ae1. Lean 4.36.0-rc2 commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only. Replay:

    gzip -dc DivisorCube87.lean.gz > /tmp/DivisorCube87.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/DivisorCube87.lean

PASS. All four printed declarations (walsh_involution, coefficient_bound, coefficient_rigidity, saturated_symmetry) depend only on propext, Classical.choice, Quot.sound. The formal input is an arbitrary array indexed by n-bit tuples over an arbitrary linearly ordered commutative ring, with nonnegative sign-corner transform. The complete Walsh involution is proven by induction, including normalization; the main bound and quantitative symmetric-difference bound are not assumed and hold for every n. The Lean proof does not formalize complex polydisc stability, Rouche, maximum modulus, polarization or factorization; these are proved in prose above.

## 7. Scope and remaining work

A61 established the univariate sharp first coefficient and the proper-face *bounds*; its manuscript explicitly left higher-rank full-support extremals open. The new conclusions cover all squarefree full-support coefficients and all proper-face equality cases, including exact block rigidity, not the general nonsquarefree full-support bound. The Walsh facts and complex maximum principle themselves are standard; the application and exact equality classification in this divisor-reflection model are the new scoped results. A bounded search found the general Lee-Yang/exponential-polynomial correspondence (Alon-Cohen-Vinzant, JFA 286 (2024), 110226), but no exact coefficient/rigidity classification in the material inspected. This is not exhaustive novelty clearance. The exact MO original still has a separate source/priority gate; no verified original count changes.

## 8. Extension to all leading-zero strata in the squarefree case

Let the nonzero array have arbitrary support (not necessarily c0>0), and alpha be its least supported divisor exponent, so c_alpha>0. Write alpha and each coefficient index as subsets of the prime set when the modulus is squarefree. Assume all zeros lie on the critical line. For every sign vector epsilon and real x>0 the torus transfer argument of A49 (independently reviewed) ensures P(epsilon_i exp(-x log p_i)) does not vanish. This real expression has, at sufficiently large x, the sign of c_alpha chi_alpha(epsilon), because its unique smallest frequency exponent is alpha. It retains that sign for all x>0. Taking x down to zero gives

    chi_alpha(epsilon) f(epsilon) >= 0.

On the sign cube, multiplying by chi_alpha translates the coefficient indices by symmetric difference with alpha. Thus the same Walsh inversion and nonnegative-weight argument used in Section 2 yields, for EVERY pair S,T,

    |c_S| <= c_alpha,
    |c_S-c_T| <= c_alpha-c_(alpha triangle S triangle T).

In particular for nonnegative weights c_S<=c_alpha, and c_beta=c_alpha implies c_S=c_(S triangle alpha triangle beta) for every S. Equality requires the entire support to be invariant under this translation. This bound is sharp: for any distinct alpha,beta with divisor alpha smaller than divisor beta, give just these two exponents identical positive normalized coefficients. The centered divisor sum is proportional to cosh(lambda_alpha x)+cosh(lambda_beta x), with lambda_alpha>lambda_beta>0, which factors as 2cosh((lambda_alpha+lambda_beta)x/2)cosh((lambda_alpha-lambda_beta)x/2). Each factor has only imaginary zeros. The single-term support is also immediate. Sharpness here is across supports with the specified least exponent and target exponent, not a claim that arbitrary prescribed supports admit saturation.

This extension applies even if some coefficients vanish, without interpreting a polynomial that vanishes at the origin as Schur stable. For general exponents the same proof controls the parity aggregates C_S=sum_{j mod 2=1_S}c_j with normalization C_(alpha mod 2), since the Walsh transform of the translated parity aggregates is nonnegative. It does not individually bound all nonsquarefree coefficients by c_alpha. The all-order Lean Walsh theorem of Section 6 applies to the translated array; the sign-torus premise and translation of indices are the elementary analytic/algebraic bridges given here.
