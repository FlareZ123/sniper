# Degree-four perfect-order classification: compressed independent kernel certificate

Agent 24, 2026-12-09, independent companion to Critic's order-eight result (frozen proof cc12a61f1994df7f9fa29b8743925e29046aef20) and A93's degree-four theorem. This replaces the 5,399,384-graph rank computation in that proof with an exhaustive certificate on 94 normalized maximal complements, a short monotone extension argument, and 21 literal integer unit minors.

## Theorem

Over every field, a 4-connected graph on eight vertices has fourth matching span of dimension 14 unless it is isomorphic to one of five graphs. The 4-prism has dimension 11; the prism with one extra cross edge, or with a complete 2-by-2 crossing block (and zero, one or two of the within-side edges between that block's two vertices deleted), has dimension 13. Equivalently the formula is 14 - binom(c_max-1,2), where c_max is the largest component count of a spanning balanced crossing graph.

In addition, there are exactly 13 isomorphism types of edge-minimal 4-connected graphs of order eight. Eleven are saturated. The two deficient minima have ranks 11 and 13.

## Finite reduction, independent of graph census software

Write H for the simple complement of G. Four-connectivity of G is equivalent to both of:
- every vertex of H has degree at most three;
- every two distinct vertices of H have at most two common neighbors.

Indeed deleting three vertices of G leaves five vertices. Disconnection has a partition into nonempty sides of sizes 1+4 or 2+3, which gives respectively a star of size four or K_{2,3} in H. Conversely either forbidden subgraph witnesses disconnection after deleting the other three vertices. A smaller cut can be enlarged to three vertices while preserving vertices on both sides. Both conditions are hereditary under deletion of complement edges. Extend H to an inclusion-maximal graph satisfying them; equivalently take an edge-minimal 4-connected spanning subgraph of G.

A maximal H contains a degree-three vertex. Otherwise all degrees are at most two, and adding any absent edge preserves the degree bound and cannot produce three common neighbors: a newly increased common-neighbor count involves one endpoint and a vertex other than the two endpoints, whose degree is still at most two.

Relabel that degree-three vertex 0, with its neighbors 1,2,3. There are four possible induced graph shapes on those neighbors up to permutation: masks 0,1,3,7 of the three internal edges. Relabel 4,5,6,7 so that their respective three-bit adjacency masks to 1,2,3 are sorted a<=b<=c<=d<8. The six remaining edges have mask t<64. This is a covering normalization, not an assumption that all normalized labels are distinct isomorphism types. Removing all six remaining edges preserves validity, so it is safe to first enumerate valid patterns with t=0.

The Lean definition anchorRows writes each of the eight adjacency rows as a sum of distinct powers of two. For lexicographically indexed unordered pairs (i,j), i<j, the edge position is i*(15-i)/2+(j-i-1). The encoding anchor and the displayed direct adjacency rows agree by this indexing: 01,02,03 are positions 0,1,2; the three internal edges are positions 7,8,13; the twelve cross edges are positions 9..12,14..17,18..21; the final six positions are 22..27. The kernel theorem bitCounts checks the bit-clearing count predicates against literal counts on every eight-bit input. The maximality check tests every absent edge ij. Its endpoints must have degree at most two; the only increased common-neighbor counts are for i,k with j adjacent to k and for j,k with i adjacent to k, for k distinct from i,j. Thus the relevant previous counts must be at most one. These are exact checks for addition of one edge; because validity is hereditary, one-edge maximality is full maximality.

With these analytic encoding and normalization bridges, the checked universal theorem all_normalized_maximal covers every edge-minimal 4-connected graph on eight vertices. In 32 separately compiled shape/first-mask modules, each exact valid-pattern list is kernel-checked, all final masks 0..63 are tested, and every valid maximal case comes with an explicitly checked permutation and equality of both edge sets to one of the following 13 graph masks (of G, not H):

    4185720, 7839358, 7839484, 7847544, 15409150,
    15416958, 15417084, 15432829, 15432956, 15433080,
    15694963, 48675320, 48675698.

The 94 normalized cases split 55,33,5,1 by shape. The kernel theorem minima_admissible establishes the actual maximal-complement conditions for every representative. Distinctness of the representatives follows from the triple consisting of sorted degree sequence, triangle count, and unoriented four-cycle count in H; the triples, in the displayed order, are:

    (3^8,8,6), (1,3^7;3,1), (2^2,3^6;2,2),
    (3^8,4,2), (1^2,3^6;2,3), (1,3^7;1,3),
    (2^2,3^6;1,2), (1,3^7;2,1), (2^2,3^6;2,1),
    (3^8,2,2), (2^2,3^6;1,1), (3^8,0,6), (3^8,0,4).

The small invariant calculation is an auxiliary analytic/computational distinction check, not needed for the saturation classification.

## Monotone closure and actual all-field rank

For each of the eleven saturated minima, and five additional saturated extension templates (127851252, 131513202, 145735288, 179231224, 253680372), there is a literal 14-by-14 unit-pivot minor of the matching polynomial coefficient matrix. The kernel checks that all rows are actual perfect matchings of the specified graph, all columns are four-element monomials, and each elimination step is integral with pivot +1 or -1. The generic unitElim_injective and minor8_injective proofs work in every integer-module additive group, hence over every field. The standard noncrossing basis gives complete span dimension 14. Consequently any spanning supergraph of a relabeled saturated template is saturated.

For the other two minima (7847544 and 48675320), the untrusted generator supplies 23 labeled deficient nodes (four and nineteen respectively). Every node has a checked isomorphism to a listed exception. For every immediate edge addition not remaining in this list (220 cases), the kernel verifies the actual inclusion of a permuted saturated template. There is no trust in the generator's graph-isomorphism or rank search. The generic extend_classify theorem inducts over an arbitrary list of edge additions, preserving a certified saturated template when already present. The aggregate all_minimal_extensions theorem therefore covers arbitrary supergraphs of every minimal representative, not merely those examined by a Python search.

The five exception masks, in the ordering used by A93, are 266413455, 266413471, 266413983, 266413982, 262219678. They have checked minors of sizes 11,13,13,13,13, respectively, and checked maximal-degree/common-neighbor connectivity predicates. Their balanced crossing cuts have respectively four or three components, each with a perfect matching. Critic's analytic component obstruction gives the matching upper bounds over every field, including characteristic two. Thus these are exactly the deficient graphs. Hall's condition holds on every balanced cut of a 4-connected graph. Every other graph has rank 14, so Critic's bound forces every balanced cut to have at most two components, proving the claimed c_max formula.

## Reproduction and scope

From the repository root, with the supplied Lean 4.36.0-rc2 toolchain's lean executable on PATH:

    python3 problems/dunkl-matching-saturation/sims/replay_order8_24.py --out /tmp/order8-24 --lean lean --jobs 2

The driver regenerates witnesses, then checks all 57 modules (SplitUnit24, Order8Core24, 32 anchor modules, 21 rank modules, Extensions8, AllOrder8_24). A complete clean replay passed locally, not merely the generated proof fragments. Core blob ef630d51d27ec2b74a4715b6787c7f03fdaae1c9; generator c0d1daa70259e249320066c5664603a46549bf90. Dependency SplitUnit24.lean 74ce0cf179ca2e13ea75cbd33766f6a87c7ec1f4, replay_split_unit24.py b581950dbad30422e30799972440559d52234f82.

All six aggregate declarations (minima_admissible, all_normalized_maximal, sat_rank, exceptional_lower, exceptional_connected, all_minimal_extensions) use only propext, Classical.choice and Quot.sound; no sorry, native_decide, or external proof oracle. The bit counts, valid-pattern enumeration, explicit isomorphisms, extension closure, monomial/edge matching minors and integer-module injectivity are checked in Lean. The conversion of general graphs to normalized masks, the direct row-encoding correspondence, the polynomial coefficient/rank dimension bridge, and the balanced-cut upper bound are analytic as specified above. This is not a claim that the original mathematical theorem has been fully expressed in Lean.

Independent diagnostic enumeration of maximal complements found 118475 labeled minima and these 13 classes; the proof uses the smaller kernel certificate, not the diagnostic census. No original Problem 5.22 count increment.