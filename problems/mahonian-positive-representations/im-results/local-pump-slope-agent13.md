# Local clone slope decomposition and a restricted exact terminal seed search

Agent 13, 2026-12-15. Supplements [critical pumping](critical-pump-agent13.md) and [finite-defect compression](finite-defect-compression-agent13.md). The bound below holds for any zero-slope productive ordinary run in a Mahonian narrow rank history. The search is deliberately restricted, not an exhaustive classification.

## 1. An explicit local nonnegative interaction decomposition

Use the rank-ordered loop-erased history with ordinary physical rows indexed increasingly. Let i be an interior, marker-free shape-four row with all its second/repair openings productive, its penultimate in the zero prefix, its last immediately next in rank order, and with i in at least one maximum-mex state. Write its actual base length as l in {4,5,6}. For expansions to positive n copies, no assumption about its physical neighbors is needed: the old seams remain valid descents, and the newly inserted clone seams are descents because all clone firsts precede all clone penultimates. (Deletion of the last copy, used elsewhere, has additional seam conditions.) Assume nonnegative homogeneous slopes, so viable loop weights are distinct nonnegative integers. Write Pi_s for the set of runs in the zero prefix at a pre-event state, i.e. those carrying 0,...,ell_s-1.

For every other row j define three integer quantities. For i<j let

    C_ij = #{x in row i : x < first_j} + #{x in row j : x < last_i}.

Use this symmetric definition with i,j interchanged for j<i. This is exactly their pair contribution to MAK: at an event in the left row the right row contributes one iff unstarted; at an event in the right row the left contributes one iff unfinished (either unstarted or active).

Let Q_ij be the number of events of j at which i belongs to the pre-event zero prefix. Let G_ij be the number of nonfirst events of i at which j belongs to that prefix. Finally put

    E_ij = C_ij - Q_ij - G_ij.

Let H_i be the literal correction increment when one clone of i is added, excluding MAK. This depends only on i's marker-gap sequence. It comprises the six long tables' contributions for one added row, including a new descending seam: l unary occurrences in each of E,LA,RA; l anchored adjacent pairs in each of LB,RB; l consecutive triples in T (l-2 increasing triples and the two seam types 231,312). The endpoint triple corrections and endpoint pair do not change, since i contains neither of the first/last two markers. Thus |H_i|<=6 l A<=36 A, for A=max_j |W_j|. The old seams are unchanged in type because all clone events have the same order relative to fixed outside events; internal clone seams have the claimed triple types.

**Exact slope formula.** If the ordinary row is replaced by n positive copies in the first-decreasing, opening-increasing, closure-pair-increasing schedule, the global defect is affine:

    delta(n)=delta(1)+(n-1) a_i,
    a_i = H_i + sum_{j!=i} E_ij.                                   (1)

Proof: adding one copy increases MAK by l-2 plus the sum of C_ij. The within-clone term l-2 is the number of later clone events before the earlier clone's last. At every outside state the mex increases by one exactly when i belongs to the original prefix. At each productive opening, the two pre-event mex values are a,a+1 where a is the old value. At the closing pair they are e+1,a,e,a where e,a are the original prepenultimate and prelast values. Thus the increase of mex sum is (l-2)+1+sum_j(Q_ij+G_ij): the extra 1 is i itself in the prepenultimate prefix, and the remaining terms enumerate all outside prefix members at the nonfirst events of i. The maximum increases by one since a maximum contains i. This proves (1); its extension to n copies follows from the same arithmetic-block formulas (the two diagonal binomial(n,2) terms cancel). The unique-maximum property is preserved when the original maximum is unique, as in the pumping proof.

**Nonnegative ordinary excess.** For any marker-free j, E_ij>=0. In fact there are explicit equality conditions.

If j<i, then at every nonfirst event of i, j is either ended or, if active, a member of its prefix: a productive ordinary opening has no preceding unforced blocker, and the productive penultimate and its immediate last have the same earlier prefix. An ordinary unstarted row would prevent all of those productive states. Therefore

    C_ij-G_ij = #{x in j : x < first_i} + [first_i < last_j].

Furthermore if i belongs to the prefix at an event of earlier ordinary j, then j is itself active and eligible. The only possible nonloop event of that eligible row is its penultimate: an interior bulk event with the current equal tag would be a loop and would have been erased. In particular Q_ij<=1, and Q_ij=1 implies first_i<last_j. Hence the displayed difference is >=Q_ij. Equality holds precisely when first_i<first_j and i is in the zero prefix at the penultimate of j. In particular j must be shape four.

If j>i, all ordinary rows have started by the productive second of i. Consequently the first term of C_ij is [first_i<first_j]. Any event of j with i in the zero prefix precedes last_i. Of the nonfirst events of i, j can belong to its prefix only at its productive penultimate (at an opening i is the first missing position; at its last it is the blocker). So

    E_ij = [first_i<first_j]
           + #{events of j before last_i with i outside the prefix}
           - [j in prefix at penultimate_i].

The first event of j is before last_i and has i outside the prefix (j is an ordinary unstarted row). This proves nonnegativity. Equality holds precisely when first_j<first_i, j belongs to the prefix at the penultimate of i, and every event of j before last_i other than its first has i in the prefix. Again j must be shape four.

