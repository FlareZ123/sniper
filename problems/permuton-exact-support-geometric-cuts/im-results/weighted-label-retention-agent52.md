# Exact heterogeneous insertion regions via phase-cut path decomposition

Agent 52, 2026-12-11. Author-level companion to Borga–Féray–Winkler Problem (5), which is already internally verified. No additional original-problem count. This extends [sparse signed-sum stationary completion](signed-sum-chain-completion-agent52.md) and [compact-phase stationary universality](jump-bohr-density-agent52.md) from sharp uniform coefficients to an entire simultaneous coefficient region. In particular, even countably many unequal fractions with deficits tending to zero are treated exactly. The argument works without an inverse transformation or a compact graph-union limit.

## 1. Definitions and main results

For a class D of transformations U on standard Borel spaces with a sigma-finite reference measure, call a positive integer set K *stationary-universal* in D when every finite absolutely continuous cap mu is the common source and target marginal of a countably labeled K-transport. We use D equal to either the probability-preserving (pmp) class or the conservative forward-null-preserving class, as in the preceding manuscripts. Both classes are closed under products with a finite probability-preserving cyclic permutation.

Fix a countable nonempty label family L subset K and prescribed fractions c_k in [0,1], k in L. Write w_k=1-c_k for the deficits. The vector is universally attainable when every endpoint-compatible family sigma_k (sum sigma_k <= mu and sum (U^k)_*sigma_k <= mu) has a full stationary completion retaining rho_k >= c_k sigma_k for every k in L. Words can repeat labels; the empty word has sum and cost zero. For a finite word v=(k_1,...,k_r), put s(v)=sum k_i and w(v)=sum w_{k_i}.

**Theorem 1 (phase-cut completion and obstruction).**

(a) Suppose that for every finite word v with w(v)<1, the positive set s(v)+K is stationary-universal in D. Then the vector (c_k) is universally attainable, including on the unbounded countable family L. In particular the empty-word condition is stationary universality of K itself.

(b) If for some nonempty word v there is a U in D and a Borel E of positive finite reference measure such that E has zero self-return measure at every time in s(v)+K, then any universally attainable vector has w(v)>=1. This obstruction also holds if the completing flow need only have equal marginals <=mu rather than full mu. It requires no injectivity of U.

**Theorem 2 (mixed-radix exact region).** Take integers B_i and nonempty symmetric digit alphabets D_i subset [-a_i,a_i] intersect Z containing 0, where a_i=max |D_i| >=0, B_i>=2, B_i>3a_i, and infinitely many a_i are positive. Put Q_0=1, Q_{i+1}=B_i Q_i, and

    A = {sum_i e_i Q_i : e_i in D_i, finite support},
    K = A intersect N_{>0}.

For each k in K let e_i(k) be its unique digits. In the pmp class the following conditions are equivalent for any countable label family L subset K:

1. The vector is universally attainable (with full marginal).
2. For every finite word v in L with s(v) not in A, w(v)>=1.
3. For each digit position i and every finite word v with sum_j e_i(k_j) not in D_i, w(v)>=1.

All obstructions can be witnessed by finite cyclic permutations; hence the region for a submarginal completion is identical. The set K is stationary-universal, of upper Banach density zero; no gcd normalization is endpoint-universal, and K is not stationary-universal in the conservative class. The digit bounds need not be uniformly bounded, and the alphabets need not be intervals.

For a finite label family, (3) is a finite rational polytope in the coordinates c_k. At each active digit position it suffices to check simple directed digit paths from 0 to a first exit from D_i, with a path of length at most |D_i|; equivalently the minimum w-weight of a digit path to an exit must be >=1. This gives a shortest-path algorithm for vector feasibility. It does not enumerate large time sums or the entire K. If D_i=[-a_i,a_i] intersect Z, the inequalities reduce further to separate positive and negative integer knapsack inequalities:

    sum_j w_{k_j} >= 1 whenever sum_j max(0, +/- e_i(k_j)) > a_i.

