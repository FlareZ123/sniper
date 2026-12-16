#!/usr/bin/env python3
"""Universal Hom-cardinality matrix for the 55 (7,3) marked primitives."""
import json
from pathlib import Path
from time import perf_counter
from low_cube_socle15 import hom_system
from universal_padic15 import Series,kernel_certificate
from low_cube_quotients15 import inverse_and_determinant


def pairs(q):
    raw=json.loads(Path(__file__).with_name('low_cube_gap4_pairs15.json').read_text())
    for obj in raw:
        obj['generators']=[[0 if e is None else q**e for e in row]
                           for row in obj['monomial_generators']]
    return raw


def build():
    begin=perf_counter();q=Series.variable(7);ps=pairs(q);logs=[];pivots=[]
    for s in ps:
        logs.append([])
        for t in ps:
            rows,nvars,length=hom_system(s,t,q)
            cert=kernel_certificate(rows,nvars,length,[])
            redundancy=sum(length-min(i,j) for i in s['exps'] for j in t['exps'])
            redundancy+=sum(length-min(i,j) for i in s['orders'] for j in t['orders'])
            logs[-1].append(cert['kernel_log']-redundancy);pivots.append(cert['valuations'])
    inv,det=inverse_and_determinant(logs)
    assert det.denominator==1
    out={'primitive_names':[x['name'] for x in ps],'hom_logs':logs,
         'determinant':int(det),'universal_unit_pivot_systems':len(ps)**2,
         'pivot_valuations':pivots,'seconds':round(perf_counter()-begin,3)}
    if det in (-1,1): out['inverse']=[[int(x) for x in row] for row in inv]
    return out


if __name__=='__main__':
    result=build()
    Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
        ('primitive_names','hom_logs','pivot_valuations','inverse')},indent=2))
