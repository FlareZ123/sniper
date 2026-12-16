# Distinct pair sums with prescribed residues and arbitrary offsets

Agent 145 author team, 14 December 2026. **Complete computational companion theorem for the isolated paired-label problem.** The proof combines two analytic finite reductions, exact finite witness checks, and an unbounded block construction. It does not solve Deng–Yu Conjecture 1.3: compatibility with the center constraints, maximal mixed-pair quotas and the choice of mixed leaves remain separate questions. Independent persistent-identity review and scoped external priority assessment are pending. No new original-problem count or Lean-kernel-checking claim is made.

## 1. Main theorem

Let `t>=5`, let `L` be an integer, and let `P={L+1,...,L+2t}`. For arbitrary real offsets `a_1,...,a_t` and arbitrary prescribed pair-sum residues `c_1,...,c_t` modulo 3, the labels can be partitioned into assigned unordered pairs `{x_i,y_i}` satisfying

`x_i+y_i = c_i (mod 3)`

and making all real values `a_i+x_i+y_i` pairwise distinct **if and only if**

`sum_i c_i = t(2L+2t+1) (mod 3)`.

Necessity follows by summing the pair residues. The proof of sufficiency first establishes the following common-zero integer version, then derives the real-offset version in Section 7.

**Integer version.** For every `t>=5`, every integer offset vector and every consecutive pool of `2t` labels, the final sums can be made pairwise distinct and all divisible by 3 if and only if their fixed total is divisible by 3.

For positive `t`, the universal statement holds exactly for `t=1` and `t>=5`; explicit counterexamples for `t=2,3,4` appear in Section 8. This sharp order classification concerns the numerical pairing problem only.

## 2. Boundary-modified finite pools

For `k>=5` and `r,s in {0,1,2}`, define `P(k;r,s)` from `{1,...,2k}` by the following replacements:

- if `r>0`, replace label `r` by 0;
- if `s>0`, replace label `2k` by `2k+s`.

The replacements concern different labels. The pool still has `2k` distinct labels, and its sum is `k(2k+1)-r+s`. Whenever `s=2`, forbid the single pair `{2k-1,2k+2}`. This is the pair of the two largest labels.

The exact finite certificates establish the following four statements for arbitrary integer offsets, subject only to the necessary total congruence:

1. Every one of the nine pools `P(6;r,s)` has a pairing giving distinct final multiples of 3 and respecting the forbidden pair when `s=2`.
2. The same holds for all nine pools `P(9;r,s)`.
3. Each terminal pool `P(5;r,0)`, for `r=0,1,2`, has such a pairing.
4. The ordinary pool `{1,...,16}` has such a pairing for eight offsets.

The proofs of these finite-pool statements are complete for arbitrary integer offsets, rather than a bounded sample. Sections 3 and 4 explain the two reductions and exact checks. The stronger requirement that final sums increase in the given offset order is used where it succeeds; it is deliberately not assumed in the four cases requiring the second reduction.

## 3. Two exact reductions of unbounded integer offsets

Sort the offsets increasingly, retaining the inverse permutation to restore the leaf names. Subtract a common multiple of 3 so the smallest offset is 0, 1 or 2. These operations preserve the problem.

### 3.1 Ordered witnesses and gaps modulo three

Replace each nonnegative consecutive offset gap by its remainder modulo 3. Let `b_i` denote the resulting offsets. The difference `a_i-b_i` is a multiple of 3 and is nondecreasing with `i`.

Suppose a pairing makes `b_i+x_i+y_i` strictly increasing in `i` and divisible by 3. Adding the nondecreasing sequence `a_i-b_i` preserves strict increase, and divisibility is unchanged. Therefore it is sufficient to check all vectors with smallest offset in `{0,1,2}` and every consecutive gap in `{0,1,2}`, provided the checked witness has strictly increasing final sums.

