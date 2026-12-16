#!/usr/bin/env python3
"""Independent exact planar gadget replay, standard library plus optional NetworkX."""
from collections import Counter, deque
from pathlib import Path
from itertools import combinations
import hashlib, base64, json, zlib

p=Path(__file__).with_name('planar_gadget_cert.b85')
b=p.read_bytes()
assert hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest()=='7d4d5c46c583a7d579496333c7d9c2e119ec0818'
raw=zlib.decompress(base64.b85decode(b.strip()))
assert hashlib.sha256(raw).hexdigest()=='42466a3cf936ed8c09bc9ed4e73f3211002964cdbebd521d5e301a7b41acd7d9'
cert=json.loads(raw)
try:
    import networkx as nx
except ImportError:
    nx=None

def verify_core(name,data):
    n=data['n']; rot=data['rot']
    assert len(rot)==n
    darts={(u,v) for u,ns in enumerate(rot) for v in ns}
    assert len(darts)==sum(map(len,rot))
    assert all(0<=v<n and u!=v and (v,u) in darts for u,v in darts)
    # Use the successor convention, the reverse orientation of the author's
    # predecessor convention. A rotation system yields an orientable cellular
    # embedding, so connectedness and Euler characteristic 2 prove sphere.
    succ={(u,v):(v,rot[v][(rot[v].index(u)+1)%len(rot[v])]) for u,v in darts}
    assert set(succ.values())==darts
    unseen=set(darts); faces=[]
    while unseen:
        start=min(unseen); cycle=[]; cur=start
        while cur in unseen:
            unseen.remove(cur); cycle.append(cur); cur=succ[cur]
        assert cur==start and len(cycle)==3
        assert len({u for u,v in cycle})==3
        faces.append(cycle)
    edges={tuple(sorted((u,v))) for u,v in darts}
    assert n-len(edges)+len(faces)==2
    visited={0}; queue=deque([0])
    while queue:
        u=queue.popleft()
        for v in rot[u]:
            if v not in visited: visited.add(v); queue.append(v)
    assert len(visited)==n
    print('CORE',name,'V,E,F',n,len(edges),len(faces),'hist',sorted(Counter(map(len,rot)).items()))
    return (n,edges)

def disjoint(*graphs):
    n=0; edges=set()
    for m,e in graphs:
        edges.update((a+n,b+n) for a,b in e); n+=m
    return n,edges

def deg(graph):
    n,e=graph; d=[0]*n
    for a,b in e:
        assert 0<=a<b<n
        d[a]+=1;d[b]+=1
    return d

def attach(g,d,nleaf):
    n,e=g; e=set(e); chosen=[i for i,v in enumerate(deg(g)) if v==d][:nleaf]
    assert len(chosen)==nleaf
    for j,u in enumerate(chosen): e.add((u,n+j))
    return n+nleaf,e

def check(g,d,k):
    n,e=g; ds=deg(g); assert n==d*k
    assert Counter(ds)==Counter({j:k for j in range(1,d+1)})
    witness={j:next((u,v) for u,v in sorted(e) if min(ds[u],ds[v])>=2 and j in (ds[u],ds[v])) for j in range(2,d+1)}
    if nx is not None:
        G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(e)
        assert nx.check_planarity(G)[0]
    print('GADGET',d,'V,E',n,len(e),'each',k,'nonleaf witnesses',[(j,ds[u],ds[v]) for j,(u,v) in witness.items()])
    return witness

cores={k:verify_core(k,v) for k,v in sorted(cert['cores'].items())}
k2=(2,{(0,1)});c3=(3,set(combinations(range(3),2)))
prism=(6,{(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),(0,3),(1,4),(2,5)})
octa=(6,set(combinations(range(6),2))-{(0,3),(1,4),(2,5)})
regular=[k2,c3,prism,octa,cores['ico']]
for d in range(2,6):
    g=disjoint(*(g for base,t in zip(regular[:d],[30,20,10,10,5]) for g in [base]*t))
    check(g,d,60)
g6=disjoint(*([k2]*30+[c3]*20+[prism]*10+[octa]*10+[cores['g6']]*2+[cores['ico']]*3))
check(g6,6,60)
g7=disjoint(*([attach(cores['g7'],5,12)]+[k2]*21+[c3]*18+[prism]*9+[octa]*9))
check(g7,7,54)
g9=disjoint(*([attach(cores['g9'],3,12)]+[k2]*6+[c3]*8))
check(g9,9,24)
removed=[tuple(sorted(e)) for e in cert['d8_deleted']]; assert len(removed)==len(set(removed))==54
assert set(removed)<=g9[1]
g8=(g9[0],g9[1]-set(removed));check(g8,8,27)
print('PASS independent sphere rotations, histograms, every nonleaf witness, all 54 deletions; independent NetworkX:',nx is not None)
