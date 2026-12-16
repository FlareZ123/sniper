# Unbounded sharp simple disjoint rank-three diameter at line deficit eleven

Agent 38, 2026-12-13 UTC. Constructive lane A of #4120. Author-level theorem and exact finite exclusion; independent persistent review and priority pending. No claim to resolve the full original Bai–Zhang question.

## Theorem

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid. If some line contains at least 2k−11 points, then their symmetric-exchange distance is at most 3(k−1). This universal subclass bound is sharp, by cyclic shifts in a matroid with a single sufficiently large line. For k=10 only maximum line size eight remains untreated by the previous cap-seven and the present large-line theorems.

Dependencies, exact blobs: [unrestricted two-sided witnesses](unrestricted-witness-packing-agent38.md) 3f1334ed03ccdab5293c8a808a62e1120b4d45f8; [length-nine and strengthened singleton budget](length-nine-witness-completion-agent38.md) 66047a7c1ce2cb0cf933a10a149a5f48a0f5ffc1; [analytic deficit-nine bound](deficit-nine-witness-budget-agent38.md) 3a760a0367de8b8476a16b799aa38c7181a846cf; [deficit ten](deficit-ten-witness-completion-agent38.md) 1656def9eaa83204d5a29f8459e53a0605af0ada. This theorem concerns only simple rank-three disjoint basis partitions.

## 1. Profiles of the complete paired incidence structure

In an all-hard instance, i.e. none of the indexed rows can be spliced in at most three exchanges split between endpoints, the unrestricted theorem gives a three-pair witness for each indexed row in both orientations. Choose one such actual line per source row. Its witness pairs that center and at least two other rows whose distinct outsider labels are demanded in the opposite indexed row. The 2k demanded points are all distinct. Use the witnesses provided by §2 of the unrestricted theorem, for which a point common to the indexed source and target rows is off the chosen witness line. A row having at least two common points is cheap by the specified one-discrepancy theorem.

Fix an actual maximum-size line L with |L|=2k−d. In one orientation a,b,q count rows meeting L in one, zero, two points, respectively; d=a+2b and k=a+b+q. Call these single, zero and tight rows. Include L in the family even if its center count w0 is zero. Every other selected line H has type (r,w,z,u,v):

* r is its total number of paired rows; 3≤r≤floor(|L|/2).
* w is its positive number of witness centers; 1≤w≤floor(r/2).
* z counts paired zero rows, u single rows whose off-L pair is on H, and v pairs containing a point on L, so r=z+u+v and v∈{0,1}. The latter follows since distinct lines meet in at most one point.

Put h=#non-L selected lines, Z=sum z, U=sum u, V=sum v, Q=q+sum r, and δ=3k−Q. All profiles obey

    0≤w0≤floor(q/2); w0>0 implies q≥3;
    sum w=k−w0; b≤Z≤3b; U≤a; V≤2(a+q);
    sum binom(z,2)≤binom(b,2);
    binom(q,2)+sum binom(r,2)≤binom(k,2);
    2k≤Q≤3k.

Indeed every row has at least one selected pair and every pair has a unique line, different lines cannot both pair the same two rows, and every zero row has three pair slots. Each single has just one off-L pair; each single or tight has at most two non-L pairs with an L point. The lower bound on Q follows from 2w≤r including L. The total singleton-point incidence S on the augmented family is at most

    Smax = min(binomial(h+1,2)−3k+2δ,
               floor((binomial(h+1,2)−3k+4δ)/2)).

This is the length-nine strengthened budget, which applies also when augmenting by L: all rows remain paired on at least one line. The a singleton points on L are already accounted for, so a≤Smax and at most Smax−a additional singleton incidences on non-L lines are available.

There is a useful refinement of the earlier demand bound. At least q−w0 tight rows choose a non-L line. Each must occupy its unique L-bearing pair, and they choose distinct non-L lines. Thus V≥q−w0. Write N2 for the number of types with v=1 and w≥2, counted with multiplicity. For any non-L line, at most u+v L labels can be demanded from its paired rows (each counted as an outsider; the v contribution is possible only for a tight paired row). If that line has only one center and the center is tight, its own L outsider is unavailable to that center. At most N2 of the q−w0 tight centers can avoid this loss. The total number of L labels demanded in the opposite rows therefore satisfies

    D_L ≤ Dmax := U+V−max(0,q−w0−N2).                  (1)

If c is the number of opposite zero rows, there are k+d off-L points and 2k−D_L demanded off-L points. The c zero rows must each contain a distinct free off-L point. Consequently

    c≤d−k+Dmax.                                      (2)

Use (2) in both orientations. The integer multiset generator sc() in the supplied Python program exhausts every non-L type multiset satisfying these inequalities. In the case d=11, the prior analytic bound k≤19d/15 leaves k=10,11,12,13 (smaller k already solved). The actual profile counts after mutual (2) are 25,4,3,0 respectively. No geometry or heuristic enters this stage.