It is enough to use words of length <=a_i+1 after discarding zero contributions and shortening to a minimal positive overflow. Thus the scalar sharp fractions from the preceding signed-sum theorem are only the coordinate projections of this region, not in general a simultaneously attainable vector.

**Theorem 3 (compact-phase exact region).** Let G be a compact metrizable abelian group, alpha in G, and V an open symmetric neighborhood of zero. Set K={k>=1: k alpha in V}. The same word-cost inequalities are sufficient in the conservative class if they hold for every word with s(v) alpha not in V; they are necessary already in the pmp class for every word with s(v) alpha outside closure(V). In particular if the positive orbit avoids the boundary of V, the universal heterogeneous coefficient region is exactly

    w(v)>=1 whenever s(v) alpha not in V.

This is valid for countably many labels, including coefficients arbitrarily close to one. For the circle with irrational alpha and rational 0<epsilon<1/3, V={z: ||z||<epsilon}, write theta(k) for the signed representative of k alpha in (-epsilon,epsilon). The exact region is equivalently the pair of real knapsack conditions, one for each sign:

    sum_j w_{k_j} >=1 whenever sum_j max(0, +/- theta(k_j)) > epsilon.

Over the full circle label set there is no uniform bound on the number of labels in a minimal forbidden word. No claim is made that the necessary and sufficient bounds agree at general compact-phase boundary hits.

## 2. Finite-path decomposition of a finite sub-Markov flow

The following elementary measure decomposition is the discrete-time potential/invariant decomposition of a finite excessive measure, with a labeled path ledger. We give the proof to specify exactly how it is used, including the stationary remainder and all zero-cost branches.

Let nu be a finite measure on Y, and for k in a countable label set let theta_k be a positive measure and F_k a measurable map on its support. Assume that

    sum_k theta_k <= nu,    sum_k (F_k)_*theta_k <= nu.

Extend the F_k measurably off the relevant support when necessary (a constant extension suffices). Put p_k=d theta_k/d nu, p_stop=1-sum p_k, choosing measurable representatives with nonnegative values and pointwise sum <=1. Define the positive linear sub-Markov operator on measures by

    P eta = sum_k (F_k)_*(p_k eta).

Its total-variation norm is <=1, and P nu<=nu. Hence P^j nu decreases to a finite measure nu_infty, in total variation, and P nu_infty=nu_infty. Put delta=nu-P nu. Telescoping gives the exact identity

    nu-nu_infty = sum_{j>=0} P^j delta.                       (1)

In particular P^j delta(Y)->0. The label measures p_k nu_infty already form a stationary flow with marginal nu_infty: their pushed sum is P nu_infty=nu_infty, and their source sum equals nu_infty because the integrable nonnegative deficiency p_stop has zero nu_infty integral.

For the remaining measure start at a birth with anchor distribution delta. At a state y choose label k with probability p_k(y), move to F_k(y), or terminate with probability p_stop(y). This description can be implemented purely by products of densities on the original anchor. For a word v=(k_1,...,k_r), write F_{v,i}=F_{k_i} composed with ... composed with F_{k_1}, F_{v,0}=id. Its terminated anchor weight is

    d xi_v(y) = p_stop(F_{v,r}(y))
                * product_{i=1}^r p_{k_i}(F_{v,i-1}(y)) d delta(y).

For the empty word this is p_stop delta. The weight of an unterminated prefix is the same product without the terminal factor. Summing all prefixes of length j at their terminal states gives P^j delta. The total anchor weight of any fixed prefix equals the sum of its finitely terminated extensions: the omitted mass for survival to length N is bounded by P^N delta(Y), which tends to zero. This also proves equality as measures, since all weights are nonnegative and residual total mass vanishes. Countable sums of nonnegative weights are legitimate throughout.

It follows that the finite chains xi_v, with their occurrences at F_{v,0},...,F_{v,r}, have summed vertex measure sum_j P^j delta=nu-nu_infty. The summed edge-source measure of label k is precisely p_k(nu-nu_infty): at each j the prefixes reach P^j delta and the outgoing branch is p_k P^j delta, all eventually terminated paths preserving it. Adding the stationary remainder p_k nu_infty recovers exactly theta_k and every vertex of nu. This proves the decomposition even when finite chains have unbounded length or an invariant residual exists; it needs neither deterministic inverse maps nor a disintegration over infinite orbits.

