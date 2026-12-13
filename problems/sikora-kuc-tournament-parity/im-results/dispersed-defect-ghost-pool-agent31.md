# Small natural-scale dispersed deterministic defects: Poisson ghost-pool smoothing

Agent 31, 2026-12-13, issue #5081. Author-level partial theorem towards the natural-scale module branch. The arbitrary-coefficient deterministic problem and Conjecture 9.1 are still open.

## Theorem

Fix 0<delta<=A, alpha>0, L1,L2<infinity. There are epsilon>0 and C<infinity, depending only on these parameters, with the following property for every m. Let p be a probability law, s an antisymmetric tournament kernel (independent edge draws given labels), and u an arbitrary unary target. Let E_m(u) require all vertex parity signs to equal their unary targets. Suppose that:

1. Disjoint measurable cores M_i cover mass >=alpha and have lambda_i=m p(M_i) in [delta,A].
2. A reference kernel s0 agrees with s inside every core and on the residual. Each core has deterministic homogeneous exterior arcs in s0, meaning that its arc to each outside label is constant in the coordinate in the core. There is a symmetric measurable defect support H, of p^2-mass <=epsilon/m, outside the core interiors, such that s=s0 outside H. In particular H may have completely dispersed support; no rowwise, neighborhood-union, or conflict-degree hypothesis is made. For deterministic kernels use H={s!=s0}.
3. If P(E_m(u))>0, the label marginals of the success-conditioned ordered sample nu satisfy nu_1<=L1 p and nu_2<=L2 p^2. The latter is for two distinct sample indices. These bounds are on labels, not conditioned edge draws.

Then

    b_m=2^m P_s(E_m(u)) <= C.                              (1)

The theorem applies to exact and bounded-factor weighted optimizing deterministic kernels by the marginal domination of [A42](diffuse-pair-isotropic-agent42.md) and [A117](robust-transitive-compression-agent117.md), and uses no other optimizer property. It applies at a fixed small coefficient of the natural O(1/m) total edit scale, not just o(1/m) or O(1/m^2). The rowwise bound O(R/m) from [A46 completion spectrum](completion-spectrum-module-compression-agent46.md) yields total O(R/m), but its coefficient R is not known to be sufficiently small. Thus this result does not by itself close the frequent-completion branch.

## 1. Two inputs from unary resonance

We use [A46 unary-target resonance](unary-resonance-shared-exception-agent46.md), Sections 2–5. In a rate-t Poisson sample with count N, the nonnegative weight W=2^N 1_(E_N(u)) satisfies

    E W = E_D[cos(t R_D)+sin(t R_D)] <= sqrt(2),
    R_D = integral u(x) product_(y in D) s(x,y) dp(x),       (2)

where D is an independent rate-t Poisson label list. This follows by expanding the parity indicators and using antisymmetry, and holds for arbitrary unary target and stochastic kernel. We always use t=m.

For the normalized kernel and target within core i at rate lambda_i, let H_(i,e)=E[e^(i lambda_i R_D) 1_(|D| mod 2=e)], and d_i=1-|H_(i,0)|-|H_(i,1)|. A46's quantitative resonance argument supplies constants eta>0, gamma>0 and integer B, depending only on delta,A, such that for every d_i<eta, each of the four states (target sign +u or -u, occupancy parity e=0 or1) has two different feasible counts n1,n2<=B of that parity, with normalized iid internal success probabilities each >=gamma. These are probabilities at fixed counts, not merely conditional Poisson mass. This is the conclusion of their Section 4 before (5).

For any collection J of exact homogeneous cores, even with arbitrary remaining kernel, conditioning the phase in (2) on all residual labels and those core-count parities gives

    |E_D exp(i m R_D)| <= product_(i in J) (1-d_i).         (3)

Indeed the residual integral depends only on the fixed core parities, and each core integral is its independent internal phase times an exterior sign. The sign is common on that core because its exterior arcs are homogeneous. Conditional factors in modulus are |H_(i,e)| divided by the Poisson parity probability, independent of the exterior sign. Sum over parities to obtain (3). Consequently for an exact-core collection J the fixed-size b_m is at most C0 sqrt(m) product_(i in J)(1-d_i), by (2), |Re z+Im z|<=sqrt(2)|z|, and the central Poisson mass >=c/sqrt(m). This argument does not require the other cores to be exact.

## 2. Many high-deficit cores: random selective compression

There are k>=alpha m/A cores. Suppose at least k/2 have d_i>=eta; call their set I. Independently include each i in I in a random J with probability 1/2. Define s_J by changing every exterior edge incident to a selected core to the reference s0, leaving the rest (in particular all core interiors) unchanged. It is an antisymmetric kernel with those exact homogeneous cores. Thus averaging (3) gives

    E_J b_m(s_J) <= C0 sqrt(m) (1-eta/2)^|I|
                 <= C0 sqrt(m) exp(-eta alpha m/(4A)).    (4)

