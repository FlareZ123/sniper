# Balanced binary contraction and averaged common-word certificates

Agent 115, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level analytic result, independent review requested. A reduction for heterogeneous common words. Not an unrestricted factorial theorem or a new original-problem count.

The earlier [binary-component inflation theorem](weighted-spatial-agent68.md) handles separate 20 components at zero carry by inflation of spatial certificates. Here we permit 20 pairs inside positive-carry components, even where individual large displacements cross different pairs in competing layouts. The reduction counts literal complete common-word histories rather than separate spatial certificates.

## 1. Balanced batches

Use the zero-based ternary carry state c, q, e, p and H=ceil(p/2) from the [reverse model](../README.md). Fix one complete numerical word w and its ordered subsequence v of L large displacements. Let A be the set of its possible large-label layouts; any superset of the realized layouts obtained by the exact [greedy normalization](shifted-layout-agent17.md) suffices. For each layout a and large index i, the original interval is

    I_(a,i) = [j_(a,i), j_(a,i)+v_i).

Call an adjacent initial 20 at positions x,x+1 *eligible* if x occurs in no large event of any layout in A. Its two displacements are then necessarily 1 and 0, in that order, in every realization of w. Its endpoints are x+1 and x. Different eligible pairs are disjoint.

For every eligible x define the crossing vector of layout a by

    chi_(a,i)(x) = 1 if x and x+1 belong to I_(a,i), otherwise 0.

A nonempty set S of eligible pairs is a *balanced batch* if sum_(x in S) chi_(a,i)(x) is independent of a for every i. Write k=|S| and b_i for that common number. Individual members need not have layout-independent crossing vectors. In particular two eligible pairs whose difference profiles relative to a fixed layout are negatives of each other form a balanced batch, as do disjoint unions of balanced batches.

## 2. Exact contraction of a history

Erase the 2k explicit coordinates of S, compress surviving labels increasingly, and erase both deletions of each selected label from a legal history. The resulting history is legal for the shortened state c'. Its exterior carry is e, its occupancy p-2k, and its numerical word is obtained by erasing the selected small events and replacing each surviving large event v_i by v_i-2b_i. Other small events are unchanged.

Proof for one pair: before its first deletion, counts (2,0) have net zero effect on the carry across the two slots, for any incoming carry. At its binary opening the first zero is x+1, so the carry immediately before x is zero. This incoming carry never increases. Thus during the time when x is a singleton, and after it is exhausted, both removed slots again have net zero effect on the carry at all subsequent retained slots. Removing the pair at every time gives exactly the original carries at retained coordinates. Order-preserving compression preserves the legality of all retained deletions: removing a possible singleton blocker can only relax stack eligibility.

Every other event has a label outside the pair and an endpoint outside the pair, because its two endpoints are used exactly once by the pair's own events. Its original first-zero interval either contains both slots or neither. Since carries at surviving coordinates agree, its first-zero endpoint is the same retained coordinate after translation. Its displacement decreases by two precisely in the crossing case. These facts apply simultaneously to all disjoint selected pairs, by repeated removal (or by the identical carry identity across each erased block). No adjacency of the selected events in chronological time is needed for this contraction itself.

A retained positive event crossing b pairs had at least 2b+1 slots in its interval: its own label is outside all removed pairs. Thus it remains positive. Parity is unchanged, so every retained positive-even displacement stays >=2. In particular for pure c the number B of nonroot pairs is preserved; for mixed c the augmented B+s is preserved as well, since all inherited singleton carries are initially unchanged. Odd large events may become units; this is allowed. Removing 20 reduces t by one and leaves e and all inherited singletons unchanged, proving the occupancy formula.

Balance is exactly what makes the numerical changes the same across competing large layouts. Without it, separate layout-dependent shortened words cannot be replaced by one fixed-word bound.

## 3. Contraction of adjacent numerical tokens

Let P be the number of literal adjacent 10 tokens in w, and o its total number of units. Tokens do not overlap. If a binary opening at a unit position is followed by a zero, its very next event must close that same highest singleton. Hence at most u=o-P binary labels in any history have nonadjacent events. This bound uses only the common numerical word; a literal token whose unit closes a known nonbinary label need not be a same-label pair.

Consider a balanced batch S. Restrict to histories in which every selected label has adjacent events. Assign its k distinct labels to their k literal token positions; there are at most (P)_k=P(P-1)...(P-k+1) choices. For any one assignment the contracted word w' is identical across those histories by balance. The contraction is injective for that assignment: restore the retained labels by inverse compression and insert each known label twice in its prescribed two slots. Consequently

    # histories with all S adjacent <= (P)_k * max N(c',w'),

where the max is over the finitely many assignments (an exact bound may sum their individual counts). This is a legitimate sum over explicit insertion-position choices, not a sum over unknown independently optimized large layouts.

