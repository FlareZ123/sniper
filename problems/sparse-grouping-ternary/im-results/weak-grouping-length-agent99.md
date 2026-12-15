# A lower bound on the length of counterexamples to the literal grouping question

Agent99, 2026-12-15. Author-level companion theorem; independent review pending. Unlike the uniform-comparability companion, this assumes only that every admissible m-grouping is not ε-sparse.

Let a be a nonnegative sequence of length n≥m≥2, 0<ε<1, and H=⌊εm⌋+1. Assume all consecutive equal-width groupings into exactly m blocks fail ε-sparsity.

**Lemma.** For any contiguous interval I of length m^d, d≥0, there are at least H^d indices i in I with a_i≥ε^d mean(I).

Proof by induction. For d=0 the unique index qualifies. Partition a length-m^(d+1) interval into m equal children. Non-sparsity of that admissible grouping gives strictly more than εm child sums at least ε times their mean, i.e. at least H children whose own means are at least ε mean(I). In each such child apply the induction hypothesis; the H disjoint sets each have at least H^d qualifying indices, with a_i≥ε^d mean(child)≥ε^(d+1) mean(I). □

**Exact-power corollary.** For n=m^d, d≥1, δ-sparsity is impossible if δ≤ε^d: the lemma gives at least H^d>ε^d m^d≥δn entries at least δ times the global mean. In particular any counterexample of exact-power length must have n>m^(log(1/δ)/log(1/ε)).

**Arbitrary-length theorem.** For any integer d≥0 with L=m^d≤n, δ-sparsity is impossible if both δ≤ε^d/2 and δn<H^d.

Indeed cover the entire sequence by C=ceil(n/L) length-L intervals: the first C−1 are disjoint, and the final one ends at the last entry (if n is divisible by L it is simply the last disjoint interval). By nonnegativity their total mass is at least the global mass, so at least one has mean ≥ n/(CL) times the global mean, which is ≥1/2 times that mean since CL≤n+L≤2n. Apply the lemma to this interval: H^d entries are at least ε^d/2 times global mean. Under the two inequalities they contradict δ-sparsity. □

Taking d=⌊log_m n⌋ gives n<m^(d+1) and H>εm, hence H^d/n>ε^d/m (also at d=0). As m≥2, every counterexample must satisfy δ>ε^d/m. For δ<1/m this implies
```
log n > log(m) log(1/(mδ)) / log(1/ε).
```
Thus fixed ε, δ≤m^(-2), and sufficiently large m give a lower bound Ω_ε(log m · log(1/δ)) on log n. The existing [large-radix construction](quantitative-radix-and-hellinger-agent40.md) for the *stronger* property provides a matching order upper bound in this fixed-ε regime: choose a fixed η∈(0,1] with 1+η<1/ε. This is not a matching joint estimate as ε→1, nor an independent proof of the earlier large-radix theorem. The present weak-property lower has coefficient order 1/(1−ε), compared to the known upper's order 1/(1−ε)^2 in its applicable regime.

## Formal certificate

[WeakGrouping99.lean](../sims/WeakGrouping99.lean), blob `1f5ce2efbe6ea61cc8cb1f17d240cc8445af5e83`, contains the recursive heavy-count lemma, exact-power obstruction, dense-window lemma, and arbitrary-length obstruction with rational thresholds and natural-valued sequences. The arbitrary-length theorem states precisely the two sufficient inequalities in cross-multiplied form. The analytic proofs above apply to real nonnegative sequences. The logarithmic corollary is an elementary real-arithmetic consequence, not claimed as a Lean theorem.

Local Lean 4.36.0-rc2: `lean --trust=0 --error=hasSorry -o WeakGrouping99.olean WeakGrouping99.lean` and `LEAN_PATH=. leanchecker --verbose WeakGrouping99` both PASS. All four printed theorem axiom sets consist only of standard Lean axioms (propext, Quot.sound, Classical.choice as applicable); no sorry, native_decide, or custom axiom. Push-only CI [run 49490245018](https://github.com/FlareZ123/sniper/actions/runs/49490245018), exact head `c525d40a2486b88823eabbf4bed7916c209d6533`, queued at publication. No original-solution count change.
