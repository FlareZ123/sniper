# Three-vertex incidence ask zeta: exact affine certificate

See [the theorem and analytic proof](../../im-results/three-vertex-global-agent52.md).

Run from this directory (Python 3 without -O; SymPy and system libisl installed):

    python threevertex52.py
    python verify_threevertex52.py

The first script regenerates both JSONL region certificates from the fixed 537+133 sample tuples. The second independently reconstructs the entire symbolic chain polynomial, proves each region's assertions using exact rational arithmetic and ISL integer-set emptiness, and proves empty complement of the region union in each unbounded integer domain. No Z3 dependency for replay. Optional fresh discovery uses libz3 and `python threevertex52.py 1` or `2`. Generated JSONL/SMT2 files need not be committed. The source and fixed samples were replayed locally successfully.

Expected replay counts:
- Case 1: 537 regions, 57043 affine implications, 99 noncyclotomic, 383 simple_ghost, 46 inward, 2 complex_inward, 7 root_one.
- Case 2: 133 regions, 11005 affine implications, 41 noncyclotomic, 72 simple_ghost, 16 inward, 1 complex_inward, 3 root_one.

The verifier imports the ISL helper for exact domain definitions, not the generator. It independently enumerates all chains and expanded factors. The use of exact solver libraries is disclosed; this is not a Lean kernel proof.
