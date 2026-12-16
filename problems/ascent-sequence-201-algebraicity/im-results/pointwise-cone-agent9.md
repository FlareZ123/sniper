# Pointwise marked asymptotics by regenerative cone bridges

Agent 9, 3 December 2026. **New companion theorem; independent review and external priority pending.** This strengthens the [marked cone-tail theorem](marked-cone-agent9.md), blob f15ffc4cad8131643f485fec3a96ea671cb434a7, from a summed coefficient tail to a pointwise asymptotic for every strictly interior pair of positive marks, including irrational cone exponents. It uses no numerical fit and does not require a published local limit theorem for Markov-modulated walks in cones. The only cone-specific external inputs are the ordinary i.i.d. spatial walk survival and meander theorems already used in that paper.

## 1. Statement

Let Z_n(w,v)=sum w^M v^A over length-n 201-avoiding strict-ascent sequences. Set p=wv, let u>0 solve p=u^3(u+2)^2/(u^2+3u+1), write D=u^2+3u+1, and suppose v<u^2(u+2)^2 (strict interior). Define

    lambda=(u+1)D,
    x*=D/[u(u+2)], y*=wD/u,
    theta=arccos(sqrt((u+2)/(4(u+1)))), beta=pi/theta.

Then for some finite C(w,v)>0,

    Z_n(w,v) ~ C(w,v) lambda^n n^(-1-beta).

If C_tail is the constant in the previously proved critical coefficient tail, C=beta C_tail. The theorem is for fixed marks, not uniform as marks approach the phase transition. In particular it establishes the entire continuously varying interior critical exponent pointwise; beta lies strictly between 3 and 4.