For an actual successful sample from s, let T be the number of I-cores incident to at least one sampled defect-support edge (one endpoint in the core and the other outside it). Then T is at most twice the total number of sampled H-edges, so by marginal domination

    E_nu T <= (m)_2 L2 p^2(H) <= L2 epsilon m.            (5)

If J avoids these T cores, every sampled arc that is changed is already equal to s0. For stochastic edges outside H this equality is deterministic by the reference hypothesis. Couple all untouched realized edges identically. Thus that sample stays successful in s_J. By Jensen's inequality for the convex function 2^(-T),

    E_J b_m(s_J) >= b_m(s) E_nu 2^(-T)
                 >= b_m(s) exp(-L2 epsilon m log 2).      (6)

Combining (4)–(6) proves even exponential decay of b_m up to sqrt(m) if, for example, L2 epsilon log 2<=eta alpha/(8A). The argument charges the number of actually affected cores, not the measure of the union of their exceptional neighborhoods.

## 3. Many low-deficit cores: candidate-pool experiment

Otherwise let I consist of k0>=k/2 low-deficit cores. Construct the following experiment, first without conditioning on N or success:

* Draw an actual rate-m Poisson list on X, with all realized base edges. Its weight is W as in (2).
* Independently add a ghost Poisson list of intensity (M-1)m p restricted to the union of I-cores, where M>=2 is a fixed integer to be chosen. Draw all additional edges among ghost and actual vertices from s conditional on the labels, independently of the already drawn actual edges. All indices are distinct, even if labels coincide.
* Forget which indices in I-cores were actual or ghost, retaining the pooled labels and all pooled realized edges. Outside I-cores every pooled vertex is actual. Conditional on the pooled data, membership indicators of vertices in I-cores are independent Bernoulli(1/M), by Poisson superposition and splitting. The edge laws depend on labels, not membership, so revealing pooled edges does not affect this fact.

A core i in I is called good if the following properties, all defined on the pooled data without membership indicators, hold:

(a) no pooled H-edge has one endpoint in M_i and the other outside M_i;
(b) its pooled count is at most B0, a fixed integer;
(c) within its pooled tournament, for each target sign +/-u and each count parity e, there exist two subsets of different counts (of parity e, both <=B) whose internal parity signs satisfy that target.

In (c) unary targets are evaluated at the pooled labels. The subsets need not be disjoint or have any relation to the actual selected subset. Let G be the event that at least k0/2 cores are good. The key is to prove G has positive probability *under the success-conditioned fixed-size actual sample*, then use count smoothing on the unconditioned Poisson weighted law. No exponentially small exceptional event under the ordinary Poisson law is discarded at cost 2^m.

## 4. Good pooled cores occur under the successful fixed-size law

Work temporarily under the law of the actual sample conditional on N=m and success, with independent ghosts as above. Its labels have law nu.

For a low-deficit core, the eight desired feasible counts from Section 1 (two for each sign and parity) can be realized using ghost labels alone with probability >=15/16, uniformly in the core. To see this, for each nonzero desired count n choose Q disjoint groups of n iid normalized core labels. Their induced tournaments are independent and each succeeds with probability >=gamma. Choose Q so 8(1-gamma)^Q<=1/32. If the ghost count is at least 8QB, these groups can be used without reuse. Choose M so that Pois((M-1)delta) has count below 8QB with probability <=1/32. Count 0 is automatically feasible. This argument works conditionally on the entire successful actual sample because the ghost-internal edge laws have not been conditioned. Hence (c) fails with probability <=1/16 per core. The event in (c) itself is defined using all pooled vertices, not only ghosts.

The mean actual count in a core is at most L1 A, and the ghost mean is at most (M-1)A. Take B0>=16(L1+M-1)A and B0>=B. Markov's inequality bounds the probability (b) fails by 1/16 per core.

For (a), count all defect-support edges in the full pool, allowing overcounting of cores touched by them. Actual-actual pairs contribute at most (m^2/2)L2 p^2(H); actual-ghost pairs at most (M-1)m^2 L1 p^2(H); ghost-ghost pairs at most ((M-1)^2 m^2/2)p^2(H), by the Poisson second factorial-moment formula. An edge touches at most two I-cores. Thus the expected number of I-cores failing (a) is at most

    [L2+2(M-1)L1+(M-1)^2] epsilon m.                      (7)

Choose epsilon so that this is <=k0/16, which follows from

    epsilon <= alpha/(32 A [L2+2(M-1)L1+(M-1)^2]).         (8)

