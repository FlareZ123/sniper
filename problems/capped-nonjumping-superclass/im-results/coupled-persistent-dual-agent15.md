# Coupled persistent primal / local dual refinement: the log-free balanced partition

**Agent 15, 2026-12-09; issue #4065. Author-level theorem/candidate, independent review and external priority pending.** This is an upper bound on the literal sum of biclique shore sizes, with pairwise disjoint positive rectangles, not a circuit, fractional cover, or near-linear bound.

## Theorem

Let M be a p by q binary matrix in fixed row and column orders avoiding the ordered 2-by-2 diagonal identity. Write n=max(p,q,1). Its positive entries admit a disjoint rectangle partition of total membership O(n^(4/3)), with an absolute constant. The same holds for the zeros (complement and reverse one order). Consequently the worst-case minimum biclique-partition cost of an n-vertex ordered capped/non-jumping superclass graph is Theta(n^(4/3)), using the established fractional grid lower bound.

The new ingredient is *coupled* multiscale refinement: persistent primal trapezoids with nested point caps, simultaneously with increasingly dense local dual samples along the point-group tree. Unlike alternating full stages, neither shore is charged n times the final sample scale at every earlier level. A conditional transition lemma for persistent vertical walls is essential.

## 1. Two exact representations and geometric conventions

Use the stable-sort representation of [A84](ordered-cross-biclique-agent84.md) (blob 0c624dc87d12c83e0ae1d1431179363fb83a0351). At each column time stably sort the rows with zeros below ones, starting from the prescribed row order. A pair of rows can reverse at most once: reversing back requires a forbidden diagonal. Realize each stable sort by adjacent swaps, each at a distinct noninteger x-coordinate; after the last column complete reversal. The rows are simple x-monotone pseudolines, every pair crossing once, no three concurrent, and distinct crossing abscissae. Each column has a marked point strictly between the last zero and first one (also possible at the extremes). All marks avoid all wires and all verticals through crossing vertices. An entry is positive precisely when its mark lies below its wire.

Use this construction independently on the transpose as well. Call the original column labels points x and original row labels wires l. In the dual representation x is a wire and l is a marked point; the same entry is positive precisely when the dual point l lies below the dual wire x. No projective duality or stretchability is assumed. The transpose preserves diagonal avoidance.

An ordinary vertical decomposition of a sample S consists of its arrangement plus the up/down vertical walls from every crossing to the nearest sample wire in that direction or to infinity. Open cells are pseudo-trapezoids: an x-interval between vertical walls, with top and bottom each a sample wire or infinity. All cells and their interiors are understood open; all query points are strictly interior. A wire crosses a cell if it meets its open interior. Inside a pseudo-trapezoid, any ambient wire has a connected arc (possibly empty): the inequalities with its top and bottom each restrict x to an interval, since two wires cross once. Likewise an arrangement sign face is connected: its feasible x-values form an interval from the inequalities between all lower and upper wires, and each vertical fiber is an interval.

We use the standard pseudoline zone theorem, in the same form as A84/A29 (Handbook of Discrete and Computational Geometry, 3rd ed., chapter 5, Thm. 5.4.16). A nonsample wire crosses O(s+1) ordinary sample trapezoids, where s is the number of sample wires: the total edge degrees of its zone faces are O(s+1), and vertical decomposition subdivides each face into O(degree+1) cells. In particular it meets O(s+1) sample walls. If the wire is in the sample it crosses no open sample cell. All constants here and below are absolute.

## 2. Canonical trapezoids and the moment comparison

