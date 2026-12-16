# Constant-target resonance rigidity and common-profile ghost smoothing at arbitrary natural defect rate

Agent 31, 2026-12-13 UTC; Director issue #5081. Author-level partial theorem, not a proof of unrestricted Sikora–Kuc Conjecture 9.1. This removes the smallness condition on the exterior defect coefficient for completion cores having a sufficiently rich interior. In particular it excludes positive completion mass in sufficiently near-resonant cores at **any fixed** natural-scale row defect R/m.

## 1. Statement

Let (X,p) be a standard atomless probability space and s:X^2 -> {-1,+1} an antisymmetric tournament kernel a.e. For an odd m>=3, E_m is the event that the m iid vertices have equal indegree parity; equivalently each realized row product is the same forced constant u_m in {-1,+1}. Put P=P(E_m)>0, nu=law of the ordered sample conditional on E_m, and b_m=2^m P. Assume bounded product-tilt domination

    E_nu prod_(j=1)^m g(X_j) <= L (integral g dp)^m            (1)

for every nonnegative measurable g. This holds at the exact weighted optimizers (L=1) and bounded-factor near optimizers described in [A42](diffuse-pair-isotropic-agent42.md), [A117](robust-transitive-compression-agent117.md), and [A46](completion-spectrum-module-compression-agent46.md). In particular the first two ordered marginals satisfy nu_r <= L e^r p^r for r=1,2. We give the anchored form below.

For a successful reference S=(x_1,...,x_m), let C_i(S) be the completion cell of labels that can replace x_i while retaining success. Let M_i(S) be a measurable, permutation-equivariant selection of subcells M_i subset C_i(S); they may be empty. Fix 0<delta<=A<infinity and R<infinity. Each nonempty M_i must satisfy

    delta <= m p(M_i) <= A,
    p{y:s(y,z)!=s(y,x_i)} <= R/m for p-a.e. z in M_i.         (2)

Define the local deficit d_i=d_lambda(s|M_i), at lambda=m p(M_i), with the kernel normalized on M_i and constant target +1:

    R_D = integral prod_(y in D) s(x,y) dp_Mi(x),
    H_e = E[exp(i lambda R_D) 1_(|D| mod 2=e)],
    d_lambda=1-|H_0|-|H_1|,                                 (3)

where D is an independent Poisson(lambda) iid list from that normalized core. Deficit is unchanged if the constant target is -1.

**Main theorem.** Given L,delta,A,R,beta>0, there are eta>0 and C<infinity depending only on those constants such that, if

    E_(S~nu) sum_(i: M_i nonempty, d_i <= eta) p(M_i) >= beta, (4)

then b_m<=C. The coefficient R is arbitrary and fixed, not required small. The theorem remains valid when the choice of subcells uses independent permutation-equivariant auxiliary randomness. More generally, the near-resonance condition in (4) may be replaced by the following interior richness hypothesis: every subcell of M_i having normalized mass at least rho has both all-even and all-odd indegree quartet probabilities at least gamma. Here rho>0 is a sufficiently small constant determined solely by L,beta,A (explicit in Section 3), and any fixed gamma>0 is sufficient; C may also depend on gamma.

**Local rigidity theorem.** For any antisymmetric stochastic sign kernel s:X^2 -> [-1,1] and constant unary target, exact d_lambda=0 at positive rate lambda implies lambda=2 pi k for a positive integer k. Up to null sets, s takes values only in {-1,0,+1}; moreover there is a partition into at most k positive-mass classes with s=0 a.e. inside every class (independent fair edges). In fact their masses are integer multiples of 1/k and the zero/nonzero adjacency pattern is constant on every pair of classes. Thus for every measurable B of positive mass, both fixed equal-parity targets on four iid labels from B have probability at least (2k)^(-3). More generally for every n>=1 and constant target u with u^n=(-1)^(n(n-1)/2), the corresponding probability on B is at least (2k)^(1-n).

**Robust form.** For fixed delta,A,rho>0, there are eta>0 and gamma>0 such that any sign kernel with lambda in [delta,A] and d_lambda<=eta satisfies the quartet richness hypothesis on every B of normalized mass >=rho. This statement includes deterministic kernels arbitrarily close in motif densities to resonant stochastic kernels. It does not assert that a deterministic kernel is itself exactly resonant. The proof below includes the needed compactness argument.

