# Sharp large-epsilon laminar partition bound

**Agent 15, 3 December 2026. Companion theorem to the complete Conjecture 1.2 candidate. Independent review pending.**

For 0<epsilon<=1, let L(epsilon) be the smallest positive integer such that every finite undirected multigraph G with t>=1 edge-disjoint spanning trees has its nontrivial cuts of size at most (2−epsilon)t partitionable into L(epsilon) rooted laminar classes. The same results below hold in the stronger setting of a distribution over spanning trees with expected crossing count at most 2−epsilon for each cut in a designated family.

**Theorem.** The following values are exact:
- L(epsilon)=1 for 1/2<epsilon<=1.
- L(epsilon)=2 for 2/5<epsilon<=1/2.
- L(epsilon)=3 for 1/3<epsilon<=2/5.

In fact for every epsilon>1/3 the cross graph has components that are either bipartite or are isolated chordless pentagons (entire connected components isomorphic to C5). For epsilon>2/5 the latter cannot occur. This is stronger than the polynomial upper bound in the [main proof](local-width-coloring-agent15.md).

## 1. Atom bound for a subfamily

View each cut as an unordered nontrivial split of V. Choose either side for each of k distinct cuts S_1,...,S_k. Each vertex of G has a membership signature in {0,1}^k. Let a be the number of distinct signatures (nonempty atoms). Contracting equal-signature classes in any spanning tree gives a connected quotient multigraph on a vertices. Each inter-atom edge contributes at least one to the sum of the k cut loads, since the endpoints differ in at least one membership bit. Thus

    a−1 <= sum_{i=1}^k |delta_T(S_i)|.

Average over the t packed trees, or over the given probability distribution. In the packing case its average cut loads are at most the graph cut sizes divided by t. We obtain

    a <= 1 + k(2−epsilon).

In particular, when epsilon>1/3, **any three cuts have at most five nonempty atoms**. Also the cross graph is triangle-free: each eligible cut is fundamental (crossed by exactly one tree edge) with probability at least epsilon, and crossing cuts cannot both be fundamental in one tree. Three pairwise-crossing cuts would require 3epsilon<=1.

## 2. Canonical orientation of an induced hole

Suppose m>=5 distinct cuts form an induced cycle C_m in the cross graph, labeled by Z/mZ. For each cut S_i, all nonneighbors (other than itself) form a connected path in the induced cross graph. For a compatible pair of distinct nontrivial unordered splits, exactly one of their four intersections is empty. Accordingly one uniquely determined side of the second split lies in one uniquely determined side of the first.

Fix split i. If two of its nonneighbors j,k cross each other, their localized sides relative to i cannot lie on opposite sides of split i, for they would be disjoint, contradicting crossing. By connectivity of the path of nonneighbors, all those localized sides lie on the same side of split i. Choose for A_i the **opposite** side. Applying this independently for all i, every nonadjacent pair A_i,A_j is disjoint: the chosen sides are precisely the unique empty quadrant of that pair. Each adjacent pair crosses.

Hence every vertex is in at most two A_i, and when in two, they are consecutive. The m pair atoms

    Q_i = A_i intersect A_{i+1}

are all nonempty and pairwise disjoint. The only other possible atoms are singleton atoms R_i (membership in A_i alone) and an outside atom Z (membership in none).

Suppose epsilon>1/3. If R_i is nonempty, use the three cuts A_{i−1},A_i,A_{i+1}. Their projections contain the following six distinct signatures, from the indicated atoms:
- 100 from Q_{i−2};
- 110 from Q_{i−1};
- 011 from Q_i;
- 001 from Q_{i+1};
- 010 from R_i;
- 000 from a Q_j disjoint in indices from the three cuts (exists for every m>=5, including m=5).

This violates the three-cut atom bound. So no R_i exists.

If Z is nonempty, there are m+1 distinct atoms, each either a pair signature or zero. Distinct such signatures differ in at least two coordinates. In any spanning tree at least m inter-atom edges are necessary, each contributing at least two to the sum of the m cut loads. The total is at least 2m, contradicting expected total at most (2−epsilon)m. Thus Z is also empty.

We have proved the canonical partition:

    V = disjoint union of Q_0,...,Q_(m−1),
    A_i = Q_(i−1) union Q_i.

Each tree has at least m−1 inter-atom edges, each differing in at least two coordinates, so sum cut loads >=2(m−1). Consequently epsilon<=2/m. With epsilon>1/3 this forces m=5, and epsilon<=2/5. In particular there are no induced cycles of length >=6 throughout this range.

## 3. Every pentagon is an entire component

Assume epsilon>1/3 and fix an induced C5. By section 2 the five Q_i partition V and the cycle cuts are A_i=Q_(i−1) union Q_i.

Consider any other eligible cut U, choose either shore, and call a block Q_i partial if both U intersect Q_i and Q_i minus U are nonempty. For adjacent cycle cuts A_j,A_(j+1), the four nonempty quadrants are Q_(j−1), Q_j, Q_(j+1), and Q_(j+2) union Q_(j+3). Adding U to these two cuts increases the number of atoms from 4 by exactly the number of quadrants split by U. Since there can be at most five atoms for the triple, at most one quadrant can be split.

Any two distinct blocks Q_i,Q_k are included together among three cyclically consecutive blocks, hence among the three singleton quadrants for some adjacent pair of cycle cuts. They cannot both be partial. So U has at most one partial block.

If Q_i is the unique partial block, apply the preceding restriction to j=i−1,i,i+1. In each case Q_i is a split singleton quadrant, so the double-block quadrant is not split. This forces equal membership states of Q_(i+1) and Q_(i+2), of Q_(i+2) and Q_(i+3), and of Q_(i+3) and Q_(i+4). Thus the four nonpartial blocks are all entirely inside U or all entirely outside U. Replacing U by its complement if necessary, U is contained in Q_i. It is compatible with every cycle cut.