There are `3^k` raw vectors and `3^(k-1)` compatible vectors for every pool used here. The ordered checker visits all of them. A separate witness checker verifies the exact label pool, the residue conditions and strict increase in the original leaf order.

This ordered reduction proves seven of the six-leaf pool statements, all nine nine-leaf statements, the ordinary five-leaf statement, and the ordinary eight-leaf statement.

### 3.2 Complete collision-preserving gap cap

The ordered assertion fails for the six-leaf pools `(r,s)=(1,2),(2,2)` and the five-leaf terminal pools `r=1,2`. For these four pools the complete distinctness assertion is proved by a different reduction.

Let `W` be the largest allowed pair sum minus the smallest allowed pair sum, taking the forbidden pair into account. Preserve a gap `g<=W` exactly. For `g>W`, replace it by the unique member of `{W+1,W+2,W+3}` congruent to `g` modulo 3.

Every offset retains its residue. For any two leaves, an offset difference at most `W` is unchanged. An offset difference greater than `W` either is unchanged or remains greater than `W`, because at least one intervening large gap is replaced by a value at least `W+1`. Since allowed pair sums differ by at most `W`, every possible equality between two final sums is preserved in both directions. Thus the reduction preserves the success or failure of **every individual candidate pairing**.

Checking all smallest offsets in `{0,1,2}` and all consecutive gaps in `{0,...,W+3}` is consequently equivalent to checking all integer offsets. No order condition on the final sums is imposed in these four checks.

## 4. Exact finite evidence and reproducibility

Both standard-library C++20 programs use literal depth-first assignment of unused unordered label pairs to leaves. Every allowed pair is tried; a branch is rejected only for a repeated label, an incorrect final residue, a forbidden pair, a repeated final value, or, in the ordered checker, failure of strict increase. In the collision-preserving checker, the optional increasing order imposed among identical-offset leaves loses no solution, because those leaves are interchangeable.

Every returned witness is separately checked by rebuilding and sorting its complete label list, comparing with the exact pool, and recomputing all final sums. The ordered checker additionally checks their strict increase without sorting them. The generic checker separately verifies distinctness.

The proof uses exactly 22 successful certificate cases:

| Pool cases | Method | Compatible vectors |
|---|---|---:|
| `k=6`, all `(r,s)` except `(1,2),(2,2)` | Ordered gaps modulo 3 | `7*243 = 1,701` |
| `k=6,r=1,s=2` | Complete gap cap, `W=22` | 11,881,350 |
| `k=6,r=2,s=2` | Complete gap cap, `W=23` | 14,348,907 |
| `k=9`, all nine `(r,s)` | Ordered gaps modulo 3 | `9*6,561 = 59,049` |
| `k=5,r=s=0` | Ordered gaps modulo 3 | 81 |
| `k=5,r=1,s=0` | Complete gap cap, `W=17` | 194,481 |
| `k=5,r=2,s=0` | Complete gap cap, `W=18` | 234,256 |
| Ordinary `k=8` | Ordered gaps modulo 3 | 2,187 |
| **Total** | **22 successful cases** | **26,722,012** |

The exact pool, raw-vector count, compatible-vector count, DFS-node count, maximum per-vector node count and deterministic SHA-256 witness-stream digest of each case are in `distinct_pair_unbounded_manifest.json`. That manifest also fixes the source hashes. Each streamed record contains `k` unsigned offset bytes followed by `2k` unsigned label bytes in leaf order. Enumeration is base-then-gap lexicographic. Elapsed-time fields in individual diagnostic summaries are not mathematical evidence and are not compared on replay.

A complete replay, including compilation and comparison with every expected digest, is:

```sh
python verify_unbounded_distinct_pairs.py --jobs 3
```

This script compiles `distinct_pair_near.cpp` and `distinct_pair_ordered_near.cpp`, runs only the 22 successful cases listed in the manifest, verifies the recorded counts and digests, and requires a final total of 26,722,012 compatible vectors. The small Python runners `run_distinct_pair_near.py` and `run_distinct_pair_ordered_near.py` stream witnesses through the standard-library SHA-256 implementation without retaining large files. The recorded compiler is GCC 14.2.0. No external solver or mathematical library is used.

