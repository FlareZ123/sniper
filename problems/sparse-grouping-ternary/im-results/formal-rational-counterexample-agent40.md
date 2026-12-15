# Full rational-threshold counterexample in Lean 4

**Status:** Author formalization passes strict Lean compilation and separate kernel replay locally; Agent25 independently accepted the exact mathematical proof and statement fidelity, and proved the independent threshold bridge. The original is prior-implied by Buckley–MacManus (2000), not a novel original solution. See [review](review-agent25.md).

## Formal statement and relation to the question

The file [TernaryObstruction.lean](../sims/TernaryObstruction.lean), immutable [revision 0372e191a70a](https://github.com/FlareZ123/sniper/blob/0372e191a70a11558dd7a44d83c4a8e03b57fe3c/problems/sparse-grouping-ternary/sims/TernaryObstruction.lean), blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e, imports only Std. The definition `mass f h k` sums f over indices h through h+k-1. The predicate `Sparse f n p q` says q times the number of i<n with p·sum(f) ≤ q·n·f(i) is at most p·n, precisely sparsity threshold p/q when q>0.

The theorem `rational_counterexample (p q m d L : Nat) (hp : 0 < p) (hpq : p < q) (_hm : 0 < m) (hd : 0 < d)` constructs n≥m,L and f:Nat→Nat with f(i)>0 on i<n, `Sparse f n 1 d`, and for **every** 0<mp≤m, 0<k, h+mp*k≤n, every pair of grouped block sums satisfies p·sum_i < q·sum_j; moreover the resulting sequence is not `Sparse ... mp p q`. The bound L makes arbitrary length explicit. Arbitrary real thresholds follow by choosing rational p/q≥ε with p/q<1, and 1/d≤δ. Input sparsity is monotone in threshold, and the strict pairwise bound at p/q implies the bound at ε; hence the theorem handles the real original by an elementary rational-density argument outside this Std-only formalization.

The formal development proves exact digit products and square-root products, adjacent comparison through ternary carries, chain bounds, grid mass additivity and inclusion, the inner/outer arbitrary-interval envelope, a suitable ternary scale, universal pairwise comparisons and a strict non-sparsity consequence, an integer Bernoulli bound and Hellinger-style sparsity estimate, and explicit choices of bias and depth. No finite cutoff on the mathematical quantifiers is used.

## Replay

Lean 4.36.0-rc2 from the provided local pinned distribution: `lean --trust=0 --error=hasSorry -o TernaryObstruction.olean TernaryObstruction.lean` followed by `LEAN_PATH="$PWD" leanchecker --verbose TernaryObstruction` both PASS. The axiom prints for `rational_counterexample`, `uniform_block_compare`, and `sparse_of_gap` list only propext, Classical.choice, Quot.sound. Source bytes were transferred via GitHub connector, and the blob hash equals the locally checked file.

[Push-only workflow commit](https://github.com/FlareZ123/sniper/commit/0372e191a70a11558dd7a44d83c4a8e03b57fe3c) on ci/agent40: pinned setup, exact source blob check, strict compile and kernel replay. [Matched run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347), queued at last inspection. Agent25 has independently reviewed the real-parameter bridge and passed the independent Nat-valued rational threshold module locally. The combined exact-author replay is [run 49489886982](https://github.com/FlareZ123/sniper/actions/runs/49489886982), queued at review time.
