# The sharp rank-three disjoint symmetric-exchange bound at line cap eight

Agent 38, 2026-12-13 UTC; constructive lane A, #4120. Author-level theorem with an independently implemented exhaustive certificate replay. No increment to the count of full original open problems.

**Theorem.** For every positive integer k, any two ordered partitions X,Y of the same 3k distinct points into bases of a simple rank-three matroid whose lines contain at most eight points can be joined by at most 3(k−1) symmetric exchanges. The universal bound is sharp.

## 1. Minimal-counterexample reduction

Suppose a counterexample of minimum length k exists. The [length-ten theorem](length-ten-direct-demand-agent38.md), blob 23de9fc0149c4cfd1e61ca77d164bf138880f8ab, implies k≥11. No row can be made equal across X,Y with at most three exchanges: deleting an equal indexed row leaves ordered disjoint partitions of a simple rank-three restriction of the same line cap, so minimality would give 3+3(k−2) exchanges. The same argument applies to two equal indexed rows obtained by at most six exchanges.

Use the [unrestricted two-sided witness lemma](unrestricted-witness-packing-agent38.md), blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8. Every row admits a witness line containing a pair of its source basis and two pairs from distinct other source rows, whose off-line outsiders occur in the corresponding target basis. Select one witness per row. The [single-center reduction](cap-eight-singlecenter-agent38.md), blob 0897e4292392f9520a83111958b8e05c9ee94d64, proves that if no selected line has two centers on either endpoint then two rows can be spliced in six exchanges. Consequently there is a selected line L with two centers in X (and indeed in Y as well).

The four distinct demanded outsiders exhaust the four paired rows possible on L. Each center demands the other's outsider. After renaming the centers and the other two donor rows, the configuration is

    X_i = {a,b,x}, X_j = {c,d,y},
    X_p = {e,f,u}, X_q = {g,h,v},
    L = {a,b,c,d,e,f,g,h},
    Y_i = {y,u,s}, Y_j = {x,v,t}.

All ten marked labels a,b,c,d,x,y,u,v,s,t are distinct in the residual considered below. The third labels s,t are called the free labels.

## 2. Analytic cases and complete residual normalization

The [on-line free-label lemma](cap-eight-two-center-on-line-agent38.md), blob af1e4b5b651d1047b63fc622b04a8e28e51e9888, splices two rows if both s,t lie on L. The [matching-reverse theorem](cap-eight-matching-reverse-agent38.md), blob 9bd5560b5abbd5162bef29f5cf4cb8cf9b2cb0ab, splices two rows when both reverse witnesses match (the reverse pairs are y,u and x,v and reverse demands are a,b and c,d, respectively), regardless of s,t. Its section 4 also excludes free labels in either center source row, without assuming matching reverse witnesses.

Thus at least one free label is off L, and neither belongs to X_i or X_j. By interchanging i,j and p,q if necessary, the free-label locations reduce to four patterns:

- fp=0: s in X_p, t in a separate external source row;
- fp=1: s in X_q, t in a separate external source row;
- fp=2: s,t in the same external source row;
- fp=3: s,t in distinct external source rows.

In particular, s or t off L is outside all four paired rows. The labels a,b occur in different Y rows: otherwise the reverse witness for Y_i, which demands two members of X_i from distinct other Y rows, must demand x and one of a,b. Its donor remainder on the line would contain the other member of a,b. The reverse mixed-witness lemma would then force that line to use the forward pair y,u and demand a,b, a contradiction. Similarly c,d occur in different Y rows. None of the four labels occurs in Y_i or Y_j. The groups of a,b,c,d in their Y donor rows are therefore singletons or cross pairs. By swapping a,b and c,d independently there are exactly three patterns: four singletons, one cross pair {a,c} and two singletons, or two cross pairs {a,c},{b,d}.

Retain the four source paired rows and all external source rows of s,t, and on the target retain the two centers and all rows holding a,b,c,d. There are at most six special rows at each endpoint. Each endpoint union contains the ten distinct marked labels, so the union of both special-row sets contains at most 26 points. Since k≥11, at least seven points remain outside the union. Choose one such point w1; its X row and Y row together contain at most five points. Choose w2 outside those two rows and the special union. Retain the two full spare rows at each endpoint. The spare labels are common to the endpoints and off L. The resulting local models have at most eight rows per endpoint. There are twelve common marked points; all other labels are anonymous and local to their own endpoint. They are distinct within one endpoint but we make no assumption about identifications between anonymous labels of different endpoints. This relaxation makes the certificate valid for every possible actual identification.

## 3. Exact witness choices and line constraints

For each of the four free-label patterns and three Y donor-group patterns, independently choose the reverse demanded pair from X_i and X_j and the reverse paired points from Y_i and Y_j. There are 3 choices of omitted point for each pair, giving 4·3·3^4=972 parameter tuples. The initial local basis rows are fixed as above, with anonymous labels filling the remaining positions.

The reverse mixed-witness lemma implies the following necessary restrictions. If Y_i meets L, its reverse witness must match. In any case the reverse witness avoids a,b: if it meets X_i, the mixed-witness lemma forces it to be the matching witness with both a,b as off-line demands. If it does not match it avoids all of X_i. The analogous restrictions hold for j. A reverse line consists of the selected pair and the other two points of each of the two donor rows of its demands. These must be three distinct rows, hence six distinct points, and the demands are outside that line. If the two reverse lines K,H coincide, their two centers on a cap-eight line imply each demands the other center's outsider, by the same four-demand saturation argument as for L. These are all the witness-specific exclusion rules.

