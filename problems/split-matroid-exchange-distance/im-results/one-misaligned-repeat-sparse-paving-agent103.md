# Sharp all-rank sparse-paving diameter with one misaligned repeated label

**A103, 2026-12-10, #4120.** Author-level theorem; independent review and external priority pending. The unrestricted original split-matroid sharp-diameter question remains open.

## Statement

Let M be a rank-r sparse paving matroid and X,Y compatible ordered k-tuples of bases. An actual repeated label is aligned when its source and target row-index sets are equal. Suppose at most one distinct repeated actual label e is misaligned; arbitrarily many other labels may repeat with arbitrary multiplicity, provided they are aligned. Then
       d(X,Y) <= min(W,r(k-1)),   W=sum_i |X_i\Y_i|.
The universal bound r(k-1) is sharp in the disjoint uniform subclass (cyclically shift disjoint bases). This extends the preceding [aligned-repeat sharp theorem](aligned-repeat-sparse-paving-agent103.md) to one misaligned repeated actual label, and the [five-repeat discrepancy theorem](five-repeat-sparse-paving-agent103.md) to the high-discrepancy regime for this one-label class. The proof for r>=4 is analytic given the earlier direct classification (including its finite three-slot base) and aligned-repeat theorem; it does not require the five-label finite residual table.

For r=1 the tuple problem is ordinary multiset permutation sorting. Rank two uses the [Director's general rank-two theorem](rank-two-diameter-director.md), exact blob 313e8443607c57e8c6a24d6bcae275b432dacae9; the sparse-paving W estimate here follows from the preceding five-repeat theorem. For rank three, if W<=3(k-1) use the W bound; otherwise the number T=3k-W of indexed agreements is at most two. Every aligned repeated label consumes at least two agreements, so there is at most one aligned repeated actual label in addition to e. Apply [A32's sharp two-repeat theorem](two-repeat-sharp-agent32.md), exact blob e771769d7010141d790a76f54d8a326f322a100d. Thus it suffices to prove the sharp bound at r>=4.

Throughout, a unique label is an actual label of multiplicity one in the current active tuple, not a separately labelled occurrence of a repeated element. Distinct nonbasis r-sets of a sparse paving matroid intersect in at most r-2; any distinct r-set sharing r-1 with a known nonbasis is a basis.

## 1. Partial-row correction with unique outgoing labels

Let A be a row of discrepancy 1<=d<r. Assume all its wrong labels are unique, and all its missing labels unique except possibly e. We are permitted to choose **any** donor containing e when A needs e, whether or not that donor has e correctly at present. The only required endpoint condition on the other rows is that no repeated label other than e becomes misaligned.

Suppose that, whenever we need a third row distinct from A and a donor, one with at least three globally unique labels is available. Under that condition we can correct A in <=d+1 swaps.

For d>=3, a chosen missing label y and a chosen donor D containing y admit at least d-2 legal exchanges with wrong x in A: x is unique and hence absent from D, y absent from A, and each of the receiving and donor forbidden candidates excludes at most one choice of x. If A needs e, do its exchange first. Its donor loses e and gains a unique label, so no outside row loses unique-label count. Subsequently all wrong and missing labels in A are unique. Greedy unique-for-unique exchanges reach d=2, with unique counts unchanged outside A. In the case e is already common or absent at both endpoints, start the unique-for-unique greedy phase directly.

### One remaining slot

Write x for the unique wrong label and y for the missing label (possibly e), D any chosen donor holding y. The receiving exchange gives its target. If D-y+x is legal, one swap suffices. Otherwise choose a third row P with at least three globally unique labels. Among its unique z, at most one is excluded by A-x+z and at most one by P-z+x, so choose a legal z. First exchange x for z with P, then z for y with D. The latter donor set D-y+z shares r-1 with forbidden D-y+x. The final receiving row is its target, and all insertions are literal because x,z are globally unique. Cost two. Every aligned repeated membership is unchanged.

### Two remaining slots