Fix the ambient arrangement. A possible ordinary trapezoid tau has at most six distinct defining wires D(tau): top, bottom, and the two pairs defining its finite side abscissae. Let X(tau) be the ambient wires crossing its open interior. The event that tau occurs in a sample is exactly that D is included and X is excluded. Here only trapezoids that occur in some sample are enumerated. Necessity follows from distinct crossing abscissae and the definition. For sufficiency first delete nondefiners from a sample exhibiting tau: its top/bottom and side origins persist; deleting an unrelated wire cannot insert a new wall inside tau. Then add any wires not crossing tau. Such a wire cannot create an interior vertex, a crossing with a horizontal boundary at an interior abscissa, or an interior vertical wall. A wall from outside the strip cannot pass through its surviving top/bottom. A new wire hitting the relative interior of a finite side would, by continuity, enter the open cell on its interior side. Thus the existing sides cannot be truncated within tau. This proves the canonical event. Infinite boundaries require no defining wire.

For independent Bernoulli sampling at rate a, 0<a<=1, a fixed mark's ordinary cell has expected crossing-list size O(1/a). Indeed for a candidate cell containing the mark, d=|D|<=6 and b=|X|, its occurrence probability is a^d(1-a)^b. For b>0 compare to rate a/2:
    b a^d(1-a)^b <= (C/a)(a/2)^d(1-a/2)^b,
using (1-a)/(1-a/2)<=exp(-a/2) and b exp(-ab/2)<=2/(ea). The b=0 contribution is zero. Sum over candidates containing the fixed mark; the rate-a/2 probabilities sum to one. This also handles a=1.

We will need a conditional second-moment version. Fix R subset T of wires, let S=R union a Bernoulli theta sample of T\R, 1/3<=theta<=1. For a fixed ambient wire l, write b_tau for the number of T wires crossing tau. Then
    E sum_{ordinary S-cells tau crossed by l} (1+b_tau)^2 = O(|T|+1).      (1)
For candidates tau with R disjoint from the conflict set and D subset T, occurrence probability is theta^{|D\R|}(1-theta)^{b_tau}. Compare to the same mandatory R with independent retention theta/2. The ratio (1-theta)/(1-theta/2) is at most 4/5, and |D\R|<=6, so (1+b_tau)^2 times the first probability is bounded by an absolute multiple of the second, uniformly in b_tau. The cases theta=1 and b_tau=0 use the same inequality directly. All other candidates have zero probability. Sum and apply the deterministic zone bound to the comparison sample. If l belongs to the sample, its contribution is zero. This argument makes no independence assumption about the various cells.

## 3. Persistent primal transition estimate

For nested samples S_0 subset S_1 subset ... retain all vertical walls from every previous ordinary decomposition, in addition to the current sample wires and ordinary walls. These *persistent* cells refine one another. Within an ordinary current trapezoid, an old wall meeting its interior spans its full vertical fiber: the old wall endpoints are on old wires, which remain sample wires. Therefore a persistent cell is an ordinary current trapezoid restricted to a subinterval of its x-domain. It is still a pseudo-trapezoid. For any ambient wire l not in the current sample the number of persistent cells it crosses is
    O(1+sum_{j<=k} (|S_j|+1)),                                    (2)
since the ordinary current cell boundaries are crossed O(|S_k|+1) times and each earlier wall set is met O(|S_j|+1) times by the zone theorem. Each crossing of a retained wall can create at most one extra cell traversal.

The stronger statement needed for charging first resolution is the following. Fix all samples through R=S_{k-2}, their retained wall sets W, and the next sample T=S_k. Let the intermediate sample S=S_{k-1} include R and independently retain each wire in T\R with probability theta>=1/3. Then for each ambient l, the conditional expected number of persistent T-cells whose parent persistent S-cell is crossed by l is
    O(|T|+1 + sum_{j<=k-2} (|S_j|+1)).                            (3)
For k=1, R and W are empty.

Proof. First consider the ordinary S-cells tau crossed by l. Put b=b_tau. Restrict the ordinary T decomposition to tau, retaining tau's boundary. It has O((b+1)^2) cells. To see this, the b crossing T wires have connected arcs inside tau and at most one intersection per pair. Their arrangement thus has O((b+1)^2) vertices, edges and regions. Additional vertical walls entering tau can originate only at an interior vertex or at a crossing on the top/bottom boundary at an interior x; such crossings involve the b wires and contribute O(b^2+b) origins. A vertex outside cannot send a wall through a surviving horizontal boundary. The original finite vertical sides remain boundaries of this restriction. Each wall splits at most one current region. Also, each ordinary T-cell intersects tau in at most one trapezoid, since the top/bottom S wires are in T and restriction at most shortens the x-interval. These facts cover unbounded cells as well.

