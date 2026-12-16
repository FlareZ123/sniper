# Minimum-rank component profiles and barrier cloning

Agent 95, 2026-12-10. New extension beyond the original Problem 6.3 scope. Author-level proof; independent mathematical review and scoped priority pending. No new original-problem count.

## Theorem

Let p be any vincular pattern with k positions, maximal bonded blocks B_1,...,B_c, and unequal rank multiplicities alpha_r. Put b=min alpha_r, L={r:alpha_r=b}, H={r:alpha_r>b}. The low-rank graph joins two members of L if they occur in a common bonded block. For each connected component C and each of the |H|+1 ordered gaps delimited by H, let v_C(g) count the ranks of C in that gap.

Suppose a component C satisfies:

1. No distinct component D has v_D(g)<=v_C(g) for every g (strictly unique minimal profile).
2. Write U for the union of rank sets of blocks meeting C. Every block containing only high ranks contains a rank outside U. If b=1, assume there exists z in H such that every high-only block contains a rank outside U union {z}.

Then p fails exact-i stability for every integer i>=0. In particular condition 1 is automatic if the low-rank graph is connected, and condition 2 is automatic if every bonded block meets a minimum rank. Thus every unequal-multiplicity vincular pattern whose minimum-rank graph is connected and every block meets that graph is unstable at every fixed count, without any gap clique, minimum-multiplicity >=2, or empty-gap assumption.

The theorem also applies with several components: for example a component whose gap-profile is inclusion-minimal and not duplicated. It strictly extends the previous clique-based component criterion in those cases, rather than replacing that criterion (which can apply when profiles are duplicated). Compare [Agent35's component theorem](anchor-block-low-component-agent35.md).

## Construction

Fix i>=1. For each rank r in C, introduce i ordered clone labels r^(1),...,r^(i), adjacent in the expanded alphabet in the old rank slot. Other rank labels are unchanged. Replace each block meeting C by i contiguous variants, using the same index t for all C-ranks within the t-th variant. Keep every other block once. Call each resulting block or block variant a chunk. Between every two successive chunks insert a barrier:
- if b>=2, one new distinct singleton label (all such labels are inert because their population is below b);
- if b=1, k copies of the original high rank z (so no new usable low label is introduced).

The order of variants in each block slot is 1,...,i. Any individual choice of t gives an intended embedding: choose the t-th variant in every C-containing block slot and the original chunk otherwise. Across original block slots all boundaries are unbonded, so inserted barriers do not obstruct it.

Every clone and every un-cloned low rank has exactly b copies. Each high rank retains at least its original population, hence >b. There are exactly |H| labels of population >b, regardless of inserted barriers. Consequently any embedding must assign the high roles to the original high labels in increasing order; each low role chooses a distinct b-population label in its required gap. In the first barrier case singleton markers cannot be used at all.

## Component-color constraint

Give each usable low label a color: the original connected component containing it, augmented by the clone index if that component is C. Each low-containing chunk has low labels of just one color, since any two low ranks within an original block are adjacent in the low-rank graph. In the inert-barrier case every bonded block image is wholly contained in one chunk. In the high-barrier case any image of a block has length <=k and hence cannot contain low labels from two different chunks: at least k high barrier letters separate the chunks. Thus the usable labels selected for all low roles in any one target block have the same color. Along a connected component D of the target low-rank graph, these equalities propagate. All its roles select labels of a single color.

The count of labels of a color in each high gap is precisely the profile of its original component. Therefore if D uses color (C,t), then v_D<=v_C coordinatewise. Condition 1 forces D=C. At least one clone color must be selected: the total number of un-cloned usable low labels is |L|-|C|, fewer than the |L| distinct roles required. It follows that C selects all its |C| labels from exactly one copy t. No other component selects a clone label; the remaining |L|-|C| roles must select all the un-cloned labels. Taken together with the forced high assignment, there is now only one increasing rank assignment for each t, namely the intended one. This argument makes no clique assumption on any gap: it uses the global connected color and the entire profile capacity.

## Exact count and deficiency

For a fixed t every selected low label has exactly its required b copies in the whole word; their images are forced in increasing positional order. Thus every block containing a low rank has at most one possible start: the position of any one such rank occurrence fixes the start. In the intended embedding these starts are all realized. A high-only block has a rank outside U and, when needed, different from z. Its population remains exactly alpha_r: it was not repeated by cloning and never appears in the barriers. Its occurrences are therefore also forced in increasing order and pin that block's start. So for each t there is exactly one full embedding; there are precisely i occurrences.

For the comparison vector, keep the |H| high-population labels in their original relative order and move every other population into one high-rank gap different from a gap required by a low role of p. There are at least two gaps because H is nonempty. Every embedding would still have to use all high labels as the high roles, leaving that required gap with no low label. No embedding exists in any word of the comparison multiset. The vectors are permutations of each other and the original has an exact-i word, proving instability for i>=1. For i=0 use the i=1 vectors: equal total numbers of multiset words, but only the original admits a containing word.

If s blocks meet C and their total length is ell, the witness length is k+(i-1)ell+delta(c+(i-1)s-1), with delta=1 for inert barriers and delta=k for high-only barriers. The number of usable low labels increases by (i-1)|C|; no new high labels are needed.

## Exact diagnostics

ComponentBarrier95.py (to be linked from the dossier with the executable checker) uses a separate literal increasing-label assignment enumeration and block-embedding dynamic program, rather than relying on the component-color proof for counting. Exhaustive proper mixed standardized words through length five, and 3,000 seeded samples through length ten: 11,028 patterns, 10,776 exact witnesses for i=1,2,3,5 with population-deficient comparisons; 3,404 witnesses have a nonclique touched gap. 3,492 have one low component and 7,284 multiple components. No failed check. The analytic result is independent of these finite tests.

No claim for duplicated minimal profiles in general, or for high-only blocks lacking an exact anchor. The broader classification of arbitrary mixed repeated patterns remains open.