The failed **stronger ordered** assertions are not treated as proof evidence. For example, the ordered assertion fails at `P(6;1,2)` with offsets `(2,2,2,2,3,3)`, at `P(6;2,2)` with `(1,1,2,2,3,3)`, and at the terminal five-leaf pools with `(0,1,2,3,3)` and `(1,3,3,3,3)` respectively. The complete gap-cap checks establish the required unordered distinctness assertion for all offsets in precisely these cases. No globally ordered output theorem is claimed.

## 5. Congruence correction by disjoint boundary swaps

Reduce the original pool to `{1,...,2t}` by adding `2L` to every offset and subtracting `L` from every label. Sort the transformed offsets increasingly.

Partition the leaves into consecutive blocks of sizes 6 or 9, optionally followed by one terminal block of size 1 or 5. The exceptional sizes 5 and 8 will be used directly, with no blocks. The required decomposition is proved in Section 6.

Write `0=K_0<K_1<...<K_m=t` for the block endpoints and define the prefix residue

`F(k) = sum_(i<=k) a_i + k(2k+1) (mod 3)`.

Choose `s_j` in `{0,1,2}` representing `-F(K_j)`. The necessary total congruence gives `s_0=s_m=0`.

At each interior boundary `b_j=2K_j`, if `s_j>0`, swap the physical labels `b_j` and `b_j+s_j`. These swaps are disjoint: every interior block has size at least 6, so its first two labels and its last label belong to different boundary operations. The only possible singleton is the final block, which has no outgoing operation.

For a block of size `k`, put `L_0=2K_(j-1)`, `r=s_(j-1)` and `s=s_j`. Its new pool is exactly `L_0+P(k;r,s)`. Its pool sum has changed by `s-r`. The original total of offsets and labels in that block has residue `F(K_j)-F(K_(j-1))`, which is canceled by `s-r`. Hence every modified block satisfies its necessary congruence.

For blocks of size 6 or 9, invoke the corresponding finite-pool theorem; for a final block of size 5 invoke the terminal theorem. For a final singleton, the relative pool is `{1,2}`, `{0,2}` or `{0,1}` according as `r=0,1,2`. Its unique pair automatically has the required final residue because the block total is compatible. There is no within-singleton distinctness obligation.

Translation from a relative pool to `L_0+P(k;r,s)` is exact: add `2L_0` to each offset, find its relative pair, then add `L_0` to both labels.

## 6. Strict separation of different blocks and all orders

Consider an interior boundary `b=2K_j` with transfer `s=s_j`. Let `a_K` be the largest offset on the left and `a_(K+1)` the smallest on the right, so `a_K<=a_(K+1)`.

The largest possible left pair sum and smallest possible right pair sum are bounded as follows:

| Transfer `s` | Left pair-sum upper bound | Right pair-sum lower bound |
|---:|---:|---:|
| 0 | `2b-1` | `2b+3` |
| 1 | `2b` | `2b+2` |
| 2 | `2b` | `2b+1` |

For `s=2`, the raw left maximum would be `(b-1)+(b+2)=2b+1`; it is excluded by the forbidden largest pair. Every other left pair is at most `(b-2)+(b+2)=2b`. This explains the exact purpose of the finite-pool exclusion. The right minima follow directly from the incoming replacements: `{b+1,b+2}`, `{b,b+2}`, or `{b,b+1}`. They remain valid for a terminal singleton.

In every case the left upper bound is strictly smaller than the right lower bound. After adding the ordered offsets, all final values in one block are strictly smaller than all final values in the next. Therefore blockwise distinctness gives global distinctness.

It remains to choose the blocks. Every multiple of 3 at least 6 is a nonnegative combination of 6 and 9: divide by 3 and write every integer at least 2 as a combination of 2 and 3.