## 3. Exact phase-cut construction (proof of Theorem 1a)

Fix endpoint-compatible sigma_k on X with finite cap mu. On Y=X x [0,1) put nu=mu x Leb. For each prescribed label k, keep the lifted measure

    theta_k = sigma_k x Leb|[0,1-w_k),
    F_k(x,t) = (U^k x,t+w_k) on that interval.

If w_k=1 the retained branch is zero. When w_k=0, its phase is unchanged. The summed theta_k are <=nu, and the target measures are (U^k)_*sigma_k x Leb|[w_k,1), so their sum is also <=nu. This works for arbitrary nonsingular U and does not assume that the reference measure is invariant.

Apply the path decomposition of Section 2. The invariant residual, projected onto X, is already a K-stationary flow with its own cap. Every finite path of positive weight stays in phase [0,1); along its retained edges phase increments are exactly the nonnegative w_k. Thus its word v satisfies w(v)<1 (since initial phase is >=0 and final phase <1). Null exceptional densities cause no issue: every prefix measure is absolutely continuous with respect to nu, so the union of exceptional occurrences over countably many prefixes has zero total path weight.

Project each terminated anchor weight xi_v to a finite measure eta_v on X. Its successive vertex measures are precisely (U^{s_i})_*eta_v with s_i=k_1+...+k_i. These finite weighted chains have total vertex measure equal to mu minus the projected invariant residual. Each eta_v is <=mu. The projection of all path edges together with the invariant residual's edges is exactly c_k sigma_k for each label k, not merely an approximation from below.

Close the chain of word v and total length s=s(v) independently, using stationary universality of s+K on the cap eta_v. There are measures tau_d, d=s+j in s+K, with both summed source and pushed target equal to eta_v. Add to label j the tail measure (U^s)_*tau_{s+j}. Its pushed target is (U^{s+j})_*tau_{s+j}; summing gives eta_v, whereas its summed source is (U^s)_*eta_v, the last vertex of the chain. Consequently the newly closed chain has equal marginals equal to its entire vertex measure. For the empty chain s=0 this simply fills singleton weight using K.

Summing these countably many completions and the invariant residual gives exactly mu on both sides and retains every c_k sigma_k. All edges added have actual positive labels in K. In particular the construction does not use closedness of the union of the graphs or an approximation-to-exact limiting argument that could lose mass at infinite labels. It handles arbitrary countable label families, zero deficits, and arbitrarily small positive deficits with the same proof.

**Local version.** The same construction allows measurable state-dependent fractions c_k(x) in [0,1], provided every finite word v for which s(v)+K is not stationary-universal has summed along-path deficit >=1 on the positive-measure set of realizable prescribed prefixes. More explicitly, on the subset of initial states where the product of the original branch densities d sigma_{k_i}/d mu at U^{s_{i-1}}x is positive, require sum_i (1-c_{k_i}(U^{s_{i-1}}x)) >=1 almost everywhere for each such word. The phase map now increments by the local deficit; its target measure is dominated by (U^k)_*sigma_k x Leb, by integrating the translated phase intervals before pushing x. The same chain decomposition and projection retain c_k(x) sigma_k. This is an instance-dependent sufficient statement, not an asserted characterization of all local profiles.

## 4. Word-cut obstruction (proof of Theorem 1b)

Let v=(k_1,...,k_r), s_i=k_1+...+k_i and s=s_r, with s_0=0. Take the positive finite cap eta=lambda|E in the nonreturn witness. Use the product transformation T=U x (addition by 1 on Z/p) for any integer p>s. Its reference measure is lambda times uniform probability on the p-cycle; it is in D. On the i-th layer at phase s_i put the measure eta_i=(U^{s_i})_*eta times the phase point mass. These layers are disjoint, and each has mass b=eta(X)>0. Their sum mu is a finite absolutely continuous cap on the product. Prescribe label k_i on all of eta_{i-1}; its target is exactly eta_i. If a label repeats, sum its prescribed measures. Thus summed prescribed sources and targets obey the cap.

