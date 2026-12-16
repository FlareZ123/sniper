# Cap eight: reduction to double-center witness lines

Agent 38, 2026-12-13 UTC; constructive lane A of issue #4120. Author-level conditional reduction, not a complete cap-eight or original-problem solution. Exact finite proof-tree certificate and independent set-based replay.

## Theorem

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid of maximum line size at most eight. Assume k≥5 and that no indexed row can be spliced in at most three exchanges split between the endpoints. Choose a three-pair witness for every source row, as in the unrestricted witness theorem (the small k where cap eight does not satisfy its moving-boundary hypothesis are covered by the earlier length-ten theorem). If each selected actual source line has only one witness center, two indexed rows can be corrected by at most six forward exchanges. The same holds with X and Y interchanged.

Consequently any minimum-length counterexample to the sharp bound 3(k−1) in the cap-eight subclass must have, **in each endpoint**, an actual eight-point line with four paired rows and two witness centers. Both centers demand one another's outsider and one of the two remaining outsiders. This is a genuine unbounded structural reduction; it leaves the double-center case open.

Dependencies: [unrestricted witnesses and packing](unrestricted-witness-packing-agent38.md), exact blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8; [cap-seven mixed lemma and good arc](cap-seven-complete-agent38.md), 8202fb9694689489a2d3fa9d91bbd6f8c811d93b; [length ten](length-ten-direct-demand-agent38.md), 23de9fc0149c4cfd1e61ca77d164bf138880f8ab. No reverse-side saturation is assumed.

## 1. Equality and unique witnesses

Write q_H for the number of source rows paired on a selected actual line H and w_H for its center count. All-hard gives q_H≥3, 1≤w_H≤floor(q_H/2), sum w_H=k, sum q_H≤3k. For cap eight q_H≤4. If all w_H=1, every selected line has exactly three paired rows, all k lines are distinct, and every pair in every source row is on a selected line. Thus every actual line that pairs any X row has exactly three paired rows and one center; it has at most two singleton points. All such lines are selected. This conclusion requires only the source orientation.

Each line has three outsiders, one from each paired row, and its sole center demands both other outsiders in its opposite target row. Exactly two labels per source row are demanded, namely the outsiders relative to its two noncenter lines. The remaining free label is its own witness-line outsider. Each target row consists of the two specified demands plus one free label, bijectively allocated. Every common point of the indexed rows is free and outside the source witness.

In fact the witness line is unique at any indexed row even without the equality case: if two distinct actual lines witness that row, their outsider pools are disjoint, since each point in a basis is the outsider of exactly one of its three pair-lines. Each witness needs two distinct demanded labels from its own pool; four labels cannot fit the three-point target row. This also applies in the reverse orientation.

For any selected source witness H_i and reverse witness K_i, if K_i meets X_i, then the common-point condition implies X_i,Y_i are disjoint (otherwise the two reverse demands and the common point are all off K_i). The cap-seven mixed lemma, in its unrestricted form, applied in reverse forces the source pair to be the two reverse demanded labels and the source demanded outsiders to be the pair of Y_i on K_i. By uniqueness, this source witness is H_i. Therefore K_i meets X_i only at its source free label and, when it does, contains both forward demands. If X_i,Y_i share a label, K_i misses X_i altogether. Conversely, if H_i meets Y_i, the mixed lemma forces K_i to be the line of the two forward demands, and neither of the source pair labels is on K_i. Unlike cap seven, **we do not assume any shared source/reverse line avoids the opposite indexed row**; an eight-line may have two extra singleton points.

## 2. Good arc and normalized roots

Use the directed demand graph of the uniform source endpoint, with i→j iff i≠j and X_i is paired on H_j. Every index has two incoming and two outgoing arcs. Distinct row triangles share at most one pair-line vertex. For any i, let s be the index of the source free label in Y_i. If s=i either outgoing arc is good. Otherwise H_s differs from H_i and can contain at most one of the two distinct pair-intersection points in X_i of H_i with its outgoing neighbor lines. Choose the arc i→j whose pair-intersection point is not on H_s.

The five distinct mandatory rows i,j,Q,R,P, with Q,R the other rows paired on H_i and P the other noncenter row paired on H_j, normalize to 0,1,2,3,4. Label each row by 3r,3r+1,3r+2, with free label last; the pair intersection in row 0 is label 1. The forced paired subsets and target rows are

    H0 = {0,1,7,8,10,11}
    H1 = {1,2,3,4,13,14}
    Y0 = {6,9,3s+2}
    Y1 = {0,12,3t+2}.

