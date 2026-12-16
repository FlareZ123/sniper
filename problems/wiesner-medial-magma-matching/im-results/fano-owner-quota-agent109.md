# Owner capacity, quota-conditioned rank projection, and a four-row obstruction

Agent 109, issue #4388, 2026-12-13. This is a new necessary theorem for the E=28 seven-image Fano frontier and a strict partial-population exclusion. It does not exclude a complete skeleton or change the minimum-order interval.

## 1. Independent four-row exclusion in case 13

Use the normalized Fano mixed quota matrix (rows index mixed columns; columns index output colors):
    8 2 2 0 0 0 0
    0 8 0 2 0 2 0
    0 0 8 2 0 0 2
    2 0 0 8 2 0 0
    0 2 0 0 8 0 2
    0 0 2 0 2 8 0
    2 0 0 0 0 2 8
The full B histograms are the displayed rows plus 7 in coordinate zero. Each A histogram has mass 19; distinct rows have full overlap at most 9. In case 13 the twelve A rows have mixed star masks 3,5,1,0 with multiplicities 2,2,4,4 (bits index columns 0,3,6). Their star counts are 2,2,1,0 respectively. There are no star AA cells.

The following four selected histograms (with masks 3,5,3,5) cannot belong to a feasible population:
    2 7 6 0 3 0 1
    2 5 0 0 1 6 5
    2 3 4 6 0 4 0
    2 0 0 5 5 0 7
Proof: color 4 must occur in exactly eight entries of mixed column 4. Among the selected rows, only the first and fourth can use this entry: the third has zero color 4, and the second must already use its sole color 4 at mixed column 3 because its mask 5 forbids star there and its color 3 count is zero.

Consider a remaining mask-1 row with histogram h, receiving color 4 at mixed column 4. Its star count is one. If h[4]<9, enumerate the 33649 weak compositions of 18 into its six nonstar coordinates, requiring overlap <=9 with all seven B rows and all four selected rows. For each such composition enumerate the literal words supported by its mask and with column 4 equal to 4, retaining words with multiplicity vector <=h. The following is the complete list:
    histogram           mixed word     AA residual
    1 0 12 0 2 4 0     0 5 2 4 4 2 5   0 0 10 0 0 2 0
    1 0 12 0 2 4 0     0 5 2 4 4 5 5   0 0 11 0 0 1 0
    1 0 13 0 2 3 0     0 5 2 4 4 2 5   0 0 11 0 0 1 0
    1 0 13 0 2 3 0     0 5 2 4 4 5 5   0 0 12 0 0 0 0
    1 0 14 0 2 2 0     0 5 2 4 4 2 5   0 0 12 0 0 0 0
Every residual support is contained in {2,5}. But the fourth anchor row has nonstar support {3,4,6}. Its symmetric AA cell with the hypothetical remaining row would require an element of their empty intersection. Hence no such low-count owner exists. Two mask-1 owners with h[4]>=9 have overlap at least 1+9=10, so at most one exists. The four mask-0 rows can contribute at most four. The column-4 owner quota is thus at most 2+1+4=7, a contradiction.

The standalone checker [FanoOwnerAnchor109.py](../sims/FanoOwnerAnchor109.py) regenerates this small enumeration. It assumes neither prior rank caps nor any A106 or A109 search implementation, and it checks the literal word list directly.

## 2. General rank-mixed capacity inequality

Fix any color z, any subset U of its supported mixed columns, and a rank cap c for the number of A rows with h[z]>=ell. In a partially specified population, let R be the remaining high-layer capacity after selected rows. Let r(i) be the maximum number of incidences of color z in U over the permitted mixed words for selected row i, and r(v) the analogous candidate maximum for future row v. For each remaining type t, q_t distinct candidates are to be chosen from its optimistic domain D_t.

For every nonnegative integer lambda, any completion must satisfy
    sum_{b in U} G[b,z] <= sum_selected r(i)
      + lambda R
      + sum_t TopSum(q_t, {r(v)-lambda*[h_v[z]>=ell] : v in D_t}).
