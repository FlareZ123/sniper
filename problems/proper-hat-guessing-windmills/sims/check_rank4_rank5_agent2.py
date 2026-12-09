#!/usr/bin/env python3
"""Exact replay of cap bicliques, five-blade cover and two cyclic certificates."""
from itertools import combinations as C
from pathlib import Path
import json
D=json.loads(Path(__file__).with_name('rank4-rank5-certs-agent2.json').read_text())
V=tuple(range(13));checks=0
for key,rows in D['cap'].items():
    a,b=map(int,key.split(','));assert len(rows)==a+b and all(len(r)==220 for r in rows)
    tab=[dict(zip(C([v for v in V if v!=x],3),map(lambda v:int(v,16),r))) for x,r in enumerate(rows)]
    assert all(v in V and v!=x and v not in c for x,r in enumerate(tab) for c,v in r.items())
    n=0
    for x in range(a):
        for y in range(a,a+b):
            for T in C([v for v in V if v not in (x,y)],4):
                assert sum(tab[z][tuple(v for v in T if v!=u)]==u for u in T for z in (x,y))==1
                n+=1
    assert n==a*b*330
    checks+=n
    print('cap K',a,b,'PASS',n)
assert checks==12870
edges=set()
for blade in D['blades']:
    vs=[v for A,B in blade for v in A+B]
    assert len(vs)==len(set(vs)) and all(v in V for v in vs)
    for A,B in blade:
        assert f'{len(A)},{len(B)}' in D['cap']
        edges.update(tuple(sorted((u,v))) for u in A for v in B)
assert len(D['blades'])==5 and edges==set(C(V,2))
print('cap five-blade cover PASS',len(edges))
for rec in D['cyclic']:
    q,r=rec['q'],rec['r'];V=tuple(range(q));cs=list(C(range(1,q),r-1));a=rec['table'];assert len(a)==len(cs)
    tab=dict(zip(cs,map(lambda v:int(v,16),a)))
    assert all(v in range(1,q) and v not in c for c,v in tab.items())
    def guess(s,x,ctx):
        return (x+s*tab[tuple(sorted((v-x)*pow(s,-1,q)%q for v in ctx))])%q
    n=0;ec=[0]*len(rec['scales'])
    for x,y in C(V,2):
        ok=[True]*len(ec)
        for T in C([v for v in V if v not in (x,y)],r):
            for j,s in enumerate(rec['scales']):
                ok[j]&=any(guess(s,z,tuple(v for v in T if v!=u))==u for u in T for z in (x,y));n+=1
        assert any(ok)
        for j in range(len(ec)):ec[j]+=ok[j]
    assert (q,r,n,ec) in [(11,4,20790,[22,22,22]),(13,5,72072,[39,39])]
    print('cyclic',q,r,'PASS',n,'edges',ec)
