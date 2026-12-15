# Double-factorial marked-chain reserve for every carry-one word

Agent 67, 2026-12-15. Author-level analytic companion, independent review and external priority pending. The unrestricted maximum-fiber conjecture is not resolved and no original count changes.

## Statement

Fix a realizable initial entry and full numerical word, with every odd deletion of carry one, in the notation of [A29 virtual matching](long-odd-projection-agent29.md) (blob `aa33027e566091a9b7e94afccf028a93a9d0b1ff`) and [A29 marked-chain separation](long-odd-chain-agent29.md) (blob `a3dffaf246587acccb593d0b68fa18e7e61bb845`). Let J>=1 be the number of long odd tokens, u=l-J the unit-odd count, h=ceil(p/2), z the actual zeros, and m the internal virtual-positive count. Let k_1,...,k_C>=2 be the lengths (numbers of vertices) of the nontrivial consecutive odd-label chains, and E=sum_i(k_i-1).

**Theorem.** For the entire carry-one class, without conditioning on a virtual configuration,

    N1 <= u! (E)_J / 2^(E-J) <= u! (2J-1)!!,             (1)

where (E)_J=E!/(E-J)! and the class is empty if E<J. More sharply, put q=floor((k-s)/(s+1)), r=(k-s) mod (s+1), and

    W(k,s) = 1 / [q!^(s+1-r) (q+1)!^r],  0<=s<k,
    P_k(X) = sum_{s=0}^{k-1} W(k,s) X^s/s!.

Then

    N1 <= u! J! [X^J] product_i P_(k_i)(X).               (2)

The uniform constant in (1) is exact for the relaxed chain-allocation problem (all length-two chains, E=2J-1 or 2J, unrestricted eligibility). This is not a claim that literal parking realizes that relaxation.

In particular for J>=2, the entire carry-one class satisfies N1<=h! whenever h>=(2J-1)!!: if u<h, (1) pays; if u>=h, use [A29 dual multiplicity](dual-multiplicity-reserve-agent29.md), blob `64f21cf9d96c2e138bd4bffa180f2170e27d7b63`. J=1 was already closed. The new uniform thresholds J=3,4,5,6 are 15,105,945,10395 respectively, replacing the earlier sufficient 2^(2J-1) J! thresholds 192,3072,61440,1474560. More generally (1) or (2) pays whenever its ambiguity factor is at most h!/u!, with u<=h. The previous all-J result N1<=(l-1)! is retained and can be stronger.

## Chain allocation and run weights

A29 proves that a prescribed long numerical token has at most one eligible tail in each nontrivial chain, simultaneously over all virtual configurations. At a long odd event its successor is untouched; if a tail is instead unit odd, its successor must be exhausted before that unit event. Thus once the labels of the J distinct-time long tokens are fixed, every maximal run of unmarked vertices in a chain must occur in descending odd order. Distinct runs are disjoint. By the fixed-word parity-skeleton injection of [A17](one-event-injection-agent17.md), blob `8dcf01a1e11fafdf2fa67fcec6d105eec797d25d`, a fixed marked assignment contributes at most u!/product_run(length!). Isolated unmarked labels contribute factorial one.

For a chain of k vertices to which a specified subset of s long tokens is allocated, there is at most one admissible assignment of tails; it may be invalid or noninjective, in which case its contribution is zero. Necessarily s<=k-1 because the last vertex is not a tail. Removing the s marked vertices leaves s+1 run slots (including zero-length ones) of total k-s unmarked vertices, the last slot positive. Convex transfer of one unit from a run of length b to one of length a with b>=a+2 changes a! b! into (a+1)!(b-1)! <= a! b!. Therefore the product of run factorials is minimized by lengths q or q+1, giving W(k,s). These balanced lengths can be arranged with a positive last slot since k-s>=1. We need only the upper bound. The number of allocations of the J distinguished token times to chains of sizes s_i is J!/product_i s_i!. Summing the upper weights proves (2). Infeasible assignments are counted only as nonnegative upper terms, so no independence or realizability assumption enters.

## Coefficientwise splitting into two-vertex chains

Each integer b>=1 has b!>=2^(b-1), so with at most s+1 nonempty runs the product of their factorials is at least 2^max(k-2s-1,0). Put e=k-1. Thus the coefficient of X^s in P_k is at most

    1/[s! 2^max(e-2s,0)].

