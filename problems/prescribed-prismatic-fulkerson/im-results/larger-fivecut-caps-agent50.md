# Larger five-cut caps and an analytic gluing criterion

Agent50, 2026-12-06, issue #4092. Author-level partial theorem, independent review and external priority pending.

## Result

A smallest counterexample to the strengthened prescribed-spoke question (odd n>=5) is cyclically 5-edge-connected, and no cyclic five-edge cut has a side with 9,11,13,15,17,19,21,23,25 or 27 vertices. The previous [five-cut proof](fivecut-boundary-and-triples-agent50.md) handles m=4,5,6; the new exact support-pruned cap replacement handles m=7,...,13, where the side has 2m+1 vertices. This is not a resolution of the unrestricted question.

## Exact support pruning

Use the previous 35-state boundary model. A cap has red common-label path 0,...,m-1 with the extra crossing-spoke label x inserted at position i=0,...,m, and blue path an arbitrary permutation b of the common labels. Orientations are immaterial: reversing the blue path swaps C,D, reversing the red path relabels common labels j -> m-1-j, replaces i by m-i and swaps A,B. The smaller-cap library is closed under both operations. Thus one may require b[0]<b[m-1], and among that representative and its reversed complement choose the lexicographically smaller. All insertion positions remain enumerated, including symmetry-fixed permutations.

If the cap contains a common internal matched support U of size 2,4,8, the full prism is positive: size 2 is a common edge and lifts by smaller odd-prism induction; sizes 4,8 are the previously proved unconditional prescribed-cover support theorems. Here U consists only of common labels, excluding x, and has a perfect matching using internal cycle edges in each path. For each mask of size 2,4,8 on the red common-label path, its induced path has a perfect matching iff all maximal runs have even length; its matching is then unique. Precompute the bitmask of insertion positions i where no edge of that matching is broken by x. For each blue permutation enumerate disjoint edge sets of size 1,2,4 (indices spaced at least two apart). Their label masks determine all insertion positions eliminated by that support. This is exact; it cannot prune an actual minimal counterexample. An equivalent prefix DFS discards a prefix only once every insertion position is eliminated; it adds exactly the new matching supports that use the last appended edge.

## Smaller-cap containment on remaining instances

The cap sets at m=0,...,6 were generated exactly in the previous Python checker. Sort the 35 canonical states lexicographically as in that checker. The inclusion-minimal library of all smaller same-parity cap sets has even masks (hex) 7c0000000,68030181c,7bdf45898,680c0061c,6fbc49e58,7aff48658,6df345e98 and odd masks fe000,95ee06b,90e74f3,95fc18b,90f95d3,e01e0. Each is realized by a cap with m<=4 (m<=3 for odd), and can be verified directly from the prior exact Python enumeration by retaining only sets not strictly containing another same-parity set. The C++ replay uses these masks with the same canonical state order.

For every remaining (b,i), compute realizable cap boundary states until one entire smaller-cap set is contained. Generate all red-feasible spoke color sequences in normalized first-occurrence order, crossing x fixed to 0; each initial 2-set is tried. At each vertex choose a spoke color absent from the incoming pair, and advance to its unique complementary pair. Store every attainable red start/end pair by sequence. For each blue ordering of that sequence compute every attainable blue start/end pair by composing the two pretabulated half-path transitions. Store the resulting canonical boundary state bits. A stop with a contained library mask is a certificate of liftability (no search exhaustion claim is needed for successes); otherwise exhaust all red-feasible sequences. Normalizing the nonzero colors is legitimate because every cap coloring can globally rename them in order of first use. Both code paths use exact integer masks, no probabilistic step.

Local replay:
| m | normalized permutation/insertion cases before pruning | retained cases | containment failures |
|---:|---:|---:|---:|
|7|10176|64|0|
|8|91584|259|0|
|9|908160|712|0|
|10|9989760|2334|0|
|11|119761920|7634|0|
|12|1556904960|33254|0|
|13|21794734080|186211|0|

For m<=13 and n>=17, the opposite cap has m'>=16-m and the same parity. Replacing with an even m0 or an odd m1 (or larger smaller cap) leaves n'=m'+m_small+1>=5, since the worst odd case m=13 has m'>=3, and the worst even m=12 has m'>=4. Also n'<n. Minimality gives a prescribed cover of that substitute prism; containment ensures the original cap can reproduce its boundary state. This contradicts minimality. The exact support pruning separately excludes all removed cases. The unpruned full containment search additionally passed m=7,8,9,10 (10176,91584,908160,9989760 cases), but the support-pruned replay suffices for the theorem.

## Unbounded two-class cap gluing lemma

Suppose each side of a cyclic five-cut contains a nonempty common internal matched support U (possibly different sizes on the two sides), partitioned into two nonempty odd classes S1,S2 such that, in each of its two linear path orders, successive occurrences of each S_j have odd distance. Then the prism has a prescribed cover.

Proof: on either cap color all spokes outside U, including x, by 0, and S1,S2 by colors d1,d2. Let u,v be the remaining two colors. A single color can be placed on path edges by alternating between its prescribed spoke occurrences; an internal gap must be odd, and the incoming/outgoing dangling color occurs iff the initial/terminal run before/after a spoke occurrence has odd length. Colors absent from all spokes along a path have two alternate placements. For color 0, all intervening runs of U are even by the matching property; the initial and terminal runs are also even. Hence 0 is absent from both boundaries. If there are no 0-spokes on a path, its length is even and choose both boundary incidences absent.

The matched support has equal counts of even and odd path positions. Each odd alternating class has imbalance +1 or -1, so their initial (and final) position parities are opposite. On the odd-length path exactly one d-color appears on both boundary pairs and the other on neither. On the even-length path they appear at opposite boundaries, one each. Of the absent colors u,v, on the odd path choose opposite boundary incidences; on the even path choose one on both and one on neither. Each boundary therefore has two colors. At every vertex exactly four colors must be incident through path edges, so the sum of neighboring edge loads is four; induction from boundary load two gives load two on every internal edge. All spoke and path edges form a valid cap coloring.

On the odd path the two boundary pairs share one color d, and on the even path the two pairs share one color u, with d and u distinct. The color d is in one of the even-path boundary pairs, and u in one of the odd-path pairs. Up to renaming the four nonzero colors, the complete state is uniquely determined by these two binary choices: each path's two pairs cover three colors, and its nonshared colors are respectively u,v and d1,d2. For the cap whose red path is odd, the blue boundary containing d is fixed by the class parities and the identity of d; the red boundary containing u can be chosen arbitrarily by selecting the absent-color alternation. For the opposite cap the roles reverse: the red boundary containing the shared blue color is fixed, and the blue boundary containing the shared red color is arbitrary. Choose each arbitrary binary value to agree with the other's fixed value, after swap/reversal to the common orientation. Both caps realize the same boundary type, including crossing color 0. Relabel the nonzero colors on one side and glue. The argument when the red path is even is identical with the two roles interchanged. This proves an analytic sufficient condition at all sizes.

## Replay

Compile the two C++ sources in sims/ with g++ -O3 -std=c++17. For m=7,...,13 run:
    ./prune m dump > caps.txt
    ./contain m caps.txt
The first prints the total, retained count and permutation count to stderr; the second prints per insertion position exact assignment counts and failures, then totals. The previous Python checker reconstructs the smaller-mask library. No claim is made for all cyclic five-cuts; m2/3 and m>=14 remain in general. No additional original count.