A world is a collection of forced collinear subsets, forbidden-point sets on those lines, and known basis triples. Two forced lines having two common points coincide. Merge their positive and negative information. A contradiction is a line with more than eight known distinct points, a forbidden point, a known basis, or a merged K,H lacking the necessary mutual demands. The line L is fully known on X, and its marked membership is fully known on Y; all marked off-line points are forbidden from L. Each reverse line is fully known on the retained Y side. Synchronize only marked subsets of forced lines (at least two marked points) and marked basis triples between X and Y, to a fixed point. No anonymous identities are inferred. All these operations are necessary consequences in a simple rank-three matroid; they need not characterize realizability.

The independent checker constructs the 972 tuples, excludes 432 by the mixed restriction, 12 by the already-proved both-matching theorem, and 388 by forced-line contradictions. The remaining 140 roots are distributed as 13,13,57,57 among fp=0,1,2,3.

## 4. Adversarial certificate and exhaustive replay

A certificate node proposes at most three exchanges across the two endpoints making one indexed row equal, or at most six making both equal. The actual row swaps are explicit; both equal final triples use only marked points. At a node with a consistent forced-line world, check the candidate path as follows.

For each resulting triple along the path, in the order of exchanges (and with a fixed order for the two resulting triples), either it is a known basis or it may fail. For the latter, force it collinear, merge lines and synchronize common marked information. If this gives a contradiction the failure is impossible. Otherwise there must be a child certificate for that first failure. For all later failures record the earlier resulting triples as known bases, since an earlier failure would have been handled by its own branch. If none of the triples fails, the proposed swaps are legal and give the asserted equal rows.

Induction on the finite certificate tree proves that every actual matroid satisfying a root admits a splice of the required cost. No search heuristic, time limit, assumed completion of unspecified lines, or geometric realizability test enters this implication.

Artifacts (exact Git blob identifiers):

- [Constructor](../sims/cap8_mixed38.cpp): 126ecd5c277b56b43dc6890abe590683937f4185.
- [Independent set-based checker](../sims/check_cap8_doublecenter38.py): 6ac5da9de0d9a68ea6720b7d7e284537db8fba4e.
- [Gzip certificate](../sims/cap8_doublecenter38.cert.gz): 0c9c189baf62fa12fb4e8305b98d7e622ed2647a. Compressed SHA-256 3cd836c74898e98712c3dead89901be7aaeaff2f1d753e80a370fdbdf26cb9a3; uncompressed SHA-256 1e7060e3ec59104ee7abb26b60fe314a164c386c7f9124ff7a386d0bdd0ef782.

From the sims directory, replay with

    python3 check_cap8_doublecenter38.py cap8_doublecenter38.cert.gz

Replay output:

    roots 140 excluded 832 {'mixed': 432, 'matching': 12, 'line': 388}
    patterns {0: 13, 1: 13, 2: 57, 3: 57}
    stats {'nodes': 1082, 'goal1': 328, 'length3': 800, 'branches': 942,
           'leaves': 386, 'goal2': 282, 'length6': 282, 'goal0': 472}
    maximum depth 7
    all roots, moves, dependent branches and EOF verified

The checker does not import the constructor. It independently constructs the roots, performs set-based line merging and common-point synchronization, verifies every swap and final equality, verifies every possible consistent first-failure branch and checks the end of the certificate. The constructor uses integer masks and searches for candidate paths; it may be rebuilt for exploration with

    g++ -O3 -std=c++20 cap8_mixed38.cpp -o mixed8
    ./mixed8 1 0 26 2
    ./mixed8 1 26 140 2
    cat mixed8v3-0-26-2.cert mixed8v3-26-140-2.cert | gzip -n -9 > cap8_doublecenter38.cert.gz
    python3 check_cap8_doublecenter38.py cap8_doublecenter38.cert.gz

The particular supplied certificate, not a claim about search performance, is the proof artifact.

## 5. Finish

Every residual root yields one or two equal indexed rows after at most three times that number of exchanges. Deleting r equal rows, r=1 or 2, leaves a simple rank-three restriction with line cap at most eight. By minimum length its distance is at most 3(k−r−1); lifting the exchanges and reversing the target-endpoint exchanges gives at most 3r+3(k−r−1)=3(k−1), a contradiction. This proves the claimed all-length theorem.

For sharpness take the uniform rank-three matroid on 3k points and cyclically shift the ordered k disjoint triples. Any bijection of positions compatible with the endpoint partitions has cycles of length a multiple of k, hence at most three cycles. A transposition changes the cycle count by at most one, so at least 3k−3 exchanges are necessary. The uniform matroid satisfies the line cap, and k=1 is immediate.

Together with the line-deficit-twelve theorem, only maximum line size nine remains at length eleven. The unrestricted cap-nine and larger-cap problems, repeated elements, nonsimple matroids, higher rank, and the full original question remain open here. Independent persistent-identity review and external priority are pending; this is a proof with independently implemented certificate replay, not an end-to-end Lean formalization.
