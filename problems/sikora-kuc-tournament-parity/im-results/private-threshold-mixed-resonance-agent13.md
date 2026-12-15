# Private threshold-profile necessity for transitive-core phase resonance

Agent 13, 2026-12-15. Author-level partial theorem for #6610/#5081; independent mathematical review and external priority pending.

This develops a different analytic route from the [two-scale cutoff and diffuse obstruction](two-scale-light-cutoff-agent13.md). Arbitrarily large **bounded-rate** private neighborhoods do not necessarily obstruct phase contraction. What matters is their supply of (approximately) projective threshold rows on the transitive core. A local mixed-phase rigidity lemma proves a signed-measure cancellation condition; a compactness argument makes it uniform and stable under arbitrary private profiles. The final theorem allows simultaneous small-overlap light defects, with the overlap threshold independent of the total incoming light cutoff. This does not yet handle threshold-rich private neighborhoods, arbitrary unary marks of zero signed rank mass, shared high-profile exceptions, or the rare full-order energy branch.

## 1. Local phase model and exact rigidity

Let X be a probability space with measurable uniform atomless rank r in [0,1]. Let lambda>0 be a core rate; let g:[0,1]->[-1,1] be a signed rank density. In applications g is the conditional mean of a unary sign at each rank. Put tau_t(x)=+1 if r(x)>t and -1 if r(x)<t (the null equality case is immaterial). Let Y have finite measure nu, f:Y->[-1,1] a signed test weight and R:Y x X->[-1,1] a jointly measurable private test-row kernel. For an iid core list of n labels define

    F_n(x_1,...,x_n) =
       lambda integral_0^1 g(t) product_j tau_t(x_j) dt
       + integral_Y f(y) product_j R(y,x_j) dnu(y).

For n>=2 define, with D an (n-2)-list and a,a',b,b' independent core labels, the mixed difference

    Delta_n = F_n(a,b,D)+F_n(a',b',D)
              -F_n(a,b',D)-F_n(a',b,D).

For any one-body potential G, adding sum_j G(x_j) to F_n does not change Delta_n. This is the reason to use the mixed phase rather than merely the local characteristic function.

Call a private row a *projective threshold row* if R(y,x)=c tau_t(x) for a.e. x, for some c in {-1,+1} and t in [0,1]. Constant rows may be assigned to either endpoint; interior thresholds are unique. The threshold t of a nonconstant such row is measurable (it can be recovered from rank-conditioned integrals).

**Exact mixed-resonance lemma.** Fix e in {0,1}. If for every n>=2 with n mod 2=e the mixed difference Delta_n lies in 2 pi Z for almost every independent tuple, then the unsigned private measure of interior projective threshold rows, pushed forward by their threshold, dominates

    lambda |g(t)| dt                                        (1)

as measures on (0,1). In particular the private threshold-row mass is at least lambda integral |g| >= |lambda integral g|. This holds even with stochastic mean rows R in [-1,1]; the rows needed in (1) must be deterministic and projective thresholds. It is an obstruction to *all* same-parity mixed differences being phase-trivial, not just to F_n being constant.

### Proof

