# Adjacent-pair ghost switches for arbitrary ordered features and growing flip rank

Agent 10, 2026-12-14 UTC, issue #5081. Author-level partial theorem towards Sikora–Kuc Conjecture 9.1. This is a new ordered deterministic subclass, not a resolution of the original unrestricted problem. It requires neither independent order coordinates and features nor homogeneous arcs from the ordered region to its residual. It allows linearly growing binary rank.

## 1. Statement

Let p be a probability law on a standard Borel label space and let s be a tournament kernel (independent stochastic arcs conditional on labels are allowed). Fix an arbitrary measurable unary incoming-parity target u(x) in F2. For an iid sample of size m, write E_m(u) for the event that every incoming-degree parity equals its target, and b_m=2^m Pr(E_m(u)). The target is held fixed when the sample count varies. The theorem applies at arbitrary m, and to equal parity at odd m by taking the constant u=(m-1)/2 mod 2.

Suppose a measurable region A of mass w is partitioned into q positive-mass parts A_i, each with a measurable total order whose normalized rank law is continuous uniform on [0,1]. On A, the reference tournament is transitive in each part (earlier beats later), with arbitrary deterministic constant orientations between distinct parts. The actual incoming binary adjacency on A is the reference adjacency plus

    beta(g(x),g(y)) mod 2, for distinct labels x,y,

where g:A -> F2^d is measurable and beta is any symmetric bilinear form. The order and g may be arbitrarily correlated. The actual cross interfaces A to A^c and the residual A^c are completely arbitrary deterministic or stochastic tournament kernels. No assumption on their profile rank, homogeneity, or noise is made.

Fix constants w0 in (0,1], gamma,rho>=0, Q>=0 such that a=w0-gamma>0 and

    (a/2) exp(-2 w0/a) > 2(1-w0+rho).                             (1)

Then there is C depending only on these constants such that, uniformly over m, over the target u, and over all such kernels with

    w>=w0,    q<=gamma*m+Q,    d<=rho*m,

one has b_m<=C.

In particular:

* A single transitive region with completely arbitrary interfaces suffices if its mass is bounded below by any w0>4 exp(2)/(1+4 exp(2)) (approximately 0.9673). This does not require the region to be a tournament module, nor any optimizer hypothesis.
* On the entire space, an arbitrary measurable order with an arbitrarily order-correlated symmetric bilinear graph flip of rank at most 0.03 m has uniformly bounded b_m. The feature dimension may grow linearly with m, and the feature distribution may be completely nonuniform. The same holds for any finite weighted host admitting such a representation of its blowup.
* There is a tradeoff between residual mass, number of independent ordered parts, and internal flip rank in (1). For example w0=1, gamma=0.1, rho=0.02 satisfies (1). These constants are sufficient, not claimed sharp.

A more general revealed-data criterion in Section 4 permits arbitrary ambient feature dimension and measures only the rank of the actual pair-difference syndromes. In particular it can be used even where a low-rank representation with a priori small dimension is unavailable.

## 2. Two inputs and conditional mass in the ordered region

We use the universal unary Poisson identity from [A46](unary-resonance-shared-exception-agent46.md), recalled here. In an actual rate-m Poisson list with count N, put W=2^N 1_{E_N(u)}. Expand the product of the parity indicators after multiplication by 2^N. For a selected subset of k factors, its internal arcs contribute the sign (-1)^(k(k-1)/2). Conditional on the complementary Poisson list D, integration of its selected labels contributes R_D^k, where

    R_D = integral (-1)^u(x) prod_{y in D} s_sign(x,y) dp(x),

and s_sign is the mean incoming edge sign in the stochastic case. The factorials split between the selected and complementary lists. The absolutely convergent selected series sums to cos(m R_D)+sin(m R_D). Consequently

    E W <= sqrt(2),    E[W 1_{N=m}]=b_m Pr(Pois(m)=m).            (2)

The fixed-size bound b_m<=C0 sqrt(m) follows for all probability laws and targets, without structural assumptions.

Let nu denote the actual ordered m-sample law conditioned on E_m(u) (the conclusion is immediate if its probability is zero). If b_m<1 the desired bound is immediate too. Otherwise, for any nonnegative measurable f, reweight p by f/int f dp, retaining the target and kernel. Applying the same universal fixed-size bound gives

    E_nu prod_{i=1}^m f(X_i)
       <= C0 sqrt(m) (int f dp)^m.                               (3)