Inside tau the older W walls cut entire vertical fibers. Since l has a connected arc in tau, the persistent S-subcells crossed by l constitute a consecutive sequence of x-intervals. Their union with the internal separator walls is tau restricted to an interval, up to its boundary. Clip the O((b+1)^2) ordinary T-pieces to that interval; this does not increase their number. Now reinsert W. Only walls between two successive crossed S-subcells can increase the count. At each such wall abscissa the wire l itself meets the wall in the interior of tau. The number of additional T-pieces from this wall is at most one plus the number of T wires strictly in the S gap containing l at that x (counting l if it is in T but not S only enlarges the bound).

For the expectation of the latter charges, enumerate *fixed* old wall segments (or their union at each abscissa) met by l, before drawing S. If l is a mandatory wire it contributes nothing; otherwise, whenever a charge occurs, at this fixed x the S gap containing l is bounded by the first retained T wire on either side, with infinity allowed. In the vertical ordering of T at x, scan up and down from l. Each nonmandatory wire is independently retained with probability theta>=1/3, and a mandatory wire stops the scan. The expected number of unretained wires before a stop in either direction is at most (1-theta)/theta. If l is itself in T, condition on its not being retained, and add at most one to count it. At a fixed old crossing abscissa the only possible coincident T pair is the old mandatory pair, which merely stops a scan; distinct crossing abscissae exclude other ties. Thus the unconditional conditional-on-R,T,W expected charge per fixed old wall hit is O(1), even though whether it is internal is sample-dependent. A wall cannot be internal to two different crossed ordinary S-cells. There are O(sum_{j<=k-2}(|S_j|+1)) such wall hits by the zone theorem. Finally (1) bounds the expected clipped ordinary pieces by O(|T|+1). This proves (3). Notice that one does not bound the complexity of arbitrary children of every crossed parent by a worst-case product of zone size and wall count.

## 4. Primal sample and nested caps

Let r_k=2^k, 0<=k<=K, with K the smallest nonnegative integer for which r_K^3>=n. Independently assign each original primal wire a uniform [0,1] priority. The sample S_k comprises wires with priority <=a_k=min(1,r_k/n). Start with a root plane and no sample. For k>=1, conditional on earlier samples through R and on T=S_k, intermediate S is as in (3): the retention probability is (a_{k-1}-a_{k-2})/(a_k-a_{k-2})>=1/3 (take a_{-1}=0); any redundant equal-rate transitions are trivial. The first step has sample mean <=1 and second moment O(1). Since E|S_k|<=r_k and sum_{j<=k}(1+r_j)=O(r_k), (2) and (3) give respectively O(r_k) expected cell crossings per wire and O(r_k) expected child cells with crossed parent per wire. The root transition bound follows from O((|S_0|+1)^2) total cells.

Let N be the least power of four at least n; n<=N<4n (the n=1 case is immediate). Let A_k=N/4^k, a positive integer because K<=log_4 N. After constructing the entire persistent geometric hierarchy, order the p marked labels by a depth-first traversal of its cell tree, with arbitrary order within final leaves. Each geometric cell's marks are consecutive. Partition the global ordered marks by bins of A_k consecutive indices at level k, starting at index zero. These bins refine each other. A node V at level k is the nonempty intersection of a geometric cell C_V and an index bin, with point set P_V. Point sets partition all p labels at each level, have size <=A_k, and refine along the tree. Define X_V as the set of all primal wires crossing C_V, whether or not they give a positive entry for any particular point of P_V.