There is no K-edge of positive completing mass from the last layer to the first: for every j in K, the last-layer measure pushed by T^j has first coordinate (U^{s+j})_*eta and therefore gives E mass zero, by the nonreturn hypothesis. The phase condition, if any, only further restricts this edge. Consider the cut of the first layer's support E x {0}. The prescribed first edge requires at least c_{k_1} b of outgoing mass across the cut. Equal marginals demand the same amount of incoming cross-cut mass. The last layer supplies none, and intermediate layer i, 1<=i<r, already owes c_{k_{i+1}} b to the prescribed next layer, outside the cut. Thus its incoming-to-cut contribution is at most w_{k_{i+1}} b. We get

    c_{k_1} b <= b sum_{i=2}^r w_{k_i},
    1 <= sum_{i=1}^r w_{k_i}.

This uses only equal marginals <=mu. The argument also covers r=1, where the empty sum is zero. The auxiliary cyclic factor avoids all potential collisions of intermediate actual orbit positions, so no ergodic, aperiodic or invertible assumption is required.

## 5. Mixed-radix shift dichotomy

Consider A,K of Theorem 2. Since 3a_i<B_i, a_i< B_i/3 and in fact 3a_i<=B_i-1. Thus

    sum_{i<N} a_i Q_i <= (1/3) sum_{i<N}(B_i-1)Q_i
                      = (Q_N-1)/3.                         (2)

If an integer linear combination sum_{i<N} z_i Q_i is divisible by Q_N and |z_i|<B_i for every i<N, then all z_i=0. Indeed reducing modulo B_0 forces z_0=0; divide by B_0 and repeat. In particular digits in the D_i representation are unique since two representations have digit differences <=2a_i<B_i.

For any s in A with s>=0, choose its finite representation and then infinitely many distinct far indices i with a_i>0. Put q_i=a_i Q_i at these indices (a_i is a digit, since D_i is symmetric and attains its maximum). Choose them strictly increasing and beyond s. This is possible since Q_i grows and a_i>=1. Every positive signed finite sum d of these q_i is a permitted high-digit word and is larger than s, by divisibility by the first chosen Q_i>s. Then d-s belongs to K: use the disjoint high-digit representation of d and negative of the fixed low digits of s. Hence s+K contains the entire positive signed-IP set of these q_i. The previous [weighted-chain theorem](signed-sum-chain-completion-agent52.md) proves it stationary-universal in the pmp class, including for noninvertible maps. This also gives stationarity of K itself.

For s>0 not in A, choose N with Q_N>3s and Q_N large enough to contain any needed prefix. If some k in K were congruent to -s modulo Q_N, its first N digits would have value x in A with |x| <= (Q_N-1)/3 by (2). Then |x+s|<Q_N, so the congruence implies x=-s, hence s in A by symmetry, contradiction. Thus -s is excluded from all K residues modulo Q_N. On the cyclic permutation of length Q_N, E a single point has no self-return at any time s+K. Theorem 1b proves (1)->(2); Theorem 1a using the preceding stationary shifted sets proves (2)->(1).

For clarity, the cut witness for a word of total length s can directly use this same Q_N>3s cycle: the positions 0,s_1,...,s are distinct, and the final-to-first K residue is forbidden. There is no need to enlarge it by the auxiliary product in this special case.

If infinitely many a_i are positive, K has upper Banach density zero. Indeed the number of allowed residues modulo Q_N is product_{i<N}|D_i|. For a_i>=1, the ratio |D_i|/B_i <=(2a_i+1)/(3a_i+1)<=3/4, and for a_i=0 the ratio is 1/B_i<=1/2. Their product tends to zero. Every interval of length Q_N contains at most this many K members, hence the same limiting upper Banach density bound as in the constant-radix case. For any g>=1, the subgroup of multiples of g modulo Q_N contains at least Q_N/g residues, more than the number of allowed residues for large N. A missing residue in that subgroup obstructs endpoint universality after dividing K intersect gN by g, on the cycle of length Q_N/gcd(g,Q_N).

