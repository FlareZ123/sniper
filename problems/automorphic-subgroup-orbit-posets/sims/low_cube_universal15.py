#!/usr/bin/env python3
"""Reproduce the all-prime (6,3) Hom/socle certificate, with no sample prime.

Run this before low_cube_quotients15.py. Every formal pivot has leading
coefficient ±1. The projected Hom lattices are certified coordinate prefixes
over Z itself. The 41-node partial order and all81 nonempty antichains then
apply at every prime and every primitive multiplicity.
"""
import json
from pathlib import Path
from time import perf_counter
from low_cube_socle15 import hom_system,antichains
from low_cube_pairs15 import pairs
from universal_padic15 import Series,kernel_certificate,integral_coordinate_span


def build():
    begin=perf_counter();q=Series.variable();ps=pairs(q)
    nodes=[(i,j) for i,obj in enumerate(ps) for j in range(len(obj['exps']))]
    nid={x:i for i,x in enumerate(nodes)}
    relation=set();logs=[];pivots=[];systems=0
    for si,s in enumerate(ps):
        logs.append([])
        for ti,t in enumerate(ps):
            ns,nt=len(s['exps']),len(t['exps'])
            rows,nvars,length=hom_system(s,t,q)
            result=kernel_certificate(rows,nvars,length,list(range(ns*nt)))
            systems+=1;pivots.append(result['valuations'])
            redundancy=sum(length-min(i,j) for i in s['exps'] for j in t['exps'])
            redundancy+=sum(length-min(i,j) for i in s['orders'] for j in t['orders'])
            logs[-1].append(result['kernel_log']-redundancy)
            for j,ej in enumerate(s['exps']):
                images=[[v[i*ns+j] if t['exps'][i]>=ej else 0 for i in range(nt)]
                        for v in result['residue_basis']]
                dim=integral_coordinate_span(images,nt)
                relation.update((nid[ti,i],nid[si,j]) for i in range(dim))
    n=len(nodes)
    assert all((i,i) in relation for i in range(n))
    assert all(i==j or (j,i) not in relation for i,j in relation)
    assert all((i,k) in relation for i,j in relation for j2,k in relation if j2==j)
    chains=antichains(n,relation)
    width=max(map(len,chains));assert width==2
    histogram={str(k):sum(len(a)==k for a in chains) for k in range(width+1)}
    assert histogram=={'0':1,'1':41,'2':40}
    return {'mode':'universal_integer_series','primitive_names':[x['name'] for x in ps],
       'primitive_count':len(ps),'nodes':nodes,'relation':sorted(relation),
       'antichains':chains,'width':width,'antichain_histogram':histogram,
       'hom_logs':logs,'hom_pivot_valuations':pivots,'systems':systems,
       'result':'ALL_PRIME_UNIT_PIVOTS_AND_INTEGER_IMAGE_LATTICES_PASS',
       'seconds':round(perf_counter()-begin,3)}


if __name__=='__main__':
    out=build()
    Path(__file__).with_suffix('.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in
        ('primitive_names','nodes','relation','antichains','hom_logs','hom_pivot_valuations')},indent=2))
