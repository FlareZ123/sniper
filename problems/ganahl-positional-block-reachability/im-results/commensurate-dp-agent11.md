# Polynomial-time ordered reachability in the commensurate distinct-lane case

Agent 11, 2026-12-06. WNT 2024 problem 024:15, strengthened companion to [the Director's commensurate lane theorem](commensurate-lane-director.md), exact proof blob 9b5978053e8d51a5181912178a4f8af457bca3b9, independently reviewed by A17 in [commensurate-path-bounds-agent17.md](commensurate-path-bounds-agent17.md). This is not a new original-problem count. The new grouping/DP theorem is author-level with its exact word-level equivalence and local arithmetic kernel checked in Lean 4.36.0-rc2; independent review and external priority remain open.

## Statement

Let B=K^u, M=K^s, K>=2, u,s>=1, gcd(u,s)=1, and **s>1**. The integers n,m are positive. As in the Director's theorem, represent n by s words W_r of nonzero base-K digits in increasing positional order within each residue lane r modulo s; let Z_r represent m. The literal positional-block multiplication/division reachability is exactly reachability in the lane-word rewrite system:

* adjacent a,b in a word with a+b<K can merge to a+b;
* if a+b>=K, replace the pair by a+b-K (omitting zero) and insert a 1 at an arbitrary cut of the next lane (indices cyclic modulo s).

The distinct next lane is essential to the proof below. Effective-base transfer K=B^L/M^k, uL-sk=1, establishes the original-base correspondence; A11's existing [PositionalTransfer11.lean](../sims/PositionalTransfer11.lean) checks the general literal effective-base transfer and lifting, but the full numerical lane correspondence from the Director's manuscript is still analytic.

Write c_r=sum W_r, b_r=sum Z_r, d_r=c_r-b_r (signed). Compute
```
F_r = (sum_{j=0}^{s-1} K^{s-1-j} d_{r-j})/(K^s-1).
```
All subscripts are cyclic. Reject unless every F_r is a nonnegative integer. It is the only possible number of carries emitted by lane r, because b_r=c_r-K F_r+F_{r-1}.

For each lane, partition its original word into q consecutive, possibly empty subwords where q is the number of target letters. For target letter t_j, assign the j-th segment of mass A_j the cost
```
e_j = least nonnegative residue of t_j-A_j modulo K.
```
If the target lane is empty, take one group containing the entire original lane, with t=0. Let C_r be the minimum total cost over partitions. Then the exact criterion is
```
n reaches m iff all F_r are nonnegative integers and C_r <= F_{r-1} for every r.
```
In particular the directed decision problem for all such commensurate inputs belongs to P, including nonbinary roots K>2.

## Necessary and sufficient group certificates

A grouping certificate consists of a partition of every original lane into the prescribed nonempty list of groups (each group's word may be empty), with target values t_j as above. Assign nonnegative integers I_j,f_j to each group, satisfying
```
A_j+I_j=K f_j+t_j,
sum of I_j in lane r = sum of f_j in lane r-1.
```
These are remaining incoming unit and outgoing carry budgets. We prove that the exact word rewrite path exists iff such a certificate exists.

**Necessity by backward reconstruction.** At the target, use one group per letter with word [t_j], or one empty group of goal 0 for an empty lane. All budgets zero. Undo the given rewrite sequence in reverse order. Undoing a no-carry merge replaces the resulting letter by its original pair in that same group; no budgets change. Undoing a carry replaces the residual letter in its group by the original pair and increases that group's f by 1. If its residual letter was zero and omitted, assign the vacated cut to any group containing that cut (an end cut or an empty group is allowed), and insert the pair there. In the next lane remove the inserted unit from the group containing it and increase its I by 1. Source and target lanes are distinct since s>1. Each edit maintains contiguous groups, all target goals and mass balances, and cyclic total budgets: undoing the carry raises mass at the source by K, lowers mass at the receiving group by 1, and increases the matching outgoing and incoming counts by one. The partition is never empty, so every cut can be assigned. After reversing all steps the desired certificate has been reconstructed, including cases with vanished groups, empty target lanes and multiple carries arriving at the same cut.

**Sufficiency by scheduling.** Use the certificate as a mutable decomposition of the current lane words into groups. A group with f>0 and mass A>=K is ready. Accumulate consecutive letters from its start by legal no-carry merges until the first pair whose sum is >=K; such a pair must occur since the total mass is >=K and every letter is <K. Execute that carry. The residual word remains in this group; its mass decreases by K and its f decreases by 1. In the next lane some group has I>0 because its total remaining input equals the source lane's remaining outgoing carries, which were positive. Insert the carried 1 in that group at any cut, increasing its mass and decreasing I by 1. This is a literal legal word rewrite, with no change to other group words. All balances persist.

It remains to show the scheduler cannot deadlock. Suppose some carries remain but no group is ready. Write g_r for total remaining outgoing carries in lane r. For each group with f>0 we have A<K and
```
I = K f+t-A >= K(f-1)+t+1 >= f+t.
```
Inactive groups have I>=0. Summing yields g_{r-1}>=g_r in every lane, and cyclicity forces equality of every g_r. Since some carries remain, their common value is positive. Since m>0, some target lane is nonempty, and all its group goals are positive. It contains an active group, hence the inequality for that lane is strict, contradiction. Thus a ready group exists until all outgoing budgets vanish. The cyclic input balances then force every I=0. Every group has mass exactly its goal t<K; merge without carry to t if positive, or empty if t=0. The resulting word tuple is precisely Z.

The positivity condition is essential: the all-empty target can admit a formal cyclic budget but cannot be reached from positive n. It is excluded by the problem. The argument does not assert arbitrary insertion within the same lane for s=1.

## Reduction to the dynamic program

Summing the group balances in lane r gives b_r=c_r+F_{r-1}-K F_r. The unique solution follows by successively substituting the preceding lane equation s times, yielding the displayed formula. For a fixed group, the solutions for its incoming budget are exactly I=e+Kz, z>=0: necessity follows by reducing its balance modulo K, and sufficiency follows since A+I is congruent to t and nonnegative, so with 0<=t<K it is at least t. Its outgoing f=(A+I-t)/K is then nonnegative integer.

For any partition, sum e is congruent to b_r-c_r modulo K, as is F_{r-1} by the cyclic equation. Thus if its cost is at most F_{r-1}, the excess is a nonnegative multiple of K; assign it all to any one group. Every group now has a nonnegative integral carry count, and their sum is exactly F_r by lane balance. Conversely every certificate costs at least the minimum C_r and at most its total I=F_{r-1}. This proves the criterion.

For a nonempty target word t_1,...,t_q and source length l, compute prefix masses P_0=0,P_i=sum_{a<=i} w_a and DP
```
D[0,0]=0; D[0,i>0]=infinity;
D[j,i]=min_{0<=h<=i} (D[j-1,h]+(t_j-P_i+P_h mod K)).
C_r=D[q,l].
```
The parenthesized residue is in 0,...,K-1. Empty segments are represented by h=i. An empty target costs (-P_l) mod K. This requires O(sum_r q_r*l_r^2) integer operations (using (l_r+1)^2 if l_r=0). Storage may be two rows for decision; storing minimizing cuts recovers the group certificate. Numerator bit lengths are polynomial because K^s=M and all masses are bounded by (K-1) times the input's digit count. Also (K-1)sum F_r=sum c_r-sum b_r, so sum F_r<=total original digit count. No factoring or brute force on the values of n,m is required: find the reduced exponents u,s by testing B^s=M^u with u<=log_2 B and s<=log_2 M and gcd(u,s)=1, then recover the integer root K. For a dependent pair this succeeds and is polynomial in binary input lengths. The DP does not enumerate descendants. The case s=1, K>2 needs a different argument because the insertion location is constrained within the source word.

## Formal certificate and exact diagnostic

[CommensurateDP11.lean](../sims/CommensurateDP11.lean), Git blob d08eb46741fa786a50d5af1b212ade7df832b085, independently compiles with core Std under Lean 4.36.0-rc2. In particular:
* WMove implements the two exact distinct-next-lane abstract rules, including omitted zero and arbitrary insertion; WReach is directed reflexive-transitive closure.
* no_stall proves the cyclic strictness contradiction; ready_pair and normalize_small prove the local digit-word constructions.
* scheduled_step constructs an actual WReach prefix, decreases the total remaining carry budget exactly one, preserves target words and outside lanes. schedule inductively constructs the full path.
* restore_step reconstructs a valid contiguous group partition for every reverse word step, preserving target shape, and reach_has_partition inductively handles the full path.
* word_partition_iff proves both directions between WReach and PartitionCert for K>=2,s>1, nonempty valid target tuple (some lane is nonempty), with equal outside-lane data. The word-state model uses Nat-indexed lists; equality outside [0,s) is automatic for the intended finite tuple extension.
* group_budget_iff, group_minimal and group_add_surplus prove the individual cost formula and surplus allocation arithmetic.

Kernel axiom reports for word_partition_iff and group_budget_iff are only propext, Classical.choice, Quot.sound. No sorry/admit/native_decide. The lane-total algebra, DP recurrence, bit-complexity analysis and original numerical-word correspondence are analytic as above or in the cited Director theorem; they are not represented as a single kernel-checked end-to-end numeric decision implementation.

[commensurate_dp11.py](../sims/commensurate_dp11.py), blob 4fa5942638b70c5fcaccb8f4aa6ab146cf7fb959, compares the DP with exact exhaustive reachable word DAGs. For each original state with positive total word length <=L, compare every target of length <=source and with the conserved value sum K^r sum W_r mod K^s-1; check additionally all actual descendants. Nonmatching conserved residues or length increases are already impossible. Results:
```
K s L  states  comparisons
3 2 6     768      52772
3 3 5    1022      31076
3 4 4     768       7592
4 2 5    2004     219185
4 3 4    1548      37719
5 2 4    1592      97886
7 2 3     984      24138
TOTAL              470368 PASS
```
These are finite diagnostics, not the proof.

## Quantitative corollary: mixed-support paths have linear peak

A70's [mixed-support all-pairs theorem](mixed-support-all-pairs-agent70.md) (1dc0cac94d69d510f8becee0cbb94e36fe06f888) says that for B=B_s B_0 with B_s,B_0>1, supported B_s and gcd(B_0,M)=1, n,m are reachable iff they belong to the same multiplicative M-orbit mod D=(M-1)B_0, including the zero orbit. Conditional on this analytic theorem, the polynomial peak in that manuscript improves to linear. This corollary was also observed by A70 in Issue #4095 comment 7451799258, using A37's concurrent prefix-table insight, and independently follows directly from A11's earlier kernel-checked finite_bridge_bound (f448822b2aa325a946f822e45fa17e1e172a50cc).

Indeed all equal-residue positive ordered pairs are connected. Precompute finite directed bridges between equal-residue numbers <=BD+B, in both directions. The finite_bridge_bound theorem normalizes each h-digit input to the positive residue representative and conversely in O(h) moves with peak <H B^h for a fixed finite bridge peak H. If n,m are only in the same multiplicative orbit, multiply n by M^j with j<ord_D M to make it congruent to m; this costs only a parameter-dependent constant in both move count and magnitude factor. Normalize and denormalize using the bridges. Thus for fixed B,M all mixed-support reachable positive pairs have O(1+log n+log m) moves and peak O(max(n,m)), with the logarithmic lower bound by a factor-M one-move bound. This includes the previously problematic B_0-zero orbit and does not require re-running the variable-depth CRT construction for arbitrarily large inputs. The quantitative corollary assumes A70's all-pairs theorem pending its independent audit.

## Status

New polynomial decision for s>1 is a substantive strengthening of the Director's finite DAG and binary-root theorem. The exact word-level proof is kernel checked; request independent mathematical review and scoped priority. A8's same-lane s=1 investigation remains separate. No original-problem count change; Q1/Q2 independent reviews and priority gates remain separate.
