# A 72-cover cannot have an order-nine Hamming symmetry subgroup

Agent 49, 2026-11-30. **Restricted computational theorem with an analytic case; independent review and novelty assessment pending.** No improvement of the unrestricted 71–73 bracket is claimed.

## Statement

For every radius-one covering C of F_3^6 with |C|<=72, the order of its stabilizer in the Hamming isometry group S_3 wr S_6 is not divisible by 9. In particular it cannot be invariant under a cyclic order-nine isometry, a rank-two translation group, or any elementary abelian order-nine subgroup, including nonfree actions.

By Sylow theory, it suffices to exclude all order-nine subgroups; every group of order nine is cyclic or elementary abelian. In a Sylow 3-subgroup of the wreath product, symbol permutations are translations and coordinate permutations belong to the product of the two disjoint cyclic groups rotating triples. Every order-nine subgroup is conjugate into such a Sylow subgroup. All conjugacies below are Hamming isometries, so preserve covering and cardinality. We need only a complete list of representatives, not proof that all listed representatives are pairwise inequivalent.

## Classification

**Cyclic (6 types).** A generator has permutation part one or two disjoint 3-cycles. On a 3-cycle, conjugation by a translation removes the shift vector except for its cycle sum, placed in one coordinate. At least one cycle sum is nonzero for order nine, and a uniform sign change on that triple makes it 1. Fixed-coordinate shifts are normalized to 0 or 1 and sorted. Thus with one 3-cycle there are four types (0..3 shifted fixed coordinates); with two 3-cycles there are two types (one or both twisted). Cubing translates at least one triple nontrivially, so all orbits have size nine. See [order9.cpp](order9.cpp).

**Elementary abelian, projection rank zero (20 types).** These are exactly the rank-two translations already excluded in [rank2-exclusion.md](rank2-exclusion.md).

**Elementary abelian, projection rank one.** The kernel is spanned by a nonzero translation t fixed by the generating coordinate permutation. Choose a complementary generator g of order 3. Its shift on every permuted triple has sum zero (from g^3=1), hence can be conjugated away by a translation. There are two projection patterns:

* One triple cycle. Write t=(c,c,c,u), g=(cycle,f) with fixed-coordinate shift f in F_3^3. Normalize c to 0 or 1 by a uniform sign on the triple, and u=(1^w,0^(3-w)) by fixed-coordinate signs and permutations, excluding c=w=0. The action is free exactly if f is not in span(u): for any nontrivial permutation element g^k t^l, k≠0, its shift on the cycled triple sums to zero and it has a fixed point exactly when k f+l u=0 on fixed coordinates. Nonzero translations themselves have no fixed point.
  * For f outside span(u), permutations within supp(u), replacement g by g t^l (followed by conjugating its triple shift away), and g inversion followed by reversing its coordinate cycle permit arbitrary affine relabeling of the three f-values on supp(u). On the complement, normalize signs and sort f to 0/1. For w=0 there are three choices (f weight 1,2,3 and c=1); w=1 gives two choices per c; w=2 gives three choices per c; w=3 gives two choices per c. Total 17 free types; [free9.cpp](free9.cpp) enumerates the canonical representatives.
  * For f in span(u), replace g by g t^l to take f=0 and conjugate its triple shift away. Seven types (c,w)≠(0,0).
* Two triple cycles. Normalize the orientations of the cycles, t=(c,c,c,d,d,d), each c,d in {0,1}, not both zero. Swapping blocks yields (1,0),(1,1). All such actions are nonfree (g fixes constant triples).

**Elementary abelian, projection rank two (3 types).** The projection is an isomorphism onto the two disjoint 3-cycles. Choose g,h projecting onto the first and second triple cycles respectively. Normalize their shifts on their own triples to zero. Commutativity implies (I-rho)v_g=(I-pi)v_h, with the two sides supported on disjoint triples; both vanish. Thus g translates the other triple uniformly by b, and h translates the first uniformly by a. Uniform signs on each triple and swapping triples give (a,b)=(0,0),(1,0),(1,1). All are nonfree because the element gh with two permuted triples has order 3 and a fixed point.

There are 55 listed types in total: 6+20+17+7+2+3. The last three nonfree families have 12 types enumerated by [weighted9.cpp](weighted9.cpp).

## Exact orbit reduction and search

An invariant code is a union of orbits. A radius-one ball centered at one orbit representative meets precisely the target orbits covered by that whole center orbit: applying the group action transports each covered representative to every point of its orbit. The quotient adjacency is symmetric because Hamming distance is symmetric. Thus each orbit is a vertex, adjacent to all orbit labels obtained by a single-coordinate change of a representative, including itself. Selecting center orbits costs their original cardinalities, and all target orbits must be covered. In the free cases there are 81 vertices and budget 8 orbits. In mixed cases there are 85–135 vertices, weights 1,3,9 and original cardinality budget 72.

