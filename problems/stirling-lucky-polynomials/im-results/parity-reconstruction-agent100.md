# Parity reconstruction and the all-state two-displacement factorial bound

Agent 100, directed #4168, 2026-12-07. New analytic companion to P50/P51, not an additional original solution. This extends the preceding [root-only forest theorem](root-only-forest-agent100.md) in a different direction: arbitrarily many non-root pairs are now allowed, but all remaining displacements must be at most two.

## Statement

For a fixed ternary reverse count state c, let p=sum(c)-q_n be its remaining number of occupied internal slots, as in the actual parking reverse model of A76. If a prescribed remaining word w uses only 0,1,2, then

    N(c,w) <= ceil(p/2)!.

This holds for arbitrary initial singletons, arbitrary order, and any number of newly opened non-root labels. The bound is sharp over states (independent 20 pairs, optionally a final two, and binary output pairs). No restriction on the history by which the state was reached is needed. It is not a bound for unrestricted words or weighted sums over different entry states.

We prove first a general combinatorial reconstruction theorem for unrestricted displacement words, then show that the small displacement cap forces its orientations and supplies a stronger chain count.

## 1. General fixed-orientation parity reconstruction

In the reverse count model, a legal move opens a two above all current singletons, or closes the highest singleton. Let b be the first zero carry at or after j and d=b-j its displacement. The local identity from the root-only theorem is d=q_j+2T, with T the number of twos strictly above j through b; it holds also for zero. Each initially-two label has one odd and one even displacement, because its lower-boundary carry is unchanged between its opening and closing. Each initial singleton's displacement parity is fixed by its initial carry. An orientation of an initially-two label specifies whether its odd event is the opening or the closing.

**Reconstruction lemma (unrestricted values).** Fix a state, a remaining displacement word, and the orientation of every initially-two label. Fix either parity pi. The ordered labels at positions of parity pi uniquely determine the whole path, within this orientation class.

Proof: Suppose two histories have identical prescribed word and recorded parity labels. The time of every recorded event is therefore identical in both. Each initially-two label has exactly one hidden (opposite-parity) event; any unrecorded initial singleton has one hidden event and no recorded one. If the histories differ, let j be the greatest label whose hidden event time differs, and let those two times be a<b. Every event time at labels greater than j is identical in both histories.

If j is a two with hidden opening, the recorded closing time r is later than both a,b by the fixed orientation. At time b the history with opening at a still has singleton j. It cannot delete a lower label, cannot delete j (its close is r), and cannot delete a higher label (all higher event times agree, while the other history deletes j at b). Contradiction. If the hidden event is a close, the recorded opening r is before a,b. At time a the history with close at b has the same blocking singleton and again has no legal move. If j is an initial singleton with hidden event, the same time-a obstruction holds since it remains singleton until b. These exhaust the possibilities. No geometric assumption or finite computation enters this lemma.

In particular, writing t for the initially-two count and r_pi for initial singleton count of parity pi, each orientation class has size at most (t+r_pi)!/r_pi!, since the recorded labels are distinct and inherited singleton labels occur in fixed decreasing order. Any additional fixed chain order on recorded labels may be imposed in this permutation count. The lemma does not claim that orientations are fixed by a general numerical word; this is precisely where a general application still needs work.

## 2. A cap of two forces every type

Assume w is admissible and all its entries are at most two. A carry at least three cannot be decreased by such moves: a move at j decreases q_i on [j,b), and every affected q_i is at most b-i <= d. Hence all initial and later carries are at most two.

While any initially-two label i is still a two, its q_i cannot change. A move at a smaller j affecting it would have d=q_j+2T>=3 because T includes i and q_j>0. Moves above i do not change q_i. Likewise the carry of an initial singleton remains unchanged until its deletion, and after a two opens its new singleton carry q_i-1 stays fixed until its close. At any positive legal move, the formula d=q_j+2T<=2 forces T=0, d=q_j. Therefore the exact types of every label are forced by the **initial** state:

- a two at q_i=1 is A, with pair (1,0);
- a two at q_i=2 is B, with pair (2,1);
- an initial singleton has sole output q_i in {0,1,2}.

In particular all orientations are fixed, including in the presence of inherited positive singletons. Write A,B for the counts of the two types and r_0,r_1,r_2 for the inherited singleton counts.

## 3. Descending excursion chains

Consider any initial positive carry excursion, including the final one closed by the appended zero tail. It has exactly one A two, at the root where the carry rises from zero to one; every other two of that excursion is B. Its positive initial singletons are at heights one or two. In every bounded completion, all nonzero labels in that excursion must be processed in strictly decreasing order, each label completing all its remaining events before a smaller label in the same excursion can be touched.

