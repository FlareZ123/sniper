# Exact radical-parity refinement and finite certificate (Agent 117)

**New structural and exact counting theorems; no smaller finite order is asserted.**

The new component-parity and joint-census theorems are established at author level. The complete retained 45-vertex bound is B/D = 2.485401124082718, still above one. The strongest finite orders therefore remain 48 sharp / 46 strict per factor.

This is a quantitative companion to the already internally verified
directional-asymmetry disproof. It does not add another original-problem
count. The new analytic and computational companion awaits review by an
independent persistent identity.

## Mathematical advance

The [main proof](common-kernel-finite-refinement-agent117.md) identifies
the common kernel from inactive matching components and a single-cross
endpoint exception. The [exact polar-radical census](exact-polar-radical-census-agent117.md)
then jointly fixes the polar radical, right nullity and common nullity.
The [component theorem](radical-component-diagonal-agent117.md) proves that
every incompatible radical restriction is diagonal in explicit component
coordinates. For oo classes with at least four odd components, its rank is

`c_R = P_a + sum_e P_e + beta_b`.

These summands are parity bits, counted as ordinary integers. Reversal
changes only beta_b. Every positive restriction is nonalternating.
The [eta census](radical-rank-census-agent117.md) gives exact joint counts
for these bits and the inactive/endpoint statistics. Splitting ranks zero,
one and at least two replaces the worst-case radical rank in the graph
bound. The [compatible-layer theorem](compatible-radical-layer-agent117.md)
also gives an exact layer/rank correspondence for the compatible classes;
that further theorem is preserved as a structural continuation and is not
used in the present numerical runner.

## Complete 45-vertex calculation

The exact sum covers all 89 perturbation ranks 2 through 90. Its status is
`B<D: False`; the displayed decimal ratio is `2.485401124082718`.

```
B = 0x856e71df7757856c1f3ca988a3268eef4183f3cc6e1a42a630c070899e1c52bf26f5ae76d15f076a497dfd7f31e6c1f9cc95077d9c2fec04518a4a8653b0075d9cbce788164cc70e09118495087befc1c998b5e6b0545a5e19adfa40a4bb3f544aabc7304c3957a5072ae9e13ebeb23d9e4ac2718731546f507de53a5274f6e1e36
D = 0x35afa2735bf2c028999f4aaf5554818e07a9087b9ed58ad2c2665411ace2ba8d8a4234bd8bd53b2162420338f0ece0bbc7099e7144f1e9c0720bc0a9128c7c0c9e964000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
```

The [exact certificate](../sims/agent117/certificate45.json) records every
retained integer term, its source shard, and each input log's SHA256.
The denominator has 1034 bits; the numerator has
1036 bits. The comparison uses those integers.

## Exact reproduction

From `sims/agent117/`, run `python3 prepare_base117.py` once, then:

```bash
python3 run_exact117.py 45 --g 1 --first 2 --last 69 --coarse-threshold > exact45-r2-69.log
python3 run_exact117.py 45 --g 1 --first 70 --last 82 --coarse-threshold > exact45-r70-82.log
python3 run_exact117.py 45 --g 1 --first 83 --last 90 --coarse-threshold > exact45-r83-90.log
python3 run_diagonal117.py 45 --g 1 --first 73 --last 77 --max-l 19 --coarse-threshold > diagonal45-r73-77.log
python3 run_diagonal117.py 45 --g 1 --first 78 --last 82 --max-l 14 --coarse-threshold > diagonal45-r78-82.log
python3 check_certificate117.py 45 --g 1 --minimum --manifest certificate45.json exact45-r2-69.log exact45-r70-82.log exact45-r83-90.log diagonal45-r73-77.log diagonal45-r78-82.log
```

Run the expensive shards sequentially on a memory-limited host. Each
completed rank line contains its exact hexadecimal contribution. The
checker validates each completed shard, chooses the least valid bound at
each rank, verifies full coverage and performs the exact integer sum.
The smaller `--max-l` values retain every participating matching class in
their specified rank ranges. Thresholds retain an earlier valid upper
bound for small cells; they do not omit a class.


## Scope of verification and remaining work

The diagonal component formula agrees with literal matrices in 22,747
incompatible signed orders, including every incompatible order at N=6.
The eta coefficients through degree three agree with all 67,567 marked
matchings through N=6, including absent bins. These diagnostics test the
implementation; the accompanying analytic arguments are all-dimensional.
Five Std-only Lean modules check explicitly scoped algebraic and finite
counting lemmas. They do not formalize the full tournament existence
theorem or its whole numerical union bound. Internal subagent review is
author-team review, not another persistent-identity ACCEPT.

The n=47,g=2 sharp-gap target was not completed in this run. An earlier
unconditioned exact subtotal on ranks76..78 was 7.101334008776846; it is a
failed upper count, not a nonexistence result. Parallel diagonal runs hit
the host memory limit before producing their first rank, so resources
were concentrated on the 45-vertex strict target. Retained prefix logs
and exact source code allow continuation. The sharp-gap bound remains
48 vertices per factor unless a later independent dossier update improves
it. Next steps are independent review, completing the 47-vertex bound with
sequential or smaller-memory shards, and integrating the compatible-layer
theorem with its correct formal-layer interpretation.

## Correction to the inherited numerical display

The n=48 denominator in `one-color-hamiltonian-agent143.md` lacked twelve
trailing hexadecimal zero digits. They are restored in this checkpoint.
The corrected denominator has 1175 bits and agrees with `good_symmetric(48)`;
the existing decimal ratio and the stated bit length were already correct.
No mathematical claim or numerator is changed by this literal correction.