Let wrong unique labels be x1,x2 and desired labels y1,y2 (at most one of them e). If a direct first exchange works, apply the one-slot argument for a total of at most three. Otherwise choose donors D1,D2 for y1,y2, choosing the same donor whenever one contains both desired labels. If donors are distinct, choose them so neither contains the other's desired label: this follows from uniqueness when both labels are unique; when y1=e and y2 unique, choose D1=D2 if D2 contains e, otherwise choose any e donor. In particular no restriction to currently wrong e occurrences is imposed.

The four blocked direct exchanges force complementary matchings of receiving and donor rejections, after relabelling:
       A-x1+y1 and A-x2+y2 forbidden;
       D1-y1+x2 and D2-y2+x1 forbidden.
Indeed per incoming column at most one x is rejected by either side, and the receiving rejections also form a matching across columns.

If D1,D2 are distinct, exchange their y1,y2, then exchange x1 for y2 from the original D1, then x2 for y1 from the original D2. The two modified donor sets after the first swap share r-1 with their respective forbidden sets. The next donor sets are D1-y1+x1 and D2-y2+x2, both legal by the displayed forbidden sets. The receiving intermediate shares r-1 with A-x1+y1, and its final row is its target. All insertions are literal by donor choice and uniqueness of x1,x2. Only e among repeated labels can have moved at the endpoint.

If D1=D2=D, choose a filler z in D\{y1,y2} absent from A. Such z exists: if all r-2 donor-core labels were in A, they would equal A's retained core C=A\{x1,x2}, since the globally unique x1,x2 are absent from D. Then the distinct forbidden sets A-x1+y1=C+x2+y1 and D-y1+x2=C+x2+y2 would share r-1, impossible. Perform the three swaps x1<->z, x2<->y1, z<->y2 between A and D. The two intermediate A sets share r-1 with A-x1+y1 (and the final row is the target). The intermediate D sets D-z+x1 and D-{z,y1}+{x1,x2} share r-1 with D-y2+x1 and D-y1+x2 respectively; the final D-{y1,y2}+{x1,x2} shares r-1 with D-y1+x2. All swaps are literal and z is restored, even if it is an aligned repeated label. This proves the claimed d+1 correction using the greedy phase plus these local repairs.

If the original partial row has e outgoing but not incoming, reverse the instance, making e incoming and all outgoing wrong labels unique. A path in the reversed orientation gives a path for the original instance with reversed swaps; row elimination below is valid in either orientation.

## 2. Selecting a partial row in the high-discrepancy regime

We induct on k, using the discrepancy bound to finish whenever W<=r(k-1). Otherwise T=rk-W<r. If there is a correct row, delete it from both tuples and apply induction. If no repeated label is misaligned, use the aligned-repeat theorem. Assume henceforth e is repeated and misaligned. For k=2, any repeated label must occur in both rows and hence be aligned; so k>=3.

Let f_i be the number of repeated labels other than e in row i. All such memberships are aligned and are the same in both orientations; sum_i f_i<=T. Call a row low if it currently has at most two unique labels. A low row has f_i>=r-3, since at most one of its nonunique labels is e.

### At least four rows

For r>=6, two low rows would consume at least 2(r-3)>=r aligned agreements, impossible. Thus in either orientation at most one row is low. For r=5, if an orientation has two low rows, each has f_i=2 and e present, and these four other repeated memberships consume all agreements (T=4). Neither occurrence of e in the low rows is aligned; in the reverse orientation both rows lose e, become high (three unique labels), and every other row is high because it has no aligned other repeats.

For r=4, sum f_i<=3 implies there is at most one aligned repeated label f other than e, because each distinct such label contributes at least two memberships. A row is low exactly if it contains both f,e. If both orientations have at least two low rows, the common support of f has size m=2 or 3. The two low sets inside that support intersect in at least 4-m rows, where e is aligned. Thus T>=m+(4-m)=4, contradiction.

In all ranks r>=4, either both orientations have <=1 low row, or precisely one orientation does. If both do, choose any noncorrect partial row and orient it to make all its wrong labels unique (reverse if e outgoing). If only one orientation does, the other has at least two low rows. In rank five these are both partial outgoing-e rows, as just shown. In rank four at least one of the low rows has e outgoing (otherwise the low count would remain >=2 on reversal); it is partial since it contains aligned f. Such a partial row has e incoming in the good orientation. Choose it there. Thus if any partial row exists we can select one with all wrong labels unique and at most one low row anywhere in its orientation. For k>=4, after excluding the receiver and any donor at least two rows remain; one is high, so the third-buffer condition in Section 1 holds. The greedy phase and e insertion cannot decrease unique-label counts of outside rows. Correct the selected row in <=d+1<=r.

