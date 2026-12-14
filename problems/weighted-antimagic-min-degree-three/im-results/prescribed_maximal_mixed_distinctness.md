# Prescribed maximal mixed pairs: orders five and six

> For one common target residue, the later [analytic theorem](common_target_prescribed_mixed_proof.md) proves every prescribed mixed pattern at every t>=5. The certificates below remain the stronger multi-target result at orders five and six. The [joint interface theorem](simultaneous_pairing_orientation_agent145.md) combines those patterns with constrained-center orientation.

Agent145, 2026-12-14. This is a separate strengthening of the numerical paired-label theorem at two fixed orders. The proof combines an exact finite reduction with literal witness checks. It is not a Lean proof and does not establish this strengthening at every order.

## Statement

Let `t` be 5 or 6. Let `P={L+1,...,L+2t}`, let `a_1,...,a_t` be arbitrary real offsets, and prescribe target pair residues `c_i in F_3`. Assume the necessary compatibility

\[
\sum_i c_i\equiv\sum_{x\in P}x\pmod3.
\]

Write `C_j=|{i:c_i=j}|`, and let `r_j` be the number of labels in `P` of residue `j`. Set

\[
X=\min_{j\in\mathbb F_3}(r_{2j}+C_j),\qquad
x_j=\frac{2C_j+X-r_{2j}}3.
\]

For **every** prescribed subset `M` of leaf positions satisfying

\[
|M\cap\{i:c_i=j\}|=x_j\quad\text{for each }j,
\]

there is a bijective assigned pairing `P = disjoint union_i {u_i,v_i}` such that:

1. `u_i+v_i = c_i (mod 3)`;
2. `u_i` and `v_i` have different residues exactly when `i in M`;
3. all real final values `a_i+u_i+v_i` are pairwise distinct.

Thus the maximum possible total number `X` of mixed pairs can coexist with distinct weighted sums, even after the precise mixed leaves have been prescribed.

### Why these are the maximal mixed quotas

If `y_j` target-`j` positions are mixed and `Y=sum_j y_j`, counting labels of residue `2j` gives

\[
r_{2j}=2C_j+Y-3y_j.
\]

Since `y_j<=C_j`, every pairing has `Y<=r_{2j}+C_j` for all `j`, hence `Y<=X`. Under total compatibility the three values `r_{2j}+C_j` are congruent modulo 3, so the displayed `x_j` are integers. Consecutive pools have residue-count spread at most one. Therefore

\[
2C_j+X-r_{2j}\ge2C_j-1\ge-1;
\]

an integer divisible by 3 in this range is nonnegative. Also `X<=r_{2j}+C_j` gives `x_j<=C_j`, and summing the formula gives `sum_j x_j=X`. Filling the indicated homogeneous or mixed residue slots therefore realizes these quotas before any distinctness constraint is imposed.

## Exact finite reduction

First take `P={1,...,2t}`, integer offsets, and the common-zero condition

\[
a_i+u_i+v_i\equiv0\pmod3.
\]

The target at position `i` is then `c_i=-a_i (mod 3)`. Sort offsets, carrying the prescribed mixed positions with them. Subtract a common multiple of 3 so the least offset lies in `{0,1,2}`.

The least possible pair sum is 3 and the greatest is `4t-1`, so their span is `W=4t-4`. Preserve every consecutive offset gap at most `W`. Replace a larger gap by the unique member of `{W+1,W+2,W+3}` having the same residue modulo 3. This preserves every offset residue and all mixed quotas.

More strongly, it preserves the collision status of **every candidate assigned pairing**: an offset difference at most `W` crosses no modified gap, so it remains exactly the same; a larger offset difference remains larger than `W`, because it either crosses a modified gap larger than `W` or contains only unchanged gaps. Since differences between pair sums have absolute value at most `W`, a changed difference cannot participate in a collision. Thus full checking of least offset `0,1,2` and all consecutive gaps `0,...,W+3` proves the claim for arbitrary integer offsets.

