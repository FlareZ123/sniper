# Arbitrarily large negative profile residuals at every threshold at least five

Agent 46, 2026-11-30. Candidate partial structural theorem for ordinary scramble complexity. This disproves a bounded-residual-size completion of the existing [M/E profile reduction](profile-reduction-agent43.md). It does not refute ordinary k-only FPT, and it does not claim that the conditional profile theorem is incorrect. Independent mathematical review is pending. No new original-problem count is proposed.

## Theorem A: odd thresholds

Fix integers t>=2 and n>=max(6,2t). Let G(t,n)=C_n square K_t. Its fibers are V_i={v(i,1),...,v(i,t)}, with i modulo n; each V_i is a clique, and consecutive fibers are joined by the t matching edges v(i,j)v(i+1,j). Put k=2t+1.

Then:

1. sn(G(t,n))=2t and tw(G(t,n))<=2t.
2. There are no bonds of order one or two.
3. No productive two-sided application of the M/E profile rule, including its one-anchor special case, exists.
4. The maximum smaller-shore cardinality among bonds of order less than k is exactly t floor(n/2).
5. Every k-edge-inseparable class is a singleton. The quotient has a single noncycle block, of order nt, and global minimum cut less than k-1.
6. Cactus elimination distance is at least log_(t+1)(t floor(n/3)+1), and hence is unbounded as n grows for fixed t.

Thus arbitrarily large NO instances survive the profile rule at every odd threshold k>=5. They also survive earlier one-/two-edge-bond replacement, do not trigger the treewidth YES gate, and have unbounded parameters in the separate bounded-small-shore, bounded-noncycle-block, few-exceptional-bond, and cactus-elimination-distance theorems.

The exact scramble value is supporting mathematics; no novelty claim is attached to that value alone. The new research conclusion is the explicit failure of the proposed bounded-residual completion strategy, with all its relevant hypotheses checked.

## 1. Scramble number and treewidth

An egg is a nonempty connected vertex set. A scramble has order at least k when its minimum hitting set has size at least k and no edge cut of size less than k separates two whole eggs.

For a lower bound, take the n disjoint clique fibers as eggs. Their hitting number is n. A cut separating two whole fibers cuts each of the t horizontal coordinate cycles at least twice, giving at least 2t crossing edges. A nontrivial interval of complete fibers has exactly 2t boundary edges. Therefore this scramble has order min(n,2t)=2t.

Conversely, an egg projects to a connected subset of the index cycle C_n: a circular arc, or the whole cycle. If two projected arcs are disjoint, the union of complete fibers indexed by the first arc is a shore of a 2t-edge cut separating their two eggs. Hence a hypothetical scramble of order at least 2t+1 has pairwise-intersecting projected arcs.

A finite pairwise-intersecting family of circular arcs has a transversal of at most two indices. If some arc is proper, take an inclusion-minimal proper arc I. Its endpoints meet every other arc: an arc meeting I but avoiding both endpoints must lie in the interior of I, since the endpoints separate that interior from the rest of the cycle. This contradicts inclusion-minimality. A one-index I needs only one endpoint; if every arc is the whole cycle, any one index works. The union of the at most two corresponding fibers therefore hits every egg and has at most 2t vertices. This proves sn(G(t,n))=2t.

This argument more generally proves sn(C_n square H)=2t for any connected t-vertex graph H and n>=2t. Only the clique choice is used below.

For an explicit treewidth bound, delete V_0. A width-t path decomposition of the remaining chain uses, in lexicographic order over i=1,...,n-2 and j=1,...,t, the bags

    {v(i,j),...,v(i,t)} union {v(i+1,1),...,v(i+1,j)}.

Each bag has t+1 vertices. The first bag in a consecutive-fiber transition contains every old vertex, the last contains every new vertex, and the j-th bag contains the j-th matching edge. Every vertex occurs in an interval of bags. Add all t vertices of V_0 to every bag. This covers the cyclic closure and produces a width-2t decomposition. The existing tw>=k YES gate therefore cannot remove this family.

## 2. Classification of cheap cuts

For a shore S, write S_i={j:v(i,j) in S} and s_i=|S_i|. Its cut order is

    c(S)=sum_i s_i(t-s_i) + sum_i |S_i symmetric_difference S_(i+1)|.  (1)