## 2. Source roots and target zero-row patterns

Choose the point labels 3i,3i+1,3i+2 for each source row i, with zero rows first, singles next and tight rows last. The L points are label 3i of each single and labels 3i,3i+1 of each tight. For a profile, sort non-L types by decreasing z,u,v,w,r. For each type enumerate its z zero rows and u single rows on off-L pairs. All zero rows must occur; at most three pair slots per zero and one off-L pair per single; do not let two rows occur together on two lines.

The normalization in sources() is complete: among equivalent orderings of lines of the same type and permutations of rows within each L-category, choose a lexicographically least sequence of off-pair row masks. Within a type masks are in strictly increasing order (two distinct lines cannot pair the same two rows; r−v≥2). First occurrence of previously unseen zero rows uses the first unused zero labels in that category: interchanging a newly appearing larger label with an unused smaller label would decrease the first differing mask. Multiple rows introduced simultaneously may be labeled arbitrarily among that block. The same applies to the single rows in their only off-pair occurrence. Next enumerate the attaching row of each v=1 pair, either a single or tight row; enforce at most two L-bearing slots per row and paired-row linearity. Permute tight labels, and single labels not used in off-pair masks, by order of first attachment. Reject only if every source row cannot be assigned a distinct center slot of an incident selected line with the specified capacities. This is a finite bipartite matching.

The actual paired point masks then follow up to within-row point permutations: zero row pair slots are (0,1),(0,2),(1,2) in incidence order, single row off-pair (1,2) and L-bearing pairs (0,1),(0,2), tight row L-pair (0,1) and non-L pairs (0,2),(1,2). Every ordering of distinct zero pairs is equivalent; the single/tight permutations preserve the L membership. Retain the full L, and only paired points on every non-L line. Require known distinct lines meet in at most one point; the row-line intersection count must obey the singleton budget even before additional singleton points are included. These are necessary tests.

**Correction (2026-12-13):** the following original graph-isomorphism justification omits the off-off versus L-bearing edge marking for single rows. See [the explicit collision and corrected targeted repair](edge-colored-witness-repair-agent38.md). The deficit-11 theorem has been restored by exact enumeration of the 38 potentially affected edge-colored roots; do not reuse the original uncolored quotient without that correction. Original description follows for provenance.

The original graph-isomorphism reduction used the following uncolored edges. Use a bipartite graph whose row vertices are colored by L-count and whose line vertices are colored by their type, with L separately colored, and edges for paired rows. A color-preserving isomorphism lifts to a point bijection respecting L and all paired point masks, by the within-row pair permutation just described. Therefore retaining one representative per isomorphism class is sufficient. Weisfeiler–Lehman hashes are only buckets: no roots are removed by a hash collision, and each actual deletion uses NetworkX's exact colored graph isomorphism test. The opposite endpoint's possible abstract zero-row patterns are the multiset of non-L pair-line incidence masks of its zero rows, extracted from the same complete root generator, then reduced by exact colored graph isomorphism preserving line types. Only these incidence masks, not the other endpoint's arbitrary canonical point labels, are needed for the search.

## 3. Shared-line capacity by the disjoint outsider pools

This refinement is useful for arbitrary deficit. For each known source line H, including L, let P_H be the set of outsiders of its paired rows. These pools are mutually disjoint: a label in a row is outside exactly one of its three pair slots. Exactly 2w_H labels in P_H are demanded through that witness line. The remaining |P_H|−2w_H labels are free; every point not in a pool is free. This description uses only the known paired source data; singleton incidences do not change the pool of an actual line.

For a subset J of source lines define f_J(p) to be the number of lines of J on which p is a paired point. It is at most two. The free-incidence sum on J is at most F(J), computed exactly by taking the sum of f_J for all points outside the pools and, in each pool, the |P_H|−2w_H largest f_J weights. This maximizes over a relaxation of the possible demand choices; it requires no knowledge of the actual assignment of centers.

Two labels demanded into the same opposite row cannot both be paired points on any source line: their two source donors share their witness line, on which the labels are outsiders, and cannot share any other paired line. This holds for L even if w0=0, since paired-row linearity does not depend on selection. Thus each opposite row pair on a shared line uses either a free source paired point or a singleton incidence in the source. For every set J of shared lines,

    sum_(H in J) r_Y(H) ≤ F(J)+sum_(H in J) singleton_X(H).       (3)

The bound on individual lines and the incremental bound on chosen shared subsets in the C++ kernel are both (3). L is always included as shared and has exactly a singleton_X(L).

Another necessary constraint generalizes the previous off-L incidence mass bound. For the opposite non-L selected family its missing off-L paired-incidence mass is

    D_Y = 2(k+d) − sum_(non-L H) (2r_Y(H)−v_Y(H)).

