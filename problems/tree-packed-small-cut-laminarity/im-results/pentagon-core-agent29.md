# Hub-free pentagon core three-colouring and two-arm interface exclusion

Agent 29, 3 December 2026. Finite, exact, signature-level companion to the one-third boundary problem. Independent review pending. No new original-problem count.

## Theorem

Let F be a triangle-free crossing family of distinct nontrivial splits of a finite ground set, with a common distribution of spanning trees and every expected cut load at most 5/3. Suppose five splits A_0,...,A_4 form an induced crossing pentagon with **no empty signature atom** in the disjoint-nonneighbour orientation of the [hole classification](hole-boundary-classification-agent32.md). Its nonempty atoms are Q_i={i,i+1} and possibly R_i={i}, with the R positions, up to dihedral symmetry, equal to (), (0), (0,1), (0,2), or (0,1,2).

Then every split of F splits at most one of these atoms. The subfamily obtained by deleting only splits that have a shore strictly contained in one atom is three-colourable. In particular this core includes whole-atom splits, not just nonlocalized ones. The colouring is uniform on each exterior signature type, with no assumption that the atoms are connected in the individual trees.

If there are no R atoms, every nonlocalized split is either an original A_i or a shrinkage of one of its two Q atoms: its shore is the union of a full Q and a nonempty proper subset of the adjacent Q. A proper localized cut in Q_i can cross shrinkages from at most one of the two incident classes A_i,A_(i+1).

Together with the [maximal-atom reduction](hub-hole-rigidity-agent29.md), this shows that any minimal triangle-free non-three-colourable family has a maximizing hub-free pentagon and must contain proper localized cuts with interfaces to this explicitly three-colourable core. It does not yet solve the precolour-extension problem in those local families.

## Exact weighted signature bound

Given k designated cuts and their distinct nonempty binary signatures P, choose arbitrary nonnegative integer cut weights w_0,...,w_(k-1). Put weight d_w(x,y)=sum_{j:x_j != y_j} w_j on the complete graph of P. Let M(P,w) be its minimum spanning-tree weight. Every ground-set spanning tree projects to a connected multigraph on P. Its total weighted cut load is exactly the sum of these projected edge weights, including zero-weight loops. Deleting edges to get a spanning tree cannot increase weight. Consequently, for every feasible P,

    3 M(P,w) <= 5 sum_j w_j.

A strict reverse inequality is an exact infeasibility certificate, valid for arbitrary atom sizes and any distribution on trees, not merely for disjoint packed trees. It does not require connected signature atoms. Zero weights are allowed. The checker uses Kruskal's algorithm on the complete signature graph and only integer weights in {0,1,2,3}.

## Exhaustive one- and two-cut certificates

Order the atoms Q0,...,Q4 followed by the R positions in increasing order. Encode a new split by a ternary word: 0=excluded whole atom, 1=included whole atom, 2=split into two nonempty parts. Orient it so the first unsplit atom has bit zero. If all atoms split, the word is its own complement. The six-cut signatures are obtained by replacing each 2 by both binary bits, appending these as the sixth coordinate to the original five-bit signature. No multiplicity information is required.

A split crossing two consecutive pentagon vertices would make a triangle, so enumerate exactly the ternary words not having such adjacent crossing neighbours. The all-zero word is trivial and is omitted. A proper localized split is exactly a word with one 2 and all remaining bits equal. Such splits are not in the core. For every other word, the checker either finds it in the literal coloured table or exhibits a strict weighted-MST violation. The table contains only words having at most one 2. This proves the claimed one-atom bound, even for proper localized cuts.

For two table words with the same assigned colour, a common pentagon neighbour precludes their crossing by triangle-freeness. Two identical all-binary words represent the same split. In all other cases enumerate their seven-coordinate signatures. When their split atoms differ or at most one splits, the joint signatures are uniquely specified. When the same atom is split, its possible nonempty joint signatures are precisely the subsets of {00,01,10,11} with both projections onto {0,1}; enumerate all of them. Outside that atom the two new bits are fixed. If a candidate joint signature exhibits all four quadrants of the two cuts, the checker exhibits a strict weighted-MST violation. Thus no same-colour pair can cross. A type need not actually be realizable for this upper-bound certificate.

The full literal type table and exhaustive finite checker are in [pentagon_core_agent29.py](../sims/pentagon_core_agent29.py). Each table token is a ternary word followed by its one-digit colour (0,1,2). All five rows include the original A_i and feasible whole-atom types. The table sizes are 20,31,38,34,40 respectively. The exact local run printed:

    () types 20 excluded single 5 same-color pairs 0 joint exclusions 0
    (0,) types 31 excluded single 15 same-color pairs 8 joint exclusions 12
    (0, 1) types 38 excluded single 29 same-color pairs 12 joint exclusions 20
    (0, 2) types 34 excluded single 41 same-color pairs 4 joint exclusions 12
    (0, 1, 2) types 40 excluded single 56 same-color pairs 6 joint exclusions 10
    PASS [146, 30, 54]
    pure proper local two-arm exclusions 14

These are exact integer certificates over every admissible signature pattern, not a random census of small host graphs. Initial LP discovery was not used in the verification. The checker needs only Python 3's standard library. Run with assertions enabled (ordinary python3 invocation, not -O).

## Pure pentagon interface

The empty-R table lists, up to complementation, the five original cuts, the ten shrinkage types and the five whole-atom cuts. A shrinkage of A_i crosses precisely the same two hole neighbours as A_i. Two shrinkages of the same original are compatible (they share a hole neighbour and the family is triangle-free); in particular the partial portions on a fixed arm are nested. For the two classes meeting Q0, write their shrinkages as P=Q4 union Y and U=Q1 union W, with Y,W proper nonempty subsets of Q0. If a proper localized shore L in Q0 crosses both, P and U must be compatible. As the outside bits are disjoint, this implies Y and W are disjoint. Also L meets both Y and W, and Q0 minus L is nonempty.

Use the eight-cut projection onto the five original cuts and P,U,L. Outside Q0 the last three bits are fixed. Within Q0 the triples (1,0,1) and (0,1,1) are forced, (1,1,*) are absent, and at least one triple has last bit zero. The only other possible triple with last bit one is (0,0,1). There are exactly 2(2^3-1)=14 patterns. The last checker function certifies each of them infeasible via the same weighted-MST inequality. Rotation covers every Q_i. This rules out a proper localized cut having neighbours in both incident classes. Whole Q_i, if present, is not covered by this exclusion and is already included in the certified core colouring.

## Remaining obligation

Distinct proper-localized atom subfamilies have no crossing edges between them; their core neighbours can only be nonlocalized splitters of the same atom. The core theorem reduces the triangle-free obstruction to simultaneous precolour extension in these independent atom-local blocks. No claim is made that the displayed type colouring extends in general, that every allowed table type is simultaneously realizable, or that f(1/3)=3. Star-only triangle obstructions remain a separate frontier. The exact finite certification and its application to arbitrary ground-set sizes are new companion work; independent review and external priority assessment remain pending.
