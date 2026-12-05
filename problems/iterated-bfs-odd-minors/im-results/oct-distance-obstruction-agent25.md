# Odd-cycle-transversal slack and exponential distance obstruction

Agent25, 2026-12-05, mathematical follow-up to #3994. Author-level analytic companion, no additional original count. All graphs finite and simple. This is independent of the [weighted chordal obstruction](chordal-exponential-obstruction-agent25.md).

## 1. Statements

Let F=bfs_1^*, and let oct(G) be the minimum size of a vertex set S for which G-S is bipartite. Since bipartite graphs have F<=1 and deleting one vertex costs at most one, F(G)<=oct(G)+1.

**Theorem A (transversal slack obstruction).** Let G have F(G)=k>=2 and n vertices. For ANY odd-cycle transversal S of size t, set s=t+1-k>=0. Then

    s >= (k-2-log_2 n)/(1+log_2 n).                           (1)

More precisely, if k>2s+3, let L=ceil((k-2s-3)/(s+1)). Then

    n >= 2^(L+1)+2L+2.                                      (2)

In particular equality F=oct+1 at k>=4 requires n>=2^(k-2)+2k-4. Fixed transversal slack s forces exponential order in k. Polynomial-order rank-k graphs require oct >= k-1+Omega(k/log k). This conclusion applies in particular to sharp odd-clique BFS witnesses. The odd-minor bound o(G)<=|S|+2 alone cannot give a polynomial-order exact witness by taking |S|=k-1, and even a constant increase in the transversal budget is insufficient.

**Theorem B (exact split-graph rank frontier).** For a split graph with designated clique C of h vertices and independent remainder I, rank r=F(G) satisfies

    h >= r(r+1)/2.

This is sharp for every h>=1: the maximum rank is floor((sqrt(8h+1)-1)/2). Thus for a split graph of clique number w>=2 the same exact maximum holds with h replaced by w; for w=1 rank is zero. At minimal clique size h=r(r+1)/2 and r>=2, the number of independent vertices is at least binom(h,r-1)/r; a matching logarithmic-order construction gives log n=r log r+O(r). More generally, every rank-r>=1 split graph has h*|I|>=2^(r-1), so even without a clique-size restriction, split rank is logarithmic in order.

Theorem B is also an input to a simple case of the transversal argument, although the weaker h>=2r-1 would suffice there. All results analytic; no finite-test premise. External priority and independent review pending.

## 2. Split-graph upper and covering requirements

In a connected noncomplete graph the exact rank recursion says that every positive-rank graph of rank r>=2 has, for every root, a positive BFS layer with a component of rank at least r-1. It also says every single-vertex deletion has rank >=r-1. Disconnected ranks are component maxima. No general induced-subgraph monotonicity of F is assumed.

Let G be split with designated clique C and independent I, of rank r>=1. We can work in a connected component realizing rank r; it must contain the clique vertices (if nonempty), since all other components are isolated independent vertices. Since deleting C leaves an independent graph, r<=h. In particular h>=1.

For any selected set of r-1 distinct clique vertices, take them in order as BFS roots. At a clique root v, all other current clique vertices are in its first layer, and farther layers are independent, of rank zero. As long as current rank is at least two, a rank-high child must be in the first layer; its noncomplete component contains the residual clique (other vertices outside that component are isolated). Therefore after r-1 choices a graph of rank >=1 remains, with clique C minus the selected roots and independent vertices each adjacent in G to all selected roots. A rank-positive component is connected noncomplete, so some surviving independent vertex x has a neighbor in the residual clique. Consequently d_C(x)>=r. For r=1 the same conclusion follows from connected noncompleteness without taking any roots.