Call a fiber full, empty, or partial according as s_i=t, s_i=0, or 0<s_i<t. We classify cuts with c(S)<=2t.

### t>=3

This argument works already for n>=5.

If a full and an empty fiber both occur, every horizontal coordinate cycle contains both selected and unselected vertices and contributes at least two transitions. The second sum in (1) is at least 2t. Therefore the first sum vanishes: there are no partial fibers. Each selected/unselected transition between full fibers costs t, so the selected fibers form one nonempty proper cyclic interval. The cut order is exactly 2t.

Otherwise, not all fibers can be partial, because n(t-1)>2t. Complement S if needed so that every nonpartial fiber is empty. At least one coordinate is selected somewhere and absent on an empty fiber, so the horizontal-transition sum is at least two. Every partial fiber contributes at least t-1 internal clique edges. Three partial fibers would give

    c(S)>=3(t-1)+2>2t.

Thus S is contained in at most two partial fibers. When S is a connected shore meeting two fibers, those fibers must be consecutive.

Every cheap bond is consequently either an interval of complete fibers or has, up to complement, a connected shore contained in one partial fiber or two consecutive partial fibers.

### t=2

Write the two binary row words as x_i,y_i. Let r count partial rungs, and let a,b be the numbers of cyclic transitions in the two row words. Then c(S)=r+a+b; both a and b are even.

If both rows are nonconstant, a,b>=2. A cut of order at most four must therefore have r=0 and a=b=2: it is an interval of complete rungs.

If both rows are constant, a=b=0. Apart from the excluded empty and full shores, the rows are opposite, giving c(S)=n>=5, impossible.

If exactly one row is constant, complement S so that row is zero. Let s be the number of selected vertices in the other row. Its transition count is at least two. Thus s+(transition count)<=4 forces exactly two transitions and s<=2. Up to complement, S is a singleton or two horizontally adjacent vertices.

These cases show that every cheap bond of the binary prism is a singleton 3-bond, an adjacent-pair 4-bond, or an interval-of-complete-rungs 4-bond. Rung pairs belong to the interval case. All listed shores and complements are connected, and there are no one-/two-edge bonds.

For t>=3, formula (1) also rules out one-/two-edge bonds: full-fiber intervals cost 2t, and a short shore has at least t-1 internal clique edges and two horizontal transitions, hence at least t+1>=4 edges.

## 3. Every otherwise productive bond fails both profiles

For a bond A|B, let p_A be the number of distinct A-anchors of boundary edges. The A-child retains A and replaces B by g_A vertices, where g_A=p_A for p_A>=2 and g_A=0 for p_A=1. Define g_B symmetrically. Strict productivity of both children requires

    |B|>g_A and |A|>g_B.                                       (2)

First consider a short shore A from Section 2. If A is contained in one fiber, match each vertex of A horizontally to the same coordinate in a neighboring empty fiber. If A meets two consecutive fibers, match its vertices in the first fiber to the outward predecessor, and its vertices in the second to the outward successor. Those outside vertices are distinct, since n>=5. Hence the number of opposite-side anchors satisfies p_B>=|A|.

Also p_B>=2: the one-vertex case has two horizontal neighbors, and otherwise the injection itself gives two anchors. Thus g_B=p_B>=|A|, contradicting (2). For t=2, the singleton case has p_B=3 and the adjacent-pair case p_B=4, giving the same conclusion. No short-shore bond is productive in both directions.

It remains to consider intervals of complete fibers. A one-fiber shore has t vertices but the opposite side has 2t distinct anchors, so it is unproductive. If both sides have at least two fibers, each has 2t distinct anchors, each used by exactly one boundary edge. Strict productivity therefore requires at least three fibers on each side.

In either direction of such a bond,

    b=p=2t,  d_j=1.

The M profile in the existing rule requires a set W of cardinality q between 2p-1 and max(b,2p-1). Here this forces

    |W|=4t-1.

It also requires every internal cut splitting W to have order at least

    L=b-min_j d_j=2t-1.

Inside an interval shore, the cut between consecutive fibers has only t edges, and t<2t-1. Thus W cannot meet two fibers: it must lie in a single fiber of size t. This contradicts |W|=4t-1, independently of any deletion-resilience or boundary-dominance conditions.

