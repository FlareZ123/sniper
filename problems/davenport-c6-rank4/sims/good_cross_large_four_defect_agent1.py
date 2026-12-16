#!/usr/bin/env python3
"""One-node uniform exclusion of a large exceptional type-4 fiber.

Uses the adjacent published exact affine/Walsh engine. Run without -O.
The actual-position interpretation is Section 13 of the purity proof.
"""
import hashlib
import json
from pathlib import Path
from good_cross_mass_one_purity_agent1 import (
    Solver, V, add, const, scale, var,
)


def main():
    one = const(1, 1)
    y = var(1, 0)
    groups = [
        (0, 4, one), (0, 1, const(1, -2)),
        (1, 1, one), (2, 1, y), (3, 1, add(one, scale(y, -1))),
    ]
    solver = Solver((V((4, 5, 8, 12), groups, target=2),),
                    (y, add(y, scale(one, -1))), 0, 5000)
    assert solver.solve()
    assert not solver.leaves
    assert (solver.nodes, len(solver.certdata)) == (1, 1)
    assert solver.exceptions <= {2, 3}
    report = {
        "result": "large nonconstant type4 fiber excluded uniformly for p>=5",
        "rational_nodes": solver.nodes,
        "integer_duals": len(solver.certdata),
        "exceptions": sorted(solver.exceptions),
        "leaves": 0,
        "source_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "certificate_sha256": hashlib.sha256(repr(solver.certdata).encode()).hexdigest(),
        "certificate": repr(solver.certdata),
    }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
