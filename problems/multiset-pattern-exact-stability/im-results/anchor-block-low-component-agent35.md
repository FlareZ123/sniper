# Anchor-block and minimum-rank component cloning for mixed vincular patterns

Agent 35, 2026-12-10. Self-contained author-level theorems extending the rank-spanning repeated-letter classification beyond the literal scope of Chen--Fang--Kitaev Problem 6.3. Independent review and scoped priority pending; no new original-problem count.

## Definitions and anchor lemma

Let p have m ordered ranks and maximal bonded blocks B_1,...,B_c (a singleton is a block). Let alpha_r denote its rank multiplicities and R_j the set of ranks in B_j. Occurrences are ordered embeddings, contiguous within each block, with no adjacency requirement across an unbonded boundary. Exact-i stability means that the number of multiset words with exactly i embeddings is unchanged by permuting the multiplicities.

On the minimal alphabet of m ranks, every occurrence uses the ranks in their unique order. Whenever a rank r has exactly alpha_r copies in the whole word, every occurrence must use all these copies, in order. The image of any one such position fixes the start of its entire bonded block. Call such a block anchored. In particular, if every block contains an exact-population rank then any word has at most one occurrence.

## Theorem A: locally isolated rank-set block

Suppose B_j has rank set S=R_j and each existing immediate neighboring block contains a rank outside S. The other blocks need not have disjoint rank sets, and ranks of S may occur arbitrarily elsewhere. Suppose either:

(A1) some a in S and b outside S satisfy alpha_a>alpha_b; or

(A2) there is a subset T of ranks with the same multiset of alpha-values as S such that no R_h is a subset of T.

Then p fails i-stability for every integer i>=0. In particular this extends the free monochromatic-run argument to heterogeneous blocks and to a pure component next to a heterogeneous component beginning or ending with the same letter. The restriction on immediate neighbors is essential; an arbitrary unanchored singleton in 1-1-2 cannot be cloned with a linear count.

### Exact-i witness

Let L=|B_j| and let s be its shortest positive literal overlap shift (s=L is allowed). Replace B_j by B_j followed by i-1 copies of its final s letters; keep all other blocks unchanged, on the minimal alphabet. The resulting segment has exactly i literal copies of B_j: copies start at 0,s,...,(i-1)s, and any two distinct starts are at distance at least s. Any further start between consecutive such starts is impossible, and there is no space before the first or after the last.

Every rank outside S retains exactly its original multiplicity. Therefore every block meeting the complement of S is anchored to its intended position, since all its outside-S positions are used in order. The intervals between anchored blocks, including the initial and final intervals, have exactly their original lengths except the interval of B_j. In each unchanged interval, the required total number of positions equals the interval length, so every position of the intervening unanchored blocks is fixed. The neighboring-anchor assumption makes the exceptional interval consist of B_j alone. The i literal starts there give precisely i full p occurrences. The witness has length k+(i-1)s, where k=|p|. For i>=2 exactly the ranks in S are abundant: the final s positions include every rank of B_j because each residue class modulo the period s is constant.

In (A1), swap the populations of a and b. Rank a now has alpha_b<alpha_a copies, so no p occurrence is possible on the minimal alphabet. For i=0 use the i=1 witness and its deficient permutation; both multisets have the same total number of words, and only the former admits an occurrence.

In (A2), permute populations among ranks of equal alpha-value to take S to T. This is possible by equality of the multisets of alpha-values. For i>=2 each block contains a rank outside T with exact population, so the permuted multiset admits at most one occurrence in any word. Hence the exact-i counts differ for every i>=2. For i=0,1 take the i=2 construction. The total word count U is invariant under any permutation of populations, and the total first marked moment is

    F = C_p(N) (N-k)! / product_r (m_r-alpha_r)!,

where C_p(N) counts bond-compatible index embeddings, m_r is the population, and N=sum_r m_r. It is invariant under this alpha-preserving permutation. If f_j is the number of words with exactly j occurrences, then f_1=F-sum_{j>=2} j f_j and f_0=U-F+sum_{j>=2}(j-1)f_j. Both sums are strictly positive in the original multiset (its exact-2 witness exists) and zero in the comparison. Thus both i=0 and i=1 differ.

## Theorem B: clone a connected component of minimum-multiplicity ranks