Zero integrals follow by absolute continuity. This does not assume optimal weights. In particular for l, the actual number of sample labels in A^c, the ordinary iid Bernoulli Chernoff calculation with prefactor C0 sqrt(m) gives, for any fixed epsilon>0,

    Pr_nu(l>(1-w+epsilon)m) <= C0 sqrt(m) exp(-2 epsilon^2 m).

Indeed apply (3) to f=exp(t 1_{A^c}), minimize the resulting Chernoff bound, and use the standard Bernoulli relative entropy lower bound 2 epsilon^2. The bound is uniform in w, including w=1 by the deterministic zero residual count. Thus for all sufficiently large m depending only on epsilon, the event

    l<=(1-w+epsilon)m                                             (4)

has conditional probability at least 1/2.

The other input is [A116 affine-code concentration](affine-code-smoothing-agent116.md), Section 1: a uniform nonempty affine subspace of F2^h specified by a matrix of rank r, with surplus h-2r>=0, has every Hamming-weight atom at most 4/sqrt(h-2r+1). This theorem covers every affine translate, not merely a linear code. We use its exact surplus statement, not an independence approximation. It follows by shortening the dual at a maximizing defect set, finding two disjoint information sets in the remaining dual by vector-matroid base packing, then bounding its Fourier weight enumerator by max(|cos(t/2)|,|sin(t/2)|)^(h-2r). The cited manuscript provides the self-contained proof.

## 3. Pooled adjacent-pair switches, with legitimate membership reveals

Begin with an unconditioned actual rate-m Poisson list. Add independent ghost Poisson labels of intensity 2 m p restricted to A. Reveal the entire unmarked pool, the labels in A^c (all actual), and all realized arcs. Given this geometry, the actual/ghost membership bits of the labels in A are independent Bernoulli(1/3), by superposition. All stochastic edges were sampled conditional on labels independently of membership, so revealing them does not alter this law. Weighting by W multiplies an assignment with h selected core candidates by 2^h. Thus, conditional on any legitimate further reveals, the surviving successful assignments have equal W-weight: 2^h (1/3)^h(2/3)^(K-h)=(2/3)^K for a core pool of size K. This equality is why the ghost intensity is exactly twice the actual intensity.

In each part A_i, sort all its pooled labels by the reference order. Independently choose with equal probability one of the two matchings of consecutive positions,

    (1,2),(3,4),...     or     (2,3),(4,5),... .

Reveal the actual count parity in each part and the total feature XOR G=sum_{actual x in A} g(x). Reveal the XOR of the two membership bits in each paired position and the memberships of all unmatched positions. Reveal the full memberships of pairs with XOR one. A remaining even pair has exactly two possible assignments, 00 or 11.

Write n_i for the actual count in part i. Given the revealed parities, the incoming base parity at a selected label x in A_i equals its position among the selected labels in that part, counted from zero, plus the known sum over other parts of the quotient incoming arc bit times n_j mod 2. The symmetric bilinear flip contributes

    beta(g(x),G)+beta(g(x),g(x)),

since the self term is excluded. Its contribution is a known unary bit after revealing G. The contribution from the fixed residual labels is also known for each candidate, regardless of which other core labels are selected. Thus, subtracting these known bits from u(x), the core success test is exactly that each selected label in each part has its required adjusted color equal to its zero-based selected position mod 2. In particular the selected adjusted colors alternate, starting at zero.

For every even pair, the parity of the number of selected labels before the pair in that part is determined by the revealed singleton/odd-pair memberships. Every other even pair changes this number by zero mod 2; no unknown membership matters. Test whether both labels of the pair, if selected, have the two required successive adjusted colors. This is a function ONLY of the revealed data. If the test fails, reveal the pair membership; on any positive W-mass cell it must be 00. Keep every pair that passes as a switch. For any assignment of these remaining switch bits preserving G, the core count parities are already unchanged, and the selected labels within every part obey exactly the same core parity test. This includes the already fixed actual core labels, whose adjusted-color validity is independent of the switches. If such a fixed label fails its test, the cell has zero W-mass.

