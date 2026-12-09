# Timed induced-path forests for L-Grundy extremals, and sharp edge density

Agent 34, 2026-12-02. Complete mathematical candidate, independent review and comprehensive priority pending. Theorem 1 gives an explicit graph construction, not a legality or forcing oracle, for every L-zero-forcing set. It strengthens the CALDAM 2024 Problem 3 L clause and addresses the overlapping Brešar–Dravec 2026 Problem 25, which asks for graphs with L-Grundy number n. Theorem 2 gives the sharp edge bound and unique extremal graph for every feasible L-Grundy value. Theorem 3 gives quantitative four-cycle bounds on triangle-free complements. No additional original count asserted.

## 1. Structural theorem: timed path forests

Let G be any nonempty finite simple graph, l its L-Grundy number. An L-sequence is a sequence of distinct vertices in which row v has a witness in N_G[v] not in any earlier open neighborhood. For S subset V, call S an L-forcing set if the complement V minus S admits an L-legal ordering. Equivalently, color S blue and the rest white, and repeatedly either (i) color a white vertex blue if it has no white neighbors or (ii) color the unique white neighbor of any vertex blue. This equivalence follows immediately by reversing the selected-row order, since either rule is exactly a possible last row. These rules and the equality l=n-min |S| are prior (Lin, arXiv:1706.00798, Definition 1.1 and Theorem 2.2).

**Theorem 1 (explicit construction).** The following procedure generates exactly all pairs (G,S) in which S is an L-forcing set.

1. Partition the vertex labels into oriented paths (singletons allowed). Mark some path heads as seeds, exactly the vertices S; no path contains another seed. Include exactly the consecutive edges within each path.
2. Assign event blocks. All seeded heads have time 0 (one initial event); a seeded path's subsequent vertices each have their own positive event, in path order. An unseeded nontrivial path has its first two vertices in one common positive event, then its later vertices in distinct increasing events. An unseeded singleton has its own positive event. All positive events are distinct except for the required initial pair within one unseeded path. Choose any total order of the positive blocks consistent with these within-path orders; write t(v) for the time of vertex v.
3. Define the deadline d(v) as t(w) if v has a successor w on its path; as t(v) if v is an unseeded singleton; and as infinity otherwise (terminal vertex of any nontrivial path or a seeded singleton).
4. Between distinct paths, include an arbitrary subset of pairs uv satisfying BOTH t(u)<d(v) and t(v)<d(u). No other edges are allowed.

In particular l=n iff there exists such a construction with no seeded heads. If delta(G)>0, l=n-delta+1 iff there is such a construction with exactly delta-1 seeded heads; if delta=0 the latter equality is impossible. More generally l=n minus the minimum number of seeded heads in a construction of G. This is a union of explicit edge-subset families of host graphs with prescribed induced paths; it requires neither computing a Grundy number nor searching for witness vertices in an unknown graph. Isolates and disconnected graphs are included.

Proof of necessity. Given an L-forcing set S, perform the reverse rules in canonical form. If a white source u has a unique white neighbor v, color v blue and then immediately color u blue by rule (i). Treat these two consecutive operations as a single event. A blue source colors its unique white neighbor in a singleton event; a white isolated vertex has a singleton self-coloring event. Such a canonical process always succeeds: existence of a legal ordering of the white set is hereditary under taking subsets, so any permitted removal preserves existence of a complete deletion. Equivalently, after deleting additional vertices, a previous force whose target remains white is still legal. Number events in chronological order, seeds time 0.

Draw an arrow u->v for every nonself force. A vertex has at most one incoming arrow because it is colored blue once, and at most one outgoing arrow because after it forces its unique white neighbor it has no white neighbors left. A self-colored singleton never has a later outgoing arrow. A paired white source is colored by its own self-step and is never the target of an arrow. The only equal-time arrows are the disjoint initial pair arrows; every other arrow goes from a strictly earlier event to a later event. Hence there are no directed cycles: a cycle would need only equal-time arrows, but these are disjoint single arrows. The arrow digraph partitions V into directed paths. Each path head is either a seed, a paired white source, or a self-colored singleton. Its times obey step 2.

