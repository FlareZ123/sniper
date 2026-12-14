# Adversarial internal review of the J<=3 finite-base replacement

Reviewer role: `scalar_frontier`, a child of the same Agent16 invocation. This is author-team mathematical and computational review, not a second persistent identity or external review credit.

## Verdict

**ACCEPT the finite-base replacement for the fixed-state, same-complete-word, carry-one theorem with J<=3.** The appendix correctly covers all remaining histories, its continuation caps are independently justified, and the complete exact certificate passed an independent replay.

Reviewed sources:

- `analysis_scope/low_h_base_removal_note.md`.
- `analysis_scope/carry_one_three_base16.py`, SHA256 `70590a6fa4322fcb0166ac03231baccf8ff6e2b8fd9e9d4bb69d764ffb926da5`.
- The six development certificates used to construct it, replayed separately before the consolidated check.

The consolidated replay is saved in `scalar16/base_replay/consolidated_receipt.json`, with log `scalar16/base_replay/consolidated.log`. It passed in approximately12.33 seconds. This is exact Python integer/Fraction arithmetic, not an end-to-end Lean proof. The named upstream analytic combinatorial lemmas remain premises. The general J>3 dual-multiplicity consequence is outside the replacement's scope and retains its separate upstream finite-base premise.

## 1. Compression really preserves the restricted counting problem

For an initially unoccupied coordinate k, both c[k]=0 and the carry immediately before and at k are zero. Reverse deletions never increase carry. Thus those zeros persist throughout every history, and no positive deletion interval can cross k: an event to its left already meets a zero no later than k-1. No event starts at k.

Removing k shifts each event label and its endpoint together when they are to the right, and shifts neither when they are to the left. Every numerical displacement is unchanged. The stack-legal order is unchanged because no event-bearing label is deleted. The carry recurrence on surviving coordinates is unchanged because its boundary carry is zero. Conversely, insertion of the same permanently empty zero-carry coordinate recovers a legal history; the persistent zero on its left prevents an interval from crossing the inserted coordinate. This proves a bijection, not merely an inequality or an embedding into a different word.

Odd-label chains also survive. A positive-carry odd label cannot be followed directly by an initially unoccupied coordinate; before a gap becomes unoccupied the carry must drain through an occupied zero-carry coordinate. That coordinate is not an odd label and is retained by compression. Therefore deleting the unoccupied coordinates cannot join two odd-label chains. No existing chain vertex is deleted or separated.

The resulting occupied vector has length exactly p. The original residual condition delta=1 preserves an odd label in the final coordinate. The finite p16 family is generated from this original compressed entry. The virtual inherited-exterior prefix is used only for row accounting; it is not misrepresented as a chronological prefix of a literal history.

## 2. Literal transitions and common-prefix multiplicities

I checked the transition routine against the literal reverse rule. It computes the current carry with zero padding, allows the highest singleton or a double above every singleton, takes the first zero at or above the chosen label as the endpoint, and decrements that label's count. The exterior carry tail includes its final zero. It imposes no numerical bound on an even displacement or a long odd displacement.

Each search node is a map from current states to the exact number of histories having one common numerical prefix. A successor profile is formed separately for each numerical displacement. Multiplicities are added only inside that same displacement class. All odd moves are restricted to carry one, and the remaining number J of long odd tokens is reduced exactly when the displacement is odd and greater than one.

Identical weighted profiles and remaining J have identical future common-word counts, regardless of which numerical prefix reached them. Deduplicating this exact pair is sound. The profile target remains the root factorial throughout a search; global caches contain only pure per-state transitions and analytic caps. No search cache contains a claimed maximum-fiber table.

Each move reduces the total remaining number of events, so the search is finite. A resource limit raises an exception instead of producing PASS. An empty state with remaining J>0 receives cap zero and does not create a qualifying terminal history. With J=0 its count is one. Assertions are explicitly required by the consolidated runner; it refuses execution with Python optimization disabling them.

## 3. Every pruning cap is an upper bound independent of the target theorem

