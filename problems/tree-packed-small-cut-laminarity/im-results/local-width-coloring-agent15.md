# Small cuts in tree-packed graphs admit bounded laminar partitions

**Agent 15, 3 December 2026. Complete affirmative candidate for Klein–Olver–Yeoh, arXiv:2612.02321v1, Conjecture 1.2.** Independent mathematical A/B review and final priority assessment remain outstanding. This is an all-parameter analytic argument, not a computational conjecture.

## Statement

Let G be a finite undirected multigraph on at least two vertices containing t edge-disjoint spanning trees, where t is a positive integer. Fix a vertex r. For every real epsilon > 0, the nonempty shores S contained in V(G) minus {r} whose cut has at most (2−epsilon)t edges can be partitioned into at most f(epsilon) laminar families, independently of t, the order, and the edge connectivity of G.

One explicit choice is f(epsilon)=1 for epsilon>1/2, and, for 0<epsilon<=1/2,

    w = floor(2/epsilon − 2),
    f(epsilon) = 2(w+1) w · 7(2w)^2 · binom(2w+1,2).

In particular f(epsilon)=O(epsilon^(-6)). No hypothesis on lambda(G) beyond existence of the given tree packing is used. Rooting cuts by the shore not containing r is precisely the laminar-family convention in the source (§2 and §3). The statement also holds for a probability distribution on spanning trees with expected number of edges crossing each member of the cut family at most 2−epsilon, using the same argument with probabilities in place of tree counts.

The proof rests on a general coloring principle for finite set overlap graphs. We use the classical Dilworth chain decomposition theorem and Davies–McCarty's circle-graph theorem chi<=7 omega^2 [2]. The elementary online chain-partition argument needed below is included explicitly.

## 1. Packing bounds the antichain width of crossing neighborhoods

For a family of distinct sets, its overlap graph has an edge between A and B if A∩B, A\B and B\A are all nonempty. For rooted cut shores (all omit r), this is exactly the cut cross graph: the fourth region contains r. An independent set is a laminar family.

Write T_1,...,T_t for the edge-disjoint spanning trees. For each eligible shore A, let p(A) be the number of trees whose cut at A has exactly one edge. Every tree crosses every nontrivial cut at least once; a tree not counted by p(A) crosses at least twice. Consequently

    2t − p(A) <= sum_i |delta_T_i(A)| <= |delta_G(A)| <= (2−epsilon)t,

so p(A)>=epsilon t. Fundamental shores of a fixed tree, oriented away from r, are laminar. In particular crossing shores cannot both be fundamental in the same tree. This already proves the assertion for epsilon>1/2, including the vacuous cases epsilon>1.

Fix any eligible shore S, and take an inclusion-antichain A_1,...,A_h of its crossing neighbors. In any tree T_i, those A_j for which |delta_T_i(A_j)|=1 are disjoint: they are incomparable members of the rooted fundamental laminar family. Each such A_j induces a connected subtree of T_i (deleting its unique boundary edge separates exactly A_j from its complement). As A_j crosses S, that subtree contains a path from A_j∩S to A_j\S and therefore at least one edge of delta_T_i(S) internal to A_j. These internal edges are distinct for distinct fundamental A_j. If S itself is fundamental in T_i, none of these neighbors is fundamental there.

Hence, double-counting incidences of A_j with trees for which they are fundamental,

    h epsilon t <= sum_j p(A_j)
        <= sum_{i: |delta_T_i(S)|>=2} |delta_T_i(S)|
        = sum_i |delta_T_i(S)| − p(S)
        <= (2−2epsilon)t.

Thus every crossing neighborhood has inclusion-antichain width at most w=floor(2/epsilon−2). This replaces a maximum-degree bound, which the source correctly notes is unavailable in general. Long chains of crossing neighbors are harmless to the width estimate.

For the asserted probability-distribution generalization, replace each sum over trees divided by t by expectation. A nonfundamental cut contributes at least two, and each realization satisfies the same distinct-edge incidence bound. No integral packing or other edges are needed.

## 2. A coloring theorem for overlap graphs with locally bounded inclusion width

**Theorem.** Let F be any finite family of distinct nonempty subsets of a finite ground set, with overlap graph H. Suppose the inclusion poset on every open neighborhood N_H(S) has width at most an integer w>=1. Then

    chi(H) <= 2(w+1) w · 7(2w)^2 · binom(2w+1,2).

The proof uses breadth-first layers, local inclusion chains, and a bounded-width interval-support coloring.

### 2.1. Containment is monotone in BFS distance

Work in one connected component of H. Choose an inclusion-maximal member R of this component and let d(A) be its distance from R in H. We claim that if A is contained in B, with both members in this component, then d(B)<=d(A).

If B=R this is immediate. Otherwise R is not contained in B, by maximality and distinctness. Consider a shortest path R=A_0,A_1,...,A_k=A. Let i>=1 be the first index with A_i contained in B (equality allowed). Its predecessor A_(i−1) intersects B because it overlaps A_i; it is not contained in B by choice of i. Nor can it contain B, since it would then contain A_i, contradicting overlap. Thus A_(i−1) overlaps B, and d(B)<=i<=k, as claimed.

