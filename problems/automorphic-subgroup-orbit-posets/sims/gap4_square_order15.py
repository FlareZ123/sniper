#!/usr/bin/env python3
"""Universal flag-input cover rules for capacities(2,2) at exponents(7,3).

Two nonuniserial primitives use the entire capacity. Their separate analytic
line-quotient calculations are required; this file handles every other label.
"""
import json
from pathlib import Path
from time import perf_counter
from low_cube_gap4_hom15 import pairs
from low_cube_socle15 import hom_system
from low_cube_quotients15 import hom_log,Q,direct_sum
from universal_padic15 import Series,kernel_certificate,integral_coordinate_span

HERE=Path(__file__).resolve().parent
BAD={'S3_6_36','S3_6_42','S3_6_48','S3_6_49','S3_6_51'}


def all_labels(ps,r=2,s=2):
    out=[]
    def rec(i,rr,ss,v):
        if i==len(ps):out.append(tuple(v));return
        a,b=ps[i]['capacity']
        maximum=min(rr//a if a else rr+ss,ss//b if b else rr+ss)
        for k in range(maximum+1):rec(i+1,rr-k*a,ss-k*b,v+[k])
    rec(0,r,s,[])
    return out


def build():
    begin=perf_counter();q=Series.variable(7);ps=pairs(q);mon=pairs(Q)
    eligible=[i for i,o in enumerate(ps) if o['capacity'][0]<=2 and o['capacity'][1]<=2 and o['name'] not in BAD]
    nodes=[(i,j) for i in eligible for j in range(len(ps[i]['exps']))];nid={x:i for i,x in enumerate(nodes)}
    relation=set();hom_systems=0;local_certificates=[]
    for si in eligible:
        s=ps[si]
        for ti in eligible:
            t=ps[ti];ns,nt=len(s['exps']),len(t['exps'])
            rows,nvars,length=hom_system(s,t,q)
            answer=kernel_certificate(rows,nvars,length,list(range(ns*nt)));hom_systems+=1
            if si==ti:
                matrices=[[[v[i*ns+j] if t['exps'][i]>=s['exps'][j] else 0
                            for j in range(ns)] for i in range(nt)]
                          for v in answer['residue_basis']]
                assert all(all(a[i][j]==0 for i in range(nt) for j in range(i))
                           and all(a[i][i]==a[0][0] for i in range(nt)) for a in matrices)
                witnesses=[next(k for k,a in enumerate(matrices) if abs(a[i][i+1])==1)
                           for i in range(nt-1)]
                local_certificates.append({'type':si,'upper_common_diagonal':True,
                    'adjacent_unit_witnesses':witnesses,'matrices':matrices})
            for j,ej in enumerate(s['exps']):
                images=[[v[i*ns+j] if t['exps'][i]>=ej else 0 for i in range(nt)] for v in answer['residue_basis']]
                dim=integral_coordinate_span(images,nt)
                relation.update((nid[ti,i],nid[si,j]) for i in range(dim))
    n=len(nodes);comp=[0]*n
    for i,j in relation:comp[i]|=1<<j;comp[j]|=1<<i
    assert all((i,i) in relation for i in range(n))
    assert all(i==j or (j,i) not in relation for i,j in relation)
    assert all((i,k) in relation for i,j in relation for j2,k in relation if j2==j)
    supports=[]
    def rec(avail,acc,r,s):
        if acc:supports.append(acc)
        while avail:
            bit=avail&-avail;avail^=bit;i=bit.bit_length()-1
            a,b=ps[nodes[i][0]]['capacity']
            if a<=r and b<=s:rec(avail&~comp[i],acc+(i,),r-a,s-b)
    rec((1<<n)-1,(),2,2)
    print(json.dumps({'flag_types':len(eligible),'nodes':n,'hom_systems':hom_systems,'capacity_antichains':len(supports),'seconds':round(perf_counter()-begin,3)}),flush=True)
    hh=json.loads(HERE.joinpath('low_cube_gap4_hom15.json').read_text())
    inverse=hh['inverse'];schemes=[];failures=[]
    for index,support in enumerate(supports):
        atoms=[nodes[i] for i in support];types=[i for i,j in atoms]
        target=direct_sum([mon[i] for i in types]);kills=[];off=0
        for i,j in atoms:kills.append(off+j);off+=len(ps[i]['exps'])
        # Determine line inclusion in M by a universal ambient quotient-type
        # calculation: a coordinate socle lies in M iff adding it changes no
        # quotient length. This avoids an unproved coordinate-mark convention.
        in_mark=True
        for i,j in atoms:
            obj=ps[i];es=obj['exps'];gs=obj['generators'];L=7;n0=len(es)
            rows=[]
            for k,e in enumerate(es):
                rows.append([q**e if k==ell else 0 for ell in range(n0)]+[g[k] for g in gs]+[q**(es[j]-1) if k==j else 0])
            c=kernel_certificate(rows,n0+len(gs)+1,L,[])
            assert len(c['valuations'])==n0
            if sum(c['valuations'])!=sum(obj['cotype']):in_mark=False
        logs=[];pivots=[]
        try:
            for source in mon:
                def solver(rows,nvars,L):
                    result=kernel_certificate(rows,nvars,L,[])
                    return result['kernel_log'],result['valuations']
                value,cert=hom_log(source,target,kills,in_mark,universal_solver=solver)
                logs.append(value);pivots.append(cert)
        except ValueError as exc:
            failures.append({'atoms':atoms,'error':str(exc)[:200]});continue
        mults=[sum(x*y for x,y in zip(row,logs)) for row in inverse]
        assert all(m>=0 for m in mults),(atoms,mults)
        assert sum(sum(x['exps'])*m for x,m in zip(ps,mults))==sum(target['exps'])-1
        assert sum(sum(x['orders'])*m for x,m in zip(ps,mults))==sum(target['orders'])-int(in_mark)
        schemes.append({'atoms':atoms,'source_types':types,'quotient_multiplicities':mults,'hom_logs':logs,'line_in_mark':in_mark,'pivots':pivots})
    labels=all_labels(ps);lookup={x:i for i,x in enumerate(labels)};edges=set()
    for li,label in enumerate(labels):
        for rule in schemes:
            if all(label[i] for i in rule['source_types']):
                dest=[a+b for a,b in zip(label,rule['quotient_multiplicities'])]
                for i in rule['source_types']:dest[i]-=1
                edges.add((li,lookup[tuple(dest)]))
    # These are the complete local output sets proved by explicit coordinate
    # changes in the two accompanying analytic manuscripts. They do not come
    # from a numerical-prime extrapolation.
    common_exceptional={42:[(2,4,75),(22,),(5,56),(75,76)],
                        51:[(4,73),(21,83),(2,31),(54,75)]}
    odd_extra={42:(66,),51:(42,)}
    name_index={x['name']:i for i,x in enumerate(ps)}
    def exceptional_edge(source,targets):
        a=[0]*len(ps);a[name_index['S3_6_'+str(source)]]=1
        b=[0]*len(ps)
        for z in targets:b[name_index['S3_6_'+str(z)]]+=1
        return lookup[tuple(a)],lookup[tuple(b)]
    extra={exceptional_edge(i,z) for i,zz in common_exceptional.items() for z in zz}
    special={exceptional_edge(i,z) for i,z in odd_extra.items()}
    assert len(extra)==8 and len(special)==2 and not (edges&extra) and not ((edges|extra)&special)
    even_edges=edges|extra;odd_edges=even_edges|special
    ranks=[20-sum(sum(x['exps'])*m for x,m in zip(ps,v)) for v in labels]
    assert all(ranks[j]==ranks[i]+1 for i,j in odd_edges)
    assert len(labels)==1179 and len(even_edges)==4188 and len(odd_edges)==4190
    out={'prime_scope':'every prime via integral unit pivots','primitive_names':[x['name'] for x in ps],
         'eligible_flag_types':eligible,'nodes':nodes,'relation':sorted(relation),
         'capacity_antichains':len(supports),'schemes':schemes,'failures':failures,
         'labels':labels,'flag_input_edges':sorted(edges),'flag_input_cover_count':len(edges),
         'local_uniserial_certificates':local_certificates,
         'rank_by_label':ranks,'prime_two_edges':sorted(even_edges),'odd_prime_edges':sorted(odd_edges),
         'exceptional_common_edges':sorted(extra),'odd_only_edges':sorted(special),
         'prime_two_cover_count':len(even_edges),'odd_prime_cover_count':len(odd_edges),
         'seconds':round(perf_counter()-begin,3)}
    HERE.joinpath('gap4_square_order15.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in
        ('primitive_names','eligible_flag_types','nodes','relation','schemes','labels','flag_input_edges',
         'local_uniserial_certificates','rank_by_label','prime_two_edges','odd_prime_edges')},indent=2))
    return out


if __name__=='__main__':build()