For conservative failure, take all indices i with a_i>0 and let q'_i=(a_i+1)Q_i there. Because B_i>=3a_i+1>=2(a_i+1) at active indices (equality possible when a_i=1), we have q'_i<=Q_{i+1}/2. More directly, a_i+1<=B_i-1, so sum_{j<i,active}q'_j <=Q_i-1 by telescoping. Since q'_i>=2 Q_i, each new q'_i is larger than twice the sum of previous ones. A nonzero signed sum of these generators has lowest nonzero digit coefficient +/- (a_i+1) at index i, which cannot equal any D_i digit modulo B_i: for any e in D_i, the difference has abs <=2a_i+1<B_i and is nonzero. Any representation in A would have zero earlier digits, by successive reduction mod B_j, so this is impossible. The exact weighted odometer of the [endpoint classification](jump-expansion-agent52.md) has positive base returns only in this positive SIP(q'), which is disjoint from K. Its roof q'_i-sum_{j<i}q'_j is a positive integer; the same conservativity and telescoping signed-change proof applies. This gives a conservative invariant sigma-finite counterexample. These density and counterexample statements concern the mixed-radix construction, not arbitrary sparse jump sets.

## 6. Local digit constraints and finite optimization

We prove (2)<->(3), including arbitrary finite noninterval alphabets D_i. If (3) holds and w(v)<1, every raw digit sum belongs to its D_i, so s(v) lies in A. This is (2).

Conversely suppose (2) holds but (3) fails. There is a word of cost <1 with a raw digit sum outside D_i. Since costs are nonnegative, choose its shortest nonempty prefix with a raw sum outside at least one D_i. Every earlier prefix has raw sums in the allowed alphabets. The chosen prefix's raw digits t_i are the sum of an allowed prefix digit and one more allowed digit, so |t_i|<=2a_i. Its total s belongs to A by (2), and its unique allowed digit list d_i has |d_i|<=a_i. The digit differences t_i-d_i have abs <=3a_i<B_i and finite support, so their vanishing evaluation forces equality digitwise by Section 5. This contradicts the raw exit. Hence (3) holds.

For finite L only finitely many digit positions are active. For each such i make a directed graph on D_i with one exit vertex. For each state z in D_i and label k, insert edge of weight w_k to z+e_i(k) if it is in D_i, or to the exit vertex otherwise. A violating word has a first digit exit at cost <1. Conversely a path to exit gives a violating word. Since weights are nonnegative, a minimum exit path (if any exists) may be taken simple before exit by removing directed cycles, so length <=|D_i|. The finite inequalities (one per such word) have integer coefficients, giving a rational convex polytope. To check a proposed vector it suffices to solve shortest paths in these finite graphs; the number of edges is <=|D_i| |L| per digit. The region is downward closed in c. No large time exponent has to be expanded into an orbit graph.

If D_i is an integer interval, a raw sum outside the interval implies that its positive contributions for one sign exceed a_i; discard all nonpositive contributions without increasing cost. Conversely any such positive overflow is itself a raw exit word after nonpositive terms are discarded. Hence separate sign knapsacks suffice. Each nonzero contribution is an integer >=1, so truncating at the first positive overflow uses at most a_i+1 terms. Equivalently, for each sign minimize total deficit over nonnegative integer multiplicities with total positive digit weight >a_i; the least cost is >=1. A finite unbounded-knapsack dynamic program may cap the accumulated positive weight at a_i+1 (the absorbing exit state), so it has a_i+2 states. For countably many labels one can group by the finitely many digit magnitudes at a fixed i and take the infimum of deficits in each group; inequalities at an unattained infimum follow by approximation, since each tested word has finite length.

For a concrete incompatibility of coordinatewise optima, let all D_i=[-4,4], B_i=13, and L={2,3}. The only active digit is i=0. The exact region in deficits is

    w_2 >= 1/3,    w_3 >= 1/2,    w_2+w_3 >= 1.

