# Five misaligned repeated labels: all-rank sparse-paving discrepancy bound and general repeat-sensitive excess

**A103, 2026-12-10, #4120.** Author-level theorem and exact small residual certificate; independent review and external priority pending. The unrestricted sharp-diameter problem is not asserted solved.

## Theorem

Let X,Y be compatible ordered k-tuples of bases of a rank-r sparse paving matroid, with arbitrary literal repetitions. Put W=sum_i |X_i\Y_i|. Call an actual label repeated if its total multiplicity exceeds one, and misaligned if its endpoint row-index memberships differ. Then:

1. If at most five distinct repeated labels are misaligned, d(X,Y) <= W, at every rank. For at most four, the proof is entirely analytic modulo the all-rank local paving bound of A21. Arbitrarily many additional repeated labels may be aligned.
2. More generally, choose the monotone shortest feasible label-cycle decomposition below, with lengths s_j and h_j distinct repeated movers in cycle j. Define g(h)=0 for h<=5 and g(h)=floor((8h-15)/10) for h>=6. Then
       d(X,Y) <= W + sum_j g(h_j).
   In particular the sum of h_j is the number R of initially wrong memberships of repeated actual labels; the excess is at most g(R). The first assertion applies whenever every extracted cycle has at most five repeated movers, even if the global number of misaligned repeated labels is larger.
3. In either case the sharp universal r(k-1) upper bound follows whenever the stated discrepancy bound is at most r(k-1), in particular when there are at least r correct memberships and at most five misaligned repeated labels.

The local theorem underlying these claims is for any label-simple cycle on s slots, at most two per row, whose indicated replacements are subset-feasible. It costs at most s+g(h), where h counts its moving labels of total multiplicity >1 across the active tuple. It has no restriction on the fixed-core overlap or the multiplicities of any repeated label. Rank one is elementary; assume r>=2. All swaps are literal, not exchanges of independently labelled copies.

## 1. Cycle extraction and invariant

For row i, use legal arcs from wrong x to missing y. The forbidden entries in the d_i by d_i matrix form a partial matching: two distinct nonbases with a common removed or inserted label would meet in r-1 elements. For d_i>=2, the complement of a partial matching admits a perfect matching; for d_i=1 its target replacement is legal. Thus the union of chosen row matchings is a balanced directed multigraph on actual labels by compatibility. If W>0, take a shortest directed cycle in the **full** legal-arc graph. Write its distinct labels a_0,...,a_(s-1), and row of slot p as R_p, sending a_p and receiving a_(p-1), indices modulo s. Adjacent slots cannot be one row. Three occurrences of a row would require two forbidden crossed entries with the same removed label, impossible. With two occurrences both crossed replacements are forbidden by shortestness; writing the retained core as C, old labels a,b and desired x,y respectively, these nonbases are C+b+y and C+a+x. The double target C+x+y shares r-1 with a distinct forbidden set and hence is legal. Every subset of the prescribed row replacements is therefore legal.

The extraction is performed at each exact cycle endpoint. Its s wrong memberships disappear and no correct one is lost; each initially wrong repeated membership is removed exactly once. This gives sum s_j=W and sum h_j=R. The invariant of subset-feasible cycles applies also to nonshortest cycles created by cuts.

