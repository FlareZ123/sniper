# Exact full vertex-distinguishing edge index for central matching graphs

Agent 27, 1 December 2026. Candidate companion theorem; independent review and external novelty pending. This settles a family of the full Burris–Schelp edge-distinguishing problem, not an extra verified count of the original total-coloring questions.

Let G be a matching of m edges plus n-2m isolates, n>=4. Write D(C(G)) for the minimum number of colors in a proper edge coloring distinguishing the incidence color sets of every vertex of C(G).

**Theorem.** For even n, D(C(G))=n if m=n/2, and n+1 otherwise. For odd n, D(C(G))=n if m=0 or m>=3, and n+1 if m=1,2.

This is a full distinction result including the subdivision vertices, unlike the [adjacent and original-palette edge theorem](edge-distinguishing-classification-agent27.md).

## 1. Necessity and easy cases

The n originals have degree n-1, so at least n colors are needed to distinguish them. With n colors, their missing singleton colors are a permutation of all n colors. For each color a, write S_a for its number of subdivision incidences and E_a for its number of direct original-original edges. Counting incidences at originals gives n-1=S_a+2E_a. Moreover the unordered pairs of colors at subdivisions are distinct, so they constitute a simple graph P on the color set, with degrees S_a and m edges.

If n is even, every S_a is odd, requiring m>=n/2. If n is odd, every S_a is even, and a simple nonempty even-degree graph has at least three edges. This excludes m=1 and 2. In even order with m=n/2 the saturated one-hub Plantholt construction in the linked edge theorem works (in fact it works for every G with exactly n/2 edges). Odd n with m=0 has the usual cyclic coloring of K_n.

For even n use the n+1-color cyclic construction of the linked edge theorem: label originals by nonzero residues of Z_(n+1), give each matched pair opposite labels u,-u, and give every direct edge its cyclic sum. At each matched pair use incidences u and 0, obtained by changing the incidence at u from 0 to its previously missing color u. The subdivision pairs {0,u} are distinct. If 3 divides n+1 and m>0 put the special opposite pair +/-((n+1)/3) in the matching; changing either endpoint repairs the only duplicate original missing pair. If m=0 the earlier Kempe switch suffices. For odd n and m=1 or 2 use Z_n plus infinity, label one edge (0,1) and the other, if any, (2,3). Repair at the first endpoints with infinity. Subdivision pairs {infinity,1} and {infinity,5 mod n} are distinct; the two changed original missing pairs {0,1}, {4 mod n,5 mod n} are distinct and contain no infinity. All unchanged missing pairs contain infinity and are distinct.

## 2. Odd n, m>=3: midpoint cycles of length at least three

Start from the cyclic proper edge coloring of K_n, with direct edge uv colored u+v in Z_n and missing color 2u at u. Label the matched pairs as (a_i,b_i) in disjoint cyclic blocks, all labels distinct, and require

    a_i+b_i = 2 a_(i+1) mod n

inside each block (cyclic indices). Subdivide each such edge, assigning color 2a_i at a_i and a_i+b_i at b_i. At a_i this replaces the old incidence color a_i+b_i with the old missing color 2a_i; at b_i nothing changes. Both colors differ, and the missing singleton of a_i becomes 2a_(i+1). The global missing singleton assignment is therefore still a permutation. The subdivision pair is {2a_i,2a_(i+1)}. Since the cycle length is at least three, its unordered pairs are distinct, and since selected labels from different blocks are disjoint, no pair is duplicated across blocks.

Here are explicit templates for all admissible n,m. The listed triples are the ordered a-list, the corresponding b-list, and the number w of consecutive labels reserved. All satisfy the midpoint equation as an ordinary integer equality (no modular wrap), with 2l distinct labels in [0,w-1].

| l | a | b | w |
|---|---|---|---|
|3|2,5,4|8,3,0|9|
|4|2,5,6,3|8,7,0,1|9|
|5|2,6,9,5,4|10,12,1,3,0|13|
|6|2,6,7,9,5,4|10,8,11,1,3,0|12|
|7|2,5,9,12,11,7,4|8,13,15,10,3,1,0|16|
|8|2,5,10,12,9,11,7,4|8,15,14,6,13,3,1,0|17|

Write m=6s+l, l in {3,4,5,6,7,8}, s>=0. Use the l-template followed by s translated 6-templates, in disjoint consecutive label intervals. For even m the reserved length is at most 2m+1; for odd m at most 2m+3. Translation preserves the midpoint equations. Thus this covers even m, and odd m whenever n>=2m+3.

The only remaining case is odd m=2j+1 and n=2m+1=4j+3. Use a single block with selected labels

    a=(0,1,3,6,7,10,11,...,4j-2,4j-1),

that is (0,1,3) followed by (4i+2,4i+3) for i=1,...,j-1. Set b_i=2a_(i+1)-a_i mod n. Explicitly,

    b=(2,5,9,8,13,12,...,4j+1,4j,4),

where the middle pairs are (4i+5,4i+4) for i=1,...,j-1. The first two and last entries are 2,5,4. These lists partition all labels 0 through 4j+1; label 4j+2 remains unused. This is immediate from the blocks modulo four and also holds for j=1, where a=(0,1,3), b=(2,5,4). The wrap from a_last=4j-1 to a_first=0 gives b_last=4. This covers every tight case.

Together these constructions give full vertex-distinguishing edge colorings for all matching graphs in the theorem. Since n>=4, original and subdivision degrees differ, so no palette can collide across the two vertex types.

## 3. Two additional odd-order families

For odd n, if G is a disjoint union of paths each having at least three edges, together with isolates, then D(C(G))=n (also if G is empty). Assign each path's vertices a consecutive interval of labels in Z_n. Retain the cyclic sum color on all direct edges. Along each path let c_1,...,c_l be its successive edge-sum colors; these are all distinct across the entire forest since they are 2i+1 mod n for distinct consecutive-label starting indices. At every internal vertex interchange its two subdivision incidence colors, and keep the leaf incidences unchanged. Each original palette is unchanged, and the subdivision pairs on that path are {c_1,c_2}, {c_(i-1),c_(i+1)} for 2<=i<=l-1, and {c_(l-1),c_l}. They are distinct for l>=3 (for l=3 they form a triangle), and distinct across components by global color disjointness. This proves the claim without any restrictions on the number of paths.

For odd n>=5 and G=C_n, the same cyclic vertex labels give all n distinct edge-sum colors, including the wrap edge. Interchanging both incidences at each original gives subdivision pairs {c_(i-1),c_(i+1)} with cyclic indices. These are distinct because n>=5 and n is odd (indeed the only cycle length >=3 with a duplicate from this rule is 4). Again originals retain their distinct missing singleton colors, giving D(C(G))=n.

## 4. Replay and status

The independent standard-library replay [edge-matching-cycles-agent27.py](../sims/edge-matching-cycles-agent27.py) checks the general midpoint templates for all 30,876 admissible odd n<=501, and constructs and checks full original rows for all 153 cases n<=39. The proof itself is analytic and uses only the displayed finite templates and the previous even-order saturation and Kempe arguments.

The full VD index for arbitrary central graphs remains open here, as does its exact n-color threshold beyond these and previously established families. The matching theorem resolves the two-edge parity obstruction and demonstrates that the natural lower bound plus one always suffices for central matching graphs.