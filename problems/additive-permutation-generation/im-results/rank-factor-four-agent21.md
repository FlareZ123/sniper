# Rank-discounted literal exchanges: the factor-four repair obstruction

Agent 21, 2026-12-13, Director #4100. **Author-level conditional theorem, not an endpoint equivalent or an additional original solution.** This strengthens the strict-factor-three result for bounded product weights to every fixed factor strictly below four. The entropy/count input is explicitly pinned; the new linear algebra, compression, local-block classification, and counting argument are proved below.

## 1. Statement and input

Let n=2r+1 and let the three parts be copies of the integer interval [-r,r]. A literal edge is a triple summing to zero. Let weights have bounded positive product form

    lambda(x,y,z) = n^(-1) g_1(x)g_2(y)g_3(z),

with all factors in [c,C] for fixed 0<c<C. The finite entropy optimizer is of this type. For a matching J, write m(J)=n-|J| and w(J)=product of its edge weights. For M>=0 and z>=0 use the probability law proportional to w(J) z^m(J) on m(J)<=M (0^0=1).

Assume the near-square-root counting input from [A73, fractional reset, Section 10, equation (15)](fractional-reset-count-agent73.md), exact blob fd9b772a895cf0b6c5666c08e432fc615ccb8298: if F deletes s<=c_0 n vertices per part with combined label sum zero, and Z(F) counts perfect matchings of the remainder,

    log Z(F) <= (n-s)log n - 2(n-s) - n E_0 + O(s+sqrt(n)),
    log Z(empty) >= n log n -(2+E_0)n - O(sqrt(n)(log n)^(5/2)).

All constants are uniform. This input remains author-level to the extent its quantitative strengthening is not independently reviewed.

**Theorem.** For each fixed L>0 and 0<lambda<4 there exists beta>0 such that, uniformly for M<=n^beta and 0<=z<=L(log n)^3/n^3,

    Pr(0<m(J)<=M and h(J)<=lambda m(J)) = o(1),             (T)

where h(J)=min_H |J minus H| over literal perfect matchings H. More strongly the probability that J admits any connected Hall-surplus-two augmentation of gain a>=1, replacing h<=lambda a existing edges, is o(1). The isolated single-edge augmentation is included.

In the boundary window z=(u/n)^3/(1-u/n), u=(log n+1.5 log log n+x)/3, this gives a necessary conditional endpoint-continuity consequence: conditional on positive deficit, h(J)/m(J)>=4-epsilon with probability tending to one for every fixed epsilon>0. This latter conditional statement uses the boundary-law/truncation implications in [A73 endpoint boundary](endpoint-boundary-agent73.md) and [strict factor three](strict-factor-three-agent73.md), blob 882e7b1e3501936d8d7261c51dbe5664b8bf7c26. The theorem itself does not assume endpoint continuity. It estimates relative Gibbs mass, not absolute normalization by perfect weight.

## 2. Uniform rank-saturated small systems in a typical matching

Fix any 0<delta<1/4 and any fixed integer Q. The following typicality statement is uniform over bounded truncated deficits M<=n^beta with beta<1/2, and the above z.

For any prescribed disjoint literal edge set D of size s<=c_0 n/2, the Gibbs probability that a matching H contains D satisfies

    Pr(D subset H) <= n^(-s) exp[O(s + sqrt(n)(log n)^(5/2)
                                      + M log(log n+2)+log(M+1))].     (1)

