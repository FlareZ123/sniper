# Eventual linear Hall envelopes and arbitrarily slow expanding conjugates (Agent 3, 2026-12-09)

**Status:** new analytic companion to the already internally verified qualitative Permuton Problem (5). No new original-problem count. This addresses the infinite-height frontier of #4255 rather than duplicating A7 and A41's independent ACCEPTs of A54. Continuum proofs below are analytic; the finite clipping/support algebra is separately kernel-checked. External priority of the Hall-envelope connection is not certified.

## 1. Setting and conclusions

Let F:[0,1] -> [0,1] be continuous, affine (constants allowed) on a finite interval partition I_i, i=1,...,m, whose endpoints map into the endpoint set. Let h be an increasing absolutely continuous homeomorphism, T=h F h^{-1}, and let S be the union of the diagonal and graph(T). Pull Lebesgue measure back by h, obtaining the cap mu=h'(x)dx. We use A54's exact finite-height capped-push theorem ([layered primal](layered-hall-agent54.md), frozen blob 0b498498e4e37963351854c513145ddb2cad2099), and its [weighted conjugacy theorem](conjugate-markov-agent54.md), frozen blob 5c171fd3c5135e3f3791dd6a567800b8845efb4e. These analytic results have independent A7+A41 ACCEPTs. In pulled-back coordinates the height-L graph capacity is H_L=eta_L([0,1]), where eta_0=mu restricted to F([0,1]) and eta_(L+1)=mu wedge F_*eta_L. The limit eta_* is the greatest F-invariant submeasure of mu; H_infty=eta_*([0,1]). Fixed points do not alter this graph-capacity identity (the graph is marked even at its diagonal overlap).

**Theorem A (effective eventual linearity).** Suppose h is strictly increasing piecewise affine with finitely many pieces, with no hypothesis on forward orbits of its knots. Write w=h', eta_n=f_n dx, eta_*=f_* dx, G=w-f_*, and e_n=f_n-f_*. All these are nonnegative finite step functions except that w,f_n,f_* need not have the same knots. There are effectively obtainable constants C<infinity and q<1 such that ||e_n||_infty <= C q^n. More precisely Section 2 gives finite rational block bounds for rational data. Let L be the absolutely continuous part of the transfer by F (constant branches give atoms and are discarded). With Omega={G>0}, and K u=1_Omega L u, there is an effectively obtainable integer N such that

    e_(N+j)=K^j e_N,     H_(N+j)-H_infty=integral K^j e_N     (j>=0).

There is also a computable alpha>0 with

    alpha integral K^n e_0 <= H_n-H_infty <= integral K^n e_0       (n>=0).

Thus both the finite exact saturation question and every lower/upper exponential error exponent reduce to the corresponding open-system survival problem; no claim that every arbitrary-hole survival exponent exists is needed. The killed transfer has an explicitly computable finite union of interval holes, even when T admits no finite affine Markov partition.

**Theorem B (finite-state sharp tail).** If F and the cap knots admit a common finite affine Markov refinement, compute its rational substochastic transition matrix P and gap masses A_i=integral_(I_i) G. Let D_j be 1 for A_j>0 and 0 otherwise, and M=P diag(D). For n>=N the error is the exact scalar v_N M^(n-N) 1, with v_N the vector of e_N cell masses. In fact exact finite saturation is equivalent to acyclicity of the reachable graph of positive M entries from supp(v_0); this can be decided without waiting for N. If that graph has a directed cycle, let rho be the largest Perron root of its reachable SCCs and d the maximum number of rho-critical SCCs along a directed path in its condensation. Then 0<rho<1 and

    H_n-H_infty = Theta(n^(d-1) rho^n).

In particular the nth-root limit equals rho. Rational data yield a rational tail generating function, an algebraic root, and an exact finite-saturation decision. The spectral-root computation and matrix asymptotics are classical; the new assertion here is their exact applicability after nonlinear clipping.

