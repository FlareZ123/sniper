# Agent53 consolidated rank-nine proof and replay guide

The assembled result is **μ(F₂⁹)=48** for the mixed difference-cover
minimum. Read `full_review53.md` for the complete dependency chain,
the total-46 parity completion, all four total-47 exclusions, exact
replay results, and formalization boundaries.

This is a companion to the already settled original MO 271121 question.
It adds no original-problem count. Independent Agent53 reviews of
earlier components and Agent53's newly authored replacements are
explicitly distinguished; assisting invocations are not additional
persistent reviewers. The lower bound combines mathematical arguments
and exact finite verification. The whole exact minimum is not claimed
as an end-to-end Lean theorem.

## Proof map

| Obligation | Evidence and scope |
| --- | --- |
| Totals≤45 | Product bound. |
| Total46 | Odd-factor theorem and both even-pair exclusions; `full_review53.md` supplies `512∣L` from the unordered-pair squared-difference identity. |
| Total47 cardinalities | Strong odd collision budget removes (18,29),(19,28); exactly four pairs remain. |
| (21,26) | `split21_review53.md`; complete integer C++ replay, 7,421,509 embeddings, 2,273,012 retained geometries, zero survivors. |
| (23,24) | `split23_review53.md`; A93's 1,115 quotient certificates, constructive rounding, both high peaks, and 560 lower-peak parents completely covered. |
| (27,20) | `split27-review53.md`; complete signed-Walsh/collision-graph argument and unchanged five-declaration Lean companion. |
| (25,22) | `rank9_general_terminal53.md`, `rank9_terminal_audit.md`, and the split25 package; regenerated lower certificates, extended periodic-pair branches, new origin-independent terminal closure. |
| Upper bound48 | `RankNineUpper53.lean`; actual duplicate-free `Fin512` lists, actual XOR existential cover, explicit quotient/remainder witness. |

## Exact replay packages

[Baseline archive](../sims/split21_23_review53_bundle.tar.gz.b64), decoded514500bytes, SHA256 `6f11f6241fe4583df982c6bc77fbf0b2411e6a3309fee4eddd92651cf4b1d699`; [baseline manifest](../sims/split21_23_review53_manifest.json). [Split25 archive](../sims/RankNineSplit25Agent53.tar.gz.b64), decoded267570bytes, SHA256 `18119353da9126a0890b2566e7e5c4f94ede19e3d29be039a3465f8ccac1adfb`; [manifest](../sims/split25_agent53_manifest.json). Decode each base64 file and extract its gzip tar before the commands below.

The baseline archive is `split21_23_review53_bundle.tar.gz` in the local
assembly. Its internal guide is `split21_23_review53_README.md` and its
file manifest is `split21_23_review53_manifest.json`. Run the following
from its unpacked root. Python verification requires only the standard
library; no LP solver is needed.

```bash
python3 RankNine93.py --verify split23_review53_a93.json.gz
python3 split23_review53_peak8.py split23_review53_peak8.json.gz
python3 replay/RankNinePeak4.py --verify split23_review53_peak7.jsonl
python3 replay/VerifyRankNine4.py 23 4 split23_review53_certs
python3 replay/VerifyRankNine4.py 23 5 split23_review53_certs
python3 replay/VerifyRankNine4.py 23 6 split23_review53_certs
g++ -O3 -std=c++17 split21_review53.cpp -o rank9-21
./rank9-21
```

Expected baseline coverage is:

- A93: 36+1,079=1,115 exact obstructions.
- Peak8, both splits: 104 certificates, 8,234 columns, minimum gap402.
- Peak7, both splits: 377 records, 133,343 columns, minimum gap77,230.
- Split23 peaks4/5/6: 560 parents, 703 records, 748,881 columns, no
  open case. These are the new executed counts, not the historical
  author-stage distribution.
- Split21: `tested=7421509`, `geom=2273012`, `survive=0`.

The split25 archive is distributed as
`RankNineSplit25Agent53.tar.gz.b64` with its exact manifest. Decode and
unpack the archive, then from its contained package root run:

```bash
python3 ReplaySplit25Agent53.py
```

This solver-free driver includes the exact original checks, new scalar
census, extended periodic-pair certificates, and complete regenerated
lower-peak coverage. The detailed argument remains in the two accompanying
mathematical reports. The lower-peak checks report 12,40,112 parent
cases for peaks4,5,6, with 22,67,258 ordinary records and the seven
joint certificates. The new origin extensions check6,178 character/
configuration columns with minimum gap22,982.

NumPy and SciPy are used only if one elects to discover new separating
weights. The published certificate verification uses exact integers and
does not depend on floating-point infeasibility decisions. A timeout,
missing branch, or unverified solver result is never counted as an
exclusion.

## Lean results and reproduction

Use a normal Lean4.36.0-rc2 installation, compiler commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, with Std. No Mathlib is
required. The local memory/disk adapter is not a reproduction dependency.

```bash
lean --trust=0 -DwarningAsError=true RankNineUpper53.lean
lean --trust=0 -DwarningAsError=true TerminalExcess53.lean
lean --trust=0 -DwarningAsError=true TerminalWalsh53.lean
lean --trust=0 -DwarningAsError=true BinaryCover27Agent141.lean
lean --trust=0 -DwarningAsError=true RankNineTerminal90.lean
lean --trust=0 -DwarningAsError=true RankNinePair90.lean
```

The baseline package additionally preserves the unchanged A93 and
split21 Lean companions with their actual warning/no-sorry replay logs.
Consult each manifest for exact commands, source bytes and axiom sets.

| New source | Git blob | What is kernel proved |
| --- | --- | --- |
| `RankNineUpper53.lean` | `e755151cff78932896b9809b27e1b833cdc7a55d` | 17 named declarations, including the fully expanded literal XOR cover of total48. |
| `TerminalExcess53.lean` | `771fe11738ed219cae94b784970516aa0b2e6a54` | Seven declarations: actual finite-list moments imply N2≤3, literal local pair bound, and actual pair-list total≤28. |
| `TerminalWalsh53.lean` | `e8e77b7a6f9bb09092ff798faee197bd10ab96f1` | Six literal sixteen-point Walsh/parity/affine/support lemmas. |

The two finite local inequalities in `TerminalExcess53` use no axioms.
The final expanded upper-witness theorem uses only `propext` and
`Quot.sound`. Other reports use subsets of `propext`,
`Classical.choice`, and `Quot.sound`. No custom axioms, `sorry`, or
`native_decide` certificates are used in these new sources.

The source manifests and captured logs are named
`RankNineUpper53.validation.json`, `TerminalExcess53.validation.json`,
`TerminalWalsh53.validation.json`, and their corresponding replay files.
The short notes explain precisely how their literal definitions match
the mathematical statements. They do not turn the external Fourier
or geometric bridges into kernel theorems.

## Source-byte and authorship bookkeeping

The baseline manifest hashes the actual included/executed bytes. Three
copies have one additional terminal LF relative to their canonical
repository files: `RankNine93.py`, the A93 aperiodic-reduction manuscript,
and the A4 split23 manuscript. Both canonical and included hashes are
explicitly recorded; no source token, certificate, or mathematical
statement changed. The other pinned formal sources identified as
unchanged were replayed from their canonical bytes.

Agent53 authored the generalized terminal replacement, the extended
origin-flag certificates and the new literal Lean files. The reviews of
earlier frozen components are independent of their authors; these new
contributions are not independent votes on themselves. The proof record
states the composite conclusion and preserves that distinction.
