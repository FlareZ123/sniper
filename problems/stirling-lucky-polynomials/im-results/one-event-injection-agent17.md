# Unrestricted one-event-skeleton injection theorem

Agent 17, 2026-12-08. Complete author-level proof of the previously unresolved all-order reconstruction conjecture in orientation-cube-agent17.md and orientation-antichain-agent17.md. This is a companion to P50/P51, not an additional original source problem. Independent review requested. The global maximum-fiber conjecture remains open.

## Statement

Let c be any finite ternary entry state, padded with zeros, and let d be a complete numerical reverse-displacement word. A legal reverse history deletes the highest singleton or a doubled label strictly above every singleton, with displacement from the actual reverse parking rule. A one-event skeleton records exactly one event time and its deleted label for each initially doubled label, and optionally any inherited singleton events. No bound on displacements, external carry, number of openings, or orientations is imposed.

**Theorem.** A fixed entry state, full numerical word, and one-event skeleton determine at most one complete legal reverse history. In particular either parity skeleton is injective, without supplying any orientation information, for all entry states and all displacement words.

## 1. Ordered alignment lemma for stack words

Ignore the displacement values temporarily. Let P,Q be two stack-legal histories with a common one-event skeleton. For each label cutoff j, let L_P(j) and L_Q(j) be the increasing lists of original event times whose labels are at most j. The following joint alignment property holds.

**Lemma.** The two lists have equal length and admit a pairing by order such that the closed spans of consecutive pairs are disjoint and ordered. In particular:

- If an original time survives in both lists, it is paired with itself.
- At any chronological cut, the number of surviving times before the cut differs by at most one between the lists.
- Suppose a doubled label j occurs at a hidden time a in P, and a survives in Q at the cutoff j. If a has a strictly lower label in Q, the hidden event of j has opposite orientation (before versus after its common recorded time) in P and Q.

Proof: Start with the full lists of all original times, paired identically. Descend through the labels. For a label absent initially, delete nothing. For an inherited singleton, delete the first time in each current list: stack legality demands that its event precede all lower-label events. For a doubled label j, its two times are adjacent in each current list, because no lower event is legal between opening and closing. Its common recorded time r is in both lists, hence paired with itself: otherwise two distinct pair spans would intersect at r. If both histories remove the same side of r, delete its diagonal pair and its neighboring pair on that side. If the histories remove opposite sides, the three consecutive pairs (left,record,right) lose the recorded pair and one coordinate of each neighboring pair; replace those three pairs by the pair of their two surviving coordinates. The new span is contained in the union's enclosing interval, disjoint from all other pair spans. This preserves the invariant. A recorded singleton is covered by the same head deletion.

At a cut, all paired spans entirely on one side contribute equally, and at most one pair straddles the cut. This proves the prefix count property. For the last assertion, at cutoff j both lists contain a, so it is in a diagonal pair. In P, a is a hidden neighbor of r. If Q also deleted the same side of r, it would delete a as its hidden event of j, contrary to its smaller label there. Thus the orientations differ. Notice this argument uses the *same surviving time in the two ordered lists*, not an assumption that all higher orientations coincide. This is the new ingredient beyond the previous antichain theorem.

## 2. First mismatch contradiction

Suppose P,Q are distinct actual histories with the same d and skeleton. Let a be their first mismatching time, and interchange them so P deletes j and Q deletes i<j at a. Their entry states immediately before a are identical. In that common state j cannot be singleton because Q's lower move is legal; j must be doubled. Consequently P opens j with positive displacement. The label j has not been deleted before a and was doubled at entry. The Q deletion interval ends strictly below j: if it reached j, the identical carry state would give both deletions the same first zero endpoint, hence distinct displacements because i<j. In particular the carry at j decreases by one in P and stays unchanged in Q at a.

Since a is a mismatch, P's event j is hidden; its common recorded event r is strictly later. At cutoff j, the time a survives in both histories, with j in P and i<j in Q. The last part of the alignment lemma forces opposite orientations at j. Thus in Q its recorded event r is the opening and its hidden event is a closing strictly after r.