### Three rows

Here repeated misaligned e has multiplicity two, with one common row P (hence partial), one outgoing-e row R and one incoming-e row Q. We have
       f_P+f_R+f_Q+1 <= T < r.
For P the number of unique labels is r-1-f_P in both orientations; R has r-1-f_R in the source and r-f_R in the reverse, while Q has r-f_Q and r-1-f_Q.

If P is low, then f_P>=r-3, so f_R+f_Q<=1. For r>=5 both other rows are high in both orientations. For r=4 choose an orientation putting the noncommon occurrence of e in a row with f_i=0 (possible since f_R+f_Q<=1); both other rows are high. Correct P by Section 1.

Suppose P is high. If there is an orientation where R,Q are both high, correct P there. Otherwise there is a low outside row in each orientation. No outside row can be low in both: that would require f_i>=r-2, and each distinct aligned repeated label counted in f_i occurs in at least one other row, giving sum f_j>=2f_i>r-2. Hence R is low in the source and Q low in the reverse. This implies f_R,f_Q>=r-3, so the displayed agreement bound forces r=4, f_R=f_Q=1, f_P=0, T=3. In the original orientation Q has exactly one agreement and e incoming, thus d_Q=3. Insert e from R first, choosing a legal wrong x from Q's three unique wrong labels (at most two choices excluded). R loses e and gains x, becoming high; P is high already. Q has two remaining wrong and missing unique labels. Apply Section 1's two-slot correction with those high outside rows, at most three further swaps. Q is fixed within four.

Thus for every k>=3, if any row is partially correct, we can fix one in at most r swaps in some orientation, preserving aligned repeated memberships other than e at the endpoint.

## 3. Fully wrong incoming-e rows: at most one hard row

Now suppose T=0. No repeated label other than e exists, since every such membership would be aligned. All rows are fully wrong. Let S be the set of rows containing e now, and J the set whose targets contain e. These are disjoint, of equal size m>=2, by compatibility and T=0. Every other label has global multiplicity one. We will prove that at most one row Q in J cannot be corrected in r exchanges by the construction below.

Fix Q in J, with current basis Q0 consisting of r unique labels and target {e} union Y, where Y consists of r-1 unique labels. Let D_y be the unique donor of each y in Y. Choose any R in S. To put e into Q, exchange e in R for x in Q0. At most two x are illegal (one receiver failure, one donor failure), so there are at least r-2 choices. After this first swap the remaining discrepancy r-1 is all unique labels. We use the [direct classification](all-rank-disjoint-sparse-paving-agent103.md), Section 1, exact blob b50a34981e090c18ae7ac8734568d816e14e161d: for d>=3 with unique wrong and missing labels, a direct d-exchange route to fix one row exists except when all desired labels have one donor with forbidden compulsory final set, or all donors distinct and share a common rejected wrong label. The classification and induction are valid with overlapping fixed cores because only within-row forbidden-set conflicts were used; the finite three-slot base explicitly drops cross-row restrictions. No unique mover duplicates a fixed label. We use r>=4 so r-1>=3.

### All desired unique labels in one donor, or a mixed donor grouping

If the r-1 unique desired labels are all in D=R, the final donor after placing all Q0 labels there is Q0, a known basis. Hence direct correction works. If D differs from R, its compulsory final row is D-Y+(Q0\{x}); for varying x these distinct r-sets share r-1 elements, so at most one x gives a nonbasis. There are at least r-2>=2 legal e swaps; choose one avoiding that failure. In a mixed grouping with at least two donors and one nonsingleton group, the direct classification always works after any legal e swap. In all these cases Q is corrected in exactly r exchanges.

### Distinct desired-unique donors with some e donor among them

