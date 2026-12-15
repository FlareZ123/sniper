#!/usr/bin/env python3
"""Exact follow-up to balanced-excess16-agent45.cpp output."""
import importlib.util
from pathlib import Path
from collections import Counter,defaultdict
import sys
spec=importlib.util.spec_from_file_location('odd',Path(__file__).with_name('odd-core-agent45.py'))
O=importlib.util.module_from_spec(spec);spec.loader.exec_module(O);P=O.P;Q=O.Q
def raw_components(Z):
    seen=set();out=[]
    for i in range(len(Z)):
        if i in seen:continue
        q=[i];seen.add(i)
        for u in q:
            for v,w in enumerate(Z[u]):
                if w and v not in seen:seen.add(v);q.append(v)
        out.append(((0,)*len(q),tuple(Z[u][v] for k,u in enumerate(q) for v in q[k+1:])))
    return tuple(sorted(out))
stats=defaultdict(Counter);seen=defaultdict(set);survivors=defaultdict(list);cert={}
for line in open(sys.argv[1]):
    if line.startswith('PASS n='):
        fields=dict(t.split('=') for t in line.strip().split()[1:]);n=int(fields['n']);cert[n]=int(fields['distinct_labeled']);assert int(fields['total'])==13728245
    if not line.startswith('SQUARE '):continue
    _,n,l,*v=line.strip().split();n,l=int(n),int(l);v=tuple(map(int,v));assert len(v)==l*(l-1)//2 and sum(v)==16
    Z=P.matrix(((0,)*l,v));s=stats[n];s['raw']+=1
    assert all(sum(r)>0 and sum(r)%2==0 for r in Z)
    Z=[row+[0]*(n-l) for row in Z]+[[0]*n for _ in range(n-l)]
    if not Q.check_z(n,Z,s,False):continue
    gs=raw_components(Z)
    if gs in seen[n]:continue
    seen[n].add(gs);s['unique']+=1
    if not O.support_bound(gs,n):s['support_bound']+=1;continue
    if not all(O.internal_compatible(g) for g in set(gs)):s['internal_commutation']+=1;continue
    if not all(O.external_compatible(g,h) for i,g in enumerate(gs) for h in gs[i+1:]):s['external_commutation']+=1;continue
    survivors[n].append(gs)
assert set(cert)=={18,22,26}
for n in (18,22,26):
    assert stats[n]['raw']==cert[n]
    print(n,dict(stats[n]),'survivors',len(survivors[n]))
    for g in survivors[n]:print('SURVIVOR',g)