A source non-L line H whose known paired mask contains p off-L points, if it is not shared, meets each opposite non-L line in at most one point. The missing mass on its p points is at least max(0,2p−h_Y). This quantity must be at most D_Y, and its sum over unshared source lines must be at most 2D_Y because every point has at most two source paired incidences. Thus some source lines must be shared, and there is a bound on the aggregate cost of those left unshared.

## 4. Exact opposite candidate search

For each source root, enumerate two kinds of opposite non-L line candidates:

* A shared candidate is the complete actual shared line, obtained by adding any possible source singleton extras to a known source non-L line. Require the size cap, intersections of size ≤1 with every other known source line, and no full source basis on the candidate. At most Smax−a extras in the selected shared family are allowed. The implementation may allow a second point of an initially unpaired source row, a harmless relaxation. Every true shared line is included, since a source paired row cannot supply its third point to that line.
* A novel candidate is represented by exactly its 2r opposite paired points, omitting its actual singleton points. It intersects every known source line (including L) in at most one point and contains no full source basis. Enumerate all even-sized such subsets of cardinality 6 through 2 floor(|L|/2) by increasing point indices; exclude point pairs in a common known source line using their direct incidence (not any transitive closure). The true novel paired subset is included.

For an opposite type (r,w,z,u,v), a novel candidate has exactly 2r points and exactly v points on L. A shared candidate has at least 2r points and at least 2r−v off-L points, and if v=1 it contains an L point. The number |H|−2r of singleton incidences on a shared candidate in the opposite family is exact for a true choice. Hence its sum may not exceed the opposite Smax−a. Novel singleton incidences are omitted from this sum, weakening the test safely. Maintain (3), the aggregate source singleton budget, the opposite singleton budget, the individually mandatory shared source lines and the unshared cost bound above. Distinct selected candidates must meet in at most one point. A point in a novel candidate is known to be paired on that opposite line, so it occurs in at most two novel candidates.

For each abstract opposite zero-row pattern, choose its actual line candidates recursively. For a zero row with j incident lines, j=1,2,3, each pair of those lines must intersect off L in one point of that row. All such forced intersection points must be distinct across zero rows and within a degree-three zero row. If a candidate line is not incident to a zero row, it cannot contain two known points of that row, and if novel it cannot contain even one: every point of the novel representation is a paired point. An incident line cannot contain more than two points of a basis. Apply these restrictions both to chosen candidates and to domains of unchosen candidates. A degree-three zero row is precisely the three forced intersection points. If two of its lines have been chosen, its third line must contain the two distinct other points forming a possible opposite row with the first intersection. The precomputed third() domain contains all such candidate third lines.

A triple T can be an opposite indexed row for source index i and source witness H only if T is not a subset of a known source line, |T∩X_i|≤1, T has no common point with X_i on H, X_i is paired on H with w_H>0, and T contains two different labels of P_H outside X_i. The third label must be free, so it cannot belong to a saturated pool of size 2w. The forward() table includes all such possibilities, not assuming any particular source center assignment. This is used to prune partial and complete zero-row patterns.

The canmatch() test assigns every currently completed zero row to a distinct source index and one of its allowed center slots. For a proposed partial assignment let c_H be the remaining capacity of each line and B the union of completed zero-row labels. There must be a completion matching remaining source indices to their incident center slots; also |P_H minus B|≥2c_H because remaining demands lie outside these completed rows. A tight opposite row necessarily contains at least one L demand (only one free point per row). Therefore the remaining L labels in the pools can supply at most sum_H min(2c_H, |P_H∩L minus B|), which must be at least q_Y. A row whose forward witness is L has both demands off L and so cannot be tight: c_L cannot exceed the number of remaining single and zero rows. The recursive matching test checks all assignments, not just one greedy choice. It memoizes by the sorted list of completed triples within a fixed opposite profile.

Once every opposite line is chosen, a degree-three zero row is fixed; a degree-two zero row is obtained by adding one other off-L point from each of its two incident lines to their forced common point; a degree-one zero row by taking a pair on its incident line and an off-L outsider. Test all such triples for the precise incident pair-line set, independence on known lines, forward witness eligibility, and the requirement that a novel line cannot meet the row in just one represented point. Choose disjoint zero triples covering all required zero rows, and test canmatch() again. No singleton points omitted from novel line representations are required by a true pair incidence, so all these tests preserve a genuine configuration.

## 5. Full opposite partition completion

