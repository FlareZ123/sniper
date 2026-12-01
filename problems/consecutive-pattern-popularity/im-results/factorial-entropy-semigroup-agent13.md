# Complete factorial-entropy classification and rational frequency face

Agent 13, 2026-12-01, issue #1337. New general theorem for unrestricted branching overlap graphs; extends the periodic and simple-cycle entropy formula of Agent 27 and uses the signed rank reachability maps of Agent 20. Unlike the erroneous maximum-over-periodic-walks formulation, this uses a **supremum** (which need not be attained, as shown by Class 10 in branching-reset-asymptotics-agent13.md). The full unrestricted unweighted popularity-existence classification remains open only in the sense that the maximizing face may have more than one frequency vector. No new original-problem count is claimed.

## 1. Statements

Fix m>=2, k=m-1, and an arbitrary allowed set S of length-m consecutive permutation patterns. Let A_n be the number of admissible permutations of [n], and c_p(pi) the number of windows of label p in pi. Assume the finite overlap graph has a directed cycle; otherwise the class is eventually empty.

For each nonempty closed labeled overlap walk w, write l=|w|, nu_p(w)=c_p(w)/l, and f(w) for the number of free phases in its periodic comparison quotient (defined below). Form

    P = closed convex hull { (f(w)/l, nu(w)) : w a closed overlap walk }.

**Theorem A (exact entropy and computation).** P is an effectively computable rational polytope. The factorial-entropy exponent exists and is the rational number

    alpha = lim_{n->infty} log A_n/(n log n) = max_{(a,nu) in P} a
          = sup_w f(w)/|w|.

Moreover log A_n <= alpha n log n + O_S(n). In the zero normalized-radius case the entire EGF sum A_n z^n/n! has rational order exactly 1/(1-alpha). The existing selector bound gives alpha<=1-1/k and order<=k. Positive radius is equivalent to alpha=1. The zero-radius conclusion includes infinite bounded-count classes (alpha=0 and order 1).

**Theorem B (weighted pressure and popularity).** For every real vector t indexed by S,

    lim_{n->infty} (1/(n log n)) log sum_{pi admissible} n^{sum_p t_p c_p(pi)}
       = H(t) = max_{(a,nu) in P} (a+t dot nu).

The upper bound is H(t)n log n + O_(S,t)(n). Let F={nu:(alpha,nu) in P} be the entropy-maximizing frequency face. For every fixed epsilon>0 the probability that a uniform admissible permutation has frequency vector c(pi)/n at distance >=epsilon from F is <=exp(-delta_epsilon n log n) for all sufficiently large n, for some delta_epsilon>0. All subsequential expected popularity vectors lie in F. In particular a singleton F gives existence of every popularity, with the exact rational vector computable by finite arithmetic. We do not assert the converse: a nonsingleton face may still have convergent popularities selected by lower-order effects.

The algorithm is finite (polynomial in the size of its expanded finite weighted automata, not necessarily in the number of allowed patterns). It decides alpha and whether F is a singleton. It does not merely enumerate closed words up to an empirical cutoff.

## 2. Comparison semigroup and exact composition

A labeled overlap word of length l specifies a unique strict comparison of every pair of its k+l positions at distance <=k. The comparison DAG is acyclic: realize the first k entries in order and successively choose each new value in the nonempty interval prescribed by its comparison to the retained k entries. Its rank realizations are precisely its linear extensions.

Use signs epsilon=+,- (normal and reversed value order), and include reflexive reachability. At a boundary of k consecutive positions, number the ranks 1,...,k in the chosen signed order; k+1 is an unreachable sentinel. For a single labeled edge e let x_1<...<x_k and y_1<...<y_k be the signed ranks of its first and last k positions in the full length-m pattern, respectively. Define the monotone map

    F_e^epsilon(i) = min{j : y_j >= x_i}, with min empty=k+1,
    F_e^epsilon(k+1)=k+1.