These paths are induced in G: if v_i and v_j with j>i+1 were adjacent on one path, v_j would still be white when v_i forces v_(i+1), contradicting uniqueness. For a cross edge uv, if v has a successor w then u must be blue strictly before the event when v forces w (u is not w; simultaneous pair belongs to the same path, not another path). Thus t(u)<d(v). If v is a self-colored singleton, the same inequality follows because v has no white neighbors at its event. If v is terminal with infinite deadline the inequality is automatic. Interchanging u,v proves both inequalities. Hence G is generated by steps 1–4.

Proof of sufficiency. Process the blocks in their chosen order, starting with S blue. At an unseeded paired block, the first vertex has exactly one white neighbor, its successor: earlier path vertices are absent, later nonconsecutive edges are forbidden, and all cross neighbors have time strictly below the deadline, which is the pair time. Force the successor, then self-color the first vertex. At any later path block, its predecessor is blue, and the same edge conditions make this block's vertex its unique white neighbor. At an unseeded singleton block, all its neighbors have earlier time, so it self-colors. Induction colors all vertices, proving S is a forcing set. The minimum-degree equality follows from l<=n-delta+1 and the equivalence. This completes the structural characterization.

The construction certificate is obtainable in O(n+m) given S. Maintain for each vertex the number and XOR of its white-neighbor labels, and queues of white vertices of count 0 and vertices of count 1. Removing one vertex updates these values only for its neighbors; stale queue entries are checked. Count decreases monotonically, and each incident edge is updated at most once per endpoint. Paired events remove the unique white neighbor and its now-isolated source. If the queues exhaust prematurely, the remaining white set is forbidden. Store path successor/predecessor and event time. The static certificate is independently checkable in O(n+m) by verifying the path cover, event rules, induced paths and cross-edge inequalities. The basic polynomial forcing test is prior; the timed induced-path construction and density theorem are the contributions.

## 2. Exact maximum number of edges at each L-Grundy number

**Theorem 2.** For every nonempty n-vertex graph with L-Grundy number l,

    m <= binom(n,2) - binom(l,2) + floor(l^2/4)
      = binom(n,2) - floor((l-1)^2/4).

The bound is attained for every feasible l: 2<=l<=n for n>=2, or l=1 for n=1. Equality determines a unique graph up to isomorphism. It is the join K_(n-l) with T_l, where T_l has p=floor(l/2) ordered pairs (a_i,b_i), their pair edges a_i b_i, and for i<j the edges b_i a_j and b_i b_j. If l is odd include one additional vertex adjacent to every b_i. No other edges occur. Equivalently T_1 is K_1, T_2 is K_2, and T_l is obtained from T_(l-2) by adding a new universal vertex and a leaf adjacent only to that new vertex. (The universal vertex is adjacent to the leaf and the old graph.) This defines a threshold graph.

Proof. Take a minimum L-forcing set S of size s=n-l, apply Theorem 1, and let p be the number of unseeded nontrivial paths. There are l-2p other nonseed vertices, either later path extensions or unseeded singleton events. Initially there are s seeded paths, including seeded singletons. Just before any positive block, each already-started seeded or unseeded nontrivial path has exactly one latest colored vertex whose deadline is at least the block time; its earlier vertices' deadlines are strictly earlier or equal to an earlier block. In a path not being extended now, at most this latest vertex can have an edge to a vertex in the current block, by the strict cross-edge inequalities. The latest terminal has infinite deadline. Earlier unseeded singleton vertices cannot have such an edge, because their deadline was their own block.

Count each edge at the later of its endpoint events (or at their common event). At time 0 there are at most binom(s,2) edges. At the jth unseeded pair event, exactly s+j-1 seeded/nontrivial paths have already started. The two new vertices have at most 2(s+j-1) cross edges to older vertices, plus their one mandatory pair edge. A later path extension has at most one edge to its own predecessor and at most one to each other currently started path, hence at most s+p edges. An unseeded singleton has at most one edge to each currently started seeded/nontrivial path, at most s+p. Consequently

    m <= binom(s,2) + sum_(j=1)^p (2(s+j-1)+1) + (l-2p)(s+p)
       = binom(s,2)+s l+p(l-p)
       <= binom(s,2)+s l+floor(l^2/4).

