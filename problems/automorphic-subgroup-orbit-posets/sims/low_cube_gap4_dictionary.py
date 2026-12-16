#!/usr/bin/env python3
"""Clean 84 classical marked prototypes and certify the (7,3) filter.

Every mathematical matrix calculation is universal over Z[t]/(t^L).
The diagram extraction only proposes the literal generator dictionary.
Independence, inequivalence, locality, capacities, and filtering are checked
by universal certificates, not by specializing t to several primes.
"""
import collections
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
from universal_padic15 import Series,kernel_certificate


def prototypes():
    out=json.loads((HERE/'low_cube_gap4_prototypes.json').read_text())
    assert len(out)==84
    return out


def generators(obj,t):
    return [[0 if power is None else t**power for power in row]
            for row in obj['monomial_generators']]


def quotient_type(exps,gens,L=7,cap=None):
    t=Series.variable(L);n=len(exps)
    rows=[]
    for i,e in enumerate(exps):
        rows.append([t**(min(e,cap) if cap else e) if i==j else 0 for j in range(n)]
                    +[g[i] for g in gens])
    cert=kernel_certificate(rows,n+len(gens),L,selected=[])
    assert len(cert['valuations'])==n
    return sorted((v for v in cert['valuations'] if v),reverse=True),cert


def end_semisimple_certificate(obj):
    es=obj['exps'];hs=obj['orders'];n=len(es);k=len(hs);L=6
    t=Series.variable(L);gs=generators(obj,t);nv=n*n+k*k
    def tid(i,j):return i*n+j
    def uid(i,j):return n*n+i*k+j
    rows=[]
    for i,ei in enumerate(es):
        for c,hc in enumerate(hs):
            row=[0]*nv
            for j,ej in enumerate(es):
                row[tid(i,j)]+=t**(L-ei+max(ei-ej,0))*gs[c][j]
            for a,ha in enumerate(hs):
                row[uid(a,c)]-=t**(L-ei+max(ha-hc,0))*gs[a][i]
            rows.append(row)
    selected=[(i,j) for i in range(n) for j in range(n) if es[i]==es[j]]
    cert=kernel_certificate(rows,nv,L,selected=[tid(i,j) for i,j in selected])
    single=next(i for i,e in enumerate(es) if es.count(e)==1)
    scalar_position=selected.index((single,single))
    radicals=[]
    for v in cert['residue_basis']:
        lam=v[scalar_position]
        rr=[[0]*n for _ in range(n)]
        for x,(i,j) in zip(v,selected):rr[i][j]=x-lam*int(i==j)
        radicals.append(rr)
    # This identity in the integer coefficient matrices survives every prime.
    for a in radicals:
        for b in radicals:
            assert all(sum(a[i][l]*b[l][j] for l in range(n))==0
                       for i in range(n) for j in range(n)),(obj['name'],a,b)
    return dict(pivot_valuations=cert['valuations'],scalar_coordinate=single,
                residue_basis=cert['residue_basis'],selected_coordinates=selected,
                radical_products='all zero over Z')


def run():
    objs=prototypes();triples={};admissible=[];capacity_counts=collections.Counter();records=[]
    t=Series.variable(7)
    for obj in objs:
        es=obj['exps']
        for g,h in zip(obj['monomial_generators'],obj['orders']):
            assert max(e-v for e,v in zip(es,g) if v is not None)==h,(obj['name'],'generator order')
        gs=generators(obj,t);qt,qcert=quotient_type(es,gs)
        assert sum(es)-sum(qt)==sum(obj['orders']),(obj['name'],'dependent marks',qt)
        triple=(tuple(sorted(obj['orders'],reverse=True)),tuple(es),tuple(qt))
        assert triple not in triples,(obj['name'],triples.get(triple),triple)
        triples[triple]=obj['name']
        ec=end_semisimple_certificate(obj)
        keep=max(qt,default=0)<=4
        record=dict(obj,cotype=qt,mark_type=sorted(obj['orders'],reverse=True),
                    quotient_pivots=qcert['valuations'],endomorphism_certificate=ec,
                    admissible_gap4=keep)
        if keep:
            aux,acert=quotient_type(es,[[t*x for x in g] for g in gs],cap=4)
            capacity=(len(qt),sum(aux)-sum(qt))
            assert capacity[0]+capacity[1]>0
            record.update(capacity=list(capacity),capacity_aux_type=aux,
                          capacity_aux_pivots=acert['valuations'])
            admissible.append(record);capacity_counts[capacity]+=1
        records.append(record)
    # The unique primitive with an R7 ambient block splits from every object.
    top=dict(name='top_7',exps=[7],monomial_generators=[[4]],orders=[3],
             mark_type=[3],cotype=[4],capacity=[1,0],admissible_gap4=True)
    admissible.append(top);capacity_counts[(1,0)]+=1
    out=dict(classical_prototypes=84,all_marks_independent=True,
             all_type_cotype_triples_distinct=True,all_endomorphism_rings_local=True,
             method='universal integral unit pivots; radical products zero as integer matrices',
             records=records,admissible=admissible,
             count=len(admissible),capacity_counts={str(k):v for k,v in sorted(capacity_counts.items())})
    (HERE/'low_cube_gap4_dictionary.json').write_text(json.dumps(out,indent=2)+'\n')
    clean=[]
    for obj in admissible:
        clean.append({k:obj[k] for k in ('name','exps','monomial_generators','orders','mark_type','cotype','capacity')})
    (HERE/'low_cube_gap4_pairs15.json').write_text(json.dumps(clean,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in ('records','admissible')},indent=2),flush=True)


if __name__=='__main__':run()
