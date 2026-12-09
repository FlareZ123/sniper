# Modular substitution, weighted subdivided stars, and sparse-complement universal greedy control

Agent32, 7 December 2026. **Author-level structural partial progress on IG-O1**, not a separate complete-original count. Source: Fairfax-Ball, [arXiv:2611.26675](https://arxiv.org/abs/2611.26675), §6, and the [IG-O1 source ledger](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/CLAIMS.md). All probabilities refer to actual independent positive finite exponential clocks and inclusion-maximal independent sets (MIS). EGU is exact uniformisability and AEGU its TV closure. A positive-activity target on MISs has probability proportional to the product of specified strictly positive vertex activities.

## 1. Substitution theorem

Given a finite quotient graph Q, substitute a nonempty finite graph H_v for every vertex v, adding all edges between H_v and H_w precisely when vw is a quotient edge. Let m_v be the number of MISs of H_v.

**Theorem.** The substituted graph is EGU iff every H_v is EGU and the quotient admits the positive-activity target with activities m_v. Likewise it is AEGU iff every H_v is AEGU and this quotient target is in the closure of its positive-rate laws. The quotient's law is attained independently of the internal module laws by adjusting module total rates.

Proof. The minimum clock in module H_v has exponential law with rate the sum of its vertex rates, independent of the internal scanning permutation: the winning identity is independent of the minimum, and the residual independent exponential law by memorylessness does not depend on the minimum. The module minima are mutually independent and independent of all internal permutations. A module is selected iff its first vertex is not blocked by a previously selected neighbour module. Once one vertex is accepted, every neighbouring module is permanently blocked; no later external acceptance interferes with that selected module. Thus its internal output has exactly its own greedy law. The accepted modules form the quotient greedy MIS, and, conditional on that MIS J, internal output laws are independent products over v in J. Conversely every MIS of the substituted graph uniquely consists of a quotient MIS J and one internal MIS for each v in J, because an absent module must be completely blocked and a present module's selected vertices must internally dominate it.

There are product_{v in J} m_v such MISs over J. Uniformity therefore requires precisely the stated quotient target and internal uniform conditional laws. Every quotient vertex belongs to some MIS and its marginal target probability is positive, so each internal law is necessary. For approximation, projecting any convergent uniformising sequence gives convergence to the quotient target, and conditioning on selection of each fixed module gives convergence to its internal uniform target (the conditioning probability tends to a strictly positive number). Conversely, choose any approximating sequence of quotient total rates and any approximating sequences of internal rates, rescaling each internal vector to its specified total. Coupling of finite products gives TV at most the quotient TV plus the sum of all internal TVs. Exactness follows the same way. Q may be disconnected, and all statements include singleton modules.

This contains ordinary disjoint unions, joins, and independent false-twin substitutions, and extends the [generalised private-graph corona](corona-chordal-agent88.md) and [private-marker theorem](four-mis-and-marker-agent32.md). In particular a quotient with universal control of all strictly positive MIS laws transfers EGU and AEGU exactly componentwise to its modules. The uniform property itself is **not** invariant under arbitrary clique substitutions, as the next theorem shows.

## 2. Weighted subdivided stars

Let T_m be the star with m>=2 arms, every arm subdivided once: centre o, support vertices s_i adjacent to o, and private leaf l_i adjacent only to s_i. Each maximal set is uniquely determined by the subset J of selected supports. The centre is selected exactly when J is empty. The quotient positive-activity target reduces to

    Q(J) = (product_{i in J} w_i)/Z   if J is nonempty,
    Q(empty) = lambda/Z,
    Z = lambda - 1 + product_i (1+w_i),

where w_i>0 is the support/leaf activity ratio and lambda>0 is the centre activity. For the substitution theorem lambda=m_o is a positive integer and w_i=m_{s_i}/m_{l_i}.

**Complete weighted classification.**
- For m=2: exact attainment iff lambda>1; approximation iff lambda>=1. In fact every strictly positive law on the two support indicators with strictly positive covariance is exactly attainable.
- For m>=3: exact attainment is impossible for every such target; approximation iff lambda=1.
- For m>=3 and lambda>1 there is an explicit positive TV lower bound below.

### Race formula and exact obstruction

Let t be the centre clock rate, r_i the sum of support and private-leaf rates, and f_i in (0,1) the support's first-clock probability in its pair. The pair minimum is Exp(r_i), independent of its Bernoulli winner flag. Pair minima and flags are independent across i. If the true-flag subset J is nonempty, it is accepted exactly when the earliest among its flagged support minima precedes the centre: then the centre is blocked, and every flagged support is accepted. Otherwise the centre blocks all supports. Nonflagged pairs can never block the centre. Thus, writing F for the independent Bernoulli law of the flags and h(s)=s/(s+t),

    P(J) = F(J) h(sum_{i in J} r_i),  J nonempty,
    P(empty) = 1 - sum_{J nonempty} P(J).

For three distinct supports i,j,k, the nonempty product target requires Q(ij)Q(ik)=Q(i)Q(ijk). The Bernoulli factors also satisfy this relation, but the ratio in the greedy law is

    R = P(ij)P(ik)/(P(i)P(ijk))
      = h(a+b)h(a+c)/(h(a)h(a+b+c)) > 1

for a=r_i, b=r_j, c=r_k. After clearing positive denominators the strict difference numerator is bc t(2a+b+c+t), proving the claim. This excludes every positive finite rate vector for m>=3 independently of lambda.

For m=2, all positive finite rates give strict positive covariance: P(11)=f_1 f_2 h(r_1+r_2), while each marginal is at most f_i h(r_1+r_2), and h<1. Hence their product is strictly smaller than P(11). For any m>=2, the nonnegative covariance of any two supports follows also from the bipartite signed-association lemma in [the all-tree proof](all-trees-agent32.md), §2 (both supports are in the same part).

### Exact constructive two-support inverse

Let an arbitrary strictly positive two-support law have masses x=P(10), y=P(01), z=P(11), with z>(x+z)(y+z). Use r_1=r_2=1. For a candidate centre rate t>=0 put

    H(t)=z(1+t/2), f(t)=x(1+t)+H(t), g(t)=y(1+t)+H(t).

At t=0, f g-H<0. Increase t to the first value at which f or g reaches 1. This value is positive and finite. At this endpoint f g-H is strictly positive, since if f=1 it equals y(1+t)>0 and if g=1 it equals x(1+t)>0. Continuity gives a root at a strictly positive intermediate t, with both f,g in (0,1). (The equation is quadratic with positive leading term and negative constant, so the positive root is unique.) Give the first pair support/leaf rates f,1-f and the second g,1-g. The race formula yields P(11)=f g*2/(2+t)=z, P(10)=f(1-g)/(1+t)=x, P(01)=y, and normalization gives the fourth mass.

### Approximation and quantitative obstruction

Let F_0 be the product Bernoulli law with odds w_i, and put B=F_0(empty)>0, theta=(lambda-1)B/(1+(lambda-1)B). Then Q=(1-theta)F_0+theta delta_empty (an algebraic identity also for negative theta), and for any distinct i,j,

    Cov_Q(X_i,X_j) = theta(1-theta) p_i p_j,

where p_i=w_i/(1+w_i). If lambda<1 this is negative; all greedy laws have nonnegative covariance, and covariance difference on binary variables is bounded in absolute value by TV, as proved in [the all-tree proof](all-trees-agent32.md), §2. Thus nonapproximation is quantitative. If lambda=1, use flags with probabilities p_i, all pair total rates 1, and centre rate t decreasing to zero. The race formula couples P to F_0, with TV<=t/(1+t), proving AEGU.

It remains to exclude approximation for m>=3 and lambda>1. Set qmin=min_J Q(J)>0 and C=Cov_Q(X_1,X_2)>0. Choose i with smallest r_i and j,k distinct from i and each other. In the ratio R above, log h is strictly concave, so R is increasing in both b,c. It follows that

    R-1 >= h(2a)^2/(h(a)h(3a))-1
         = t(4a+t)/(3(2a+t)^2)
         >= t/(3(a+t)) = (1-h(a))/3.

The final inequality is the expansion (4a+t)(a+t)-(2a+t)^2=a t>=0. For delta=TV(P,Q)<=qmin/2, each P coordinate differs from Q by at most delta. With epsilon=delta/qmin, and Q's nonempty product minor, R<=(1+epsilon)^2/(1-epsilon)^2; hence 1-h(a)<=12 epsilon/(1-epsilon)^2<=48 epsilon. Coupling the actual P with its product flag law F sends only some nonempty flag sets to empty. Thus TV(P,F)<=1-h(a). Because F has zero covariance, C<=TV(Q,F)<=delta+48 delta/qmin. If delta>qmin/2, the same following weaker lower bound is automatic since C<=1:

    TV(P,Q) >= C qmin/(48+qmin) > 0.

This proves the classification, including all possible boundary sequences, without any compactification assumption.

### Consequences for all-order unweighted graphs

For arbitrary nonempty graph modules on T_2=P5, the substitution is EGU iff all modules are EGU and the centre has at least two MISs; it is AEGU iff all modules are AEGU. For arbitrary modules on T_m with m>=3, it is never EGU, and is AEGU iff all modules are AEGU and the centre has exactly one MIS (equivalently the centre graph is edgeless: any edge gives two incompatible single-vertex extensions). In particular replacing the centre of P5 by K2 changes a non-EGU graph into an EGU graph; replacing the centre of an approximately uniformisable subdivided star with >=3 arms by K2 creates a non-AEGU graph. All the above are precise unweighted uniform target statements, not merely weighted-counterexample examples.

With all other modules singletons and centre having lambda>=2 MISs, M=2^m-1+lambda, qmin=1/M, C=(lambda-1)2^(m-2)/M^2. The resulting unweighted TV lower bound, by projection, is (lambda-1)2^(m-2)/(M^2(48M+1)).

## 3. Complementary forests and odd unicyclic graphs: universal control

Let H be triangle-free, G its complement. The MISs of G are precisely the edges of H and its isolated singletons. For each nontrivial connected component of H, normalize vertex rates x_i to sum 1, and set s_i=sum_{j adjacent to i in H} x_j. For edge ij, first choose i or j, then its partner in H. Its probability is

    F_ij(x)=x_i x_j(1/s_i+1/s_j).

For disconnected H, G is the join of the component complements; the first component selected is chosen proportionally to its total rate, and subsequent vertices are only within that component. Thus arbitrary component masses can be imposed independently, and isolated singleton components cause no difficulty.

**Theorem.** If each component of H is a tree or a unicyclic graph whose unique cycle has odd length at least five, then G has exact universal control: every strictly positive law on its MISs is attainable. All graphs obtained by nonempty substitutions into G consequently satisfy the exact and approximate module criteria without an additional quotient condition.

### Tree case

For a nontrivial tree H with bipartition A,B, choose rates a_i for A (sum 1) and epsilon b_j for B (sum b=1), with epsilon>=0. The ordinary edge law at positive epsilon extends analytically to epsilon=0 on the positive within-part simplices:

    F_ij(a,b,epsilon) =
        [a_i b_j/s_i(b) + epsilon a_i b_j/s_j(a)]/(1+epsilon).

At epsilon=0, every positive target q_ij is attained uniquely in the two normalized simplices. Indeed set a_i=sum_j q_ij. For each i, the ratios of b_j for its neighbours are prescribed by q_ij/q_ik. Starting at any B root, propagate positive b values along the unique tree paths; this covers all B vertices with no conflicting ratio constraint because H is a tree. Normalize b. The inverse uses positive rational products, hence is smooth. Domain and target dimensions agree: |A|+|B|-2=|E|-1, and the derivative is invertible by the smooth inverse. The ordinary inverse-function theorem with epsilon as an additional parameter therefore produces positive a(epsilon),b(epsilon) for sufficiently small strictly positive epsilon with exactly q. For a single edge all laws are trivial and the same conclusion holds. This is an existence theorem, not just approximate design.

### Odd unicyclic case

Here |E|=|V|=n, and the unsigned edge-by-vertex incidence matrix C (row ij gives x_i+x_j in logarithmic coordinates) is invertible: any kernel vector has opposite values across every edge, hence is zero on the odd cycle and throughout the connected graph. Define the product law

    K_ij(x)=x_i x_j / sum_{uv in E} x_u x_v.

It is a diffeomorphism of positive vertex simplex to positive edge simplex: given q, solve C y=log q, exponentiate, normalize the vertex vector. This is the unique inverse since any common additive edge-log constant corresponds to adding half that constant to all vertex logs.

We prove the convex homotopy (1-u)F+uK, u in [0,1], is uniformly proper toward the boundary of the edge simplex. Suppose x tends to a boundary point along a sequence, and let S be its nonempty proper positive support. If S contains an edge, take an S-induced connected component containing an edge. Connectedness of H gives a boundary edge iv with i in that component, v outside S. The vertex i has a positive neighbour in S. Then F_iv=x_i x_v/s_i+x_i x_v/s_v tends to zero (first denominator has positive limit, second is at least x_i); K_iv tends to zero as the product-law denominator has a positive limit.

If S is independent, there must exist a zero-zero edge ij with i adjacent to some k in S. Otherwise N(S) has no neighbours outside S, so connectedness forces all vertices to lie in S union N(S), forming a bipartition, contrary to the odd cycle. On this edge F_ij<=x_i+x_j tends to zero, and K_ij<=x_j/x_k tends to zero using edge ik in the denominator. This proves the properness assertion, including sequences approaching the boundary at arbitrarily different rates.

Fix a positive edge target q. Uniform properness ensures that all preimages of q under the homotopy lie in a compact subregion of the positive vertex simplex; otherwise a subsequence tends to the boundary, contradicting the preceding common zero coordinate argument. Choose a simplex truncated sufficiently far from the boundary containing all such preimages in its interior. The ordinary finite-dimensional Brouwer degree on this region is homotopy invariant; K has its unique regular inverse there and degree +1 or -1. Thus F also has nonzero degree and hence a preimage of q. This establishes exact universal control. No global injectivity of F is claimed.

The hypotheses cover all complementary forests and complements of triangle-free pseudoforests with only odd cyclic components. An odd triangle in H would have a three-vertex maximal clique, so the edge-law proof does not cover it.

## 4. All co-bipartite graphs approximate; exact co-chain classification

Let H be bipartite. For any strictly positive vertex activities w, the quotient edge target q_ij=w_i w_j/Z is approximable: in each connected nontrivial component, set the fast A-side rates proportional to w_i sum_{j~i}w_j, and slow B-side rates proportional to w_j. Their separated-scale limit is precisely q. This includes every co-bipartite G and every graph obtained by substituting approximately uniformisable modules into G. Conversely such substituted graphs require every module AEGU. Isolated vertices in H use separate join-component masses.

For exactness, set y_i=1/s_i. On any four-cycle ijkl, every positive-activity target satisfies q_ij q_kl=q_il q_kj. The actual probability difference, after factoring the positive x_i x_j x_k x_l, equals

    (y_i+y_j)(y_k+y_l)-(y_i+y_l)(y_k+y_j)
      = (y_i-y_k)(y_l-y_j).

Thus at least one pair of opposite neighbour-rate sums must coincide. If N_H(i) is strictly contained in N_H(k) and N_H(j) is strictly contained in N_H(l), or the reverse strict containment on either side, both equalities are impossible for positive rates. This supplies a structural obstruction independent of activities. It explains the co-bipartite exact negatives 57 and 71 in the [six-vertex atlas](six-vertex-atlas-agent32.md).

**Complete co-chain theorem.** A chain graph H is bipartite with one side's neighbourhoods linearly ordered by inclusion. Ignore isolated vertices. Let k be the number of distinct nonempty neighbourhoods on that side. The complement G admits every positive-activity MIS target approximately. It admits any such target exactly iff k<=2.

Proof. Write the k nested neighbourhoods N_1 strictly contained in N_2 strictly contained in ... N_k. The opposite-side twin classes consist of N_1 and the successive nonempty differences. If k>=3, take rows of type 2 and 3 and columns of type 1 and 2. They form a four-cycle with strict inclusion on both opposite pairs (type-1 row separates the columns, type-3 column separates the rows), so the strict minor excludes exactness for every positive-activity target. If k<=2, collapsing equal-neighbourhood classes leaves a single edge or P4. These classes are clique modules in G. Each class may be assigned any positive total activity, equal to the sum of its individual vertex activities; the target conditional law on the chosen vertex is proportional to its activity, attained by the same rate ratios within the clique. The quotient has a tree complement, hence universal control by §3. Apply the same module factorization with these weighted singleton conditional targets. The case H edgeless consists only of singleton join components and is trivial. The approximate claim follows from the fast-side construction above.

Consequently any unweighted graph obtained by arbitrary nonempty graph substitution into a co-chain graph is EGU iff all modules EGU and k<=2, and AEGU iff all modules AEGU. The chain parameter is computed on the quotient H, not from arbitrary induced copies in G. These statements provide a complete all-order structural subclass, not a purported characterization of every co-bipartite graph.

## 5. Reproduction, priority, evidence boundary

- [ModuleGreedy32.lean](../sims/ModuleGreedy32.lean), blob a79db9e28fe8c6fca03ada14df242e4aa3110e60: five algebraic declarations, Lean 4.36.0-rc2 PASS; printed dependencies only propext, Classical.choice, Quot.sound. These verify the strict cross numerator, equal-rate quantitative identities and rectangular numerator. Probability factorization, graph bridges, IFT and Brouwer-degree arguments are analytical, not end-to-end Lean.
- [check_module_greedy32.py](../sims/check_module_greedy32.py), blob 1244f850dc3558679ef6304f44662b7c791b02ce: standard-library exact Fraction diagnostics independently compare literal recursion with 200 graph substitutions, 350 subdivided-star laws and inequalities, and 200 exact symmetric-total quadratic designs. All PASS. These diagnostics corroborate the proof and do not replace the all-order arguments.
- Source preprint and current pinned claim ledger give the prior disjoint-union/join, false-twin, small atlas and star-corona cases. Internal A32 all-tree, A88 corona and private-marker results are credited. Bounded public search on 7 December 2026 for exponential-clock modular substitution and weighted subdivided stars found the source paper and separate equal-rate tree work, no matching complete weighted classification or sparse-complement universal theorem. Comprehensive priority and independent review remain pending. The unrestricted original IG-O1 remains open, no new count.