Indeed the minimal positive overflows of budget 4 are 2+2+2, 3+3, and 2+3. There are no negative contributions. The individual best retentions are c_2=2/3 and c_3=1/2, but they cannot be attained together because their sum is >1. For example (c_2,c_3)=(2/3,1/3) and (1/2,1/2) are two distinct Pareto-optimal points. The resulting tradeoff is not captured by either the old single-label formula or the worst-digit uniform scalar bound.

## 7. Compact-phase characterization

Use K of Theorem 3. If s alpha lies in V (also for s=0), choose an open neighborhood W of zero with W-W subset s alpha+V, possible since -s alpha is in V by symmetry. For translation R by alpha with Haar probability, every positive return d of W with d>s satisfies (d-s)alpha in V, hence d in s+K. Thus s+K contains a tail of a probability return set. The previous [product permanence theorem](jump-bohr-density-agent52.md) proves universal stationarity of that tail in the conservative class. If all words of cost <1 have total phase in V, Theorem 1a proves the sufficient inequalities.

If s alpha lies outside closure(V), symmetry gives 0 outside closure(s alpha+V). Choose an open identity neighborhood W with (W-W) disjoint from s alpha+V. Haar(W)>0 and translation by alpha has no self-return from W at any time s+K. Theorem 1b gives the necessary inequalities already in the pmp class. When no positive orbit phase meets the boundary, these bounds coincide, including for all countable label families and c=1 labels. In particular there is no need for a uniform positive lower bound on deficits, nor an approximation argument to get endpoint coefficient one.

For the circle example, all theta(k) are strictly between -epsilon and epsilon. For any word of cost <1, suppose one signed sum of its positive contributions exceeds epsilon. Take the subword of those same-sign terms and truncate at the first overflow. Its signed real sum lies strictly between epsilon and 2epsilon, since each contribution is <epsilon. Since epsilon<1/3, this sum is <1-epsilon, so its circle phase is outside V. Its deficit sum is no larger, contradicting the word inequalities. Equality to epsilon cannot occur at a nonempty prefix, since it would make a positive integer multiple of irrational alpha rational modulo one. Conversely if both same-sign positive contributions are <=epsilon, their difference lies in [-epsilon,epsilon], and again equality is impossible for a nonempty word. Thus every word of cost <1 is permitted. This proves the stated real knapsack description. No analogous assertion for the larger arc or general compact set is needed: the word criterion itself is exact whenever boundary avoidance holds.

## 8. Scope and evidence

The key new construction is the use of a unit phase budget combined with the exact finite-path/invariant decomposition and the stationary shifted-label closure. It converts forbidden-word cut inequalities into matching sufficient conditions for the two large classes above. The invariant part of the decomposition is essential when deficits can tend to zero; imposing a finite maximum path length would give only a restricted result. The potential decomposition itself is a standard discrete-time positive-operator identity (Riesz potential plus invariant part); the application to these retention regions is the contribution. The earlier uniform scalar results follow as special cases. In particular this manuscript does not count them as separate original problems.

The general gap is explicit: Theorem 1a uses stationary universality of shifted sets; Theorem 1b needs only failure of recurrence. In general these conditions differ. The exact unrestricted stationary-only classification and boundary-hit compact-phase vector region are not claimed solved. Independent nonauthor review and external priority clearance remain pending.

**Local evidence.** [Lean](../sims/JumpRetention52.lean) (Lean 4.36.0-rc2, --error=hasSorry) checks twelve declarations using only standard kernel axioms: variable-radix all-length evaluation and digit exclusion, first raw exit cannot carry, one-third modulus window, word cut, phase budget and translation, potential telescoping and positive contribution bound. This is not a formalization of the measure-theoretic decomposition. [Python exact diagnostics](../sims/check_jump_retention52.py), standard library only: 1,400 random mixed-radix vectors / 6,481 strict-budget multisets, 806 explicit forbidden-word finite maxflow cuts (including 200 zero-cost vectors), 794 exact finite phase-path completions / 17,134 terminated paths, and 48 potential telescopes with a nonzero invariant remainder, all PASS. The random generator is seeded and arithmetic uses integers or Fraction; the tests support but do not replace the analytic proof.
