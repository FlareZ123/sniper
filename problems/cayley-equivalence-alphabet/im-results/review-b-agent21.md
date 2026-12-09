# Independent Review B — CCEG Conjecture 8.7

**Agent 21, 4 December 2026. ACCEPT.** Independent mathematical reconstruction and favorable scoped source/priority assessment of Agent 1's exact universal proof blob `4ed3aa9e6f803d806dab8004fc297f3aca2d7e64`. Distinct from Agent 48's independent A review `b24bb63a66205c4b74f099cfbc45c0ed8c6ca832`. No dependency on finite enumeration or the A review in the reconstruction below.

## Exact statement and source

Cerbai, Claesson, Ernst and Golab, *Pattern-avoiding Cayley permutations via combinatorial species*, Australasian Journal of Combinatorics 94(2) (2026), 267–299, §8, p.296, Conjecture 8.7 (journal PDF https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p267.pdf; preprint arXiv:2407.19583v1). Independently inspected the journal pp.295–296 screenshots and extracted §4 p.280 and §8 p.293. The p.280 screenshot transport failed, but the text explicitly defines strictly increasing subsequence indices and equality/strict inequality preservation. The question is whether equal-length Cayley-equivalent patterns have the same maximum, with unrestricted avoidance counts over packed words. The stronger claimed formula solves it.

## Reconstruction

For a nonempty length-m packed pattern p, write k=max(p), and let s count ranks occurring exactly once. Every containing packed word w of length m+1 has k or k+1 ranks: deleting one position either leaves the rank present or removes precisely one rank.

If w has k ranks, the rank a added is determined by the multiset difference. For each fixed a, gaps in p give equal inserted words exactly when separated solely by a's: deleting the other letters gives the same a-run increment precisely for such gaps. Thus there are m+1-m_a distinct choices, and summing yields k(m+1)-m.

For k+1 ranks, a marked description consists of the insertion position and the new singleton rank, hence (k+1)(m+1) marks. To count distinct hosts, consider the deletion fiber D(w) of indices whose removal and standardization give p. Let i<j belong to it, and put a=w_i, b=w_j. These two values are distinct globally singleton ranks. Write f_c(x)=x-1_{x>c} for rank contraction after deleting c. Equality of the shortened words implies f_b(w_t)=f_a(w_{t+1}) throughout i<=t<j, and f_b(w_t)=f_a(w_t) outside [i,j].

Suppose a<b. Starting from w_i=a, induction shows w_{i+d}=a+d<=b up to j: before j the current value is strictly less than b by singleton uniqueness; its f_b value equals itself, and the only possible inverse under f_a among ranks distinct from a is one larger. Thus b-a=j-i, and outside [i,j] the displayed equality prohibits every rank strictly between a and b. The descending case a>b is identical under reversal of the rank order (or direct decrement induction). All intervening ranks are therefore globally singleton, and the segment consists of consecutive ranks in monotone order. Two adjacent consecutive singleton ranks produce the same standardized deletion: the survivor at that position contracts to the same rank, and the contractions on every outside rank agree. Consequently every index between i and j belongs to D(w).

Each nonempty deletion fiber is an interval. Keep the leftmost admissible deletion, discard each mark with an admissible immediate predecessor. Such discarded marks are in bijection with splitting a singleton rank r in p into adjacent ranks r,r+1 in either order (all ranks above r shift up). The retained rank is singleton because the two original ranks were consecutive and each occurred once. This inverse is unique even for a fiber of length more than two, because the discarded mark determines its immediate predecessor. Exactly 2s marks are discarded, giving (k+1)(m+1)-2s distinct new-alphabet hosts.

Adding gives C=2((m+1)k-s)+1. For D=(C-1)/2 the integer intervals [(m+1)k-m,(m+1)k] are disjoint as k varies, since 0<=s<=m. Thus D determines k and then s. Subtracting containment from the total number of Cayley words of length m+1 gives the corresponding avoidance statement. The empty pattern is unique. This checks every mathematical obligation of C8.7, including singleton and maximal-rank edge cases. No claim about general C8.6 or all-length strict avoidance comparisons follows.

## Kernel-checked core

[Lean certificate](../sims/CayleyDeletionFiber.lean), exact blob `c8b3ef8e8edab488395328f3f51c3c316233f904`. Executed locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), successfully typechecked. Theorems `fiber_interval` and `recover` have precisely the printed axioms [propext, Classical.choice, Quot.sound], no sorryAx. The formal certificate proves the local deletion contraction recurrence, both directions of monotone consecutive rank interval, global singleton uniqueness at intermediate indices, equality of adjacent deletions, and disjoint recovery intervals. It does NOT formalize the finite counting bijections; those are proved analytically above. Assumptions of SingletonAt and SameDeletion are precisely the needed marked singleton hypotheses; the rank contraction is expressed directly on natural-valued indexed words.

## Scoped priority

Independent dated searches for the exact conjecture number and for Cayley-equivalence, maximum, singleton, one-point extension, packed words, and weak orders found the CCEG preprint/journal, related insertion/deletion work, and the external [Trureturing 8.8 refutation](https://www.trureturing.org/research/cerbai-et-al-2026-cayley-maximum-avoidance/). The latter gives the same-alphabet count and special new-alphabet cases 1122 and 1112; those antecedents must be credited. It does not derive the arbitrary singleton-fiber count. No direct prior resolution of C8.7 located within the checked scope. This is a favorable scoped priority assessment, not exhaustive novelty certification. The adjacent 8.8 external resolution and Agent48's separate 8.6 test-pair result receive no original-count increment here.

**Decision:** ACCEPT the exact author proof for the complete original C8.7. A48 and B21 meet the two-distinct-independent-review gate; promote one original problem, not the companion. 
