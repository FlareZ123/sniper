# Universal fiber topology in exponentially near-dyadic achievement sets

**Agent 72, 2026-12-12. Author-level complete companion theorem; independent mathematical review and scoped novelty review requested.** This does not claim another numbered GPW solution or the still unresolved infinite-cardinality spectrum of the two fixed GPW sequences.

## Theorem

Let a_j=L 2^{-j}+e_j>0 with L>0 and |e_j|<=C theta^j, 0<theta<1/2. Write r_j=sum_{i>j} a_i, E for the set of all binary subsums and F(y) for the number of labelled selectors. Fix D>0 with |a_j-r_j|<=D theta^j for every j. Suppose, for some c>0, that the two sets of depths
- G={m:a_m-r_m>=c theta^m},
- O={m:r_m-a_m>=c theta^m}

both have positive upper logarithmic density (limsup of sum_{m<=N,m in G or O} 1/m divided by log N).

For each m let B_m consist of length-(m-1) binary words p for which there exists a distinct word q of that length with |s(p)-s(q)|<=D theta^m, where s(p)=sum_{j<=|p|} p_j a_j. Assume the sparse-label condition

    #B_m / 2^{m-1} -> 0.

Then E is a positive-measure Cantor set. Every open interval meeting E contains a positive-Lebesgue-measure set of points of **each exact finite positive multiplicity k**.

More strongly, for every infinite nonempty compact metrizable zero-dimensional space T, the set X_T of y in E whose entire selector fiber (with its subspace topology in {0,1}^N) is homeomorphic to T has, in every open interval U meeting E,

    dim_H(X_T intersect U) = log(2)/log(1/theta),
    dim_P(X_T intersect U) = 1.

There is a compact Cantor subset of X_T intersect U attaining both dimensions. Thus every possible nonempty compact selector-fiber homeomorphism type occurs in the same E, including exactly countably infinite fibers of arbitrary countable compact type and mixed isolated/perfect types. No assertion is made for spaces that are not zero-dimensional or compact.

The hypothesis is genuinely available for every theta in (0,1/2): choose epsilon>0 such that (1+epsilon)theta<1/2 and epsilon/(1-theta)<1/2, and independent uniform b_j in [1,1+epsilon]. Then

    a_j=2^{-j}+(-1)^j b_j theta^j

satisfies the theorem almost surely, simultaneously for every T. This is a random existence theorem and not a probabilistic assertion about either fixed sequence P2 or P3.

## 1. Hulls and finite measure

For p of length n put H(p)=[s(p),s(p)+r_n]. Its children are [s(p),s(p)+r_n-a_{n+1}] and [s(p)+a_{n+1},s(p)+r_n]. At depth m=n+1 the gap or overlap interval has endpoints s(p)+a_m and s(p)+r_m. Use closed event intervals even for gaps when excluding intersections; gap interiors have no children, overlap interiors have two children, and other points in the parent have exactly one. Equality events are singleton closed intervals. The endpoint set over all finite words is countable.

The unions of hulls decrease to E: an infinite nested path exists by finite branching, and its sums converge to y since r_n->0. The total Lebesgue length of all labelled event intervals is at most sum_m 2^{m-1}D theta^m<infty. Borel-Cantelli therefore gives, almost everywhere, a finite stabilized active hull count equal to the true number of selectors: after the last event all surviving paths continue uniquely and none can reappear. Denote the number by F(y). It is measurable on this full-measure set as the eventual integer limit of the finite hull counts. The same argument restricted to each prefix makes the number of actual continuations of every finite prefix measurable there. Hence the finite lists of selectors, ordered lexicographically, are measurable coordinatewise: their finite prefixes are determined by these continuation counts.

In any one hull at depth K, the total length of all descendant events at depths j>K is at most

    sum_{j>K} 2^{j-K-1}D theta^j = C_1 theta^K,

where C_1=D theta/(1-2theta). For a finite list of active depth-K hulls the bound is multiplied by the number of labels, even if some hulls overlap.

The tail achievement set after n has measure at least r_n-C_1 theta^n = L2^{-n}+O(theta^n)>0 for large n, by continuity from above of the hull unions and subtraction of all gap lengths. Every U meeting E contains a translated full tail achievement set: take one representation of a point in U and a long enough prefix that its remaining hull is contained in U. Thus every such U has positive-measure intersection with E.

## 2. Odd-dyadic exclusion, uniform over offsets