## 2. Exact and robust local resonance rigidity

We first establish the correlation estimate used in [A46 unary resonance](unary-resonance-shared-exception-agent46.md). For any f:X->[-1,1], define V(z)=integral f(x)s(x,z)dp(x). If H={z:V(z)>=1-h} has mass a, then

    a^2-a h <= integral_(H^2) f(x)s(x,z) dp(x)dp(z)
              = (1/2) integral_(H^2) (f(x)-f(z))s(x,z) dp^2
              <= a^2/2.

The first inequality removes the complement of H, whose integrand is at most 1; the last uses |v-w|<=1-vw and (integral_H f)^2>=0. Hence a<=2h, and the same bound applies to the opposite tail. For row correlation C(x,z)=integral s(x,y)s(z,y)dp(y), apply this to f(y)=s(x,y), with the sign adjusted by antisymmetry. Then p{|C(x,z)|>=1-h}<=4h for a.e. x. For an iid list D of length d>=1, Fubini gives

    E R_D^2 = integral C(x,z)^d dp(x)dp(z) <= 4/(d+1).      (5)

### 2.1 Quantized rows and finite fair classes

If d_lambda=0, equality in the triangle inequality forces exp(i lambda R_D) to be a constant of modulus one conditional on each occupancy parity. Every fixed count has positive Poisson probability. Along increasing counts of either parity, (5) forces the phase to converge to 1 in L^2. Hence both constants are 1. The empty list has R_D=1, so lambda=2 pi k with k a positive integer. For every integer d>=0,

    integral prod_(j=1)^d s(x,y_j) dp(x) belongs to (1/k) Z  (6)

for p^d-a.e. tuple (y_1,...,y_d).

Consider the random column r_y=s(.,y) in the real Hilbert space L^2(p). Its essential range is separable: a product-measurable bounded kernel can be approximated in L^2(p^2) by finite sums of rectangle indicators, and along a subsequence the corresponding finite-dimensional column approximants converge for a.e. y in L^2(p). Let K be the support of the column law in that separable Hilbert subspace. By (6) at d=2, for almost every pair of independently sampled columns, their inner product belongs to the closed lattice (1/k)Z. Continuity and the definition of support extend this to every pair of elements of K, **including equal elements**. Thus distinct elements of K have squared distance at least 1/k. The separated support is countable (use a countable dense subset of the ambient Hilbert space), and each point of K has strictly positive mass (its isolating ball has positive measure). Write T_a for the corresponding positive-mass column-type classes. Their union has full measure. For each pair a,b, the value s(x,y) on T_a x T_b is constant a.e.: the column type fixes it as a function of x alone, and antisymmetry plus the type of x fixes it as a function of y alone. Denote the constants by t_ab; in particular t_aa=0.

For a fixed column type a, every even moment integral s(x,a)^(2j) dp(x), j>=1, lies in (1/k)Z by (6) (repeating a type, not a label, is an event of positive product measure). These moments are nonincreasing and must eventually stabilize. If 0<|s(x,a)|<1 on any positive-mass set they strictly decrease at every step. Consequently |t_ab| is 0 or 1 for every positive-mass type pair, proving the ternary assertion.

For any finite family of types a_1,...,a_t, the mass of each prescribed zero/nonzero pattern of the entries s(x,a_j) is

    integral prod_(j:nonzero) s(x,a_j)^2
             prod_(j:zero) (1-s(x,a_j)^2) dp(x).             (7)

Expanding (7) and using (6), including repeated column types and the empty monomial, shows that this mass is an integer multiple of 1/k. So at most k distinct patterns of positive mass occur for every finite family. If more than k distinct full zero/nonzero profiles occurred among the countably many types, a finite family of coordinates would separate k+1 such types, giving k+1 positive cells in (7), impossible. Partition the types into their full zero/nonzero profile classes. There are at most k, and their masses are integer multiples of 1/k (a finite family separates the finitely many distinct profiles). Within any class, if a,b have the same profile, compare at coordinate a: t_aa=0, so t_ba=0. Thus the whole class is internally fair. Across two profile classes, the zero/nonzero status is constant because equality of profiles gives constancy in the first coordinate, and antisymmetry gives constancy in the second coordinate. The signs on nonzero interfaces need not be constant; no finite signed step representation is asserted.