Proof: If a smaller label j is deleted while a higher label of the excursion survives as a singleton, stack legality already fails. Otherwise a surviving higher label is a two. Suppose the deletion at j is positive and some zero carry boundary now separates j from that surviving higher two. Choose the first surviving nonzero label l after that boundary and at or before the two. With no higher singleton eligible at this step, l is a two and its preceding carry is zero, so its q_l=1. But it is strictly above the initial root of this same initial excursion, so it was a B and its carry must still be two, contradiction. Thus every such surviving higher two is in the positive interval of j, and d=q_j+2T>=3, again impossible. A zero deletion in the original positive excursion can only close an A that was previously opened; a higher surviving label at this close would have survived at its earlier positive opening, already ruled out. This proves the claimed chain order. Idle singleton labels at zero carry need not be included in these excursion chains; their relative order is fixed globally.

For a pure {0,2} state the recorded labels consist of t=A+B distinct labels, each initial excursion of size s supplies a fixed descending chain, and the parity reconstruction bound strengthens to t!/product s!. This proof includes non-root (2,1) pairs.

## 4. Factorial bound, all states

Put t=A+B, r_even=r_0+r_2, r_odd=r_1, e=q_n (thus e<=2), and p=2t+r_even+r_odd-e. The reconstruction lemma permits either parity, so

    N(c,w) <= (t+min(r_even,r_odd))!.

If e<=1 this is at most ceil(p/2)!. If e=2 and r_even differs from r_odd, it is still at most ceil(p/2)!. Only the case e=2 and r_even=r_odd=s needs a further factor.

Because q_n=2 and the maximum carry is two, c_n cannot be zero. If c_n=1, this highest singleton is the only possible first deletion. Its fixed displacement is two, an external move. After it, e=1 and p is unchanged, so the preceding case applies to the remaining fixed word.

Now let c_n=2. This is a type-B label, with outputs 2 then 1, and both are external. The pair is adjacent in every path, since no higher label can be opened between its two occurrences. The first move is at n+2, the second at n+1: q_(n-1)=1 and no lower operation in the same excursion precedes this pair, by the descending-chain lemma. Any previous moves are in separate excursions or at idle singletons; they do not affect its carry interval, and its own operations cannot affect any earlier label. Thus remove this adjacent pair from the history and its two output positions from w, equivalently commute it to the front and drop it. The resulting path starts at c* obtained by setting c_n=0. It has e*=0, the same p, t-1 twos and all original singleton labels. The remaining carries at labels <n are unchanged. For each possible position of the external pair this deletion is injective (reinsert the fixed label twice at that position).

There are at most K=B+r_2 candidate positions, since each output 2 is either a B opening or a height-two inherited singleton. Use the even-parity reconstruction on c*: the number of recorded labels is h=t-1+s=ceil(p/2). Each positive initial excursion of c* still has one A root, and its even-parity chain contains that A plus its B labels and its height-two inherited singletons. If the numbers of these additional labels in the distinct excursions are k_i, their sum is B-1+r_2=K-1. The chains are disjoint, and the recorded parity sequence must respect every fixed chain order. Thus each position of the external pair yields at most

    h! / product_i (k_i+1)!

histories. Idle q0 singleton ordering can only lower this bound. Elementary inequalities (k+1)!>=2^k and 2^(K-1)>=K for K>=1 give product_i (k_i+1)!>=K. Summing over the possible pair positions proves N(c,w)<=h!, completing the proof for all states.

## Evidence, scope and remaining problem

- [Lean scalar checks](../sims/ParityReconstruction100.lean), Lean 4.36.0-rc2: eleven named axiom reports PASS, standard logical axioms only. They check the local cap, hidden-time inequalities, both parity budgets, external budget and factorial chain payment. The maximal-label stack argument and excursion/parking bridges are proved analytically here, not claimed end-to-end formalized.
- [Exact diagnostic](../sims/bounded_two100.py), run with 10: 88,572 ternary states of orders 1..10, 56,562 admitting bounded completions, 720,876 distinct state/word pairs and 1,574,184 histories. All-state factorial bound and pure-chain bound PASS; both parity reconstructions, fixed per-label types and descending excursion chains directly checked on all 13,929 bounded histories through n7. External factor inequalities checked on every qualifying state. The computation is not a premise.
- Unrestricted orientations can vary, and the parity reconstruction lemma deliberately conditions on them. Neither the global factorial conjecture nor the weighted-profile prefix multiplicity problem is resolved. The fixed-state bounded-two theorem can replace the binary-suffix cap whenever a common continuation is known to have maximum two. Together with the root-only forest theorem this yields two incomparable structural sufficient conditions for terminal factorial control. The next step is to bound orientation changes induced by displacement >=3 and account for external prefix choices; no new original-problem count. Independent review and external novelty assessment pending.
