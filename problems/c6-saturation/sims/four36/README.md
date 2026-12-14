# E_J=4 exploratory enumeration: source-only replay bundle

**12 of 15 active patterns completed.** Patterns 0–10 and 12 completed with zero survivors. Patterns 11, 13 and 14 were interrupted at **2026-12-14 16:21:16 UTC**. This is not an exhaustive E_J=4 exclusion and supplies no independent computational proof of the separate analytic all-L theorem.

The four source files are copied byte-for-byte from the actual generated working directory `work/c6_four/`. No binaries, generated shape/type libraries, or large core outputs are included. `completed/pattern*.json` contains the original terminal reports. `manifest.json` pins the source files, original A81 archive/delta blobs, exact local bounds, generation counts, all 15 pattern definitions through the reports and interrupted IDs, and SHA256 hashes plus sizes of the generated outputs for completed work.

## Reproduction

Use Python 3, NetworkX **3.6.1**, and GCC with C++17 support. In a fresh writable copy of this directory:

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install -r requirements.txt
bash run.sh
```

The script regenerates 3368 role shapes; enumerates 200044586 port partitions and 213634431 hue assignments; emits 45468 labeled local types; canonicalizes to 13068 classes (14,111,550,2382,10011 for excess 0 through 4); and replays only the twelve completed patterns. It then verifies the recorded output hashes. Enumeration may take substantial CPU time; elapsed seconds in the archived reports are observational, not deterministic checks.

The local search uses `0<=e<=4`, `b+2r<=e+2`, `r<=2`, `c<=2b-2+2r`, at most nine ports and seven connector charges. Singleton B shapes are treated separately. It preserves the cyclic one-port repair inherited from A81 and filters every far-containing connector for bipartiteness of L_J, without hubs or marked edges. The global search uses total high-port budget at most four, connector-charge budget at most seven, up to two charged zero pieces, and the inherited far-only link plans. Full bounds and integer filters are recorded in the manifest and sources.

## Incomplete patterns

These commands start the three unfinished patterns from the beginning; no checkpoint continuation is asserted:

```bash
./global_four shapes.txt types.txt 11 surv11.txt > cores11.txt 2> all11.log
./global_four shapes.txt types.txt 13 surv13.txt > cores13.txt 2> all13.log
./global_four shapes.txt types.txt 14 surv14.txt > cores14.txt 2> all14.log
```

Their active excess multisets are respectively `(2,1,1,0,0)`, `(1,1,1,1,0)`, and `(1,1,1,1,0,0)`. Empty partial survivor files do not certify these patterns. No terminal report for them is included.

## Provenance and interpretation

The E_J<=3 base is A81's original archive, git blob `f47cb515df8d16aa62d958e42994e6a055fd127f`, with its all-marked delta, blob `bc8547205cdb61866982a25bec883068b83decd6`, SHA256 `81ad9f66d8dae915e5f675ac3d0010e99642d56faf0df56cd30331b05b3a8ea7`. The delta already includes the single-port repair. The current files extend the excess and budget bounds to four, admit zero marked excess in the global relaxation, and impose the far-containing L-bipartite filter. The copied source files are self-contained; the old archive is not required to run them.

The program implements necessary path/rank/cost constraints. A surviving branch would not by itself be a saturated graph. Zero survivors establish only the stated completed search outcomes, subject to the inherited reduction and implementation; no independent E_J=4 final-stage oracle was run.