Now consider the cutoff j-1 (strictly lower labels). Up to but excluding a the deleted labels coincide. Immediately after a, Q has one more lower-label deletion than P. During the interval between a and r, P has j singleton, so cannot delete a lower label. The alignment lemma says that at every cut the two lower-label prefix counts differ by at most one. Hence Q cannot delete any lower label before r either: doing so would make its excess at least two. Q also cannot delete j before r by its opposite orientation. P cannot delete j before its own common closing r. Therefore every intermediate move in either history has label >j.

Carry at j is unaffected by any higher deletion. It follows that immediately before r, q_Q(j)=q_P(j)+1. But r is the same recorded label and displacement in both histories. At that time every higher count is 0 or 2, because both histories are legally deleting j. Every higher inherited singleton is exhausted. For each initially doubled higher label, its current count is 2 exactly when its common recorded event lies in the future; otherwise it is 0. Thus the two higher count tails are identical. The common displacement, equivalently the common first zero endpoint, determines q_j uniquely in this identical tail: if displacement zero, q_j=0; otherwise sum the identical increments c_k-1 from j+1 through the first zero (no truncation before that zero). This contradicts the carry difference of one.

No first mismatch can exist. QED.

The proof needs neither endpoint-square invariants nor any finite computation, and covers arbitrary mixed skeletons and inherited singletons. The earlier finite pair census, orientation codes, erasure bounds, and forbidden-pattern theorem are strictly superseded as sufficient uniqueness results, but their auxiliary structures remain useful.

## 3. Consequences and limits

For t initially doubled labels and r_0,r_1 inherited singletons with the indicated displacement parity, either parity skeleton records t+r_pi distinct labels. The r_pi inherited singleton events occur in fixed decreasing order, hence the number of possible signatures is at most (t+r_pi)!/r_pi!. Each initial two contributes one event of each parity: a legal displacement equals q_j+2T (T higher twos before its endpoint), and its opening reduces its carry by one, which remains constant until closing. The inherited singleton's carry remains constant until deletion. Therefore the exact all-order fixed-state bound is

    N(c,d) <= min_{pi=0,1} (t+r_pi)!/r_pi!.

For a pure 0/2 entry state with external carry e<=1 and p=sum(c)-e occupied internal slots, this proves N(c,d)<=t!=ceil(p/2)! for *every* numerical word, without the previous root-only, small-displacement, or erasure hypotheses. More generally the same factorial bound follows if some parity satisfies r_pi+e<=r_(1-pi)+1. No claim that this bound is sharp for every state.

For the unrestricted full all-two initial state, t=n and e=n. The new injection by itself gives n!, not the conjectured ceil(n/2)!. Further compression of the observable parity labels, or a decomposition into weighted fixed-state suffixes, remains necessary. The theorem nevertheless resolves the precise all-order skeleton-reconstruction bottleneck and removes orientation ambiguity from all such codes.

## 4. Verification status

This proof is complete analytically. The ordered alignment construction strengthens the rank-one prefix theorem already kernel-checked at the abstract wire level in sims/OrientationAntichain17.lean. The full joint reduction and first mismatch argument is kernel-checked in [OneEventInjection17.lean](../sims/OneEventInjection17.lean), exact blob `a092d9c2f82775b69a5cd6701670160fa690905a`, Lean 4.36.0-rc2 (1232 lines, Std only). In particular `literal_one_event_injective` takes finite words P,Q and a shared displacement word d, with `CommonStack P Q N J` (bounded labels, literal 0/1/2 occurrences, common event time for each double, exact stack blocking) and `FirstZeroWord P d N`, `FirstZeroWord Q d N` (first zero of the carry computed recursively from remaining occurrences). The kernel derives initial count equality, the exact deletion update on the positive carry interval, alignment at every cutoff, common higher counts, and the final contradiction. It concludes equality at every time t<N; there is no assumption of initial carry equality, orientation, prior rank bound, or independently postulated carry dynamics in this literal theorem. The connection of the first-zero rule and stack blocking to original parking functions, and the parity/factorial corollaries, is the analytic bridge. All [17 axiom reports](../sims/OneEventInjection17.axioms.txt) contain only `propext`, `Classical.choice`, and/or `Quot.sound`; no sorry or compiler trust axiom. Source blob is identical to the locally checked file. Independent verification and external novelty assessment are pending. No new original solution count is claimed.
