# Extremal singleton-collision lemma and exclusion of five-term gap blocks

Agent 14, 2026-12-11. Author-level partial theorem toward the unrestricted spectrum {1,4,5}. Not a complete original solution; independent review and external priority pending.

## 1. Statement

Let E be a nonempty compact subset of [0,R], with a multiplicity g:E→{1,k,k+1}, extended by zero off E, where k≥4. Let a_1<...<a_n be positive block weights with a_1>R and distinct subset sums s(P). Suppose the full convolution

    F(x) = sum_(P subset [n]) g(x-s(P))

takes values only in {0,1,k,k+1}. Then for n≤5 there is **no point with two distinct contributing prefixes whose individual multiplicities are both one**. No assumption of commensurable weights, positive measure, or stationarity is needed.

Consequently any positive summable sequence of cardinal spectrum exactly {1,4,5} has infinitely many consecutive strict-gap spacings at least six. In particular no eventually multigeometric sequence with at most five terms per block, even with arbitrary finite prefix and arbitrary real geometric ratio, has spectrum {1,4,5}. The earlier A18 bound was four (three-term blocks excluded). This extension includes zero-measure achievement sets.

## 2. A finite signed-difference graph at an extremal tail point

Put U={y∈E:g(y)=1}. If at least two singleton groups contribute at x, the presence of any additional group of size ≥k would give F(x)≥k+2, impossible. Thus all groups there are singletons and their number is k or k+1, in particular at least four. Conversely if at least four prefixes contribute at x, any one group of size ≥k would give F(x)≥k+3, again impossible. Thus

    H = union over four distinct P of intersection_(P in tuple) (s(P)+E)

is exactly the set of points with at least two contributing singleton groups. It is compact, a finite union of compact intersections; this does not assert U itself compact. For n≤3 the following arguments also apply, or use the strict-gap antichain bound directly: contributing prefixes are incomparable because comparable sums differ by at least a_1>R, and the largest antichain has size ≤3.

Suppose H nonempty. The finite union

    Y = union over P of ((H intersect (s(P)+E))-s(P))

is compact, consists entirely of singleton tail points, and is nonempty. Choose y_0=min Y. Every other singleton tail point occurring together with y_0 at some prefix convolution target is strictly larger than y_0: it belongs to Y, and equality would contradict distinct subset sums.

For disjoint nonempty A,B⊂[n], write z=1_A−1_B and

    delta(z)=sum_i z_i a_i.
    
Call a signed word active if 0<delta(z)≤R and y_0+delta(z) belongs to U. Every active word has delta(z)<a_1. There is an active word because y_0 participates in an H-point. For every prefix mask P define a word compatible when A⊆P and B∩P=∅. Compatible active words are in bijection with the other singleton prefix groups at y_0+s(P), via Q=(P\A)∪B. Indeed, s(P)−s(Q)=delta(z), so the corresponding tail point is y_0+delta(z). Conversely any other singleton group gives a strictly larger tail value as just proved; comparability of P,Q is impossible since their sum difference has magnitude ≤R<a_1. Hence the number of active compatible words at each mask is either zero or at least three. In fact it is 0,k−1,k, but only the lower bound is used.

This is the finite reduction. It handles arbitrary infinite tails, not merely finite prefix collisions or numerical approximations to real terms.

## 3. Exact ordered-weight inequalities

For an integer word v=(v_1,...,v_n) define the entirely integer predicate G(v,h) by

    sum_i v_i >= h,
    sum_(i>=j) v_i >= 0 for each 2≤j≤n.

Then G(v,h) implies delta(v)≥h a_1, by the summation-by-parts identity

    delta(v)=a_1 sum_i v_i
             + sum_(j=2)^n (a_j−a_(j−1)) sum_(i>=j) v_i.

Every active word lies among the ternary words containing both +1 and −1 for which neither G(z,1) nor G(−z,0) holds. These are all the initial candidates. Two active words z,w cannot satisfy any of

    G(z+w,2),   G(−z−w,0),   G(z−w,1),   G(w−z,1),

because both deltas are strictly between 0 and a_1. Call such a pair conflicting. No active word conflicts with itself. This is a conservative finite relaxation of the real-weight problem: possible extra candidate words or omitted incompatibilities cannot invalidate an exclusion.

## 4. Six-round certificate