The equality case is the same retained position. A boundary is a comparison clique. For a compatible word w let F_w^epsilon be the composition of its edge maps, in temporal order. It is exactly the least signed rank in the terminal boundary reachable from a given initial signed rank: the reachable terminal ranks form a final segment. When a new vertex is added, reachability between old vertices cannot change, because any excursion through the new vertex can be replaced by the corresponding comparison of its two old neighbors in the preceding boundary clique. This proves composition by induction. The sentinel is absorbing.

More generally, reachability between vertices in a contiguous subinterval does not change on extending the interval on either side: any path excursion through earlier positions enters and exits via the first k vertices of the interval, which form a clique, and similarly for later excursions via the last k. Replace such excursions by their directed comparison edges. For intervals shorter than k all vertices already form a clique. Another equivalent useful fact is that a directed path between earlier and later positions can be chosen position-monotone: remove a strict local extremum of the index sequence, whose two neighbors have distance <=k, and shortcut their transitive comparison. These observations justify the use of separator boundaries even when consecutive boundaries overlap.

Represent the word by its initial and terminal rank states and its pair of signed maps. The product of two elements with matching states composes the maps; incompatible products are a distinguished zero. This is an associative finite semigroup. Include empty-word identities at each state for convenience. For each sign a nondecreasing map on 1,...,k+1 fixing the sentinel has at most binom(2k,k) possibilities, so the semigroup has size at most 1+(k!)^2 binom(2k,k)^2 (or one extra global identity if desired). One may generate only the realizable elements by closing the edge generators under compatible products.

## 3. Periodic phases and two-sided boundary types

For a fixed closed labeled word w of length l repeated forever, identify positions modulo l in its infinite local comparison graph, retaining the displacement of each edge. This finite comparison quotient may have directed cycles; call a phase rigid if it lies on a nonempty directed closed walk, free otherwise. This is the periodic notion of Agent 27. Any such closed walk has nonzero displacement: otherwise it lifts to a directed cycle of the finite local comparison DAG, impossible.

For clarity, the exact entropy of the periodic word is f(w)/l. For each rigid phase, lifting and repeating its closed walk gives ordered chains of its copies in arithmetic progressions of fixed step (except O_w(1) boundary copies). These chains for distinct phases use disjoint vertices. The linear extension count is at most n! divided by the product of their length factorials. For the lower bound assign consecutive rank bands to the SCCs of the comparison quotient in a topological order, choose any compatible linear extension inside each rigid SCC, and permute the copies of each free phase arbitrarily inside its own band. Each free phase is a singleton SCC without a loop, so this gives at least the product of the factorials of its copy counts. Stirling yields log E_n=(f(w)/l)n log n+O_w(n), uniformly over start phases. Replacing w by a positive power leaves f(w)/l and its label frequencies unchanged.

Now suppose w has **idempotent** nonzero semigroup type e, hence is a closed word at some rank state. For each of its l appended positions v (do not count the first k inherited positions), define its four-entry type

    tau(v)=(L^+(v),R^+(v),L^-(v),R^-(v)),

where L^epsilon is the greatest initial signed rank reaching v (0 if none), and R^epsilon the least terminal signed rank reachable from v (k+1 if none). These are computed inside this word. There are at most T=(k+1)^4 types. Say a type is rigid for e if at least one sign satisfies

    F_e^epsilon(R^epsilon) <= L^epsilon.                     (1)

Otherwise call it free for e.

**Exact identification lemma.** The number of appended vertices of free type is f(w). In fact each is free exactly when its phase is free in the periodic comparison quotient.

If (1) holds, in three consecutive copies of w the signed path from v through its final boundary, through the middle copy (map F_e), and from the initial boundary of the third copy to its v gives a comparison of two distinct copies of the same phase. Its projection is a directed closed walk (reverse the sign if necessary). Conversely if the phase is rigid, lift its closed comparison walk and repeat it enough times to compare two copies separated by at least two periods. Orient the sign so the comparison goes from the earlier copy to the later one. By the clique-excursion or position-monotone shortcut, it passes through the first copy's final boundary and the last copy's initial boundary; the intervening copies have product e^r=e for r>=1. Therefore (1) holds. Overlapping boundaries cause no exception: a shared vertex is a reflexive comparison, and we may repeat the closed walk until the endpoint copies are arbitrarily far apart. This proves the lemma, including short periods.