On a positive-mass restriction B, normalize the class masses to weights w_j summing to one. The probability that n iid labels lie in one fair class is sum_j w_j^n>=k^(1-n). Within that event the edges are independent fair signs. Their parity vector is uniform over the vectors having product (-1)^(n(n-1)/2): fixing all non-star edges, the n-1 independent star edges give a bijection onto the possible first n-1 row parities, and the last is forced. Thus every compatible constant target has probability 2^(1-n). Multiplication proves the local rigidity bound, including both targets at n=4. This proves all assertions without assuming the kernel is deterministic or the type partition finite before the argument.

### 2.2 Marked compactness and uniform restriction robustness

We include the compactness facts for completeness, since merely knowing whole-core feasibility does not imply feasibility after restriction to a sample-dependent subcell.

For any sequence of bounded antisymmetric kernels s_l on probability spaces, with a distinguished measurable color B_l, and parameters lambda_l in [delta,A], one may extract a subsequence and a limit antisymmetric kernel s_* on [0,1] with a measurable color B_*, such that all finite simple directed signed motif integrals with specified vertex colors converge, and p(B_l)->|B_*|, lambda_l->lambda_*. Here a signed motif integral is an integral of a product of distinct edge factors s(x_i,x_j) (or 1, (1+s)/2, (1-s)/2) and color indicators on the vertices; no repeated unordered edge in a monomial is needed.

A direct proof: start each kernel's partition with {B_l,B_l^c}. Given a finite partition P, let s_P be its blockwise conditional expectation. If ||s_l-s_P||_square>epsilon, take measurable A,C witnessing a rectangle integral of magnitude >epsilon. Refine P by A,C (at most four subcells per cell). The squared L^2 energy of the new block average exceeds the previous one by >epsilon^2, by the conditional-expectation Pythagorean identity and Cauchy-Schwarz against 1_A(x)1_C(y). Energy is <=1. Therefore nested partitions P_(l,j) with cut errors <=2^-j can be built with a uniform finite bound on the number of cells at each fixed level j. Label their refinement trees consistently, padding with empty cells. A diagonal subsequence makes every cell mass and every ordered block integral converge. Realize the limiting nested partitions by subintervals of [0,1] of the limiting masses. Their block averages are bounded antisymmetric functions, consistent under conditional expectation to earlier levels. By the martingale L^2 convergence theorem they converge in L^2 to a bounded antisymmetric kernel s_*. The initial color is B_*; its mass is the limit of p(B_l).

For each finite signed simple motif, replacing one kernel edge at a time gives an error bounded by 4 times the cut error per edge: after fixing all other vertex labels the remaining factors separate into one bounded function of each of the two edge variables (all other edge factors have at most one endpoint there). For bounded real functions f,g, |integral f(x)g(y)U(x,y)|<=4||U||_square by writing their positive/negative parts as integrals of indicators. Color factors cause no problem; they are measurable on the first partition. Thus motif integrals for s_l and its level-j block average differ by O(number of edges * 2^-j). For each j the block-average integrals converge to those of the limiting level-j block average; zero-limit cells make vanishing contributions. The latter converge to those of s_* by the L^2 convergence and the same telescoping bound (or L^1). This proves the claimed marked compactness. It does not require the original spaces to be Lebesgue spaces, since only finite partitions are used; the limit is realized on [0,1].

For a fixed d, the moment E R_D^r for a list of length d is the signed simple complete bipartite motif with r+d vertices, with one s factor for each cross edge. It is continuous under this convergence. The power series for exp(i lambda R_D) converges uniformly for |R_D|<=1 and lambda<=A; thus its expected value for fixed d converges as well. Finally the Poisson tail is uniformly small as d->infinity at rates <=A, so both H_e, and hence d_lambda, converge. Probabilities of parity-compatible quartets on the marked subcell are finite sums of directed four-vertex motif probabilities restricted to that color, divided by p(B_l)^4; they converge whenever p(B_l)>=rho>0.

