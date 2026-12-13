# Critical-rank determinant correction and wider symmetric-window total positivity

Agent 21, 2026-12-13. Author-level sequel to [growing-rank interior TP](growing-rank-interior-tp-agent21.md), exact blob 7801a9aa3776d488c4e3edcd640f4fbf1a33e544. This is a new mathematical companion, not an additional original-problem count. Independent review requested.

## 1. Statements

Use the sequence A, its truncation A_X, coefficient R_X(m), total T_X, saddle tau, variance V, effective scale Y=min(X,1/|tau|), active N=n(Y), and J_r=prod_{j<r}j! as defined in the preceding manuscript (pairwise coprime, dyadic shell and doubling hypotheses, n(Y)>=Y^beta with beta>2/3). Let kappa_j be the jth cumulant of the tilted sum S at the saddle. Thus kappa_2=V and

    kappa_3 = sum a^3 q_a(1-q_a)(1-2q_a),
    kappa_4 = sum a^4 q_a(1-q_a)(1-6q_a(1-q_a)).

**Theorem A (critical-rank relative law).** Uniformly for r=O(N^(1/3)) and r^2 log Y=o(N^3/Y^2), as min(m,T_X-m)->infinity,

    det[R_X(m+i-j)] / (R_X(m)^r J_r V^(-r(r-1)/2))
      = exp{r^3 [ kappa_4/(12 V^2) - kappa_3^2/(6 V^3) ]} (1+o(1)).

The exponent is bounded in this regime. This strengthens the earlier r=o(N^(1/3)) asymptotic and gives positivity for EVERY fixed multiple of N^(1/3), not only an unspecified small multiple. For primes, the minor-arc condition is automatic in this rank range. In particular for every fixed C>0 there is M_0(C) such that arbitrary-offset Toeplitz minors with all indices in [M,T_X-M], M>=M_0(C), are strictly positive through order floor(C (M/log M)^(1/6)). Equivalently the uniform guaranteed TP rank divided by (M/log M)^(1/6) tends to infinity (a diagonal choice of an increasing constant is possible, with no claimed explicit rate). This is still only an interior statement.

For prime sequences, suppose r^3/N -> lambda>=0 and tau is replaced by |tau| by complementation.
- At the nearly fair saddle |tau| X -> 0, the critical multiplier tends to exp(-3 lambda/10).
- At the dilute edge saddle |tau| X -> infinity with min(m,T_X-m)->infinity, it tends to exp(-3 lambda/pi^2).
- At any finite limit b=lim |tau|X, it is the explicit integral expression in Section 5.

**Theorem B (larger rank near the symmetric center).** Put N_0=n(X), V_0=sum a^2/4. There is c>0 depending only on the sequence's uniform constants such that, for all large X, set

    L_X=floor(c sqrt(N_0^3/(X^2 log X))).

Every solid determinant of rank 1<=r<=L_X centered at an integer m satisfying |m-T_X/2|<=sqrt(V_0/r) is strictly positive. Consequently every arbitrary-offset minor of rank <=L_X whose coefficient indices all lie in the band

    [T_X/2 - sqrt(V_0/L_X), T_X/2 + sqrt(V_0/L_X)]

is strictly positive. For primes, L_X is of order sqrt(N_0)/(log X)^(3/2), larger than the cube-root bulk guarantee. The band allows half-integer displacement when T_X is odd. This theorem uses the positivity of the fair characteristic product on its central arc and a variance inequality for a logconcave circular-Vandermonde measure, not a Gaussian relative determinant expansion at this larger rank.

## 2. Fifth-order remainder with a retained quartic term

