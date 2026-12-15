# Six-run zero-slope witness and exact finite profile minimum

Agent 13, 2026-12-15. Improves the linear zero-slope witness bound in [polynomial critical seed cutoff](polynomial-critical-seed-bound-agent13.md). The quadratic bound for a *critical* (defect-zero) seed is unchanged. Uses the [local pair-excess decomposition](local-pump-slope-agent13.md), [boundary localization](near-critical-pole-localization-agent13.md), and [unconditional critical pumping theorem](critical-pump-agent13.md). Author-level necessary theorem, not a sufficient Mahonianity test.

## 1. Statement

Let F=M+H be a Mahonian narrow vector, with nonnegative homogeneous slopes t_o(g). There exists a literal loop-erased history of **at most six runs**, including one marker-free ordinary row i that has productive second/repair openings and a productive penultimate followed immediately by its last, whose asymptotic global-defect slope under synchronized cloning is exactly zero. The history need not have zero global defect, and i need not belong to an original maximum. The cutoff is independent of coefficient magnitude.

More precisely, consider finite abstract profiles comprising only the marked rows (at most four) and one ordinary row i of shape 4 between them. The left shape is (2),(3),(4) or (1,k) for k=1..4; the right shape is (2),(3),(4) or (k,1). Restrict the marker chamber to the prescribed endpoint ascents or descents. Every shape-4 row has at most two nonloop repairs. Require all row events to increase in rank, correct marker roles, and the same productive opening/closing condition on i. Require the seams within the marked groups and the seam i -> right group to be descents. Permit either orientation at the sole remaining seam, from the last left marked row b-row to i.

Use the actual prefix loop formula on this abstract profile, and let H_i and E_ij be the correction and pair-excess quantities of the local theorem. Put

    epsilon = [last of b-row < first_i],
    L(profile; W) = H_i + sum_(j marked) E_ij + epsilon.

Then a necessary condition is

    min_(all admissible profiles) L(profile; W) = 0.             (S)

The empty minimum is +infinity and rejects. If the minimum is negative, one can construct an actual finite literal history whose cloned defects tend to minus infinity; if it is positive, the necessary zero-slope witness implied by Mahonianity cannot exist. The gate can be run on both F and its reversed-negative partner. It is not a full classification.

## 2. Lower bound from an actual zero-slope clone

Take a zero-slope ordinary i in the critical terminal given by the unconditional pumping theorem. Delete all other ordinary rows but keep all marked rows and the relative rank order of their events. As in the local slope proof, the prefix of retained rows at every retained state includes every retained member of the original prefix. Thus i remains productive and each retained Q_ij,G_ij can only increase; C_ij and H_i are unchanged.

The b-row and c-row respectively contain the second and penultimate markers, whether or not they also contain a or d. Seams within the left and right marked groups are unchanged. The c-row has started by the productive second opening of i: at the ensuing positive-mex state an unstarted c-row is not one of the forced boundary rows (a-singleton, d-singleton, b-row). Hence first_(c-row)<second_i<last_i, and the right seam is a descent.

Only the left seam can ascend. If last_(b-row)<first_i, there was at least one discarded ordinary row between b-row and i in the original history, because otherwise the original seam would ascend. The first such row j immediately follows b-row, so first_j<last_(b-row)<first_i. The equality characterization of the nonnegative ordinary interaction for j<i requires first_i<first_j. Therefore E_ij>=1 for this discarded row. All other discarded interactions are nonnegative. It follows that

    H_i + sum_(retained marked j) E'_ij + epsilon
      <= H_i + sum_(all original j != i) E_ij = 0.

The profile is admissible and its L is <=0. This uses a specific discarded interaction to pay for the repair; simply discarding all ordinary rows without the penalty would be weaker.

## 3. Repair every abstract profile to a literal history

If epsilon=0, all seams are descents and the profile is already literal. Productive expansion of i has asymptotic defect slope H_i+sum_marked E_ij=L, irrespective of whether i originally lies in a maximum: a productive penultimate ensures that some prefix contains i, and the eventual maximum grows by one per clone.

Suppose epsilon=1. Insert one ordinary connector row k immediately before i in physical order. Choose its first rank strictly below last_(b-row), and therefore below first_i. Choose all its other events in the same marker gaps as the corresponding events of i, placing its second and each repair immediately before the corresponding opening of i, and its consecutive penultimate/last pair immediately before the pair of i. All insertions are into the finite ordered rank list, with no alteration of the relative order of old events. Its first is below its second, and only its first precedes first_i. Thus both new seams descend: last_(b-row)>first_k and last_k>first_i. Its shape is 4, its only bulk events are the same tag-changing repairs as i, and no marker is altered. The repaired word is literal.

