#!/usr/bin/env python3
"""Literal independent verifier for A34 mixed rank>=2 Skolem theorem."""
from itertools import product
from pathlib import Path
from math import isqrt
import json
D=Path(__file__).parent
P={'E2':[2,2],'E3':[2,2,2],'A2':[4,2],'B2':[8,2],'D2':[8,4],
   'A3':[4,2,2],'A4':[4,2,2,2],'B3':[8,2,2],'D3':[4,4,2]}
PAT={'six':([0,0],[(0,0),(1,0),(-1,0),(0,1),(0,-1),(-1,-1),(1,1)]),
 'C3sq':([3,3],list(product(range(3),repeat=2))),
 'C3x12':([3,0],[(i,0) for i in range(3)]+[(a,s*x) for x in [1,2] for a in [1,2] for s in [1,-1]]+[(0,s*2*x) for x in [1,2] for s in [1,-1]])}
for m in (3,5,9,23,27,29):PAT['C'+str(m)]=([m],[(i,) for i in range(m)])
for m in (3,5,6,8,9):PAT['I'+str(m)]=([0],[(i,) for i in range(-m,m+1)])
expected=set()
for pn in P:
    if pn in ('B3','D3'):
        expected.update([(pn,'C3',0),(pn,'C3',1)]);continue
    for h in ('C3','C9','C5','I5','I8','C23','C29'):
        if pn=='E3' and h=='C3':continue
        if pn=='A2' and h not in ('C3','C9'):continue
        expected.add((pn,h,0))
        if (pn in ('E2','E3') and h.startswith('I')) or pn in ('A3','A4'):
            expected.add((pn,h,1))
    if pn in ('A2','D2','A4'):expected.add((pn,'six',0))
    if pn=='A4':expected.add((pn,'six',1))
    if pn=='A3':
        expected.update((pn,h,t) for h in ('I3','I6','I9') for t in (0,1))
    if pn=='E3':expected.update((pn,h,0) for h in ('C3sq','C27','C3x12'))
doc=json.loads((D/'skolem_mixed34_cert.json').read_text())
assert doc['patterns']=={k:[m,[list(x) for x in S]] for k,(m,S) in PAT.items()}
cert=doc['certificates'];assert set(cert)=={':'.join(map(str,x)) for x in expected} and len(cert)==78
def mod(a,m):return a%m if m else a
total=0
for pn,h,tile in sorted(expected):
    k=f'{pn}:{h}:{tile}';v=cert[k];ps=P[pn];om,S=PAT[h]
    assert (v['P'],v['h'],v['tile'])==(ps,h,tile)
    T=[(0,1),(1,0),(1,1)] if tile else [()]
    ms=ps+([2,2] if tile else [])+om
    X=[p+t+s for p in product(*(range(m) for m in ps)) for t in T for s in S]
    idx={x:i for i,x in enumerate(X)};assert len(idx)==len(X)
    neg=[idx[tuple(mod(-a,m) for a,m in zip(x,ms))] for x in X]
    target={i for i in range(len(X)) if i!=neg[i]}
    seen=set()
    def put(i):
        assert isinstance(i,int) and 0<=i<len(X) and i!=neg[i]
        assert i not in seen and neg[i] not in seen
        seen.update((i,neg[i]))
    for tr in v['triples']:
        assert len(tr)==3 and all(isinstance(i,int) and 0<=i<len(X) for i in tr)
        assert all(mod(sum(X[i][j] for i in tr),m)==0 for j,m in enumerate(ms))
        for i in tr:put(i)
    for i in v['pairs']:put(i)
    f=len(target)//2;assert seen==target
    assert len(v['triples'])==f//3 and len(v['pairs'])==f%3 and f==v['n']
    if tile:assert not v['pairs']
    total+=f
suffix=json.loads((D/'skolem_suffix34.json').read_text())
prime_ex={6*a+5 for a in range(19) if all((6*a+5)%p for p in range(2,isqrt(6*a+5)+1))
          and not ((a%4 in (0,1) and a>=12) or (a%4 in (2,3) and a>=19))}
cyc_ex={6*a+1 for a in range(1,15) if not ((a%4 in (0,1) and a>=8) or (a%4 in (2,3) and a>=15))}
assert set(map(int,suffix))==(prime_ex-{5,23,29})|cyc_ex
for key,(m,ts) in suffix.items():
    h=int(key);assert m in ((5,8) if h%6==5 else (3,6,9))
    assert 2*m+1<=h
    assert all(len(tr)==3 and sum(tr)%h==0 for tr in ts)
    R=[min(x%h,(-x)%h) for tr in ts for x in tr]
    assert sorted(R)==list(range(m+1,(h-1)//2+1))
tr=[(1,2,24),(5,6,16),(7,8,12),(4,10,13)]
assert all(sum(t)%27==0 for t in tr)
assert sorted(min(x%27,(-x)%27) for t in tr for x in t)==[x for x in range(1,14) if x!=9]
print('PASS',len(cert),'mixed Skolem certificates,',total,'inverse pairs;',len(suffix),'suffix covers and C27 complement')