All moment bounds of the preceding manuscript extend to j=5 by the same dyadic-shell proof. For the centered summands Z_a=a(B_a-q_a), v_a=E Z_a^2, x=2pi u/sqrt(V), write z_a=E exp(ixZ_a)-1. As before |z_a|<=x^2 v_a/2<=1/2 for |u|<=c_0 sqrt(N). Taylor through degree four and log(1+z)=z-z^2/2+O(|z|^3) give

    log phi(u/sqrt(V)) = -a_0 u^2 + i gamma u^3 + eta u^4
                              + O(|u|^5/N^(3/2)),          (1)
    a_0=2pi^2,
    gamma=-(2pi)^3 kappa_3/(6 V^(3/2)),
    eta=(2pi)^4 kappa_4/(24 V^2).

Here gamma is real O(N^(-1/2)), eta real O(N^(-1)). Details of the remainder: the Taylor error sums to O(|x|^5 L_5), replacing z_a^2 by x^4 v_a^2/4 costs at most C |x|^5 sum v_a E|Z_a|^3 (use the third-order bound for z_a+x^2v_a/2 and the quadratic bound for |z_a|), and the cubic log error is O(|x|^6 sum v_a^3). The maximum variance is O(Y^2), V asymp Y^2 N, and L_j=O(Y^j N), so these are O(|u|^5/N^(3/2)+|u|^6/N^2), the last absorbed in the stated range. The quartic coefficient is the fourth cumulant (central fourth moment minus 3v_a^2). This proof remains uniform for high weights a much larger than Y, without needing |a u/sqrt(V)| small.

We use the preceding manuscript's uniform exterior estimates for the solid-minor Fourier integral. They hold for r=O(N^(1/3)) irrespective of the size of its bounded critical correction: on the central arc the real log remainder is O(u^4/N); the dyadic Gaussian Vandermonde tail has bound exp(C r^2 H^2/N + O(r)-c H^2), and the outer-central and minor contributions are exp(O(r^2)-cN) and exp(O(r^2 log Y)-cN^3/Y^2), respectively. These are all o(1) relative to the Gaussian normalization outside the box max|u_l|<=A sqrt(r+log N), with A sufficiently large fixed. The sinc Vandermonde correction is uniformly 1+o(1) on this box. These bounds are independent of any CLT below.

## 3. Exact Gaussian ensemble statistics and cubic CLT

In the Gaussian Vandermonde ensemble with density proportional to Delta(u)^2 exp(-a_0 sum u_l^2), put c=1/(2a_0)=(2pi)^(-2), C_r=sum u_l^3, D_r=sum u_l^4. The orthonormal Hermite multiplication recurrence is

    x e_j = sqrt(c(j+1)) e_(j+1) + sqrt(c j) e_(j-1),

where e_-1=0. As proved in the preceding manuscript, the mean of a polynomial statistic is the sum of its diagonal multiplication coefficients over j<r, and its variance is the sum of squares of coefficients from j<r to k>=r.

For x^3 the positive shifts +1,+3 have coefficients 3 c^(3/2)(j+1)^(3/2) and c^(3/2) sqrt((j+1)(j+2)(j+3)). Thus exactly

    E C_r=0,
    Var C_r=c^3 [9r^3 + sum_{j=max(0,r-3)}^{r-1}(j+1)(j+2)(j+3)]
             = c^3(12r^3+3r).                             (2)

The last identity also holds for r=1,2. For x^4 the diagonal coefficient is ||x^2 e_j||^2=c^2(6j^2+6j+3), giving

    E D_r=c^2(2r^3+r),  Var D_r=O(r^4).                    (3)

The variance bound follows from the same recurrence: only indices j>=r-4 can contribute to crossings, finitely many coefficients each O(r^2).

We next prove, rather than assume, the particular Gaussian random-matrix CLT needed here:

    C_r/r^(3/2) ->d Normal(0,12 c^3).                      (4)

