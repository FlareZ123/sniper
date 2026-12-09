#!/usr/bin/env python3
"""Generate ordinary-kernel Lean certificates for all 924 integer rows.
Each shard is independently checkable with Lean 4.36.0-rc2.
The Python verifier establishes the coefficient expansion and orbit data;
Lean checks the resulting complete exact integer linear system.
"""
import sys
from pathlib import Path
from verify_ternary_reserve44 import verify,mono
E,os,D,N,T,S,rows=verify()
out=Path(sys.argv[1] if len(sys.argv)>1 else 'ternary_scalar44');out.mkdir(exist_ok=True)
for lo in range(0,len(E),60):
    p=out/f'TernaryScalar{lo:03}.lean'
    with p.open('w') as f:
        f.write('import Std\nset_option maxHeartbeats 0\nset_option maxRecDepth 20000\nnamespace TernaryScalar\n')
        f.write('def denominator : Int := '+str(D)+'\n')
        for i,n in enumerate(N):f.write(f'def n{i} : Int := {n}\n')
        for j in range(lo,min(lo+60,len(E))):
            cs=[sum(mono(v,E[j]) for v in o) for o in os]
            a=' + '.join(f'n{i} * ({c})' for i,c in enumerate(cs) if c) or '0'
            f.write(f'theorem c{j:03} : 20 * ({a}) = denominator * ({20*T[j]-433*S[j]}) := by decide +kernel\n')
            f.write(f'#print axioms c{j:03}\n')
        f.write('end TernaryScalar\n')