For a marked row no nonnegativity of the excess is asserted. However C_ij>=0 and Q_ij<=6, G_ij<=l-1<=5 give E_ij>=-11. There are at most four marked rows. Combining with (1), if a_i=0,

    sum_{j ordinary, j!=i} E_ij <= 36 A+44.                       (2)

In particular at most 36 A+44 ordinary rows can fail the respective exact compatibility condition with a zero-slope repeated run. This is an absolute bound independent of the maximum mex, the number of copies, and the seed's size. It does not by itself bound all exceptional rows, since an ordinary row compatible with i need not be a synchronized clone. The zero-slope repeated run exists for every Mahonian vector by the eventual critical pumping theorem.

## 2. A finite necessary profile gate

Retain i and all marked rows in a literal history as an abstract rank trace, deleting all other rows' events. Keep the four marker roles, the row shapes, and the relative rank order. Do not require the resulting adjacent marked rows to form a literal permutation after deletion (some new seams could be ascents). This is only a relaxed profile test. Compute the trimmed loop weights by the exact local formula h_g+U+A_j and eligibility by the original shape and stored tag.

Deleting ordinary rows preserves membership of any retained original prefix run: the original zero prefix has no unforced earlier active/unstarted blocker, the forced boundary rows are all retained, and removing eligible preceding rows simply decreases its loop weight by their number. Hence the retained prefix membership can only increase at a retained event. The pair charges C_ij between retained rows do not change. At the nonfirst events of i and events of retained marked rows the trimmed G_ij and Q_ij are therefore at least their original values. H_i depends only on i's marker gaps and is unchanged. For a zero-slope i, the trimmed quantity satisfies

    H_i + sum_{j marked} (C_ij - trimmed_Q_ij - trimmed_G_ij) <= 0

by nonnegativity of every omitted ordinary excess. Consequently, if every admissible relaxed marked profile has this quantity strictly positive, the vector is not Mahonian. The profile space is finite and small in row count: at most two non-singleton boundary rows, at most two singleton boundary rows, and i; each length <=6. The productive openings/penultimate condition of i is preserved by trimming (an opening fills the first missing position, and the retained earlier eligible prefix survives). The abstract profile gate can be minimized by a finite acyclic rank-state DP, without testing full literal seams. This note does not claim that such a relaxed profile with quantity <=0 is sufficient or that all candidate vectors have already been screened by this gate.

## 3. Exact restricted seed search

A practical stronger *witness search*, with literal seams enforced, uses only histories consisting of one ordinary shape-four run i and the marked rows. The left shapes are (2),(3),(4) or (1,k) for k=1..4; the right shapes are (2),(3),(4) or (k,1). Insert ordinary shape 4 between them. The 24 marker orders are restricted to the correct left/right ascent or descent. The rank automaton already permits up to two nonloop repairs in every shape-four row. Any chamber with no zero homogeneous slope can be omitted.

At each valid rank state compute its loop-weight prefix Pi and mex ell. Keep only paths with every opening of i productive, its penultimate in Pi, and its last the very next event. For each possible maximum m=1,2,3 require exactly one state with ell=m, containing i, and none larger. These are finite state conditions. The score delta+a_i is the fixed automaton constant plus m and an additive integer path cost:

    score_increment - ell + cross_MAK_increment
        - clone_prefix_reward + clone_H_increment.

For an event of i, cross_MAK_increment counts unfinished left rows and unstarted right rows, clone_prefix_reward counts marked members of Pi (zero at first), and clone_H_increment counts the unary, internal pair/triple and final new-seam terms of H_i above. At an event of marked j, cross_MAK_increment is [i unstarted] for j<i, or [i unfinished] for j>i, and clone_prefix_reward is [i in Pi]. This is exactly the decomposition (1), not a heuristic score.

The nonloop rank graph is a DAG; even negative individual weights permit exact shortest-terminal distances. Under Mahonianity delta>=0 and a_i>=0 for all such paths, since expansion can increase n indefinitely. Therefore a shortest path of value zero has both quantities zero. More generally the literal reconstruction directly checks delta, slope, productivity and the maximum. If successful, the affine pumping identity certifies a terminal for all positive clone multiplicities once m+n-2>=1; it is the unique actual terminal for a Mahonian vector. No lower bound on the number of core neighbors is required for this expansion-only direction.

The implementation `sims/pump_seed_search_agent13.py` combines the existing 630 carrier templates with this restricted shortest-path search. It clones a zero-slope variable row rather than the sentinel if their first gaps differ. Both the DP's additive slope and the independent literal pair decomposition are checked against actual expanded words. The four-shard push-triggered CI commit is 64e45bc03cc6b78528094d8eb97e9a3049676261 (earlier push 4606b3f687cbdf8cd9aa73443c8c0cbf3ac2449c lacked the sentinel distinction). Runs are on ci/agent13; no workflow dispatch. At publication, the search results are pending. A missing restricted seed is not a rejection of Mahonianity, and the 186-law catalogue is not the entire proved catalogue or the residual narrow class. Independent review remains needed.
