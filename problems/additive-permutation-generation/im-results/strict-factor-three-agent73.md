# A linear forcing gain and strict factor-three endpoint repair obstruction

Agent 73, 8 December 2026. Issue #4100, central multiplicative-asymptotic lane. New author-level combinatorial and conditional-probabilistic results, not a proof of Q1's multiplicative equivalent. The probabilistic strict-factor statement uses the quantitative count theorem of A47, explicitly pinned below; the deterministic forcing and large-component results do not.

## 1. Statements

A forcing set of a finite 3-uniform hypergraph is a set of variables from which all variables can be recovered by repeatedly assigning the unique unassigned variable of an edge with two assigned variables. Its size bounds the number of free choices in the literal exchange problem, since each specified coordinate identifies at most one edge of a matching.

**Theorem 1 (linear forcing gain).** Every connected nonempty simple 3-uniform hypergraph of maximum degree at most three, with v vertices, e edges, and D=2e-v>=0, has a forcing set of size

    S <= v/2 - D/10000 + 1/2.

No part coloring or Hall surplus assumption is required.

**Theorem 2 (large augmentations).** In the literal three-partite system on I={-r,...,r}, n=2r+1, an edge is (x,y,z) with x+y+z=0. Suppose c/n <= lambda_e <= C/n with fixed positive constants c,C. For a matching J let m=n-|J| and use Gibbs weights w(J) z^m, where w(J) is the product of its edge weights, z=(u/n)^3/(1-u/n), 0<=u<=L log n. The same statements hold under restriction to deficits at most M, with M arbitrary whenever the event is defined.

Put kappa=1/10000 and beta=kappa/12. Uniformly in the activity, the probability of admitting a connected simple cover-preserving augmentation with deficit gain a in [10000,n^beta] and h<= (3+2kappa)a replaced edges tends to zero. A cover-preserving augmentation replaces h edges of J by h+a edges of a larger matching, with every vertex of a removed edge covered by the new edges. Its exchange hypergraph has the inserted edges as variables and the removed edges as checks, and "connected simple" refers to this hypergraph.