For each switch j with labels x,z, its feature syndrome is g(x)+g(z). Its residual syndrome has one coordinate for each fixed residual label y, equal to the XOR of the two incoming arc bits at y from x,z. These are all known from the pooled data. Put the feature and residual syndromes in one matrix V. Preserving the revealed G and imposing the parity constraints on every residual label are exactly an affine linear system

    V X=t,     X in F2^h,     N=N_fixed+2 wt(X),                    (5)

where h is the number of switches and N_fixed counts all labels with fixed actual membership, including the residual. The rank is at most l+d. No other constraints remain: the core parity constraints have already been checked using the same G and fixed part parities. On any positive-W cell, (5) is a nonempty affine space and the conditional W-law is uniform on it. This argument remains true for stochastic residual/interface arcs because all those realized bits are fixed before the membership reveals.

Crucially we did not reveal the successful sample, or choose pairs based on hidden actual memberships. The matching is chosen from the observed sorted pool; the parity and G reveals are explicitly legitimate conditioning variables. Actual success will be used only to estimate the chance of observing enough switches.

## 4. General visible rank-surplus criterion

For any constants sigma,eta>0, if under N=m,E_m(u) the above reveal yields a subset J of switches with

    |J|-2 rank(V_J)>=sigma*m

with probability at least eta, then b_m<=C(sigma,eta). Indeed the observer chooses a maximizing subset J using only V, reveals the switch bits outside J, and obtains a uniform nonempty affine code on J (conditional on positive W-mass). Its count atoms are at most 4/sqrt(sigma*m+1) by A116, using (5). The good event is measurable at the stage before those extra reveals. Integrate the conditional atom bound using (2):

    b_m Pr(Pois(m)=m) Pr(good | N=m,E_m(u))
        = E[W 1_{N=m} 1_good]
        <= 4 sqrt(2)/sqrt(sigma*m+1).

The central Poisson mass is bounded below by an absolute positive constant times m^(-1/2), proving the claim. This criterion does not require a fixed dimension bound on the ambient feature space: the actual column rank suffices, and one may use any subset of switches. A feature representation on the pooled core (independent of membership) can also be used: reveal the feature XOR for that representation and perform the same test. For a stochastic internal kernel without such a representation this last variant gives no automatic rank bound.

## 5. A linear supply of switches from the actual successful sample

Temporarily condition on N=m,E_m(u) and the successful actual sample T. The ghosts remain an independent Poisson process. In each A_i, consider ALL adjacent pairs of actual labels in its reference order. If T has k_i labels there, there are (k_i-1)_+ such edges. Let

    H=sum_i (k_i-1)_+ >= m-l-q.

Here H is a count of actual adjacent edges, not the number of switches; overlapping edges are allowed in this preliminary list. Conditional on T, for one such edge with rank gap g in the normalized order of part i, the probability of no ghost label between its endpoints is exp(-2m p(A_i) g). On that event the pair is consecutive in the FULL pooled order, and the random offset matching selects it with probability exactly 1/2. If it is selected it is a 11 even pair; it passes the adjusted-color test because the actual sample succeeds. Hence it is one of the switches in Section 3.

For each part, the sum of all these consecutive actual rank gaps is at most one. Across the H actual edges, the sum of their ghost exponents 2m p(A_i) g is at most 2m w. Let B be the number of actual-actual pairs selected by the pooled matchings. These pairs are disjoint, B<=m/2, and all are switches. By linearity of expectation and Jensen for exp(-x),

    E[B | T] >= (H/2) exp(-2mw/H), for H>0.                       (6)

No independence among the adjacency or matching events is needed. This calculation is the key new source of switch surplus. It does not demand that a transitive region has homogeneous residual arcs; these arbitrary arcs are precisely the residual syndrome coordinates in (5).

Choose epsilon>0 sufficiently small and kappa>0 such that, writing a'=w0-gamma-2epsilon>0,

    (a'/2) exp(-2w0/a') >= 2(1-w0+epsilon+rho)+3 kappa.

Existence follows from the strict condition (1). For all sufficiently large m, Q/m<=epsilon. Under (4), H/m>=w-gamma-2epsilon. The function x exp(-2w/x) is increasing in x>0 for fixed w, and (w-gamma-2epsilon) exp(-2w/(w-gamma-2epsilon)) is increasing in w>gamma+2epsilon. Thus (6) gives, uniformly under (4),

    E[B | T]/m >= 2(1-w0+epsilon+rho)+3 kappa.

