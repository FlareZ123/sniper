#!/usr/bin/env python3
"""Turn an exact compressed replay into individually kernel-checkable gap inequalities.

Usage: python golomb25_gap_kernel.py OUTPUT.lean a80-*.csv
The files are output of the pinned golomb80compressed.cpp, with optional
shared endpoints and final PASS lines. This checks exact coverage and
agreement on all shared endpoints. The Lean proof checks rational comparison
arithmetic, not the C++ run-generator semantics, proved in the manuscript.
"""
import sys
from pathlib import Path
from fractions import Fraction


def main():
    out = Path(sys.argv[1])
    rows = {}
    for filename in sys.argv[2:]:
        for line in Path(filename).read_text().splitlines():
            if line.startswith('PASS '):
                continue
            fields = tuple(map(int, line.split(',')))
            assert len(fields) == 9, (filename, line)
            r, blocks, values, nlo, nhi, lp, lq, hp, hq = fields
            assert all(x > 0 for x in fields), fields
            assert r not in rows or rows[r] == fields, r
            N = (64 if r <= 20 else 2) * r * r
            assert N <= nlo <= r*N and N <= nhi <= r*N, fields
            assert lq == (r-1)*nlo and hq == (r-1)*nhi, fields
            assert Fraction(lp, lq) <= Fraction(hp, hq), fields
            rows[r] = fields
    assert set(rows) == set(range(2, 1001)), sorted(rows)
    code = ['import Std', 'namespace Golomb25FiniteGaps']
    margins = []
    for r in range(2, 1000):
        lp, lq = rows[r][-4:-2]
        hp, hq = rows[r+1][-2:]
        delta = lp*hq - hp*lq
        assert delta > 0, (r, delta)
        margins.append((Fraction(delta, lq*hq), r, delta))
        code.append(f'theorem gap_{r} : ({hp} : Nat)*{lq} < {lp}*{hq} := by decide')
        code.append(f'#print axioms gap_{r}')
    code.append('end Golomb25FiniteGaps')
    out.write_text('\n'.join(code)+'\n')
    margin, r, cross_margin = min(margins)
    print(f'998 gaps; minimum actual rational gap at r={r}: {margin}; cross margin {cross_margin}')


if __name__ == '__main__':
    main()