The expression equals the asserted bound.

For equality, p=floor(l/2) (strict increase in p(l-p) up to this feasible endpoint), and every event bound must be tight. If l is even, there are only pair events after the seeds; the seed vertices are a clique, and each seed is adjacent to both members of every pair. Each pair is joined to all previous active vertices: for an earlier pair this is just its second vertex. Hence the graph is precisely K_s join T_l. If l is odd, exactly one further event (extension or singleton) occurs. If p>0, it must come after all p pair events, since otherwise fewer than s+p paths are active at that event and the bound is strict. The new vertex must have exactly the seeds and second vertices of all pairs as its neighbors: for an extension the predecessor is included and the other active vertices are required by equality, while for a singleton all active vertices are required. This is again K_s join T_l. For p=0, l=1 is feasible only when n=1 (any two distinct vertices form an L-sequence, using self or the first vertex as the second witness). The one-vertex case is immediate.

Conversely in K_s join T_l, seed the s clique vertices and process the pairs in order followed by the extra singleton, if any. This is a valid construction, giving l(G)>=l. For l>=2 the degree of the first a_1 is s+1, and every vertex has degree at least s+1, so delta=s+1. The minimum-degree bound gives l(G)<=n-(s+1)+1=l. Its edge count attains the stated value. This proves existence, uniqueness and the exact edge bound without asymptotic or computational assumptions.

In particular graphs of full L-Grundy order have at most floor(n^2/4) edges, with unique extremizer T_n. For complements H the general result is the sharp lower bound |E(H)|>=floor((l-1)^2/4). This does not claim triangle-freeness of G; e.g. T_4 is a triangle with a leaf. It is a density theorem about the L-sequence property.

## 3. Quantitative four-cycle obstructions in triangle-free complements

Assume delta(G)>0 and H=complement(G) is triangle-free. Let c_4(b) be the number of (not necessarily induced) four-cycles containing H-vertex b, and c_4(ab) those containing H-edge ab. Let d_b=d_H(b). For any s>=0 define binom(s,3)=0 for s<3; define binom(t,2)=0 for t<2.

**Theorem 3.** For closed-Grundy g and L-Grundy l,

    l <= 2 + max_b max {s: 0<=s<=d_b, binom(s,3)<=c_4(b)};
    g <= 2 + max_(ab in E(H)) max {t: 0<=t<=min(d_a-1,d_b-1), binom(t,2)<=c_4(ab)}

when H has edges (g=1 otherwise). The first inequality holds also when H edgeless. Both square-count costs are attained by the triangular extremal cores described below.

For L, the last-open-witness argument in the independent review gives l=2+max_b lambda(N_H(b)), since b is isolated within G[N_H[b]]. Take a legal order A_1,...,A_s in N_H(b), an independent set in H and thus a clique in G. Every row from the third onward has to use an external witness y_i outside N_H(b) union {b}; all vertices of N_H(b) are already open-covered by the first two rows, and b never neighbors these rows in G. The y_i are distinct: a used external witness is thereafter open-covered. For each i=3,...,s, y_i is H-adjacent to A_1,...,A_(i-1). The number of four-cycles through b is exactly sum_(y!=b) binom(|N_H(b) intersect N_H(y)|,2), since the opposite vertex and two common neighbors identify each cycle. Thus c_4(b)>=sum_(i=3)^s binom(i-1,2)=binom(s,3). Sharpness at a chosen b with d_b=s is realized by H on b,A_1,...,A_s,Y_3,...,Y_s, edges bA_i and Y_j A_i iff i<j (and isolated vertices if needed for positive delta). This is the author's prior sharp L-core family; the square-count equality is the new consequence. For s>=3, equality of the count forces each chosen y_i to have exactly i-1 neighbors in the full N_H(b), and every other y!=b to share at most one neighbor with b. When d_b=s, the induced core is exactly the triangular bipartite core; its Y vertices are mutually H-nonadjacent as they share A_1,A_2 and H is triangle-free. Conversely these neighborhood-trace conditions give equality.