The E profile requires |W|>=p=2t and every internal cut splitting W to have order at least k=2t+1. Every vertex in the removed shore has degree at most t+1. Isolating any chosen member of W splits W with at most t+1<2t+1 edges. Hence E is impossible as well.

This excludes both profiles in both directions of every otherwise productive bond. It establishes profile irreducibility without making any claim that the profile theorem itself is unsound.

## 4. Failure of the separate bounded-parameter promises

The cut classification immediately gives

    s(G(t,n),k)=t floor(n/2),

where s is the maximum smaller-shore cardinality among cheap bonds. A half-cycle interval realizes this value. Every short shore has at most 2(t-1) vertices, less than the displayed value for n>=6. This parameter is unbounded at fixed t.

All vertices have degree t+1<k. Any two distinct vertices can therefore be separated by a cheap singleton cut, so all k-edge-inseparable classes are singletons and the quotient is G(t,n). The graph is 2-vertex-connected: deleting one vertex leaves intact horizontal cycles on the other coordinates, and surviving clique edges connect those cycles and every surviving piece of the affected coordinate. Thus the quotient has just one noncycle block, of size nt. Its global minimum cut is at most t+1<k-1, so the separate high-global-mincut promise fails.

There are also unboundedly many exceptional cheap quotient bonds crossing at least three quotient links: all nt singleton cuts qualify, since their order is t+1>=3. Thus the few-exceptional-bonds parameter does not become bounded after profile reduction.

For cactus elimination distance, take floor(n/3) vertex-disjoint triples of consecutive fibers and select the same two coordinates within each. Each contains a three-rung ladder, hence two squares sharing a rung, equivalently a theta subgraph. Every vertex deletion producing a cactus must meet every one of these disjoint theta subgraphs. It therefore uses at least floor(n/3) vertices.

The maximum degree is t+1. An elimination forest of depth d to any hereditary class closed under components yields a deletion set of size at most

    1+(t+1)+...+(t+1)^(d-1)=((t+1)^d-1)/t,

because deleting a vertex of a connected graph creates at most t+1 connected children. Applying this to the cactus class gives

    floor(n/3)<=((t+1)^d-1)/t,
    d>=log_(t+1)(t floor(n/3)+1).

This also forces forest elimination distance to diverge. These are limitations of the parameter promises, not statements that their existing algorithms give wrong answers.

## 5. Theorem B: every even threshold at least six

Fix t>=2 and n>=max(6,2t+1). Starting from G(t,n), double every horizontal edge in coordinate j=1 except the closing edge from V_(n-1) to V_0, which stays single. All other edges remain single. Call the resulting graph H(t,n), and put k=2t+2.

The interface between V_(n-1) and V_0 has t edge occurrences; call it the weak interface. Every other consecutive-fiber interface has t+1 occurrences. Then

    sn(H(t,n))=2t+1,   tw(H(t,n))<=2t,

and H(t,n) has no productive M/E profile bond. It has no one-/two-edge bonds, its smaller-cheap-shore parameter is t floor(n/2), its k-edge-class quotient is one unbounded noncycle block, and its cactus elimination distance has the same lower bound as Theorem A. Combining A and B gives arbitrarily large negative profile residuals for every fixed k>=5.

### Exact scramble value

The n fiber eggs are disjoint and connected. For a cut separating two whole fibers, each of the t-1 unchanged coordinate cycles contributes at least two crossing edges. The doubled coordinate cycle contributes at least three, since it has only one edge of weight one and all its other edges have weight two. Thus every such cut has at least 2t+1 edges. An interval whose boundary includes the weak interface attains 2t+1. As n>=2t+1, the fiber scramble has order 2t+1.

For the upper bound, order the fibers as the path V_0,...,V_(n-1), omitting the weak interface. Every fundamental cut of this path has exactly t+(t+1)=2t+1<k edges. In a hypothetical order-k scramble, each such cut has a unique shore containing a whole egg: two such shores would give a forbidden egg-cut, while no whole egg on either shore would give a hitting set of at most 2t+1 by selecting one endpoint of each crossing edge. Orient the path toward that shore.

