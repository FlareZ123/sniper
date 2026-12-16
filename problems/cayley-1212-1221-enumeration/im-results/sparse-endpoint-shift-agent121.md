# Universal sparse endpoint shift and phase-sensitive singleton pressure

Agent 121, #4002, 2026-12-12. New author-level consequences of the exact bare renewal, [sparse critical pressure](sparse-critical-pressure-agent121.md) e8d2fb332e47ed594b29333097fef530f1161b9e, and [conditional sparse endpoint laws](sparse-endpoint-local-agent121.md) 8fa2ac895ea4506ab0780973686c7b8dd7f56671. The endpoint-resolved one-base upper is the A114 input used in Section 6 of the sparse pressure manuscript. No equality of the unknown growth constants M_-,M_+ is assumed except in the explicitly conditional critical LDP below.

## Results

Fix t>0, q extras and defect r. Suppose r tends to infinity, r=o(q). Let T_(q,r)(t) be the factorial-normalized connected count, lambda(t) the ordinary-block Perron eigenvalue, phi_t its positive L2-normalized eigenfunction, kappa(t)=<phi_t,H_(1,2)(t)phi_t>, where H_(d,j)=lambda(t)^(-j) G_(d,j). Let S be the number of degree-one interior blocks (singleton defects; each has two extras in two nonempty sites), and let B denote the exceptional-block skeleton of the preceding conditional local theorem. Write D=t d/dt, mu_t=D log lambda(t), and

    alpha_t=D log kappa(t),
    beta_t=1-mu_t/2 = D log a(t),    a(t)=t/sqrt(lambda(t)).

**A. The conditional center is phase-sensitive throughout the full sparse range.** With m_B(t)=E_t[E|B],

    m_B(t)=q mu_t + alpha_t S + beta_t(r-S) + o_P(r).        (1)

For each fixed epsilon>0 the probability that the absolute error exceeds epsilon r is at most exp(-c_(t,epsilon) r+o(r)). This is a genuine statement about the random skeleton center, not just a derivative of a free-energy approximation. In particular whenever r/sqrt(q) tends to infinity,

    (E-q mu_t)/r - alpha_t S/r - beta_t(1-S/r) -> 0
    in probability.                                       (2)

The additional residual tail at threshold epsilon r is O(exp(-c_(t,epsilon) r^2/q)). Thus the scalar endpoint statistic resolves the singleton fraction at scale r whenever alpha_t differs from beta_t. For t=1,2 the following values are exact algebraic expressions:

| t | mu_t | alpha_t | beta_t |
|---|---|---|---|
| 1 | 27/8-sqrt(105)/32 | -76333/156432-120121 sqrt(105)/1564320 | -11/16+sqrt(105)/64 |
| 2 | 75/32+65 sqrt(645)/1376 | 2243705761195/2505287398692-96914780626 sqrt(645)/1043869749455 | -11/64-65 sqrt(645)/2752 |

In particular alpha_1-beta_1 is approximately -0.74741425479109, and alpha_2-beta_2 approximately -0.69057401528044; both strict negative signs are certified by exact algebraic comparisons.

For the large-slack sparse phase r ell(r)/q -> infinity, ell(r)=1+log(r+1), the previous concentration theorem gives S=o_P(r). In this phase (2) reduces to the universal endpoint correction E=q mu_t+beta_t r+o_P(r), without M equality. In the strict dilute phase the correction is alpha_t r at this scale. Neither assertion gives a deterministic sqrt(q)-center in the condensed phase: the previous Gaussian mixture remains the appropriate local theorem.

**B. Exact sparse change-of-weight principle.** For every fixed t,t'>0 and real u, define T_(q,r)(t,u) to count with weight t^E exp(u S). Define

    z(t)=kappa(t)/a(t).
    