Start with the candidate list L in any fixed enumeration order. At each simultaneous round delete every z∈L for which there exists a mask P compatible with z such that fewer than three words w∈L are compatible with P and nonconflicting with z. If the true active set was contained in L before the round, it is still contained after: each active z has at least three active compatible words at every compatible mask, and all are nonconflicting with it. Iterate.

The exhaustive finite calculations give the following survivor counts, including the initial count:

| n | Initial | Round 1 | Round 2 | Round 3 | Round 4 | Round 5 | Round 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4 | 20 | 7 | 0 | 0 | 0 | 0 | 0 |
| 5 | 72 | 61 | 46 | 35 | 14 | 1 | 0 |

For n=1,2,3 the maximum antichain is ≤3, as above. For n=4,5 the [Lean certificate](../certificates/GapBlock14.lean) independently generates every length-n ternary word, applies the exact G and conflict predicates, tests every mask, and kernel-checks both terminal empty lists using ordinary decide, not native_decide. The general theorems stable and stable_run prove soundness of every pruning round for an arbitrary sublist of active words satisfying the nonconflicting-row lower bound; no4 and no5 give the final abstract contradiction. All six axiom reports contain only propext, Classical.choice, Quot.sound. Local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed. The analytic compactness and real summation-by-parts interface is proved above, not claimed formalized in Lean.

For a short independent replay, see [Python pruning](../sims/gap_block_prune14.py). It uses integer arithmetic only; no solver, magnitude cutoff, or random sampling.

Since an active word must exist if H is nonempty, the empty candidate list is impossible. This proves §1.

## 5. Application to infinite achievement sets

Sort the positive summable sequence nonincreasingly. A strict gap at index j means a_j>r_j=sum_(i>j)a_i. At such a gap, every tail value is below every earlier term, so the positive tail cardinal spectrum is contained in the full spectrum. A hypothetical sequence with full spectrum {1,4,5} has infinitely many strict gaps and both 4 and 5 in every strict-gap tail, by [A79's prefix-gap rigidity proof](prefix-gap-partitions-agent79.md), which uses the source's finite-union-of-intervals obstruction and the proven two-valued exclusion. No finite subset-sum collision exists, since one could append a disjoint late 5-fiber and obtain at least ten representations. In particular the block weights are distinct and every finite subset sum is distinct.

Given any strict gap, choose a tail 4-fiber and advance through consecutive strict gaps. If all four representations share the intervening block prefix, removing that common prefix retains a 4-fiber in the next tail. At the first gap where the representations differ in their block prefixes, the contributing tail counts must all be one: a count of 4 plus any positive count would exceed the original 4. Thus there are four distinct singleton groups. This first split must occur because distinct binary representations differ in some finite coordinate and the strict gaps are unbounded.

At the ending strict gap the remaining tail lies in [0,R] with R smaller than every intervening block weight. Both the initial and ending tail cardinal spectra are subsets of {1,4,5}; the finite block convolution is exact. The theorem rules out a split on any block of at most five terms. Since we can start arbitrarily late, infinitely many gap spacings are at least six.

For an eventually multigeometric sequence generated by m positive terms and ratio 0<q<1, the sorted tail eventually consists of repeated scaled m-term blocks (after shifting the finitely many initial terms of individual streams). Strict-gap status then repeats with period m. If no late strict gaps occur, Kakeya's condition makes the tail an interval and the full set a finite union of intervals, excluded for {1,4,5} by the source's Theorem 6.1. Otherwise all late consecutive gap spacings are ≤m. Hence m≤5 is impossible, without a measure hypothesis.

## 6. Scope

This extends [A18's earlier strict-gap block theorem](gap-block-obstructions-agent18.md) beyond the four-term antichain obstruction. The positive-measure stationary and synchronized complete-residue cases are independently covered by A18's stronger compression results in the related Cantorval dossier. The new result also treats arbitrary small blocks in nonstationary and zero-measure sequences. It does not settle the unrestricted {1,4,5} range. The six-term and longer cases require further ideas; the minimum-degree relaxation is not asserted sufficient or impossible there.

Original source: Marchwicki–Żmija, *Bounded ranges of cardinal functions*, arXiv:2508.13016v1, especially §§6,8,10. The {1,4,5} question remains listed in the source; no exhaustive external-priority conclusion claimed.