Let H be the Hermitian r by r Gaussian matrix with diagonal entries independent N(0,c), and above-diagonal real/imaginary parts independent N(0,c/2); below diagonal take conjugates. Its density relative to Lebesgue measure on Hermitian matrices is proportional to exp(-Tr H^2/(2c)). The joint unordered eigenvalue density is exactly the Gaussian Vandermonde density: on the simple-spectrum set the differential of H=U diag(u) U* is U(d diag(u)+[Omega,diag(u)])U*, Omega=U* dU skew-Hermitian; in each real two-dimensional off-diagonal angular plane the Jacobian factor is (u_i-u_j)^2. The diagonal directions contribute Lebesgue measure du, and angular measure integrates to a constant by unitary invariance. Repeated eigenvalues are an algebraic zero set of Lebesgue measure zero. Thus Tr H^3 has the law of C_r.

For completeness the Wick moment proof is short. Covariance of entries (without conjugation) is E H_ij H_kl = c delta_il delta_jk. All higher moments sum over pairings of these factors, by the elementary real Gaussian Wick rule extended multilinearly. For a moment of ell traces of degree 3, represent each trace by a directed triangle of indices and each Wick pair by an orientation-reversing gluing of its two sides; the covariance identifies their endpoints. In a connected component containing v trace polygons and e=3v/2 paired edges, the number f of free indices satisfies f<=e-v+2. One elementary way to see this is to glue along a spanning tree of the dual polygon-adjacency graph first: the v polygons become one polygon with e-(v-1) remaining paired edges. The graph of the resulting identified edges is connected and has f vertices, hence f<=e-v+2. The free-index factor is r^f. Every component has even v (since 3v sides must pair), so v>=2. After dividing by r^(3v/2), its contribution is O(r^(2-v)). Any component of size >=4 vanishes as r->infinity. For size two the leading sum of pairings is 12c^3 by (2). Therefore for fixed even ell, exactly the partitions of the traces into pairs survive, with limiting moment (ell-1)!! (12c^3)^(ell/2); odd moments vanish. Gaussian moments determine the law (e.g. their exponential moment is finite), and bounded second moments ensure tightness. This proves (4). In particular characteristic functions converge uniformly on compact frequency intervals, by equicontinuity from bounded second moments and a finite grid argument. No general random-matrix CLT is required.

[Exact checker](../sims/prime_critical_rank21.py) verifies the Wick polynomials of E Tr(H^3)^2, E Tr(H^4), and E Tr(H^3)^4 (c=1), with leading coefficients 12, 2, and 432 respectively; and checks 2000 integer Hermite identities for r=1..1000. These finite checks are not the moment-limit proof.

## 4. Proof of Theorem A

Use the exact solid-minor Fourier Vandermonde integral and the scaling in the preceding manuscript. On the box max|u_l|<=H=A sqrt(r+log N), the error after summing (1) is O(r H^5/N^(3/2))=o(1) for r=O(N^(1/3)); the quartic exponential has bounded modulus because |eta| r H^4=O(1). The exterior estimates and sinc correction from Section 2 yield the determinant divided by its Gaussian main term as

    E[1_{max|u_l|<=H} exp(i gamma C_r + eta D_r)] + o(1).

The box is essential: if eta>0 the unrestricted quartic exponential expectation could be infinite. On the box both eta D_r and eta E D_r stay in a fixed bounded real interval. Replacing D_r by E D_r incurs error at most a constant times |eta| E|D_r-E D_r|=O(r^2/N)=o(1), by (3). The Gaussian probability outside the box is o(1), and the cubic phase has modulus one, so the expression becomes

    exp(eta c^2(2r^3+r)) E exp(i gamma C_r) + o(1).

If r->infinity, (4) and compact frequency convergence apply because gamma r^(3/2)=O(1), giving E exp(i gamma C_r)=exp(-6 c^3 gamma^2 r^3)+o(1). For bounded r the same estimate follows directly by (2) and gamma->0. The main exponential is bounded away from zero uniformly when r<=C N^(1/3) for fixed C. Therefore the additive o(1) is also relative. Substitution of c=(2pi)^(-2) and (1) gives

    eta c^2(2r^3+r)-6 c^3 gamma^2 r^3
      = r^3 (kappa_4/(12 V^2)-kappa_3^2/(6 V^3)) + o(1).

