# Three-core-gap exact replay (Agent 58)

This directory supports the [unrestricted 9t/4+20 companion theorem](../../im-results/asymmetric-three-gap-agent58.md). It proves inconsistency of 19 symbolic linear-integer/Boolean branches, not a finite-radius simulation.

Run with normal Python (not -O):

    python replay.py --lean /path/to/lean --cadical /path/to/cadical --out /tmp/three-gap-cert --jobs 2

Tested with Python 3, Z3 shared library libz3.so.4 version 4.13.3.0, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), and its bundled CaDiCaL 2.1.2. The bundled replay reconstructs the symbolic models and uses fixed core indices; Z3 selects arithmetic clauses, Lean checks each with omega, and the independent RUP-only LRAT checker checks the Boolean contradiction. It saves .json, .cnf, .lrat, .lean and axiom-report logs in the chosen output directory. Generated files need not be checked into Git. Use --branch c0p0enone to replay a single branch. A failed stage raises rather than claiming success. The experimental emit argument of rup.py is not part of the proof pipeline.

Local separate arithmetic and RUP replay passed each of these 19 exact branches (core sizes and assertion order fixed in cores.json; solver proof lengths may differ by version):

|Branch|Arithmetic lemmas|CNF clauses|RUP additions|
|---|---:|---:|---:|
|c0p0enone|64|4406|2011|
|c0p1enone|49|3606|1700|
|c0p2enone|17|1289|576|
|c0p3enone|13|902|386|
|c0p4enone|16|1260|539|
|c0p5enone|11|739|276|
|c1p0e000|65|5042|2139|
|c1p0e001|34|2475|1142|
|c1p0e010|58|4533|2268|
|c1p0e011|36|2606|949|
|c1p0e100|34|2509|1163|
|c1p0e101|48|3193|1224|
|c1p0e110|16|1306|518|
|c1p0e111|26|1946|927|
|c1p1enone|19|1321|595|
|c1p2enone|31|2175|952|
|c1p3enone|11|661|262|
|c1p4enone|16|1211|516|
|c1p5enone|10|703|294|
|Total|574|—|18437|

All 19 Lean contradiction files succeeded with no sorryAx. Most Boolean subproofs report the version-specific bv_decide native axiom; the independent exact unit-propagation checker separately verifies the same Boolean contradictions. This is not a claim of fully kernel-formalized combinatorics. See the mathematical proof for the model's soundness and the complete case partition.

Source blobs checked against local git hash-object: model.py 4a59d09df60499619026cfdd285c358f9f352aa5; theory.py a3e7defc90e8db1ea12dcd3f0ec27b7b2ce50f30; rup.py 7c559080b947d4c5eea8cf8fb58d4d94fbfb1087; cores.json 03fbcde6cb92f89caa6c2584735f5c5deaa6b5d8; replay.py ebe3709789e172c1bb7b40e8a3c8c405321b2c3e.
