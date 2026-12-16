#!/usr/bin/env python3
"""Universal strict-hyperplane rules in the dual marked model of (7,4)."""
import argparse
from collections import Counter
import csv
import hashlib
import json
from pathlib import Path
from time import perf_counter
import sys

HERE=Path(__file__).resolve().parent
SIMS=HERE if (HERE/'low_cube_gap4_pairs15.json').exists() else HERE.parent/'research/automorphic/sims'
sys.path.insert(0,str(SIMS))
from universal_padic15 import Series,kernel_certificate
from low_cube_socle15 import hom_system
from low_cube_quotients15 import inverse_and_determinant,direct_sum,all_capacity_labels
from low_cube_gap4_hom15 import pairs as load_pairs


def hyperplane_hom(source,target,selected):
    q=Series.variable(7)
    rows,nvars,L=hom_system(source,target,q)
    ns=len(source['exps']);nt=len(target['exps'])
    for j,sj in enumerate(source['exps']):
        row=[0]*nvars
        for i in selected:
            if target['exps'][i]<=sj:
                row[i*ns+j]=q**(L-1)
        rows.append(row)
    result=kernel_certificate(rows,nvars,L,[])
    redundancy=sum(L-min(s,t) for s in source['exps'] for t in target['exps'])
    redundancy+=sum(L-min(s,t) for s in source['orders'] for t in target['orders'])
    return result['kernel_log']-redundancy,result['valuations']


def graph(primitive,schemes,r,s):
    labels=all_capacity_labels(primitive,r,s)
    index={x:i for i,x in enumerate(labels)}
    lengths=[sum(x['exps']) for x in primitive]
    ranks=[7*r+4*s-sum(a*b for a,b in zip(label,lengths)) for label in labels]
    edges=set()
    for i,label in enumerate(labels):
        for scheme in schemes:
            removed=[kind for kind,coord in scheme['atoms']]
            if not all(label[kind] for kind in removed):continue
            target=list(label)
            for kind in removed:target[kind]-=1
            target=tuple(a+b for a,b in zip(target,scheme['multiplicities']))
            j=index[target]
            assert ranks[j]==ranks[i]+1
            edges.add((i,j))
    return dict(r=r,s=s,labels=len(labels),covers=len(edges),
                rank_counts=dict(sorted(Counter(ranks).items())),
                edge_sha256=hashlib.sha256(json.dumps(sorted(edges),separators=(',',':')).encode()).hexdigest())


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--antichains',type=Path,required=True)
    parser.add_argument('--output',type=Path,default=HERE/'gap3_hyperplane_order.json')
    parser.add_argument('--graphs',nargs='*',default=['2,2'])
    parser.add_argument('--check-congruences',action='store_true',
                        help='also compare every Hom entry with the direct hyperplane congruence system')
    args=parser.parse_args();start=perf_counter()
    primitive=load_pairs(Series.variable(7))
    hdata=json.loads((SIMS/'low_cube_gap4_hom15.json').read_text())
    assert hdata['primitive_names']==[x['name'] for x in primitive]
    inverse,det=inverse_and_determinant(hdata['hom_logs']);assert det==1
    acdata=json.loads(args.antichains.read_text())
    assert acdata['nodes']==[[i,j] for i,x in enumerate(primitive) for j in range(len(x['exps']))]
    assert acdata['primitive_names']==[x['name'] for x in primitive]
    for obj,capacity in zip(primitive,acdata['dual_capacities']):obj['capacity']=capacity
    relation=set(map(tuple,acdata['relation']))
    node_id={tuple(node):i for i,node in enumerate(acdata['nodes'])}
    dimensions=[[sum((node_id[i,j],atom) in relation for j in range(len(obj['exps'])))
                 for atom in range(len(acdata['nodes']))] for i,obj in enumerate(primitive)]
    schemes=[]
    for antichain in acdata['antichains']:
        if not antichain:continue
        atoms=[acdata['nodes'][i] for i in antichain]
        kinds=[i for i,j in atoms];assert len(set(kinds))==len(kinds)
        target=direct_sum([primitive[i] for i in kinds])
        selected=[];offset=0
        for i,j in atoms:
            selected.append(offset+j);offset+=len(primitive[i]['exps'])
        mark_evaluations=[sum((g[j].c[0] if isinstance(g[j],Series) else g[j]) for j in selected)
                          for g in target['generators']]
        assert all(x in (-1,0,1) for x in mark_evaluations)
        mark_drop=int(any(mark_evaluations))
        logs=[];pivots=[]
        for i,source in enumerate(primitive):
            value=sum(hdata['hom_logs'][i][kind] for kind in kinds)-max(dimensions[i][atom] for atom in antichain)
            logs.append(value)
            if args.check_congruences:
                direct,certificate=hyperplane_hom(source,target,selected)
                assert direct==value,(atoms,source['name'],value,direct)
                pivots.append(certificate)
        m=[sum(a*b for a,b in zip(row,logs)) for row in inverse]
        assert all(x.denominator==1 and x>=0 for x in m),(atoms,m)
        mults=[int(x) for x in m]
        assert sum(sum(x['exps'])*a for x,a in zip(primitive,mults))==sum(target['exps'])-1
        assert sum(sum(x['orders'])*a for x,a in zip(primitive,mults))==sum(target['orders'])-mark_drop
        schemes.append(dict(antichain=antichain,atoms=atoms,mark_drop=mark_drop,
                            hom_logs=logs,pivot_valuations=pivots,multiplicities=mults,
                            output={x['name']:a for x,a in zip(primitive,mults) if a}))
        if len(schemes)%100==0:print('schemes',len(schemes),'seconds',round(perf_counter()-start,2),flush=True)
    out=dict(result='ALL_PRIME_MAX_PREFIX_HYPERPLANE_PROFILES_PASS',
             primitive_names=[x['name'] for x in primitive],dual_capacities=[x['capacity'] for x in primitive],
             scheme_count=len(schemes),hom_profiles=len(schemes)*len(primitive),
             direct_congruence_systems=len(schemes)*len(primitive) if args.check_congruences else 0,
             schemes=schemes,graphs=[graph(primitive,schemes,*map(int,x.split(','))) for x in args.graphs],
             seconds=round(perf_counter()-start,3))
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    with args.output.with_suffix('.csv').open('w',newline='') as handle:
        writer=csv.writer(handle);writer.writerow(['scheme','functional_support','mark_drop','strict_subobject'])
        for i,scheme in enumerate(schemes,1):
            support=' + '.join(primitive[a]['name']+':e'+str(b+1) for a,b in scheme['atoms'])
            answer=' + '.join((str(a)+'*' if a>1 else '')+name for name,a in scheme['output'].items()) or '0'
            writer.writerow([i,support,scheme['mark_drop'],answer])
    print(json.dumps({k:v for k,v in out.items() if k not in ('primitive_names','dual_capacities','schemes')},indent=2))


if __name__=='__main__':main()