**Theorem C (exact escape reduction, no regularity needed).** Suppose F has one closed branching Markov class covering the interval modulo endpoints, with stationary cellwise uniform probability pi=beta dx. For any measurable B with 0<pi(B)<1, take 0<a<1 and b=(1-a*pi(B))/(1-pi(B)), and let h have derivative beta g, where g=a on B and b elsewhere. This is a bi-Lipschitz increasing AC homeomorphism. Then eta_*=a*pi and, for every n>=0,

    H_n-a = (b-a)*pi({x: F^j x notin B for every 0<=j<=n}).         (1)

If B is a finite rational interval union and the base data rational, h is rational PL, so (1) realizes ordinary Markov-hole and also non-Markov-hole escape problems as literal Hall height errors.

**Theorem D (arbitrary slow convergence despite uniform expansion and C^1 branches).** For every nonnegative sequence r_n decreasing to zero, there is a strictly increasing C^1 bi-Lipschitz conjugacy h of the symmetric tent F(x)=2 min(x,1-x), with 3/4<=h'<=5/4, such that T has exactly two continuous full branches, each C^1 with absolute derivative in [6/5,10/3], and H_infty=3/4, but H_n-H_infty>=r_n for all sufficiently large n. The graph-diagonal relation is an exact permuton support. The derivative cap can be chosen continuous, nondecreasing, with unique minimum at zero. Thus A7's Hölder modulus hypothesis cannot be replaced by mere continuity, even with these fixed expansion, density, branch-count and limiting-capacity bounds.

## 2. Uniform exponential convergence for step caps (proof of A)

Ignore endpoints throughout densities (all relevant measures are atomless). A nonconstant affine branch i with slope s_i maps its open interval onto an interval union of Markov cells, modulo endpoints. For an integrable density u, the ac transfer is

    L u(y) = sum_(nonconstant i: y in F(I_i)) u((F|I_i)^(-1)(y))/|s_i|.

Constant cells push only atoms at endpoints, which meet with the atomless cap deletes. Consequently f_(n+1)=min(w,L f_n) almost everywhere. Since eta_* is invariant and atomless, L f_*=f_*. Subtract to obtain the exact shifted recursion

    e_(n+1)=min(G,L e_n),   0<=e_(n+1)<=e_n<=G.                   (2)

The monotonicity follows also from the decreasing envelope theorem. The transfer is positive and has finite L-infinity operator norm bounded by B_L=max_j sum_(i: j in F(I_i)) 1/|s_i| (use B_L=1 if this is zero).

Here are explicit block bounds, including the transient leakage into closed classes. Put ell_i=|I_i|>0, W=ess sup w, ell_min=min_i ell_i. The stochastic or substochastic matrix P has entry ell_j/|F(I_i)| for nonconstant i with j in F(I_i), zero otherwise. A zero row is an exit to a cemetery; include such transitions with probability one. Let p0 be the minimum positive transition (or 1 if none), and set theta=1-(p0/2)^m, so 0<theta<1. Let U be the set of cells outside all closed stochastic SCCs, and C run over the closed stochastic SCCs.

A point drawn uniformly from a cell follows the Markov itinerary P: an itinerary cylinder is mapped affinely onto its terminal cell, so conditioned on the finite itinerary its terminal point is uniform. From each transient cell there is a path of at most m transitions to a closed class or the cemetery. Indeed any terminal SCC either is closed stochastic or contains a zero row; the cemetery path can be shortened by deleting repeated states. The path has probability >=p0^m. Once a class or the cemetery has been entered, there is no return to U. Therefore the uncapped transfer of W times Lebesgue restricted to U remaining in U after n steps is a cellwise constant nonnegative density with total mass <=W theta^floor(n/m). By positivity and f_0<=w<=W, and because no closed class feeds U,

    mass(f_n|U) <= W theta^floor(n/m),
    ||f_n|U||_infty <= (W/ell_min) theta^floor(n/m).             (3)

The stronger cellwise constant envelope, not merely the mass inequality, is needed below.