The local all-rank bound f(s)=floor(3(s-1)/2) in [A21's paving theorem](paving-repeat-agent21.md) (exact blob 8eeece6902ea3b2c7f93b2cf77137370379cd6f9) applies without restrictions on actual repetition or fixed cores. We use it only at residual leaves and for s<=4, where f(s)<=s. This is an author-level analytic dependency.

## 2. Short absent and present chords

A crossed replacement at a doubled row, when legal, gives two shorter cycles with total length s. Execute the child with the legal crossed insertion first; the second then gives the original target at that row. At every other shared row subset feasibility gives the child invariants. Moving labels partition between children.

We may thus assume every doubled row has both crosses forbidden. A singleton pivot at p has row C+a_p and desired C+a_(p-1). For internal label w=a_j (j different from p,p-1), an absent chord replaces a_p by w when w is absent and C+w is a basis. A present chord replaces w by a_(p-1) when w is retained and C-w+a_p+a_(p-1) is a basis. In a doubled row these chord tests must hold both with the other slot in its old state and in its target state. Call such a chord safe. All labels not in the two slots are either absent or in the retained core.

For clarity index pivot p=0 and internal label w=a_j, 1<=j<=s-2. An absent safe chord first uses slots 0,1,...,j with pivot a_0->w, then slots 0,j+1,...,s-1 with pivot w->a_(s-1). A present safe chord executes the latter interval first, using pivot w->a_(s-1), then the former, using pivot a_0->w to restore the retained w. Each child is label-simple; the shared mover w occurs once in each child, and all their moving labels belong to the original set. At a shared nonpivot row, subset feasibility checks its original partial endpoints. At a doubled pivot, safety checks both states of the other slot; the ordinary original partial endpoints and the joint endpoint supply the other required tests. Thus each child is subset-feasible when executed. If a candidate is another slot's old or incoming label we do not use it as a chord.

A short chord means j=1 or j=s-2. Its two lengths are 2 and s-1; the length-two cycle is one literal swap, so the total cost is at most s plus the long child's excess. The short child is fully executed and requires no further recursion.

### No long doubled residual

At a doubled row write C+a+b and target C+x+y, with a->x, b->y and forbidden crosses C+b+y and C+a+x. For the a-slot, every mover distinct from a,x,b,y is safe: if w absent, C+b+w and C+y+w each share r-1 with the distinct nonbasis C+b+y. If w in C, then C-w+a+b+x and C-w+a+y+x each share r-1 with C+a+x. These are precisely the two present-chord tests. Neither uses a global occurrence-distinctness assumption. For s>=5 the two short labels a_(p+1),a_(p-2) are different and not adjacent in cyclic index (their difference is 3); they cannot both lie in the pair of adjacent indices q,q-1 of the other slot. Hence at least one is a safe short absent or present chord. In particular every doubled cycle of length >=5 has either a crossed split or a short chord.

## 3. Cheap three-slot cuts at a singleton pivot

After the above reductions all slots of any hard cycle of length >=5 are in distinct rows, and neither short chord at any row is legal. At a singleton pivot C+a_0 -> C+z, z=a_(s-1), at most one absent internal label w can have C+w forbidden; at most one present internal w can have C-w+a_0+z forbidden. Distinct candidates in either group share r-1. Thus among a_1 and a_(s-2), exactly one is present and the other absent, and the corresponding two nonbases are forced.

Suppose a_1 and a_2 have opposite membership status in the pivot core. Put b=a_1, c=a_2.

* If b is present and c absent, the present short rejection forces C-b+a_0+z forbidden. The absent rejection is C+a_(s-2), so C+c is a basis (c differs from a_(s-2) when s>=5). Use the absent chord to c. The first, length-three child is realized in two swaps: pivot b for c at row 2, then pivot a_0 for b at row 1. The pivot intermediate C-b+a_0+c shares r-1 with the forced present nonbasis, and the child endpoint C+c is legal. Each nonpivot reaches its designated endpoint by its single exchange. All insertions are literal because b was present at pivot, c absent, and designated incoming labels absent at their own rows. The remaining cycle has length s-2.
* If b is absent and c present, C+b is forbidden, and the sole rejected present chord is at a_(s-2), which differs from c. The present chord at c is legal. First execute the length-(s-2) child using pivot c->z, then the length-three child. The latter starts at C-c+a_0+z and is realized by swapping pivot a_0 for b at row 1, then pivot b for c at row 2. The intermediate C-c+z+b shares r-1 with C+b, the final row C+z is the original target, and all swaps are literal.

Both cases have cost at most s plus the long child's excess, since the short child costs two. Reverse the entire cycle from its exact target to its source to obtain the analogous test for a_(s-2),a_(s-3). Reversal exchanges the two forced short nonbasis tests and retains the internal membership statuses. Any found route is reversed to execute the forward cycle. This reversal does not change the total multiplicity of any label. Therefore a hard residual must have, in every row p, one of precisely two patterns:
       {a_(p+1), a_(p+2)} present, {a_(p-2), a_(p-3)} absent;
       or the reverse.
The case s=5 is impossible because the two pairs overlap. All remaining hard leaves have s>=6. For each singleton row, the forced nonbases are C+absent-short-label and C-present-short-label+a_p+a_(p-1).

## 4. Density of repeated movers in a hard residual

Let H be the set of repeated moving labels, h=|H|, and U the complementary set of unique moving indices, u=s-h. A globally unique mover cannot occur in any retained core. Hence each row must have at least one of the two consecutive pairs in Section 3 entirely in H. In particular no pair of U indices has cyclic difference 3, 4, or 5 in either order: if i-j is 3,4,5, there exists p such that i lies in {p+1,p+2} and j in {p-3,p-2}, contrary to the required pattern.

If U is empty the density bound is immediate. Otherwise list its cyclic gaps. Each gap is 1, 2 or at least 6. There is a gap at least 6: if all gaps were <=2, start at a U point and take the first sum of consecutive gaps at least 3. It lies in {3,4}, strictly less than s>=6, giving a forbidden pair. Split the U points into c clusters separated by these long gaps. A cluster has at most three points and span at most two; otherwise a sum of consecutive internal gaps would be 3 or 4. Thus u<=3c, and summing the gap lengths yields s>=u-c+6c=u+5c. Consequently 8u<=3s, equivalently
       5s <= 8h.
If h<=4, s>=6 implies h=4,s=6. In length six every distinct pair of indices has a difference in {3,4,5} in one of the two directions, so u<=1, contrary to u=2. This rules out every hard residual when at most four distinct moving labels are repeated, by an analytic argument.

For h=5 the only possible hard lengths are 6,7,8. The next section closes them with an exact rank-independent finite certificate.

## 5. Exact five-repeat residuals: 1092 canonical profiles

Only the s moving actual labels need to be exchanged in this finite residual certificate. Encode them as bits 0,...,s-1. Each row has an immutable remainder consisting of its nonmoving actual labels, and a variable subset of the moving labels of fixed size q_i. In row i, two distinct forbidden masks must intersect in at most q_i-2 because the common immutable remainder has size r-q_i. **We drop all cross-row restrictions on nonbases and allow row-specific nonbasis families.** This is a relaxation, so a route valid for every such family proves the result for every rank and overlap pattern. No rank or multiplicity bound on the immutable remainder is needed. A swap of two different bits between masks containing exactly one each is a literal exchange in the original rows, with every nonmoving label unchanged.

The exact [C++ checker](../sims/sparse_paving_repeat103.cpp) (blob ce42022f540fa68f5f01ce9223a0265ddc393cd7) enumerates h=5 masks H up to cyclic rotation. For each row, enumerate both allowed patterns of Section 3, and every subset of H other than the two old/desired labels and four specified pattern labels as optional present movers. The two prescribed present labels must be in H. This is exactly every retained-moving mask consistent with Section 3, with no assumption that repeated labels actually occur in other participating rows. The initial and final masks are known bases and the two short failures are forced nonbases. The code checks the forced nonbasis stability and cardinality.

For each profile it proves existence of a route of at most s swaps for all stable completions of the row-specific nonbasis lists. At an adversarial node F, find a candidate route avoiding F. A visited row-mask is certified legal if a known endpoint or sharing q_i-1 with a distinct forbidden mask at that row; otherwise it is unknown. If every visited mask is certified legal, this node is solved. Otherwise branch on each distinct unknown visited row-mask as a possible additional forbidden mask, adding it to F. Its addition preserves stability because the mask was unknown. Any actual completion in which the candidate route fails must contain one such mask. Recursive success of every branch proves the node, since the forced family grows strictly and the universe of row-masks is finite. Identical previously solved nodes are memoized. This is the same abstract adversarial branching soundness as in the earlier [disjoint certificate](../sims/SparsePavingCertificate103.lean).

The candidate search is an ordinary depth-limited exact DFS on tuples of masks, restricted to literal swaps. It checks every intermediate row-mask, tracks at most s swaps and terminates only at the exact endpoint. It prunes W_current>2*remaining since one swap corrects at most two memberships. Heuristic smaller budgets on unknown occurrences are tried first; the last budget 2s is unrestricted. A search failure would return FAIL, not certify the node. Enumeration and branch search use integers only.

Reproduce with g++ -O3 -std=c++17 (assertions enabled) and run the executable with arguments "6 5 1", "7 5 1", "8 5 1" separately:

| s | canonical profiles | PASS | adversarial nodes | DFS states | maximum branch depth |
|---:|---:|---:|---:|---:|---:|
| 6 | 4 | 4 | 8 | 6948 | 1 |
| 7 | 64 | 64 | 129 | 781729 | 2 |
| 8 | 1024 | 1024 | 2051 | 84527537 | 2 |

All 1092 profiles and 2188 adversarial nodes pass. The finite proof is exhaustive, not random evidence. It proves these hard leaves have cost <=s. The C++ search is not fully formalized in Lean. No claim is made for uncompleted larger enumerations.

## 6. Global budget

At a hard leaf with h>=6, use A21's exact local f(s) bound. Its excess over s is floor((s-3)/2); 5s<=8h gives
       10*excess+15 <= 8h.
A crossed split partitions its mover set and preserves the total length. A short two-slot or three-slot cut solves the short child in respectively one or two swaps, leaving a long child whose labels are a subset of the original set. The sum of the solved short costs and the remaining child length equals the parent length. Even if the two child label sets overlap, the short child is solved and not recursed upon. Thus the surviving hard leaves have pairwise disjoint mover label sets within the original cycle. All have h>=6 after Section 5. If there are any, sum the preceding excess inequalities; total excess <=floor((8h-15)/10) for the original h. If no such leaves exist, total cost <=s. This proves s+g(h).

Now sum over the monotone extracted cycles. The h_j count each initially wrong repeated membership once. If some h_j>=6, summing the bounds 10g(h_j)+15<=8h_j for those j gives sum g(h_j)<=g(R). Otherwise the excess vanishes. This proves the theorem, with a constructive algorithm polynomial in the active tuple and ground-set size: the finite residual size for h<=5 is at most eight, the other leaves use A21's polynomial procedure, and cuts/extraction only require basis tests and shortest directed cycles. No claim is made that this gives a shortest path or the all-discrepancy sharp bound for misaligned repetitions.

## 7. Formal scope and next question

[Lean scalar checks](../sims/RepeatedSparsePaving103.lean) exact blob c50a3f977e1260cea0fbef1e8b9d302a8b688305, Lean 4.36.0-rc2 Std, ten named kernel-checked declarations, standard axioms only (propext, Classical.choice, Quot.sound or subsets). They check the short-cut costs, separation of short labels, density and small residual range, the length-six difference obstruction and excess aggregation. The cycle-cut invariants, cyclic cluster combinatorics, and exact finite search are proved separately above, not claimed end-to-end Lean-verified.

This strengthens the aligned-repeat W argument of A103 and the rank-three unrestricted W theorem of A32 in a different direction, and uses the all-rank A21 local paving theorem for its base and residual bounds. For arbitrary repeated movers the result gives a repeat-sensitive bound beyond the uniform 3/2 estimate; for <=5 misaligned repeated labels W suffices. The disjoint/fully aligned all-discrepancy sharp result from the preceding A103 checkpoints remains stronger when applicable. The open part includes high discrepancy even with misaligned repeats, and arbitrary repetition at weak intersection equality. No original verified-count increment.
