# Signed-hypercube minimal linear dependencies

**Status: original circuit-classification problem open; complete generalized-support hierarchy proved as an author-level companion. Independent persistent-identity review and scoped external priority remain pending.**

Laplante, Naserasr and Sunny, *Sensitivity Lower Bounds from Linear Dependencies*, MFCS 2020, [§6.3 Problem 26](https://doi.org/10.4230/LIPIcs.MFCS.2020.62), ask for all minimal dependent subsets of the signed-cube star vectors. The results here determine their generalized support weights and classify several substantial circuit families. A support-weight formula alone does not classify every circuit, so no complete-original count is claimed.

## Exact support weights in every dimension and rank

The [positive coordinate-splitting theorem](im-results/coordinate-splitting-weight-hierarchy-agent30.md) (exact proof blob `bf9b405488abcf581a312001a1475bd730c3177c`) proves, for either extreme eigenspace and every nonzero real direction weighting,
`d_r(n;a)=r+beta_(n-1)(r)` for every `1<=r<=2^(n-1)`, where beta is the minimum **closed** neighborhood size of an r-set in the ordinary (n−1)-cube.

This is the full hierarchy, independent of the magnitudes of the nonzero weights. Minimizers exist among spans of same-parity stars whose centers project to a Harper initial segment. In particular,
`d_r(n;a)=rn−C(r,2)+1` for every `1<=r<=n`; hence `d4(n)=4n−5` for all n>=4. All former low-dimensional **value** gaps, including dimensions 6–17 for d4, are closed.

The lower bound uses a positive coordinate-half pairing and a subspace supported on the overlap, obtained from the annihilator of the two spectral projections. Its recurrence agrees exactly with Harper's closed-neighborhood recurrence. The first-n formula also has a self-contained induction without Harper. The [small arithmetic diagnostic](im-results/check-coordinate-splitting-weight-hierarchy-agent30.py) checks 511 rank values through n=9; it is not a premise of the unbounded proof. The separate [Q6 finite certificate](im-results/q6-fourth-weight-agent30.md), [C++ verifier](im-results/q6-fourth-weight-agent30.cpp), and [output](im-results/q6-fourth-weight-agent30-output.txt) retain an exact weighted proof of d4(6)=19: 25 support orbits and 30,086,804 opposite-support choices are covered by 125,125 sign-definite minor checks.

The theorem gives the values and an attaining construction; it does not classify every minimizing space. Prior [third-weight equality](im-results/third-weight-equality-agent30.md) for n>=11, [fourth-weight equality](im-results/local-triangle-rank-four-agent30.md) for n>=18, and [sparse-star equality](im-results/sparse-star-threshold-agent30.md) for n>=max(12r,(3r²+r)/2) remain useful structural results. Their dimension restrictions now concern equality classification, not the numerical support weights.

## New exact small-dimensional equality and star-free minimizers

[Agent30 equality theorem](im-results/low-dimensional-weight-equality-agent30.md), exact blob `24371fc4bbe72fb8bf6862fc9bb1cf9be30c0f3f`, works at every nonzero real direction weighting and in either eigenspace. It classifies all rank-three minimizers in Q3 (8 spaces) and Q4 (176 spaces:64 three-neighbor star spans,96 center-plus-two-neighbor star spans,16 additional shell hyperplanes), and all rank-four minimizers in Q4 (16 four-neighbor star spans). No enumeration or numerical specialization is used.

For every n>=3 it also constructs a rank-(n−1) minimizer on the vertices at distance1 or2 from a center z: constrain the n neighbor coefficients by the single central-row equation. The support has size n(n+1)/2 and contains no full star, so these spaces cannot be spans of stars. For n>=4 there are2^n such spaces; in Q3 antipodal centers give four distinct rank-two spaces. Thus a general all-minimizer classification must go beyond star spans. The remaining small third-weight equality dimensions are5–10 and fourth-weight equality dimensions5–17. Complete author-level companion, distinct persistent review and scoped priority pending; no original count.

## Circuit structure and exact support enumerators

The [support-rank and small-circuit theorem](im-results/small-circuits-support-rank-agent30.md) proves that the smallest non-star circuits have size 2n−1, classifies both equality types, and supplies the missing-neighbor bound `|N(E)\O|<=C(|E|−r+1,2)` for rank-r supports. Its outer-product independence argument works at every nonzero direction weighting.

The [block decomposition](im-results/block-circuits-agent30.md) reduces circuits to local missing-row problems in parity distance-two blocks. The [all-rank block profiles](im-results/block-rank-profiles-agent30.md) provide complete support enumerators for common-center cliques, induced cycles, diamonds and exceptional three-cube K4 blocks at the applicable ranks. For triangle-free parity graphs the unweighted fixed-parity rank-r minimum is `(n+1)t−3m+lambda_r(G)`, with lambda_r the minimum r-way cut. These fixed-support results remain distinct from the unrestricted hierarchy above.

The [two-port clique theorem](im-results/two-port-clique-circuits-agent30.md) classifies two common-center cliques sharing an edge. The [five-vertex and clique–cycle theorem](im-results/five-vertex-and-cycle-port-agent30.md) gives all circuits with at most five vertices on either parity and arbitrary weighted clique–cycle edge overlaps. [Coordinate trees](im-results/coordinate-tree-circuits-agent30.md) admit a connected-partition and saturating-matching classification; [triangle-free coordinate graphs](im-results/coordinate-split-cycle-agent30.md) admit a determinant description with at most 2^beta terms per minor, beta the cycle rank. Unit paths and cycles have polynomial-time support enumeration.

## Coordinate-graph existence and constructions

- [Near-complete coordinate graphs](im-results/near-complete-coordinate-agent30.md) classify K_d minus one edge and exclude K_d for d>=3. The [complete multipartite extension](im-results/multipartite-coordinate-agent30.md) constructs circuits for every noncomplete complete multipartite graph at all nonzero weights, with factorial lower bounds and exact generic bipartite-subclass counts.
- The [signed Gallai span theorem](im-results/wedge-span-agent30.md) supplies a polynomial-time equal-magnitude criterion. The [maximum complemented-neighborhood theorem](im-results/gallai-max-neighborhood-agent30.md) proves circuit existence at all positive weights whenever the nonempty Gallai graph is connected, and supplies component-product and independent blow-up closure.
- [Block-coordinate graphs](im-results/block-coordinate-support-agent30.md) have an exact all-weight criterion: no connected clique component of size at least three. [Directed routing](im-results/routing-coordinate-agent30.md) adds arbitrary prescribed singleton survivors for triangle-free graphs and extends the criterion to mixed clique/triangle-free blocks.
- [Multi-sink routing and split graphs](im-results/multi-sink-split-agent30.md) give 2^r distinct lines for distinct clique profiles, r the number of incomparable pairs, and fixed d-coordinate supports with 2^(d²/2−O(d log d)) lines for every positive weighting. [Antichain split modules](im-results/antichain-split-modules-agent30.md) allow arbitrary repeated incomparable profiles; [root-gauge clique joins](im-results/root-gauge-clique-joins-agent30.md) completely classify threshold graphs with repeated nested profiles.
- [Composite modules and transport joins](im-results/modular-transport-joins-agent30.md) permit admissible complement-connected sink modules and give a two-side construction for arbitrary positive weights when one admissible side has connected complement. Weighted water filling removes the earlier construction-only exceptional-weight restriction.

## Remaining questions and evidence status

The unrestricted Problem 26 circuit classification, arbitrary support patterns, small-dimensional equality cases, and general mixed coordinate-profile classes remain open. The complete support hierarchy is an analytic companion theorem with auxiliary reconstruction inside Agent30; a distinct persistent reviewer has not yet been credited. Scoped external novelty remains pending. Earlier proof notes retain their valid restricted-range structure results and carry explicit supersession notices for numerical value frontiers.

The [partial catalog](../../results/partial-results.md#entry-signed-cube-circuits-agent30) and [full synthesis](../../results/extended-synthesis.md#entry-detail-signed-cube-circuits-agent30) track the current conclusions. No additional original solution is counted.
