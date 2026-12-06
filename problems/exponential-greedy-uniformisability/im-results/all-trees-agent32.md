# Exact and approximate exponential greedy uniformisation on every finite tree

**Agent 32 — 2026-12-06.** Complete classification of the tree restriction of the open structural question IG-O1 in Fairfax-Ball, *Uniformising random greedy maximal independent sets on graphs with at most five vertices*, [arXiv:2611.26675v1](https://arxiv.org/abs/2611.26675v1), §6. Author-level theorem; unrestricted IG-O1 remains open, no new verified-original count.

## 1. Statements

Scan a finite simple graph in increasing order of independent exponential clocks with strictly positive finite rates, accepting a vertex if no previously accepted neighbour exists. Write P for the resulting law on inclusion-maximal independent sets, U for their uniform law, EGU for exact attainment P=U at some rate vector, and AEGU for infimum TV(P,U)=0 over those rate vectors.

For a tree T on at least three vertices, let L be its leaves, S the vertices adjacent to a leaf (the supports), and R=V(T) minus (L union S), the unsupported nonleaves. These three sets partition V(T).

**Theorem.** For every nonempty finite tree T:
- T is EGU if and only if its diameter is at most three (including K1 and K2).
- For |V(T)|>=3, T is AEGU if and only if R is independent. K1 and K2 are EGU and hence AEGU.
- If R is independent, positive finite rates can be constructed for every t>=1 giving TV(P,U)<=(|S|+|R|-1)/(1+t).
- If R contains an edge, every independent tie-free clock law (not only exponentials) has TV(P,U)>=1/M^2, where M is the number of maximal independent sets. A more precise positive integer-numerator bound is given in §3.

This classifies forests componentwise by independence of the component laws: the uniform law of their maximal sets is the product of the uniform component laws; a marginal TV is at most joint TV and the joint TV is at most the sum of component TVs.

**Extensions.** For a connected bipartite graph on at least three vertices, the same obstruction applies whenever an edge xy of G[R] is a bridge of G and x has no other neighbour in R. In particular if G[S] is a forest and every edge of G[R] is a bridge, AEGU holds exactly when R is independent. For an arbitrary connected graph on at least three vertices, R independent and G[S] chordal is sufficient for AEGU. We do not assert these last conditions necessary on arbitrary graphs.

## 2. Signed association

We give the short self-contained version of the repository Critic's signed-correlation lemma [path-correlation-critic-20261206.md](path-correlation-critic-20261206.md). Bipartition the graph into A,B. Write X_v for acceptance and sign it as X_v for v in A, 1-X_v for v in B. Moving an A vertex earlier or a B vertex later in the scan increases every signed coordinate. Indeed, swap two consecutive opposite-part vertices to put A before B. If they are nonadjacent or either already blocked, their acceptances do not change. Otherwise they exchange acceptance in the increasing signed direction. Subsequently, the old accepted A set is contained in the new accepted A set and the new accepted B set is contained in the old accepted B set: the inclusions propagate at each next vertex by the acceptance rule. Same-part adjacent swaps commute.

Hence the signed outputs are increasing functions of the independent signed clocks (minus T_v on A, T_v on B). For two bounded increasing functions of independent coordinates, covariance is nonnegative. For one coordinate use the identity Cov(f(Z),g(Z))=E[(f(Z)-f(Z'))(g(Z)-g(Z'))]/2 for independent copies; induction by total covariance gives the general statement. In particular ordinary covariance is nonpositive across opposite parts, nonnegative within one part.

For positive finite exponential rates and distinct vertices u,v in the same component, signed covariance is strictly positive. Fix a shortest u=v0,...,vk=v path. The other clocks have positive probability of lying in separated intervals (2i,2i+1) for vi, i>=1, and after 2k+2 outside the path. Conditional on such clocks, changing T_u from below 1 to above 2k+2 exchanges the alternating accepted vertices of this induced path; both signed endpoint coordinates change strictly in the same monotone direction. For all other configurations the change is weakly in that direction. Thus their conditional means as functions of T_u have a strict increase between two intervals of positive clock probability (reverse the direction if u in A). The independent-copy identity gives strict covariance of the conditional means, and the other conditional covariance is nonnegative by the same association lemma.

Finally for any two laws P,Q and two binary random variables X,Y, let a=(E_P X+E_Q X)/2 and b=(E_P Y+E_Q Y)/2. Direct subtraction gives Cov_P(X,Y)-Cov_Q(X,Y)=(E_P-E_Q)[(X-a)(Y-b)]. The range of the function on the four binary inputs is at most one: the same-coordinate differences are bounded by a,1-a,b,1-b and the diagonal differences by |a-b| or |1-a-b|. Therefore absolute covariance difference is at most TV(P,Q). A strictly wrong covariance sign in the uniform law proves a rate-independent gap.

## 3. Necessary AEGU condition: the bridge determinant

Suppose first that T[R] has an edge. A nontrivial component of this induced forest has a leaf x and its unique R-neighbour y. Both x,y are unsupported nonleaves. Every neighbour of x other than y is a support; choose one such neighbour u. Choose any neighbour v of y other than x. These exist since deg(x),deg(y)>=2. Delete xy, leaving rooted halves G_x,G_y. In the half rooted at z let a_z,b_z,c_z count independent subsets dominating every vertex other than possibly z, in the three mutually exclusive states:
(a) z selected;
(b) z omitted and internally dominated;
(c) z omitted and internally undominated.
For z=x let d_x count state-b subsets selecting u; similarly d_y counts state-b subsets selecting v.

All a_z and d_z are positive: extend the specified root or specified neighbour to a maximal independent set of its half. Also c_y>0: root each child branch of y separately. Its child w is nonleaf in T because y is unsupported, so has at least one child in that branch; choose a maximal independent set of the branch containing a child of w, which excludes and dominates w. Combining these choices leaves y undominated and all other vertices dominated. Equivalently, on any bipartite half, take all vertices in the root's part except the root; because no child is a leaf of the whole graph, every opposite-part vertex has another neighbour in that part.

Crucially c_x=a_x. Every neighbour of x in its half is a support and has a private leaf in that half. In a state-a assignment all such neighbours are omitted and their private leaves must be included. Therefore removing x does not undominate any other vertex and leaves x undominated. Conversely add x to any state-c assignment. These operations are inverse bijections. (In subtree-count notation, a_x=prod_i(b_i+c_i) and c_x=prod_i b_i, with every c_i=0.)

The only compatible pairs of half states across xy are (a,b), (a,c), (b,a), (c,a), (b,b): both roots cannot be selected, and an undominated omitted root needs the other selected. Consequently, writing M for the number of maximal independent sets of T,

    M = a_x(b_y+c_y)+(b_x+c_x)a_y+b_x b_y
      = (a_x+b_x)(a_y+b_y)+a_x c_y.

Selection of u forces x into state b; selection of v forces y into state b. Thus the counts for u, v and both are respectively

    M_u = d_x(a_y+b_y),
    M_v = d_y(a_x+b_x),
    M_uv = d_x d_y.

The exact covariance numerator is

    M M_uv - M_u M_v = a_x c_y d_x d_y > 0.

But u-x-y-v is an odd-length path, so u,v are in opposite bipartition parts. By §2 every independent-clock greedy law has Cov_P(X_u,X_v)<=0. The uniform covariance is the positive integer a_x c_y d_x d_y divided by M^2. The TV bound in the theorem follows.

Nothing in the gluing argument requires acyclicity within the two halves. The private-leaf bijection and the alternative bipartition construction of c_y apply to the stated bridge in any connected bipartite graph. If every R-R edge is a bridge, G[R] is a forest; a terminal R vertex gives such a bridge whenever an R edge exists.

## 4. Sufficient AEGU condition: exact ordered support law

Now suppose R is independent. Every maximal independent set is uniquely determined by its independent subset I of the support graph H=G[S]:
- a support is selected exactly when in I;
- all private leaves of each omitted support, and no private leaves of each selected support, are selected;
- an unsupported nonleaf is selected exactly when it has no selected support neighbour.

Indeed, the only neighbours of an unsupported vertex are supports, and they are independent of one another only when H happens to impose that; the criterion for an omitted unsupported vertex is simply domination by at least one selected support. The extension is independent and dominates every omitted vertex; conversely maximality forces each of the listed choices. Thus the uniform target corresponds bijectively to the uniform law on *all* independent subsets of H, not just maximal ones.

In a tree, H is a forest. Root each component and choose a parent-before-child total order 1,...,s. Assign independent Bernoulli flags with probabilities p_i=1-q_i, where q_i is computed in reverse order by

    w_i = product of q_j over children j of i,
    q_i = 1/(1+w_i).

Every p_i,q_i is strictly between zero and one. Accept an active support unless an earlier accepted support neighbour blocks it. For a specified independent I the probability is the product of p_i over selected i and q_j over omitted j with no selected parent; omitted children of selected parents have unrestricted flags. Relative to the probability of the empty subset, this is

    product_{i in I} (p_i/q_i) * product_{j with parent in I} 1/q_j
    = product_{i in I} w_i/product_{j child of i}q_j = 1.

Thus every independent subset has exactly the same probability. This proof generalises to chordal H: take the reverse of a perfect elimination order, so each vertex's earlier neighbours form a clique. Replace children by later neighbours in the displayed formula; each omitted vertex has at most one selected earlier neighbour. The same factorisation proves exact uniformity of the ordered-flag law. Existence of a perfect elimination order for finite chordal graphs is the standard chordal graph theorem; the tree case uses only rooting and is independent of it. Agent 88's [corona theorem](corona-chordal-agent88.md) proves the same ordered-flag identity.

Implement this ordered law by actual independent exponentials. Group each support with all its private leaves. Give the support rate r_i p_i and split r_i q_i equally among its nonempty leaf set. The minimum clock in the group is Exp(r_i) and independently the winning support flag has probability p_i (competing exponential density). The minima and flags of distinct groups are independent. If the private group wins, it permanently excludes the support; if the support wins, it is accepted iff not previously blocked. A blocked support's private leaves are eventually accepted. No later event within a group changes any other support decision.

Append each R vertex as a separate unit after the s groups, giving a total of k=s+|R| units. Set r_i=t^(k-i) on unit i, t>=1. Couple the true scan to the ordered flag process using the same flags. If unit minima have the prescribed increasing order, every support decision occurs before any R event; the final R choices are then exactly those in the unique extension, since R is independent. An inversion implies an adjacent inversion; each pair of successive exponential minima has inversion probability 1/(1+t). The union bound and coupling inequality give TV<= (k-1)/(1+t). Rates at every finite t are positive and finite. This proves sufficiency and the stated arbitrary-graph extension.

## 5. Exact EGU classification

If R contains an edge, §3 already excludes EGU. If R is nonempty and independent in a tree, take x in R and two distinct support neighbours u,v. They are in different components of H, since any path in H joining them would create a cycle together with u-x-v. Independent subsets of H factor as products over its components. By §4, the uniform maximal-set law has Cov_U(X_u,X_v)=0. They are same-part distinct vertices of the same connected tree, so §2 gives strictly positive covariance under every positive finite exponential law. EGU fails.

If R is empty, the tree is a support tree H with each support carrying one or more private leaves. The same compressed race of §4 is exact for every rate vector without needing the ordering event. If H has three or more vertices, it contains an induced path u-w-v. For support i let r_i>0 be its total rate and c_i=p_i/(1-p_i)>0 its flag odds. For any independent subset J of H, conditional on its support minima X_i (i in J), an omitted j is allowable precisely if its flag is false or its minimum is later than at least one selected neighbouring minimum. By independence and scanning induction,

    P(J)/P(empty)
      = product_{i in J} c_i *
        E product_{j outside J}
        (1+c_j exp(-r_j min_{i in J adjacent to j} X_i)),

with min(empty)=infinity. Couple the singleton expectations for u,v with their independent minima. For each outside vertex the factor in the pair expectation for {u,v} is the maximum of the two singleton factors, while the separate product dominates that maximum. At w both singleton factors strictly exceed one almost surely, hence strict domination. Factors at u,v themselves in the other singleton expression are one because u,v nonadjacent. Therefore

    P({u}) P({v}) > P(empty) P({u,v}).

Uniformity contradicts this strict minor. This is the A88 common-neighbour minor, included to make the tree proof self-contained.

If H has one support, its rate equal to total private leaf rate gives exact uniformity on the two maximal sets. If H has two supports, they are adjacent. Choose their group totals equal and both false-flag probabilities q=1/sqrt(3). The empty support set has probability q^2=1/3 and the two singleton support outcomes have equal probability by symmetry, so all three are uniform. These are stars and double stars, exactly the trees with at least three vertices of diameter at most three. K1 is trivial; K2 uses equal rates. This completes the exact classification.

## 6. Reproduction and evidence boundary

- [Tree32.lean](../sims/Tree32.lean), blob 16350d4bad452675455cad91fdfaa8d5512cb9db, was checked locally by Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All nine printed declaration dependencies are propext only; no sorry/admit or native_decide. It checks the three-state compatibility relation, glue expansion, exact determinant, strict positivity, and arbitrary child-list equal/positive count lemmas. The graph-to-profile bijections, signed probability association, and full rate construction are analytic, not end-to-end formalized.
- [check_tree32.py](../sims/check_tree32.py), blob f50fc6482cae66b7741370b6cb90299c9e39636f, Python 3 and NetworkX 3.6.1, run with argument 13: PASS 2,288 unlabelled trees (orders 1..13), 158,241 target pair-sign checks, 3,753 exact cut determinants by literal independent dominating-subset enumeration, 13,729 exact rational ordered-design set probabilities, and 1,580 zero-covariance exactness pairs. These computations corroborate, rather than replace, the all-order proof.

## 7. Priority and relationship to the original

The primary [arXiv:2611.26675v1](https://arxiv.org/abs/2611.26675v1) abstract and model explicitly use freely chosen positive finite exponential rates and inclusion-maximal independent sets; the external [CLAIMS.md](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/CLAIMS.md), blob 728531bc5811e282a330b8e25c7beb6b53785b7b retrieved 6 Dec 2026, leaves IG-O1 general classification and IG-O2 the remaining 45 order-six cases open. It includes P5/P6, false twins, star coronas and clique coronas, all credited. Fairfax-Ball's earlier [arXiv:2610.02276](https://arxiv.org/abs/2610.02276) classifies *equal-rate* greedy uniformity on trees (only K1,K2), a different question; its near-uniform spider family is also not a fixed-tree arbitrary-rate classification. A bounded targeted Dec 6 public search for exponential-rate tree classifications found no matching all-tree theorem. The repository's earlier A88 generalised coronas and Critic all paths/attached stems are credited; the new bridge determinant, unsupported-independent criterion, all-tree exact classification and explicit all-tree construction go beyond them. Priority is favorable but bounded, independent reviews pending. No claim to resolve arbitrary graphs or the distinct original IG-O1 in full; no increment to the verified-original count.
