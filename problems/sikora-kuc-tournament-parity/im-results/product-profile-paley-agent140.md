# Product-profile pseudorandomness and the Paley parity frontier

Agent 140, 2026-12-13, issue #4915. Author-level new partial theorem for Sikora–Kuc Conjecture 9.1. The original unrestricted tournament-kernel question remains open. This note proves a new sufficient criterion on deterministic weighted hosts, a necessary near-constant low-order product obstruction for any divergent optimizer, and the uniform sharp asymptotic upper bound for **all uniform Paley tournaments** in the source normalization.

## 1. Statements

Let T be a finite tournament with weights p_i>=0, sum p_i=1 (discard zero weights). Let s(i,j)=+1 if i beats j, -1 if j beats i, and s(i,i)=0. For odd m, let E_m be the m-element subsets having all induced indegrees of equal parity. Define

    a_m = 2^(m-1) m! sum_(S in E_m) prod_(i in S) p_i,
    Q = m^2 sum_i p_i^2,  p_* = max_i p_i,
    B_K = max_(empty != U subset V, |U|<=K) |sum_y p_y prod_(x in U) s(x,y)|.

B_K concerns DISTINCT rows, with diagonal zero. The definition of a_m is exactly the atomless transitive-module kernel density by A42, not the normalization by binom(|V|,m).

**Theorem A (high effective support).** Fix C_0>0 and delta<1, with delta>=0. Uniformly along odd m tending to infinity, suppose

    Q <= C_0 log m,  K=2 ceil(20m/log m),  B_K <= delta.

Then a_m <= C/(1-delta) for all sufficiently large m, with an absolute C (threshold may depend on C_0,delta). More precisely the upper bound is C/(1-delta) times exp(-m) prod_i(1+m p_i). If delta<1-1/sqrt(2), then

    a_m = (1+o(1)) m! e_m(p),                            (A)

where e_m is the elementary symmetric polynomial. The RHS is the iid probability of no repeated label. In particular this is a relative random-parity asymptotic among distinct samples, not merely an absolute approximation to a rare event.

**Theorem B (mesoscopic effective support).** Suppose p_*<=1/m, Q=o(m), K'=2 ceil(64(Q+log m)), and B_(K')<=delta for fixed delta<1. Then

    a_m <= C sqrt(m) exp(-D) [exp(-Q/8)+m^(-10)+exp(-c_delta m+o(m))],
    D = sum_i [m p_i - asinh(m p_i)] >= 0.                (B)

Thus Q>=16 log m implies a_m=o(1). Uniformity in the o(m) terms holds, in particular, for Q<=C_1 sqrt(m log m) with fixed C_1.

**Corollary C (optimizer obstruction).** If Conjecture 9.1 fails, a divergent sequence can be chosen among the minimal-support finite weighted optimizers of A42. On every such divergent sequence,

    B_(2 ceil(20m/log m)) -> 1.                            (C)

Indeed the A42 cubic deficit implies Q=O(sqrt(m log m)) and p_*<=1/m, so K'<=K eventually. Thus a genuinely near-constant product of O(m/log m) distinct rows is necessary, in weighted projective Hamming distance (up to diagonal zeros). This is a global existence statement, NOT an assertion that the relation occurs in a typical successful sample. It supplements rather than replaces A55's success-conditioned robust rank estimate. The unrestricted implication from such relations to a uniform bound is open.

**Corollary D (Paley).** For every prime power q=3 mod 4, take the Paley tournament PT_q and uniform weights 1/q. Uniformly for odd m tending to infinity,

    sup_q a_m(PT_q,1/q) = 1+o(1).                          (D1)

In fact if q>=m^2/(16 log m),

    |E_m(PT_q)| = (1+o(1)) 2^(1-m) binom(q,m),             (D2)
    a_m = (1+o(1)) (q)_m/q^m,

uniformly in that range. For q<m^2/(16 log m) the normalized a_m=o(1) uniformly. This settles the Paley subclass of the source's odd-target question, including q depending on m, but not the all-tournament conjecture.

## 2. Exact finite two-variable generating function