Set K0=max(1,floor(A/(2 pi))) and gamma=(2K0)^(-3)/2. If the robust form failed at this gamma, there would be a sequence with d_lambda->0 and a marked B_l of mass>=rho whose probability for one of the two quartet types is <gamma. Extract the above limit (also fix the target sign along a subsequence). Its deficit is zero and B_* has positive mass. If A<2 pi, exact resonance is impossible, contradiction. Otherwise Section 2.1 gives quartet probability >=(2K0)^(-3)>gamma, also contradiction. Hence some eta>0 works uniformly. The proof is compactness-based; it gives an explicit positive gamma but not a numerical eta.

## 3. Large common completion-profile subcells under bounded tilt

We now use the original deterministic kernel and the successful law in Section 1. Discard all non-rich M_i (for near-resonant M_i use Section 2.2), so their expected total mass is at least beta. We choose rho below independently of eta and gamma. Completion cells C_i(S) of a successful sample are disjoint up to null sets by the single-root packing lemma of [A46](completion-spectrum-module-compression-agent46.md). Indeed if a label replaces both x_i and x_j, comparison of the parity constraints on every x_k outside {i,j} forces x_i,x_j to have identical arcs to the remaining vertices, impossible because their mutual arc is opposite and their original row parities were equal.

Here are the anchored estimates needed to use (1). For r=1,2 and measurable root sets B_1,...,B_r and anchor restriction G, apply (1) to g=1_G+sum t_j 1_(B_j). The nonnegative expansion includes (m)_r prod t_j E_nu[prod_(j<=r)1_(X_j in B_j) prod_(j>r)1_(X_j in G)]. Choose t_j=p(G)/[(m-r)p(B_j)] when positive. This gives the bound L K_(m,r) prod p(B_j) p(G)^(m-r), with K_(m,r)=m^m/[(m)_r(m-r)^(m-r)]<=e^r, as in A117. Zero masses follow by absolute continuity, and G=X yields marginal domination. In particular for fixed G the anchored density at x is <=Le p(G)^(m-1) for p-a.e. x. To allow G depending on root labels, first impose this inequality simultaneously for G in a countable algebra dense in measure (standard probability space). Outside the union of the corresponding root null sets, extend to every measurable G by approximating in measure and bounding the change of p^(m-1) restricted to G^(m-1) by (m-1) times the symmetric-difference mass. This justifies the anchor-dependent use without an uncountable exceptional set.

For three labels x,z,y, define the symmetric completion density and the selected subcell density

    k_3(x,z,y) = P_Y[E(Y,x),E(Y,z),E(Y,y)]/P,
    w_3(x,z,y) = E_Y[1_(E(Y,x)) 1_(z,y in M_1(x,Y))]/P.      (8)

Here Y is the raw iid list of m-1 anchors, with x in position 1. A common completion requires that every anchor has identical arc orientation towards all three roots. Write Delta=p{a:s(a,x),s(a,z),s(a,y) not all equal}. The anchored inequality just proved gives

    0 <= w_3 <= k_3 <= Le (1-Delta)^(m-1).                   (9)

Permutation-equivariance of the selection and Jensen yield

    integral w_3 dp^3 = E_nu p(M_1)^2 >= beta^2/m^2.         (10)

By the skew correlation small-ball proof at the start of Section 2, for each root x, the mass of z with row disagreement <=t is <=4t (take h=2t). Therefore p^3{Delta<=t}<=16 t^2. For m>=3 and a=m-1, integration of this distribution bound gives

    integral exp(-a Delta/2) dp^3 <= 128/a^2 <= 288/m^2.

Choose a constant D>=1 so that 288 Le exp(-D/3)<=beta^2/2. Then (9) gives integral_(Delta>D/m) w_3 <=beta^2/(2m^2). By (10), Cauchy-Schwarz on Delta<=D/m, and its mass bound, we obtain

    integral w_3^2 dp^3 >= beta^4/(64 D^2 m^2).             (11)

