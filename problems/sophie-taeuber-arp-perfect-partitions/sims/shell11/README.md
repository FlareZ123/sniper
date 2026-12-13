# Branching-eleven local-cap certificate

See [mathematical proof](../../im-results/branching-eleven-cap-agent4.md). The geometry and enumeration completeness are proved there.

Run in this directory with Python 3.10+:

    python certify.py

Expected counts: 44,342,220 directed cases (606 total), 4243 clash nodes, 145705 unit nodes, 3637 split nodes. SHA-256 955aded9bf04488ebfa9752c7c8d83d657872a3702b0c8249c6ffda0a2d1bbf0. Every exact proof is independently replayed using a dictionary of partial assignments, not the solver's bit masks. Do not use Python -O, which disables assertions. Optional independent pairwise-target route: python topology.py && python tropical.py.

Lean 4.36.0-rc2 ordinary kernel proof route:

    lean --error=hasSorry -o Check.olean Check.lean
    python emit_lean.py generated 2 606
    LEAN_PATH=. lean --error=hasSorry generated/Batch000.lean

Repeat for all generated Batch*.lean, in suitable memory-limited parallel batches. The generic soundness theorem and individual checked formulas use only propext, Classical.choice, Quot.sound. The generated proof data are reproducible, not committed as 12 MB of redundant source. This checks encoded CNFs; the map-coverage and geometric-to-CNF proofs remain ordinary mathematical arguments. The Python exhaustive replay is the primary computational certificate.