The programs enumerate all orbit members and assert the expected partition structure and symmetric incidence. At each recursive search state, choose an uncovered pivot, branch on all available orbit centers covering it, and remove earlier pivot choices in later branches. Every feasible solution contains one of these centers; its first pivot choice determines an explored branch. The unweighted pruning uses the sum of the k largest marginal cover sizes and disjoint sets of covering choices (as in the rank-two note). The weighted version uses the following exact necessary bounds:
* Total missing original cardinality <=13 times remaining cost; any orbit of size s covers at most 13s original words.
* For uncovered pivots with pairwise disjoint available-center sets, sum their minimum available center costs.
* Within each cost class 1,3,9, sort marginal covered original cardinalities. For each possible number of centers of each cost, sum their largest marginal cardinalities; the maximum over budget-feasible counts is an upper bound on covered cardinality.
* Integer dual weights: start with weight |O| for each missing target orbit O and capacity 13|P| for each available center orbit P. Each center's total initial weight is at most its capacity. Greedily increase a target weight by the smallest residual capacity of its available centers, subtracting the increment from those capacities. The weights remain nonnegative and feasible. Every extension of cost <=k covers all missing targets, so total target weight <=13k. Repeat three independent target orders; any violation proves infeasibility.

All pruning uses exact integers, and no floating-point solver verdict is used. The node cap explicitly marks unfinished searches; a result with cutoff=1 is not evidence of infeasibility.

## Analytic exclusion of nonfree type 3 (one rotated triple and its diagonal translation)

For the first triple, the group generated by rotation and diagonal translation has five orbits. Three size-three orbits consist of the constant triples and the two directed arithmetic progressions (the sum-zero triples). Two size-nine orbits consist of the triples with sum 1 or 2: rotation and translation act freely there. A coordinate change moves between different sums. The quotient on these five vertices is K_{3,2} plus an edge joining the two large vertices, with closed neighborhoods including self. The full quotient is the Cartesian product with H(3,3) on the unchanged triple.

Divide all orbit costs by three. Let B1,B2 be the sets of positions in H(3,3) where a large-layer center is selected, B their union, t=|B1|+|B2|, b=|B|. Let S1,S2,S3 be the selected positions in the three small layers, s their total size. Budget s+3t<=24. Each small layer must cover every position outside B via its own centers' closed Hamming balls of size 7. Thus s>=3 ceil((27-b)/7)>=3 ceil((27-t)/7). This contradicts s<=24-3t for t=5,6,7,8, and t>8 violates budget directly.

Let U be the union of all selected positions in any layer. Then |U|<=s+t<=24-2t, so at least 3+2t positions have no center in any layer. At each such position, both large layers must be covered by their own neighboring centers. Each large center covers at most six positions outside U in its layer. Consequently 6 min(|B1|,|B2|)>=3+2t, ruling out t=0,1,2,3.

The sole remaining case is t=4, necessarily |B1|=|B2|=2 and s<=12. At least 11 positions outside U must be in both N[B1] and N[B2]. If B1=B2, then |U|<=s+2<=14, so at least 13 such positions are needed, but two large centers cover at most 12 exterior positions per layer.

If B1 and B2 are disjoint, any common exterior neighbor lies in the intersection of radius-one balls around some cross-pair. For distinct Hamming words, such an intersection outside B has size at most 2: distance one gives a three-point line including both centers, distance two gives two points, larger distances none. Four cross-pairs thus yield at most 8 exterior neighbors. If B1,B2 share exactly one center, that center's ball contributes at most 6 exterior positions, and the intersection of balls around the two other centers contributes at most 2. Again there are at most 8. Both contradict the required 11. This completes the analytic case.

## Execution summary

GCC 14.2.0, compile each with `g++ -O3 -std=c++17 source.cpp -o search`. Run order9 and free9 with no arguments; run weighted9 separately with each index 0..11 except 3 and node cap 1000000. Type 3 is the analytic case above (weighted enumeration capped at 500000 without completion).

| Family | Exact completed types | Total nodes | Result |
|---|---:|---:|---|
| Rank-two translations (earlier) | 20 |269348|Excluded|
| Cyclic order nine |6|518300|Excluded|
| Nontranslation free elementary abelian |17|960551|Excluded|
| Nonfree elementary abelian |11|457167|Excluded|
| Nonfree type 3 |1|analytic|Excluded|

The [execution log](order9-results.log) lists every new type. The restricted theorem leaves open the possibility of trivial or order-three 3-Sylow stabilizers, and all unrestricted 71- or 72-word candidates. Its novelty relative to earlier symmetry studies remains unestablished.