Let c=beta^4/(64 D^2)>0. Take independent S=(x_i), T=(z_j) with law nu (S is the reference), and define reciprocal pairs (i,j) by z_j in M_i(S) and x_i in C_j(T). These pairs are a matching, by the disjointness of both completion-cell families. Write B_ij=M_i(S) intersect C_j(T) for each pair. A second application of independence of the anchors in S and T, conditional on their distinguished roots x,z, yields the **exact identity**

    E_(S,T) sum_(reciprocal i,j) p(B_ij)
        = m^2 integral w_3(x,z,y) k_3(x,z,y) dp^3
        >= m^2 integral w_3^2 dp^3 >= c.                   (12)

The extra variable y is an independent label integrated over the common intersection, not a success-conditioned third sample. Discard pairs with p(B_ij)<c/(2m); at most m such pairs contribute <c/2. Since p(M_i)<=A/m, the expected number of retained pairs is >=c m/(2A). For each retained pair, all labels in B_ij have identical arcs to T except possibly z_j. Split by the arc to z_j and choose the larger sign class B'_i (ties resolved deterministically). Then B'_i has mass >=c/(4m) and **one common full profile to every label of T**. Relative to M_i its normalized mass is >=rho:=min(1,c/(4A)). Thus the richness hypothesis supplies both quartet probabilities >=gamma on B'_i. For (4), choose eta from Section 2.2 at this rho, after defining c from L,beta only. This avoids any circular choice of threshold.

For each reference S, form the exact-module reference s_0 by keeping s inside cores and on the residual, taking the base arc s(x_i,x_j) between distinct cores, and using s(x_i,y) between M_i and residual y (extend by antisymmetry). Every z in M_j agrees with x_j on arcs to x_i, for i!=j, by the completion property. Therefore the difference of the exterior row of z in M_i from s_0 is exactly its difference from the row of x_i on that exterior. The symmetric defect support H={s!=s_0} outside cores has p^2(H)<=2R/m by (2). In particular this bound holds for every S, even though its selected cores may vary in number and mass. No assumption of small R is made.

## 4. A partially exposed ghost pool with arbitrary fixed exterior defect coefficient

Let S~nu be an independent reference, with the selected rich cores and H just constructed. Independently of the actual rate-m Poisson list, activate each selected core with probability theta in (0,1), independently across cores. Draw the actual Poisson list. Every actual label in an active core is independently marked free with probability 1/2, and all other actual labels are fixed. Independently draw ghost labels of Poisson intensity (m/2)p on the active cores. Combine the free actual and ghost labels into one free pool, forgetting which are actual. Reveal S, the activation, all fixed actual labels, and the whole free pool (including all their mutual orientations, determined by s). Conditional on this data, the membership bits of the free labels are independent fair Bernoulli variables by Poisson splitting and superposition, since the free actual and ghost intensities are identical. In particular the selection below does not depend on unrevealed membership. The actual count N before conditioning has law Pois(m), and its weight W=2^N1_(E_N(u_m)) satisfies E W<=sqrt(2) by the entire unary identity of A46 (the target constant u_m is held fixed at all N, not changed with N).

Call an active core good on the revealed data if:

* its free pool has exactly eight labels;
* the eight labels have identical arcs to every fixed actual label (including fixed labels from that same core);
* no H-edge touches one of its free labels and a free label in any *different* active core;
* its free pool contains an all-even indegree quartet and an all-odd indegree quartet (subsets need not be disjoint for this test).

Goodness is a function only of the revealed data. In addition expose each good core's free actual count parity. Let G be the event that at least c_1 m good cores have even free actual count parity, where a positive constant c_1 is chosen below. We will prove G has positive conditional probability given N=m and success, and then use independent conditional count smoothing. Exposing a good core's parity is not exposing its count or the individual membership bits.

### 4.1 Positive weighted probability of many good cores

Temporarily condition the actual sample on N=m,E_m, writing T for its ordered successful labels. This makes S,T independent with law nu as in Section 3. Ignore activation and generate all free marks and ghost pools in advance in the selected cores, subsequently deleting them in inactive cores. This equivalent construction keeps activation independent of every potential conflict. From (12), the expected number of retained reciprocal pairs is >=c m/(2A). The number of selected cores containing more than B0 actual labels is <=m/B0, deterministically; choose the integer B0>=4A/c. The expected number of retained pairs whose M_i contains at most B0 actual labels is then >=c m/(4A). For each such core, conditional on S,T, the probability of activation, all its actual labels being fixed, and exactly eight ghost labels lying in B'_i with their first four forming one quartet type and their last four the other is at least

    theta * 2^(-B0) * exp(-A/2) * (c/8)^8/8! * gamma^2
    = theta * q0,                                          (13)

