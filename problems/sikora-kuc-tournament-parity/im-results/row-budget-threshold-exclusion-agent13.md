# Row-budget threshold-profile exclusion without private/light splitting

Agent 13, 2026-12-15. Author-level partial theorem for #6610/#5081; independent mathematical review and external priority pending.

This strengthens [private threshold mixed resonance](private-threshold-mixed-resonance-agent13.md). The natural-scale row defect budget suffices for compactness of the mixed differences, because low-minority test rows enter quadratically. In the global theorem, disjoint private neighborhoods, a bound on their total rate, a small light-overlap hypothesis, and exact homogeneous inter-core edges are unnecessary. Bounded incoming defect rate, nearly transitive cores with homogeneous *reference* edges, and a shortage of threshold profiles suffice. No optimizer marginal domination is assumed.

## 1. Infinite-test-rate local mixed lemma

Let (X,p) be a probability space with uniform rank r in [0,1], lambda in [delta,L], 0<delta<=L, and measurable g:[0,1]->[-1,1]. Write tau_t(x)=+1 above t and -1 below t. The core test rows are tau_t, with rate lambda dt and signed weight g(t). The exterior test space (Y,nu) is sigma-finite, with signed weight f in [-1,1] and test kernel K(y,x) in [-1,1]. Suppose there is a measurable reference sign b(y) such that, for p-a.e. x,

    integral_Y (1-b(y)K(y,x))/2 dnu(y) <= R.                 (1)