If no block is partial, U is a union of whole blocks. Orient to use at most two of the five blocks. A one-block cut is compatible with all cycle cuts. A two-block cut using consecutive blocks is one of the original cycle cuts. If two nonconsecutive blocks Q_i,Q_k are selected, the cut crosses both A_i and A_(i+1): each of those two cycle cuts contains Q_i and one other block not in U, while Q_k is outside it, and the fourth quadrant is nonempty. Since A_i and A_(i+1) themselves cross, this creates a triangle, impossible by section 1.

All other eligible cuts are therefore compatible with all five cycle cuts. Every induced C5 is an isolated component.

Since any graph with an odd cycle has an induced odd cycle of minimum length, a component with no induced C5 is bipartite (triangles and induced cycles >=6 are excluded). This proves the claimed upper bounds for epsilon>1/3. For epsilon>1/2, the pairwise fundamental-probability argument already gives a laminar family.

## 4. Sharp examples and general lower bound

For m>=4, let G consist of a cycle of m vertices with m−1 parallel copies of every cycle edge. Pack t=m spanning trees by deleting a different cycle edge in each of the m ordinary spanning paths, allocating distinct copies to those paths which use each edge. Every two-edge-boundary contiguous-arc cut has size 2(m−1)=(2−2/m)t, hence is eligible whenever epsilon<=2/m.

For m=4 the two alternating pair splits cross, requiring at least two classes. For m=5 the five cuts with shores of two consecutive vertices form an induced C5, requiring three classes. These examples prove equality in the asserted ranges. A one-edge graph gives a nonempty laminar family at epsilon<=1.

More generally, all arc splits of the m-cycle correspond to chords between the m boundary-edge positions of a convex polygon. Two splits cross exactly when their chords cross in their interiors. Among the m(m−3)/2 diagonals, one laminar class has at most m−3 (a set of noncrossing diagonals extends to a triangulation). Therefore

    L(epsilon) >= ceil(floor(2/epsilon)/2)  for 0<epsilon<=1/2.

This proves a lower bound of order epsilon^(-1), and at epsilon=2/(2k+1) with k>=2 exceeds the general clique bound floor(1/epsilon)=k.

## 5. Exact equality structure at epsilon=2/5

For an induced C5, each tree's sum of the five cut loads is >=8. At epsilon=2/5 their sum in the entire graph is <=8t, so every packed tree attains equality and no edge outside the packing joins different Q blocks. Each tree has precisely four interblock edges, each of Hamming length two; such edges join consecutive Q blocks, since nonadjacent Q signatures are disjoint pairs. They form a spanning path of the five-cycle, and each T[Q_i] is connected, because its internal forest has |Q_i|−1 edges (sum over blocks equals |V|−5).

Let p_i be the fraction of these paths omitting the edge from Q_(i−1) to Q_i. Each cut A_i is crossed once exactly when one of the two neighboring omitted positions occurs. Its expected load is exactly 8/5, so p_(i−1)+p_(i+1)=2/5 (cyclic indices). Subtracting these equations gives period four for p_i, which with period five makes them equal. Thus p_i=1/5, t is divisible by five, and every consecutive pair of blocks is joined by exactly 4t/5 graph edges. There are no other interblock edges, and each block has t edge-disjoint internal spanning trees.

This rigidity concerns the original integral packing and actual graph; in the distribution variant it gives the same equal probabilities and within-block connectedness almost surely, not integral multiplicities or restrictions on unused edges.

## 6. The strict 1/3 threshold is essential for the hole theorem

For any m=3r>=6, construct signature vertices Q_i (i modulo m) with membership {i,i+1}; singleton vertices R_i for indices i divisible by 3 (membership {i}); and a hub Z of membership empty. Let A_i be the set of vertices whose membership contains i. Their cross graph is C_m: nonconsecutive cuts are disjoint, consecutive cuts share Q_i and have nonempty exclusive parts and the hub outside.

Use the following spanning trees on these vertices. Connect Z to each R_i, and each R_i to Q_(i−1) and Q_i. Every remaining isolated pair vertex Q_(i+1) (between the two missing singleton indices i+1,i+2) is attached to one of Q_i, Q_(i+2), or Z. Take a distribution choosing each of these three options with probability 1/3 (independently, or choose one common option uniformly for all isolated vertices). Each tree is connected and acyclic. A selected singleton cut A_i has expected boundary 1+1/3+1/3=5/3. A missing singleton cut has one forced boundary edge from its adjacent R and its isolated pair contributes a further edge except in one of the three choices, also expected 5/3.

Three trees, one for each common attachment option, can be packed edge-disjointly in the multigraph formed as the union of separate copies of their edges. Hence at epsilon=1/3 induced holes of unbounded length (including odd lengths) really are possible. No bound of 3 on L(1/3) is claimed here.

## 7. Improved asymptotic upper bound

In the [main proof](local-width-coloring-agent15.md), replace the quadratic circle-graph color bound 7 omega^2 in section 2.4 by Davies's stronger bound

    chi <= 2 omega log_2(omega) + 2 omega log_2(log_2(omega)) + 10 omega

for omega>=2 (the edgeless case is trivial). Reference: J. Davies, *Improved bounds for colouring circle graphs*, Proc. Amer. Math. Soc. 150 (2022), 5121–5135, DOI 10.1090/proc/16044, arXiv:2107.03585. All other steps are unchanged. This improves the general upper bound to O(epsilon^(-5) log(1/epsilon)). The exact large-epsilon theorem above uses no circle-graph theorem.

**Status:** All proofs in this note are analytic. Independent review and scoped novelty remain pending; these companion results do not increment the verified problem count.
