#!/usr/bin/env python3
"""Exact capacities for the 55 dual marked primitives at exponents (7,4)."""
from collections import Counter
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
SIMS = next(p for p in (HERE, HERE.parent/'research'/'automorphic'/'sims')
            if (p/'low_cube_gap4_pairs15.json').is_file())
sys.path.insert(0, str(SIMS))
from universal_padic15 import Series, kernel_certificate


def build():
    pairs = json.loads((SIMS/'low_cube_gap4_pairs15.json').read_text())
    q = Series.variable(4)
    records = []
    for pair in pairs:
        es = pair['exps']
        n = len(es)
        gs = pair['monomial_generators']
        rows = []
        for i, exponent in enumerate(es):
            shift = max(exponent-3, 0)
            row = [q**min(exponent, 3) if j == i else 0 for j in range(n)]
            for g in gs:
                degree = g[i]
                assert degree is None or degree >= shift
                row.append(0 if degree is None else q**(degree-shift))
            rows.append(row)
        certificate = kernel_certificate(rows, n+len(gs), 4, [])
        vals = certificate['valuations']
        assert len(vals) == n and all(0 <= v <= 3 for v in vals)
        rho = len(pair['orders'])
        sigma = sum(v > 0 for v in vals)
        rank = 7*rho+4*sigma-sum(es)
        assert rho+sigma > 0 and rank >= 0
        records.append(dict(name=pair['name'], capacity=[rho,sigma], rank=rank,
                            torsion_cotype=sorted((v for v in vals if v),reverse=True),
                            valuations=vals))
    factors = Counter((r['capacity'][0],r['capacity'][1],r['rank']) for r in records)
    factors[1,0,7] += 1
    factors[0,1,4] += 1
    counts = Counter(tuple(r['capacity']) for r in records)
    out = dict(nonzero_primitives=55, original_primitives=57,
               capacities=[dict(capacity=list(k), multiplicity=v)
                           for k,v in sorted(counts.items())],
               records=records,
               rank_factors=[dict(capacity=[a,b],rank=k,multiplicity=v)
                             for (a,b,k),v in sorted(factors.items())])
    (HERE/'gap3_dual_capacities15.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k != 'records'},indent=2))
    return out


if __name__ == '__main__':
    build()