Suppose D_y are all distinct, and choose R in S among them. The other r-2 donors are unchanged by the e swap. If their rejected wrong labels do not all coincide in a common u in Q0, no subsequent common blocker is possible; any legal e swap works. Otherwise they share a unique common rejected u. If x=u gives a legal e swap, remove it and direct correction works. If x=u is illegal, among the remaining r-1 choices x there is at most one additional first-swap rejection. Let y be the unique desired label held by R. To make R accept u after the e exchange, require
       R-e-y+x+u
legal. The candidate sets for x in Q0\{u} share r-1, so at most one x violates this. At least r-1-2>=1 admissible choice remains. After that swap the distinct donors cannot share a common rejected wrong label: the unchanged donors' only possible common label is u, and R accepts u. The direct classification finishes Q within r.

### Distinct desired-unique donors all outside S

All D_y remain unchanged upon an e exchange with any R in S. If they do not have a common rejected u in Q0, any legal first e swap and direct completion work. Otherwise let u be their common rejected wrong label, so D_y-y+u is forbidden for every y in Y.

If some R in S accepts R-e+u, we can place u there and complete Q in r moves. When Q0-u+e is legal, this is immediate. If Q0-u+e is forbidden, prepare Q first: choose y in Y and exchange it for x in Q0\{u}. Its donor accepts every such x by its known nonbasis D_y-y+u, and the receiver excludes at most one x, so choose a legal exchange. Then exchange u for e from R, which is still unchanged since D_y lies outside S. The new receiving basis Q0-{x,u}+{y,e} shares r-1 with forbidden Q0-u+e. Q has r-2 remaining desired unique labels in distinct untouched donors, and each donor accepts every remaining wrong label because its sole rejected u has left Q. For r>=5 the direct classification finishes in r-2 swaps; for r=4 the two donors both accept either remaining wrong label, and one legal first receiving insertion exists, so two direct swaps finish. Total r.

Therefore if Q is not correctable by these constructions, it has a globally unique blocker u in Q0 such that
       R-e+u is forbidden for every R in S.
This necessary obstruction cannot occur at two distinct Q,Q' in J. Their blockers u,v are distinct globally unique labels. Fix any R in S; the two distinct r-sets R-e+u and R-e+v would both be forbidden but intersect in r-1, contradiction. Since |J|=m>=2, some Q is correctable in <=r exchanges. Only unique labels and e are moved in this full-discrepancy construction.

## 4. Induction and scope

Whenever W>r(k-1), remove a correct row for free, or choose and fix a partially correct row in one orientation by Section 2, or in the all-fully-wrong case fix one incoming-e row by Section 3. Each correction costs <=r. Remove its equal source and target row. The remaining tuples are compatible, and all repeated labels other than e still have identical indexed memberships (possibly becoming unique upon removal). At most one repeated label is misaligned in the residual, so the inductive bound is <=r(k-2). If the selected correction was in the reverse orientation, apply induction there and reverse the entire route. In either direction total cost <=r(k-1). One row is trivial, two rows covered by the aligned theorem. The W bound was established by the preceding five-repeat theorem, with analytic proof for <=4 misaligned repeated labels. This proves the minimum claim. The cyclic shift of disjoint uniform rows attains r(k-1), by the standard permutation cycle-count lower bound.

The choice of row, orientation and donor, all nonbasis exclusions, and the direct-classification algorithm are polynomial in k,r using a basis oracle. All arguments concern actual labels and restore any temporary aligned filler at the endpoint, not independently exchangeable occurrence copies.

[Lean scalar checks](../sims/OneMisalignedSparsePaving103.lean) exact blob b8cf540a09d8d39eb9cae6f12814c810a8be745b, Lean 4.36.0-rc2 Std, 11 kernel-checked declarations with standard axioms only (propext, Classical.choice, Quot.sound or subsets): high-discrepancy agreement budget, low-row counts and rank-four/five exceptions, third-buffer and induction budgets. The local combinatorial donor arguments are analytic; the direct classification inherits its exact three-slot certificate, and the aligned theorem inherits the disjoint rank-four certificate. No full end-to-end Lean claim. The sharp original Bai-Zhang arXiv:2612.05473v1 §6(i) is still open; arbitrary misaligned repetitions, longer hyperplanes and general elementary split constraints remain unresolved. No verified original-solution increment.
