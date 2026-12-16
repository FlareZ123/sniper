#!/usr/bin/env python3
"""Independent SymPy rank replay for the Agent 81 SU(4) certificate.

The author script generates exact bracket/connection/curvature tensors and
writes its selected modular minor. This checker independently assembles the
entire Ricci+curvature stabilizer equation matrix and computes its rank with
SymPy DomainMatrix over GF(101), rather than using the author's incremental
row-space class. It also recomputes the selected minor determinant.
"""
from __future__ import annotations

from itertools import combinations, combinations_with_replacement
from pathlib import Path
import os
import subprocess
import sys
import tempfile

import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix

P = 101
D = 15
ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "su4_curvature81.py"


def main() -> None:
    with tempfile.TemporaryDirectory(prefix="su4-rank29-") as tmp:
        cert_path = Path(tmp) / "cert101.npz"
        subprocess.run(
            [sys.executable, str(SOURCE), str(P), str(cert_path)],
            check=True,
            env={**os.environ, "OPENBLAS_NUM_THREADS": "1"},
        )
        cert = np.load(cert_path)
        G = cert["G"] % P
        Ric = cert["Ric"] % P
        F = cert["F"] % P

        # Independent inverse and row assembly over the finite field.
        Gi = np.array(sp.Matrix(G.tolist()).inv_mod(P).tolist(), dtype=np.int64) % P
        pairs = list(combinations(range(D), 2))
        generators = []
        for i, j in pairs:
            S = np.zeros((D, D), dtype=np.int64)
            S[i, j], S[j, i] = 1, -1
            generators.append(Gi @ S % P)
        A = np.asarray(generators, dtype=np.int64)
        ricci_rows = (A.transpose(0, 2, 1) @ Ric + Ric @ A) % P

        equations: list[list[int]] = []
        for i, j in combinations_with_replacement(range(D), 2):
            equations.extend(ricci_rows[:, i, j].reshape(1, -1).tolist())
        for pair_index, (i, j) in enumerate(pairs):
            for k, ell in pairs[pair_index:]:
                row = (
                    A[:, :, i] @ F[:, j, k, ell]
                    + A[:, :, j] @ F[i, :, k, ell]
                    + A[:, :, k] @ F[i, j, :, ell]
                    + A[:, :, ell] @ F[i, j, k, :]
                ) % P
                equations.append([int(x) for x in row])

        full_rank = DomainMatrix.from_list(equations, sp.GF(P)).rank()
        minor = DomainMatrix.from_Matrix(sp.Matrix(cert["minor"].tolist())).convert_to(sp.GF(P))
        minor_det = int(minor.det())
        assert len(equations) == 5685
        assert full_rank == 102
        assert minor.shape == (102, 102)
        assert minor_det == 7
        assert len(set(map(int, cert["pivots"]))) == 102
        print(f"equations={len(equations)} variables={len(pairs)} rank_GF({P})={full_rank}")
        print(f"selected_minor=102x102 det_GF({P})={minor_det}")
        print("independent SymPy DomainMatrix rank replay PASS")


if __name__ == "__main__":
    main()
