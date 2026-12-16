#!/usr/bin/env python3
"""Universal minimal original-group covers and annihilators for (7,3).

Input is the independently certified 55-object marked dictionary.  Every
linear calculation is over Z[t]/t^8 with integral-unit pivots, so successes
apply to every prime, rather than a list of numerical specializations.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
import json
import sys

HERE=Path(__file__).resolve().parent
from universal_padic15 import Series,kernel_certificate

L=8
t=Series.variable(L)

def qtype(es,gs):
    n=len(es)
    rows=[[(t**e if i==j else 0) for j in range(n)]+[g[i] for g in gs]
          for i,e in enumerate(es)]
    c=kernel_certificate(rows,n+len(gs),L,selected=[])
    assert len(c['valuations'])==n
    return tuple(sorted((v for v in c['valuations'] if v),reverse=True))

def standard(n,i,power=0):
    return [t**power if j==i else Series(0,L) for j in range(n)]

def literal(gs):return [[list(Series(x,L).c) for x in g] for g in gs]

def main():
    ps=json.loads((HERE/'low_cube_gap4_pairs15.json').read_text())
    bytype={(tuple(x['mark_type']),tuple(x['exps']),tuple(x['cotype'])):x for x in ps}
    assert len(bytype)==55
    records=[];duality={};rank_factors=Counter()
    for obj in ps:
        es=obj['exps'];rho,sigma=obj['capacity'];n=len(es)
        gs=[[Series(0,L) if v is None else t**v for v in row]
            for row in obj['monomial_generators']]
        pd=[standard(n,i,4) for i in range(n)]
        found=None
        for lows in combinations(range(len(gs)),sigma):
            ys=[gs[i] for i in lows]
            try: lowtype=qtype(es,ys+pd)
            except ValueError: continue
            if sum(lowtype)!=sum(obj['cotype']):continue
            for highs in combinations(range(n),rho):
                xs=[standard(n,i) for i in highs]
                try: totaltype=qtype(es,xs+ys)
                except ValueError:continue
                if totaltype==():found=(highs,lows,xs+ys);break
            if found:break
        assert found is not None,('no universal minimal cover',obj['name'])
        highs,lows,q=found
        gexps=[7]*rho+[3]*sigma
        # Weighted transpose for the standard perfect pairings.
        dual=[]
        for i,ei in enumerate(es):
            col=[]
            for c,aj in zip(q,gexps):
                z=Series(c[i],L)
                col.append(z*t**(aj-ei) if aj>=ei else z.divide_power(ei-aj))
            dual.append(col)
        enew=qtype(gexps,dual)
        marks=[standard(len(gexps),j,4 if j<rho else 0) for j in range(len(gexps))]
        auxiliary=[qtype(gexps,dual+[[z*t**j for z in col] for col in marks]) for j in range(4)]
        qnew=auxiliary[0]
        layers=[sum(auxiliary[j])-sum(auxiliary[j-1]) for j in range(1,4)]
        mnew=tuple(j for j in range(3,0,-1)
                   for _ in range(layers[j-1]-(layers[j] if j<3 else 0)))
        rank=7*rho+3*sigma-sum(es)
        if not enew:
            assert (rho,sigma) in ((1,0),(0,1))
            target='padding_high' if rho else 'padding_low'
        else:
            new=bytype.get((mnew,enew,qnew))
            assert new is not None,('unmatched dual type',obj['name'],mnew,enew,qnew)
            assert new['capacity']==obj['capacity']
            target=new['name']
        duality[obj['name']]=target
        rank_factors[(rho,sigma,rank)]+=1
        records.append(dict(name=obj['name'],capacity=[rho,sigma],rank=rank,
                            high_basis_indices=list(highs),low_mark_indices=list(lows),
                            cover_columns=literal(q),annihilator_generators=literal(dual),
                            annihilator_mark_type=mnew,annihilator_ambient_type=enew,
                            annihilator_cotype=qnew,annihilator_label=target))
    duality['padding_high']=next(k for k,v in duality.items() if v=='padding_high')
    duality['padding_low']=next(k for k,v in duality.items() if v=='padding_low')
    assert all(duality[duality[k]]==k for k in duality)
    rank_factors[(1,0,7)]+=1;rank_factors[(0,1,3)]+=1
    ranks={x['name']:(x['capacity'],x['rank']) for x in records}
    ranks.update(padding_high=([1,0],7),padding_low=([0,1],3))
    assert all(ranks[k][1]+ranks[v][1]==7*ranks[k][0][0]+3*ranks[k][0][1]
               for k,v in duality.items())
    result=dict(marked_objects=55,original_labels=57,all_prime_minimal_covers=True,
                all_prime_annihilator=True,duality=duality,records=records,
                rank_factors=[dict(high=h,low=l,rank=k,multiplicity=v)
                              for (h,l,k),v in sorted(rank_factors.items())])
    (HERE/'low_cube_gap4_duality15.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ('records','duality')},indent=2))

if __name__=='__main__':main()
