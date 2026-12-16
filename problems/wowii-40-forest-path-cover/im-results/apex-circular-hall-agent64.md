# Rooted LV for one-apex circular-convex incidence systems

**Status:** author-level proof (Agent64, 2026-12-14); independent review and external priority not established. This extends [the circular-convex theorem](rooted-circular-hall-agent64.md) beyond circular-convex neighborhoods on the full target set. It is not a solution of unrestricted LV or F2.

## Theorem

Let B be a nonempty finite set of targets, A a finite multiset of labeled subsets E_a of B, and x a specified target. Suppose that U=B−{x} has a circular order in which every E_a∩U is empty or a cyclic interval (the whole set is allowed). Membership of x in each label is completely arbitrary. Write Λ(W)={a: |E_a∩W|≥2} and k=max_{W⊆B}(|W|−|Λ(W)|). For every integer K between k and |B| there is a Berge path cover of B by exactly K paths, with x an endpoint or singleton. A certificate can be constructed in polynomial time given the circular order and K; the construction does not enumerate subsets.

In particular, this proves the full LV bound for systems that become circular-convex after deleting **one target**, in the stronger form with that target prescribed as an endpoint. This class is genuinely broader: a graph K_1,3 represented by its three two-element labels is one-apex circular-convex with center apex and cannot have all three labels as cyclic intervals on four targets.

Under strong deletion D, namely #{a:|E_a−Y|≤1}≤|Y| for every Y⊆B, k=|B|−|A|, so every label is used. Thus the bipartite FVS/F2 construction works on any fixed H-edge whose two target lanes are either circular-convex (arbitrary endpoint by the earlier theorem) or one-apex circular-convex with that edge's endpoint as the apex. No claim is made for an arbitrary nonapex prescribed endpoint.

## 1. Slot preliminaries

A slot is a consecutive pair in a specified path or cycle order on U. Its label neighbors are precisely labels containing both endpoints. For a set T of slots write N(T) for its label neighborhood and d(T)=|T|−|N(T)|. Hall's theorem with deficiency gives maximum matching rank #slots−max_T d(T).

Deleting T from a path produces |T|+1 consecutive blocks; deleting nonempty T from a cycle produces |T| blocks. Choose one representative per block. Any label meeting two representatives crosses a deleted slot, because its restriction to U is connected along the original path or cycle. More generally, choose an arbitrary W inside one block and one representative from every other block. Any label meeting the resulting set twice is either in N(T), or is internal to that block. Here an internal label means E_a∩U is nonempty and wholly in the block and the label is not in N(T); it may also contain x. Every noncrossing label with nonempty E_a∩U is internal to exactly one block, and its restriction is a linear interval in the block order.