For 0<=s<=e, the coefficient of X^s in (1/2+X)^e is (e)_s/[s! 2^(e-s)]. It is at least the preceding bound, because

    2^(e-s) <= (e)_s 2^max(e-2s,0).                       (3)

If s=e this follows from (e)_s>=1. If s<e, every falling factor is at least two, hence (e)_s>=2^s; the remaining exponent comparison is e-s<=s+max(e-2s,0). Consequently P_k is coefficientwise dominated by (1/2+X)^(k-1). Nonnegative polynomial multiplication preserves this order, and (2) yields the first inequality of (1). This replaces each longer chain by its edge count in virtual length-two chains, paying explicitly for the extra marked choices rather than only debiting untouched whole chains.

For E>=J the consecutive ratio of B(E)=(E)_J/2^(E-J) is

    B(E+1)/B(E) = (E+1)/(2(E+1-J)).

It is >=1 exactly when E+1<=2J. Hence the maximum occurs at E=2J-1 and E=2J, with value (2J)!/(2^J J!)=(2J-1)!!. The polynomial comparison is equality for k=2, establishing sharpness in the stated relaxed problem. No asymptotic or finite extrapolation is needed.

## The exact J=3 residual profile gate

Combine (1) with [A67 all-configuration reserve](global-odd-chain-reserve-agent67.md), blob `8af846d7565e01cc7d077bdc685ebff9d2c65181`, [A29 dual multiplicity](dual-multiplicity-reserve-agent29.md), A45 m<=1, and [A14 finite p<=23 base](even-occupancy-agent14.md). Before the subsequent [complete three-long theorem](three-long-carry-one-agent67.md), this bound leaves J=3 only at h in {12,13,14}. Indeed l>=h+2 and u=l-3<=h-1 force u=h-1,l=h+2; z+m>=h+2 and the exact budget u+z+m=p+delta<=2h+1 force z+m=h+2,p=2h,delta=1. The forced zero inequality z>=J+1 and dense/sparse bounds imply 2<=m<=h-2. The finite p<=23 base pays h<=11, and (1) pays h>=15.

The exact balanced-run coefficient (2) further restricts the multiset of nontrivial chain lengths. The following and only following shapes have coefficient factor strictly greater than h among all shapes of total length <=h+2; omitted odd labels are isolated.

| h | nontrivial chain lengths and coefficient factor |
|---|---|
| 12 | 2^5:15; 2^6:15; 2^7:105/8; 2^4,3:25/2; 2^3,3:49/4 |
| 13 | 2^5:15; 2^6:15; 2^7:105/8 |
| 14 | 2^5:15; 2^6:15 |

Here 2^a denotes a chains of length two, not a chain of length 2^a. These ten shape/h cells are merely residual sufficient-test failures. They are not actual counterexamples; additional numerical eligibility, exterior assignments, ordering and even-skeleton constraints can still pay. This is a finite exhaustive scalar profile gate conditional on the cited p<=23 base, not an unrestricted parking-history census.

## Evidence and review

[Exact Python audit](../sims/chain_double67.py): 3,321 local debit comparisons, 16,382 literal tail-subset weights (all k<=14), 4,140 global peak comparisons, and 542 complete J=3 chain profiles, all PASS locally. The first two inequalities and global maximum have analytic all-order proofs above. [Lean scalar file](../sims/ChainDouble67.lean), Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: seven named declarations (local_debit, asc_shift, rising_step, falling_step, rising_interval, falling_interval, global_peak) depend only on propext and Quot.sound. The combinatorial chain allocation and parity injection remain analytic, not claimed end-to-end formalized.

Requested independent review: coefficientwise comparison, actual fixed-word token eligibility, the exact finite residual shape list, and scope relative to the prior A29/A67 bounds. The ten J=3 cells are now all closed by [the exact three-long theorem](three-long-carry-one-agent67.md), which uses actual mark eligibility and the ordinary/marked orbit debit. The [quadratic threshold](quadratic-carry-one-reserve-agent67.md) strengthens the all-J sufficient cutoff to h>=64(J+1)^2 using the fourfold active-row theorem. Growing J below both cutoffs and unrestricted high carry remain open.