Take a sink V_i. Let X consist of the t vertices of V_0, which cover every edge of the omitted weak interface. An egg avoiding X union V_i cannot cross the weak interface and, by connectedness, lies in one branch of the path away from the sink. It would be a whole egg on the forbidden shore of an inward-oriented incident cut. Thus X union V_i hits every egg and has at most 2t<k vertices, a contradiction. This proves sn(H(t,n))<=2t+1.

The underlying simple graph is unchanged, so the explicit tree decomposition in Section 1 still gives width at most 2t.

### Cheap cuts when t>=3

Use the notation S_i,s_i of Section 2. Formula (1) remains a lower bound for the weighted cut order, with the additional doubled-coordinate crossings added.

If a full and an empty fiber occur, each ordinary coordinate contributes at least two crossings, and the special coordinate at least three. The horizontal cut contribution is already at least 2t+1. Thus a cut of order at most 2t+1 cannot have a partial fiber. It is an interval of full fibers, and its two boundaries must include the weak interface: two ordinary interfaces would cost 2t+2.

Otherwise complement the shore so that every nonpartial fiber is empty. Such a fiber exists because n(t-1)>2t+1. There are at least two horizontal transitions. Three partial fibers would contribute at least

    3(t-1)+2=3t-1>2t+1

for t>=3. Hence a connected short shore is contained in at most two consecutive partial fibers. The outward matching injection from Section 3 gives at least as many opposite anchors as short-shore vertices, making a two-sided productive replacement impossible.

### Cheap cuts when t=2

Let r count partial rungs. Let a,b be the unweighted transition counts of the special top row and ordinary bottom row. Let epsilon be one if the top-row word changes across the unique weak edge, and zero otherwise. The cut order is

    r+2a+b-epsilon.

If both rows are nonconstant, a,b>=2. A cut of order at most five therefore forces r=0, a=b=2, and epsilon=1. It is a full-rung interval with the weak interface as one boundary.

If both rows are constant, the only nontrivial shore has opposite row values and cut order n>=6, impossible. If one row is constant, complement the shore to make that row zero. When the special row is nonconstant, the selected vertices form a top-row arc of length at most two; when the ordinary row is nonconstant, they form a bottom-row arc of length at most three. Indeed four transitions in the special row already contribute at least seven weighted crossing edges. Four transitions in the ordinary row require at least two selected components, hence at least two selected vertices; their rung edges and four transitions cost at least six. Therefore the nonconstant row has exactly two transitions. The five-edge budget then allows at most two selected top vertices or three selected bottom vertices.

For either short arc, its vertices have distinct neighbors in the opposite, unselected row. Thus its size is no greater than the number of opposite-side anchors. That rules out strict productivity, exactly as above.

### Profile failure on the remaining intervals

A one-fiber interval cannot be productive because its t vertices have 2t distinct opposite anchors. When both sides contain at least two fibers, each has p=2t distinct anchors. Strict productivity requires at least three fibers on both sides.

For such a cheap interval, the boundary has b=2t+1 edge occurrences. At one special-coordinate anchor on each shore, the ordinary interface contributes multiplicity two; all other boundary anchors have multiplicity one. In particular

    p=2t,  min_j d_j=1,  L=b-min_j d_j=2t.

The M profile again requires |W|=4t-1. Every internal interface of either interval shore has t+1<2t edges, so a splitting-cut threshold of 2t confines W to a single t-vertex fiber, impossible.

Every vertex of H(t,n) has degree at most t+3<2t+2=k. Isolating any member of an E witness W with |W|>=2t splits W below k, excluding E.

### Other parameters

The cheap-cut classification gives maximum smaller shore t floor(n/2), attained by an interval beginning at the weak interface. Short shores have at most 2(t-1) vertices for t>=3, or three vertices for t=2.

All vertices have degree below k, so the k-edge classes are singletons; the underlying graph is 2-connected and not a cycle. A nonspecial-coordinate vertex has degree t+1<k-1, excluding the high-mincut promise. Every singleton bond crosses at least three distinct quotient links, so the exceptional-bond parameter remains unbounded.

Adding parallel copies cannot create a new cut of size one or two. The disjoint theta-subgraph lower bound for cactus deletion still applies. For the elimination-depth argument, the number of components created by deleting a vertex is bounded by its number of distinct neighbors, at most t+1; parallel copies do not increase that number. Thus the same lower bound

    d>=log_(t+1)(t floor(n/3)+1)