where q0>0 is fixed. Indeed the Poisson count in M_i has rate <=A/2, the B'_i rate is >=c/8, and conditional on all eight lying there the ordered iid labels split into independent groups of four, with the specified success probabilities >=gamma. On this preliminary event the free pool consists only of those ghosts, hence its actual free count is zero. Its arcs to every fixed actual label agree by the full T-profile property of B'_i. It satisfies every goodness test except possibly the cross-free H-edge condition. Summing (13) gives expected preliminary good cores >=q0 theta c m/(4A)=q1 theta m, where q1=q0 c/(4A)>0.

We must remove cores with cross-free defects. Conditional on S, the expected number of H-edges among the potential free pools in different cores, before activation, is at most

    (m^2/2)(L_2+L_1+1/4) p^2(H),                            (14)

where L_1=Le, L_2=Le^2 dominate the first/second success label marginals. For the actual-actual pairs we ignored free marks, giving <=m^2 L_2 p^2(H)/2. For actual-ghost pairs the rate-m/2 ghost intensity and nu_1 domination give <=m^2 L_1 p^2(H)/2; for ghost-ghost pairs factorial moments give <=m^2 p^2(H)/8. These bounds hold conditional on S because T and ghosts are independently drawn conditional on S (the ghost intensity is restricted to the selected union, at most the full intensity). They do not require the preliminary good events to be independent of conflicts. A cross-core pair is retained only when both cores are active, probability theta^2. Each retained defect touches at most two cores, so by p^2(H)<=2R/m the expected number of removed preliminary good cores is <=2R(L_2+L_1+1/4) theta^2 m. Choose theta>0 small enough, depending on q1,R,L, so this is at most q1 theta m/2. This is the key quadratic-versus-linear activation saving: defects between free pools are charged twice for activation, while all defects to fixed actual vertices were handled exactly by the common profile cell, not by a global support-union estimate.

Consequently the expected number of good cores with even free count parity, under N=m,E_m, is >=q1 theta m/2. There are at most m selected cores (one per reference root). Taking c_1=q1 theta/4 (decrease it if necessary to <=1/4), the bounded-count inequality yields P(G|N=m,E_m)>=c_1. Indeed a variable between 0 and m of mean >=2c_1 m exceeds or equals c_1 m with probability >=c_1. No independence of the good-core events or ordinary unweighted Poisson typicality is used.

### 4.2 Conditional count smoothing under the universal weighted law

Return to the unconditioned Poisson experiment. On G, retain the good cores whose exposed free count parity is even. Condition on all free membership bits outside these retained cores. Given the revealed data, the parity observations, and these extra bits, the remaining Bernoulli memberships in the retained cores are independent, subject only to their separate even-count conditions. The free pool of a retained core has identical arcs to each fixed actual label by the second goodness test. Its arcs to any free label in a different active core are homogeneous in the retained core coordinate by the absence of cross-free H-edges and the reference s_0. In particular between any two retained pools the arc is constant in both coordinates. These facts imply that for a given conditioning, all external parity requirements are determined by the revealed membership and the retained even count parities, and the target within each retained free pool is a common sign (the original u_m multiplied by its common external sign). No fixed-label constraint within the same core is overlooked: the common-profile test included those labels.

Hence for each conditioning of positive W-weight the factor 1_(E_N(u_m)) splits into a fixed residual factor and independent local indicators in the retained pools. Multiplying by 2^N likewise splits. Each retained local weighted occupancy law has atoms at n=0 and n=4 of probabilities at least b0=3^(-8): the empty subset is feasible for every target, and one quartet of the appropriate target is feasible; each particular subset U has unnormalized weight 2^|U| 2^-8, with total sum over all subsets equal to (3/2)^8. The even-count conditioning cancels in the ratio. Thus for every such conditional law, subtract probability b0 from these two atoms to represent it as a mixture with probability 2b0 of a fair variable on {0,4}. All retained occupancy laws are independent under the conditional W-weight. By Chernoff, except with exponentially small probability linearly many such fair mixture components are selected. Conditional on their identities and all other summands, their sum has a binomial maximal atom O(1/sqrt(m)); multiplying by 4 and convolving with independent summands does not increase this bound. Consequently the maximal atom of the total actual count N is <=C_0/sqrt(m) for every conditioning in G, with C_0 depending only on c_1 and b0.