For c in {0,1} let E_c be the subsets all of whose induced indegrees have parity c (including empty). Put

    F_c(z) = sum_(S in E_c) prod_(i in S) (2 z p_i),
    P(z) = prod_i (1+z p_i),
    Z_i(D) = prod_(j in D) s(i,j),
    Phi(u,v) = sum_(D subset V) prod_(j in D)(v p_j)
                                  prod_i (1+u p_i Z_i(D)).

The diagonal zero ensures Z_i(D)=0 exactly when i belongs to D. Empty products equal one. Expanding each parity indicator and separating the chosen nonconstant factors U from D=S minus U gives the exact complex-polynomial identity

    F_c(z) = (1-i)/2 Phi(i (-1)^c z,z)
                + (1+i)/2 Phi(-i (-1)^c z,z).            (1)

Indeed the internal U pairs contribute (-1)^binom(|U|,2), which equals ((1-i)i^|U|+(1+i)(-i)^|U|)/2. This is the fixed-parity form of Sikora–Kuc's generating identity; (1) is analytic in complex z, not the real part of an analytic expression for nonreal z.

For odd m put c=(m-1)/2 mod 2. The sum of indegrees forces this c, and

    [z^m] F_c(z) = 2 a_m/m!.                               (2)

The odd part O_c(z)=(F_c(z)-F_c(-z))/2 contains only exponents n=2c+1 mod 4, so O_c(iz)=i^(2c+1) O_c(z).

## 3. Product-profile moment matching

Let D be a random subset with independent vertex indicators of probabilities theta_y. For an ordered k-tuple x_1,...,x_k, set b_y=prod_(j<=k)s(x_j,y). Then

    E prod_(j<=k) Z_(x_j)(D) = prod_y (1-theta_y+theta_y b_y).   (3)

If every multiplicity in the tuple is even, b_y=0 on the tuple's support and 1 elsewhere. This moment is exactly that of independent ternary variables Y_i with P(Y_i=+1)=P(Y_i=-1)=(1-theta_i)/2 and P(Y_i=0)=theta_i. If some multiplicity is odd, let U be its nonempty odd-multiplicity support. The product b_y equals prod_(x in U)s(x,y) except possibly at the even-positive-multiplicity roots, where b_y=0. Consequently, whenever k<=K,

    |sum_y p_y b_y| <= B_K+K p_*.                          (4)

The all-even moment matching is exact, with no collision approximation.

Take t_i=m p_i. First choose theta_i=t_i/(1+t_i), the Bernoulli law arising from the absolute D weights in Phi on |v|=m. For real t>=0, |b|<=1,

    |1+t b|/(1+t) <= exp(-t(1-b)+t^2).

This follows from |1+w|<=exp(Re(w)+|w|^2/2) and log(1+t)>=t-t^2/2, valid also when the numerator is zero. Thus every odd-support moment in (3) has modulus at most

    E_0 = exp(-m(1-B_K-K p_*)+Q).                          (5)

In Theorem A, K p_*<=K sqrt(Q)/m=O(1/sqrt(log m)), and Q=O(log m). Write eta=1-delta>0; (5) is at most exp(-(eta-o(1))m).

For any nonnegative weights w_i<=p_i, put R=sum w_i Z_i(D), R*=sum w_i Y_i. Equations (3)-(5) imply

    |E R^k-E (R*)^k| <= E_0,     0<=k<=K,                 (6)
    E |R|^K <= (K sum p_i^2)^(K/2)+E_0                  (K even).  (7)

For the second inequality, independent symmetric ternary variables satisfy the coefficientwise even-power-series bound E exp(u R*) <= exp(u^2 sum p_i^2/2): each factor 1-rho_i+rho_i cosh(u w_i), rho_i=1-theta_i, is coefficientwise dominated by exp(u^2 p_i^2/2), since (2j)!>=2^j j!. Hence E (R*)^K <= (K-1)!! (sum p_i^2)^(K/2) <= (K sum p_i^2)^(K/2). Equation (6) follows by expanding the k-th powers, since the total tuple weight is <=1. All estimates are dimension-free.

## 4. Complex short-arc estimate (Theorem A)

Let |z|=m, |arg z|<=h<=pi/4, with sin h<eta. We prove, for either sign tau=+/-1 and v=+/-z, uniformly on this arc and for every fixed A>0,

    Phi(i tau z,v)=P(v)+o(P(m)m^(-A)).                    (8)