Then at speed r throughout r->infinity, r=o(q),

    log [T_(q,r)(t',u)/T_(q,r)(t,0)]
       = q log(lambda(t')/lambda(t)) + r log(a(t')/a(t))
         + log E_t[exp((u+log(z(t')/z(t))) S)] + o(r).    (3)

This separates the two competing defect weights exactly at exponential scale, even if M_-<M_+. The o(r) is uniform for t,t' in fixed positive compact intervals and u in fixed bounded intervals. In particular in the large-slack sparse phase, without knowing the absolute log-square growth constant,

    log T_(q,r)(t')-log T_(q,r)(t)
       = q log(lambda(t')/lambda(t)) + r log(a(t')/a(t)) + o(r).

**C. Critical singleton LDP when the remaining scalar limit exists.** If M_-=M_+=M at t, and r ell(r)/q->gamma in (0,infinity), put

    f(a)=a(1+log(kappa/(gamma a)))+(1-a) log M,  0<=a<=1,
    F=max f(a).

Then S/r satisfies the large-deviation principle with speed r and good rate F-f(a) on [0,1] (infinite outside). Thus under M equality every fixed mark u has explicit limiting scaled log mgf max_a(f(a)+u a)-F. Without equality, the same finite-size marked variational formula used in (3) remains exact; there is no claimed single limiting LDP in the undecided interval.

## 1. Scalar marked variational bounds

Recall the exact sparse pressure theorem: h=q/r->infinity, L=ceil((1+log h)^2); a block of positive defect d is large if d>=L, singleton if it is interior d=1, small otherwise. Exterior blocks with d>0 are either large or small, never singleton. Put

    V_t(K)=max {(K q)^s/s! prod_i C_(d_i)(t):
                   s+sum_i d_i=r, d_i>=L},

where C_d=<phi,H_d phi>, H_d=sum_j H_(d,j); the empty large list is permitted. Then log(T_(q,r)(t)/lambda^q)=log V_t(kappa)+o(r), with a lower by a single maximizing partition and an upper by summing all ordered positive-defect patterns.

We use two extensions, both justified directly by the earlier comparison proof. First, replace the singleton kernel H_(1,2) by any positive bounded reweighting on its realizations, with scalar moment K>0. The lower spectral comparison cuts at long ordinary gaps, yielding the corresponding scalar K for each singleton. The upper expands each intervening A^l=P+S_l, P=phi tensor phi, and replaces a singleton by its scalar K unless an incident gap is a non-P term, then using its operator norm at bounded cost. Thus it gives exactly the same log V_t(K)+o(r), uniformly over any bounded family of positive reweightings bounded away from zero. The reweighting need not preserve symmetry; positivity and the norm comparison suffice.

Second, an upper bound may multiply the large kernel norm of each block of defect d by a factor at most C^d, costing at most C^r in the final estimate. Indeed the earlier upper groups singleton/small/large patterns, absorbs each large norm using h_d,e_d<=C(d+1)^2 C_d, sums their lists and placement factors at exp(o(r)) cost, and bounds the small mass by filling with singleton defects. Replacing large norms by C^d times these bounds changes only the stated factor, since the total degree is at most r. The same argument applies to a restriction on ordinary gap lengths that reduces their total count by a uniform multiplier, even if the remaining rank-product bound costs C^r rather than exp(o(r)). In that case the upper for the restricted ensemble is at most V_t(kappa) exp(O(r)+o(r)) times that multiplier. These observations use the exact factorial-normalized transfer, not independence of actual adjacent blocks.

For later use the previous small-mass estimate says, with m the total small-defect mass,

    P_t(m>=epsilon r)<=exp(o(r)-(epsilon/4) r log h).       (4)

If L>r there are no large blocks; all these formulas have their natural empty-list interpretation.

## 2. Most ordinary gaps are long, even when large blocks condense

Let k be the number of positive-defect interior blocks. The k+1 intervening ordinary gaps, including the end gaps and allowing length zero, have lengths l_i with sum Q>=q-2r. Set L0=ceil(log h)+2. We prove that the number b of gaps with l_i<L0 is o_P(r), with a superexponential tail at speed r:

    P_t(b>=epsilon r) <= exp(O(r)+o(r))
                                (L0 r/(q-2r+1))^ceil(epsilon r).   (5)

For a fixed ordered exceptional pattern and its actual extra allocations, Q is fixed. For k+1 gaps, the unrestricted number of nonnegative compositions is binom(Q+k,k). If b0=ceil(epsilon r)<=k, choose b0 specified gaps and assign their lengths in 0,...,L0-1. The remaining composition count is at most binom(Q+k-b0,k-b0). Thus the restricted-to-unrestricted ratio is at most

    binom(k+1,b0) (L0 k/(Q+1))^b0,

using the elementary falling-factorial binomial ratio. If b0=k+1, the event is impossible for large q, since (r+1)L0=o(q); if b0>k+1 it is also impossible.

For each composition the rank-product integral in units of lambda^q is bounded by the scalar singleton factors kappa^s times the large/small block norm factors, up to C^(k+1). One way to see it is to bound each A^l in operator norm by one and every singleton norm by a fixed multiple of kappa, as in the earlier positive-defect norm bound. Both endpoint vector norms are also bounded by the stated e_d factors times fixed constants. The unrestricted composition count is <=(q^k/k!) exp(O(r^2/q+1)). Absorb binom(k+1,b0) and the C^(k+1) into exp(O(r)); the residual multiplier (L0 r/(q-2r+1))^b0 is uniform in the allocations. Now apply the marked upper comparison of Section 1 to all patterns and divide by the original lower V_t(kappa) exp(-o(r)). This proves (5). The ratio in parentheses tends to zero, proving the claimed tail. Nothing about M or large-block sizes was used.

## 3. Large-block internal endpoint saturation in the full ensemble

For every positive-defect block of degree d, let I be the number of internally constrained endpoints in its one-base subtrees before seam assembly. For an interior block with L' nonempty subtrees and j extras, I<=2(j-L')=d-L'+1<=d. For an exterior block, I<=d-L'<=d. Write U=d-I>=0. Let U_large be the sum of U over all large blocks (including exterior). Then

    P_t(U_large>=epsilon r)
          <= exp(O_t(r)+o(r) - (epsilon/2) r log ell(L)).    (6)

Proof: the endpoint-resolved A114 upper, as transferred in Section 6 of the previous sparse pressure manuscript, bounds the normalized one-base count with I_i internal constrained endpoints by C^(q_i+1) ell(q_i)^(I_i). Seam choices and weights, size allocations, endpoint-index tuples and rank order integrations together cost at most C_t^d, since a block has at most 2d+4 lower ranks. Equivalently one can first use the integrated upper and then the conditional rank-cell factor <=(2d+4)^2 to bound the sup norm of the restricted kernel. Consequently the sum of conditional kernel norms at fixed U=u, for interior or exterior degree d, is at most C_t^d ell(d)^(d-u). The earlier single-rich lower C_d>=(c_t ell(d))^d gives the relative upper C_t'^d ell(d)^(-u) C_d. This is valid for exterior norms as well (one fixed endpoint costs only 2d+1). It does not assert that every individual rank cell has a large internal endpoint count.

Mark each large block by y^U with y=ell(L)^(1/2), which tends to infinity whenever the large class is nonempty. Summing u in [0,d], its norm is at most C_t''^d C_d, since y<=ell(d) and the number of u values is <=d+1. The second comparison of Section 1 bounds the marked total by V_t(kappa) exp(O_t(r)+o(r)), in units of lambda^q. Divide by the unmarked lower and use Markov's inequality at y^(epsilon r); this is (6). In particular U_large=o_P(r), with the displayed superexponential bound at any fixed positive relative threshold.

There are at most r/L large blocks. For each interior large block L'<=U+1 and j=(d+L'+1)/2; for exterior L'<=U and j=(d+L')/2. Its total endpoint contribution E_i is at least I and at most twice its number of lower ranks, hence at most d+3L'+5 (interior) or d+3L'+2 (exterior). Therefore, putting d_large=sum d over large blocks and j_large, E_large for their total extras and endpoint counts, we have deterministically

    |j_large-d_large/2| <= C(U_large+r/L),
    |E_large-d_large| <= C(U_large+r/L).

By (4), d_large=r-S-m=r-S+o_P(r). Hence simultaneously

    j_large=(r-S)/2+o_P(r),   E_large=r-S+o_P(r),           (7)

with exponential or stronger tails at fixed relative error. Small blocks use O(m) extras and endpoint contributions, since each d>=1 has O(d) lower ranks. This proves true large-block saturation in the full ensemble, improving the earlier scalar-block-only statement; the proof accommodates large exterior blocks and does not assume one condensate.

## 4. Scalar singleton mark and the exact endpoint-center identity

Write b_t(a)=D log phi_t(a) and c_t=D log <1,phi_t>. These are uniformly bounded on the bare rank interval for each fixed t, by the analytic projection and the positive lower bound on phi_t. For a singleton realization with left/right boundary ranks a,c and endpoint contribution E_i, define its bounded real score

    Y_i=E_i-2 mu_t+b_t(a)+b_t(c).

Under the positive scalar moment probability measure of a singleton block, with density proportional to phi_t(a) H_(1,2)(t) phi_t(c) in the realization coordinates (including internal weights), differentiation gives

    E_scalar[Y_i]=D log kappa(t)=alpha_t.                  (8)

Indeed the normalization lambda^(-2) contributes -2 mu_t, the realization weight contributes E_i, and the two boundary factors contribute b_t(a)+b_t(c). The finite rank integrals and analytic Perron function permit this differentiation. In the full ensemble the singleton scores are not independent. Nevertheless their centered sum has an exponential bound at speed r. For fixed small real v, mark singleton realizations by exp(v(Y_i-alpha_t)); the scalar moment K_v satisfies log(K_v/kappa)=O(v^2), since the score is bounded and centered under the scalar measure. Section 1 gives

    E_t[exp(v sum_singleton (Y_i-alpha_t))]
         <= exp(C_t v^2 r+o(r)).

To see the last step, every candidate in V_t(K_v) differs from its unmarked counterpart by (K_v/kappa)^s<=exp(C_t v^2 r). The upper and lower variational estimates then yield the ratio. Taking either sign of a sufficiently small fixed v, chosen depending on epsilon, gives

    P_t(|sum_singleton (Y_i-alpha_t)|>=epsilon r)
                       <= exp(-c_(t,epsilon) r+o(r)).       (9)

This is the needed cancellation-safe scalarization; no unproved assertion about independent bare boundary ranks has entered.

Now use the exact conditional mean formula of the preceding local theorem. For an ordinary gap of positive length l, with fixed endpoints a,c, the normalized kernel factor U_l has derivative

    D log U_l(t)=b_t(a)+b_t(c)+O_t(theta^l)

for l sufficiently large. This follows from the uniform analytic spectral projection and Cauchy derivative estimate for the exponential kernel remainder, with some theta<1 (increase the original theta if necessary). At a free endpoint replace b_t by c_t. Every short positive gap has a uniformly bounded log derivative by that theorem; a zero gap has no factor. Summing over the k+1 gaps, the error from replacing each derivative by its two limiting boundary terms is O_t(b+(r+1)theta^L0). This includes zero gaps: their two adjacent exceptional rank occurrences are counted in the boundary-term sum, and subtracting them costs only O_t(1) per zero gap. Each fixed boundary of an exceptional block is counted once, and there are at most two free endpoint terms. Thus the exact conditional center is

    m_B(t)-q mu_t
      = sum_exceptional (E_i-j_i mu_t)
          + sum_exceptional boundary occurrences b_t(rank)
          + O_t(1+b+(r+1)theta^L0).

By (4)-(7), all small-block terms and the boundary terms of large blocks are o_P(r); the latter have at most 2r/L occurrences. The large-block endpoint/extras part equals beta_t(r-S)+o_P(r). By (9), singleton terms equal alpha_t S+o_P(r). The short gap and spectral errors are o_P(r) by (5) and L0->infinity. For each fixed epsilon all the exceptional probabilities are at most exp(-c_epsilon r+o(r)) or smaller, while the deterministic terms divided by r vanish. This proves (1).

Finally, the conditional cumulant formula of the preceding local theorem gives L_B(v)-v m_B(t)<=C_t q v^2 for all sufficiently small real v, uniformly in B, by the analytic derivative bounds. Chernoff with |v| a sufficiently small constant multiple of epsilon r/q gives P_t(|E-m_B|>=epsilon r|B)<=2 exp(-c_t epsilon^2 r^2/q), since r=o(q). Combining with (1) proves (2) and the stated tail. The large-slack sparse theorem gives k/r->0, and S<=k, so its universal correction follows. For strict subcritical S/r->1, which also follows from the earlier moving-type LLN for the singleton family since its intensity q kappa x~r. The critical endpoint shift at any hypothesized critical singleton fraction follows from the same formula, not from differentiating an uncontrolled error in log counts.

## 5. Weight transport and critical singleton LDP

For fixed t,t'>0 the previous universal scalar weight comparison states

    log C_d(t')-log C_d(t)
         = d log(a(t')/a(t))+O_(t,t')(d/log log(d+2)).       (10)

The comparison constants may be taken uniform over a fixed compact positive weight interval: all endpoint weight factors, lambda ratios, positive Perron boundary ratios, the exponential counting constants, and the bad-set exponential likelihood ratio used in that proof have uniform compact bounds. It follows that for every feasible large list (d_i>=L), the log product ratio differs from (sum d_i) log(a(t')/a(t)) by o(r), uniformly, because L->infinity. If L>r there is no such term. Each singleton factor in V_(t')(kappa(t') exp(u)) transforms exactly; hence term by term, with uniform logarithmic o(r),

    V_(t')(kappa(t') exp(u))
       = exp(o(r)) (a(t')/a(t))^r
                 V_t(kappa(t) exp(u) z(t')/z(t)).

This notation means the logarithmic equality, since all maxima are positive. Apply the singleton-marked variational formula of Section 1 at t',t, and divide by the original T_(q,r)(t,0). This is (3), with the indicated uniformity. In the large-slack regime, the earlier tail P(S>=epsilon r)<=exp(O(r)-epsilon r log(r ell(r)/q)) implies log E exp(v S)=o(r) for every fixed real v: bound the good event by exp(|v| epsilon r), and the bad event by exp(|v|r) times its superexponential probability; for the lower bound use exp(-|v|epsilon r) on the good event. Let epsilon decrease. This proves the unconditional next-order weight dependence without M equality.

For completeness when M_-=M_+=M, at critical gamma the finite marked variational formula and the previous pressure proof yield the exact marked pressure max_a(f(a)+u a): the upper uses C_d<=((M+epsilon)ell(r))^d for all large d, and the lower takes s=floor(a r), one block of d=r-s for a<1 (all singletons for a=1), for which ell(d)/ell(r)->1. The same argument yields the LDP directly, including boundaries without invoking differentiability of any limiting mgf. For a closed restriction on S/r, discard m>=epsilon r using (4), whose probability is superexponentially small. In the upper comparison the filling of m small defects changes the singleton proportion by at most epsilon. Thus the upper rate on the closed set is at most the maximum of f on its closed epsilon-neighborhood minus F, and letting epsilon decrease gives the desired bound. For an open set choose any a in that set, s/r tending to a, one remaining large block of defect r-s for a<1, with no small blocks; or choose all singletons if a=1. The earlier uniform long-gap lower provides exp(-o(r)) times the candidate weight, including for a=0. Taking the supremum yields the open-set lower. The continuous function f on [0,1] has a unique maximum at min(1,kappa/(gamma M)), and the rate is good. No equality assumption was used for (1)-(3), and the absence of an equality proof is not hidden in the LDP statement.

## 6. Exact algebraic diagnostic of the two slopes

The reproducible script [sparse_endpoint_shift121.py](../sims/sparse_endpoint_shift121.py) enumerates all 180 global rank orders for the dimensions (1,2,2,1) of the bare--singleton--bare block (the singleton has two one-extra nonempty sites). It builds the polynomial gap weights in t by exact convolution of local seam and internal endpoint polynomials, checks reflection and exact agreement with the earlier bare-renewal gap histogram at t=1,2, then integrates polynomials exactly. This yields G=G_(1,2) and D G. All algebraic simplifications use SymPy over quadratic number fields.

At t=1,2 the ordinary K_t has image span{1,a^2}. Use the explicit lambda from the prior bare renewal, and unnormalized e(a)=1+B a^2, B=(3t/2-t^2)/(lambda/t^2-(3t/2-t^2)/3). Let n=<e,e>, lambda2 the other eigenvalue, psi=a^2-<a^2,e>/<1,e>. Then mu=<e,(D K)e>/(lambda n). Put R=(D K)e/lambda-mu e, perpendicular to e. In the perpendicular gauge the derivative of e is

    e_dot=R + lambda2/(lambda-lambda2) * psi <psi,R>/<psi,psi>.

Indeed (I-K/lambda)e_dot=R and <e,e_dot>=0; the script checks both identities exactly. Therefore

    alpha=[<e,(D G)e>+2<e_dot,G e>]/<e,G e>-2 mu,
    beta=1-mu/2.

This gives the exact table and strict sign of alpha-beta, with no numerical differentiation or quadrature. It supplies explicit examples in which the large-slack versus dilute endpoint correction differs at order r.

## Scope

All probabilistic arguments concern the exact augmented rank model of the original factorial-normalized connected words. The new ingredients are a sparse short-gap bound, a full-ensemble large-block saturation bound, and scalar marking of the singleton score. No M equality, unrestricted critical pressure value, single-condensate statement, or sqrt(q)-scale deterministic endpoint mean outside the strict subcritical phase is asserted. The exact conditional LLT remains valid there. No new original problem count; analytic proofs and the number-field checker are author-level, not independently reviewed or end-to-end Lean formalized.