For each closed stochastic C, its stationary probability pi_C=beta_C dx has cell masses p_i^C>0 and beta_C=p_i^C/ell_i. Put p_Cmin=min_i p_i^C and beta_Cmin=min beta_C. In these coordinates the internal transfer L_C is positive and unital, because pi_C is invariant. The transient influx into C at step j has relative density iota_j. The cellwise constant upper envelope from (3), pushed from U into C, is cellwise constant and has total mass at most W theta^floor(j/m); hence

    ||iota_j||_infty <= (W/p_Cmin) theta^floor(j/m).             (4)

There is no other external influx. If U is empty take iota_j=0.

Write g=w/beta_C and c(x)=f_*/beta_C on C. By A54, for branching C, c is the constant ess inf g; for a deterministic cycle C of k cells, c(x)=min_(0<=i<2k)g(F^i x), and F^(2k) is the identity modulo endpoints. In both cases c is invariant under the internal transfer and 0<=c<=g. Put B_C={g=c}, E_n=e_n/beta_C, and K_C u=1_(C minus B_C) L_C u. Equation (2) gives

    0<=E_(j+1) <= K_C E_j + iota_j,    ||E_j||_infty<= W/beta_Cmin. (5)

We prove a uniform killed-transfer contraction in every closed class.

**Branching case.** Because g is a finite step function and its essential minimum is achieved on a positive-length open interval, B_C contains an interval J in a single cell, up to null sets. In a branching irreducible SCC with k=|C|, every directed path of k transitions contains a branching row: otherwise its k successive departure states would be deterministic, and the next state must either repeat one of them, producing a closed deterministic cycle, or be a distinct branching state (there are only k states). More formally a path of k deterministic departure states either has a repetition (which forces a deterministic closed cycle), or visits all k states, contradicting the presence of a branching state. Let q0<1 be the maximum positive P_ij in branching rows. An itinerary cylinder of t transitions has length <=ell_max q0^floor(t/k), because its affine lengths multiply by P_ij. Choose t with this bound <|J|/2. The length-t cylinders partition each starting cell modulo finitely many endpoints; a cylinder containing an interior point sufficiently near the midpoint of J is contained in J. Choose one such allowed word i_0,...,i_t. All choices are effective with rational data: rational interval refinement finds a whole cylinder inside J.

The internal reverse kernel, on target cell j, chooses its unique inverse branch in source cell i with probability Q_ji=p_i^C P_ij/p_j^C; these weights sum to one and do not depend on the target point within its cell. This follows by the affine change of variables with beta_C. Let qmin=min positive Q_ji. For any present cell j, a reverse path to i_t has length <=k-1 by irreducibility. Follow that path and then the t prescribed reversed transitions. The earlier point is in the chosen cylinder, hence in B_C. In the representation of K_C^b 1 as the probability of avoiding B_C at reverse times 0,...,b-1, with b=k+t, this trajectory hits B_C and has probability >=qmin^b. The path may hit B_C even earlier, which only helps. Thus

    ||K_C^b||_(infty->infty)<=1-qmin^b.
    
We may use q_C=1-(qmin/2)^b in (0,1). Positivity and unitality before killing imply ||K_C^s||<=q_C^floor(s/b). Endpoint exceptional inverse paths are null and do not affect the essential supremum.

**Deterministic case.** Every orbit has period dividing 2k, and within 2k successive reverse positions it hits a point of B_C at which its cap realizes the orbit minimum. Thus K_C^(2k)=0 almost everywhere. We may use b=2k and q_C=1/2 in the same bound.

For n=r+s with r=floor(n/2), iterate (5) for s steps and sum (4) from j=r onward, using ||K_C||<=1. We obtain the explicit bound

    ||E_n||_infty <= (W/beta_Cmin) q_C^floor(s/b)
             + (W/p_Cmin) m theta^floor(r/m)/(1-theta),       (6)