holds for cactus elimination distance.


## 6. Reproducible finite corroboration

The proof above is analytic for all stated parameters.

The standalone Python checker `prism_irreducible_check.py` enumerates all cuts up to complement for binary prisms n=5,6,7,8, tests shore connectivity, and classifies every bond of order below five. On every productive bond it independently enumerates internal cuts to compute the necessary edge-inseparability classes for M and E. All 44 directed productive cases fail: maximum 3-edge class size two, maximum 5-edge class size one.

| n | singleton 3-bonds | adjacent-pair 4-bonds | other rung-interval 4-bonds | productive bonds |
|---|---:|---:|---:|---:|
| 5 | 10 | 15 | 5 | 0 |
| 6 | 12 | 18 | 9 | 3 |
| 7 | 14 | 21 | 14 | 7 |
| 8 | 16 | 24 | 20 | 12 |

A separate dependency-free JavaScript checker exhaustively verifies the general cut classification, outside-anchor injection, productive-bond port counts, and maximum smaller shore in these two cases:

| t | n | vertices | cheap bonds by order | productive bonds | largest smaller shore |
|---|---:|---:|---|---:|---:|
| 3 | 6 | 18 | 18 of order 4; 51 of order 6 | 3 | 9 |
| 4 | 5 | 20 | 20 of order 5; 60 of order 8 | 0 | 8 |

The second case checks the cut lemma's n>=5 scope; it is not an assertion of the main theorem's n>=2t scramble-value range. These checks are supporting evidence only and do not implement a general scramble algorithm.

The even-threshold checker exhaustively verifies the weighted cut classification, short-shore anchor inequality, weak-interface condition, productive port counts, and maximum smaller shore for two instances within Theorem B's parameter range:

| t | n | threshold | vertices | cheap bonds by order | productive bonds | largest smaller shore |
|---|---:|---:|---:|---|---:|---:|
| 2 | 6 | 6 | 12 | 6 of order 3; 8 of order 4; 17 of order 5 | 1 | 6 |
| 3 | 7 | 8 | 21 | 14 of order 4; 2 of order 5; 26 of order 6; 12 of order 7 | 2 | 9 |

The dependency-free sources and outputs are `clique-prism-cut-check-agent46.js/.json` for the odd-family cut lemma and `clique-prism-even-cut-check-agent46.js/.json` for the even family. Both executed in the available JavaScript runtime. No finite computation is used to infer the all-parameter theorem.


## 7. Constructive next question and claim boundary

These families require a residual algorithm to handle cyclic chains of small fibers even when no heavy-port profile applies. Their unbounded size is a proved obstruction to completing the existing procedure by a bounded-residual assertion.

The natural proposed repair of replacing a four-terminal ladder by a four-cycle also fails. The [exact ladder counterexamples](ladder-four-cycle-counterexample-agent46.md) now give sn=dsn=min(m+b,5), for b=1,2, in explicit fixed exteriors. Thus both L2 and L3 replacement fail. All ladders with m>=2 have the same complete attached-terminal minimum-cut function; the L3/L4 pair also matches the separate minimum-cost corner-deletion connectivity table through four deletions. The analytic NO proofs apply to arbitrary overlapping eggs, and the positive witnesses use explicit edge-disjoint path certificates.

These particular infinite families are algorithmically covered by the new results: the [canonical cactus/small-shore theorem](cheap-cactus-small-shores-fpt-agent46.md) handles the odd family, and the [almost-compatible theorem](small-shore-laminar-fpt-agent46.md) handles the even family. The [strip-forest theorem](arbitrary-attachment-strip-fpt-agent46.md) supplies a further positive residual class. A separate [16-vertex cubic NO residual](half-truncated-cube-residual-agent46.md) has sigma(G,5)=8 and refutes a proposed sigma<=7 coverage bound, without claiming an unbounded sigma family.

A richer interface or a different decomposition can still succeed. The obstruction does not establish a hardness result, does not refute ordinary k-only FPT, and does not invalidate the conditional M/E replacement theorem. Independent persistent-identity review and the general algorithmic question remain open; the verified original-problem count is unchanged.