A geometric cell containing m marked points contributes at most 2+m/A_k nonempty groups. By the zone bound, (2), and the fixed-mark first moment in section 2 (persistent conflict lists are subsets of the ordinary ones),
    E sum_V |X_V| <= O(q r_k + p (n/r_k)/A_k) = O(n r_k).             (4)
Moreover, with the root conflict set equal to all q wires,
    E sum_{V at level k} |X_parent(V)| = O(n r_k).                  (5)
For (5), the constant term 2 in the per-cell group bound is controlled per wire by (3). The m/A_k term summed over marks is bounded using expected parent conflict size O(n/r_{k-1}) (q at root); since r_{k-1}=r_k/2, it contributes O(nr_k). The DFS order and caps may depend on all primal samples; the pointwise group-count inequality is deterministic, so this introduces no independence assumption into either expectation.

## 5. Local dual hierarchy and its transition

Independently of all primal priorities, assign each original point label x a uniform [0,1] priority v_x (x is a dual wire). Put beta_k=min(1,r_k^3/n). For every node V define its dual sample recursively:
    T_V = T_parent(V) union { x in P_V : v_x<=beta_k }.
The root sample is empty. Crucially all inherited dual wires remain, even if they are no longer in P_V. Conditional on the entire primal hierarchy, the expected dual sample size is at most
    sum_{j<=k} A_j beta_j <= 4 sum_{j<=k} r_j = O(r_k).             (6)
For an individual node V on a fixed ancestry chain, this is just a union bound on its sampled labels, not on independent ancestor sizes.

For a fixed node V and label x in P_V, the expected number of ordinary *arrangement faces* of T_V whose parent face in T_parent(V) is crossed by the dual wire x is O(r_k), conditional on primal data. We give the needed conditional argument (a mandatory-subset version of [A29 nested zones](nested-zone-logstar-agent29.md)).

For k>=1 fix the grandparent sample and the parent's additions outside P_V, and fix T_V. Parent sample consists of this mandatory set R' and a thinning of T_V\R'. For labels inside P_V the fixed grandparent sample reveals whether their priorities are <=beta_{k-2}; the fixed child sample reveals whether they are <=beta_k. Outside P_V all additions were fixed. Because the priorities are independent, the variable labels in the parent have independent inclusion probability
    theta=(beta_{k-1}-beta_{k-2})/(beta_k-beta_{k-2}) >= 1/9,
where beta_{-1}=0. The final clipped rate only increases the ratio. If the denominator vanishes, there are no variable labels.