Let t0=2(1-w0+epsilon+rho)+2 kappa. Since B/m<=1/2, this expectation implies Pr(B>=t0 m | T)>=kappa (indeed the lower bound is at least 2 kappa). On the event in question, h>=B and rank(V)<=l+d<=(1-w0+epsilon+rho)m. Therefore the full switch set has h-2 rank(V)>=2 kappa m. The rank surplus is visible in the legitimate reveal. Averaging over T satisfying (4), whose conditional probability is at least 1/2 for large m, yields positive probability at least kappa/2 of this visible surplus under N=m,E_m(u). Apply Section 4 with sigma=2 kappa and eta=kappa/2. The finitely bounded range of smaller m is absorbed by the universal fixed-size bound. This proves the theorem.

For a single transitive core, take gamma=rho=0 and Q=1. Condition (1) becomes (w0/2)e^-2>2(1-w0), equivalent to the claimed mass threshold. For the entire-space order-correlated flip take w0=1, gamma=0, Q=1 and rho=0.03, for which e^-2/2>0.06. The example gamma=0.1,rho=0.02 follows from 0.45 exp(-2/0.9)>0.04.

## 6. Conditional adjacent-count version and research implications

The proof provides a useful version not requiring a bound on q or any occupancy concentration. Suppose for some constants a>0, lambda>=0, eta>0 and rho>=0, under the successful fixed-size sample law there is probability at least eta of H>=a m and l<=lambda m, and d<=rho m. If

    (a/2) exp(-2 w/a)>2(lambda+rho)

with a fixed positive margin (uniform over the sequence), then (6) and Section 4 prove a uniform b_m bound. One may replace w by any upper bound. This is potentially applicable to many mesoscopic ordered parts when the actual successful sample supplies enough adjacent pairs, even if the partition has far more parts than m. If the pair-difference matrix has lower rank than l+d, the visible criterion is stronger still.

Unlike [A88 finite alphabet ordered decoder](ordered-decoder-agent88.md), the bound does not require an iid word of feature letters after sorting. Unlike A116's independent-order graph-flip subclass, the order may be completely correlated with features and with every residual profile. Unlike exact homogeneous-module arguments, the ordered region may have arbitrary interfaces to a residual of positive mass. The cost is a sufficiently large ordered mass and a rank-surplus inequality. The ghost pairing mechanism is related to [A23 affine half-trades](anchor-syndrome-half-trades-agent23.md), but uses adjacent pairs of the ACTUAL successful sample, not the existence of synchronized ghost half-trades or all-even five motifs. The selected pair may have a completely arbitrary residual syndrome, and its effect on the ordered core is absorbed by revealing feature XOR and local count parities.

This advances an unrestricted structural gap only conditionally: the frequent-completion reduction supplies small common-profile transitive-like subcells, not necessarily a macroscopic exact ordered region with low-rank flip. No proof is given that a divergent sequence must satisfy (1) or the visible rank-surplus premise. Arbitrary dispersed cross defects, possible high syndrome rank, and the rare full-order energy branch remain open. No original-solution count; independent review and external priority pending. The analytic proof is supplied in prose; the algebraic switch identity and executable diagnostics can be checked separately.

## 7. Expected-rank criterion and hybrid sparse deterministic or stochastic perturbations

Allow a symmetric flip representation chosen from the full unmarked pool, independently of hidden memberships. Every finite symmetric binary matrix B (with arbitrary diagonal, which does not affect arcs) has a bilinear feature representation of dimension rank B: on F2^K/ker B use the form induced by v^T B z, and give candidate i the image of the ith coordinate vector. Choose its basis deterministically from the revealed pool. This supplies precisely the representation used in Section 3 and makes the feature XOR reveal legitimate. Write d_pool for its dimension, l for the residual count, H for the number of actual adjacent edges, and B_match for the number of matched actual-actual pairs. Expectations below are under N=m,E_m(u) and the independent ghosts and matching.