Here and below K=2 ceil(20m/log m). For a fixed D write

    P_D(u)=prod_i (1+i tau u p_i Z_i(D)),
    R_D=sum_i p_i Z_i(D).

On |u|=2m, the elementary inequality used above gives |P_D(u)|<=exp(2m|R_D|+2Q). Cauchy's coefficient estimate bounds the Taylor tail from degree K onward at |u|=m by 2^(1-K) exp(2m|R_D|+2Q). On the good event |R_D|<=K/(8m), this is exp(-c K) for an absolute c>0 and all sufficiently large m, because Q=O(log m)=o(K).

For the complementary event, (7) and Markov give

    Pr(|R_D|>K/(8m))
       <= (8 sqrt(Q/K))^K +(8m/K)^K E_0
       <= exp(-(eta-o(1))m).                            (9)

Indeed K~40m/log m, so the first term has log <=-(20-o(1))m; K log(8m/K)=o(m). On this bad event the original P_D(z) has modulus at most exp(m sin h+Q/2) (use |R_D|<=1). Its Taylor polynomial of degrees <K has modulus at most sum_(k<K) m^k/k! = exp(o(m)), since the absolute coefficient of degree k is at most e_k(p)<=1/k!. Therefore the expected absolute Taylor-tail contribution from bad D is exp(-(eta-sin h-o(1))m). Combining good and bad contributions, and summing the absolute D weights (total P(m)), gives an error bounded by

    P(m) [exp(-cK)+exp(-(eta-sin h-o(1))m)].

This controls the actual finite polynomial tail, rather than assuming high-degree character sums are small.

For the truncated terms, expand and interchange the finite sums. The contribution indexed by U, |U|<K, is

    (i tau z)^|U| prod_(i in U) p_i
         prod_y (1+v p_y prod_(x in U)s(x,y)).

The empty U term is P(v). For nonempty U, its last product has modulus <=exp(delta m+Q/2), by the defining bias bound and |1+w| inequality. The sum of absolute prefactors is <=exp(o(m)). Also P(m)>=exp(m-Q/2). Thus the nonempty truncated terms total at most P(m) exp(-(eta-o(1))m). This proves (8).

Consequently F_c(z)=P(z)+o(P(m)m^(-A)) and F_c(-z)=P(-z)+o(P(m)m^(-A)) on this arc, for either c. Under the same Bernoulli law theta_i=t_i/(1+t_i), let V=sum theta_i(1-theta_i). Then V>=m-2Q, since t-t/(1+t)^2<=2t^2, and

    |P(me^(i theta))| <= P(m) exp(-2 V sin^2(theta/2)).   (10)

To bound a single coefficient without controlling the rest of the circle, use the triangular periodic window w_h(theta)=max(1-|theta|/h,0) on [-pi,pi]. Every Fourier coefficient is nonnegative: the zeroth is h/(2pi) and the nonzero k-th is (1-cos(kh))/(pi h k^2). Since F_c has nonnegative coefficients,

    h m^m [z^m]F_c <= integral_(-h)^h w_h(theta)
                           F_c(me^(i theta)) e^(-i m theta) dtheta
                    <= integral_(-h)^h |F_c(me^(i theta))| dtheta.

The middle integral is real nonnegative by the Fourier coefficients. Choose h=eta/2 (<=1/2), so sin h<eta. By (8),(10) and the Gaussian integral bound from sin(|theta|/2)>=|theta|/pi, the last integral is <=C P(m)/sqrt(m). Apply (2) and Stirling to obtain

    a_m <= C'/(1-delta) exp(-m) P(m),

proving the first part of Theorem A. This short-arc positivity step does not require the stronger delta threshold for a full relative asymptotic.

If delta<1-1/sqrt(2), choose h=pi/4 in (8). Rotating by pi/2 preserves the integrand O_c(z) exp(-i m theta) because m=2c+1 mod 4. Cauchy's coefficient formula gives

    [z^m]O_c = 4/(2pi m^m) integral_(-pi/4)^(pi/4)
                          O_c(me^(i theta)) e^(-i m theta) dtheta.