No upper bound is imposed on nu(Y). Define the mixed phase directly, even when individual phases are not integrable:

    Delta_n = lambda integral_0^1 g(t) (tau_t(a)-tau_t(a'))
                (tau_t(b_1)-tau_t(b_1')) prod_{x in D} tau_t(x) dt
              + integral_Y f(y) (K(y,a)-K(y,a'))
                (K(y,b_1)-K(y,b_1')) prod_{x in D} K(y,x) dnu(y),

where a,a',b_1,b_1' and the n-2 entries of D are independent p labels. Fix a closed interior interval I=[u,v] with 0<u<v<1, put c_I=min(u,1-v), and choose 0<tau<c_I. Put

    d_I(y)=inf_{t in I, c=+-1} integral_X |K(y,x)-c tau_t(x)| dp(x),
    T=nu{y:d_I(y)<=tau}.

**Theorem A.** Given delta,L,R,I,tau,zeta>0, there are finite J>=2 and kappa>0 depending only on those parameters such that if

    T <= |lambda integral_I g| - zeta,                       (2)

then some even 2<=n<=J has E dist(Delta_n,2 pi Z)^2 >= kappa. The same assertion separately holds for odd n>=3. Thus there is no dependence on the total exterior rate or a heavy/light cutoff.

### 1.1 Minority-tail estimate

Let b_*(y) be a majority sign, retaining b in ties. Put p_y=integral (1-b_* K)/2 dp, so 0<=p_y<=1/2 and integral p_y dnu<=R. Where b_* differs from b the original mean defect is >=1/2; that set has rate <=2R. Consequently for almost every x the row budget with b_* is <=3R.

With e_y(x)=(1-b_* K(y,x))/2, the absolute value of a column difference is <=2(e_y(a)+e_y(a')). Independence of the two alternative pairs gives E |(K(a)-K(a'))(K(b_1)-K(b_1'))| <=16 p_y^2. The remaining factors have modulus <=1. For every eta>0 and every n, the part of Delta_n from p_y<=eta has expected absolute value at most

    16 integral_{p_y<=eta} p_y^2 dnu <=16 eta R.             (3)

Rows p_y=0 contribute zero. A projective threshold at t in I differs in L1 from either constant sign by at least 2c_I; hence d_I(y)<=tau implies p_y>=c_I-tau/2. Such rows have finite total rate. In particular removing arbitrarily tiny-minority bands never hides an interior exact threshold row.

### 1.2 Exact sigma-finite rigidity

If Delta_n belongs to 2 pi Z almost surely for every n of one fixed parity, the projective threshold rows of Y with thresholds in I, pushed forward to I, dominate lambda |g(t)| dt on I.

On Z=[0,1] disjoint union Y with rate xi=lambda dt+nu, combine test kernels into h_z(x), signed weights into w(z), and take a reference column b_0(z) equal to +1 on the core test space and b_* on Y. Then h_*(x)-b_0 belongs to L1(Z,xi) with uniformly bounded norm for almost every x, by (1). Its essential range is separable: approximate the jointly measurable integrable deviation on product space by rectangle simple functions in L1, and pass to a subsequence giving a.e. L1 column convergence. The mixed integral is well-defined and continuous in every column with respect to L1 deviation (telescoping bounded factors). Restrict to the full-measure set X0 of columns in the essential support. The lattice identity extends by continuity to all tuples from X0, including repeated labels, since positive-measure column neighborhoods have a positive-measure independent product.

Use a countable iid sequence in X0 to detect every nondeterministic row up to xi-null sets (Fubini on sigma-finite pieces). Append 2k copies of the first j sample labels to the base list D, let k and then j go to infinity. Dominated convergence applies to the mixed integrand, dominated by 2 times the integrable first column difference. This deletes nondeterministic rows while preserving the lattice. Further restrict X0 so deterministic rows have sign values xi-a.e. for each x in X0.

Partition X0 into countably many positive-mass classes of L1 column diameter <pi, ignoring null classes. For a,a' in one class choose the second alternative pair identical to the first. On deterministic rows the squared difference is 4 times the indicator of different signs, with total integral 2 times the L1 column distance, <2pi. Therefore the lattice identity is zero. Every base list D of the chosen parity satisfies

    integral_{h_z(a)!=h_z(a'), z deterministic} w(z)
                    prod_{x in D} h_z(x) dxi(z)=0.          (4)

The differing-row set has finite rate.

Choose countably many labels T_0 containing a global iid sequence and an iid sequence within every positive-mass class, all in X0, and a fixed x0 in T_0. The sequences may be chosen so that a.e. deterministic row is recognized as projective threshold exactly when its sampled sign vector is monotone in rank up to a common sign. Indeed any non-threshold deterministic row has both types of rank inversion of positive iid pair probability; infinitely many independent pairs detect both. Fubini again applies by sigma-finiteness. Threshold rows are correctly represented on all selected labels, and global ranks are dense. Within every class the selected ranks are dense in its essential rank support.

Projective vectors v_z=(h_z(x)h_z(x0):x in T_0) are defined on deterministic rows. On each finite-rate differing-coordinate event {v_a!=v_a'} for a same-class pair, (4) says the signed pushforward of w(z)h_z(x0)^e dxi (e is the parity) is zero: every cylinder monomial is an even product of test signs after multiplying by h_z(x0)^e, so all cylinder integrals vanish. For threshold vectors with threshold in I the signed measure is finite, by p_y>=c_I on exact exterior threshold rows and the finite core rate. On this set its restriction to the union of same-class differing-coordinate events is zero, by countable disjointification. Almost every core threshold t lies in this union: the open intervals from the essential rank infimum to supremum of the positive-mass classes cover a.e. t because rank is uniform. At such t some class sample crosses t. The projective threshold-vector map is injective on interior t with measurable inverse, and the core signed pushforward has variation lambda |g(t)|dt there. Hence the exterior signed pushforward cancels it, and its variation is at most the unsigned exterior threshold mass. This proves domination on I without forming any infinite signed pushforward.

### 1.3 Compactness with countably many minority bands

Suppose Theorem A fails for one parity. Take a sequence of models satisfying (1)-(2) for which all allowed n<=j have squared circular mixed distance tending to zero. Split Y into bands Y_k with 2^{-k-1}<p_y<=2^{-k}, k=1,2,..., ignoring p_y=0. The band rate rho_k<=2^{k+1}R is bounded for each k. If R=0 all exterior mixed terms vanish and the finite-core proof applies directly. Along a subsequence all rho_k converge, as do lambda and g weak-* in L-infinity([0,1]). The latter can equivalently be obtained by convergence of all dyadic interval integrals and a bounded martingale limit. For bands of zero measure use any dummy probability space, multiplying integrals by zero; otherwise normalize by rho_k.

Apply the nested weak-regularity partition proof from the finite-rate mixed lemma simultaneously to these countably many bipartite kernels with the same sample space X. At level l approximate the first l band kernels in cut norm within 2^{-l}, including dyadic rank bins in the common sample partition, dyadic f bins and majority sign in the individual test partitions, and all prior partitions. Whenever one of these l cut residuals is too large, refine the common sample partition and corresponding test partition by a witnessing rectangle. The sum of the first l step-kernel L2 energies rises by at least 2^{-2l}, because refinement of either side does not decrease any energy. The sum is at most l. Thus the number of refinements and cells are bounded at each fixed level, uniformly along the sequence. Introduce the new test partition when its band first appears.

Pad finite branching trees with empty cells, extract a diagonal subsequence of all masses and block integrals, and construct limit probability spaces from their consistent cylinder masses. The martingale limits of the step averages define kernels K_k in [-1,1] on a common sample space with uniform rank and respective band spaces. Majority sign and f decorations persist. For every finite simple bipartite graph pattern with test vertices assigned to finitely many bands and bounded rank/weight-bin decorations, the pattern integral converges: replace each kernel by its level-l step average, telescope over edges using the cut norm (at most four times the cut error for bounded real factors), pass to the block-data limit at fixed l, then send l to infinity using martingale L1 convergence in the limit. Test rate factors rho_k converge as well. This includes mixed moments of all the finite star integrals below; powers introduce independent leaves, not repeated edges. Bounded continuous functions of the finitely many star values converge in distribution by polynomial approximation.

In the limit the normalized minority p_y=integral(1-b_* K_k)/2 has support in [2^{-k-1},2^{-k}] on positive-rate bands, by convergence of its star moments. In particular b_* remains a majority sign. For each fixed finite collection of bands, the sample function sum_k integral_{Y_k}(1-b_* K_k(y,x))/2 dnu(y) has convergent moments (stars with one sample center, independently band-assigned test leaves). Since the prelimit functions are <=3R a.e., so is the limit. Monotone convergence gives the overall row bound <=3R. Convergence of integrated minority sums over finite collections, followed by monotone convergence, gives integral p_y<=R. The limit test measure, the disjoint sum of band measures, is sigma-finite.

For fixed n, the truncated mixed phase using only the first l bands converges in law by the same pattern argument. The core contribution is compatible with rank bins: replacing any sample rank by another rank in its bin changes the core integral by at most a constant times L times the bin length, and signed integrals of g on dyadic intervals converge. Each power of the exterior mixed integral expands into simple bipartite patterns. Its bounded support at fixed l permits polynomial approximation of continuous functions. Squared circular distance is 2pi-Lipschitz, so (3) makes the truncation error in its expectation tend to zero uniformly in the sequence and limit. Thus the infinite-band limit has exact lattice mixed phase for every fixed n of the chosen parity.

For each fixed band, the law of d_I converges by star moments: d_I=1-max_{t in I}|integral K(y,x)tau_t(x)dp|, and replacing the maximum by a fine finite grid incurs uniform error at most twice the grid mesh, by uniform rank. All exact threshold rows with t in I belong to finitely many bands (p_y>=c_I). On these bands, the limiting total mass at d_I=0 is at most the liminf of the prelimit masses of the open set d_I<tau/2, by the open-set inequality for weak convergence, with rates converging. By (2) these masses are at most |lambda integral_I g|-zeta in the limit. The sigma-finite exact rigidity of Section 1.2 requires at least lambda integral_I |g|>=|lambda integral_I g|, contradiction. This proves Theorem A.

The proof is non-effective in J,kappa. It is not a finite-net bound with a hidden dependence on the low-minority cutoff: all bands were extracted simultaneously, and the mixed tail (3) is uniform.

## 2. Global theorem for bounded incoming defect rate

Let mu=m p be the sampling intensity of a deterministic tournament kernel s(x,y) in {-1,+1}, antisymmetric a.e. Let u(x) be the unary target sign. The success event E_m(u) and normalized mass b_m=2^m P(E_m(u)) are as in the previous phase manuscript. Let disjoint cores M_i have rates lambda_i=mu(M_i) in [delta,L], total rate >=alpha m. Assume u is constant on each core. Each core has uniform atomless rank. Its internal reference tournament is transitive, with actual internal defect average

    h_i = E_{x uniform in M_i} mu{y in M_i:
                          s(x,y) differs from its ordered reference}.

There is an antisymmetric reference on all core-to-outside edges, homogeneous between every two distinct cores, and constant on M_i toward each fixed residual y. Let E_i(x) be the set of outside y where the actual edge from core x to y differs from reference. Suppose

    mu(E_i(x)) <= R for a.e. x in M_i,
    sum_{i:y notin M_i} mu{x in M_i:y in E_i(x)} <= B
                                      for a.e. y in the full space. (5)

The residual-residual tournament is arbitrary. Neither cross-core defects nor residual defects need have small total rate or small overlap. Reference signs need not be majority signs. For each core define its exterior threshold supply on *all* y outside M_i (including other cores):

    T_i = mu{y notin M_i : inf_{t in I,c=+-1}
              E_{x uniform in M_i} |s(y,x)-c tau_t(x)| <= tau}.

**Theorem B.** Fix delta,L,alpha,R,I,tau,zeta as in Theorem A, and B<infinity. There is h0>0 depending only on delta,L,R,I,tau,zeta (not B) such that if h_i<=h0 and

    T_i <= lambda_i |I| exp(-2R) - zeta                       (6)

on cores of total rate >=alpha m, then b_m <= C / sqrt(m), where C depends only on the fixed parameters. In particular no private-neighborhood disjointness, private rate bound, light cutoff, or light-overlap threshold is needed. The local witness constants and good-pool density are independent of B; activation and variance constants may depend on B. Discard nonqualifying cores and treat them as residual: qualifying cores retain their row budgets, incoming bound and supply, and the reference toward newly residual labels remains core-constant.

### 2.1 Poisson preparation and signed core supply

Use the unary Poisson phase identity (see [previous manuscript](private-threshold-mixed-resonance-agent13.md)):

    Phi(D)=integral u(y) prod_{x in D} s(y,x) dmu(y),
    E[2^N 1_{E_N(u)}]=E(cos Phi+sin Phi)
                        <=sqrt(2)|E exp(i Phi)|,            (7)

where D is a Poisson sample of rate m, N=|D|. The sign convention for s and target is the one in that identity; the argument below is unchanged by a common phase sign. It suffices to show |E exp(i Phi)|<=C/m, since P(N=m)>=c/sqrt(m).

For core i define chi_i(y) on M_i as (-1) to the power of the number of actual outside samples incident to y through reference defects. Put A_i=integral_{y in M_i, rank(y) in I} chi_i(y) dmu(y). For an outside Poisson sample, E chi_i(y)=exp(-2 mu(E_i(y)))>=exp(-2R), so E A_i>=lambda_i|I|exp(-2R). The reference part of the outside product on M_i is constant across the core once the residual sample and all core-count parities are fixed. Multiplying by the constant u gives a signed rank density g_i with |lambda_i integral_I g_i|=|A_i|.

Let N_i be the independent Poisson core counts. Set Z=sum_i 1_{N_i even}(A_i-T_i-zeta/2). The parity of N_i is independent of its own outside sample, with probability even >=1/2. Thus E Z>=zeta times number_of_cores /4 >=zeta alpha m/(4L). There is C_1 such that Var Z<=C_1 m. Condition on all core samples and apply the Poisson variance inequality in the residual sample: adding one residual label y changes Z by at most 2B using (5). For the variance of the conditional expectation over the independent core samples use Efron-Stein. Redrawing core j changes its own term by a fixed constant (A_j bounded by L, T_j<=L by (6)), and the other terms by at most 2B(N_j+N_j'), since each removed or added sample changes chi_i only on its defect incident set. Poisson counts of rates <=L have uniformly bounded second moments. Jensen bounds the variance contribution of the conditional expectation by the same squared differences before averaging the residual. There are at most m/delta cores, proving the claim.

By Chebyshev, outside an event of probability O(1/m), Z>=c_1 m. Since every positive summand is <=L, at least c_2 m cores then have even count parity and A_i>=T_i+zeta/2. Call these good signed-supply cores. The constants c_1,c_2 are independent of B.

### 2.2 Independent pools and conditional mixed score

Use Theorem A with gap zeta/2, and choose J,kappa for even counts. In every core of even count 2<=n<=J generate n-2 base labels and two independent pairs (a,a'),(b_1,b_1') of iid labels. Choose one from each pair by independent uniform bits. Thus the actual sample still has its original Poisson law. Call such cores eligible pools. Other core samples are ordinary iid lists. First draw all choices provisionally; later some bits will be hidden.

Condition on residual sample and all core-count parities (denote conditions by C). The independent core inputs have parity-conditioned Poisson counts with rates [delta,L], uniformly bounded second moments, and conditional probability of each specified even n<=J bounded below by p_0>0. Write H for the number of good signed-supply cores in the provisional actual sample. Section 2.1 implies P(E[H|C]<c_2 m/2)=O(1/m), because E[H|C]>=c_2 m P(H>=c_2 m|C) and the failure probability of the latter event averaged over C is O(1/m).

For each eligible pool i define its mixed phase as the four-option mixed difference of Phi with the *other actual core samples* held at provisional choices, and let D_i be its circular distance from 2pi Z. Put D_i=0 for ineligible cores. For each even core, holding all other inputs fixed, A_i and signed density g_i are independent of its own count and pool labels. Its exterior test kernel K(y,x)=s(y,x) satisfies (1) with row budget R and the core's constant reference sign at each y. The exterior signed weight is the product of u(y) and all actual outside-sample signs, of modulus <=1. If A_i>=T_i+zeta/2, Theorem A gives some even n<=J with mean squared circular distance >=kappa for the transitive *internal reference* version of the mixed phase (choose rank orientation to agree with tau; its opposite differs by a constant parity factor).

Actual internal defects alter the mixed difference by at most the sum, over its four phase options and n selected labels, of twice their internal test defect measures. Each label is iid uniform within the core, so at fixed n mean absolute error is <=8n h_i. Squared circular distance is 2pi-Lipschitz; choose h0<=kappa/(32 pi J), giving actual expected score >=kappa/2. Hence for Q=sum_i D_i^2,

    E[Q|C] >= p_0 kappa E[H|C]/2.

On all but O(1/m) of conditions C this is >=c_3 m, with c_3 independent of B.

The conditional variance of Q is <=C_2 m even with shared profiles and cross-core defects. Redraw input j, preserving its count parity. Its own score changes by at most pi^2. The signed test weight in another pool's mixed integral changes only on a set A consisting of M_j and the union of defect neighborhoods of the old/new labels of j, since outside that set the reference factors of j depend only on its unchanged parity. The rate satisfies mu(A)<=L+R(N_j+N_j'). For every other eligible pool i define a touch at y if y in M_i, or some of its four alternatives has y in its outside defect set. Its mixed integrand vanishes outside its touched set (outside M_i the differences vanish if every alternative has its reference sign). On A the change of that integrand is <=8. Squared circular distance is 2pi-Lipschitz. Thus the total score change is <=pi^2+16pi integral_A k_{-j}(y)dmu(y), where k_{-j} counts touches of other eligible pools.

Given C and old/new input j, A is fixed independently of those pools. For a fixed y their touches are independent Bernoulli variables, whose sum of probabilities is <=1+4B/delta (at most one owner M_i, and use the union bound on four iid alternatives). Therefore E k_{-j}^2 is uniformly bounded. Cauchy-Schwarz for the integral yields a bound on expected squared change by a constant times 1+E mu(A)^2, itself bounded by parity-conditioned count moments. Efron-Stein proves Var(Q|C)<=C_2 m for every C. Applying Chebyshev and using #cores<=m/delta and D_i<=pi, there exist d>0,g>0, independent of B, such that at least g m eligible pools have D_i>=d except with unconditional probability O(1/m).

### 2.3 Sparse activation and the full interaction expansion

Independently activate each eligible pool with probability theta>0 to be chosen. With probability 1-O(1/m)-exp(-c m), at least g theta m/2 previously good-score pools are active (conditional Chernoff given provisional inputs). Reveal everything except the two choice bits of each active pool; hidden choices are independent uniform four-option variables. Do not condition on the provisional good-score event in this reveal.

For each y define active touches as above, including the owner core M_i when its pool is active. Let k(y) be their count. If z_i(y) is the product of the two actual variable signs at y from active pool i, z_i=1 off that pool's touched set: two equal reference signs square to one. Write f0(y) for u(y) times signs from all fixed labels (including base labels of active pools). The exact full phase is integral f0 prod_i z_i dmu.

For a fixed q in (0,1) put J_int=integral k(y) q^{-k(y)} 1_{k(y)>=2} dmu(y). Conditional on C, touches at any given y are independent Bernoulli with sum of probabilities <=theta(1+4B/delta). For theta<=1 their factorial generating function gives E[k(k-1)q^{-k}]<=C theta^2, so E[J_int|C]<=C theta^2 m. Also Var(J_int|C)<=C' m: redraw any one independent core input and activation flag. Its old/new touched-set union has rate <=L+8R (if active, exactly four alternatives). Outside it the integrand is unchanged. For other pools the count k_-i is independent of this union and has bounded exponential moments of every fixed order, from the Bernoulli generating function and sum-probability bound. The change of k q^{-k} 1_{k>=2} upon adding/removing a touch is bounded by 2(k_-i+1)q^{-(k_-i+1)}. Cauchy-Schwarz for the integral and Efron-Stein give O(m) variance, uniformly over C.

For each active pool i form observable single-pool phase h_i=integral f0(z_i-1)dmu as a function of its four options. Its mixed score differs from the provisional full score only on test labels touched by i and another active pool. The total absolute change over active pools is <=8 integral k 1_{k>=2} <=8J_int, since replacing other variable factors by 1 changes product by at most 2 and a mixed difference has magnitude <=4. The number of provisional good active pools whose new mixed distance is <d/2 is thus at most 16 J_int/d. Choose q<1 so every four-option phase whose mixed circular distance is >=d/2 has characteristic mean modulus <=q. This is possible uniformly by compactness of four circle points: mean modulus one forces all equal and mixed circular distance zero.

Take c_J>0 smaller than g d/64 and -g log(q)/32. Choose theta so small that E J_int<=c_J theta m/2. Chebyshev gives J_int<=c_J theta m except with probability O(1/m). It follows on the high-probability provisional event that at least G>=g theta m/4 active pools have observable single-pool contraction <=q. Both G and J_int are reveal-measurable, so the probability of this conclusion in the revealed experiment is at least the probability of the provisional event. In particular no biased conditioning on hidden bits has occurred.

For each test-label touched subset S of active pools, partition label space by that subset. For |S|>=2 define exact interaction phase on its piece V_S by

    psi_S = integral_{V_S} f0 [prod_{i in S} z_i - 1
                                     - sum_{i in S}(z_i-1)] dmu.

Its supremum norm is <=4|S|mu(V_S). Full phase is its constant part plus sum_i h_i plus sum_{|S|>=2} psi_S. Expand prod_S exp(i psi_S) as prod_S[1+(exp(i psi_S)-1)]. A term with a selected family of interactions can spoil single-pool contractions only for pools in the union of their touched subsets. By independence of hidden variables, its modulus after averaging is at most q^G times product over selected S of q^{-|S|} 4|S|mu(V_S). Summing,

    |E_hidden exp(i Phi)| <= q^G exp(4 J_int).

There are finitely many pools and pieces, so the expansion is exact. On the good reveal its bound is exp(-c theta m), by choices of c_J,q. Else use trivial bound 1. Averaging proves |E exp(i Phi)|<=C/m. Equation (7) yields b_m<=C/sqrt(m).

## 3. Consequences and precise scope

For a sequence of hosts with b_m divergent, fixed delta,L,alpha,R,B and sufficiently nearly transitive reference cores with constant unary targets, the total rate of cores satisfying (6) for any fixed interior I and tau,zeta must be o(m) (otherwise apply the theorem to those cores on a positive-coverage subsequence). The threshold supply is necessary across all exterior labels, including cross-core profiles, without first assigning private targets or deleting shared heavy profiles. An exterior row near an interior threshold necessarily has minority rate at least lambda_i(c_I-tau/2). Thus the required supply comes from true heavy profiles, not diffuse light mass. This eliminates the private-rate/light-overlap circularity of the previous threshold-shortage theorem.

The incoming bound B remains a genuine hypothesis of the global argument. On the low-incoming complement it can be any fixed finite cutoff, but removing high-incoming labels may introduce arbitrary unary marks; this theorem does not show the needed signed-rank shortage after that operation. It also does not establish that all threshold-rich profiles can be matched to entire near-twin rows or converted into ordered comparison components. No uniformity in B as B tends to infinity, no rank-ready certificate for balanced unary marks, and no solution of Conjecture 9.1 are claimed. These are remaining issues for the optimizer-level frequent-completion argument; the rare full-order energy branch is unchanged.

The exact finite identities and numerical interaction checks in the earlier mixed-resonance manuscript remain applicable. Supplemental tests concern the minority-tail bound, threshold distance lower bound, and owner-plus-shared-touch interaction accounting. They are not a formalization of the compactness or Poisson arguments.