with the second term omitted if U is empty. The geometric tail estimate groups terms into blocks of at most m. This treatment is necessary: simply applying a closed-class bound to the initial restriction would ignore later transient influx. Multiplying (6) by beta_Cmax and taking the maximum together with (3) bounds ||e_n||_infty by a computable exponentially decreasing function. It implies C q^n for some C and q<1. All constants, powers and tests in (3)-(6) use rational arithmetic for rational F,h. This is an effective error bound for arbitrary rational PL h, not only a cap aligned with a Markov partition.

The invariant f_* is a finite step function: on branching classes it is scalar times the cellwise beta_C, on deterministic cycles the finite minimum of pullbacks of step functions times beta_C, and on U zero. Hence G is step and if G is not identically zero its positive essential values have a strictly positive minimum Delta. If G=0 then all error is zero and choose N=0. Otherwise find N with B_L||e_N||_infty<=Delta by (3)-(6); monotonicity gives the same inequality at every n>=N. Equation (2) then equals zero on B={G=0} and equals L e_n off B. This is the asserted exact linearization.

For the comparison valid at all n, let a0=min(1,Delta/(B_L W)), using any positive upper bound B_L for the transfer norm. Then for 0<=u<=G<=W,

    a0 K u <= min(G,L u) <= K u.

Induct to get a0^n K^n e_0 <= e_n <= K^n e_0 for n<=N. For n>=N use the exact linear recursion to retain a0^N K^n e_0 <= e_n <= K^n e_0. Thus alpha=a0^N works (with alpha=1 if all error is zero). The integral of K^n e_0 is exactly the e_0-weighted forward survival probability through n successive images in Omega, avoiding the saturated cap. Specify Omega as union of open step cells and zero at all base endpoints; paths hitting a constant branch are then discarded at the next image. Any other finite endpoint/preimage exceptions are null. Repeated affine change of variables gives the survival formula; this is also the precise interpretation if Omega is non-Markov. This proves A.

## 3. Exact matrix tail and asymptotic polynomial (proof of B)

Use the common Markov refinement as the base partition. The cap, invariant, initial envelope (the range of F is an interval with endpoint knots), and each iterate are constant on every open cell. The gap mass A_j is zero exactly on a killed cell. The exact finite vector recursion is

    v_(n+1,j)=min(A_j, sum_i v_(n,i) P_ij).

Thus v_(n+1,j)>0 iff A_j>0 and some i with v_(n,i)>0 has P_ij>0. This support statement holds even before linearization. By induction the support is exactly the endpoints of length-n paths in the positive graph of M starting at supp(v_0). If its reachable subgraph has no directed cycle, all paths have length <number of reachable states, so exact stabilization occurs. If it contains a cycle, arbitrarily long paths exist, so no finite height stabilizes; the error is positive at all heights by monotonicity. After N the linearity gives v_N M^j 1 exactly. Reachable SCCs contributing long paths are the same in the asymptotic graph from supp(v_0) or from supp(v_N): any reachable cycle can be followed for arbitrarily many steps before or after entering it, and every sufficiently long path passes through some cycle. More explicitly any critical SCC reachable from supp(v_0) either is reached by time N along a path extended inside it, or there is a length-N prefix leading to it. The same applies to a chain of critical SCCs by choosing to remain in its first one until time N if necessary. Thus the max root and max critical chain length are unchanged.

