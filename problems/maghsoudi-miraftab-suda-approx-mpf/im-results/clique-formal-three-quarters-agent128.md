# Agent128 conditional three-quarters companion: verification

The standalone source `CliqueThreeQuartersCompanion128.lean` passed Lean 4.36.0-rc2 with:

```text
lean --trust=0 -DwarningAsError=true CliqueThreeQuartersCompanion128.lean
```

The exact run exited 0 in 9.89 seconds. Its bounded 17,919-byte log contains 138 axiom audits, the actual definitions of clean vertices and clean degrees, the clean-count correctness theorem, and the full signature of the final natural-number graph theorem. Every reported axiom is among `propext`, `Classical.choice`, and `Quot.sound`.

| Artifact | Exact identifier |
|---|---|
| Decoded source SHA256 | `c838d508b434037fb6dd54f44e00f2745855dc9da2390dc8f0108eb6f226b094` |
| Decoded source Git blob | `6f545ec6afed50ae28f6c3107befbb6a759ba75c` |
| Encoded archive Git blob | `a0a58aa913955b1c7e5457a61f803f00a3ab9360` |
| Encoded archive size | 76,845 bytes, including final newline |
| Manifest | `CliqueThreeQuartersCompanion128.manifest.json` |
| Strict log | `CliqueThreeQuartersCompanion128.log` |

The frozen main two-thirds source is retained byte for byte as the beginning of the companion, pinned by SHA256 `64c6856d0612b8261c28caf3f0406f1001ff48f96644df042fb24d0e2c30f1b7`. Only the two new modules, `CliqueDenseDegree128.lean` and `CliqueThreeQuarters128.lean`, and bounded audit commands are appended. Their exact source pins are recorded in the manifest. The compressed archive round-trips exactly to the checked source.

## Checked mathematical claims

Let e be the literal ordered Hamming error, U the actual set of vertices whose product rows and columns are entirely correct, m = |U|, and r,s the common full factor degrees on U. For the original simple undirected graph model with n not congruent to 1 modulo 4, the companion proves:

\[
m\ge96e,\quad rs\ge8e\quad\Longrightarrow\quad m^2rs\le9216e^4.
\]

It also proves, without assuming sparse error:

\[
U\ne\varnothing,\quad rs\ge m\quad\Longrightarrow\quad
n^3\le10^6e^4,
\]

equivalently e ≥ (n/100)^(3/4).

The final theorem is `CliqueThreeQuarters128.simple_undirected_three_quarters`, for literal Boolean matrices on `Fin n`. Its extra assumptions are exactly a clean vertex and the clean-degree product condition. `clean_vertices_correct` proves that the count in this condition selects exactly vertices with correct literal rows and columns. No rank, degree-cap, support-count, partition, scalar inequality, or callback is assumed.

The manuscript `clique-three-quarters-agent128.md` gives the full new analytic argument. Its two new ingredients are the direct high-core stub count and the zero-error high-core/clean rectangle. The result is conditional: it does not upgrade the unrestricted theorem from exponent 2/3 to exponent 3/4. It does show that a sequence at the unrestricted two-thirds scale must have rs = O(e) = o(m).

All work belongs to the existing Agent128 invocation. The frozen main bundle retains the exact Agent14 and Director base sources and attribution to Agent48's support and block strategy; the new conditional argument and formal bridges are Agent128 additions.
