#!/usr/bin/env python3
"""Finite primitive socle Hom-poset for the (6,3) marked dictionary.

This solves literal prime-power homomorphism congruences.  Cross-prime tests
are diagnostics; a universal coefficient certificate is a separate task.
"""
import sys, json
from pathlib import Path
from time import perf_counter
from low_cube_pairs15 import pairs
from matrix_orbit15 import prime_power_kernel_projection, rank


def hom_system(source,target,p):
    ss,tt=source['exps'],target['exps']
    sg,tg=source['generators'],target['generators']
    so,to=source['orders'],target['orders']
    ns,nt,ks,kt=len(ss),len(tt),len(so),len(to)
    nvars=nt*ns+kt*ks
    exponent=max(ss+tt)
    rows=[]
    for i,ei in enumerate(tt):
        for b in range(ks):
            row=[0]*nvars
            for j,ej in enumerate(ss):
                row[i*ns+j]+=p**(exponent-ei+max(ei-ej,0))*sg[b][j]
            for a in range(kt):
                row[nt*ns+a*ks+b]-=p**(exponent-ei+max(to[a]-so[b],0))*tg[a][i]
            rows.append(row)
    return rows,nvars,exponent


def socle_relation(p):
    ps=pairs(p)
    nodes=[(q,j) for q,obj in enumerate(ps) for j in range(len(obj['exps']))]
    nid={x:i for i,x in enumerate(nodes)}
    relation=set()
    for si,s in enumerate(ps):
        for ti,t in enumerate(ps):
            ns,nt=len(s['exps']),len(t['exps'])
            rows,nvars,exponent=hom_system(s,t,p)
            basis=prime_power_kernel_projection(rows,nvars,p,exponent,list(range(nt*ns)))
            for j,ej in enumerate(s['exps']):
                images=[[v[i*ns+j] if t['exps'][i]>=ej else 0 for i in range(nt)] for v in basis]
                dim=rank(images,p)
                assert all(not any(v[dim:]) for v in images),(p,s['name'],t['name'],j,images,dim)
                for i in range(dim):
                    relation.add((nid[ti,i],nid[si,j]))
    n=len(nodes)
    assert all((i,i) in relation for i in range(n))
    assert all(i==j or (j,i) not in relation for i,j in relation)
    assert all((i,k) in relation for i,j in relation for j2,k in relation if j2==j)
    return ps,nodes,relation


def antichains(n,relation):
    comparable=[0]*n
    for i,j in relation:
        comparable[i]|=1<<j
        comparable[j]|=1<<i
    def rec(available,chosen):
        if not available:
            yield chosen
            return
        bit=available&-available
        i=bit.bit_length()-1
        yield from rec(available^bit,chosen)
        yield from rec(available&~comparable[i],chosen+(i,))
    return list(rec((1<<n)-1,()))


def main():
    start=perf_counter()
    p=int(sys.argv[1]) if len(sys.argv)>1 else 2
    ps,nodes,relation=socle_relation(p)
    ac=antichains(len(nodes),relation)
    hist={str(k):sum(len(a)==k for a in ac) for k in range(max(map(len,ac))+1)}
    result={'p':p,'primitive_count':len(ps),'nodes':nodes,'primitive_names':[x['name'] for x in ps],
      'relation':sorted(relation),'antichains':ac,'width':max(map(len,ac)),
      'antichain_histogram':hist,'seconds':round(perf_counter()-start,3)}
    out=Path(__file__).with_name(f'low_cube_socle15_p{p}.json')
    out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ('nodes','primitive_names','relation','antichains')},indent=2))


if __name__=='__main__': main()
