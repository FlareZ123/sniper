#!/usr/bin/env python3
"""Replay the proved order26 b7 low-row scope; no numerical optimizer."""
from fractions import Fraction as Q
from pathlib import Path
import json
import order26_b7_low_agent30 as F
P,L,E=F.P,F.L,F.E


def verify_mixture(rec):
    a=tuple(rec['a']);D=tuple(rec['D']);d=rec['d']
    assert (d,sum(a))==(5,9)
    assert D in set(F.valid_graphs(a))
    ts=tuple(m for m,h in L.lextraces(a,d,D));e=23-sum(a)
    allowed=set(P.strategies(a,D));weights=[];values=[]
    for dc,rr,ss,alpha,beta,weight in rec['mixture']:
        dc=tuple(dc);rr=tuple(rr);ss=tuple(ss)
        assert (dc,rr,ss) in allowed
        al,be,w=map(Q,(alpha,beta,weight))
        assert min(al,be,w)>=0
        r,s=sum(rr),sum(ss);nd=sum(x!=0 for x in dc)
        pr=tuple(P.prob(a,rr,m) for m in ts)
        pb=tuple(P.prob(a,ss,m) for m in ts)
        both=tuple(x+y for x,y in zip(rr,ss))
        cs=e if all(not P.prob(a,both,m) for m in ts) else 2*e
        front=E.failfront(23,7,4,(d,2),3,(2,1),3,3,r,s,10-nd-r-s,
                          cs,e if any(pr) else 0,e if any(pb) else 0)
        assert all(al*x+be*y>=1 for x,y in front)
        weights.append(w);values.append(tuple(al*x+be*y for x,y in zip(pr,pb)))
    assert sum(weights)==1
    score=e*max(sum(w*v[j] for w,v in zip(weights,values)) for j in range(len(ts)))
    assert score<1 and score==Q(rec['score'])
    return score


def verify():
    expected={4:9,5:45,6:140,7:295,8:575}
    total=0
    for u,count in expected.items():
        rec=F.check(4,u)
        assert rec['counts']['valid']==count and not rec['bad']
        total+=count
    rec=F.check(5,9)
    assert rec['counts']['valid']==1018
    records=json.loads(Path(__file__).with_name('order26_b7_u9_mixtures_agent30.json').read_text())
    bykey={(tuple(z['a']),tuple(z['D'])):z for z in records}
    assert len(bykey)==3
    assert set(bykey)=={(tuple(a),tuple(D)) for a,D in rec['bad']}
    scores=[str(verify_mixture(bykey[(tuple(a),tuple(D))])) for a,D in rec['bad']]
    print(json.dumps({'status':'PASS','d4_small_union_cases':total,
                      'd5_union9_cases':1018,'mixture_scores':scores}),flush=True)


if __name__=='__main__':verify()