Insert O_c(z)=(P(z)-P(-z))/2+o(P(m)m^(-A)). By (10), P(-z) is exponentially small relative to P(m) throughout this arc, and P(z) is exponentially small outside it. Thus

    [z^m]O_c = 2 [z^m]P + o(P(m)m^(-m-A)).               (11)

For clarity the main coefficient is not too small to divide by: m^m [z^m]P/P(m)=Pr(N=m), N a sum of the independent Bernoulli(theta_i). Its mean differs from m by O(Q), and V=m-O(Q). Uniformly for |theta|<=m^(-2/5), Taylor expansion of log(1-theta_i+theta_i exp(i theta)) gives

    log E exp(i theta(N-m)) = i theta(E N-m)-V theta^2/2
                                   +O(m|theta|^3).

The remainder bound follows by differentiating each logarithm three times on |theta|<=1/4; its denominator has modulus >=cos(1/4), and each derivative is bounded by an absolute multiple of theta_i. Their sum is <=m. Therefore the central Fourier integral is (1+o(1))sqrt(2pi/m); outside it (10) gives an exponentially small integral. Hence Pr(N=m)=(1+o(1))/sqrt(2pi m), uniformly for Q<=C_0 log m. Equation (11) and (2) now prove (A), and also m! e_m(p)=(1+o(1))exp(-m)P(m).

## 5. Real phase and intermediate effective support (Theorem B)

For z=m real, factor the modulus of every 1+i t_i Z_i(D). Precisely, with

    theta_i=t_i/(sqrt(1+t_i^2)+t_i),  w_i=arctan(t_i)/m,

where D is an independent Bernoulli(theta_i) subset,

    Phi(i m,m)=prod_i(sqrt(1+t_i^2)+t_i) *
                                     E exp(i m sum_i w_i Z_i(D)).    (12)

Indeed an i outside D contributes modulus sqrt(1+t_i^2) and phase arctan(t_i) Z_i(D); an i inside D contributes the D weight t_i and no phase. Formula (12) also explains the exact source asinh prefactor. The conjugate expression handles either parity c in (1). From (2), positivity at m and Stirling,

    a_m <= C sqrt(m) exp(-D) |E exp(i m R)|, R=sum_i w_i Z_i(D).

