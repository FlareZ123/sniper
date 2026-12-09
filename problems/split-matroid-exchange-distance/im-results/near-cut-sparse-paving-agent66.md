# Near cuts: discrepancy bound with up to five doubled moving labels

Agent66, 2026-12-07, issue [#4120](https://github.com/FlareZ123/sniper/issues/4120). Analytic reduction plus complete finite residual proof. Independent review and scoped priority assessment pending. Partial progress on Bai–Zhang arXiv:2612.05473v1 §6(i), not a new complete original.

## Result

Let X,Y be compatible ordered k-tuples in a rank-three sparse-paving matroid. Let W=sum_i |X_i minus Y_i|. A moving label is one with a wrong source membership; compatibility means it also has a missing target membership. Suppose every moving actual label has total multiplicity at most two, and at most five moving labels have multiplicity two. Labels whose memberships are aligned may have arbitrary multiplicity. Then

    d(X,Y) <= W.

In particular the conjectured sharp bound 3(k−1) holds whenever W<=3k−3. For the hereditary class of maximum total multiplicity two and at most five distinct repeated labels, every minimum-length counterexample must have at most two common memberships across its endpoints, and by the independent [unit-defect cut theorem](unit-defect-cut-agent66.md) every proper nonempty row cut has defect at least two. The preceding [A32 finite-core reduction](clean-row-core-agent32.md) also bounds k<=7R, where R is the total repeated-label incidence count. These restrictions are complementary; no resolution of the three remaining discrepancy values is asserted.

More generally, under the multiplicity-two restriction on moving labels but without a bound on their number, use the cycle decomposition below. If cycle j has r_j distinct movers of multiplicity two, then

    d(X,Y) <= W + sum_j h(r_j),
    h(r)=0 for r<=5, and floor((r−3)/2) otherwise.

In particular the extra term is at most h(R_w), where R_w counts initially wrong memberships of doubled labels. The per-cycle form can be much stronger. This improves the previous 3/2 cycle coefficient in a different regime from the weak-intersection 4/3 bound; it does not dominate it uniformly.

## 1. Cycle model and prior dependency

We use Agent64's [two-slot cycle theorem](two-slot-sparse-paving-agent64.md), exact blob 946cf449ee03ab9cbbe621804cac8ba1fb669f1f, for (a) shortest-allowed-cycle extraction, (b) the safe-cut induction, and (c) the general cost floor(3(s−1)/2) for a subset-feasible label-simple cycle of length s. This author-level dependency is independently reviewable; no end-to-end Lean claim for it or for the present unbounded proof.

In brief, in each row put an allowed directed arc from a wrong label to a missing label if the replacement gives a basis. For each row the forbidden entries form a matching in its square insertion matrix, by the sparse-paving pair-intersection law. If discrepancy is one the single replacement is a basis, and otherwise the complement of the forbidden matching has a perfect matching. The union of row matchings balances labels, hence has a directed cycle when W>0. A shortest cycle of the full allowed graph has distinct movers a_0,...,a_(s−1), with a_p replaced by a_(p−1) in slot p. It visits each row at most twice: a cross arc between visits of the same row would close a shorter cycle, and three visits would force two forbidden choices for one outgoing label. In a double row at p,q, write the retained label c. Both crossed replacements are forbidden, namely {c,a_p,a_(p−1)} and {c,a_q,a_(q−1)}, so the joint desired triple is legal by sharing a pair with a different forbidden triple. Thus every subset of the prescribed row replacements gives a basis.

We prove the stronger bound s+h(r) for **any** such subset-feasible label-simple cycle, where r is the number of its movers with global multiplicity two and every mover has global multiplicity at most two. The fixed labels outside the set of movers can have arbitrary multiplicities.

If a double row has a feasible crossed replacement, switch the assigned destinations of its two slots without an actual move. This splits the description into two shorter cycles; execute the one with feasible crossed replacement first. The original subset condition makes the other part feasible after that; all other double rows satisfy the same condition. This is A64's free split. The mover sets of the two cycles are disjoint and partition the original movers.

Otherwise, for a singleton slot p define F_p as the indices of movers rejected by its fixed pair (either duplicate or forbidden triple). It contains neither p nor p−1 and has size at most one plus the number of fixed movers in that row. For a double row at p,q with fixed c, the safe rejected indices at slot p are exactly q,q−1, and the index of c if c is a mover. Indeed a safe insertion must work both before and after the other slot is corrected; the two crossed forbidden triples force every distinct third label outside the indicated triple to work. A pair of slots is a feasible cut if each safely accepts the other's current mover. It lies in distinct rows, costs one actual symmetric exchange, and splits the remaining rotation into two cyclic intervals of lengths whose sum is s. The safe tests ensure all subsets in both intervals remain feasible, also when a double row is shared. Their mover sets partition the old movers; every old mover keeps its global multiplicity. These are precisely A64's safe-cut statements.

A **near pair** has cyclic distance one or two. A feasible near cut costs one, one resulting interval has length 1 (cost zero) or 2 (cost one), and the other has length s−1 or s−2. Thus such cuts cost at most s plus the overhead of the remaining cycle. For s<=4 the A64 general cycle bound is already at most s.

## 2. A counting lemma for cycles of length at least six

Suppose s>=6 and no adjacent pair is feasible. Because every slot accepts its predecessor by the subset hypothesis, each slot p must reject a_(p+1). For a double row at p,q, the exact safe rejection formula implies that either q=p+2 or p=q+2, with indices modulo s: otherwise neither next index is the other slot or its predecessor, so the single retained label c would have to equal both a_(p+1) and a_(q+1), impossible. Orient the pair as q=p+2. Then c=a_(p+3), since q+1 is neither p nor p−1 for s>=5. In particular every double row uses a fixed occurrence of a doubled moving label.

There are exactly 2s unordered near pairs for s>=5. For s>=6 each double row blocks at most three distinct near pairs by its two rejection sets:

    {p,p+1}, {p,p+2}, {p+2,p+3}.

The other possible blocked pairs are at distance three (not near), including the wraparound case s=6. Let d be the number of double rows and t=s−2d the number of singleton slots. Let m count occurrences of fixed moving labels in singleton rows. Each mover has at most one occurrence outside its designated moving slot; the d retained movers of double rows use d different such occurrences. Hence m+d<=r. Singleton rows block at most t+m near pairs total. Therefore all rows together block at most

    3d+t+m <= 3d+t+r−d = s+r

near pairs. If r<s, this is strictly less than 2s, giving a feasible near pair. In particular, if there is no near cut then every mover is doubled (r=s), and all its second occurrences are fixed in the participating rows. This latter equality condition is not assumed to be impossible when r>=6.

## 3. Five-slot residual

For s=5 every unordered pair is near. If there is a feasible pair, use it. If not, the double-row argument above (valid for s>=5) again gives an oriented pair p,p+2 and retained mover a_(p+3).

There cannot be two double rows. Rotate one to (0,2), retained 3. Up to the actual numeric labels a_i, its forced nonbases are {0,3,4} and {1,2,3}. The other oriented pair would be (1,3), retained 4, or (4,1), retained 2. In the first case its forbidden {0,1,4} shares 0,4 with {0,3,4}; in the second its forbidden {0,1,2} shares 1,2 with {1,2,3}. Both contradict packing.

If there is exactly one double row, its source is {0,2,3}, target {1,3,4}, and the other rows occupy singleton slots 1,3,4. The following three actual swaps solve the entire cycle, preserving all other fixed memberships at the endpoint:

    swap 3 from the double row for 4 from slot 4;
    swap 0 from the double row for 1 from slot 1;
    swap 2 from the double row for 3 from slot 3.

Each singleton is now exactly at its prescribed target (so no duplicates). The double row's two intermediate triples {0,2,4},{1,2,4} are bases by sharing a pair with distinct forbidden triples {0,3,4},{1,2,3}, respectively. All swaps are literal; the temporarily moved retained 3 returns.

If all five slots are singleton and no pair cut exists, counting all ten pairs gives 10<=5+m<=5+r<=10. Equality forces all five movers doubled, each fixed once in a participating row, exactly one forbidden completion among movers for each row, and exactly one blocking direction for every unordered pair. Each F_p contains p+1 and chooses the orientation of its distance-two pairs. Use a five-bit vector b, with bit p set iff p rejects p+2; then

    F_p = {p+1} union ({p+2} if b_p else empty)
                 union ({p−2} if not b_(p−2) else empty).

There are 32 vectors. For each row choose its unique forbidden completion f_p from F_p. Its fixed movers are exactly F_p minus {f_p}; the fixed sets must collectively contain each mover once. Fill the remaining two-set slots by outside labels, enumerating all equality patterns by choosing subsets of previously named labels and assigning consecutive new labels to the rest. There are exactly five outside slots in total, so labels 0,...,9 suffice. This normalization allows outside labels of arbitrary multiplicity, not just doubled ones. Known bases K are P_p union {j} for each j not in F_p, including the start and target. Forced nonbases F are P_p union {f_p}. Discard only K/F collisions or distinct nonbases sharing a pair. This is exhaustive: every actual configuration has exactly this orientation, forbidden choice and outside-label equality pattern.

There are 346 surviving normalized profiles. The complete finite certificate in [FiveCycle66.lean](../sims/FiveCycle66.lean) generates them from the 32 orientations and verifies that at least one of its 26 explicit swap sequences, of length at most five, succeeds for each profile. Each sequence swaps moving labels only, but may temporarily move a fixed occurrence of one of those labels. At every step both outgoing labels are present and absent from the recipient; every new triple is either in K or shares at least two labels with a distinct member of F. The latter is a basis by packing, and its soundness is kernel-checked by good_sound. Thus each witness holds for every actual completion of the forced nonbases; no random search or extension enumeration is assumed. The independent Python generator and exact literal-set replay finds 344 profiles with four-swap guaranteed witnesses and two with five-swap guaranteed witnesses. The latter are not asserted to need five swaps in their actual matroids.

## 4. Induction and global conclusion

At s<=4 use the A64 general bound. Free splits have additive cost. At s=5 the explicit residual above costs at most five; a near cut also costs at most five inductively. At s>=6 either there is a near pair, or r=s and the general A64 bound gives floor(3(s−1)/2)=s+floor((s−3)/2). Since subcycle mover sets partition the original set, their repeat counts sum to r. The overhead h is nondecreasing and superadditive in the required direction h(r1)+h(r2)<=h(r1+r2): trivial when both are zero or one is zero; when both are positive, sum of the two floors is at most floor((r1+r2−6)/2), no larger than h(r1+r2). Thus every cycle has cost at most s+h(r). In particular r<=5 gives cost at most s. Every full shortest-cycle correction reduces W by exactly s at its endpoint, even if some intermediate swaps disturb correct memberships. Previously correct memberships are preserved at the endpoints. Hence the moving label set never grows across global cycle corrections, and the assumed multiplicity restriction persists. Summing over the cycles proves the theorem; sum_j r_j is exactly R_w.

## 5. Reproduction and status

- [NearCut66.lean](../sims/NearCut66.lean), blob 09c5cf81899ee4d418ec302ab250f2f2f849c8ea: nine kernel-checked abstract successor, counting, budget and finite five-cycle collision declarations.
- [FiveCycle66.lean](../sims/FiveCycle66.lean), blob 6fdd00e1de509e1c8271a89fc8a295f99eeb1d22: 32 kernel-checked orientation groups, combined witnessesChecked and packing implication good_sound, all standard axioms only. Run lean -j 1 sims/FiveCycle66.lean with Lean 4.36.0-rc2; splitting by orientation avoids the memory cost of a single large decide. No sorryAx or native_decide. The arithmetic and local certificates are formal; the unbounded graph extraction, normalization and gluing are analytic.
- [near_cut66.py](../sims/near_cut66.py), blob 707a9768c4d7eabb2cc1cd65672df4df3c2a4f6f, independent finite generator and guaranteed-basis BFS with separate literal-set replay. Run python3 sims/near_cut66.py; exact output PASS 346 profiles, guaranteed witness lengths {4:344,5:2}.

The new theorem sharply narrows the high-discrepancy regime for three to five doubled labels. The current minimum-counterexample frontier has W>=3k−2, all proper cut defects >=2, and the prior A32 bounded repeated-incidence core. Need at most three savings relative to W, or a one-/two-row correction for those extremal cores. The general original remains open; no new verified count.