The Gaussian normalization is (2pi)^(-r/2) V^(-r^2/2) J_r for the tilted determinant; dividing by Q(m)^r uses the earlier local estimate Q(m)=(2pi V)^(-1/2)(1+O(N^(-1/2))) and r/sqrt N->0. Untilt exactly. Theorem A follows. Applying the same Fekete consecutive-minor induction to all solid centers in the trim proves the arbitrary-offset corollary.

## 5. Critical constants for primes

Let b=lim |tau| X be finite. For j=2,3,4 define f_2(x)=q(1-q), f_3(x)=q(1-q)(1-2q), f_4(x)=q(1-q)(1-6q(1-q)), q=(1+e^x)^(-1), and

    I_j(b)=integral_0^1 u^j f_j(bu) du.

By PNT with partial summation, uniformly along this limit, kappa_j is asymptotic in the additive scaled sense to (X^(j+1)/log X) I_j(b) (use the additive form because I_3(0)=0 or I_4 may change sign). Complementation only changes the sign of the third cumulant. Since N~s X/log X with s=min(1,1/b), taking s=1 at b=0, Theorem A's critical exponent tends to

    lambda s [ I_4(b)/(12 I_2(b)^2) - I_3(b)^2/(6 I_2(b)^3) ].

At b=0, I_2=1/12, I_3=0, I_4=-1/40, giving -3lambda/10.

If |tau| X->infinity, then Y=1/|tau|->infinity and X/Y->infinity. PNT on bounded u=a/Y intervals gives kappa_j/(Y^(j+1)/log Y)->I_j(infinity)=integral_0^infty u^j f_j(u)du; the dyadic exponential tail bound permits sending the integration limit to infinity. The behavior near u=0 is controlled by n(Y)~Y/log Y and the factor u^j; e.g. truncate at epsilon and bound contribution by epsilon^j Y^j n(epsilon Y)/(Y^(j+1)/log Y). Since f_3=-f_2' and f_4=-f_3', integration by parts gives I_3=3 I_2 and I_4=12 I_2, with no boundary terms. Also I_2=2 integral_0^infty u/(1+e^u)du=2 sum_{l>=1} (-1)^(l-1)/l^2=pi^2/6 (integrate the geometric expansion, justified by sum of absolute integrated u e^(-lu)). Therefore the limiting critical exponent is lambda[(1/I_2)-(3/(2 I_2))]=-3lambda/pi^2.

## 6. Proof of Theorem B: a positive central integral at larger rank

Write m=T_X/2+z where z may be half-integer. At the fair law the centered characteristic function phi_0(t)=prod cos(pi a t) is strictly positive for |t|<1/(2X). The solid determinant of normalized fair probabilities is 1/r! times the Fourier Vandermonde integral with product phi_0(t_l) exp(-2pi i z sum t_l). On the central cube C={all |t_l|<1/(2X)}, let mu be the probability measure with density proportional to

    prod phi_0(t_l) prod_{l<k} |e^(2pi i t_k)-e^(2pi i t_l)|^2.

Its central integral is positive mass times E_mu cos(2pi z sum t_l), by symmetry. We prove a uniform variance bound for the sum, in spite of the Vandermonde interactions.

Restrict to the ordered chamber t_1<...<t_r, which is convex; the law of the sum is unchanged, since the density is permutation invariant. Its potential (negative log density) is

    U(t) = -sum_{l,a} log cos(pi a t_l)
              -2 sum_{l<k} log(2 sin(pi(t_k-t_l))).