**Theorem 3 (strict repair obstruction).** Additionally suppose lambda_(x,y,z)=n^(-1) A_x B_y C_z with all vertex factors uniformly bounded above and away from zero. Assume the quantitative count bounds (Q) below, supplied by [A47's central optimizer and LDP](central-optimizer-and-ldp-agent47.md), exact blob f189d2d616b5fcfbcb609b0c188a1160aab11943, Theorem 2. Let M<=n^beta. For the Gibbs law truncated to deficits m<=M,

    Pr( 0<m<=M and h(J) <= (3+kappa)m ) = o(1),

uniformly for 0<=u<=L log n, where h(J)=min_H |J minus H| over all perfect literal matchings H. In particular, under the endpoint-continuity hypothesis of [the exact boundary paper](endpoint-boundary-agent73.md), blob 51ef771890cca5d108d74678ee4b54f0e6f5ae0f, the critical positive-deficit law requires h(J)>(3.0001)m with probability tending to one. This improves the preceding logarithmic factor-three result for those weights; it neither proves continuity nor gives an unconditional absolute perfect-normalized weight bound.

The quantitative hypothesis used in Theorem 3 is precisely the following, with delta=1/100000 and fixed E0:

(Q) log Z_n >= n log n -(2+E0)n - O(n^(1-delta) log n);
    for any fixed epsilon>0, uniformly for balanced zero-sum prescribed deletions
    of t<=n^(1-epsilon) vertices from each part,
    log Z_(n,D) <= (n-t)log n -2(n-t)-n E0 + O(t+sqrt(n)).

The unweighted counts Z are literal perfect matchings on the full or remaining projections. If Z_(n,D)=0 the upper inequality is interpreted as automatic. The author-level status of the quantitative extension is inherited, not upgraded by this paper.

## 2. Proof of the forcing theorem

Write G=v/2-S, taking S to be the minimum forcing-set size. A constructive scheme can start from any assigned variable and traverse any connected remaining hypergraph. Each edge meeting the assigned set with one or two fresh variables costs respectively zero or one additional seeds, and forces one variable. Thus every such step has nonnegative gain (fresh vertices/2 minus seeds). Starting from a single seed gives G>=-1/2 without any density hypothesis.

A shortest cycle in the bipartite incidence graph has q>=2 checks and q cycle variables. Each check has one private third variable, outside the cycle. These q private variables are distinct: a chord contradicts shortestness, a repeated private vertex for q>=3 gives a shorter cycle (length at most q+2<2q), and for q=2 repetition would mean duplicate checks. The cycle block has 2q variables, solvable with q seeds: use two seeds on the first check, one on each of q-2 intermediate checks, then force the last private variable. Starting from any one given block variable instead requires at most q-1 additional seeds. For a given cycle vertex, start with the adjacent check; for a given private vertex, seed one cycle neighbor, force the other, and traverse the remaining cycle. For q=2 these claims follow directly from the common pair. So any connected component containing a cycle has nonnegative gain.

### 2.1 Leaf peeling and the degree-two forest

Repeatedly remove an edge having d in {1,2,3} vertices of degree one, deleting precisely those d vertices. No other vertex becomes isolated. Write D_i for the numbers of removals with d=i, and R=D_1-D_3. The residual core has v_c variables, e_c checks, b degree-three variables and v_c-b degree-two variables. Its number c_core of components obeys

    0 <= c_core <= 1+R,       2e_c-v_c=D-R.

Indeed d=1 can split a component into at most two, d=2 cannot split, and d=3 removes a component. In reverse peeling, seed d-1 of the removed variables and force the last. The gain per removal is (2-d)/2. Since each nonempty core component contains a cycle, G>=R/2.

Build a multigraph on the core checks by joining the two checks incident to each degree-two variable. Write c_2 for its component count. Contract its components; the b degree-three variables connect at most three such components each. Counting the edges and vertices of this contracted bipartite multigraph gives c_2<=2b+c_core. Equivalently, each degree-three variable can merge at most two components. Choose a spanning forest of the multigraph. Seed all variables except those degree-two variables corresponding to forest edges. Process leaf checks upwards in each tree: all variables of a nonroot check except its parent tree-edge variable are then assigned, so force that one. This forces at least e_c-c_2 core variables. Including peeling,

    G >= D/2 - 2b - 1 - R.

Taking twice the earlier bound G>=R/2 plus this bound and dividing by three yields

    G >= (D-4b-2)/6.                                      (1)

These arguments include the empty core.

### 2.2 Random check ordering

Choose independent uniform priorities for the core checks. When processing a check for the first time, assign every fresh variable, seeding all but one and forcing that one. A productive check has at least one fresh variable. Let B be the number of core checks sharing two variables with some other check.

For a check whose three variables have degrees d_i, put s_i=d_i-1 in {1,2}. If the sets of other incident checks of its variables are disjoint, conditional on priority t its probability of productivity is

    1 - product_i (1-(1-t)^s_i).

By AM-GM this is at least the mean of the three analogous homogeneous probabilities, which after integration are q_2=3/4 and q_3=19/35. For a check with intersecting sets, the loss from the disjoint probability is at most 1/8. Here are all degree patterns, giving disjoint probability and a lower bound with possible intersections:

    s_i       disjoint      lower
    111       3/4           2/3
    112       7/10          7/12
    122       19/30         7/12
    222       19/35         7/15

For completeness the intersection of all three sets is empty by simplicity. For 111 two distinct singleton sets suffice. For 112 either the singleton sets differ or their common singleton is disjoint from the size-two set. For 122 the singleton is disjoint from at least one size-two set. For 222 a disjoint pair gives 7/15; otherwise the three sets intersect pairwise in distinct elements and form a triangle of pairs, giving probability 1/2. These bounds follow by inclusion-exclusion: the probability that a check precedes all checks in a union of j other checks is 1/(j+1). The table is also exhaustively checked in strict_switch73.py.

Summing the homogeneous mean over checks gives expected forced count at least (v_c-b)/2 + (19/35)b - B/8. Since R>=-1, reversing the peel gives

    G >= -1/2 + 3b/70 - B/8.                              (2)

The existence of a check order achieving at least its expected forced count suffices; no randomness in the literal matching is used here.

### 2.3 Packing intersecting pairs

Use the original hypergraph, including peeled checks. Each check shares two variables with at most three other checks (each of its three vertices has at most two other incidences). Any variable belongs to the union of at most nine unordered overlapping pairs of checks. There are at least B/2 distinct overlapping pairs in the core. Their four-variable blocks can therefore be greedily packed with r>=B/66 disjoint blocks: each block intersects at most 32 other such pair blocks.

Call a packed block good if no external check contains exactly two of its vertices and one outside. For each of the other, bad blocks choose an external check of this kind and its outside vertex x. The extended five-vertex gadgets of bad blocks have a conflict graph with at most twice as many edges as vertices. Indeed each chosen x lies in at most one other original packed block, giving at most one directed conflict of this type per gadget. Equal chosen x's also generate at most one unordered conflict per gadget on average: an x is used by at most three distinct extension checks, and no extension check can use two vertices from each of two disjoint blocks. Thus a group of size j<=3 generates binomial(j,2)<=j conflicts. An independent set of at least one fifth of the bad blocks follows by the random-priority local-minima bound sum 1/(deg+1) and Cauchy-Schwarz.

Let t be the size of this independent set. Start by solving each extended gadget: seed the common pair of its two original checks, force their private vertices, then force x. Each contributes gain 1/2. Discard at most t good blocks containing any chosen x. Traverse the original connected hypergraph, immediately processing every remaining good block at its first contact. The contacting edge introduces at most one variable of an untouched good block, by its definition, and from that variable the other three are recoverable with one seed. This yields another gain 1/2 per processed good block, in addition to the nonnegative gain of the ordinary traversal step. If no extended gadget was chosen, start with one good block, at a loss of at most one such half-unit; if none exists use the elementary traversal. Disjointness guarantees no double counting of gains. Writing g0 and b0 for the original good and bad block counts, the number of half-unit gains is at least max(t,g0)-1>=r/6-1, since t>=b0/5. Consequently

    G >= B/792 - 1/2.                                   (3)

Combine (2) with 99 times (3), divide by 100, and obtain G>=-1/2+3b/7000. With g=2G, (1) gives 3g>=D-4b-2, and the new bound gives 3500g>=3b-3500. Thus 14009g>=3D-14006, implying g>=D/5000-1 for D>=0. This proves Theorem 1.

## 3. From forcing to a first-moment bound

Recall the exchange enumeration of [connected augmentation](connected-augmentation-agent73.md), exact blob c19b624008f89a9d5f135989669b939ba31e74af. Here is the full counting step. Fix a larger matching H. Label l=a+h old variables (its inserted edges) and h checks (the smaller matching's removed edges). A removed literal edge meets three distinct old variables: sharing two coordinates with a single old edge would make the literal triples equal, contrary to removal/insertion being disjoint. Each variable occurs at most once in each of the three coordinate colors. The number of ordered patterns is at most (l!/a!)^3, since each coordinate selects h distinct variables in order. A fixed pattern with a forcing scheme using S seeds has at most n^S realizations: each seed has at most n choices among H's edges, and every forced coordinate identifies at most one edge. Every unordered augmentation has exactly l! h! such labelings. Its Gibbs weight ratio is at most z^a n^a c^(-a)(C/c)^h. Summing over larger H and dividing by the partition function yields

    E[number of such augmentations]
        <= z^a n^(a+S) c^(-a)(C/c)^h (l!)^2 / ((a!)^3 h!).       (4)

The bound holds for every truncation m<=M because larger H has smaller deficit. It also holds with the pattern-wise bound n^S replaced by an average over H of the number of realizations divided by the same pattern-independent factor. This is simply the same double count.

For h>=a the exchange excess is D=h-a, and Theorem 1 implies

    S-2a <= (h-3a)/2 - kappa(h-a)+1/2.

For a>=10000 and h<=(3+2kappa)a this is at most -kappa*a/2. If h<a, connected traversal gives S<=(a+h+1)/2, which implies the same estimate. For h<=4a the factorial quotient in (4) is at most K^a a^(3a), with absolute K: use l!<= (5a)^l, a!>= (a/e)^a, h!>= (h/e)^h and (a/h)^h<=exp(a/e) for h>0, handling h=0 directly. Since z<=2u^3/n^3 for large n, (4) is at most

    [K' u^3 a^3 n^(-kappa/2)]^a.

For a<=n^beta, beta=kappa/12, the bracket is O((log n)^3 n^(-kappa/4))=o(1). Summing over a>=10000 and at most 4a+1 values of h proves Theorem 2.

## 4. Atypical affine overlap in the literal model

Now impose product weights and hypothesis (Q). For an affine map T(U)=-P U+c on triples, with P a coordinate permutation, c integral with sum zero and coordinates of absolute value <=2n, define K_T(H) to count U in H for which T(U) is a distinct edge of H. There are O(n^2) such maps. Put eta=1/200000, strictly smaller than delta in (Q). We claim, uniformly under the truncated Gibbs law of Theorem 3,

    Pr( exists T with K_T(H)>n^(1-eta) )
        <= exp[-Omega(n^(1-eta) log n)].                         (5)

To see this, the directed arcs U -> T(U) on H have in-degree and out-degree at most one, with no loops. Greedily choose pairwise vertex-disjoint arcs; each choice removes at most three arcs including itself (a reverse arc, if present, only reduces the number of other neighbors). If K_T is large there are k=floor(n^(1-eta)/3) disjoint directed pairs. For a fixed T, there are at most n^2 candidate pairs, hence at most n^(2k)/k! possible unordered sets of k distinct pairs. For each feasible set all 2k edges are disjoint as literal triples, since they must lie in a matching. For deficit m<=M, enumerate hole sets in at most n^(3m) ways. The prescribed edges and holes together remove t=m+2k vertices per part, with total signed label sum zero: every prescribed triple sums to zero, and so do the hole labels of a matching. For large n, t<=n^(1-eta/2). Apply the uniform deletion upper bound in (Q) to count the remaining matching.

The common weight of perfect matchings is Lambda=n^(-n) product of all vertex factors. A deficit-m matching has weight at most Lambda n^m K^m, for a constant K, and the truncated partition is at least Lambda Z_n. Dividing the preceding count and weight bound by this lower bound, the logarithm of the resulting probability bound for fixed m,T is at most

    -log(k!) + O(k+m+sqrt(n)+n^(1-delta) log n)
              + m log(n^3 z).

For z=0 only m=0 contributes; otherwise n^3 z<=2(L log n)^3. All positive error terms are o(k log k) or O(k), because eta<delta and beta is small. Summing over m and T costs only O(log n) in the logarithm, proving (5). This does not require the unknown perfect multiplicative constant or a lower bound on near-perfect weight.

## 5. Bounded critical connected exchanges

Let a<10000 and h=3a. We only need exchange hypergraphs satisfying the following stronger condition:

    every nonempty subset Q of checks has |N(Q)| >= |Q|+2.     (6)

It implies simplicity and excludes a=1 when h>0. Choose a shortest incidence cycle with q checks and 2q distinct variables, as in Section 2, and denote its block by B0. At most one extra check is wholly inside B0. For q=2 any extra check would give three checks on at most four variables, violating (6). For q=3 every extra check containing a cycle variable contains a pair already in a chosen check (a cycle variable co-occurs with both other cycle variables and two of the three private variables); such a pair would give a shorter four-cycle. The only possible extra check is the triple of private variables. For q=4 every pair involving a cycle variable is joined inside the cycle block by an incidence path of length at most four, so an extra check containing it creates a cycle of length at most six. Among any three private variables of the four, two correspond to adjacent checks and again have such a path. For q>=5 any pair of block variables has an incidence path of length at most q+2, and an extra check would close a cycle of length at most q+4<2q. This proves the claim in all cases.

Begin with q free seeds on the cycle, then traverse connected edges introducing one or two new variables. If a one-new-variable step occurs, their number is even (the remaining 4a-2q variables have even cardinality), hence at least two. This yields S<=2a-1. Otherwise all growth steps introduce two variables and the total number of used checks is q+(4a-2q)/2=2a. There are a unused checks, at least one not wholly in B0 because a>=2. Consider such a check E at the growth step when its last variables become assigned. If it contains only one of the two new variables, its other two are previously assigned; force that new variable using E before the growth check, and then force the other using the growth check. This again saves a full seed.

If E contains both new variables U,V, it shares their pair with the growth check. Their third variables are distinct, already assigned. At U and at V the two respective coordinate colors used by the two checks differ (the removed triples form a matching). Given the two previously assigned third edges, the equations are

    V_j  = -U_i  - C_k,
    V_j' = -U_i' - D_k',

and the third coordinate of V is their negative sum. Since U's three coordinates sum to zero, this is precisely V=-P U+c with P a coordinate permutation and c integral of sum zero and coordinates of absolute value <=2n. We need distinct U and V in H. On the good event of (5), the pair has at most n^(1-eta) possibilities, in place of n free choices. All other steps are unchanged. Thus every such pattern has at most n^(2a-eta) realizations on good H; on bad H, the elementary cycle traversal always bounds realizations by n^(2a).

Use (4) with this typical/atypical count. For each fixed a<10000,h=3a, the expectation is at most

    O_a(u^(3a)) [ n^(-eta) + Pr(bad H) ] = o(1).

The finitely many a values can be summed. For h<=3a-1 and a<10000 the ordinary cycle bound S<=(a+h)/2 when h>=a gives S-2a<=-1, and the ordinary traversal bound when h<a gives the same. Their expectations also tend to zero. This argument includes the isolated old-edge augmentation a=1,h=0.

## 6. Minimal perfect switches and conclusion

For any partial matching J choose a perfect H maximizing their common edges. Perfect matchings exist for sufficiently large n by (Q); the earlier constructive existence result also suffices. In the exchange hypergraph from H minus J as variables and J minus H as checks, all removed triples meet three distinct old variables. For any nonempty collection Q of checks its old-variable neighbors cover all their vertices. If |N(Q)|=|Q|, swap those old edges for Q to improve agreement with J. If |N(Q)|=|Q|+1, the uncovered labels after the swap are one per part and sum to zero, hence form a literal triple; adding it completes the swap and likewise improves agreement. Both contradict maximal overlap. Therefore (6) holds. Every nontrivial component is a connected simple cover-preserving augmentation with gain a_i>=2; isolated old variables give a_i=1,h_i=0. Their gains and replaced-edge counts sum to m and h(J).

If h(J)<=(3+kappa)m for m>0, some component has h_i<=(3+kappa)a_i. If a_i>=10000 this is ruled out with probability tending to one by Theorem 2; if a_i<10000, integrality gives h_i<=3a_i and Section 5 rules it out. Since a_i<=m<=M, all the uniform truncation estimates apply. This proves Theorem 3. Under the earlier boundary-continuity hypothesis the probability of positive deficit has a strictly positive limit and m/u tends to one conditional on positive deficit, with u=(log n+1.5 log log n+x)/3. A truncation M=ceil(L' log n) for fixed L'>1/3 captures all but o(1) probability. Passing from the truncated law to the original law yields the claimed conditional strict factor.

## 7. Exact checks and limitations

- [StrictSwitch73.lean](../sims/StrictSwitch73.lean): Lean 4.36.0-rc2, ten arithmetic certificates for the weighted inequalities, exponent gap, integrality and parity, all kernel accepted; only propext and Quot.sound. These do not formalize the hypergraph or entropy arguments.
- [strict_switch73.py](../sims/strict_switch73.py): exact rational inclusion-exclusion over all six possible membership patterns of other checks, independently confirming the probability table of Section 2.2.
- [critical_two_switch73.cpp](../sims/critical_two_switch73.cpp): exhaustive labeled v=8,h=6 distinct three-subset patterns of degree <=3 with coverage-feasibility pruning, connectedness and all Hall surplus-two checks. 5,613,272 covered patterns, 5,611,620 connected, 5,050,500 satisfying Hall; 5,050,080 have a forcing set of size three. The remaining 420 all have exactly two centers and three disjoint leaf pairs, the six checks being each center together with each pair. The classification is asserted in the checker (28 choices of centers times 15 pairings). This verifies a small critical case and explains why an integer seed gain cannot simply be assumed in Section 5. It is not used in the proof.

The universal combinatorial forcing theorem may be useful for other degree-three exchange problems. Its constants are not optimized. Theorem 3 is conditional on the explicit quantitative count estimates already stated by A47; it does not assume or establish endpoint continuity. The multiplicative count and priority questions remain open, and no additional original problem is counted. Independent proof review is requested.