Combine the core test space (a copy of [0,1] of measure lambda dt and signed weight g(t)) and the private test space (measure nu and signed weight f) into Z of finite measure xi. Denote the signed weight by w(z) and its test row by h_z(x), so |h|<=1. The mixed-difference algebra is

    Delta_n = integral_Z w(z) [h_z(a)-h_z(a')]
                   [h_z(b)-h_z(b')] product_(x in D) h_z(x) dxi(z).    (2)

The column map x -> h_*(x) in L1(Z,xi) has essentially separable range. Indeed a jointly measurable bounded kernel can be approximated in product L1 by finite sums of rectangle indicators; a subsequence gives almost-everywhere L1 convergence of columns to the countable union of finite-dimensional ranges. Restrict X to a full-measure set X0 on which every L1 ball about its column has positive core measure. Such a restriction is possible in the separable essential range (remove the countable union of null basic open balls).

Every fixed-length expression (2) is continuous in the individual columns in L1, by telescoping the products and boundedness. The lattice 2 pi Z is closed. Thus the almost-everywhere lattice assertion extends to EVERY tuple of labels in X0, including repeated labels: approximate each column by positive-measure neighborhoods, whose independent product contains tuples satisfying the assertion. This does not require actual duplicated iid labels to have positive probability.

First eliminate nondeterministic test rows. Let Z_det be the set of rows with |h_z(x)|=1 for a.e. x. By Fubini, choose a countable iid sequence x_j in X0 such that for xi-a.e. z, |h_z(x_j)|=1 for every j iff z is deterministic. Restrict X0 further by Fubini so that at every remaining x the deterministic rows have sign values xi-a.e. For any tuple in this X0, append 2k copies of each of x_1,...,x_J to D in (2), preserving parity. Let k tend to infinity and then J to infinity. Dominated convergence multiplies the integrand by 1_(Z_det); the restricted expression remains in the closed lattice. (The iid sequence can be chosen from the restricted full-measure set.)

Partition X0 measurably into countably many sets C_l of column L1 diameter strictly less than pi, using a countable cover by balls of radius pi/4 and assigning to the first ball. Discard null classes. For a,a' in one class take b=a,b'=a' in the restricted lattice expression. Its absolute value is at most 2 times the column L1 distance, strictly less than 2 pi, since (h_z(a)-h_z(a'))^2=2|h_z(a)-h_z(a')| for deterministic signs. It must therefore be zero. Dividing by 4, for every D of parity e,

    integral_(Z_det) w(z) 1_(h_z(a)!=h_z(a'))
                    product_(x in D) h_z(x) dxi(z) = 0.             (3)

Choose a countable collection T of labels containing a global iid sequence and, in every positive-mass C_l, an iid sequence from its conditional law. Choose one base point x_0 in T. We may choose these sequences so that their ranks are dense in the appropriate essential rank supports, all rank ties between distinct selected labels are absent, and the threshold detection property below holds, by countable intersections of full-probability events. For each deterministic test row let its projective vector be

    v_z=(h_z(x) h_z(x_0): x in T).

Let sigma be the signed pushforward measure of w(z) h_z(x_0)^e dxi(z), restricted to Z_det, by v_z. Products of the coordinates of v_z are products of test signs at selected labels with even total length (append copies of x_0 as needed). For e=1 append one additional x_0. Consequently (3) says that for every same-class pair a,a' in T the restriction of sigma to {v_a!=v_a'} integrates every cylinder monomial to zero. These monomials span all finite cylinder functions; a finite signed measure is determined by its cylinder values. Hence that restriction is zero. The same holds on the countable union U_* of all such differing-coordinate sets.

Let Gamma be the Borel set of projective threshold vectors on T. It is described by the countably many monotonicity inequalities in the rank order, after one of the two sign orientations; a nonconstant vector in Gamma determines a unique interior threshold because the global iid ranks are dense. For a fixed deterministic private row that is not a projective threshold a.e., both types of rank inversion have positive iid pair probability: a + followed by a -, and a - followed by a +. Otherwise one of the two signs is supported entirely below the other (use essential infimum and supremum of their ranks), which gives a threshold a.e. Independent pairs in the global iid sequence detect both inversions almost surely. By Fubini, for xi-a.e. private deterministic row, membership in Gamma is therefore equivalent to being a projective threshold a.e. For threshold rows the sampled signs agree at every selected label, again by Fubini, since all selected-label laws are absolutely continuous with respect to the core measure. Endpoints/constant vectors need no attribution to a unique endpoint.

For almost every core threshold t, some positive-mass C_l has ranks on both sides of t. Indeed the essential infimum/supremum interval of each class contains all its own ranks except a null set (the rank distribution is atomless), and the classes cover the core. The selected sequence in that class crosses t. Thus the core test pushforward is supported on Gamma intersect U_*, up to null sets. On interior thresholds the projective vector map is injective, with measurable inverse, and h_t(x_0)^e is a sign depending only on t. The variation measure of the core signed pushforward, pulled back by the threshold, is exactly lambda |g(t)| dt. On Gamma intersect U_* the total signed pushforward is zero, so the private signed pushforward cancels the core one. Since |f|<=1, its variation is bounded by the unsigned private threshold mass. Restricting to any measurable set of interior thresholds proves (1).

## 2. Uniform approximate mixed witness

For y in Y put

    d(y)=inf_(t,c=+-1) integral_X |R(y,x)-c tau_t(x)| dp_X(x)
        = 1 - sup_t |integral_X R(y,x) tau_t(x) dp_X(x)|.

This is measurable; the supremum can use a countable dense grid since the core rank is uniform. In particular d in [0,1], and d=0 iff the row is a deterministic projective threshold a.e. Let T_tau=nu{d<=tau}, with fixed 0<tau<1.

**Uniform mixed witness lemma.** Fix 0<delta<=L, P<infinity, tau in (0,1) and zeta>0. There are J<infinity and kappa>0 depending only on these parameters such that for every model in Section 1 with lambda in [delta,L], nu(Y)<=P and

    T_tau <= |lambda integral g| - zeta,                         (4)

and each e in {0,1}, some 2<=n<=J of parity e satisfies

    E dist(Delta_n,2 pi Z)^2 >= kappa.                           (5)

In particular with probability at least kappa/(2 pi^2) the mixed distance is at least sqrt(kappa/2), decreasing constants if needed. No regularity of R or f is assumed.

We give the compactness details because mere compactness of deterministic kernels in L1 would be false. The limit private row kernel may be stochastic, which is why Section 1 included such rows.

### Ordered bipartite moment compactness

Pad the test measure to a fixed positive upper bound P' >= max(P,1) with dummy rows R=0, f=0, and normalize to a probability for this paragraph; dummy rows have d=1 and are never counted in T_tau. We can keep f in [-1,1]. Let a sequence of kernels R_k on possibly different pairs of spaces be given. For each integer l construct nested finite partitions of the sample and test spaces, including all dyadic rank intervals of depth l and dyadic bins of the bounded weight f of depth l. They can be refined further, with a bound on the number of cells depending only on l, so that the step conditional expectation R_(k,l) satisfies

    ||R_k-R_(k,l)||_cut <= 2^(-l),

where the cut norm is the supremum of the absolute integral on a test/sample measurable rectangle under the normalized product measure. To see this, if the cut residual is bigger than epsilon, refine both partitions by a witnessing rectangle. The L2 energy of the step conditional expectation increases by at least epsilon^2: its increment has inner product with the rectangle indicator exceeding epsilon, whose L2 norm is at most one. Orthogonality of successive projections gives the energy increase, and total energy is at most one. At most ceil(epsilon^(-2)) such refinements are needed. Begin every level with the previous partitions and the required dyadic decorations. This provides a uniform finite bound, though not a useful numerical one.

Label the nested partitions by a finite branching tree at each level, padding empty cells and retaining their rank/weight-bin decorations. A diagonal subsequence makes every cell mass and every rectangular block integral converge. The consistent cylinder masses define limit probability spaces of paths through these partition trees. The rank path gives a uniform rank (the dyadic interval masses are exact; boundary ambiguity has zero measure); the weight path gives a bounded f. On positive-mass cylinder rectangles the limiting block averages define consistent step conditional expectations. Their L2 martingale limit is a measurable R_infty in [-1,1]. Zero-mass cells cause no difficulty.

Any fixed finite bipartite simple-graph pattern integral with sample vertices decorated by dyadic rank bins, test vertices by weight factors f, and edges by R_k, converges to the corresponding limit integral. First replace f by its bin approximation, and replace R_k by its level-l step kernel. Telescoping over edges gives an error at most 4 times the edge count times 2^(-l): after fixing the other vertices, factors at the replaced edge separate into bounded functions of its two endpoints, and the cut norm controls their product integral (decompose bounded functions into positive and negative layer cakes). The same holds for any product of bounded single-vertex decorations. For fixed l the step-pattern integrals converge by convergence of the cell data. For the limit kernel the step approximants converge in L1 and the f approximants uniformly; send l to infinity. Rank-continuous functions of finitely many sample ranks may also be inserted, by uniformly approximating them on dyadic boxes.

Take additionally a convergent subsequence of lambda_k and of the signed rank densities g_k in the weak-* sense in L-infinity([0,1]); equivalently use their dyadic integrals and the bounded martingale limit. For each fixed n the core phase term is uniformly approximable using dyadic sample ranks: changing a rank by h changes it by at most 2 lambda |h|. Its grid values converge by the signed rank integrals. The distribution of each Delta_n converges: every moment of its private part, or its product with a bounded rank-continuous factor, is a finite sum of the decorated bipartite pattern integrals just proved. Each power uses independent test vertices; after expanding the differences in (2), each test/sample edge occurs at most once in a term. All phases are uniformly bounded, so polynomial approximation of continuous functions gives convergence of expectations, including squared circular distance.

The law of d(y) converges as well. For any fixed dyadic threshold grid, the joint moments of the quantities integral_X R(y,x) tau_t(x) dp_X(x) are precisely decorated stars, hence their vector laws converge. Replacing the supremum over t by the grid maximum changes d by at most twice the grid width, uniformly, from uniform rank. This proves weak convergence of the law of d. In particular, if T_tau,k <= |lambda_k integral g_k|-zeta, then the limiting test measure of d=0 is at most |lambda_infty integral g_infty|-zeta: apply the open-set inequality for weak convergence to {d<tau/2}, whose prelimit measures obey the same bound. The total rate multiplier P' is fixed and dummy rows do not contribute.

### Finish

If no uniform J,kappa existed, take a sequence for which all n<=k of one parity have squared mixed distance expectation <=1/k (pass to a fixed parity subsequence). The preceding limit then has exact mixed resonance at every count of that parity, while its deterministic threshold-row mass is at most |lambda_infty integral g_infty|-zeta. Section 1 contradicts this. This proves (5). The stated witness probability follows from dist<=pi. All constants are uniform over the exterior signed weights f, including those depending on fixed exterior samples. No effective numerical value of J is asserted.

For later use, if a four-option list of phases phi_00,phi_01,phi_10,phi_11 has mixed circular distance >=d_0, at least one of the two pair differences in (phi_00-phi_01)+(phi_11-phi_10) has circular distance >=d_0/2. Hence

    |(1/4) sum exp(i phi_ab)|^2
       <= 1 - (1-cos(d_0/2))/8 < 1.                           (6)

Indeed the squared modulus is 1 minus (2/16) times the sum over unordered pairs of 1-cos of their phase differences. This turns the mixed witness into a characteristic contraction even in the presence of arbitrary additive one-label terms.

## 3. Exact disjoint private neighborhoods: exponential decay

Let mu=m p on the tournament label space. Suppose disjoint transitive cores M_i of rates lambda_i in [delta,L] cover mu-mass >=alpha m. Between distinct cores arcs are homogeneous in both labels. The remaining labels form U. There are disjoint private sets P_i subset U of rates <=P. For each y in U minus P_i, the arc to M_i is constant in the core coordinate; on M_i x P_i it is completely arbitrary. The residual kernel is arbitrary. Let u be any fixed unary target constant on each core (it can vary arbitrarily in U). Write b_m=2^m Pr(E_m(u)). Define T_i(tau) as the rate of y in P_i whose row on normalized M_i has projective threshold distance <=tau. If

    T_i(tau) <= lambda_i-zeta                                (7)

on a positive mass fraction of cores (retain them, absorb the others into U), then for fixed parameters b_m <= C sqrt(m) exp(-c m).

Proof. Use the unary Poisson phase identity of A46: for independent Poisson(mu) list D of size N,

    Phi(D)=integral u(x) product_(z in D) s(x,z) dmu(x),
    E[2^N 1_(E_N(u))]=E[cos Phi+sin Phi] <= sqrt(2)|E exp(i Phi)|. (8)

It follows also by expanding the parity indicators: a selected set of a test vertices contributes the internal antisymmetry factor (-1)^(a(a-1)/2), producing cos+sin. Central Poisson extraction divides by Pr(N=m) >= c/sqrt(m).

Condition on the residual list D_U and all core count parities. The core lists are independent with parity-conditioned Poisson counts. The phase is a constant plus independent local contributions on M_i union P_i, since every other core is homogeneous to each such test set given its count parity. If D_U misses P_i, the signed core rank density is constant +1 or -1. The private test weight is an arbitrary sign function fixed by the conditioning. Condition (7) permits the uniform mixed witness for either parity. For a fixed witness count n, generate n-2 ordinary iid labels and two independent pairs of iid labels for the last two positions; independently choose one of each pair. The resulting list has the correct iid law. On a fixed positive probability of these pools, (6) contracts the conditional four-option characteristic. The probability of each n<=J of the specified parity under a parity-conditioned Poisson rate in [delta,L] is bounded below. Thus each local characteristic factor has modulus <=q<1 whenever P_i is missed, uniformly in the conditional exterior and parity. Otherwise use modulus one.

The disjoint P_i have independent Poisson emptiness indicators of means >=exp(-P). There are >=alpha m/L retained cores. Averaging the product of q per empty P_i gives at most (1-(1-q)exp(-P))^(alpha m/L). Apply (8) and central extraction. This is stronger than requiring the full private rates to be sufficiently small: the private rates may be arbitrarily large fixed constants, so long as the supply of near-threshold rows is deficient as in (7). No optimizer or success-marginal hypothesis enters.

## 4. Robust diffuse-light extension

Keep the exact transitive interiors and homogeneous inter-core arcs. Now for y in U minus P_i let b_i(y) be a deterministic reference sign for the arc from M_i to y, and E_i(x) the disagreement set in U minus P_i of a core label x. Assume

    mu(E_i(x)) <= R,                                           (9)
    sum_i mu{x in M_i:y in E_i(x)} <= B  for a.e. y in U,        (10)
    O_i=E_(X,X' iid normalized M_i) mu(E_i(X) intersect E_i(X')) <= omega. (11)

Private sets remain disjoint, of rates <=P, with arbitrary actual profiles. The residual kernel is arbitrary. The target u is constant on each core. Let fixed tau in (0,1), zeta>0 be such that on cores of total rate >=alpha m,

    T_i(tau) <= lambda_i exp(-2R)-zeta.                        (12)

Then there is omega_0>0 depending on delta,L,alpha,P,R,tau,zeta but **not B**, such that omega<=omega_0 implies

    b_m <= C(delta,L,alpha,P,R,tau,zeta,B) / sqrt(m).             (13)

All conditions apply only to retained cores; other homogeneous-to-them cores can be absorbed into the residual, without changing their private sets or light defect budgets. In particular one may assume all listed cores satisfy (12).

The proof uses the mixed witness instead of the original explicit count-two rank gap in [A13 four-point diffuse contraction](diffuse-residual-four-point-phase-agent13.md). It is important to account for light interactions into another core's PRIVATE test region, not only into unowned residual targets.

### 4.1 Residual score

Draw D_U first. For x in M_i let chi_i(x)=(-1)^(#(D_U intersect E_i(x))) and A_i=integral_(M_i) chi_i dmu. If P_i is missed, the signed core phase density has this rank-conditional mean up to a common sign (from target, reference arcs and other core count parities). Define

    Z=sum_i 1_(D_U misses P_i) (A_i - T_i(tau) - zeta/2).

The light hits for core i depend only on D_U outside P_i. Hence E[A_i | P_i missed]>=lambda_i exp(-2R), by the Poisson sign formula and (9). With (12), E Z >= (alpha m/L) exp(-P) zeta/2 = z_0 m. Adding one residual label y changes an emptiness indicator for at most one i and changes the total of the other A_i by at most 2B using (10). The absolute add-one change of Z is at most L+P+zeta/2+2B. The Poisson variance inequality gives Var Z<=C m. Thus except O(1/m) probability, Z>=z_0 m/2. Since each positive term is at most L, at least z_0 m/(2L) cores have P_i missed and A_i>=T_i(tau)+zeta/2. Call these residual-good cores. The fraction lower bound is independent of B.

Independently draw core count parities. Each is even with probability >=1/2, so except exp(-c m) probability at least a fourth of the residual-good cores have even parity. Condition on D_U and all parities in this good event. The core inputs are now independent parity-conditioned Poisson lists; their count second moments are uniformly bounded since rates are bounded and both parity probabilities are bounded below for lambda>=delta. We use only the residual-good even cores from now on.

### 4.2 Observable-pool witnesses before activation

Apply Section 2 with gap zeta/2 to obtain J,kappa, using the signed rank density of chi_i times its common sign. For each of these even cores of count 2<=n<=J generate n-2 fixed base labels plus two pairs of iid alternatives a,a' and b,b'; choose one of each pair by independent fair bits. All other cores are sampled normally. This gives independent core variables (count, pool or ordinary labels, choices) with the exact original Poisson law conditional on the parities. The two bits are provisionally chosen, to provide an actual full list; later we hide them in activated pools.

For each eligible pool i define D_i=dist(Delta_i^priv,2 pi Z), the mixed phase difference on TEST labels M_i union P_i alone. The phase includes the actual residual list, actual samples of all other cores, and the base labels of core i. The core signed density has |signed total|=A_i>=T_i+zeta/2. The private test weight from all other samples is an arbitrary sign, so (5) applies conditional on all other core inputs. The witness count probability is uniformly positive for parity-conditioned Poisson rates in [delta,L]. Put D_i=0 when there is no eligible pool. Consequently the sum Q=sum_i D_i^2 has conditional mean >=c_0 m for a fixed c_0>0 independent of B.

Its conditional variance is O(m). Redraw the full input of one core j with its parity held fixed. Its own score changes by at most pi^2. For every other scored core i the signed density on M_i is unchanged by inter-core homogeneity; the private test weight on P_i changes only on the light defect neighborhoods of old or new sampled labels of j, because the reference factors of j depend on its unchanged parity. The P_i are disjoint. The total affected test measure over i!=j is at most R(N_j+N_j'), where N_j' is the redrawn count. Each private mixed integral changes by at most 8 times its affected measure (the product of the two sign differences has magnitude <=4). Circular distance is 1-Lipschitz and its square is 2 pi-Lipschitz on the bounded distance range. Thus the total score change is at most pi^2+16 pi R(N_j+N_j'). The count second moments and Efron-Stein inequality give Var(Q | D_U,parities)<=C m. Chebyshev and number of cores <=m/delta imply that, except O(1/m) conditional probability, linearly many pools have D_i>=d_*>0, with constants independent of B. Explicitly one may choose d_*^2<=c_0 delta/4; the high-score pools then contribute >=c_0 m/4, each by at most pi^2.

For such a pool put

    A_i^light = sum_(v in {a,a'},w in {b,b'}) mu(E_i(v) intersect E_i(w)).

Its conditional expectation given count and residual/parities is <=4 omega, as alternative labels are iid. Its light mixed phase error on U minus P_i, for EVERY exterior weight sign, is at most 4 A_i^light: only the intersection of one light touched row from each pair can contribute to the product of differences. The variables testing A_i^light>d_*/16 use only own pools, and are independent conditional on residual/parities. Choose omega sufficiently small, using Markov and the fixed lower fraction of high-score pools, so that except O(1/m) conditional probability at most half that fraction fails this test (Chebyshev for independent indicators suffices). We obtain >=g_* m good pools, where each has original D_i>=d_* and light mixed error <=d_*/4. All constants g_*,d_*,omega_0 may be chosen without B; B affects only the constants in the variance probabilities.

### 4.3 Activate and bound the sparse interactions

Independently activate each eligible pool with probability theta>0 to be chosen. With conditional probability 1-exp(-c_theta m) at least g_* theta m/2 of the preceding good pools are activated. Reveal all residual data, parities, counts, candidate pools, activation flags, all base labels, and all labels/choices of inactive pools and unpooled cores. Hide only the two bits of each activated pool. Under this reveal these four-option variables are independent uniform; we do NOT condition on the good-score events, which may have used the provisionally selected choices.

On a test label y in U, let the touched set consist of:
* the active owner i if y belongs to P_i (whether or not its actual factor varies);
* every active i with y outside P_i for which at least one of its four alternatives has y in its light defect set.

Let k(y) be its size. Reference factors of the two variable labels in any core multiply to 1. Write z_i(y,X_i) for their actual product; z_i=1 outside its touched set. The residual phase takes the form integral_U f_0(y) product_(i active) z_i(y,X_i) dmu(y), where f_0 includes the fixed labels and all base labels. The phase on each core test set depends only on its own hidden variable, since other count parities are fixed. Define single-core phase h_i(X_i) to include its core-test contribution and integral_U f_0(y)(z_i(y,X_i)-1) dmu(y).

For active i, the private mixed difference used in h_i may differ from its original score because the provisionally chosen alternative labels of other active cores have been replaced by reference factors in f_0. On P_i the affected measure is at most the measure touched by any other active light factor. Summed over active owners this is bounded by

    integral_U 1_(owner active) sum_(other active light touches) 1 dmu
       <= integral_U k(y)(k(y)-1)/2 dmu.

In fact the first integrand is at most k(y) on k>=2 since there is at most one owner. The absolute mixed-difference change is at most 8 times each affected measure. This bound is observable from the reveal, independent of the hidden choices.

Set q<1 to the four-option contraction in (6) at mixed distance d_*/2; put z=1/q>1. Define

    J_int=integral_U k(y) z^(k(y)) 1_(k(y)>=2) dmu(y).

For fixed y the touches by different cores are independent under the pre-reveal pool/activation law conditional on residual/parities. The owner has touch probability <=theta; each light touch has probability <=4 theta mu{x in M_i:y in E_i(x)}/lambda_i. Hence their sum is <=theta(1+4B/delta). For independent Bernoulli touches with sum probabilities t, the generating polynomial gives

    E[k(k-1) z^k] <= z^2 t^2 exp((z-1)t).

Since k 1_(k>=2)<=k(k-1), E J_int <=C_1 theta^2 m.

Also Var J_int<=C_2 m uniformly in theta<=1. Redrawing one independent pool/activation variable changes its touched set only on its private P_i and the union of the old/new four light neighborhoods, of total measure <=P+8R. Conditional on these old/new data this set is fixed independently of the other touches. If k_-i is the count of other touches, the integrand change is bounded by 2(k_-i+1) z^(k_-i+1). Cauchy-Schwarz for integration over the affected set, followed by the uniform Bernoulli moment bound E[(k_-i+1)^2 z^(2k_-i+2)]<=C (differentiate the generating polynomial at z^2; sum probabilities <=1+4B/delta), bounds the squared change expectation by a constant. Efron-Stein and <=m/delta core variables give the variance claim.

Choose a fixed c_J>0 sufficiently small in terms of g_*,d_*,q. Choose theta so small (depending also on B) that E J_int <=c_J theta m/2. Chebyshev gives J_int<=c_J theta m except O(1/m). A pool whose private mixed phase changes by >d_*/4 costs >d_*/32 of the affected private measure. Their number is <=32 J_int/d_*. Thus for c_J small enough at least g_* theta m/4 activated originally good pools remain with private mixed distance >=3d_*/4 under f_0. Their light mixed correction is <=d_*/4; their single-core h_i has mixed distance >=d_*/2. Consequently the number G of pools whose observable single-core factor has modulus <=q is >=g_* theta m/4, except O(1/m) probability over the reveal. This inference is legitimate although the earlier original scores used hidden choices: on the high-probability event of the FULL auxiliary experiment the observable G lower bound follows deterministically from the affected-set estimate and J_int. Therefore the complement of the observable bound has at most that failure probability under the marginal reveal law.

Finally partition U by its exact touched set T. Subtract the constant and single-core phases from the residual product phase. For |T|<=1 there is no interaction; for |T|>=2 the interaction psi_T(X_T) has absolute magnitude <=4 |T| mu(U_T). Expand exp(i sum_T psi_T) as a product of 1+(exp(i psi_T)-1). In each term the hidden coordinates outside the selected touched sets integrate independently; each unused good coordinate gives factor q, and at most sum_T |T| good factors are lost. For the selected interaction factors use |exp(i psi_T)-1|<=4|T|mu(U_T). The triangle inequality and 1+x<=exp(x) give the deterministic conditional estimate

    |E_hidden exp(i Phi)| <= q^G exp(4 J_int).

This includes arbitrary higher-order interactions and an owner at every touched private target. Decrease c_J so 4 c_J < (-log q)g_*/8. On the good reveal the bound is exp(-c theta m), elsewhere use one. All failures were O(1/m) or exponentially small. Thus |E exp(i Phi)|<=C/m+exp(-c m), and (8) with central Poisson extraction proves (13).

## 5. Consequences and exact remaining obstruction

* For exact disjoint private models a fixed relative shortage of approximate projective threshold mass gives exponential suppression even when the total private rates are large fixed constants. This strictly extends a small-private-rate sufficient condition for the constant-on-core target and transitive interiors.
* In the simultaneous dispersed-light model, the shortage threshold is lambda_i exp(-2R)-zeta; the price is the weaker O(m^-1/2) bound and a small overlap requirement (11). The latter can be chosen independently of the total incoming cutoff B. Thus the two-scale cutoff's large private sets need not all be small: non-threshold-rich private interfaces can be handled analytically rather than edited away.
* Conversely a divergent sequence satisfying the exact or diffuse hypotheses cannot have positive core coverage satisfying the stated fixed shortage. This is a new necessary structural condition within that class, not an implication from the entire frozen A46 partition.
* Threshold-rich neighborhoods are still possible. The local exact result does not force the private labels' full rows to be twins of their matched core ranks, nor does it constrain their internal residual tournament. We have not proved that they form an A140 ordered network, nor a rank-ready certificate for arbitrary shared exceptional labels. The light-overlap allowance also depends on the fixed private rate bound P; if P is itself taken to infinity as a light cutoff tends to zero, a new parameter compatibility argument is needed. The rare full-order energy branch is unchanged.

A signed core density whose rank-conditional mean tends weakly to zero can exhibit phase resonance even without private labels. Therefore this is deliberately not a replacement for the arbitrary-unary rank-ready count-smoothing theorem. The compactness and measure cancellation proofs above are analytic prose; accompanying finite diagnostics/Lean scalar algebra check only their stated discrete substeps. No original-solution count change.


## 6. Spatial threshold shortage and coverage corollaries

The signed-measure conclusion (1), rather than merely its total-mass consequence, gives a stronger version of every theorem above. Fix a closed interior rank interval I=[a,b] subset (0,1), of positive length. Define

    d_I(y)=inf_(t in I,c=+-1) integral |R(y,x)-c tau_t(x)| dp_X(x),
    T_(tau,I)=nu{d_I<=tau}.

The proof of uniform mixed witnesses is unchanged with condition (4) replaced by

    T_(tau,I) <= |lambda integral_I g(t) dt| - zeta.             (14)

Indeed the core signed mass on I is continuous under weak-* convergence of g (the indicator of I is in L1). The distance d_I has the same grid approximation argument, including endpoints of I. Its zero set consists exactly of projective threshold rows at thresholds in I, and the limit measure of that zero set is bounded by the right side of (14). Exact rigidity (1) gives at least lambda integral_I |g|, a contradiction. Thus fixed spatial shortages cannot be hidden by arbitrarily much threshold mass concentrated at other ranks.

In Section 3 condition (7) may be replaced by T_(i,tau,I)<=lambda_i |I|-zeta, since the core unary weight is constant on a missed private neighborhood. In Section 4 replace A_i by the signed integral over the rank interval I and T_i by T_(i,tau,I); its expectation conditional on P_i missed is >=lambda_i |I| exp(-2R). All bounded-difference, score and activation estimates persist without change (absolute integrals only decrease when restricted to I). Thus the robust condition (12) can be replaced by

    T_(i,tau,I) <= lambda_i |I| exp(-2R)-zeta.                  (15)

The local lemma and all constants may depend on the fixed I. A finite list of candidate intervals can also be used: retain a positive fraction sharing one interval. In a divergent sequence within either model, for every fixed I,tau,zeta the total core rate on which this shortage occurs must be o(m) (otherwise apply the theorem on a subsequence of positive coverage). This is a genuine necessary spatial supply condition.

There is also a simple aggregate corollary not requiring any threshold-profile analysis of individual private neighborhoods. In Section 3 assume only the structural hypotheses and that the cores cover rate >=alpha m with fixed alpha>1/2. Then their disjoint private sets have total rate <=(1-alpha)m. Thus

    sum_i (lambda_i-T_i(tau)) >= (2 alpha-1)m.

For zeta=(2 alpha-1)delta/2, the terms with lambda_i-T_i<zeta contribute at most zeta m/delta, while each other term is <=L. There are therefore >=(2 alpha-1)m/(2L) cores satisfying (7), of positive total coverage. The exact-private exponential bound follows for arbitrary private profiles and any fixed upper bound P on private rates. In Section 4 the same argument applies if alpha exp(-2R)>1-alpha, with 2 alpha-1 replaced by alpha exp(-2R)-(1-alpha), and omega chosen for the retained coverage. Neither aggregate condition is assumed in the general two-scale extraction (whose retained fraction may be tiny).