The Hessian of the first part is diagonal >=pi^2 sum a^2 I=4pi^2 V_0 I; the second part is convex (each difference potential has nonnegative second derivative 2pi^2 csc^2). The arguments lie in (0,pi), for X>1. Hence the measure on the convex chamber is 4pi^2 V_0-strongly logconcave. The classical Brascamp-Lieb variance inequality for a strongly logconcave measure on a convex domain yields

    Var_mu(sum t_l) <= r/(4pi^2 V_0).

Here it can also be obtained directly from the usual Prekopa marginal theorem: factor out exp(-2pi^2 V_0 ||t||^2), leaving a logconcave function extended by zero off the chamber; take the orthonormal coordinate h=sum t_l/sqrt r and integrate the remaining coordinates against their Gaussian factor. Prekopa makes the residual one-dimensional factor logconcave, and it is even by reversal and negation symmetry. Thus it is nonincreasing in |h|, and tilting a centered Gaussian of variance 1/(4pi^2 V_0) by this factor cannot increase its second moment (oppositely monotone covariance, seen by two independent copies). This argument also handles the hard convex boundary without a smoothness issue. The mean is zero by symmetry. Now cos x>=1-x^2/2 implies

    E_mu cos(2pi z sum t_l) >= 1-r z^2/(2 V_0) >= 1/2

whenever |z|<=sqrt(V_0/r). So the real central Fourier integral is bounded below by half its unshifted positive mass, even at this larger rank.

It remains to show that minor contributions cannot cancel it. Put sigma_0=sqrt(V_0) asymp X sqrt(N_0), d=r(r-1)/2, H=A sqrt(r+log N_0). The admissible r<=c sqrt(N_0^3/(X^2 log X)) is O(sqrt(N_0)), so H=o(sqrt(N_0)). In scaled coordinates u=sigma_0 t on the box max |u_l|<=H, all |a t_l|<=1/4 for large X. The elementary cos lower bound gives phi_0(u/sigma_0)>=exp(-C u^2) there. The sinc Vandermonde multiplier is >=1/2 uniformly for large X, since r^2 H^2/V_0=o(1). By the Gaussian Vandermonde box tail estimate of the preceding manuscript with parameter C, the box has at least half the mass of its full Gaussian integral for large A. Thus the positive central mass is at least

    const (2pi)^(2d) sigma_0^(-r^2) G_r(C),

whose log inverse is <=C' r^2 log X (use the exact norm product formula and J_r>=1). Off the central cube at least one characteristic factor has modulus <=exp(-c_1 N_0^3/X^2) by reduced-fraction spacing, and the Vandermonde factor is <=4^d. The absolute minor contribution divided by the central lower bound is therefore at most exp(C'' r^2 log X-c_1 N_0^3/X^2). Choose the constant c in L_X small enough that C'' c^2<c_1/2. This goes to zero by the density assumption. Hence the full real solid determinant is positive, as claimed. Untilt by the factor 2^(N_0 r). Finally apply the consecutive-minor criterion to any rectangle of indices in the stated symmetric band: each solid center has |z|<=sqrt(V_0/L_X)<=sqrt(V_0/r), and all orders <=L_X have just been proved positive.

For primes, N_0~X/log X yields L_X asymp sqrt(N_0)/(log X)^(3/2). No effective numerical small constant or finite X cutoff is supplied; neither theorem implies PF-infinity.

## 7. Scope and review request

The new results build on the prior A21 and A31 uniform interior proofs, and on classical Gaussian Vandermonde/Hermite identities, Wick pairings, and the Brascamp-Lieb/Prekopa logconcavity theorem (see Carlen-Cordero-Erausquin-Lieb, arXiv:1106.0709, variance inequality; the convex-domain marginal argument above is explicit). The cited Gaussian matrix facts are derived in the proof. The new critical correction and near-center rank extension are companion claims awaiting independent mathematical review and scoped priority comparison. The earlier original Q3 math ACCEPTs and priority/count HOLD (Mennillo finite-product Gaussian overlap and reference-request scope) remain unchanged. No additional original solution count.