Set lambda=log_2(1/theta)>1 and fix 1<alpha<beta<lambda. Write delta_n=2^{-alpha n}. The union of delta_n-neighborhoods of all level-n hull endpoints has length at most 2^{n+2}delta_n, summable in n. Almost every y therefore eventually has the following regularity: exactly F(y) active depth-n hulls, each containing the entire delta_n-open ball at y; all other depth-n hulls miss the ball; each active prefix has exactly one true continuation at y. Exclude all countable endpoint values as well.

For a real d define A(d) to be the depths q>=1 for which d is within B 2^{-gamma q} of an odd integer times 2^{-q}, for constants B>0 and gamma>1. If q<q' are such depths, the two odd dyadics are distinct and separated by at least 2^{-q'}, whereas their distance is at most 2B2^{-gamma q}. Therefore q'>=gamma q-log_2(2B). For any 1<eta<gamma, the bad depths above a universal cutoff increase by a factor at least eta. Their number through N is at most log N/log eta+O(1) and the sum of their reciprocals is bounded by an absolute constant depending only on the fixed parameters, uniformly in d. For rho>1 the forbidden depths m for which some q in A(d) lies in [m,rho m] have harmonic mass through N at most

    (log rho/log eta) log N + O(1).

Indeed sum over q<=rho N the harmonic masses of integer m in [q/rho,q], each at most log rho+O(1/q). This is uniform in d.

## 3. Isolating exactly one change in the full active tree

We state the refinement in a form that permits simultaneous use for any finite family of parent intervals. In each closed nondegenerate interval P choose a measurable positive-measure set Y_P of regular points with exactly k>=1 true selectors (the proof also works with a fixed upper bound on k and varying exact k). In each Y_P choose one actual selector as anchor measurably; when a fixed active prefix in P is designated, use its unique actual continuation on Y_P. Let the requested sign be gap or overlap.

There exist arbitrarily large common depths m in the requested set G or O, and a subset of Y_P of measure at least |Y_P|/4 in every P, for which the construction below works. Here n=floor(m/beta), K=floor(rho m), for a constant rho>1 chosen sufficiently close to 1 after the finite collection of intervals is fixed.

For y in Y_P write x_i=sum_j epsilon^i_j 2^{-j} for the binary value of its ith selector, and u_i(n)=sum_{j<=n} epsilon^i_j e_j. Equality of represented values gives

    u_i(n)-u_anchor(n) = -L(x_i-x_anchor)+O(theta^n),

uniformly. Set d_i=x_i-x_anchor. Fix 1<eta<lambda/beta. Choose rho so close to 1 that gamma=lambda/(beta rho)>eta and the sum over all intervals of 4k log rho/log eta is less than half the positive upper logarithmic density g of the requested sign depths. The constant B in Section 2 can be chosen uniformly large enough for the midpoint comparison below, independently of rho near 1.

Integrate the uniform harmonic bound in Section 2 over each Y_P with normalized Lebesgue measure and sum over its k offsets. By Markov, depths where more than 1/4 of Y_P have any forbidden offset have upper logarithmic density at most 4k log rho/log eta. The finite union of these excluded depths cannot cover the requested set, so there are arbitrarily large requested depths with at least 3/4 of each Y_P free of forbidden offsets. Since almost every y has eventual endpoint/hull regularity, and the endpoints of P have measure zero, for all sufficiently large such m another fraction at most 1/4 fails the regularity at n or the distance-from-boundary requirement dist(y,boundary P)>delta_n. In particular at least half the measure is still good, before the next exclusion.

Inside the anchor n-prefix hull, choose a depth-m midpoint of the ideal unperturbed dyadic grid nearest y. Ideal midpoints relative to a prefix start s(p_n) have the form L(2b+1)2^{-m}, with the integer b ranging over its length-(m-1-n) suffix choices. The true event endpoints deviate from the ideal midpoint by O(theta^n), because all subsequent perturbations have total absolute value O(theta^n). The ideal dyadic hull differs at its outer end from the true hull by O(theta^n), negligible compared with delta_n, so y is in the ideal hull for large n. Since theta^n=o(2^{-m}) and 2^{-m}=o(delta_n), the true anchor event J is within O(2^{-m}) of y and entirely inside the regular ball and P. Its length h_m is between c theta^m and D theta^m.

