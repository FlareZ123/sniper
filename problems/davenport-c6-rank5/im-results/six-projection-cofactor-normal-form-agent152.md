# Six-orbit normal form for the two-pure cofactor system (Agent 152)

**Status: exact local lemma; no closure of the Davenport problem is claimed.** This note sharpens the finite six-projection step used in the rank-three pair-free analysis of `D(C_6^5)`. It does not settle the remaining `(3,3,1)` or `(3,2,2)` pure-label distributions, the other binary supports, or the original value `26 <= D(C_6^5) <= 27`.

## Statement

Let `z_1,...,z_6` be nonzero vectors of `Q = F_3^2`, with sum zero and span `Q`. For four vectors define

`Phi(z_a,z_b,z_c,z_d) = [X^2 Y^2] product_j (z_j,1 X + z_j,2 Y)`

in `F_3[X,Y]/(X^3,Y^3)`. Define the symmetric matrix `M` by `M_ii=0` and

`M_ij = Phi(z_k : k notin {i,j})` for `i != j`.

The local two-pure-label identity gives the necessary equation `M a = 2*1`, where `a_i = mu(w_i)` is the core-linear coordinate of the six nonpure labels. Write `s = sum_i a_i`.

The following finite classification is exact:

1. Up to `GL(2,3)` and permutation of the six positions, every projection multiset for which `M a = 2*1` is solvable is one of the six representatives in the table below.
2. In the first five orbits, every solution has `s=1`; the six indices split into a zero-projection triple and its complementary triple, or a zero-projection pair and its complementary quartet, with scalar sum `2` on each part.
3. In the sixth orbit, every solution has `s=0`; the six indices split into three zero-projection pairs, each with scalar sum `1`.

Here “zero-projection” means that the sum of the corresponding `z_i` is zero in `Q`. These are precisely the partition alternatives needed in the subsequent block-compression argument.

## Six canonical forms

Coordinates are written as `(x,y)` in `F_3^2`; repetitions are literal multiset multiplicities.

| Orbit | Canonical projection multiset | Multisets in orbit | Ordered tuples | Normalized scalar solutions | `s` | Partition type |
|---|---|---:|---:|---:|---:|---|
| 1 | `(01)^3 (10)^3` | 24 | 480 | 9 | 1 | `3+3` |
| 2 | `(01)^3 (10)(11)(12)` | 16 | 1,920 | 9 | 1 | `3+3` |
| 3 | `(01)^2 (02)(10)^2 (12)` | 48 | 8,640 | 3 | 1 | `2+4` |
| 4 | `(01)^2 (10)^2 (22)^2` | 8 | 720 | 1 | 1 | `3+3` |
| 5 | `(01)^2 (10)(11)(21)(22)` | 24 | 8,640 | 1 | 1 | `3+3` |
| 6 | `(01)(02)(10)(11)(20)(22)` | 4 | 2,880 | 1 | 0 | `2+2+2` |

The six orbit sizes sum to 124 multisets and 23,280 ordered projection tuples. The first five orbits account for 20,400 ordered tuples with `s=1`; the final orbit accounts for 2,880 with `s=0`. After quotienting the scalar solutions by the two-dimensional gauge `a_i -> a_i + lambda*z_i,1 + mu*z_i,2`, the six canonical representatives have respectively `9,9,3,1,1,1` solutions, only one of which has `s=0`.

## Why the reduction is valid

For `g in GL(2,3)`, the four-form coefficient `Phi` is multiplied by `det(g)^2=1` in `F_3`; thus `M` is unchanged up to the corresponding permutation of indices. Position permutations likewise conjugate `M` and permute `a`. It is therefore enough to enumerate sorted multisets and then their `GL(2,3)` orbits.

The gauge is legitimate because each projection-coordinate column lies in `ker(M)`. For fixed `i`, the `i`th component of `M z^(r)` is the top coefficient obtained by differentiating the product of the five forms indexed by positions other than `i`; that product is zero in the truncated ring because its degree is five while the maximum nonzero degree is four. Hence adding a linear functional of `z_i` to `a_i` preserves `M a`. Since `sum_i z_i=0`, it also preserves `s` and every scalar sum on a projected-zero subset.

## Verification

- `sims/six_cofactor152.py` enumerates all `C(13,6)=1716` multisets of six nonzero `F_3^2` vectors, retains those with zero total and rank two, forms `M` by exact arithmetic, solves `M a=2*1` by Gaussian elimination over `F_3`, and checks the partition assertion for every solution. It verifies all 124 solvable multisets, the six orbit sizes, 23,280 ordered tuples, and the scalar-total split `2,880/20,400`.
- `sims/SixCofactor152.lean` kernel-checks the partition implication for all `3^6=729` scalar assignments on each of the six canonical projection forms. The proof uses `decide`, with `--trust=0` and `--error=hasSorry`; no axioms or `sorry` are introduced.

The orbit census is an exhaustive finite computation, not a fully Lean-formalized classification of all projection multisets. The Lean theorem formalizes the local implication on the six canonical forms; the Python checker supplies the exhaustive `GL(2,3)` census and independently checks all scalar solutions on all retained multisets. This is a local verification advance only. It does not prove that the `(3,3,1)` or `(3,2,2)` global configurations are impossible.