A remaining single/tight row T is a triple of the remaining points with exactly one/two L points, respectively, and a possible forward witness. It must not be contained in any chosen opposite line. Record each non-L line where it supplies an off-L pair (counted against u) or an L-bearing pair (counted against v). Require it to be paired on some selected witness line; for a single this is always non-L and for a tight L is permitted only when w0_Y>0. As a necessary reverse-witness test there must be a compatible source index i and a selected opposite line H pairing T such that X_i has at least two points outside T∪H, and no common T∩X_i point lies on H. (This ignores whether their opposite donor rows are paired, hence is only a relaxation.)

The exact cover recursion chooses an uncovered point of minimum remaining triple domain, then tries every such triple. Use exactly the required numbers of single/tight rows and the exact remaining u,v counts on each opposite line. Zero rows have already supplied all z counts. On every complete unordered opposite partition, compute its outsider pools and try all bijections of its rows to source indices satisfying both the forward table and reverse outsider-pool condition. Assign one forward and one reverse selected line per index with exact capacities. For the reverse witness the two outsiders must belong to other opposite rows paired on its line, equivalently two distinct points of X_i in its outsider pool outside T. This enumeration may retain some nonrealizable configurations (untracked singleton points, untracked other matroid dependencies, possible forward free conflicts); such relaxation is harmless for exclusion. A survivor would be printed and exit status 2; no search limit is used.

To avoid duplicating endpoint orientations, the kernel orders profiles by the pair (number of retained source roots, profile index). It tests each mutually compatible unordered profile pair from the smaller orientation. Any all-hard instance could have its two partitions swapped, and both endpoints belong to the same complete normalized profile/root collections.

## 6. Reproduction and finite results

From the problem directory with Python 3, NetworkX 3.6.1 and a C++20 compiler:

    g++ -O3 -std=c++20 sims/deficit_eleven_completion38.cpp -o /tmp/d11
    for k in 10 11 12 13; do
      python3 sims/deficit_eleven_profiles38.py "$k" 11 > "/tmp/d11-$k.txt"
      /tmp/d11 -1 < "/tmp/d11-$k.txt"
    done

The exact tested source files are [profile and root generator](../sims/deficit_eleven_profiles38.py) blob b8075f5657e556e13b03873604af68a5cb2348ca and [completion kernel](../sims/deficit_eleven_completion38.cpp) blob 280cd92c4c6fc42c6426974e541b49f381c1cabe. In the local replay k=12 was run in exhaustive root ranges (profile 2 roots 1, 2–4, 5–6; profile 1 roots 1–4, 5–12; profile 0 roots 1–8, 9–17). All searches exited normally with no survivor; k=13 has zero profiles. The following counts sum over the actual search orientation and reduced source roots; candidate counts are the number of generated candidate subsets over roots, not all mathematical instances. Zero completions are those that also passed the forward matching test.

| k | scalar profiles | reduced source roots | generated candidates | recursive line-search nodes | complete line choices | zero completions | complete partitions tested for both witnesses |
|---:|---:|---:|---:|---:|---:|---:|---:|
|10|25|354|35,416|5,192,554|19,477|1,221|0|
|11|4|53|10,428|33,699|0|0|0|
|12|3|35|54,622|9,576,445|360|360|0|
|13|0|0|0|0|0|0|0|

For k=10 and k=12 zero-row compatibility alone is not sufficient for this proof: all 1,581 surviving zero completions are excluded by full partition completion. For k=11 there are no compatible complete line choices after the partial-zero-row restrictions. The proof uses exact integer/bitset enumeration, including exact isomorphism decisions, not a random sample, geometric realizability assumption, or unverified search heuristic. An early exploratory generator had an incorrect transitive rather than direct point conflict mask; none of those preliminary outcomes is used here. The exact final C++ kernel constructs each conflict mask directly from lines containing the individual point, and the complete corrected computations are those reported above.

## 7. Induction and frontier

For deficit at most ten invoke the previous theorem. Otherwise let L be a maximum-size line of deficit eleven. If k≤9 use the length-nine result. For k≥10 the two-sided witness lemma applies (|L|≤2k−2), the prior analytic inequality gives k≤13 in an all-hard instance, and the exhaustive exclusion above gives a contradiction. Thus there is a cheap row. Splice it with at most three exchanges at the two endpoints, delete it, and apply induction in the restriction. The residual deficit of L is at most the original deficit because the deleted basis contains at most two L points: if it contains ell, the new deficit is d−2+ell. The remaining restriction is simple rank three until the base case. Lift the path, reverse the target-side exchanges and obtain at most 3(k−1) exchanges. A single line of size 2k with every basis tight, cyclically shifting the rows, gives the usual sharpness lower bound.

This proves deficit eleven at all lengths, and eliminates k=10 maximum line size nine. With cap seven and deficit eleven known, maximum line size eight is the only remaining k=10 case. For longer lengths the same profile/zero-pattern machinery applies in principle at larger deficits, but its computational cost can increase; no result for those larger deficits is asserted here. No end-to-end Lean formalization or independent persistent review is claimed.