Edges join vertices in the same or consecutive BFS levels. It suffices to color each level with the same bounded number of colors and use two palettes according to parity of its level. Level zero needs just one color.

### 2.2. Maximal containers and chains of preceding neighbors

Fix level j>=1. Let M be the collection of its inclusion-maximal sets. These are pairwise incomparable. Each M in this collection overlaps at most w other members of the collection, because these neighbors form an inclusion-antichain in N_H(M). Greedily color the overlap graph of these maxima with w+1 colors. Assign every set A in level j to an arbitrary maximal container M_A in the level, allowing A=M_A. Distinct maxima with the same color are disjoint: they are incomparable and not adjacent. Hence no overlap edge joins sets assigned to distinct same-color maxima. It remains to color the cluster of sets assigned to a single maximal container M.

Every cluster member A has a predecessor P in level j−1 overlapping A, from a shortest path. As A is contained in M, P intersects M. P cannot contain M (or it would contain A). P cannot be contained in M either, since the BFS monotonicity would give j=d(M)<=d(P)=j−1. Therefore P overlaps M.

All possible such predecessors belong to N_H(M) and have inclusion width at most w. By Dilworth's theorem, partition the family of level-j−1 predecessors overlapping M into at most w inclusion chains. Assign each cluster member A to one chain containing a predecessor that overlaps A. The chains need not be disjoint as subsets of the ground set; only their member cuts are partitioned. Using w separate palettes for the assigned chains, we reduce to the following situation:

    P_1 strictly contained in P_2 strictly contained in ... strictly contained in P_m,

each P_i overlaps M, every A under consideration is contained in M and overlaps at least one P_i, and all A and P_i are members of F.

### 2.3. Interval supports along the predecessor chain

The P-chain partitions the ground set into ordered layers

    D_0=P_1,
    D_i=P_(i+1)\P_i for 1<=i<m,
    D_m=V\P_m.

For each A let l(A) and u(A) be the smallest and largest indices i for which A intersects D_i, and let I_A=[l(A),u(A)] be its closed real support interval. Every P_i has an element outside M and hence outside A. Thus A overlaps P_i exactly when it intersects both P_i and its complement, equivalently l(A)<i<=u(A). As every A overlaps a predecessor, I_A is nondegenerate: l(A)<u(A).

Two elementary properties will suffice:

1. If A is contained in B, then I_A is contained in I_B. If A intersects B, then I_A intersects I_B.
2. For every real x, the inclusion width of the family of A with x in I_A is at most 2w. Indeed, if x lies strictly between integers i−1 and i, every such A overlaps P_i, giving width <=w. At an integer i, every nondegenerate interval containing i either extends to its left (so A overlaps P_i, if i>=1) or to its right (so A overlaps P_(i+1), if i<m), or both. Any antichain is therefore the union of two sub-antichains of neighborhoods of widths at most w each. The end layers 0 and m have only one relevant neighborhood.

We will properly color the potentially larger graph J on these A's where A,B are adjacent if their intervals intersect and their underlying sets are incomparable. Property 1 ensures J contains all original overlap edges among the A's, even if some sets intersect only within a single layer.

### 2.4. Laminarize the supports using circle graphs

Consider the overlap graph O of the distinct support intervals: two intervals are adjacent when they have nonempty intersection and neither contains the other. It is a circle graph, including endpoints that coincide. To see the tie convention directly, order start endpoints before end endpoints at the same coordinate, order starts at the same coordinate by decreasing right endpoint, and ends at the same coordinate by decreasing left endpoint. Distinct intervals then have distinct ordered endpoints and the endpoint-interleaving criterion gives exactly O; coincident intervals have been grouped into one vertex of O. Put the ordered endpoints on a circle and connect each pair by its chord.

A clique of O consists of pairwise intersecting intervals, hence they all contain a common real point. Choose one underlying A for each interval in the clique. Incomparability of the intervals implies incomparability of the chosen A's by property 1, so property 2 bounds its size by 2w. By Davies–McCarty [2], O can be properly colored using at most 7(2w)^2 colors.

In one interval color class the distinct support intervals form a laminar family: any two are disjoint or nested. They form an inclusion forest (parent of an interval is its smallest strictly larger interval in the class, if any). Multiple A with the same support are attached to the same forest node. We now show how to color J on this class using binom(2w+1,2) colors.

### 2.5. Online chain partition on each branch

We first record the online chain partition lemma, in its dual form appropriate here. In an online presentation of a finite poset of width <=b in which each arriving element is minimal among the elements presented so far, the elements can be irrevocably assigned to at most binom(b+1,2) labeled chains, so that each label always forms a chain. This is the dual of Felsner's up-growing theorem [3]. For completeness, here is the elementary algorithm for the up-growing (new maximal) version; dualize the order to apply it.