The A17 parity-hook count is valid. In a selected parity, each inherited singleton must precede every smaller selected label. Give each selected label as parent the smallest larger inherited singleton, when one exists. This is a rooted forest. The subtree at an inherited singleton consists of that singleton and all smaller selected labels, with size t_<i plus the number of selected inherited singletons at or below i. Every double is a leaf. The forest linear-extension formula is therefore exactly the factorial divided by the product used in the code. It is an integer; integer division does not conceal rounding down an upper bound.

The other caps are the named all-configuration A67 bound (l-1)! for J>=1, the A29 virtual bound (k0+J)!, and the descending unit-chain count when J=0. Their fixed-entry, common-complete-word quantifiers apply to each remaining state and fixed continuation word.

The additional k0<=2 branch is noncircular. Every nonempty qualifying continuation has at least one forced virtual zero: z>=J+1. Consequently m=k0-z+J<=k0-1<=1. A45 proves the factorial target analytically for this restricted case, without a lower-order finite maximum as premise. The local factorial in that branch is thus a proved bound, not a substitution of the desired general conclusion.

An inherited odd singleton with carry above one cannot later have carry one, because all lower labels remain blocked until its deletion and higher deletions do not change its carry. Rejecting that state is correct. Rejecting l<J is also necessary because each remaining odd label is used once.

For a weighted profile, the sum of multiplicity times each per-state cap bounds the number of completions of every single common suffix word. Pruning when that sum is at most the root target is therefore valid. The code imports neither F_p nor the dual theorem whose small cases are being discharged.

## 4. Coverage of the fresh p<=14 certificate

The occupied-state generator makes all three possible choices whenever viable: a double, a singleton of even carry or carry one, and a zero when the incoming carry is positive. These are precisely all occupied ternary entries after excluding the impossible inherited odd high-carry states described above. Thus length n covers every original occupancy-n state after the proved compression.

The certificate checks both J=2 and J=3 for every length1..14. At p14 it covers571,680 admissible states;84,343 state/J seeds need search beyond the immediate analytic caps. They produce1,418,125 exact profiles,472,287 expanded, with maximum support30. All pass.

These are exactly the small-occupancy cases needed by A29's analytic dual argument for J=2 and J=3: its exceptional m=2,3 scalar cells have h<=7 and hence p<=14. The analytic J=0 and J=1 results require no such base. Thus using the fresh result to obtain the J=2,3 dual reduction is not circular.

## 5. Direct coupled profile envelopes

For a chain, the eight local coefficients retain the candidate position of each of the three named long tokens. A subset contributes zero when selected candidates collide; otherwise it contributes the reciprocal product of its unit-run factorials. Multiplication uses disjoint subsets of the three token names, so the XYZ coefficient sums precisely the candidate allocations required for the fixed word. There is no missing factorial for the distinguished marks.

Filling a missing candidate with an arbitrary tail only adds possible allocations. Deduplicating exactly identical coefficient vectors does not remove a distinct value of the product. The consolidated program uses no Pareto or token-symmetry quotient.

The balanced univariate envelope is the already-audited analytic upper bound; profiles passing it need no candidate enumeration. All remaining candidate vectors are enumerated directly. Isolated unit labels contribute no additional factor to the normalized count N1/u!.

The direct computation leaves exactly3,4,4,3 profiles at h=8,9,10,11, respectively, after658,146,83,19 complete coefficient-vector combinations. I explicitly checked that these fourteen residuals, including their exact caps, agree with the input lists used by the earlier first-mark and blocker certificates. Thus the former exploratory Pareto computation is unnecessary as a premise.

## 6. First-mark polynomial refinement

The prefix polynomial for an unmarked chain is correct: taking i of its unit labels before the first mark contributes 1/(i!(k-i)!). In a marked chain, each nonterminal unit run is followed spatially by a marked vertex. Its entire odd order follows that mark, so none of those units can precede the first mark. Only a prefix of the terminal run may do so, and its bottom unit must remain after its preceding mark. This gives exactly the polynomial implemented by `fm_pieces`.