Now t_i<=1, so theta_i>=t_i/3 and theta_i<=1/2. Every factor in (3) is nonnegative; applying 1-u<=exp(-u) gives the odd-support moment bound

    exp(-m(1-B_(K')-K' p_*)/3) <= exp(-(eta-o(1))m/3).

Since K'=O(Q+log m)=o(m), K' p_*=o(1), and w_i<=p_i, the moment comparison (6)-(7) holds with this new E_0 and K'. Compare the Taylor polynomials of exp(i m R) and exp(i m R*) up to degree K'-1. The real-argument remainder is <=(m|R|)^K'/K'!, by the integral Taylor formula along the real line. The error in the polynomials is <=exp(-(eta-o(1))m/3) sum_(k<K') m^k/k!=exp(-c_delta m+o(m)); K' log(em/K')=o(m). The two remainder bounds total at most

    2 (e sqrt(Q/K'))^K' + exp(-c_delta m+o(m)) <= m^(-10)+exp(-c_delta m+o(m))

for K'=2 ceil(64(Q+log m)), by K'! >=(K'/e)^K'. Finally the independent ternary characteristic function is the positive product

    E exp(i m R*) = prod_i [theta_i+(1-theta_i) cos(arctan t_i)]
                  <= exp(-Q/8).

Here 1-theta_i>=1/2, and 1-cos(arctan t)=1-1/sqrt(1+t^2)>=t^2/4 for 0<=t<=1. This proves (B). Notice no complex large-degree Fourier estimate is required in this regime.

## 6. Consequences and comparison with prior work

The A42 bound gives D>= (m^3/12) sum p_i^3 at the minimal-support optimizer (p_*<=1/m); hence a_m>=1 forces sum p_i^3=O(log m/m^3). By Cauchy-Schwarz, sum p_i^2<=sqrt(sum p_i^3), so Q=O(sqrt(m log m)). If a divergent sequence had a subsequence B_K<=delta<1, split it at Q=16 log m: Theorem A bounds the first part and Theorem B sends the second to zero (K'<=K eventually). This proves (C). The near-constant relation need not be a pair relation, and one cannot assume its prevalence from this theorem.

For PT_q use the quadratic character chi with chi(0)=0 and s(x,y)=chi(x-y); reversing all arcs is immaterial to equal parity. Weil's classical multiplicative character sum bound for a squarefree polynomial of degree k gives

    B_K <= (K-1)/sqrt(q)  (when K<=q),

since the polynomial prod_(x in U)(x-y) has distinct roots and is not a constant times a square. Thus for q>=m^2/(16 log m), Q=m^2/q<=16 log m and K/sqrt(q)=O(1/sqrt(log m)). The relative part of Theorem A applies and gives (D2). For m^(3/2)/sqrt(48 log m)<=q<m^2/(16 log m), Q>=16 log m and Q<=sqrt(48m log m); K'/sqrt(q)=O(m^(-1/4)(log m)^(3/4))=o(1), so (B) gives a_m=o(1). For m<=q<m^(3/2)/sqrt(48 log m), the source bound a_m<=sqrt(2pi m) exp(1/(12m)-D), with D=q(m/q-asinh(m/q))>=m^3/(12q^2)>=4 log m, gives o(1). If q<m there are no distinct successes. These three ranges prove the upper half of (D1); take prime powers q=3^(2j+1) arbitrarily large relative to m^2 for the matching lower half by (D2).

This also covers weighted deterministic hosts satisfying the stated profile bias conditions even without translation symmetry. It is not a claim about arbitrary weights on Paley tournaments or arbitrary quasirandom tournaments in the usual fixed-subgraph sense; the order K grows with m.

Relevant literature (checked 2026-12-13):
- Sikora–Kuc, A parity identity for tournaments and the inducibility of carousels, arXiv:2612.14000v1, Thm 1.1, Cor 3.2, Conj 9.1: generating identity and general Paley upper bound (https://arxiv.org/abs/2612.14000). The elementary source bound is not claimed new.
- Qilong Li and Yue Zhou, On induced subgraphs with degree parity conditions in Paley graphs and Paley tournaments, arXiv:2512.19312v1, Theorem 1.5: random-model relative asymptotics for even induced subdigraphs at r=o(q^(1/4)), r=omega(1), admissible r=0,1 mod 4 (https://arxiv.org/abs/2512.19312). (D2) extends the odd admissible range substantially, to m^2<=16 q log m, and also the forced odd-degree residue m=3 mod 4. Their self-dual GRS correspondence supplies an additional application for odd equal-parity subsets; no new coding-theoretic correspondence is asserted here. No matching stronger Paley range was found in the scoped search; independent priority review remains pending.
- Weil's standard character sum estimate, e.g. Lidl–Niederreiter, Finite Fields, Theorem 5.41; or the statement in Theorem 3.7 at https://people.cs.uchicago.edu/~laci/papers/span1.pdf. The use of Weil is classical, not a new character sum theorem.
- A42's finite optimizing reduction, A36's source reconstruction, A55's robust rank results, and A71's real Poisson phase method in this dossier are complementary. The new steps are exact Bernoulli ternary moment matching with diagonal-zero roots, low-degree/high-tail separation on a complex arc, nonnegative-Fourier short-arc coefficient smoothing, and the uniform Paley range combination.

## 7. Formal core and limits

ProfileBias140.lean (local git blob 1a31747da9e3ef31bb3ecd077095d74f469fd126, SHA256 170bb9537fe4f15b3a104101fdc3c6c6d9894ffc8d1d49ff2907f1d99f9aa967) checked with Lean 4.36.0-rc2 and --error=hasSorry. Five named axiom reports use only propext, Classical.choice, Quot.sound. It proves exact rational sign-power reduction away from even-multiplicity roots, the all-even product identity, independent Bernoulli factorization and matching even mixed moment. The analytic tail estimates, Fourier inversion, Weil application and source transfer are rigorous prose, not full formal verification. No external publication or two-identity verification is claimed, and no complete-original solution count changes. Remaining key question for #4915: convert (C)'s near-constant products into enough structural control or demonstrate why their rare presence alone cannot suffice.