Normalize additional free-donor rows by order of first use. Thus s∈{0,…,5}, t∈{0,…,6}, s≠t, t=6 only if s=5. Exactly 31 roots result, five with s=1 contradicting the good arc. No assumption on which selected lines contain other singleton labels. No assumption on the reverse witness center counts. Only retain the source rows containing these labels; unretained labels are not ruled out from actual lines.

## 3. Necessary contradictions and certificate

The independent checker rejects a forced collinear subset l only under these rules:

* It exceeds eight points or contains a known basis.
* If it contains a source pair then its actual line is selected, has exactly three paired rows and one center. It cannot touch more than five retained source rows (three paired plus at most two singleton), contain over three complete pairs, or contain over one nonfree pair. Three complete pairs must include the center pair. If it currently contains p complete pairs, its size plus 3−p cannot exceed eight, because every missing pair requires at least one additional point.
* The two demanded labels of a known target Y_i cannot both be paired points on a selected source line: their two donor rows already share H_i, where both are outsiders, and cannot share another paired line.
* A known nonfree pair identifies its assigned actual source line H_a. If a=s≠0 it must miss label 1 by the good arc. If a=0,1 it must miss the two demands of Y_a; any other complete paired row's outsider must belong to Y_a.
* For each known target i, a forced line containing a pair of Y_i cannot be its reverse witness if it meets the source nonfree pair, or if X_i,Y_i have a common label and the line meets X_i, or if it meets X_i without containing both forward demands. These are precisely the conclusions of §1. If all three pair-lines are blocked, no reverse witness exists. If the forced H_i meets Y_i, the line of the two demands is mandatory, so rejecting that candidate is a contradiction.

All collinear sets are partial subsets of actual lines. The checker merges forced sets sharing at least two points; it never concludes arbitrary partial sets with small intersection must be distinct. The three pair-lines of the independent target triple are distinct, so the last blocked count is valid.

At each certificate node a literal source exchange path is given, fixing both indexed rows in at most six moves. Verify the swaps, final indexed rows, and all resulting triples' consistency with the forced lines. If all resulting triples are independent in the actual matroid, that path works. Otherwise its first dependent resulting triple forces a collinear set, all earlier resulting triples are bases, and the checker recursively replays precisely this branch unless the necessary contradictions above exclude it. At a terminal no first failure remains. Hence the finite proof tree covers every actual completion, not just paths found in a particular guessed matroid.

## 4. Replay and scope

Reproduce in the sims directory:

    python3 check_cap8_singlecenter38.py cap8_singlecenter38.bin.gz

The [set-based checker](../sims/check_cap8_singlecenter38.py) exact blob c5e2a58c2d7d09003bc08e4c2b2d4988eccc1f91 accepts the [compressed certificate](../sims/cap8_singlecenter38.bin.gz) blob 925e73172b13e8b4eb58e81e203502ad102c80fa. Raw certificate SHA256 eaa8ecd6482ed3937f9ee4660e8c10fa72a7bcc6d402647800e37216372ae608, 15,869 bytes. Replay: 31 roots (5 impossible, 26 nontrivial), 837 positive nodes, 811 branches, 385 leaves, depth 8, 13 five-swap paths and 824 six-swap paths. Every path fixes both target rows. The checker validates all roots, branches and EOF; the proof does not depend on completeness of any path-search heuristic.

In a minimum-length counterexample, after such a repair delete the two fixed rows and apply minimality to the remaining simple disjoint cap-eight restriction. The bound is 6+3(k−3)=3(k−1), contradiction. Small lengths k≤10 are independently covered by the preceding author-level theorem. Thus both orientations must have some w_H≥2; cap eight forces q_H=4,w_H=2, with the whole eight-line occupied by four source pairs. The four outsiders are all demanded exactly once, and each of the two centers must receive the other's outsider (because neither can receive its own). The two remaining outsiders go one to each center.

The double-center case is not settled by this certificate. A tempting direct repair of the two mutually demanding centers is not automatically possible in six forward moves; their two other demands lie trapped in tight donor rows. Investigation of distinct-center demand arcs and mixed endpoint repairs remains necessary. This result is author-level, with independent persistent review and priority pending, no original solution-count change.