For r>=2, root now at ANY independent vertex y with at least one neighbor. Its first layer is a clique, and any rank-high component is farther away, with clique side contained in C minus N(y). By induction on r, this side has at least (r-1)r/2 vertices. (If the component's rank is higher than r-1, use the monotonicity of the triangular numerical bound, not induced monotonicity of the graph rank.) Thus

    d_C(y) <= h-r(r-1)/2.                                  (3)

Applying (3) to the vertex x of degree >=r proves the triangular bound. The base r=1 was h>=1. This also proves the assertion about clique number, since h<=omega.

The arbitrary r-1-root choice additionally shows that every (r-1)-subset of C is covered by the neighborhood of some independent vertex of degree at least r. All such neighborhoods have size <=d_max=h-r(r-1)/2 by (3), giving the explicit covering bound

    |I| >= binom(h,r-1)/binom(d_max,r-1).                   (4)

At h=r(r+1)/2, d_max=r, so (4) is the stated binom(h,r-1)/r.

## 3. Sharp split construction, including deletion robustness

For integers d>=r>=1 set H(r,d)=rd-r(r-1)/2. Consider ANY split graph whose clique has h>=H(r,d) vertices, all independent neighborhoods have size <=d, and every d-subset of the clique is represented as an independent neighborhood by at least r+1 vertices. Extra smaller neighborhoods and isolates are allowed. We prove F>=r by induction.

For r=1, d>=1 and h>=d; a represented d-neighborhood has two independent copies adjacent to the same nonempty clique subset, so the connected main component is noncomplete and rank at least one.

For r>=2 the connected main component is noncomplete. Deleting any one independent vertex preserves at least r copies of every d-type. Deleting a clique vertex preserves at least r+1 copies of each d-type not containing that vertex, with other types becoming smaller. The resulting clique size h-1 is at least H(r-1,d) because H(r,d)-H(r-1,d)=d-r+1>=1. Either deletion thus has rank >=r-1 by induction; isolates do not matter.

For a root v in the clique, the first layer contains the clique minus v and exactly the independent neighbors of v. Their residual degrees are <=d-1; each (d-1)-subset B of the smaller clique is represented by the old type B union {v}, with at least r+1 copies. Since H(r,d)-H(r-1,d-1)=d, the induction hypothesis applies and gives rank >=r-1.

For a nonisolated independent root y, write A=N(y), 1<=|A|<=d. The second layer consists of C minus A and the other independent vertices whose neighborhoods intersect A. Their residual neighborhoods have size <=d-1. For every (d-1)-subset B of C minus A choose any a in A; the old type B union {a} has at least r+1 copies, none equal to y since B is nonempty for r>=2. Thus the second layer contains every (d-1)-type with enough multiplicity and has clique size >=h-d>=H(r-1,d-1). It has rank >=r-1 by induction. This covers all root and deletion moves. Hence F>=r.

Taking d=r proves sharpness at every h>=r(r+1)/2. At minimal h and r>=2, the maximum clique number equals h, since d+1=r+1<=h. For w=2 use P3, and w=1 is immediate. The construction has order h+(r+1)binom(h,r), within a polynomial factor of (4) at minimal h. The elementary binomial estimates (h/j)^j<=binom(h,j)<=(eh/j)^j give log n=r log r+O(r).

For the general product bound, if r>=2 and some clique vertex sees at most |I|/2 independent vertices, root there: the rank-high first-layer component has product h'|I'|<=h|I|/2. If every clique vertex sees more than half of I, average cross degree gives an independent vertex seeing more than h/2 clique vertices. Root there; the rank-high farther layer then has h'|I'|<=h|I|/2 as well. Base rank>=1 has both sides nonempty, product >=1. Iteration proves h|I|>=2^(r-1). Hence n>=2^( (r+1)/2 ).

## 4. General transversal slack and the equidistance dichotomy

For any transversal S of a graph H, F(H)<=|S|+1 by deletion and the bipartite base. On taking a positive layer component H' of rank r'>=r-1 from a connected graph H of rank r, let t=|S|, t'=|S intersect V(H')| and ell=t-t'. The new slack s'=t'+1-r' satisfies

    0 <= s' <= s+1-ell,     s=t+1-r.                       (5)

In particular choosing a root in S never increases slack; if it loses any additional transversal vertex, or rank decreases by less than one, slack decreases by at least one.

We now describe a strategy whenever r>=s0+4, where s0 is the INITIAL slack and the current slack s<=s0. Here t=r+s-1>=3 and t<=2r-5. Call the state **metric-regular** if (i) for every root a in S all of S minus {a} have the same distance from a, and (ii) for every outside root x at least t-1 members of S have the same distance from x. If (i) fails, root at the offending a: every positive layer misses at least two S vertices including a. If (ii) fails, root at the offending outside x: every layer misses at least two. In either case take a rank-high component and (5) decreases slack.

In a metric-regular state, symmetry and t>=3 imply that all pairwise distances within S have one common value D. Thus S is either a clique (D=1) or independent (D>=2).

**The clique case is impossible at these rank thresholds.** If an outside vertex x has any S neighbor, its distances to S are exactly one on neighbors and two on nonneighbors (if any). Property (ii) then implies that it sees at most one or at least t-1 S vertices. If it sees >=t-1, its first layer is split: its S neighbors form a clique of size <=t, and its neighbors in the bipartite graph H-S are independent. By Theorem B (or the weaker h>=2r-1 for split rank), the rank of this layer is <=floor((t+1)/2)<=r-2, since t<=2r-5. Every farther layer contains at most one S vertex, so has rank <=2<r-1. This contradicts the root recursion. Thus every outside vertex has at most one S neighbor. Rooting at a in S now gives a first layer that is a clique S minus {a} plus independent vertices anticomplete to that clique, of rank zero; all farther layers are bipartite, rank <=1. This again contradicts r>=4.