Under the normalized weighted measure, the final shifted generating-tree coordinates (i,h)=(k-1,A-M) and the last-letter state converge jointly to a probability measure with exponential tails. The all-zero word has vanishing probability. With the notation below the limiting mass at endpoint (b,s') is proportional to

    (x*)^(-b_1) (y*)^(-b_2) pi_(s') C_rev(b,s')/H_(s').

Here pi is the positive stationary distribution of the tilted internal two-state chain, H its Perron right eigenvector, and C_rev is the reverse-chain survival constant defined in Section 3 (zero allowed for an inaccessible endpoint). Convergence holds in total variation and for exponential moments in every strictly smaller positive rectangle of terminal marks. At w=v=1 this agrees with the exact algebraic PGFs in [endpoint law](endpoint-law-agent9.md); here no algebraicity is assumed.

## 2. Regeneration, covariance and ordinary local limit

Use the exact two-state transition list and constrained Perron tilt of [joint marked growth](joint-marks-agent9.md). After the first 1 following initial zeros, we start from coordinate (0,0) in state M. Let J_n be the internal state and X_n the spatial position in the unrestricted tilted Markov additive chain. If an edge e from s to s' has displacement delta and original weight g(e), its transition probability is

    P(e)=g(e) (x*)^(delta_1) (y*)^(delta_2) H_(s')/[lambda H_s].

The internal transition matrix P obtained by summing these probabilities is strictly positive; let pi be its stationary law. Define the reversed unrestricted chain by taking each original edge from s to s' to a reverse edge from s' to s of displacement -delta and probability pi_s P(e)/pi_(s'). This is stochastic by stationarity; the probability of a reversed finite path differs from the original by the ratio of stationary endpoint weights. Let K denote the nonnegative lattice quadrant, and kill a path when an integer-time position first leaves K. Reversal preserves the event of legality, including every intermediate position.

First-return blocks from L to L have the independent identical distribution established in the cone-tail theorem. Their distribution is exactly their critically tilted word weight: Perron-vector factors cancel at both ends. Write (Y_j,T_j) for the displacement and duration of the jth block, and let mu=E T_j. In addition to T_j, both |Y_j| and the sum of absolute magnitudes of all spatial steps in that block have a finite exponential moment. To see the last assertion directly, perturb every step weight by exp(eta |delta|_1) and its duration by exp(eta); for sufficiently small eta, the geometric displacement series and the geometric run of M-state self-transitions still converge strictly, since their inequalities at eta=0 are strict. The initial segment from M to the first L has the same exponential-moment property, including its length. The reversed L-return law is exactly ( -Y_j,T_j) with the internal path reversed; the stationary factors telescope. The reverse initial M-to-L segment also has exponential moments, by the same finite-state geometric-return argument.

The spatial block increments have mean zero, nonsingular covariance Sigma_B from the cone theorem, and support containing zero and all four signed unit vectors. Each complete block is legal if and only if both its endpoints are in K (proved from monotonicity within the block in that theorem), also after reversal. The time-unit Brownian covariance is

    Gamma=Sigma_B/mu.

Indeed, the ordinary i.i.d. functional CLT for spatial increments, the uniform renewal law of large numbers for the number of completed blocks, and negligible maximal partial-block displacement divided by sqrt(n) give the functional CLT for X_[nt]/sqrt(n) in either starting state. The partial-block assertion follows from the exponential moment and a union bound over at most n+1 blocks (each duration is at least 1). The inverse time change converges uniformly to t/mu by the strong law for positive durations; independence of spatial increments and durations within a block is not required. The initial M segment is negligible as well. Translation by a deterministic starting position just translates the limit. The same proof applies to the reversed chain.

We also need the ordinary local CLT including the internal state. For z in Z^2, uniformly over z and the two initial and terminal states,

    P_{0,s}(X_n=z,J_n=s')
       = pi_(s') n^(-1) g_Gamma(z/sqrt(n)) + o(n^(-1)),           (1)

where g_Gamma is the centered two-dimensional Gaussian density of covariance Gamma. Here is a direct proof. Let P(theta) be the Fourier matrix with entries sum_e P(e) exp(i theta dot delta), and theta in [-pi,pi]^2. All entries are analytic in a complex neighborhood of zero by exponential moments. At zero its simple eigenvalue 1 has spectral projection with rows pi, and the other eigenvalue has modulus less than 1. Analytic perturbation gives the simple branch ell(theta)=1+i d dot theta+quadratic+O(|theta|^3). The functional CLT above, applied to the characteristic function from either state and to theta/sqrt(n), identifies d=0 and the quadratic coefficient as -theta^T Gamma theta/2. Alternatively the zero drift is the stationarity condition of the marked Perron minimizer. To justify identification of d from convergence, a nonzero d would make the characteristic functions at theta/sqrt(n) oscillate without a limit for a generic fixed theta; since the CLT holds, d=0. The Gaussian limit then identifies the quadratic form. Nonsingularity gives a bound |ell(theta)|<=exp(-c|theta|^2) for small real theta.

Away from zero on the torus the spectral radius is strictly less than 1: from either state take a one-step zero displacement to L, then choose two-step L-to-L paths of total displacement zero or any of the four signed unit vectors. Zero and -e_1 can be taken via lower steps with zero padding; +e_1 is a record of increment 1 then a lower step with d=0; +e_2 is a return to the maximum then a lower step with d=0; -e_2 is a record of increment 2 then a lower step with d=2. These are unrestricted paths, all with positive probability. The resulting phases cannot all agree unless theta=0 modulo 2pi, so every row's L entry of P(theta)^3 has strictly smaller modulus than the corresponding entry of P(0)^3. All other entries are at most their nonnegative counterparts. The maximum row-sum norm of the modulus of P(theta)^3 is strictly below 1; compactness gives a uniform strict bound away from zero. Fourier inversion now proves (1): in a fixed small neighborhood use theta=zeta/sqrt(n), the simple spectral projection and Gaussian domination; outside it the integral is exponentially small. The error in the integral is uniform in the lattice endpoint because the Fourier phase has modulus one. In particular the unrestricted transition probability is at most C/n for all n>=1. The reversed-chain version follows also from the stationary ratio identity and the even Gaussian density. These arguments avoid any appeal to a cone local limit theorem for the Markov additive chain.

## 3. Transfer of survival and meander measures to ordinary time

Use the i.i.d. cone results of Denisov and Wachtel, Ann. Probab. 43 (2015) 992-1044, [arXiv:1110.1254v3](https://arxiv.org/abs/1110.1254), Theorems 1 and 3. After shifting the lattice by (1,1) and whitening the block covariance, their cone is a two-dimensional convex wedge with angle theta and harmonic degree beta. Its homogeneous harmonic function extends to a larger wedge, all required moments exist, and signed unit steps ensure the reachability condition for positivity at every shifted nonnegative lattice point. These statements also hold for the reversed spatial block law. The survival asymptotic for m complete blocks from a fixed lattice point a is c_B(a) m^(-beta/2), c_B(a)>0. Given survival, the spatial endpoint divided by sqrt(m) converges weakly to the cone Brownian meander endpoint law (a probability density proportional, in whitened coordinates, to u(z) exp(-|z|^2/2)). We use also the uniform bound

    P_a(block survival through m) <= C (1+|a|)^beta m^(-beta/2),

from Denisov-Wachtel, Ann. Inst. H. Poincare Probab. Statist. 60 (2024), 126-166, Theorem 3(a), as justified for this wedge in the cone-tail theorem. The same polynomial bound applies to the reverse. Only ordinary two-dimensional i.i.d. cone results are being cited. In particular no extension of a wedge-times-line harmonic function at its edge is assumed.

Let tau be the killing time of the original-time chain and Q be the probability measure of the Brownian meander endpoint at time 1 in covariance Gamma (obtained by rescaling the block meander by 1/sqrt(mu)). We claim that for every fixed a in K and state s,

    n^(beta/2) P_{a,s}(tau>n, X_n/sqrt(n) in .)
           => C_fwd(a,s) Q,                                    (2)

where C_fwd(a,L)=mu^(beta/2)c_B(a)>0. The limit constant for M will be specified by its first hitting segment. The reverse version has C_rev(a,s), and the same Q because the covariance is unchanged. The convergence in (2) is weak convergence of finite measures, including their total masses.

For starting state L, fix delta in (0,1/4) and take m_- and m_+ equal to n/mu minus and plus n^(1/2+delta), rounded down/up. Exponential Chernoff bounds for durations imply that the number of completed blocks by time n is between m_- and m_+ except on an event of probability O(exp(-c n^(2delta))). Indeed compare the duration sums at those two indices with n, using a Chernoff parameter of order n^(-1/2+delta). On this event, survival through m_+ complete blocks implies survival to time n, which implies survival through m_- complete blocks, since full-block endpoint legality implies legality of every internal step. The difference between the two block survival probabilities is o(n^(-beta/2)) by the fixed-start survival asymptotic. Thus the original survival event differs from survival through m_- blocks by o(n^(-beta/2)) in probability.

The original position at time n and the m_-th block endpoint differ by o(sqrt(n)) with exceptional probability exponentially small in a positive power of n. More explicitly, on the count event the difference is bounded by the maximum of the centered displacement partial sums over at most 2n^(1/2+delta)+O(1) future blocks plus the largest internal displacement of those blocks. For every fixed epsilon>0 the probability that the first maximum exceeds epsilon sqrt(n) is at most a polynomial times exp(-c_epsilon n^(1/2-delta)), by a two-coordinate exponential Chernoff bound and a union over partial sums (use a parameter of order n^(-delta)); the internal-displacement maximum is bounded similarly from its exponential moment. This uses unconditional increment bounds, so correlation with the duration-count event does not invalidate it. Comparing bounded Lipschitz test functions, and using the survival asymptotic to bound their modulus-of-continuity error, proves (2) from the i.i.d. meander theorem, since m_-/n -> 1/mu. The translation by (1,1) vanishes after scaling.

A bound uniform over starting locations follows even more simply. With m=floor(n/(2mu)), survival to time n implies survival through m blocks unless their total duration exceeds n. The latter is exponentially small uniformly in the initial location. Hence

    P_{a,L}(tau>n) <= C (1+|a|)^beta n^(-beta/2).                (3)

For starting M, decompose at the first L. If its hitting time exceeds n/2 the probability is exponentially small (strictly positive one-step internal switching probability). Otherwise apply (3) at the reached location and integrate the exponential-moment initial-segment law. This proves (3) also for starting M. For (2), truncate that segment's length and displacement at a fixed bound, apply (2) from its reached L state to each possible legal segment, then remove the truncation by (3) and exponential integrability. This gives

    C_fwd(a,M) = E_{a,M}[1_{first L reached legally} C_fwd(X_T,L)].

The reverse proof is identical. Some reverse M starts may not reach L legally, in which case C_rev=0 and the finite-measure limit is zero. No positivity is asserted there. All L starts have positive constants, and the forward M at (0,0) has positive constant since a zero-displacement lower transition reaches L legally. All these constants satisfy a polynomial bound C(1+|a|)^beta by (3).

## 4. A killed middle transition from the ordinary bridge limit

We now prove a middle-time estimate with both endpoints on the diffusive scale. Suppose a_n/sqrt(n)->a and b_n/sqrt(n)->b in the open quadrant and m_n/n->gamma>0. Let p_K^Gamma(gamma,a,b) be the killed Brownian heat kernel for covariance Gamma, with respect to ordinary area. Then

    n P_{a_n,s}(tau>m_n, X_{m_n}=b_n, J_{m_n}=s')
           -> pi_(s') p_K^Gamma(gamma,a,b).                     (4)

The convergence is uniform when the scaled endpoints belong to a fixed compact subset of the open quadrant and m_n/n tends to a fixed positive gamma. To prove this, first condition the unrestricted Markov additive chain on its terminal position and internal state. Its linearly interpolated spatial path, scaled by sqrt(n) on [0,gamma], converges in law to a Brownian bridge from a to b of covariance Gamma. Here is a derivation from Section 2. On any initial fraction strictly less than the full interval, the conditional Radon-Nikodym factor for the unconditioned path is the remaining unrestricted transition probability divided by the full unrestricted endpoint probability. By (1) the latter is asymptotic to a positive constant times n^(-1), and the former, uniformly in its starting position and state, is n^(-1) times the corresponding Gaussian density at the endpoint displacement with factor pi_(s'), plus o(n^(-1)). Thus the density ratio is uniformly bounded and converges, uniformly in the scaled position, to the Gaussian bridge density factor; the state cancels. The unrestricted functional CLT proves bridge convergence on that initial fraction. The reversed bridge has exactly the reversed-chain conditional law, by the stationary endpoint ratio. Repeating the argument for the reversed first two-thirds proves tightness on the final two-thirds of the original path. Together with tightness on the first two-thirds this gives tightness on the whole interval; finite-dimensional limits away from the terminal point already identify the Brownian bridge, with its fixed terminal value. One can equivalently parametrize all paths on [0,1] and multiply Brownian time by gamma.

The event that the spatial path stays in the closed quadrant is a continuity event for this bridge: with strictly positive endpoints, each one-dimensional coordinate bridge has a continuous distribution for its minimum at level zero (by the one-dimensional Gaussian bridge reflection formula), so the probability of a minimum exactly zero in either coordinate is zero. Discrete legality is equivalent to staying in the closed quadrant for the interpolated path, by convexity. Consequently the conditional legality probability tends to the Brownian bridge survival probability. Multiplying by the unrestricted local CLT gives (4), since this probability times the Gaussian transition density is precisely the killed Brownian heat kernel. The latter is continuous and strictly positive for interior endpoints: continuity follows from the same boundary-zero-probability argument as the endpoints vary; positivity follows for instance by the bridge having positive probability in a thin uniform neighborhood of the straight line joining interior endpoints. The claimed uniformity on compacts follows by contradiction and subsequence compactness, since the argument applies to every convergent sequence of scaled endpoints and the internal state set is finite.

## 5. Fixed endpoint killed local limit at ordinary time

Write K_n(a,s;b,s') for the killed transition probability. Split n into three consecutive lengths n_1,n_2,n_3, each n/3+O(1). The Markov property gives

    K_n(a,s;b,s')
      = sum_{z,j,w,l} K_(n_1)(a,s;z,j)
          K_(n_2)(z,j;w,l) K_(n_3)(w,l;b,s').

The last factor equals pi_(s')/pi_l times the corresponding reversed killed transition from (b,s') to (w,l). Apply (4) to the middle transition on compact interior scaled z,w; its terminal stationary factor pi_l cancels the inverse pi_l in that reversal. The two outside factors, summed over internal states and scaled by n^(beta/2), have finite-measure limits from (2) with common endpoint measure Q_(1/3), the distribution of Z/sqrt(3) for Z~Q, and scalar factors 3^(beta/2) C_fwd and 3^(beta/2) C_rev. Consequently on interior compacts the limit of n^(beta+1) times the sum is the integral of the Brownian killed heat kernel against these two measures, multiplied by pi_(s'). To justify passing from compacts to the entire quadrant, use the unrestricted C/n bound from (1) on the middle transition and the bounded stationary ratios. By (2), the scaled outside measures are tight and concentrate in the open quadrant (Q has an interior density), so their mass outside increasing compact interior sets is arbitrarily small. The middle heat kernel is also bounded by its unrestricted Gaussian density. This proves the full limit

    n^(beta+1) K_n(a,s;b,s')
       -> pi_(s') C_fwd(a,s) C_rev(b,s') I,                      (5)

    I = 3^beta integral p_K^Gamma(1/3,z,w) Q_(1/3)(dz) Q_(1/3)(dw),

with I strictly positive and finite. The same splitting using only (3), the unrestricted local bound, and reversal gives the uniform bound for all lattice a,b,

    K_n(a,s;b,s') <= C (1+|a|)^beta (1+|b|)^beta n^(-beta-1).    (6)

For the finitely many small n adjust C. Formula (5) includes zero limit constants for inaccessible endpoints. It is an ordinary-time local limit, proved without assuming a joint lattice theorem for the block duration and displacement or a local theorem in a higher-dimensional cone with a singular edge.

## 6. Enumeration and endpoint convergence

Every non-all-zero word has a unique initial segment of j-1 zeros then 1, for some j>=2, of weight wv=p and length j; the remaining n-j steps are the exact legal two-state paths starting at (0,0,M). Undoing the Perron tilt gives, with a0=(0,0),

    lambda^(-n) Z_n(w,v)
      = lambda^(-n)
        + p sum_{j=2}^n lambda^(-j)
            sum_{b in K,s'} (H_M/H_(s')) (x*)^(-b_1) (y*)^(-b_2)
                      K_(n-j)(a0,M;b,s').

For j<=n/2 the uniform estimate (6) makes the summand after multiplication by n^(beta+1) dominated by a summable product of the geometric j-factor, exponential endpoint factors (both tilts exceed 1), and a polynomial in |b|. For j>n/2, sum the endpoint probabilities using the bounded Perron ratio and endpoint inverse tilt <=1; the total is exponentially small. Thus dominated convergence and (5) give

    C(w,v)=p [sum_{j>=2} lambda^(-j)] H_M I C_fwd(a0,M)
             sum_{b,s'} (x*)^(-b_1) (y*)^(-b_2)
                         pi_(s') C_rev(b,s')/H_(s').

All sums are finite, and the constant is positive since C_fwd(a0,M)>0 and every L endpoint has positive reverse constant. This proves the exact pointwise asymptotic. Summing this asymptotic over n>=N immediately yields C_tail=C/beta, identifying it with the independently derived tail constant without further probabilistic assumptions.

Restrict the endpoint sum to any individual b,s' to obtain its limiting probability after dividing by C. The same exponential domination proves total variation and convergence against any extra positive terminal marks strictly below x*,y* (or bounded functions dominated by such products). In particular all polynomial moments of the two coordinates converge. This strengthens the previous logarithmic upper bound on the surplus to uniform exponential tightness throughout the strict interior.

## 7. Scope

This proof transfers i.i.d. cone survival and meander limits to an ordinary-time Markov additive local limit using explicit regenerative legality and elementary unrestricted bridge arguments. It establishes pointwise critical exponents for all positive interior marks, including the transcendental generic exponents in the preceding theorem, without introducing an unproved duration local limit. It does not cover the critical boundary y*=1, the positive-drift phase, moving marks, or a central limit theorem for the macroscopic maximum and ascent counts. The original enumeration and all previous companions remain separately reviewable. No distinct original-count increment.
