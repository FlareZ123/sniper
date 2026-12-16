#!/usr/bin/env python3
"""Exact bounded extension spaces for the unresolved (8,5) case."""
import json
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent
from universal_padic15 import Series,kernel_certificate,integral_coordinate_span

def run():
    objs=json.loads((HERE/'low_cube_gap4_dictionary.json').read_text())['records']
    out=[];t=Series.variable(7);L=7
    for o in objs:
        if max(o['cotype'],default=0)>5:continue
        es=o['exps'];gs=[[0 if a is None else t**a for a in g] for g in o['monomial_generators']]
        n=len(es);k=len(gs);rows=[]
        for i,e in enumerate(es):
            rows.append([t**(L-e+4) if j==i else 0 for j in range(n)]+[-t**(L-e)*g[i] for g in gs])
        c=kernel_certificate(rows,n+k,L,list(range(n)))
        F=c['residue_basis']
        out.append(dict(name=o['name'],exps=es,monomial_generators=o['monomial_generators'],orders=o['orders'],
                        extension_space_basis=F,pivots=c['valuations'],
                        top_six_projection=[[v[i] for i,e in enumerate(es) if e==6] for v in F]))
    (HERE/'gap3_b5_extension_space.json').write_text(json.dumps(out,indent=2)+'\n')
    for o in out:
        if 6 in o['exps']:
            print(o['name'],o['exps'],'F',o['extension_space_basis'],'six',o['top_six_projection'])
if __name__=='__main__':run()