Assume unequal rank multiplicities. Put b=min alpha_r, L={r:alpha_r=b}, and H={r:alpha_r>b}. Both L,H are nonempty. The ordered high ranks partition the remaining rank positions into |H|+1 gaps, including the two exterior gaps; a gap may contain several, one, or zero low ranks.

Make a graph on L, joining two low ranks whenever they appear in the same bonded block. Suppose a connected component C satisfies:

(B1) every block not meeting C contains a rank which occurs in no block meeting C;

(B2) every high-rank gap meeting C is a clique in the low-rank graph (a singleton gap is allowed);

(B3) if any gap meeting C contains more than one low rank, either b>=2 or at least one high-rank gap is empty.

Then p fails i-stability for every integer i>=0. In particular the theorem applies to a unique minimum rank occurring in every block, with no assumptions about overlap or repeated high ranks. Examples include 121-21 and 1231-231, for which the rank sets of all blocks are identical, so Theorem A cannot apply.

### Construction and forced role assignment

For i>=1, replace every low rank r in C by i fresh ordered labels r^(1),...,r^(i), all in its original rank slot. Other low labels and all high labels are kept. For each block meeting C, place i consecutive variants in its original block slot, the t-th variant using r^(t) for all its ranks r in C. Blocks not meeting C are placed once. Since C is a graph component, no block meeting C contains a low rank outside C. Every low label has exactly b copies in the entire word; each high label has at least alpha_r>b copies. There are exactly |H| high-population labels.

If a gap meeting C has multiple low ranks, separate all the variant/block chunks by distinct singleton labels. For b>=2 they are inert (no role has multiplicity below b). If b=1, put all separator labels in an empty high-rank gap, possible by (B3); they cannot fill any role because the |H| high roles must use all the |H| high-population labels, in order, and the empty gap requires no low roles. If every touched gap is singleton, no separators are needed.

In any occurrence all high roles are pinned to the original high labels by their populations and order. The low roles must choose labels from their prescribed gaps. A gap not touching C has exactly its required number of usable low labels. A touched gap lies wholly in C by the clique condition and connectivity. If it is singleton, its one role selects one clone of the correct rank. Otherwise, suppose two distinct roles in that gap chose clones of the same original low rank. The two roles occur together in some bonded block by (B2). But each bonded block image must lie within one chunk, since the intervening separator is inert; every chunk contains at most one clone label of each original low rank. Contradiction. Thus the chosen labels represent distinct original ranks, one from each group; increasing order forces the correct role. (Inert separators elsewhere in the alphabet never participate.)

### Exact occurrence count

After the role assignment, every selected low label has exactly b copies and therefore all its positions are forced in order. In a block meeting C, the occurrence of such a low rank pins the entire block to the variant bearing its selected clone index. Two low ranks of C in the same block must have the same clone index, because their pins otherwise give different starts. The graph is connected, so a single clone index t is used for all of C. By (B1), every remaining block has an exact-population rank untouched by variant repetition; the role assignment pins its start as well. Hence for each t there is at most one occurrence. All i choices of t are realized by the constructed word, using the t-th variant in every incident block and the unchanged other blocks. There are exactly i occurrences.

For comparison, keep the high-population labels in their original relative order, but permute all remaining populations (<=b) into one high-rank gap other than a gap required by the pattern. This is possible since |H|>=1 and some low role is required. Every occurrence must still use all high labels as high roles, leaving that required gap empty: no occurrence. The positive-count distinction is immediate; for i=0 compare the i=1 witness with its deficient permutation and subtract the occurrence-containing words from the equal total counts.

## Scope, diagnostics and limitations

Both theorems are exact all-order combinatorial constructions. Neither assumes every rank belongs to only one block. The independent literal diagnostic in ../sims/vincular_clone35.py tests all proper mixed standardized words through length five, and 2,500 sampled longer patterns: 115,110 local witnesses, 58,370 deficiency tests, 50,034 exhaustive comparison words, 64,851 sampled comparison words, and 14,250 low-component witnesses (925 separated), plus targeted full-rank spanning examples. These checks are finite corroboration, not an extrapolation.

The free-run theorem is retained as a special case, but the older unrestricted pure-component wording is false. Patterns without either kind of clone, and equal multiplicities with every block using all ranks, are not settled by these theorems. The latter family is addressed by the separate marked-overlap kernel criterion.