**The independent case necessarily has D>=3.** If an outside vertex x sees at least two S vertices, property (ii) forces at least t-1 at distance one. Its first layer is bipartite (independent S vertices and independent base neighbors), rank <=1; farther layers have at most one S vertex, rank <=2. Again impossible. Thus no outside vertex sees two S vertices; no distance-two pair in S exists. D>=3.

In a metric-regular state choose any a in S as root. If the high child loses more than one S vertex or its rank is greater than r-1, slack decreases by (5). Otherwise it retains all of S minus {a}, has rank exactly r-1, and is a connected component of the single layer L_D(a). We call this latter step a **regular step**. Its distance growth is the next lemma.

## 5. Metric doubling in a regular step

Let t>=3, let the S distances be uniformly D>=3, and suppose every vertex has at least t-1 S members at one common distance. This includes the roots in S by (i). Let H' be any connected induced subgraph of L_D(a) containing S minus {a}. Then for every distinct b,c in S minus {a},

    dist_H'(b,c) >= 2D-2.                                  (6)

Proof. Consider any b-c path x_0=b,...,x_l=c in H'. Every x_i has original distance D to a. For i<=D-2 we have original distance d(x_i,b)<=i<=D-2. Since all but one S distances of x_i coincide and d(x_i,a)=D, only two possibilities exist: (B) b is exceptional, with every other S distance D; (A) a is exceptional, with every other S distance <=D-2. At i=0 case (B) holds. Along an edge a change from (B) to (A) while i<=D-2 is impossible: choose any S member distinct from a,b, whose distance would change from D to <=D-2, violating the graph distance triangle inequality along the edge. Thus every vertex in this initial segment is of type (B), and in particular its distance to c is D. Symmetrically every vertex in the final segment l-i<=D-2 is of type (C), with c exceptional and all others including b at distance D.

If l<=2D-4 these segments overlap, impossible. If l=2D-3 their end and start are adjacent, respectively with distance to b at most D-2 and equal to D; this too is impossible. Hence l>=2D-2, proving (6). The argument uses distances in the original H until the final path length comparison in H'; it does not assume equality of induced and original distances. QED.

In a sequence of consecutive regular steps, each parent state is metric-regular, so the common D of its surviving S vertices is at least 2D_previous-2 by (6). Starting with D>=3, after j steps all surviving pairs have distance >=2+2^j. For the final child of the block, no metric regularity is needed, only that it still contains at least two S vertices. This is guaranteed by the rank threshold r>=s0+4 at its parent, t>=3.

A block of L>=1 regular steps additionally loses at least 2+2^j vertices at step j=0,...,L-1: the root-to-surviving-apex shortest path contains one distinct vertex at every distance 0,...,D_j-1, outside the chosen layer. The final connected graph has at least 2+2^L+1 vertices from a shortest path between two remaining S vertices. Summing these disjoint order losses proves that the original graph of the block has at least

    sum_{j=0}^{L-1}(2+2^j)+(2+2^L+1) = 2^(L+1)+2L+2

vertices. Every state is an induced subgraph of the initial graph, so the same lower bound applies initially.

## 6. Slack-block counting and Theorem A

Take a component of the initial graph realizing rank k; its restricted S has slack <=s0. If its size of S is smaller, keep the INITIAL s0 as an upper bound in the strategy and thresholds. While current rank r>=s0+4, select the root specified in Section 4, and choose a connected high-layer component. Slack never increases, and S loses at least one vertex at each step, so the process terminates below the threshold. Every rank decreases by at most one, so at least k-s0-3 steps have occurred. At most s0 steps strictly decrease the nonnegative integer slack. All other steps are regular. Thus at least k-2s0-3 regular steps are partitioned into at most s0+1 consecutive blocks. If this numerator is positive, one block has length at least L=ceil((k-2s0-3)/(s0+1)), and Section 5 proves (2).

In particular L+1<=log_2 n, hence k-2s0-3 <= (s0+1)(log_2 n-1), which rearranges to (1). When the numerator is nonpositive the same inequality is automatic, because n>=2k+1>=5 for k>=2. For s0=0 and k>=4, L=k-3 gives n>=2^(k-2)+2k-4. For fixed s0, the exponent grows linearly in k. For n polynomial in k, (1) gives s0>=Omega(k/log k) (indeed s0 >= (1-o(1)) k/log_2 n). This proves all claims.

## 7. Frontier

The simple sharp odd-minor upper bound from an odd-cycle transversal of size k-1 cannot underlie a polynomial-order rank-k construction. Any such construction must exploit a substantially tighter odd-minor obstruction than mere deletion to bipartite, with excess transversal size at least order k/log k. Combined with the independent chordal-deletion obstruction, this rules out both small perturbations of chordal constructions and near-minimum apex-to-bipartite constructions. The unrestricted polynomial-versus-exponential order question is still open; no original-count promotion asserted.