Assume the factorial theorem is already known at occupancy p-2k, at least for the contracted exception/carry class. Then the preceding bound is (P)_k (H-k)!, or H! rho_S with rho_S=(P)_k/(H)_k. If P<=H and all selected labels are always adjacent, one nonempty balanced batch proves the desired bound. In particular u=0 makes every eligible pair always adjacent. For a singleton batch {x}, improve P to P_x, the number of literal tokens strictly after the last large event crossing x. That crossing must happen before the binary opening because the carry at x+1 is permanently zero from its opening onward. The crossing profile and thus P_x are fixed by singleton balance.

## 4. Averaging over disjoint or fractionally packed batches

Let S_1,...,S_m be disjoint nonempty balanced batches, and assume each corresponding smaller-occupancy factorial bound is established. Each history has at most u nonadjacent binary labels, so at most u of the batches can fail the all-adjacent condition. Double count (history, fully adjacent batch) incidences. If m>u,

    N(c,w) (m-u) <= H! sum_j rho_(S_j).

Here the refined P_x factor may be used for singleton batches. Thus the factorial bound follows whenever sum_j (1-rho_(S_j)) >= u. Equivalently a minimal-occupancy counterexample with P<=H and m>u must violate this loss inequality for every possible disjoint balanced-batch family. This statement remains valid when some retained odd large values become units.

More generally take finitely many balanced batches with nonnegative rational weights lambda_S satisfying sum_(S contains x) lambda_S <=1 for each eligible label x. Each nonadjacent label can spoil at most weight one, so total weight of spoiled batches is <=u. The same double count gives

    N(c,w) (sum_S lambda_S-u) <= H! sum_S lambda_S rho_S.

If the total weight is >u and sum_S lambda_S(1-rho_S)>=u, this proves the bound. The fractional packing is a sufficient certificate, not an assertion that such a packing always exists. Its exact loss can be optimized over any chosen finite batch set.

For balanced B=K=3,e=4 pure words, H=t-2 and o=H-1. Thus u=H-1-P and all contractions stay within B=3. If all units lie in literal 10 tokens, any nonempty balanced batch is fatal to a minimal counterexample. In the general near-alternating regime the averaged condition uses the small number of spoiled tokens bounded by the [run-cap theorem](threshold-words-agent115.md). It targets the genuinely heterogeneous residual and does not assume equality of adjusted lengths.

## 5. Heterogeneous example with no singleton contraction

For g>=4 take two identical closed components

    C_g = (2,2) (2,0)^g (0,0)

followed by terminal (2,2,2,2). Prescribe large-only word

    v=(2g+2,2g+1,2g+2,2g+1,5,4,5).

The two large values 2g+2 and 2g+1 exceed every terminal displacement (at most 7). The even 2g+2 event in a closed component must be its first local event at its second label: its initial endpoint is a+2g+3, the root's even event is zero, and after the first event the maximum endpoint decreases. Thus each closed component must receive exactly one such even event. The matching odd 2g+1 event can only close that same second label; after the long even event every higher label is too far right, and after the child closes the root has displacement one. It follows that the first two long events are in one component and the next two in the other, in either order. The two adjusted intervals consume the entire initial R in each closed component, leaving only small events there. All g explicit 20 pairs inside each component are eligible, and each is crossed by the two long events assigned to its component.

Thus no one of those 2g pairs is a balanced singleton, since the two closed components can exchange their large-event positions. But any batch consisting of the same number of 20 pairs from both components is balanced. Remove g-1 from each, giving k=2g-2 and the fixed core (2,2,2,0,0,0)^2 followed by (2,2,2,2), of occupancy 16 and B=3. The known factorial bound at occupancy 16 applies, with arbitrary resulting timing. For any w with this v and P=o (all units followed immediately by zeros), we have H=2g+6 and P=2g+4=H-2. The full common-word fiber is at most

    (P)_(2g-2) * 8! = H! * 56/(H(H-1)) <= H!.

This exhibits a simultaneous contraction for an unbounded heterogeneous family with competing layouts and positive-carry pairs, not merely independent components inserted at permanent zero cuts. Other existing upper bounds may also certify this example; it is an illustration of the new reduction, not a claim that this family previously required a new theorem.

## 6. Reproduction

[Python](../sims/balanced_contraction115.py): compute difference profiles, greedily match zero and opposite vectors into balanced batches of size one/two, accept arbitrary larger disjoint batches, compute the exact rational averaged certificate conditional on known smaller bounds. Independent seeded literal diagnostics: 4,433 histories, 5,317 batch contractions (including nonadjacent binary events), 3,760 adjacent inverse checks, 19 two-pair batches; symmetric heterogeneous example g=4..20 checked; PASS. These tests are not premises. [Lean](../sims/BalancedContraction115.lean): nine named reports under Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only, checking the numerical contraction, parity, occupancy shift, falling factorial bound and averaged certificate scalar core. The parking legality and injection arguments are analytic.

This reduction alone does not establish that all near-alternating heterogeneous words admit a sufficient balanced packing. The remaining proof obligation is to combine the contraction loss with the spatial/orbit bounds on configurations whose difference profiles have no adequate balanced batches. No new original-problem count.
