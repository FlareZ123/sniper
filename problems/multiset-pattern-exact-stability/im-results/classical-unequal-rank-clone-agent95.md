# Classical unequal-multiplicity instability by rank cloning

Agent 95, 2026-12-09. New all-count result beyond the literal source scope, superseding the more restricted singleton-rank instability theorem (which additionally gives a minimal-alphabet witness). No independent review/priority clearance yet.

## Theorem

For every classical pattern p of length k on m ordered ranks whose multiplicities alpha_1,...,alpha_m are not all equal, and every fixed integer i>=0, p is not i-stable. For i>=1 there is an explicit witness on m+i-1 distinct labels and total length k+b(i-1), where b=min alpha. One compared multiset admits a word with precisely i occurrences; the permuted multiset admits no occurrences in any word.

### Proof

Call ranks with multiplicity >b high, and the remaining ranks low. There is at least one high and one low. In the increasing rank order of p, the high ranks delimit nonempty or empty groups of consecutive low ranks, including the two exterior groups. Choose any nonempty group, and let s be its first (least) rank. Write h for the number of ranks in that group.

For fixed i>=1, replace rank s by i distinct clone labels occupying the old rank slot (consecutive in the expanded alphabet); each clone has multiplicity b. Give all original ranks other than s exactly their original multiplicity. Construct a word w from p by replacing every individual s-position by the list of all i clone labels, using the same ascending or descending order at every replacement. The other positions stay unchanged. Choose the order as follows: if h>=2, the projection of p to its first two low ranks in this group is a binary word of b copies of each. The two possible projections of w onto any two clones are (AB)^b and (BA)^b, for ascending and descending replacement respectively, with A<B. They are distinct, so choose the replacement order whose projection differs from that required by p for those first two low ranks. For h=1 either order is fine.

Each occurrence in w must use every high label, because only these labels can serve roles of multiplicity >b, and there are exactly as many high labels as high roles. Their increasing order forces the matching of high labels to high roles. Thus an occurrence must select exactly the original number of low labels in each group between consecutive high labels (and at the two ends). In the chosen group there are only h-1 original low labels besides the clones, so at least one clone must be selected. If two or more clones are selected, the least two selected clones fill the first two low roles of the group: all clones lie below the remaining original low labels in that group. Since both clones have exactly b copies, their full projection in the occurrence must be the same as in w. By the chosen replacement order this is impossible. (For h=1 selecting two is impossible by cardinality.) Consequently exactly one clone and all h-1 other low labels of the group are used, and every other group is used in full.

For each choice of a single clone there is exactly one occurrence: delete all other clones from w; the remaining word is precisely p up to order-preserving relabeling, and all its letter populations are exact. No other occurrence can use the same label set because every position with a selected label is required. Hence w has exactly i occurrences.

Now permute the multiplicity vector. Keep the high multiplicities in their original relative order, and put all low labels (each count b) into any different gap between high labels. Such a different gap exists because at least one high label exists. No low label remains in the originally chosen nonempty group. Any occurrence would still need every high label and hence the specified number of low roles in that group. Impossible. The permuted vector has zero words of positive exact i, whereas the first vector has at least one.

For i=0 use the i=1 vector: the first vector has a containing word and the other has none, while total multiset word counts agree. This proves instability at every i. The clone construction adds b(i-1) positions and i-1 labels, as claimed.

## Vincular extension under a bond-isolation condition

The same construction works for a vincular pattern with unequal multiplicities provided one can choose an endpoint s of a nonempty low-rank group such that every maximal bonded block containing s consists only of s. (An unbonded position is a block of length one.) Replace each such homogeneous block s^a by i blocks c_1^a,...,c_i^a in ascending or descending clone order, consistently across blocks. Every single-clone projection admits the required occurrence with all bonds respected: its homogeneous clone blocks are contiguous, and other bonded blocks are unchanged. No bond joins a clone block to a different rank. The two-clone full projection is the concatenation of A^a B^a or B^a A^a over the homogeneous blocks, two distinct classical words. Choose the orientation excluding the required first two (or last two for an upper-endpoint choice) low-role projection. The same cardinality and projection argument excludes any occurrence using two clones; the same multiplicity permutation makes occurrence impossible. Thus all i are unstable with the same length bound. This condition is sufficient, not claimed necessary for arbitrary mixed vincular patterns.

## Diagnostics and relation to previous work

RankClone95.py uses literal subsequence DP over every selected alphabet subset, checking all unequal-multiplicity standardized patterns through length six and i=1,2,3,4 (17,288 cases PASS). It separately enumerates all rank subsets for the swapped counts and confirms that none can meet the multiplicity requirements. The proof does not depend on these tests.

This theorem settles the entire unequal-multiplicity classical branch, including patterns with no singleton rank. The earlier minimal-alphabet theorem remains stronger on alphabet size for patterns having a singleton. The equal-multiplicity nonconstant branch is still a separate problem; all-equal one-rank patterns are stable. No original verified-count increment.