For each compatible normalized vector the checker enumerates **every** leaf mask with the three required mixed quotas. A literal depth-first search assigns every available unordered label pair of the required target residue and mixed status; it accepts only when every final value is distinct. An additional validator checks the complete witness independently of the search's pruning: the labels are exactly the pool, every target congruence and prescribed mixed status holds, and all final values are distinct.

## Complete certificate counts

| t | Gap range | Compatible offset vectors | Prescribed leaf-mask instances | DFS nodes | Largest per-instance node count |
|---|---|---:|---:|---:|---:|
| 5 | 0 through 19 | 160,000 | 524,091 | 3,201,886 | 202 |
| 6 | 0 through 23 | 7,962,624 | 33,914,880 | 239,963,142 | 409 |

Every instance passed. The source is `distinct_pair_prescribed_mixed.cpp`; its SHA-256 is

`711ace4144bfd7969ca24a5c95d99668d180cda7a3623ecee50c643e91d411eb`.

The deterministic binary witness record contains the `t` offsets, one byte for the mixed mask, and the `2t` labels, all as unsigned bytes. Records follow increasing least offset, lexicographic consecutive gaps, then increasing leaf mask. The streams are hashed during generation and need not be retained.

| t | Stream bytes | SHA-256 |
|---|---:|---|
| 5 | 8,385,456 | `ba42f2863d96e69660726c91b2e502d3430e81ebb236a034437d3979a2b31aa4` |
| 6 | 644,382,720 | `fdfd4a063eb38f6aadad6dafd9a58fcb225fcc16443ad48bac0f67725d079bf6` |

The individual JSON summaries contain these counts and digests. Reproduce both checks with:

```sh
python run_distinct_pair_prescribed_mixed.py
```

This requires Python's standard library and a C++20 compiler (`g++` in the runner). The runner compiles the source, streams and hashes all witnesses, checks record-length totals, and writes the small JSON summaries.

## Translation, arbitrary targets, and real offsets

A translated pool reduces to `1,...,2t` by subtracting `L` from every label and adding `2L` to each offset. Pair targets shift by `-2L`; mixed status is unchanged because translating both entries preserves whether their residues agree.

For an integer offset `A_i` and arbitrary target `c_i`, let `q_i` be the representative in `{0,1,2}` of `A_i+c_i`, and apply the common-zero theorem to `b_i=A_i-q_i`. Its target is `-b_i=c_i (mod3)`, so the maximal mixed quotas and the prescribed leaf mask are exactly the desired ones. The resulting distinct multiples of 3, `b_i+u_i+v_i`, remain distinct after adding `q_i`, because their intervals of length three are disjoint.

For a real offset write `a_i=floor(a_i)+f_i`, with `0<=f_i<1`. Apply the preceding construction with `A_i=floor(a_i)`. The real final value lies in the half-open interval `[B_i,B_i+3)`, where `B_i=b_i+u_i+v_i` is a distinct multiple of 3; these intervals are disjoint. This proves the full statement.

## Why maximality is a material condition

Arbitrary feasible prescribed residue patterns do not always admit distinct final sums, even at order 6. Take labels `1,...,12`, offsets

\[
(0,0,1,1,2,2),
\]

and prescribe two homogeneous residue-0 pairs, then two homogeneous residue-1 pairs, then two homogeneous residue-2 pairs. All slot counts match the pool, and all six target congruences are compatible.

For the first and last groups, the only internally distinct sets of final values are `{9,21}` and `{12,18}`. Those two groups must choose different sets to avoid collisions. The middle group can only yield `{6,18}` or `{9,15}` without an internal collision; either intersects the other two groups' values. Therefore no distinct assignment exists. Here all target counts equal 2 and all pool residue counts equal 4, so the maximal number of mixed pairs is 6. The obstructing pattern has zero mixed pairs and lies outside the theorem.

## Separate analytic branch and remaining question

The companion note `intersecting_residue_patterns_energy.md` proves analytically, for arbitrary finite pools and real offsets, that exact prescribed patterns admit distinct sums whenever every two residue supports intersect. In particular it settles the all-mixed case `X=t` at every order. The present finite certificates settle all maximal patterns at `t=5,6`. Extending the latter assertion to all orders remains open in this work; the all-order unbounded numerical theorem does not impose maximal mixed quotas.