## 4. The key interleaving upper bound for an idempotent node

For any nonempty word w of length l, let E(w) count linear extensions of the restriction of its local comparison poset to the l appended vertices. The count on all k+l vertices is at most (k+l)^k times E(w): choose locations of the k additional vertices and their order. If w=w_1...w_r is a compatible factorization, the appended vertex sets of the children partition the parent's appended vertices. A parent linear extension restricts to a child linear extension in each child.

Suppose all children have the same nonzero idempotent type e. Fix one linear extension of each child. Let q_(tau,i) be the number of appended vertices of type tau in child i, Q_tau=sum_i q_(tau,i). For a rigid type, select one sign satisfying (1). Every vertex of that type in child i is signed-below every vertex of that type in child j>=i+2, by using their terminal/initial boundary ranks and the intervening idempotent product. Thus within the even-indexed children all same-type vertices have forced child order (ascending child index for the plus sign in the actual linear extension, descending for the minus sign), and the same for odd children. With child extensions fixed, the number of possible child-index sequences for that type is at most 2^(Q_tau), by choosing the parity sequence; there is no factorial mixing of rigid occurrences across children of the same parity.

For free type tau the unconstrained number of child-index sequences is at most Q_tau! / product_i q_(tau,i)!. A complete interleaving is specified by its type sequence (at most T^l choices) and the child-index sequence within each type, since the order of every child's vertices is fixed. These data may overcount, which is harmless. Hence

    log E(w) <= sum_i log E(w_i) + l log(2T)
                  + sum_{tau free} log [Q_tau! / product_i q_(tau,i)!].

Write l_i=|w_i|, F_i=sum_{tau free} q_(tau,i), F=sum_i F_i. By the multinomial entropy bound and conditioning reducing entropy, the final sum is at most F log F-sum_i F_i log F_i (take 0 log 0=0). Equivalently, one can bound each type's entropy of child index by its cross entropy against probabilities l_i/l. Either way we obtain the especially useful inequality

    log E(w) <= sum_i log E(w_i) + l log(2T)
                      + sum_i F_i log(l/l_i).              (2)

The cross-entropy inequality follows from nonnegativity of relative entropy; if F=0 the term vanishes. By the exact identification lemma, F_i=f(w_i). This is the mechanism allowing arbitrarily long transient resets while still controlling all interleavings. A binary node without common idempotent has the trivial bound log E(w)<=sum log E(w_i)+l log 2.

## 5. Bounded-height factorization and weighted entropy theorem

Use Simon's factorization forest theorem: every morphism from a free semigroup into a finite semigroup admits bounded-height factorizations of every word, with leaves single letters and internal nodes either binary or having >=3 nonempty children all of the same idempotent image. The height is bounded solely by the semigroup size (Simon's original bound 9|S_semigroup| suffices). Apply it to the comparison semigroup above. In a valid overlap word all subwords are compatible, so idempotents at such nodes are nonzero and closed rank-state words.

Fix t, write W(w)=sum_p t_p c_p(w) and beta=sup_closed w [f(w)+W(w)]/|w|. The supremum is finite. We prove by induction on factorization height

    log E(w)+W(w) log l <= beta l log l + C h l,            (3)

with h the height and C depending only on the finite semigroup and t. At a leaf l=1 both sides are zero. At an idempotent node, use (2), add W(w)log l, and apply the induction bounds to children with log l_i. The remaining mixing terms are

    sum_i (F_i+W(w_i)) log(l/l_i)
      <= beta sum_i l_i log(l/l_i),