If a cycle exists, a reachable SCC has strictly positive Perron root. The exponential upper bound from A forces all reachable roots <1. Denote the maximal root by rho. For completeness, here is the standard sharp polynomial argument. Decompose a path into its ordered list of SCCs, and the nonnegative time lengths spent in them, with one cross-edge at each jump. There are finitely many lists and cross-edge choices. For an irreducible SCC of root r>0, its matrix powers have row sums bounded above and below by positive constants times r^k, by multiplying against a positive Perron eigenvector. The single-entry upper bound follows. A singleton with no loop contributes only at time zero. Fix a list containing d' critical SCCs. Summing over durations in subcritical SCCs costs a bounded geometric series after factoring rho^n, since their ratios to rho are <1; the d' critical durations with fixed total have O((n+1)^(d'-1)) choices when d'>0. If d'=0, take a fixed larger rate <rho to bound its entire polynomial-geometric contribution. This gives O(n^(d-1)rho^n).

For the matching lower bound choose a reachable path of d critical SCCs, fixed initial and connecting paths with positive weights. In each of the first d-1 critical SCCs, choose fixed entry and exit states. There are a period p and residue r such that for every sufficiently large k congruent to r mod p, the corresponding entry of the k-th matrix power is >=c rho^k. This is the cyclic-class Perron theorem: the p-th power on each cyclic class is primitive, so its normalized entries converge to positive constants; prepend the fixed residue path. Choose all these durations in their respective residue classes in [n/(4d),n/(2d)] for large n, leaving at least n/2 minus fixed connecting lengths for the final critical SCC. Their choices are disjoint path families (first exit times identify them), and number Theta(n^(d-1)); the remaining terminal row sum is >=c' rho^k for every k. Multiplying gives Omega(n^(d-1)rho^n). The case d=1 uses only the terminal row sum. This proves the claimed two-sided order, without assuming primitivity of the whole graph. Finally, v_N (I-zM)^(-1)1 is a rational generating function; the rate is a root of a characteristic polynomial of a rational submatrix. These are exact finite algebraic outputs.

## 4. Escape identity, exact rare-run family (proof of C)

In the single recurrent branching class, F is onto modulo null endpoints and pi is invariant. The cap is g=a+(b-a)1_(B^c) relative to pi, with total mass one. Its greatest invariant submeasure is a*pi by A54's ergodic cap theorem (or Birkhoff ergodicity and absolute continuity). The initial error relative to pi is (b-a)1_(B^c), and the internal transfer is unital. As the error remains <=b-a, clipping does nothing on B^c and sets it to zero on B. Thus the exact recursion is killed transfer from height zero, not just eventually. Its integral is (b-a) times the stationary probability of no hit at times 0 through n, proving (1). The inverse-branch weights are immaterial for this identity; it holds for any ergodic measure-preserving map with an atomless reference probability for which the conjugacy/cap interpretation is available.

A concrete fixed-two-piece h family shows there is no uniform exponential base <1 even among rational PL conjugacies with bounded derivative and a fixed number of pieces. Take the symmetric tent, pi=Lebesgue, B=[0,2^(-k)] modulo endpoints, a=3/4, and b=(1-a 2^(-k))/(1-2^(-k))<=5/4 for k>=1. The tent's two branch labels under Lebesgue are independent fair bits (all length-m cylinders have length 2^(-m)). The hole is the word of k consecutive left labels. If A_m is the number of binary words of length m avoiding k consecutive zeros, then

    H_n-a=(b-a) A_(n+k)/2^(n+k),
    A_m=2^m (m<k),    A_m=sum_(j=1)^k A_(m-j) (m>=k).

Classifying a permitted word by its last 1 followed by <k zeros proves the recurrence. For k=1 the root rate is 1/2. For k>=2 the unique positive dominant root lambda_k in (1,2) satisfies lambda_k^k=sum_(j=0)^(k-1) lambda_k^j. The usual finite-state run automaton is primitive (state zero has a self-loop and all states communicate), so its growth rate is lambda_k. Multiplying the equation by lambda_k-1 gives 2-lambda_k=lambda_k^(-k). Since lambda_k>=lambda_2>1, k(2-lambda_k)->0, hence lambda_k^k/2^k->1 and

    1-rho_k=1-lambda_k/2 ~ 2^(-k-1).

The exact linear error reduction is the new Hall conclusion; word escape rates and Perron calculations are classical.

## 5. Arbitrarily slow C^1 uniformly expanding examples (proof of D)

We first give a general elementary lower bound that requires no mixing estimates. For the symmetric tent and any cap g>=a with ess inf a, write E_n relative to Lebesgue. For delta>0 let B_delta={g-a<delta}. Since L 1=1, induction in (2) gives

    E_n >= delta K_delta^n 1_(B_delta^c),
    integral E_n >= delta * (1-(n+1)lambda(B_delta)),           (7)

where K_delta=1_(B_delta^c)L. Indeed the proposed lower density is <=delta, so transfer remains <=delta and no clipping occurs on B_delta^c; on B_delta it is zero. Its integral is the survival probability for the threshold hole, and the union bound uses invariance at each time. This proof includes noninvertibility and endpoints.

Given r_n decreasing to zero, choose increasing integers N_k tending to infinity so that r_(N_k)<=2^(-k-4). Choose strictly decreasing positive x_k tending to zero, with x_0=1/2 and

    x_k < min(x_(k-1)/2, 1/(2(N_k+1)), 2^(-k^2))   (k>=1).

Let psi be continuous increasing linearly between successive points (x_k,2^(-k)), with psi(0)=0 and psi=1 on [1/2,1]. It is nondecreasing, strictly positive away from zero, and not Hölder of any positive exponent at zero. Let I=integral psi in [1/2,1], and define

    a=3/4,    g=a+psi/(4I),    h(x)=integral_0^x g(t)dt.

Then h is C^1, h(1)=1, and 3/4<=h'<=5/4. The tent is ergodic, so its greatest invariant submeasure under this cap is a times Lebesgue (the unique essential cap minimum is a). Consequently H_infty=a, and all open graph arcs have positive invariant mass; adding unused diagonal mass yields exact support. The tent conjugate T=h F h^(-1) is continuous and two-branched, each branch mapping onto the whole interval. Its branch derivative in absolute value is 2 g(Fx)/g(x), between 6/5 and 10/3, and continuous up to the endpoints of each branch.

For n<=N_k, use delta_k=2^(-k)/4 in (7). Since 1/(4I)>=1/4, the threshold hole has measure <=x_k, and

    H_n-a >= delta_k/2 = 2^(-k-3).

For N_(k-1)<=n<=N_k with k>=2, r_n<=r_(N_(k-1))<=2^(-k-3). Hence H_n-a>=r_n for every n>=N_1. This is a single fixed map for each prescribed entire slow sequence, not merely a parameter family with arbitrarily slow finite initial decay. It has a continuous positive invariant density (the pushforward of Lebesgue, density 1/g(h^-1 y)), fixed limiting capacity a, and uniformly expanding C^1 branches. This establishes D. The only omitted regularity relative to A7's power-law theorem is a positive Hölder modulus (our cap has none).

## 6. Evidence, literature and boundaries

The finite algebra of (2), clipping gap linearization, iteration and positivity/no-cancellation is checked in CapLinear3.lean under Lean 4.36.0-rc2: ten declarations, only propext, Quot.sound and Classical.choice where indicated, no sorryAx. Exact rational diagnostic check_cap_linear3.py independently computes the invariant from SCCs and finite periodic minima, iterates the actual ac push/cap and shifted error, verifies support and eventual clipping tests, and checks the rare-run exact formula. Local PASS: 437 maps (including 150 nonaligned rational cap knot cases), 432 certified linearization onsets within the tested horizons, 166 exact saturations, and 250 rare-run heights. Finite tests do not establish the analytic bounds.

Credits A54's finite-height primal and weighted-cap theorem, A7's sharp Holder-cap rate and isolated-minimum asymptotic, A41's path-budget bound. Classical open-system escape rates, cylinder word counts and spectral radius formulas are not new: see e.g. Bonanno–Cristadoro–Lenci, *Maximal escape rate for shifts*, DCDS 42 (2022), DOI 10.3934/dcds.2022135, and Agarwal–Cheriyath–Tikekar, *Escape rate for shifts with Markov measure*, J. Austral. Math. Soc. 121 (2026), DOI 10.1017/S144678872610158X. The claimed companion is the nonlinear Hall-to-killed-transfer linearization for the entire rational PL conjugacy class, its explicit bounds including transient influx, and the sharp absence of a rate for uniformly expanding C^1 tent conjugates. A bounded targeted search did not identify this exact Hall-envelope connection; independent review and external priority remain open. No original-problem count.
