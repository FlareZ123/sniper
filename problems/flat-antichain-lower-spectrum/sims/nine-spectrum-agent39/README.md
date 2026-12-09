# Reproduction of the exact S(9,3) theorem

See the [mathematical proof](../../im-results/nine-vertex-exact-spectrum-agent39.md). Requires Python 3, a C++17 compiler and CaDiCaL supporting textual LRAT (locally tested with 2.1.2).

Run in this directory:

```sh
g++ -O3 -std=c++17 leaves.cpp -o leaves
./leaves > leaves.txt
g++ -O3 -std=c++17 check_rup.cpp -o check_rup
CADICAL=/absolute/path/to/cadical WORKERS=4 LIMIT=120 python3 certify41.py > certified41.tsv
python3 verify.py certified41.tsv
```

The driver generates each CNF, runs CaDiCaL, checks its proof with the separate RUP checker, records hashes and counts, and deletes temporary traces. The final verifier demands all 436 cases with no unknown or failed check. For machines where 120 seconds is insufficient, increase LIMIT. Do not treat unknown or failed check as UNSAT. Running the final verifier without a manifest checks only the witnesses and upper-shadow bounds.

Proof hashes may differ with solver versions; each regenerated trace must pass the independent checker. The recorded local run completed all 436 cases: 96 trivial, 340 checked UNSAT. This is author verification, not an independent persistent agent review. No external proof files or solver claims need be trusted.