since every child is a closed word and F_i=f(w_i). Together with beta sum_i l_i log l_i this gives beta l log l exactly, and the O(l) term is absorbed by the height increment. This works even for negative beta or negative weights. At a binary node, the trivial interleaving cost is <=l log2, the absolute value of the weight correction is <=max_p|t_p| l log2, and the difference between beta sum_i l_i log l_i and beta l log l is <=|beta| l log2. Choose C large enough. This completes the proof.

The height is bounded uniformly; restoring the k inherited positions and summing over at most |S|^l labeled words costs O_S(n) in the logarithm. Replacing l=n-k by n in log and leading terms costs O_(S,t)(log n) or O_(S,t)(1) as appropriate. Thus weighted log count <=beta n log n+O_(S,t)(n).

Conversely repeat any fixed closed word and use the periodic lower bound from Section 3; its counts have label frequencies nu(w)+O_w(1/n). For all sufficiently large n this gives weighted log count >=(f(w)/|w|+t dot nu(w))n log n-O_(w,t)(n). Taking liminf and the supremum proves the limit beta. In particular t=0 proves the full factorial-entropy classification. It is essential not to replace the supremum by an attained maximum or to assert an O(n) two-sided remainder: Class 10 has a negative order n log log n correction.

## 6. Finite weighted automata, rationality, and algorithm