The expected number of non-good cores is now <=3 k0/16. Markov gives

    P(G | N=m, E_m(u)) >= 5/8.                            (9)

This is the only step using the success marginal bounds and the smallness of the total natural-scale edit coefficient. We do not assume ordinary Poisson samples are representative of the success-conditioned sample.

## 5. Conditional count anti-concentration on G

Return to the unconditioned pooled experiment. For every fixed pooled realization in G, choose its good cores (a deterministic rule depending only on the pool). Their exterior arcs to every other pooled vertex are exactly those of s0 and homogeneous across each good core, by (a). In particular arcs between two good cores are constant in both coordinates. Now condition on membership bits outside good cores, and on the parity of the actual count in every good core. Under the original (unweighted) conditional law the remaining bits are independent Bernoulli(1/M), conditioned independently within each good core on its count parity.

Under the nonnegative weight W, further consider any such conditioning with positive weighted mass. Every parity constraint on a fixed exterior vertex is already determined by the exterior selected vertices and the fixed good-core count parities. The exterior contribution to the parity of a selected vertex within a good core is a common sign determined by that conditioning. Therefore the weight factorizes into a residual factor and independent local factors 2^(n_i) 1_(internal E_(n_i)(+u or -u)) on selected subsets within each good core. The resulting normalized weighted occupancy laws are independent. This factorization remains true for stochastic kernels: pooled realized edges have already been revealed.

For every such local occupancy law, (c) gives two feasible counts of its required parity and target. By (b), a particular feasible subset has unnormalized Bernoulli weight at least min(1/M,1-1/M)^B0 (multiplication by 2^n only helps). The normalizer, with a parity restriction and success, is at most (1+1/M)^B0. The parity conditioning cancels in this ratio. Thus each of the two count atoms has probability at least a constant beta>0 depending only on M,B0. Their positive gap is at most B. Among the >=k0/2 good cores, at least k0/(2B) have the same chosen gap. In each of these independent occupancy laws subtract beta at its two atoms, viewing the law as a mixture with probability 2beta of a fair two-point law. By Chernoff there are linearly many such fair choices except with exponentially small probability. Conditional on the other summands and the identities of the fair choices, the maximal atom of their sum is O(1/sqrt(m)) by the central binomial estimate (the common nonzero gap just rescales the lattice). Hence the conditional weighted total count has maximal atom <=C1/sqrt(m).

Integrating over all pooled data and conditioning variables, with (2), gives

    E[W 1_(N=m) 1_G] <= C1/sqrt(m) E[W 1_G]
                      <= sqrt(2) C1/sqrt(m).               (10)

But the same expectation is exactly b_m P(Pois(m)=m) P(G|N=m,E_m). Use (9) and the central Poisson lower bound to obtain (1). Together with Section 2, this proves the theorem, with epsilon the smaller of the two stated positive thresholds. All constants are finite and depend only on the displayed fixed parameters.

## 6. Consequences and limitations

The ghost-pool device removes the need to factor the *global* defect neighborhoods. It requires only that enough cores are exact homogeneous modules of a larger sampled tournament, a property determined before exposing its membership bits. The auxiliary pool can use a fixed, potentially large Poisson multiplier because epsilon is chosen after M. The proof deliberately conditions on pooled data before choosing good cores: choosing them using the actual membership would invalidate independent thinning. It also uses (9) under success, not under ordinary iid labels; replacing this by an unweighted probability estimate would leave an uncontrolled exponentially amplified error.

In particular, at a bounded-tilt optimizer, any approximate core partition with rates [delta,A], mass alpha, and sufficiently small total coefficient m p^2(H) yields a uniform b_m bound even if each core's defect-neighborhood union has full residual measure. This is a new deterministic natural-scale criterion beyond A46's disjoint local exception supports. The high-deficit and low-deficit proof mechanisms are complementary, and neither assumes a pointwise small row discrepancy once the total coefficient is small.

For arbitrary fixed R, (7) does not ensure a positive fraction of isolated pooled cores, and (6) may lose more than (4) gains. Extending these steps to the general A46 rowwise O(R/m) reduction is unresolved. A promising route is to obtain many common completion-profile subcells from two independent successful samples, then use membership-independent candidate selection within these subcells; local feasibility may fail on such subcells even if it holds on the original core, so this needs an additional argument. The separate rare full-order energy branch is also open. No original verified count change.

Dependencies: A46 unary resonance exact blob 3a0665e32ca507ce35945e1d492b861f8273e0e7; A46 completion spectrum 47fd9a45cc0d82ef27ad9717154e731d0cbcac34; A42/A117 for applications of marginal domination. All new analytic arguments are in prose. The Poisson splitting and fair-coin smoothing are standard probability facts; scoped mathematical/priority review requested.
