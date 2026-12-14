#!/usr/bin/env python3
"""Universal top-dual Hom poset for all subgroup orbits in R7^r+R4^s."""
import json
from pathlib import Path
import sys
from time import perf_counter

HERE=Path(__file__).resolve().parent
from universal_padic15 import Series,kernel_certificate,integral_coordinate_span
from gap4_bad_plane_homs import hom_system


def antichains(n,relation):
    comparable=[0]*n
    for i,j in relation:
        comparable[i]|=1<<j;comparable[j]|=1<<i
    def rec(available,selected):
        if not available:
            yield selected;return
        bit=available&-available;i=bit.bit_length()-1
        yield from rec(available^bit,selected)
        yield from rec(available&~comparable[i],selected+[i])
    return list(rec((1<<n)-1,[]))


def run():
    begin=perf_counter();t=Series.variable(7)
    ps=json.loads((HERE/'low_cube_gap4_pairs15.json').read_text())
    caps={x['name']:x['dual_capacity'] for x in json.loads((HERE/'low_cube_gap3_b4_census.json').read_text())['records']}
    for o in ps:
        o['generators']=[[0 if a is None else t**a for a in g] for g in o['monomial_generators']]
        o['capacity']=caps[o['name']]
    nodes=[(i,j) for i,o in enumerate(ps) for j in range(len(o['exps']))];nid={x:i for i,x in enumerate(nodes)}
    relation=set();pivots=[];systems=0
    for si,s in enumerate(ps):
        for ti,target in enumerate(ps):
            ns,nt=len(s['exps']),len(target['exps'])
            rows,nv,L=hom_system(s,target,t)
            cert=kernel_certificate(rows,nv,L,list(range(ns*nt)));pivots.append(cert['valuations']);systems+=1
            # Transpose of the top map: dual target -> dual source.
            for i,ei in enumerate(target['exps']):
                images=[[v[i*ns+j] if ei<=ej else 0 for j,ej in enumerate(s['exps'])]
                        for v in cert['residue_basis']]
                q=integral_coordinate_span(images,ns)
                relation.update((nid[si,j],nid[ti,i]) for j in range(q))
    n=len(nodes)
    assert all((i,i) in relation for i in range(n))
    assert all(i==j or (j,i) not in relation for i,j in relation)
    above=[set() for _ in range(n)]
    for i,j in relation:above[i].add(j)
    assert all(above[j]<=above[i] for i,j in relation)
    ac=antichains(n,relation);width=max(map(len,ac))
    histogram={str(k):sum(len(a)==k for a in ac) for k in range(width+1)}
    out=dict(primitive_names=[o['name'] for o in ps],dual_capacities=[o['capacity'] for o in ps],
             nodes=nodes,relation=sorted(relation),antichains=ac,width=width,
             antichain_histogram=histogram,universal_hom_systems=systems,
             hom_pivot_valuations=pivots,result='ALL_PRIME_TRANSPOSE_TOP_PREFIX_IMAGES_PASS',
             seconds=perf_counter()-begin)
    (HERE/'gap3_b4_top_poset.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in ('primitive_names','dual_capacities','nodes','relation','antichains','hom_pivot_valuations')},indent=2),flush=True)


if __name__=='__main__':run()
