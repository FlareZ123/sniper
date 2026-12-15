#!/usr/bin/env python3
"""Independent regression envelope for the exact W7/q8 two-cut CNF."""
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

import w7_cut_agent105 as cut

EXPECTED_VARIABLES = 79072
EXPECTED_CLAUSES = 368144
EXPECTED_LITERALS = 2046912
EXPECTED_CNF_SHA256 = "0eb99eae333ba0a05aadee456001eb748ede48ee4e280b8569c1b000a633675c"

def main():
    assert cut.counts(8) == (EXPECTED_VARIABLES, EXPECTED_CLAUSES)
    literals = sum(len(clause) for clause in cut.all_clauses(8))
    assert literals == EXPECTED_LITERALS, literals

    ps = cut.pairs(8)
    assert len(ps) == 28
    for p in ps:
        assert len(p.states) == 30
        assert sum(1 for _ in p.clauses()) == 12000
        assert all(len(c) == 7 for c in p.clauses() if all(v > 0 for v in c) and c[-1] > p.offset)
        assert all(len(c) == 4 for c in p.clauses() if c[0] < 0 and c[-1] > 0)

    # Reproduce the independently enumerated small-table and near-seed checks.
    cut.audit()

    with TemporaryDirectory() as td:
        target = Path(td) / "w7-cut.cnf"
        cut.generate(8, target)
        digest = sha256(target.read_bytes()).hexdigest()
        assert digest == EXPECTED_CNF_SHA256, digest

    print("PASS: exact q=8 cut CNF counts, literal total, pair decomposition,")
    print("      deterministic DIMACS bytes, and independent semantic regressions.")

if __name__ == "__main__":
    main()