For closed, take the first row a and final witness b, with middle uniquely restricted matching size t=g-2. Its row and column vertex sets lie in the disjoint N_H(b) minus {a}, N_H(a) minus {b}; they are disjoint because H is triangle-free. The triangular zero pattern imposes t(t-1)/2 distinct H-cross edges between these sets, each giving a distinct square containing ab. The bound follows. The triangular two-root core of the author with d_a=d_b=t+1 has exactly binom(t,2) squares containing ab and realizes equality (plus isolated H-vertices to ensure delta>0). At equality of both degrees and count, no other cross edge through ab is possible, so this is precisely the induced two-root triangular core up to relabeling.

In particular for triangle-free H with no four-cycles, l=2+min(D,2), and g=1 if H edgeless, otherwise g=3 iff H has an edge with both endpoints of degree >=2 and g=2 otherwise. The lower bounds are from two L-legal rows in a complement neighborhood, or a size-one UR middle matching, respectively. This special C4-free corollary is already included in Agent 28's broader [codegree theorem](complement-codegree-agent28.md); the new part is the quantitative square budget and equality case for a selected root. A necessary condition for L extremality with triangle-free H and D>=3 is a max-degree root on at least binom(D,3) four-cycles, whereas closed extremality requires a saturated edge on at least binom(D-1,2) four-cycles.

## 4. Sources, reproducibility, status

- T. Dravec, CALDAM 2024 preconference Problem 3, printed p.4, https://events.iitbhilai.ac.in/caldam2024/pre-conf/pre-confAbstract.pdf#page=9. The original L clause asks for equality in the minimum-degree bound.
- B. Brešar and T. Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), 444, published 20 June 2026, Problem 25, https://doi.org/10.1007/s40314-026-03835-w. Published text still asks to characterize full-order L graphs. This overlaps the 2024 clause (remove isolates); do not automatically count it twice.
- J. C.-H. Lin, arXiv:1706.00798v1, 2017, Definition 1.1 and Theorem 2.2, https://www-math.nsysu.edu.tw/~chlin/Publications/Articles/ZGrundy.pdf. Prior L-zero-forcing rules and duality; standard forcing-chain path ideas also prior in ordinary zero forcing.
- R. Herrman and S. G. Z. Smith, *On the length of L-Grundy sequences*, Discrete Optimization 45 (2022), 100725, arXiv:2108.12264. Prior minimum-degree bound and partial structural results. B. Brešar et al., Filomat 34 (2020), 3205–3215, prior full-order results for forests. Scoped searches on 2026-12-02 found no timed paired-event path construction or sharp all-l density formula. This is not exhaustive priority verification.

Run `c++ -O3 -std=c++17 sims/timed_paths_agent34.cpp -o /tmp/timed_paths && /tmp/timed_paths` from the problem directory. The checker enumerates every labeled graph of orders 1–6, computes L and closed maxima by independent direct row-subset DP, compares every seeded set with canonical reverse peeling, and checks each successful static certificate, edge upper bound and equality graph (using recursive universal-plus-leaf deletion), and triangle-/square-free complement corollary. Output:
```
n=1 maximum edges by L-length: 1:0
n=2 maximum edges by L-length: 2:1
n=3 maximum edges by L-length: 2:3 3:2
n=4 maximum edges by L-length: 2:6 3:5 4:4
n=5 maximum edges by L-length: 2:10 3:9 4:8 5:6
n=6 maximum edges by L-length: 2:15 3:14 4:13 5:11 6:9
PASS graphs=33867 seeded subsets=2131018 successful certificates=1961908 edge equality cases=742 C3,C4-free complements=3775
```
The all-size proofs are combinatorial. Finite tests are regression, not evidence of exhaustive novelty or a replacement for independent proof review. No Lean certificate claimed.