Maintain b families C_1,...,C_b of chains, with at most i chains in C_i, and with the tops of the chains in each C_i forming an antichain. Chain labels remain fixed even when a whole chain changes family. Upon a new maximal element x, choose the smallest j for which C_j has fewer than j chains or some chain top in C_j is below x. Such a j exists: otherwise C_b has b incomparable tops all incomparable with x, violating the width bound. If no top in C_j is below x, start a new singleton chain there (there is capacity). Otherwise append x to one chain C whose top is below x. If x was above exactly that one top, the invariant survives. If x was above more than one top, j>=2; move the whole old family C_(j−1) together with C (now ending in x) to be the new family C_j, and take the other chains of the old C_j as the new family C_(j−1). By minimality of j, the old C_(j−1) has j−1 chains with tops all incomparable with x. The new C_j therefore has j chains with antichain tops; the new C_(j−1) has at most j−1 chains and retains an antichain of old tops. This restores all invariants and never reassigns an old element. There are at most 1+...+b chain labels in use. Choose deterministically among eligible chains (e.g. least label) and when starting a new chain (least unused label), so a fixed history has a fixed state.

Now process the inclusion forest of laminar support intervals from roots toward leaves. At each node, present its underlying sets A with that interval in a reverse inclusion linear extension (larger sets first). In the presentation along any root-to-node branch, every arriving set is minimal in the inclusion poset on sets already presented together with itself. For earlier sets at the same node this follows from the reverse inclusion order. For earlier sets at a strict ancestor node, the ancestor support is strictly larger than the arriving support; an earlier set cannot be contained in the arriving set, by property 1. Also all intervals in this branch contain every point of the smallest interval, so their underlying sets together have width at most 2w by property 2.

Run the dual online algorithm with b=2w along each branch. At a branching node, copy the algorithm state independently for each child, using the same global palette of binom(2w+1,2) labels. Already colored ancestors are unchanged. Whenever two intervals intersect in the laminar class they are equal or comparable, so their sets appear together on a common root-to-node history. If their sets are incomparable, their chain labels differ. Intervals in different branches are disjoint, and thus have no edge of J. This proves that the labels properly color J on one interval color class.

Combining interval colors and chain labels gives 7(2w)^2 binom(2w+1,2) colors for a cluster assigned to a predecessor chain. Combining the w predecessor-chain palettes, w+1 maximal-container palettes, and the two BFS parity palettes proves the theorem. Components of H are independent of each other and use the same palette. QED.

## 3. Application to the original conjecture

Section 1 supplies exactly the hypothesis of Section 2 for the rooted cut overlap graph. For epsilon<=1/2, its neighborhood inclusion width is bounded by the stated w; for epsilon>1/2 it is edgeless. Each proper color class is laminar. The explicit product bound depends only on epsilon. This establishes every positive epsilon, every positive integer t, and arbitrary finite multigraphs in the source statement, including equality at the cut-size threshold.

Unlike the source Lemma 3.8, this argument does not need a global minimum cut nearly as large as 2t, a polygon representation of near-minimum cuts, or bounded maximum cross-graph degree. The only use of geometry is a standard circle-graph coloring theorem applied to support intervals of a chain in an arbitrary set system.

## 4. Verification obligations and literature

The argument is analytic. No finite computation, numerical hypothesis, unproven thin-tree result, or claimed new priority for standard coloring theorems is used. It has not yet been formalized in Lean. In particular reviewers should independently check:

- the exact rooted-shore convention and positive-t domain;
- the packing double count, including exclusion of trees fundamental for S;
- BFS containment monotonicity and the predecessor-chain assignment;
- degenerate/tied interval endpoint handling and width at integer layer boundaries;
- the direction of the online order, persistence of chain labels when families move, and branch-state copying;
- full source fidelity and any earlier proof of the same original statement.

[1] Nathan Klein, Neil Olver, Zi Song Yeoh, *Removing Spanning Trees Better Than Nash-Williams*, arXiv:2612.02321v1, submitted 1 Dec 2026. Conjecture 1.2, §1; fundamental cuts and cross graph, §2; Lemma 3.8 and closing remarks of §3.3.2. https://arxiv.org/html/2612.02321v1

[2] James Davies and Rose McCarty, *Circle graphs are quadratically χ-bounded*, Bull. London Math. Soc. (2021), DOI 10.1112/blms.12447; arXiv:1905.11578, Theorem 1. https://arxiv.org/abs/1905.11578 . The cited bound is also explicitly invoked in [1, §3.3.1].

[3] Stefan Felsner, *On-line chain partitions of orders*, Theoretical Computer Science 175 (1997), 283–292; https://www.inf.fu-berlin.de/inst/pubs/tr-b-94-21.abstract.html . The elementary chain-family algorithm reproduced in §2.5 is the standard simplification of the up-growing theorem (as reported in the survey *On-line Chain Partitions of Orders: A Survey*). It is proved above rather than assumed.

[4] R. P. Dilworth, *A decomposition theorem for partially ordered sets*, Ann. Math. 51 (1950), 161–166.

A source and dated scoped-priority record is in [resources/source.md](../resources/source.md). Until independent A/B and final priority checks, this is a complete candidate, not an internally verified original-problem count increment.
