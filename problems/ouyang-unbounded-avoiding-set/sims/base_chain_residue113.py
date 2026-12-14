#!/usr/bin/env python3
"""Tiny exact residue classification for the base chain {0,1,3}.

This verifies the smaller formula used to factor the new 27-residue table.
All graph edges and all potential inequalities are checked with integers.
"""
import itertools,json
from collections import deque
from pathlib import Path

S=(0,1,3);W=3;M=9;B=(2,1,3)
def legal(w):
    A=[i for i,c in enumerate(w) if c&1];D=[i for i,c in enumerate(w) if c&2]
    E=[(a,d)for a in A for d in D if a-d in S]
    return all(sum(x==a for x,d in E)<=1 for a in A) and all(sum(y==d for a,y in E)<=1 for d in D)

states=[w for w in itertools.product(range(4),repeat=W) if legal(w)]
edges={u:[(u[1:]+(c,),c,1-9*((c&1)+(c>>1)-1)) for c in range(4) if legal(u+(c,))] for u in states}
source=(B,0);dist={source:0};parent={};q=deque([source]);queued={source};updates=0
while q:
    u,r=q.popleft();queued.remove((u,r))
    for v,c,cost in edges[u]:
        z=(v,(r+1)%M);nd=dist[(u,r)]+cost
        if nd<dist.get(z,10**9):
            dist[z]=nd;parent[z]=((u,r),c);updates+=1
            assert updates<1000000
            if z not in queued:queued.add(z);q.append(z)
assert len(dist)==len(states)*M and dist[source]==0
for u in states:
    for r in range(M):
        for v,c,cost in edges[u]:assert dist[(v,(r+1)%M)]<=dist[(u,r)]+cost
penalties=[dist[(B,r)]for r in range(M)];assert penalties==[0,10,2,3,4,5,6,7,8]
walks=[]
zero=[2,1,2,2,1,1,2,1,3]
for r in range(M):
    cur=(B,r);word=[]
    while cur!=source:
        cur,c=parent[cur];word.append(c)
    word=word[::-1];d=sum((c&1)+(c>>1)-1 for c in word)
    assert len(word)-9*d==penalties[r] and d<=1
    current=B
    for c in word:assert legal(current+(c,));current=current[1:]+(c,)
    assert current==B
    positive=word+zero*(1-d);n=len(positive)
    A={i for i,c in enumerate(positive)if c&1};D={i for i,c in enumerate(positive)if c&2}
    assert len(A)+len(D)-n==1 and n==9+penalties[r]
    assert all(sum((a-s)%n in D for s in S)<=1 for a in A)
    assert all(sum((d+s)%n in A for s in S)<=1 for d in D)
    walks.append({'r':r,'penalty':penalties[r],'length':len(word),'surplus':d,'word':word})
obj={'status':'PASS','offsets':list(S),'width':W,'modulus':M,'state_count':len(states),
     'edge_count':sum(map(len,edges.values())),'integer_inequalities':sum(map(len,edges.values()))*M,
     'states':[list(u)for u in states],'potential':[[dist[(u,r)]for r in range(M)]for u in states],
     'penalties':penalties,'walks':walks}
Path(__file__).with_name('base_chain_residue113.json').write_text(json.dumps(obj,indent=2)+'\n')
print({k:v for k,v in obj.items() if k not in ('states','potential','walks')})