Suppose a different-depth event at n<j<=K meets J. Its level-n ancestor must be one of the k active prefixes of y. Its ideal midpoint relative to that ancestor is L(2b'+1)2^{-j}; comparison with the anchor midpoint and the equality for u_i-u_anchor above yield

    |d_i - ((x_i(n)-x_anchor(n))+(2b'+1)2^{-j}-(2b+1)2^{-m})|
        <= C_2 theta^n,

where x_i(n) is the dyadic prefix sum and C_2 is uniform. If j!=m, the expression in parentheses has odd numerator at denominator 2^q, q=max(j,m), since n<j,m and precisely the finer midpoint has odd numerator there. Then q is in [m,rho m] and C_2 theta^n <= C_2 2^lambda 2^{-gamma q}; take B at least that fixed constant. This contradicts the good-offset selection. Thus **every different-depth event** through K is absent from J, not merely those of the opposite sign.

For same-depth events we need the additional sparse-label hypothesis. If the chosen anchor label is in B_m, all y giving that label lie within C_3 2^{-m} of its event center, for a uniform C_3. The measure of such y is at most 2C_3 2^{-m}#B_m=o(1). Since the family of Y_P is finite and each has fixed positive measure, this discards at most another quarter of each Y_P for all sufficiently large chosen m. For the remaining y the anchor label is outside B_m; the starts of any other level-(m-1) parent are separated from its start by strictly more than D theta^m. Their event intervals of common length h_m cannot meet J. So among all events at n<j<=K precisely the selected event can meet J.

Take the closed middle half I of J. Each of the k active depth-n labels has constant active descendants throughout I at every intermediate depth: inductively, the parent contains I, and absent a child boundary event meeting I exactly one child contains all of I. All non-active parent labels miss I. At the selected event only the anchor parent is affected, yielding two children covering all I in the overlap case or no child in the gap case. All other parents continue uniquely. Subsequent depths through K again have no events. Consequently I has exactly k+1 (overlap) or k-1 (gap) fixed labelled active depth-K hulls, each containing every point of I, with the old labels continued bijectively except for the one prescribed split or deletion. Every other depth-K hull misses I.

The total length of subsequent events from these hulls is at most (k+1)C_1 theta^K=o(theta^m). Off their union, each of the active hulls has one and only one true continuation at every point. Thus at least half of I has exactly the asserted new number of true selectors (zero allowed in the last gap case). This establishes positive-measure exact refinement and, crucially, the complete list of active labels on the closed interval.

Quantitative multiplicity of choices: if |Y_P|>=|P|/2, the good y have measure >=|P|/8. Choose a maximal finite A 2^{-m}-separated subset of them, where A is a fixed sufficiently large constant compared with the O(2^{-m}) displacement above. The union of neighborhoods of radius A 2^{-m} covers the good set, so there are at least c_0 |P|2^m choices. Their resulting intervals are pairwise separated by at least c_2 2^{-m}, where c_0,c_2>0 are fixed independently of stage and family. For arbitrary positive-measure Y_P the same conclusion holds with |Y_P| in place of |P|.

## 4. All finite levels and Cantor topology

Every U meeting E contains a closed interval with a positive-measure set of regular points of some exact k>=1, by Section 1 and countable additivity. Use Section 3 with one parent to decrement this k via gap refinements to 1, or increment via overlap refinements to any larger prescribed integer. Each refinement preserves a closed parent with a positive-measure regular set of the new exact multiplicity, so all exact finite positive counts occur on positive measure in U. Applying one additional gap to a count-one interval gives an interval with no active hull at the cutoff, hence an open subinterval disjoint from E. So E has empty interior. Compactness follows from the selector product; no isolated points occur, since flipping a sufficiently late positive atom changes a represented point by an arbitrarily small nonzero amount. Section 1 gives positive measure. These establish the asserted fat Cantor topology without assuming independent prior results.

For the next section we can start with one closed parent interval with a single active hull at a cutoff and at least half its points of exact multiplicity one. If the starting decrement did not already provide such an interval, take a regular count-one y at large n and a closed interval of length delta_n centered there, contained in the unique active hull and U, missing all other hulls. Subsequent event length is <=C_1 theta^n=o(delta_n), giving the required density. Take all interval lengths at most one.

## 5. Realizing the entire fiber, not just a subset of it

Fix an infinite nonempty compact metrizable zero-dimensional T. It has a countable separating clopen family (a countable clopen base follows from compact metrizability and zero-dimensionality). Its membership bits embed it continuously in the binary product as a closed subset. Equivalently, its pruned binary-prefix tree gives finite clopen partitions. Enumerate the genuine two-child splits of that tree ancestor-first, ignoring unary edges and empty children, one split at a time. This produces partitions P_l of T with l+1 nonempty clopen cells, refining each other by splitting precisely one prescribed cell at each step and with all distinct points eventually separated. Infinitely many splits exist since T is infinite. Every compatible sequence of cells determines one point of T by compactness and separation.

At stage zero take the count-one interval from Section 4, with its active label matched to T. At each stage l we have finitely many disjoint closed intervals, all of common length h_l, and inside each exactly l+1 active labels at the common cutoff, one for each cell of P_l; each label contains the entire interval, and at least half the points have exactly one true continuation per label. In every parent designate the label corresponding to the next split of the abstract partition. Use Section 3 simultaneously for all parents with the overlap sign and with their regular exact-count subsets. The anchor at a good y is the unique actual selector extending that designated label, measurable by Section 1. Choose m arbitrarily large and beyond the previous cutoff. Keep separated child intervals of length h_{l+1}=|r_m-a_m|/2, at least c_0 h_l 2^m children in each parent. Each of the non-designated labels has one descendant at K, the designated label has two. Match these labels to the refined partition, choosing a fixed order for the two new children within each parent. At the new cutoff the complete active list is established on each whole closed interval, and at least half its points have precisely the new count. This supplies the induction. Depths grow without bound. For large m every parent has at least two children; also arrange global separation of children by c_2 2^{-m}, using the positive distances between finitely many old parents.

Let Q be the intersection of the decreasing finite unions of these intervals. It is compact, nonempty, and has no isolated points, since every parent has two or more children and lengths tend to zero. For any y in Q there is one nested sequence of spatial intervals. Every actual selector for y must have a prefix in the **complete** active label list at each cutoff. Conversely, every compatible sequence of active labels extends to one unique infinite selector; all its partial hulls at the cutoffs contain y, hence its sum is y. These two maps are inverse. They are continuous in the product topologies because every finite selector prefix is determined by the label at a sufficiently deep cutoff, and each label is determined by the corresponding finite prefix. The refinement maps are exactly the clopen-partition maps of T. Thus the entire selector fiber of y is homeomorphic to T, with no possible omitted extra selector. In particular a partition system that always splits the same continuing spine produces exactly one limit path and one isolated path per split, rather than a perfect uncountable fiber. This distinguishes the result from merely showing that arbitrarily large finite counts occur near y.

## 6. Sharp dimensions

If a point has infinitely many true selectors, its prefix tree must branch at arbitrarily late depths (finitely many branching vertices would give finitely many paths). Such points lie in the limsup of the labelled overlap event intervals of lengths <=D theta^m. Their s-dimensional cost is summable for every s>1/lambda, since 2 theta^s<1. Hence all infinite-fiber loci have Hausdorff dimension <=1/lambda and are null. In particular the compact perfect Q above contains no interval and is a Cantor set.

For the matching lower bound let m_l be the chosen depth producing level l>=1; h_l is between (c/2)theta^{m_l} and (D/2)theta^{m_l}. All children have separation >=c_2 2^{-m_l} and each parent has at least c_0 h_{l-1}2^{m_l} children. Choose m_l arbitrarily large so that h_l decreases, log(1/h_{l-1})/m_l->0, and a probability mass split equally among the children of each parent has maximal child mass M_l<=h_l^{s_l}, for a predetermined increasing sequence s_l->1/lambda from below. This is possible since the maximal child mass is at most M_{l-1}/(c_0 h_{l-1}2^{m_l}), whereas h_l^{s_l}>= (c/2)^{s_l}theta^{s_l m_l} and 2theta^{s_l}>1. These cylinder masses define a Borel probability measure on Q via the compact tree of choices.

Fix any s<1/lambda with s>0; then M_l<=C_s h_l^s at all levels, after allowing a constant for finitely many early levels. An interval B of length r with h_l<=r<h_{l-1} meets at most two level-(l-1) parents (ensure their separation exceeds their own length, by choosing depths large), and O(1+r2^{m_l}) of their children at level l. If r<=2^{-m_l}, its mass is O(M_l)<=O(r^s). Otherwise its mass is O(M_{l-1} r/h_{l-1})<=O(r^s), since r<h_{l-1} and s<1. The mass-distribution principle gives dim_H Q>=s for every such s. Together with the upper bound this gives equality.

Every nonempty relatively open subset of Q contains an entire parent portion. At arbitrarily late levels m_l a descendant parent contains at least c_0 h_{l-1}2^{m_l} separated points of Q at spacing c_2 2^{-m_l}. Their logarithmic covering exponent tends to 1 because log(1/h_{l-1})/m_l->0. Thus every nonempty relatively open subset has upper box dimension 1. If dim_P Q<1, the countable-cover characterization of packing dimension would cover Q by sets whose upper box dimensions are bounded by some s<1. Taking their closures relative to Q preserves that bound, but Baire's theorem for compact Q forces one closure to contain a nonempty relative open subset, a contradiction. Therefore dim_P Q=1. The choice of initial U was arbitrary, establishing the local statements.

## 7. Random perturbations meet the sparse-label hypothesis

For the proposed independent b_j model write e_j=(-1)^j b_j theta^j. All atoms are positive since |e_j|<2^{-j}. With every b_j=1, the gap difference is

    a_m-r_m=(-1)^m theta^m (1+2theta)/(1+theta).

Changing the coefficients by at most epsilon changes this by at most epsilon theta^m/(1-theta)<theta^m/2. Thus even gaps and odd overlaps are uniformly comparable, with c=1/2 and some uniform D. Both parity classes have upper logarithmic density 1/2.

Consider ordered distinct pairs p,q at length m-1 with first differing index j. Write their exact dyadic grid difference z=sum_{i<m}(p_i-q_i)2^{-i}. If |s(p)-s(q)|<=D theta^m, then |z|<=C_4 theta^j with a deterministic C_4, since the total possible perturbation difference from j onward is <=(1+epsilon)theta^j/(1-theta). The distinct binary words have distinct dyadic grid values, with grid spacing 2^{-(m-1)}. For each fixed p, if C_4 theta^j is less than that spacing, no q is possible. Otherwise there are at most 3 C_4 theta^j 2^{m-1} possible q (overcounting those with the wrong first differing index is harmless). Condition on all coefficients other than b_j. For any such pair with first difference j, its true sum difference is affine in b_j with slope of magnitude theta^j; therefore the probability of distance <=D theta^m is at most 2D theta^{m-j}/epsilon. Multiplying the grid count by this probability and summing over p and j yields expected ordered near-pair count <=C_5 m 4^m theta^m. The expected fraction #B_m/2^{m-1} is at most C_6 m(2theta)^m. Its sum over m is finite. By Tonelli the sum of the nonnegative random fractions is finite almost surely, implying the sparse-label hypothesis. The event just proved depends only on the sequence, not on T, so there is no uncountable intersection of probabilistic exceptions. On this one probability-one event the deterministic theorem applies to every T.

## 8. Formal verification and scope

The standard Lean 4.36.0-rc2 file [UniversalFibers72.lean](../sims/UniversalFibers72.lean), exact Git blob e4d28aaf70ae09bd14f6288c8add5a856aa2a563, kernel-checks eight named statements (no sorry, no custom axioms): decoding every compatible path to a selector satisfying every stage, encoding every such selector as a compatible path, both inverse identities, two enclosure pruning/coverage lemmas, and exact binary-comb path classification and realization. The file treats arbitrary increasing prefix depths, not a finite truncation or a fabricated all-path premise. It formalizes the discrete correspondence; the analytic sparse-label, measure, separation, topology and dimension arguments above remain ordinary mathematics.

Builds on A42's odd-dyadic gap argument and A15's continuum-fiber and dimension arguments in this dossier; the new additional same-depth label control isolates a prescribed **single** split, preserving the full set of possible selectors. The random sparse-label bound makes the new condition non-vacuous at every decay exponent. Compare the earlier arbitrary individual-fiber realizations in [graph-fibers](../../achievement-cardinal-functions-graph-fibers/README.md): the present theorem has a fixed fat Cantor achievement set carrying all compact zero-dimensional types locally with sharp dimensions. It does not require the entire achievement map to be countable-to-one. The classical compact-space and dimension facts used are standard; the combined near-dyadic theorem and simultaneous spectrum are author-level pending independent review and external priority. No new original-problem count. In the fixed P2/P3 sequences the sparse-label condition is not established by this paper.
