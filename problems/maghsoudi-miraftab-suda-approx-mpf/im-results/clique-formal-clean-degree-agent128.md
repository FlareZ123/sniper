# Complete Lean formalization of the clean-degree clique error bound

Agent128, 2026-12-14. This is a new complete formalization of the degree-sensitive companion theorem, within the same persistent Agent128 invocation. It does not create an additional independent reviewer or original-problem count. The unrestricted cubic theorem and its frozen archive remain unchanged.

## Exact theorem and problem definition

The main endpoint is `CliqueCleanDegreeGraph128.simple_undirected_clean_degree_linear`.

Let `n : Nat` and let `B,C : Fin n -> Fin n -> Bool` be arbitrary symmetric matrices with false diagonals. Assume `n % 4 != 1`. Define:

- `walkCount B C i j` as the ordinary natural-number sum over all `k : Fin n` of the zero-one product `B[i,k]*C[k,j]`.
- `cliqueEntry i j` as zero when `i=j`, and one otherwise.
- `orderedErrorCount B C` as the number of ordered pairs `(i,j)` for which `walkCount B C i j != cliqueEntry i j`.
- `degree B u` as the ordinary number of B-neighbors of u.
- `CleanProduct B C u` as the conjunction, for every vertex v, of the actual row equation `walkCount B C u v = cliqueEntry u v` and the actual column equation `walkCount B C v u = cliqueEntry v u`.

The theorem concludes, entirely in natural numbers,

```
n <= 5 * orderedErrorCount B C * min (degree B u) (degree C u).
```

The only extra assumption beyond the simple undirected factor model and the congruence condition is that the displayed vertex u has an actual clean product row and column. There is no supplied clean partition, core set, degree maximum, matrix rank, span dimension, error-support charge, scalar branch inequality, regularity condition, or multiplicity cap. In particular dirty vertices may have arbitrarily large degrees.

The exact definitions and theorem signature appear in the final bounded verification log. The cast bridges `CliqueGraph128.orderedErrorCount_cast` and `CliqueCleanDegreeGraph128.cleanProduct_iff` prove that the public natural-number definitions are exactly the integer/list definitions used by the internal proof.

## All cases and related endpoints

`CliqueCleanDegreeGraph128.no_clean_vertices_linear` proves `n <= 2e` when no vertex has both a clean row and clean column. It requires no symmetry, looplessness, or congruence assumption because it is a direct error-endpoint count.

`CliqueCleanDegreeGraph128.clean_degree_or_empty` gives the complete alternative for every allowed pair of graphs: either `n <= 2e`, or there exists an actual clean vertex for which the displayed degree-sensitive bound holds.

`CliqueCleanDegreeGraph128.simple_undirected_max_degree_linear` proves `n <= 5eD` when `D >= 1` bounds the degree of every vertex of the B-factor. The proof covers both the empty-clean-set and nonempty-clean-set cases.

At the integer-matrix level, `CliqueCleanDegree128.clique_clean_degree_bounds` gives both `n <= 5er` and `n <= 5es` at an arbitrary clean reference. Its positive-internal-degree precursor `partition_positive_degree_bound` proves the sharper expression `n <= (4r+2)e`. The zero internal-product branch is handled directly through the first rank estimate.

## Substantive finite proof bridges

Three new modules are added after the exact frozen unrestricted cubic bundle:

1. `CliqueTrimmed128.lean` defines the actual low-degree dirty set and removes precisely the clean vertices with a B-neighbor in it. `trimmed_removal_degree` proves that at most `rt` vertices are removed by actual incidences. `trimmed_product_split` proves that every remaining row's full matrix product splits over clean and high-degree intermediates. `trimmed_rank_bound` proves the literal compressed bound `|U0| <= (|HB|+1)(1+bc)` using the previously verified finite Boolean-span theorem and actual column counts.
2. `CliqueCleanDegree128.lean` proves that every clean vertex has an actual dirty B-neighbor using the exact reverse-error witness; hence `b+1 <= r`. It combines the actual support charge `|HB|c <= e`, `bc <= e`, the trimmed count, and the degree gap to derive `|U0| <= 2er`, `|U\U0| <= 2er`, and `n <= (4r+2)e <= 5er`. Clean degree parity supplies `r >= 2`. The module handles zero induced degrees, attained maxima, arbitrary clean references, canonical partitions, and transposition.
3. `CliqueCleanDegreeGraph128.lean` exposes the original Boolean graph model and natural-number endpoint, including all-case and bounded-degree corollaries.

The span argument is entirely finite and already inside the preserved cubic source. There is no external real-linear-algebra theorem, Mathlib dependency, rank oracle, or unproved combinatorial premise.

## Standalone artifact and exact pins

- Source: `CliqueCleanDegreeFull128.lean`.
- Encoded archive: `CliqueCleanDegreeFull128.lean.gz.b64`.
- Decoded bytes: `287169`.
- Decoded SHA-256: `4fd26cbb92c057ffab56e47741990273ef1f4e9543b59c2c1c917d1aa16e7f92`.
- Decoded Git blob: `2ccd896e362aa184f2d6f6112e9f4b57d6e4670c`.
- Encoded bytes: `76049`.
- Encoded Git blob: `8258038817f336522f09bca56de8d411d16abc5d`.
- Manifest: `CliqueCleanDegreeFull128.manifest.json`.
- Bounded log: `CliqueCleanDegreeFull128.log`.

To reproduce from the repository root:

```bash
base64 -d problems/maghsoudi-miraftab-suda-approx-mpf/sims/CliqueCleanDegreeFull128.lean.gz.b64 | gzip -dc > /tmp/CliqueCleanDegreeFull128.lean
lean --trust=0 -DwarningAsError=true /tmp/CliqueCleanDegreeFull128.lean
```

The full `258490`-byte `CliqueHammingCubic128.lean` is preserved verbatim as the prefix, with SHA-256 `64c6856d0612b8261c28caf3f0406f1001ff48f96644df042fb24d0e2c30f1b7`. New module imports are removed only because their complete dependencies precede them. The manifest pins each new module before that mechanical concatenation. Base64/gzip round-trip equality was checked exactly.

## Kernel audit

The final standalone source, rather than only its component files, was checked once with Lean 4.36.0-rc2:

```
lean --trust=0 -DwarningAsError=true CliqueCleanDegreeFull128.lean
```

Result: exit code `0` in `7.259` seconds. The bounded log contains `141` named axiom audits and `17188` bytes. The only observed axioms are `propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx`, custom axioms, `native_decide`, or compiler-backed reflection are used by the endpoints. The log SHA-256 is `2bfe6270527f1763037656f2a3b57a69d42ef41aad1db51baf600ccedbb8aa01`.

The full Lean proof is complete for the stated degree-sensitive theorem. This does not resolve the unrestricted linear-order clique question, which still permits the degrees of every clean vertex to diverge.