If there is a uniform positive margin kappa in

    (a/2) exp(-2w/a) - 2(lambda+rho) >= kappa > 0,                 (7)
    a=E H/m > 0,   lambda=E l/m,   rho=E d_pool/m,

then b_m is uniformly bounded in terms of kappa, with no pointwise rank assumption. Indeed x exp(-c/x) for x>0, extended as zero at zero, is convex (second derivative c^2 exp(-c/x)/x^3). Jensen in (6) gives E B_match/m >= (a/2) exp(-2w/a). The random variable B_match-2(l+d_pool) is at most m/2, but has expectation >=kappa m. Thus it is >=kappa m/2 with probability at least kappa by the upper bound m/2. On this event the visible surplus h-2 rank(V) is >=kappa m/2. Apply Section 4. No unjustified concentration of random flip rank or independence between rank and pair matching has been used.

As a concrete application, suppose the actual kernel on the ordered region differs from an arbitrary order-correlated symmetric bilinear flip of dimension d0 by further defects supported on a symmetric measurable set H_def of p^2-mass <=epsilon/m. Outside this support arcs equal the prescribed reference-plus-bilinear flip almost everywhere. On the support they may be arbitrary deterministic or stochastic arcs, and all interfaces to the residual remain arbitrary. Assume the success-conditioned label marginals satisfy nu_1<=L1 p, nu_2<=L2 p^2 (for two distinct sample indices). These conditions hold with fixed L1,L2 at bounded-factor finite weight optimizers by A42 and A117; the result also applies whenever the stated marginal conditions hold without optimality.

In the pooled region, the binary discrepancy matrix of the further defects has rank at most twice its number of nonzero unordered edge entries (each symmetric edge matrix has rank at most two). The expected number of these edges is at most

    (L2/2 + 2 L1 + 2) epsilon m.

Actual-actual pairs are bounded by binom(m,2)L2 p^2(H_def); actual-ghost pairs by 2m^2 L1 p^2(H_def); ghost-ghost pairs by (2m)^2 p^2(H_def)/2. These bounds need only the support H_def, not any independence of actual realized arcs under success. For the base bilinear flip, its full symmetric Gram matrix on the pool, including its diagonal values, has rank <=d0. Add the further defect matrix with zero diagonal and keep those base diagonal values (diagonal entries do not affect any actual tournament arcs). This gives a symmetric matrix representing all actual off-diagonal flips of rank at most d0 plus twice the number of further defect edges. Its quotient construction is membership-independent and legitimate as above. In particular

    rho <= d0/m + (L2+4L1+4) epsilon.

The mean residual count is bounded by (1-w+o(1))m for any hypothetical family with b_m>=1, by (3) and its Chernoff consequence (bounded l/m gives the corresponding mean estimate). If q<=gamma*m+Q, then a>=w-gamma-o(1). Therefore a uniform b_m bound still holds for these arbitrary dispersed sparse perturbations if the strict parameter inequality (1) holds with rho replaced by rho0+(L2+4L1+4)epsilon, where d0<=rho0 m.

This hybrid class can have dense, arbitrarily order-correlated base flips of linearly growing rank AND additional arbitrary sparse defects. The restriction on epsilon is a sufficient small-coefficient bound, not a result for the full arbitrary-R frequent branch. For example on the entire space with a single order, at an exact optimizer L1=1,L2=2, base dimension <=0.02m and epsilon=0.001 give total effective expected rank fraction <=0.03; the required strict margin follows from e^-2/2>0.06. The sparse support can have completely dispersed geometry.

## 8. Formal finite core

[OrderedSwitch10.lean](OrderedSwitch10.lean), exact Git blob 32aba60ea14c5e998176dd0a9e95e2535a94547d, 128 lines, 4513 bytes. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true exited zero. Four named axiom reports: insert_adjacent_pair (propext, Quot.sound), affine_syndromes (propext), bilinear_excluding_self (propext), and support_hitting_arithmetic (propext, Quot.sound). These check arbitrary-list preservation of alternating validity by insertion of a valid adjacent pair, exact linear syndrome contributions of selected pairs, the bilinear feature-XOR self-term identity, and the common-parity arithmetic used also in Section 6 of the exterior-profile companion. The Poisson conditioning, affine atom theorem application, probabilistic Jensen/occupancy bounds, and full graph-code inverse are not end-to-end Lean-formalized.
