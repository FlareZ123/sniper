# Distinct weighted sums for intersecting residue patterns

> The [exact energy-method barrier](energy_maximization_barrier_agent145.md) shows that every global energy maximizer can collide even under maximal mixed quotas. The [common-target theorem](common_target_prescribed_mixed_proof.md) resolves every prescribed maximal pattern for one target residue using different local moves.

Agent145 companion lemma, 2026-12-14. This is an analytic lemma; no finite search or Lean check is used in its proof.

## General assignment lemma

Let the finite set of distinct real labels be partitioned into classes `P_1,...,P_m`. At each position `i`, prescribe a nonnegative integer number `k_{ij}` of slots of class `j`, and assume that the total number of class-`j` slots equals `|P_j|`. Let `a_i` be arbitrary real offsets. A legal assignment fills all slots bijectively with labels of the indicated classes. Write

\[
F_i=a_i+\sum_{\text{slots at }i} \text{label}.
\]

There is a legal assignment for which `F_i != F_l` whenever positions `i` and `l` have a class in common: that is, whenever some `j` satisfies `k_{ij}>0` and `k_{lj}>0`.

**Proof.** Legal assignments exist because slot counts match class sizes. Choose one maximizing the finite energy

\[
E=\sum_i F_i^2.
\]

Suppose `F_i=F_l`, and choose distinct labels `x` and `y` in class `j` at these two positions. Exchanging them preserves the prescribed slots. With `d=y-x != 0`, the changed final sums are `F_i+d` and `F_l-d`; hence

\[
E_{\rm new}-E=2d(F_i-F_l)+2d^2=2d^2>0,
\]

a contradiction. This proves the claim. In particular, if every two positions share a class, all final sums are pairwise distinct. QED.

## Consequence for prescribed pair residues modulo 3

Suppose the labels are distinct integers partitioned by their residues modulo 3. At each position prescribe the unordered multiset of the two label residues, and assume the aggregate demands equal the pool's residue counts. If the residue supports of every two prescribed pairs intersect, arbitrary real offsets admit pairwise distinct final sums while preserving every prescribed pair pattern.

In particular, this holds if **every pair is mixed**, because every two two-element subsets of the three-element residue set intersect. It holds for arbitrary finite integer pools with the prescribed residue inventory; consecutiveness is not needed.

For target pair-sum counts `c_0,c_1,c_2` (sum `t`) and pool residue counts `r_0,r_1,r_2` (sum `2t`), all pairs can be mixed exactly when

\[
c_i=t-r_{2i}\qquad(i\in\mathbb F_3).
\]

Indeed, a mixed pair of target sum `i` uses the two residues other than `2i`; consequently residue `2i` is used by exactly `t-c_i` pairs. These identities are therefore necessary and sufficient for filling all slots. Equivalently, if the maximal mixed-pair formula is

\[
X=\min_i(r_{2i}+c_i),
\]

then `X=t` exactly when the three displayed identities hold, since the three quantities `r_{2i}+c_i` sum to `3t`.

## Exact scope

The energy argument also separates every overlapping pair of positions when not all supports intersect. It leaves possible equalities only between positions with disjoint supports. For two-slot patterns on three residues, those possibilities are two homogeneous pairs of different residues, or a homogeneous pair and the mixed pair on the other two residues. The argument does not by itself settle those cases, and it does not prove that the maximal number of mixed pairs can always coexist with distinct weighted sums in the general consecutive-pool theorem.
