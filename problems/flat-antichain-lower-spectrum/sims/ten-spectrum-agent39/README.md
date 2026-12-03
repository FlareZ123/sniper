# Ten-vertex flat-antichain spectrum: exact replay

See [the mathematical proof and certificate accounting](../../im-results/ten-vertex-spectrum-frontier-agent39.md).

Tested with Python 3, C++17 and CaDiCaL 2.1.2 (the binary provided in the supplied Lean 4.36.0-rc2 toolchain). No commercial solver or network data is needed. From this directory:

```sh
g++ -O3 -std=c++17 links.cpp -o links
g++ -O3 -std=c++17 cover.cpp -o cover
g++ -O3 -std=c++17 localp.cpp -o localp
g++ -O3 -std=c++17 check_rup.cpp -o check_rup
./links 11 > links.txt
./cover < links.txt > covers.tsv
python verify.py
CADICAL=/path/to/cadical WORKERS=4 LIMIT=120 python certify.py 1 53 57 > cert57.tsv
CADICAL=/path/to/cadical WORKERS=4 LIMIT=120 python certify.py 2 58 58 > cert58.tsv
python verify.py 1:53:57:cert57.tsv 2:58:58:cert58.tsv
```

The two complete frontiers require 2045 and 913 nontrivial RUP-verified CNFs. Remaining masks are trivial by the proved filters. Every SAT/unknown/check-failure/missing case must be resolved before claiming exclusion. For any timeout rerun with increased LIMIT and a file of unresolved masks as the last argument to certify.py; combine TSV logs in the corresponding colon-separated argument to verify.py. Elapsed times and proof traces may differ across solver builds. Proofs are generated and checked individually, then discarded to avoid storing many gigabytes. The TSV logs are accounting evidence, not proof substitutes.

For the remaining size 59, prepare the stronger numerical relaxation and run:

```sh
python prepare.py > localp.in
./localp < localp.in > localp.tsv
CADICAL=/path/to/cadical WORKERS=4 LIMIT=120 python certify.py 4 59 59 > cert59.tsv
python verify.py 4:59:59:cert59.tsv
```

Stage 4 leaves 2284 active link types. A positive SAT model is only a candidate until its A mask and closure are independently checked. The initial result makes no assertion excluding size 59. All 139 listed witnesses and 116 upper-shadow inequalities are independently checkable in seconds by verify.py.