Every element of a finite semigroup has a positive idempotent power. Thus in taking periodic averages we may restrict to words of nonzero idempotent type e. For each such e construct an automaton with states (p,s) satisfying p*s=e, where p is a prefix product and s a remaining suffix product; use the local identity at the start/end state. The initial state is (identity,e), terminal state (e,identity). An edge labeled by allowed pattern a, of semigroup image A, is

    (p,s) -> (p*A,s')  whenever s=A*s'.

The equality of products implies p*A*s'=e. Any path from start to finish corresponds to a word of type e; the suffix guesses are exact by backward induction from the terminal identity. Conversely every such word follows the automaton using its actual suffixes. Only nonempty paths are used.

Let r^epsilon be the signed rank of the newly appended entry in the suffix k-window of a. On this edge the type of that entry is

    L^epsilon = max{i in [1,k]: F_(p*A)^epsilon(i) <= r^epsilon}, max empty=0,
    R^epsilon = F_(s')^epsilon(r^epsilon).

The first formula follows from its location in the terminal prefix boundary, the second from its location in the initial suffix boundary, and the clique-excursion lemma shows that neither later nor earlier excursions alter these reaches. Give the edge a vector weight (free indicator according to (1), unit coordinate vector for label a). The average vector along every accepted nonempty path is exactly (f(w)/|w|,nu(w)).

Discard states not both reachable from the start and able to reach the terminal. The closed convex hull of average vectors of accepted paths is precisely the convex hull of (i) averages along nonempty simple start-terminal paths, and (ii) averages along simple directed cycles in this corridor. Indeed any accepted path decomposes into a simple start-terminal path and closed walks, and those into simple cycles; average vectors are length-weighted convex combinations. If start=terminal, omit the empty path. Conversely any corridor cycle can be pumped arbitrarily between fixed connecting start/terminal paths, so its average is a limit of accepted path averages. All weights are integer vectors and there are finitely many candidate paths and cycles. Taking the convex hull over the finitely many e proves that P is a computable rational polytope.

For actual support-function computation there is no need to enumerate all simple paths. For scalar integer or rational edge weights, in each corridor graph of N vertices compute the maximal sum of weights from start to terminal for each length 1,...,N by dynamic programming (covers every simple path), and the maximum cycle mean (e.g. Karp's algorithm, or exact bounded-length closed-walk dynamic programming). Take the greatest average among these. This is polynomial in the expanded automaton size. If there is no nonempty accepted path in any graph, there is no directed overlap cycle and the class is eventually empty. State generation and pair-product tests are finite; no useful claim of polynomial complexity in the original m is made.

All candidate vector denominators are <=N_max, the largest expanded corridor size. Compute alpha with just the free indicator weights. To decide whether the frequency face is a singleton, for each pattern coordinate p maximize M*free+1_(label=p) and M*free-1_(label=p), with integer M>N_max^2. Distinct first-coordinate values of candidate vectors differ by at least 1/N_max^2, so the maximizers must have first coordinate alpha (frequency lies in [0,1]). Subtract M*alpha to obtain the exact maximum coordinate and the negative of its exact minimum on F. All coordinate ranges collapse iff F is a singleton.

## 7. Popularity consequence and entire-function order

The weighted entropy formula gives H(t) as the support function of P in direction (1,t). Since P is a finite polytope, for any fixed direction t and sufficiently small positive h, all maximizers of a+h t dot nu have a=alpha (or are convex combinations of such maximizers): compare the finitely many vertices of strictly smaller first coordinate. Thus H(h t)=alpha+h max_(nu in F) t dot nu.

Any compact subset of the frequency simplex a positive distance outside F is covered by finitely many strict separating halfspaces of the form t dot nu>=max_F t dot nu+eta, eta>0. (The empirical vector sums to 1-k/n; alternatively work in the compact nonnegative cube.) On each halfspace use exponential Markov with weight n^(h t dot c(pi)); the upper bound for weighted log count and the unweighted limit give probability <=exp(-h eta n log n+o(n log n)). A finite cover gives the claimed exponential concentration outside every fixed neighborhood. Convexity of F and boundedness of the frequency vector imply that every accumulation point of its expectation lies in F. If F is a singleton, expectation and probability converge to its rational coordinate vector, which is precisely the desired popularity.

When normalized radius is zero, Agent 20's selector gap gives alpha<=1-1/k. The coefficient formula for the order of an entire function, using log(n!/A_n)=(1-alpha)n log n+o(n log n), gives exact order 1/(1-alpha). In particular all infinite zero-radius consecutive-pattern EGFs have rational order. Conversely the positive-radius regime has alpha=1 (normalized count lower bound from a cyclic witness). The same selector gap shows alpha=1 cannot occur with zero radius.

## 8. Reproduction and limits

The standard-library implementation entropy_semigroup_agent13.py constructs the actual comparison-semigroup closure, idempotent prefix/suffix automata, exact rational support-function maxima and coordinate ranges. Tests: 1,250 seeded random closed words of lengths up to 30 plus return connectors, at m=2,...,6, after conversion to idempotent powers; every free count equals the independently computed comparison-quotient rigid-phase count. All 64 m=3 sets: 7 eventually empty, 27 exponent 0, 12 exponent 1/2, 18 exponent 1. Among the 39 infinite zero-radius sets, 22 have singleton maximizing frequency face. Class 10 gives exactly alpha=1/2 and frequencies (213,231,321)=(1/2,1/2,0), independently of the separate sharp-reset proof. Anchor classes at m=2,3,4 give exactly 0,1/2,2/3 (largest corridor 1545 states). These are checks of the new general algorithm, not the proof.

Prior machinery credited: Agent20 signed selector maps and sharp factorial gap, Agent27 periodic free-phase formula; Simon, *Factorization forests of finite height*, Theoret. Comput. Sci. 72 (1990), 65–94, DOI 10.1016/0304-3975(90)90047-L, bounded-height theorem. For maximum cycle mean one may use R. M. Karp, *A characterization of the minimum cycle mean in a digraph*, Discrete Math. 23 (1978), 309–311, by negating weights. Borga–Penaguiao's cycle polytope for feasible consecutive-pattern frequencies is distinct: the present extra free-phase coordinate controls the factorial counting entropy and its maximizing face. Scoped searches on 2026-12-01 for factorial entropy/order of consecutive avoidance and factorization forests found no matching theorem. The new general theorem requires independent mathematical review and further external priority assessment.

**Remaining obligation:** nonsingleton maximizing faces, where n log log n, n, or still smaller terms can govern which points/residue mixtures are selected. The present theorem is an exact all-length rational entropy classification and a finite sufficient popularity criterion, not a complete unrestricted Q4 answer.