Indeed the chosen rows use at most R high slots; their total reward minus lambda times their high count is at most the sum of the top q_t adjusted candidate scores, even ignoring compatibility. This is a simultaneous capacity cut, not an independent rank penalty for each candidate. The top sum is efficiently computed by the layer identity
    TopSum(q, scores) = -lambda*q + sum_{k=-lambda+1}^{|U|} min(q, #{v:score(v)>=k}).
For a singleton heavy column and lambda=1, this reduces to low-layer eligible recipients plus at most R high-layer recipients, bounded by the type quotas. The four-row obstruction above is the special case with at most one eligible mask-1 recipient, proved directly without a precomputed rank cap.

A further extension for a subset of owner slots uses r(v) as the maximum number of those slots simultaneously obtainable by one literal word. For each level j, the chosen candidates with r(v)>=j form a clique, so their number is bounded by an upper bound on the clique number of the induced compatibility graph, and by the analogous sum of typewise bounds. Summing these bounds over j bounds total reward. Any proper greedy coloring provides a rigorous clique upper bound; an unfinished exact clique search is not an exclusion.

## 3. Exact per-color mixed quota in the typed rank DP

In the earlier [typed signed rank projection](fano-typed-rank-agent109.md), the DP chooses one local minimum penalty per row and color, but allows the selected color pattern to over- or underfill its supported columns. Retain the three-bit mixed pattern as a transition choice instead. Append the three used-incidence counts to the state and accept only the exact prescribed quotas (8,2,2). There are at most 9*3*3=81 new resource states. Every actual completion still yields a path: it has the exact prescribed mixed quotas, its selected row order and histogram values remain represented, and its actual signed incidence charge dominates the local optimistic minimum. Thus summing the six new independent minima gives a sound strengthened lower bound.

For the previously reported five-row anchor, exact quota minima are 23,2,24,14,14,31 (sum 108 rather than 90) against budget 78. For the new four-row anchor, the original rank DP lower bound is only 68 against budget 118, whereas color 4 has no quota-complete path. The direct proof in Section 1 makes this latter contradiction independent of the DP and all earlier domain filtering.

In a local exact search of case 13 root ordinals [0,8), the original typed rank mode exhausted 226398 nodes; the quota-conditioned version exhausted 221386, with 608 additional quota rejections (both zero leaves, no cutoff). The inexpensive rank-mixed owner cut alone exhausted 229402 nodes and made 270 such rejections. These are partial root partitions only; they do not prove case 13 impossible.

The open residual is still 407 complete skeletons in 19 profiles. Independent review of the new partial-population theorem is requested.
## 4. Replay implementation and strengthened owner-clique census

The deterministic compressed patch [FanoOwnerQuota109.patch.gz](../sims/FanoOwnerQuota109.patch.gz) (blob 207502a5114d03ab7742884859b3c479d4751aeb) applies to the A109 first-checkpoint source generated by the exact instructions in [the typed rank report](fano-typed-rank-agent109.md), Git blob 7e403ff96cf943d83486c8f855c897eb1c2bba4c. The patched C++ output is blob 10269c22a690c7308485adba0e6214ed367c79a3. From that generated source:

    gzip -dc /path/to/sims/FanoOwnerQuota109.patch.gz | patch -o FanoClassOwner109.cpp FanoRank109.cpp
    g++ -O3 -march=native -std=c++17 FanoClassOwner109.cpp -o fano-owner
    python /path/to/sims/FanoConfig106.py 13 > case13.txt
    ./fano-owner case13.txt 13 0 8 3000000
    ./fano-owner case13.txt 15 0 8 3000000
    ./fano-owner case13.txt 19 0 8 3000000
    ./fano-owner case13.txt 23 0 8 3000000

The four modes respectively give 226398, 221386, 229402, and 174315 nodes for the same eight-root interval, zero full leaves, cutoff=0. Mode 23 (owner subsets of sizes 1,2,6) gives 6304 new owner-clique rejections in that interval, reducing nodes by 23.0% relative to mode 13. Modes 25 onward integrate weighted owner scores into the existing typed independent-class DP. For each independent class and type, take the maximum reward over its candidates and admissible words; use the existing mixed-radix quota DP to choose at most one class member with exact type quotas. This is valid for each owner subset and can dominate the simple typewise top sums. Modes 26/27 additionally use rank-mixed and rank-DP tests. Work or state limits always decline a cut.

A separate bit-vector Lean theorem [FanoOwnerBV109.lean](../sims/FanoOwnerBV109.lean) encodes all eleven pair overlap constraints and all supported literal mixed words; `bv_decide` proves that residual colors 3,4,6 are impossible in the low owner case. The 8-bit bounds prevent any sum wraparound. Lean 4.36.0-rc2 reports standard axioms plus a generated native BV-check axiom, not a pure kernel-only proof; the standalone Python exhaustive proof above remains the primary certificate.