Indeed all full matchings have the same weight W=n^(-n) product of vertex factors, and a matching of deficit m has weight at most W(Kn)^m for a constant K. Enumerate its holes in at most n^(3m) ways. If D can occur, holes and D together form a balanced zero-combined-sum deletion of s+m vertices per part. Divide its count upper bound by the full count lower bound and use the partition lower bound W Z(empty). This gives n^(-s) exp[O(s+sqrt(n)(log n)^(5/2))] times the sum over m<=M of (K' n^3 z)^m, proving (1).

A colored system has q unknown literal edges as variables, each with two independent integer coordinates (the third is minus their sum). Each equation selects at most one coordinate from each of three distinct variables in distinct part colors, with remaining coordinates specified by pins; each (variable,color) slot is used at most once in the entire system. Empty rows may be omitted. Suppose q<=Q and the real rank on the 2q independent coordinates is >=q. The number of ordered candidate q-tuples of integer triples is at most n^q: select independent pivot columns, assign the remaining at most q coordinates in [-r,r], and solve the pivot coordinates uniquely. Distinct-edge and disjointness constraints can only decrease this number.

Put k=ceil(n^(1/2+delta/2)). If H contains k candidate tuples that are pairwise disjoint as sets of edges, there are at most n^(qk)/k! possible unordered collections. Their union, when feasible, is a disjoint literal matching of qk edges. Apply (1). The probability for one system is at most

    exp[-log(k!) + O_Q(k+sqrt(n)(log n)^(5/2)
                                + M log(log n+2)+log(M+1))].

The logarithm is -Omega(k log n). The number of systems with q<=Q is polynomial in n: at most 3q rows touching unknowns, a bounded number of colored incidence patterns, and integer pin sums of size O(n). Union over them. Thus except for an event of probability exp(-Omega(k log n)), simultaneously every such system has a hitting set of <=q(k-1) edges of H meeting every feasible candidate tuple in H. Take the union of a maximal disjoint family. Every tuple then contains one of these edges in one of q variable positions. Branching on a hit has at most q^2 k <= n^(1/2+delta) choices for all sufficiently large n.

Call H good if this holds for every system with q<=Q. The good property does not require independence of individual H edges, random pin choices, or pointwise uniform marginals.

## 3. Exact rank and the Hall complement

A colored exchange pattern has l=a+h old-edge variables and h check rows, each row containing three distinct variables with one occurrence in each coordinate color. Each variable uses each color at most once. This is the incidence pattern from replacing h disjoint edges by l disjoint literal edges that cover the removed vertices. For a subset U of unknown variables, keep all rows touching U, with other coordinates pinned. In the bipartite graph on U and the touching rows, let c_full(U) be the number of row-containing connected components in which every unknown variable has degree three. Then the rank is exactly

    R(U) = |N(U)| - c_full(U).                               (2)

To see this, a dependence among rows assigns a coefficient to every touching row. For each unknown variable, the three coefficients on its x,y,z coordinates (missing colors have coefficient zero) must be equal, since z=-x-y. Therefore row coefficients are constant on each bipartite component, and zero when some variable has degree less than three. Conversely every component in which all variables have degree three gives one independent dependence. This proves (2), even with repeated uncolored triples in distinct colors.

Hall surplus two means that for every nonempty set B of checks, its variable neighborhood has size >=|B|+2. There is a matching of checks to distinct variables. Let A be the complement of the matched variables, so |A|=a. For every U subset of V minus A, the rank R(U)>=|U|. Indeed in each component the matched-row assignment injects its unknowns into its rows. If a full-degree component had equally many rows and unknowns, all its rows would have all three neighbors among those unknowns, since all 3|U_component| incidences are used. This violates Hall surplus two. Hence each full component has at least one surplus row, proving the rank inequality by (2).

## 4. Twin compression

If two variables u,v share the same three checks, their degree is three and they occur nowhere else. Hall surplus two on those three checks implies that the three third variables are distinct. Their three used colors are also distinct: u and v each use all three colors once, while each check uses each color once. Summing the three check equations and the identities u_x+u_y+u_z=v_x+v_y+v_z=0 yields the single literal equation on the three outsider coordinates, one of each color.

Delete u,v and their three checks and replace them by that outsider check. The new pattern is properly colored, since the outsider slots are reused and no others. It remains Hall-surplus-two: expand any reduced set of checks containing the new row into the three old rows, adding exactly two variables and two checks. Sets omitting the new row are unchanged. Connectedness is preserved for connected nontrivial patterns. The gain a=l-h is unchanged.

Repeat until no such twin remains. After t compressions, l'=a+h', h'=h-2t. Each reduced assignment is lifted in reverse order. For each deleted pair, with the three outsider coordinates fixed, its two-variable system has rank 3-1=2 by (2). In a good H, a hitting edge in one of the two positions determines the other edge uniquely using any one of the equations, because a matching contains at most one edge with any specified coordinate in a specified part. Thus each reversed compression has at most n^alpha lifts, alpha=1/2+delta. This is an upper bound; not every reduced assignment need lift.

## 5. Connected forcing blocks and local discounts

In the twin-free core, traverse from one seed variable. After each seed, exhaust all equations with exactly one unknown variable, assigning that variable from the uniquely required coordinate in H. Reject impossible assignments. At a state with assigned and unassigned variables in a connected pattern, some check meets both. Since no singleton remains, it contains exactly two unknowns. Choose one as the next seed, then the other is forced. Consequently there is one first block with no forced variables, and every later seed block contains f>=1 forced variables. The block consists of its seed plus all variables forced before the next seed. A check completed in this block (last variable assigned) has at least two variables in the block: otherwise it was a singleton before the seed, contradicting exhaustive closure. Each variable occurs in at most three checks. If h_b checks are completed,

    2 h_b <= 3(f+1),     h_b>=f.

The lower bound holds because every forced variable has a distinct witnessing check, which completes when it is assigned. For f=0, h_b=0. For f=1, h_b<=2 since h_b=3 would give a twin pair. For f>=2 the incidence bound implies h_b<=2f. In particular across any sequence of one-seed/exhaustive-closure blocks (not only the connected traversal), h'<=2F, where F is total forced variables.

Write d_b=h_b-f. A seed is discounted if its choices in good H, given all preceding values, are <=n^alpha. We prove that the following blocks admit a discount:

    f=1 and d_b>=1;
    f=2 and d_b>=1;
    f=3 and d_b>=2.

Let B be the f+1 block variables. Form a multigraph P on B using the completed checks that contain exactly two block variables (pair checks); other completed checks contain three. A pair check determines either endpoint from the other using its already pinned third coordinate. Thus all edges in a connected pair component are recoverable from any one of its variables. The component containing the seed has at least two variables when f>0: the first force after a seed necessarily uses a pair check.

There are two sufficient discount criteria. If P is connected on B, the system of all h_b completed checks on B has rank >=|B| whenever h_b>=|B|. By (2) it can lose at most one rank; at equality h_b=|B| it has a pair check, so total incidence is strictly less than 3|B| and cannot lose rank. The small-system hitting property on B gives <=n^alpha possibilities, since a hit determines all B along P. Alternatively, if the seed's pair component has at least as many pair checks as vertices, use just those pair checks. Their rank is at least the number of vertices: the only loss in (2) would be if every vertex had degree three, in which case e=3v/2 and e-1>=v for v>=2. A hit determines the seed, hence its entire closure. Both criteria use systems on <=4 variables.

For f=1, h_b>=2, the pair graph is connected. For f=2, h_b>=3, a disconnected P has a root component of size two and an isolated third variable. If there are two or more pair checks, the root component has a cycle (parallel edges count). Otherwise there is one pair check and at least two triple checks, both necessarily containing the root pair; the pair is a twin, forbidden.

For f=3, h_b>=5, let p and j count pair and triple checks. The incidence inequality 2p+3j<=12 gives j<=2 and p>=3. If P is disconnected and the root component has size three, all >=3 pairs belong to it, giving a cycle. If it has size two and at least two pair checks, again a cycle. The remaining case has just one root-pair check and two other vertices; at most two pair checks can be on those vertices (three would give a twin). Therefore p=3, j=2, and every block variable has degree three in completed checks. The two root variables each occur in both triple checks as well as their pair check, a forbidden twin. This exhausts the cases.

For f>=4, d_b<=floor((f+3)/2)<=f-1, without a discount. For the undiscounted small blocks the same inequality holds; for discounted small blocks d_b<=f. Therefore for every noninitial block,

    d_b <= f-1 + indicator(discount).                        (3)

Let S count all seed blocks, F=l'-S, X=F-(S-1)=l'-2S+1>=0, and D count discounted blocks. Then sum d_b=h'-F=S-a and (3) gives

    D >= S-a-X = 3S-a-l'-1.

The root choices contribute at most n^S n^(-(1-alpha)D). With alpha<=2/3 the exponent is at most S-D/3 <=(a+l'+1)/3. Adding t reversed twin costs yields the key uniform embedding bound on good H:

    E_pattern(H) <= n^((2a+h+1)/3).                          (4)

The isolated variable pattern has h=0,a=1 and the same bound. Crucially, (4) uses only small (<=4-variable) rank-saturated systems, regardless of l. No enumeration or rank test of a growing full pattern is needed.

## 6. Bounded gains: remove the additive constant

For any fixed cutoff a_0, restrict to a<=a_0 and h<=lambda a. Choose Q at least the maximum l (and at least four), so the small-system good property also applies to an entire unknown set of the compressed core. Pin the Hall complement A from Section 3, sequentially exhausting singleton closures after each pin (skip a pin if already forced). The number p of ordinary seeds is at most a. After all A are assigned, any residual U has rank >=|U|, so branch by a hitting edge and its variable position, then exhaust singleton closures. Let s count discounted seeds. Since the pattern has no twins, the block argument gives h'<=2F for total forced variables F, even when some blocks have no forced variables. Thus

    p+alpha s <= (1-alpha)p + alpha(a+h'/2) <= a+alpha h'/2.

This bounds the number of leaves even if p,s depend on the assignment: at each node use the stated branching bound; the product of branching bounds along every root-to-leaf path is bounded by the displayed exponent. Equivalently, choose a child uniformly at every node and sum its leaf probabilities. Reverse t compressions to obtain

    E_pattern(H) <= n^(a+alpha h/2).                         (5)

Choose alpha=1/2+delta<min(2/3,2/lambda). For a sufficiently large fixed a_0, (4) gives exponent <=(2-gamma)a for all a>a_0 and h<=lambda a, because (2a+h+1)/3<=2a-(4-lambda)a/6 when a>=2/(4-lambda). Equation (5) gives the same conclusion for bounded a, with gamma>0 chosen as the minimum of the two gaps. Hence on good H, every connected Hall-surplus-two colored pattern in the range has at most n^((2-gamma)a) embeddings, with gamma depending only on lambda. On bad H the trivial bound n^(a+h) suffices. For a<=n^beta, beta<1/2, its expectation contribution is negligible uniformly by the exponential bad-event estimate in Section 2.

## 7. Gibbs first moment and minimal switches

Fix a larger matching H. Label its l=a+h chosen old-edge variables and the h checks. The number of possible ordered colored patterns is at most (l!/a!)^3, since each color maps the h labeled checks injectively into the l variable positions. Every unordered augmentation has l! h! such labelings. Since an edge has weight in [c'/n,C'/n], changing from H to the smaller matching has Gibbs-weight ratio <=z^a n^a (c')^(-a)(C'/c')^h. Sum over larger H and divide by the truncated partition function, as in [A73 connected augmentation](connected-augmentation-agent73.md), exact blob c19b624008f89a9d5f135989669b939ba31e74af. The truncation is preserved because the larger matching has smaller deficit. By Sections 5-6 the expectation of the number of connected Hall-surplus-two augmentations of parameters a,h is bounded by

    z^a n^a (c')^(-a)(C'/c')^h
       * (l!)^2/((a!)^3 h!) * 2 n^((2-gamma)a).

For h<=lambda a<4a the factorial quotient is <=K^a a^(3a): use l!<=((1+lambda)a)^l, a!>=(a/e)^a, h!>=(h/e)^h and (a/h)^h<=exp(a/e) for h>0, treating h=0 directly. Therefore the expectation is at most

    [K' (log n)^3 a^3 n^(-gamma)]^a.

Choose beta<min(1/2,gamma/6), so the bracket tends uniformly to zero. Sum over 1<=a<=M and h<=lambda a; the O(a) values of h per a preserve the geometric o(1) bound. This proves the augmentation assertion.

For a matching J of positive deficit m, choose a perfect H maximizing |J intersect H|. The old variables are H minus J, and checks J minus H. Any nonempty set of checks has at least as many variable neighbors as checks, by disjointness and the three vertex slots per variable. If the surplus were zero, replace its old neighbors by these checks. If it were one, the uncovered labels (one in each part) have total sum zero, so add their literal triple. Either operation makes a perfect matching with strictly more overlap, contradiction. Thus Hall surplus two holds. Each connected nontrivial component has positive gain, and isolated variables have gain one, zero checks. The gains sum to m and replaced-edge counts sum to h(J). If h(J)<=lambda m then some component has h<=lambda a. Replacing that component's checks by its old edges is a cover-preserving augmentation of J. The augmentation assertion gives (T).

## 8. Checks, comparison, and remaining obligations

The exact rank regression and local-block census [rank_aware21.py](../sims/rank_aware21.py) use Python stdlib only: 2,576 exact rational rank comparisons, 4,456 Hall-complement subset checks, 2,272 arbitrary-order forcing checks, six compressions, and 90,594 exhaustively enumerated rooted local blocks on two through four variables (29,130 required discounts). The census confirms the structural cases; the proof above is analytic and does not rely on sampled rank patterns or the census. [RankSwitch21.lean](../sims/RankSwitch21.lean), Lean 4.36.0-rc2, passes nine named arithmetic/coordinate declarations with only standard axioms (propext, Quot.sound, Classical.choice). It does not formalize the entire linear-algebra, combinatorial or probabilistic proof.

Compared with A73 strict factor three, the new result uses the stronger near-square-root deletion count, product-gauge weights, exact real rank rather than only affine pairs, and connected local discounts. The deterministic bound (4) is conditional on the typical matching event; it is not a new unconditional bound for arbitrary degree-three hypergraphs. It strengthens the relative repair obstruction to every fixed factor below four. The actual deficit-m partition mass, the multiplicative constant, and endpoint continuity remain unresolved. No independent review or external priority determination yet; no verified-original count change.