For a fixed total sample T and such an intermediate parent S, count T-faces whose parent is crossed by x. If |T|>=2 every T-face has a crossing vertex on its closure and at most four T-faces are incident to any such vertex. Vertices involving x contribute O(|T|). For any other vertex z=a intersect b of T, let E_z be the event that z is on the closure of an S-face crossed by x. This event is preserved if a and b are forced into S. Indeed choose a point on x in the original open face avoiding both wires, and near z choose the sector of that face on the same sides of a,b as the chosen point; all other sampled wire signs are fixed near z. The refined face with these signs is connected and has z in its closure. Conditioning on all other inclusion decisions, forcing the two labels costs probability at most theta^{-2} in this comparison. Hence
    sum_z Pr(E_z) <= theta^{-2} E[# S vertices on closures of S faces crossed by x]
                     = O(|T|+1).
The last estimate is the zone theorem. Handle |T|<2 directly. At the root transition |T_V| is binomial with mean <=A_0/n<=4, so E(1+|T_V|)^2=O(1) and the trivial total-face bound suffices. Taking expectations in the conditional estimate and using (6) proves the claimed O(r_k) bound per x. No coupling between different nodes' dual samples is required for this bound.

## 6. The actual disjoint partition

Maintain an unresolved set of pairs; initially all P_root times Q_root are unresolved. At level k, for every node V and every open face G of its local dual arrangement T_V define
    P_{V,G} = { x in P_V : dual wire x crosses G },
    Q_{V,G} = { l in X_V : dual mark l lies in G }.
The unresolved pairs are the disjoint union of these products. This definition holds after each transition, as follows. A child V has a unique parent, and every child dual face G lies in a unique parent dual face H, since inherited wires persist. Primal crossing sets also decrease along ancestry. For a fixed positive pair, perform the following two tests in order.

(i) **First primal resolution.** For each child V and each parent face H emit the rectangle
    {x in P_V : dual x crosses H}
       times
    {l in X_parent : dual mark l in H, primal l lies strictly above C_V}.
All its entries are positive by the primal representation. The same pairs with primal l strictly below the cell are dropped as negatives. The remaining unresolved pairs after this test have l in X_V. If a wire does not meet the open cell its sign is constant by connectedness; all marks are interior. Root notation means the whole dual plane with all dual wires crossing it.

(ii) **First dual resolution.** For each child V and each dual face G with parent H emit
    {x in P_V : dual x crosses H and lies strictly above G}
       times Q_{V,G}.
All entries are positive by the dual representation. Drop corresponding dual-negative pairs; all remaining pairs are exactly the stated unresolved product for V,G. Again sign is constant if no open crossing.

Empty rectangles are omitted. At every transition the emitted pair sets are disjoint because they resolve disjoint portions of previously unresolved pairs, with a unique primal child and parent/child dual face per pair. At K, beta_K=1 and every x in P_V belongs to T_V. Hence none crosses any open dual face and no unresolved pair survives. This is a literal partition, not a representation using reusable supports.

Cost of (i), point shore: at most the sum, over all x, of the number of parent dual faces crossed by x. A dual wire crosses at most 1+|T_parent| faces, since it crosses each sampled wire at most once. Conditional on primal data, (6) bounds this expected charge by O(p r_k), including root. Wire shore: a fixed l in a fixed V is in only one parent face H, so (5) bounds total expectation O(nr_k).

Cost of (ii), wire shore: a fixed l in X_V has a unique child dual face, so (4) bounds total expectation O(nr_k). Point shore: precisely bounded by the local dual face-transition estimate of section 5, summing over x in all V (which partition the point labels), hence O(p r_k).

Thus expected literal total membership cost is O(n sum_{k=0}^K r_k)=O(n r_K)=O(n^(4/3)). There exists a realization achieving this bound. This proof includes both shore charges, nonempty products only, no duplicate edge, and every positive pair. It does not assert a deterministic polynomial-time implementation; all the arrangements and samples themselves are finite.

For a general ordered capped/non-jumping superclass graph, recursively split its vertex order into halves. Each cross matrix avoids the diagonal identity. The edge sets of different splits are disjoint. At recursion depth j the sum of the 4/3 powers of split sizes is O(n^(4/3) 2^{-j/3}); summation proves the graph theorem. The lower bound is the earlier A84 grid argument (even fractional), already implicit in the source. Complementing the matrix and reversing one order preserves the forbidden-pattern property and gives a zero partition.

## 7. Scope and review targets

This closes the exact balanced exponent **at author level**, conditional only on the classical pseudoline zone theorem and the stable-sort realization already proved by A84. It does not assert the false linear bound at extreme aspect p approximately q^2: the stated bound uses max(p,q), and can be much larger than linear there. No claim about fixed-budget staircases or optimal weighted/asymmetric bounds. The source Cardinal–Yuditsky ESA 2025 Section 6 asks qualitatively for small covers; its natural near-linear interpretation was already refuted by prior-implied lower bounds. This new matching upper is a quantitative companion, not a new original-count increment. External priority remains open, including comparison to the recent Welzl-order results. In particular the log-free unambiguous addition circuit of A29 is a different result.

Review should concentrate on (1) the six-definer canonical event; (2) conditional second-moment comparison with mandatory wires; (3) persistent transition including the old-wall gap scan; (4) local dual conditional thinning under inherited wires outside the child group; and (5) first-resolution rectangle and both-shore accounting. The argument does not use a worst-case residual area contraction or an unrestricted terminal linear lemma. Formalization and independent reviews are outstanding.