Two matching facts (also in the earlier theorem):
* The deficiency d is supermodular. If maximum deficiency is positive, the intersection of maximum-deficiency sets is a nonempty maximum-deficiency set T_min; deleting any of its slots leaves maximum matching rank unchanged. Indeed all remaining slot subsets have deficiency at most the former maximum minus one. T_min is the alternating closure of the unmatched slots in any maximum matching (from slot to every incident label, then to that label's matched slot).
* If all slots can be matched and a universal label c is adjacent to every slot, any two nonempty tight sets (|N(T)|=|T|) intersect: their disjoint union would have strictly fewer neighbors than slots, sharing c. Their intersection is also tight by supermodularity. Thus if any nonempty tight set exists there is a minimum one T, contained in every nonempty tight set. Delete any e∈T and c; all other slots can still be matched, since each nonempty slot subset avoiding e had at least one surplus neighbor. If no nonempty tight set exists, any e can be deleted with c. With a full matching, the minimum tight set is the alternating closure of c's matched slot, if c is matched and its closure does not reach an unmatched label. Otherwise no nonempty tight set exists.

## 2. Apex-to-extreme lemma on a line

Let U have a linear order, with E_a∩U empty or a linear interval, and x outside U. If the LV deficiency on U∪{x} is at most 1, there is a spanning Berge path from x to an extreme of U (the singleton x if U is empty).

Proof by induction on m=|U|. For m=1, the pair {x,u} must share a label. For m≥2, form the m−1 line slots, and an extra dummy slot z whose neighbors are all labels containing x and at least one U target. All m slots can be matched. Indeed, for a subset T of ordinary slots, select one representative per component of U−T. LV on these |T|+1 reps gives ≥|T| labels meeting at least two, all crossing T. For a subset consisting of T and z, add x to the representatives. LV on |T|+2 targets gives ≥|T|+1 labels meeting at least two, all in N(T)∪N({z}). This is Hall for every subset.

Take a full matching; let b be the label reserved for z. If b contains either extreme of U, use all line slots with their matched labels and attach x to that extreme via b. Otherwise choose a label c containing both extremes of U; it exists by LV on the pair of extremes, and interval convexity makes it universal on U. In particular c≠b.

**Case 1: the original line-slot graph has no nonempty tight set.** All line slots remain matchable after reserving b. In the graph without b, use the minimum-nonempty-tight-set fact with universal c. If such a set T exists, b was adjacent to some e∈T, since originally all nonempty sets had one surplus neighbor. Choose this e. If no such set exists, choose any slot e adjacent to some vertex y∈E_b∩U. In either case e has an endpoint y in E_b and all line slots except e can be matched after excluding b and c. The slots form two consecutive paths. If e=(u,v) in left-to-right order and y=v, prepend x to v via b, traverse the right path to the right extreme of U, use c to jump to u, and traverse the left path in reverse to the left extreme. If y=u, use the mirror construction. Labels b and c were reserved and all remaining labels are distinct, so this is a spanning Berge path from x to an extreme.

**Case 2: the original line-slot graph has a nonempty minimum tight set T.** Its |T|+1 blocks U_i all have local LV deficiency at most 1 without x, using only internal labels A_i. Indeed choose W⊆U_i plus one representative from each other block; the |T| crossing labels and Λ_i(W) are all possible labels meeting the resulting set twice. LV gives |W|−|Λ_i(W)|≤1.

At least one block U_i has local LV deficiency at most 1 on U_i∪{x} with labels A_i. Otherwise choose in every block a witness W_i⊆U_i with |W_i|+1−|Λ_i(W_i∪{x})|≥2 (a witness must contain x because of the preceding bound). For W={x}∪⋃_i W_i, all labels meeting W twice are crossing or belong to one A_i. Thus
|W|−|Λ(W)| ≥ 1+Σ_i (|W_i|−|Λ_i(W_i∪{x})|)−|T| ≥ 1+(|T|+1)−|T|=2,
a contradiction. The good block is proper because T is nonempty. Apply induction to obtain a path from x to one of its extremes y, using its internal labels.

If the block has no boundary slot on the side opposite y, retain any full line matching and replace the consecutive path of that block by the inductive path. Otherwise omit the boundary slot e on the side opposite y and reserve c. Since e∈T, all other line slots can be matched without c. The |T|−1 remaining cut slots must use the |T|−1 crossing labels other than c, so all matched noncut slots use their block's internal labels. Replace the matched internal path of the good block by its inductive path (adding x). There are now two paths, one from x to a global extreme on y's side, the other from the opposite endpoint of the omitted boundary to the other global extreme. Join them by c, exactly as in Case 1. This yields the required apex-to-extreme path. A singleton block poses no difficulty: either side may be chosen as the opposite side. In the no-boundary case all |T| crossing labels are used on cut slots, giving the same internal-label guarantee.

This completes the induction. Given only the promised local bound, test the blocks recursively until a path certificate succeeds rather than evaluating all subsets for their LV deficiency. The recursive partition tree has at most 2m−1 nodes: every internal node splits into at least two proper blocks. At an invalid subproblem the matching/pair tests or all recursive children may fail and return failure; any successful certificate is checked directly. The construction is polynomial.

## 3. Circular proof

Let m=|U|. The cases m≤2 follow immediately from the line lemma for K=1, and direct selection of one pair for m=2,K=2 (LV requires at least one nontrivial label); K=|B| is the all-singleton cover. Assume m≥3 and K<|B|. The circular slot graph has maximum deficiency d≤K by taking one representative per block of a nonempty cut T and applying LV without x. Thus its matching rank R≥m−K.

If R>m−K and K≥2, take m+1−K matched slots (strictly fewer than m). They give K−1 disjoint paths on U; add singleton x. If K=1 and R>m−1, the full circle has distinct matched labels. Choose a label a containing x and some y∈U (exists by the pair condition). If a is used in the matching, delete its matched slot and use a to attach x at one endpoint of that slot. If unused, delete a slot incident to any y∈E_a∩U and attach x via a. Either way a Hamilton Berge path starts at x.

The remaining case is R=m−K. Let T be the minimum maximum-deficiency slot set, so |N(T)|=|T|−K, T nonempty. Its |T| consecutive blocks have local LV deficiency at most 1 without x: augment W in one block with one rep in every other and subtract at most |T|−K crossing labels. At least one block has local LV deficiency at most 1 including x with its internal labels. Otherwise the same union-of-witnesses argument as in the line lemma gives
|W|−|Λ(W)| ≥ 1+|T|−(|T|−K)=K+1,
contradicting the global bound. This also covers a single block when |T|=1 (then K=1, no crossing labels, and the deleted slot defines its linear order).

Apply the line lemma in a good block, obtaining an apex-to-extreme path. Delete the T-boundary slot opposite its chosen extreme (for a singleton choose either; for a single all-U block use the unique deleted slot). The matching rank stays R because the deleted slot is in the minimum maximizer. Every size-R matching must match all m−|T| noncut slots, and match the |T|−K crossing labels to cut slots. Thus the ordinary internal path of the chosen block uses only internal labels. Replace it with the apex-to-extreme path. There is at most one external attachment, at the chosen extreme. No cycle or degree-three target is created; one new target and one new selected label-edge are added. The resulting m+1−K edges form K paths with x an endpoint.

The proof is entirely combinatorial and does not rely on finite tests. Repeated labels are separate vertices in the auxiliary matchings. Empty or singleton labels can be ignored (they never contribute to Λ). If D holds, substitute W=B−Y to get |Λ(W)|≥|W|−(|B|−|A|), equality at W=B, and hence all |A| labels used.

## Reproducible diagnostic

[sims/apex_circular_lv_agent64.py](../sims/apex_circular_lv_agent64.py), git blob 84f986ff26cd49d9441871fc5028f6064dbcc67c, SHA256 cb10c00e79e3e0a0194656ff81d47e17d9888dd7b4c33b7aec760074b901d12a, imports the prior exact circular matcher. Run from sims:
```
python apex_circular_lv_agent64.py --max-m 4 --trials 3000 --seed 6403
```
PASS:
- All 15,331 labeled-neighborhood multisets with at most m labels, m=1..4 nonapex targets; 3,798 D-saturated.
- All 544 saturated one-apex linear Hamilton instances in the corresponding range, checking that the other endpoint is an extreme.
- 3,000 random circular-apex systems with 2..11 nonapex targets and up to 2(m+1) labels; 621 additional random linear Hamilton instances.
- Every output checked for correct cardinality, distinct labels, actual incidences, acyclicity, degree at most two, and apex degree at most one.

This is author-level only, not Lean-formalized or independently reviewed. The unrestricted LV, F2, and arbitrary nonapex-rooted extension remain open. No original-solution count increment.
