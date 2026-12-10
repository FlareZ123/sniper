#!/usr/bin/env python3
"""Solver-free exact replay of the width-five prescribed-frequency certificates."""
from itertools import combinations, permutations
from collections import Counter, defaultdict
import json
from pathlib import Path

n=5
triples=[sum(1<<j for j in c) for c in combinations(range(n),3)]
idx={t:i for i,t in enumerate(triples)}

def check(H,D,a,y):
    shadow={t for i,t in enumerate(triples) if H>>i&1}
    supports=[s for s in range(1,32) if all(t in shadow for t in triples if s&t==t)]
    ports=[(s,c) for s in supports if s.bit_count()>=2 for c in range(n) if s>>c&1]
    assert D>0 and len(a)==5 and len(y)==len(ports)
    assert all(v>=0 for v in a+y)
    assert 2*sum(a)<=11*D and all(8*v<=9*D for v in a)
    prices=dict(zip(ports,y))
    rows=edges=0
    for s in supports:
        for b in range(n):
            if s>>b&1:
                assert sum(prices[s,c] for c in range(n) if s>>c&1 and c!=b)<=a[b]
                rows+=1
    for (s,c),(t,d) in combinations(ports,2):
        if c==d:
            ok=s&t==1<<c
        else:
            ok=not(s>>d&1 and t>>c&1) and not any((1<<c|1<<d|1<<l) in shadow for l in range(n) if l not in (c,d) and (s&t)>>l&1)
        if ok:
            assert prices[s,c]+prices[t,d]>=D
            edges+=1
    return rows,edges

def transform(h,p):
    return sum(1<<idx[sum(1<<p[j] for j in range(n) if t>>j&1)] for i,t in enumerate(triples) if h>>i&1)

def replay_module(row_types,edges,repetitions):
    # Realize integer row-type quantities as actual rows, not just LP variables.
    base=[]; pools=defaultdict(list)
    for (s,b),count in row_types:
        for _ in range(count*repetitions):
            i=len(base);base.append({b})
            for c in range(n):
                if c!=b and s>>c&1:pools[s,c].append((i,c))
    freq=Counter(next(iter(s)) for s in base)
    ordinary=len(base)
    for a,b in combinations(range(n),2):base.append({a,b})
    pairlist=[]
    for (u,v),count in edges:
        for _ in range(count*repetitions):pairlist.append((pools[u].pop(),pools[v].pop()))
    assert not any(pools.values())
    occupied={(i,c) for i,s in enumerate(base) for c in s}
    flat=[p for e in pairlist for p in e]
    assert len(set(flat))==len(flat) and not occupied.intersection(flat)
    assert sum(map(len,base))==len(base)+10
    assert all(len(s&t)<=1 for s,t in combinations(base,2))
    occupied.update(flat)
    for (r,c),(s,d) in pairlist:
        assert r!=s
        if c!=d:assert not {(r,d),(s,c)}<=occupied
        for k in range(len(base)):
            if k in (r,s):continue
            for l in range(n):
                if l not in (c,d):assert not {(k,l),(k,c),(k,d),(r,l),(s,l)}<=occupied
    return ordinary,[freq[b] for b in range(n)],len(pairlist)

UNEQUAL_ROWS=[((13,0),3),((22,1),3),((27,0),1),((27,1),1)]
UNEQUAL_EDGES=[(((13,2),(27,1)),1),(((13,2),(27,4)),2),(((13,3),(22,4)),3),(((22,2),(27,0)),1),(((22,2),(27,3)),2)]
UNIFORM_ROWS=[((15,0),1),((15,1),1),((22,1),1),((22,2),2),((22,4),1),((25,0),1),((25,3),2),((25,4),1)]
UNIFORM_EDGES=[(((15,0),(22,4)),1),(((15,1),(25,4)),1),(((15,2),(25,4)),2),(((15,3),(22,4)),2),(((22,1),(25,0)),1),(((22,1),(25,3)),2),(((22,2),(25,0)),2)]

if __name__=='__main__':
    cs=json.loads(Path(__file__).with_name('prescribed-five-certs.json').read_text())
    covered=set();nr=ne=0
    for H,D,a,y in cs:
        r,e=check(H,D,a,y);nr+=r;ne+=e
        covered.update(transform(H,p) for p in permutations(range(n)))
    assert covered==set(range(1024))
    print(len(cs),'certificates;',len(covered),'shadows;',nr,'row inequalities;',ne,'pair inequalities PASS')
    for k in [1,2,7]:
        assert replay_module(UNEQUAL_ROWS,UNEQUAL_EDGES,k)==(8*k,[4*k,4*k,0,0,0],9*k)
        assert replay_module(UNIFORM_ROWS,UNIFORM_EDGES,k)==(10*k,[2*k]*5,11*k)
    print('six literal grid witnesses (with all special rows) PASS')