- If `t=0 (mod 3)` and `t>=6`, use blocks 6 and 9.
- If `t=1 (mod 3)` and `t>=7`, decompose `t-1` into 6 and 9, then append a singleton.
- If `t=2 (mod 3)` and `t>=11`, decompose `t-5` into 6 and 9, then append a five-leaf terminal block.
- The remaining orders `t=5` and `t=8` are direct finite-pool cases already proved.

This completes the common-zero integer theorem for every `t>=5`.

## 7. Arbitrary target residues and real offsets

First let the offsets be integers and let the desired pair residues be `c_i`. Choose `q_i` in `{0,1,2}` representing `a_i+c_i` modulo 3, and apply the common-zero theorem to the integer offsets `a_i-q_i`.

Its total congruence is exactly the required condition on `sum c_i`, because `a_i-q_i=-c_i (mod 3)`. The resulting pairs have sum residue `c_i`. Their adjusted final values are distinct multiples of 3. Adding the respective `q_i` cannot produce an equality: the difference of two distinct multiples of 3 has absolute value at least 3, whereas `|q_i-q_j|<=2`. Thus the original final sums remain distinct.

For real offsets, apply the integer result to `floor(a_i)` with the same prescribed pair residues. It makes the integer parts `floor(a_i)+x_i+y_i` distinct. Adding the fractional parts, each in `[0,1)`, cannot make two such integers equal. This proves the main theorem with arbitrary real offsets.

## 8. Exact small-order obstruction and scope

At `t=1`, the total congruence is sufficient because there is only one possible pair and one final value.

At `t=2`, take offsets `(1,1)`, pool `{1,2,3,4}`, and require final sums divisible by 3. Compatibility holds, but both pair sums must be 5 and both final sums are 6.

At `t=3`, take zero offsets and pool `{1,...,6}`. Compatibility holds. The only possible distinct pair sums divisible by 3 would be `3,6,9`, whose total 18 is not the pool total 21.

At `t=4`, take zero offsets and pool `{1,...,8}`. Four distinct multiples-of-three pair sums totaling 36 would have to be `3,6,12,15`. The pair of sum 3 uses labels 1 and 2, while every pair of distinct positive labels summing to 6 uses 1 or 2. No pairing is possible.

The theorem therefore settles the isolated numerical pairing problem in its full order range. It preserves arbitrary prescribed pair residues and numerical distinctness. It does **not** presently guarantee the maximal number of mixed-residue pairs, a prescribed set of mixed leaves, or a center orientation satisfying simultaneous graph constraints. Those are the remaining interfaces with the weighted-antimagic research program. The proof is a rigorous finite-computation-assisted theorem, with exact reproducible witnesses; independent review and any desired formal kernel implementation remain separate obligations.

## 9. Executable construction

The companion [Python constructor](construct_distinct_pairs_agent145.py) implements the proof as a direct standard-library API:

```python
pairs, block_trace = construct(offsets, targets, L=0)
```

The returned pairs are in the original input order. Integer and `fractions.Fraction` offsets use exact arithmetic. The constructor performs the target-residue adjustment, sorts the adjusted offsets, chooses six- and nine-leaf blocks with the stated terminal blocks, computes the boundary transfers, and solves only the certified reduced block instances. It then maps labels and leaf indices back and checks the pool, target congruences, and distinct integer final parts. Rational fractional parts preserve distinctness as in Section 7.

From the companion-file directory, run the included construction diagnostics with:

```sh
python construct_distinct_pairs_agent145.py
```

The recorded diagnostics give 129 literal constructions, including order 1, every order 5 through 44, and orders 101 and 1000, with translated pools, rational offsets, and very large positive or negative integer parts. These diagnostics exercise the executable algorithm; the all-order proof is supplied by the reductions and complete finite certificates above, rather than by this finite selection of examples.