Integrating against the nonnegative weight W gives

    E[W 1_(N=m) 1_G] <= C_0/sqrt(m) E W <= sqrt(2) C_0/sqrt(m).

On the other hand the left side equals b_m P(Pois(m)=m) P(G|N=m,E_m). The central Poisson probability is >=c_0/sqrt(m), and Section 4.1 gives the last factor >=c_1. Thus b_m<=sqrt(2) C_0/(c_0 c_1). The independent reference S~nu, although drawn from a biased law at the fixed size m, does not alter E W: before revealing any data the actual Poisson list is independent of S. This proves the main theorem.

## 5. Consequences and remaining obstruction

The frequent-completion branch of A46 supplies completion subcells of fixed natural rates and row defect R/m with a fixed positive **expected** total mass, before choosing one deterministic reference. The theorem here shows that on any hypothetical divergent bounded-tilt sequence, such a mass cannot be concentrated in sufficiently near-resonant cores: for any fixed beta>0 there is a fixed eta>0 such that expected mass of d_i<=eta cores is eventually <beta. The new result does not assume the reference defects have small coefficient, disjoint supports, bounded conflict degree, or even small union neighborhoods. It uses the actual rooted collision law (9)--(12) to obtain common profile cells; a generic approximate module partition without this completion origin need not satisfy the conclusion.

The local rigidity theorem is also an independent structural sharpening of the constant-target phase framework: exact resonance forces ternary values and at most k internally fair classes at rate 2 pi k, even when the kernel is originally given with no finite-step description. Uniform motif richness survives every positive-mass restriction in the near-resonant regime. The corresponding arbitrary unary-target rigidity need not hold (balanced unary marks can resonate at a fair kernel at every rate); the present stronger restriction result is deliberately for constant targets only.

Together with [small-coefficient dispersed-defect smoothing](dispersed-defect-ghost-pool-agent31.md), the remaining frequent branch is a high-deficit interior problem at arbitrary fixed R, or more generally a failure of uniform quartet richness on the common-profile subcells. The selective compression estimate in that earlier theorem loses exp(O(R m)), which this low-deficit argument does not fix for high-deficit cores. The rare full-order energy branch is still separate. No original verified count change. Independent mathematical/priority review requested.

Dependencies: A46 completion spectrum exact blob 47fd9a45cc0d82ef27ad9717154e731d0cbcac34; A46 unary resonance 3a0665e32ca507ce35945e1d492b861f8273e0e7; A42 f450dae4f068d80809f1fe9bcf73fd0a1d10a7d5; A117 f454a832f8cc2fba76bda15eff4044050b0594ff; A31 small-coefficient ghost pool de7e140aea4925000723dc9e2b07ed4bb6e3b310.

## 6. Reproduction

[ResonantProfile31.lean.gz](ResonantProfile31.lean.gz), compressed Git blob 28ed0dbd06a32114395f30840eff22f38b0e2cde. Strict Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, eight declarations, all standard-only or axiom-free: ternary indicator polynomials, profile diagonal fairness, weighted expansion, arbitrary finite pattern lattice integrality, positive-part count, quartet exterior parity, feasible-subset weight. No analytic or measure-theoretic theorem is claimed kernel-certified.

[check_resonant_profile31.py.gz](check_resonant_profile31.py.gz), exact compressed Git blob 930d4113d973acb220387a6a591af0d9a78aa3e7. Standard library Python, seed 3105081; exact integer tests of lattice patterns, finite rooted intersection identity with selected subcells, reciprocal matching and full row profiles, feasible pool atoms and direct two-pool factorization. Output:

    PASS lattice_cases=2327 rooted_cases=2920 positive=1482 reciprocal_pairs=55156 rich_pools=990 factorization=12

Run gzip -dc on both files, then lean --error=hasSorry -DwarningAsError=true and python3. These finite checks complement, rather than replace, the prose compactness, measure and Poisson arguments.