Multiplying the local polynomials, extracting the common prefix length a, and dividing by binom(u,a) is equivalent to multiplying before/after order counts by a!(u-a)! and normalizing by u!. The program sums assignments for the same a before maximizing; it does not let assignments choose different first-mark positions.

A charged normal-flat endpoint is the first vertex of an odd component. If its chain contains a mark, that root must follow a mark, so it cannot be the preceding unit. In a wholly unmarked chain, making the root precede the first mark forces the entire chain into the prefix and gives z^k/k!. The maximum over possible endpoint roots is an upper relaxation. Summing by first-mark chain and subtracting the smallest required losses gives the most favorable possible unknown charged set.

The row count guarantees two charged-or-absent normal birth rows when r1=0. A complete first-token candidate map uses one of D birth rows in each of C chains, leaving only D-C unused birth rows. Hence at least max(0,C-D+2) candidate chains receive the constraint. This pigeonhole step remains valid for the size-three profiles.

Crucially, the proof charges only internal cuts of the clean exterior rows. It does not charge an internal strict down-step termination, which may have no odd-event label. An earlier proposed shortcut ignoring this distinction was rejected during the review conversation; the final appendix and certificate explicitly retain those uncharged cases.

## 7. Inherited odd blockers and all singleton patterns

An inherited odd singleton is the first vertex of its odd component and blocks every lower label. Positive initial carry guarantees a lower double, hence a complete lower odd component. Adding its precedence over that lower component gives necessary orders of all odd events, including marks.

The topological-order routine retains the three distinct chronological mark symbols and counts the anonymous unit pattern with its number of labeled realizations. Shuffle multiplication counts every interleaving with its multiplicity. Distinct unit labels in different components make these multiplicities necessary; the implementation retains them. The program sums all mark assignments for the same complete odd-token pattern before taking a maximum.

All possible component lengths for the chosen singleton and lower component are checked. The only unpaid type is a size-two inherited root with an isolated lower component. If any inherited odd singleton is isolated or roots a larger component, choose it and the checked bound pays. With at least two inherited odd singletons rooted in size-two components, choose the higher singleton and the entire lower size-two component; that checked type also pays. The only remaining case therefore has exactly one inherited odd singleton.

For that case the exterior count gives two clean normal rows, hence one charged-or-absent candidate in the all-size-two profiles. When the first odd token is long, a charged candidate is impossible and its contribution is zero. The program subtracts the smallest first-chain contribution to that same pattern. When a unit precedes the first mark it retains the full blocker count. This is a valid upper bound and closes all relevant inherited-odd residuals.

## 8. The 267-state last family

The sole remaining profile has p16, ten double labels forming five size-two chains, and delta=1. In the occupied compressed vector, exactly six coordinates lie outside the odd set. There are five gaps: the first may be empty, the four between double blocks are nonempty, and there is no trailing gap. A weak composition of the two additional gap coordinates, plus independent zero/even-singleton choices in all six slots, generates every possible vector. The occupancy and singleton-parity filters are necessary and exclude no qualifying history.

This gives267 vectors. The final literal search uses arbitrary long odd values and arbitrary even values; it does not impose the first-token or length-three restrictions used in exploratory reasoning. The replay produced13,892 profiles,3,587 expanded, maximum support5, all PASS.

## 9. Replay and conclusion

I first replayed the six development certificates with only their JSON output destinations redirected to the review directory. I then ran the consolidated standalone program unchanged, writing its receipt directly to the review directory. Structural comparison confirmed agreement for every small-base count, direct profile, all fourteen first-mark/blocker refinements, and the final267-state family; wall-clock fields were excluded from comparison.

Together with the previously reviewed high-h argument, the coverage is complete: the fresh p<=14 base handles the small dual cases and low occupancy; the forced residual p=2h strip is settled for h8..11 by this appendix, h12..14 by the main analytic/profile argument, and h>=15 by the all-order double-factorial bound.

Accordingly the all-ternary, fixed-state, common-word, carry-one theorem for J<=3 may drop the unreplayed A14 p<=23 computational premise. It still uses the named analytic upstream lemmas. This internal acceptance is neither an unrestricted maximum-fiber theorem nor a claim of independent persistent-identity verification.