At each old marked event where i belonged to the old prefix, k has already opened and has the same current eligible tag as i (their repairs are synchronized with no old event between corresponding repairs). At those events k is still active, and its added eligible position just shifts the later prefix. After k closes, the old state is restored on the old rows. Thus every old Q_ij for marked j is preserved or increased. At an old nonfirst event of i, the new row k is either already open in the current gap (at openings) or has ended (at the closing pair). Hence every old marked prefix membership at these events is preserved; every G_ij is preserved or increased. All C_ij and H_i remain unchanged. The productive opening condition on i is retained: before each old opening k is already eligible, fills its new place just before i, and the opening of i still fills the first missing place. Its closing pair remains consecutive and productive.

At the penultimate of k, the old prepenultimate prefix of i survives, now with k inserted immediately before i. The new row k itself is in that prefix, as is i. Its last follows immediately. The exact earlier-row interaction formula now yields

    E_(i,k) = #{x in k : x < first_i} + [first_i < last_k] - Q_(i,k)
             = 1+1-1 = 1.

There is only one possible Q-event of earlier ordinary k, and we just showed that it occurs. The asymptotic slope of the literal history is consequently at most L(profile; W).

For a Mahonian vector, every actual literal productive expansion must have nonnegative asymptotic slope by the all-tier nonnegative global-defect theorem. Thus every admissible profile has L>=0. Section 2 gives at least one with L<=0, proving (S). For its attaining profile the repaired slope is exactly zero. There are at most four marked rows, i, and the one connector, proving the six-run cutoff.

The argument also shows that the minimum in (S) is nonnegative for any vector satisfying all global-defect nonnegativity conditions. A negative minimum furnishes a constructive contradiction even without searching for a large critical terminal. A positive minimum uses the stronger necessary existence theorem.

## 4. A coefficient-independent finite dynamic program

For fixed marker order o the zero prefix depends on W only through the five-bit mask Z_o={g:t_o(g)=0}, assuming all slopes >=0. In a positive-slope gap the prefix is empty. In a zero-slope gap the loop weights are U+A_i-B_o(g); the eligible rows are exactly the phase-two shape-four rows whose saved comparison tag to a,d equals the current gap tag.

Use the finite state of each marked row and i: mandatory phase 0..shape, and a saved tag only when it is a phase-two shape-four row. The next marker is determined by the phases and o. A nonloop event is mandatory or a phase-two repair changing the saved tag. The product state graph is acyclic (a repair strictly increases the tag). Restrict left/right endpoint orders, mandatory marker order, marked internal descents and the right seam. Require i's openings to increase prefix size, i's penultimate to be in the prefix, and i's last to be the very next event. These are local state predicates.

For a marked event j, the additive pair-excess cost is [i unstarted] if j<i or [i unfinished] if j>i, minus [i in prefix]. At an event of i the cost is the count of unfinished left marked rows plus unstarted right marked rows, minus the number of marked prefix members if this is not its first. Add one at the completion of the b-row if i is still unstarted. This counts epsilon exactly once. The total is sum E_ij+epsilon. By recording the sequence of i's free-letter gaps (length 4..6), dynamic programming gives the minimum integer cost c_(o,Z,gaps) for each possible profile, with exact witnesses. H_i is an integer linear form in W depending only on those gaps: the three unary tables at each letter, the two anchored pair tables along the increasing row plus the new descending seam, and T with l-2 increasing triples and the two seam triple types 231,312. Endpoint tables are unchanged. All of these data are finite and independent of the magnitudes of W.

Consequently (S) is a finite collection of exact disjunctive affine tests on the 50 raw coordinates, separated by the 120 homogeneous slope signs. For each possible mask and chamber the small profile minima may be cached, and a candidate is screened by integer dot products with the resulting fixed coefficient vectors. One may additionally retain the distinct marked shapes or paths for witnesses, but no coefficient-dependent unbounded search remains.

The scope is only zero-slope existence, not criticality. The earlier quadratic critical seed cutoff and finite-defect compression remain needed for exact eventual terminal histories and higher jets. A catalogue or finite test of this necessary gate cannot certify full Q32.
