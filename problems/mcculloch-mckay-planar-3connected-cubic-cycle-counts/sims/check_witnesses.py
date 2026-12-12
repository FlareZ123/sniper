#!/usr/bin/env python3
"""Independent cycle-space and graph-structure witness verifier.
Usage: python check_witnesses.py counts-1182.txt
An edge subset is a simple cycle iff it is nonempty, 2-regular on
its support and connected. Every even edge subset is a unique XOR
of a spanning-tree fundamental cycle basis. No path-count recursion
from enumerate.cpp is used here.
"""
import sys,itertools

def verify(code):
    n=len(code)//3
    assert n>=4 and len(code)==3*n
    rot=[tuple(ord(c)-65 for c in code[3*i:3*i+3]) for i in range(n)]
    adj=[set(r) for r in rot]
    for i,ns in enumerate(adj):
        assert len(ns)==3 and i not in ns and all(0<=j<n and i in adj[j] for j in ns)
    def reach(start,removed):
        seen={start}; todo=[start]
        while todo:
            u=todo.pop()
            for v in adj[u]-seen-removed:
                seen.add(v); todo.append(v)
        return seen
    for k in range(3):
        for deleted in itertools.combinations(range(n),k):
            d=set(deleted); assert len(reach(next(i for i in range(n) if i not in d),d))==n-k
    darts={(u,v) for u,ns in enumerate(rot) for v in ns}; faces=0
    while darts:
        start=next(iter(darts)); u,v=start; faces+=1
        while True:
            darts.remove((u,v)); u,v=v,rot[v][(rot[v].index(u)+1)%3]
            if (u,v)==start:break
    assert n-3*n//2+faces==2
    edges=[(u,v) for u in range(n) for v in sorted(adj[u]) if u<v]
    index={e:i for i,e in enumerate(edges)}
    def ebit(u,v):return 1<<index[min(u,v),max(u,v)]
    paths={0:0}; todo=[0]; tree=0
    while todo:
        u=todo.pop()
        for v in adj[u]:
            if v not in paths:
                b=ebit(u,v);tree|=b;paths[v]=paths[u]^b;todo.append(v)
    basis=[paths[u]^paths[v]^(1<<i) for i,(u,v) in enumerate(edges) if not tree>>i&1]
    assert len(basis)==n//2+1
    cycle_masks=[0]
    for b in basis:cycle_masks += [m^b for m in cycle_masks]
    em=[sum(ebit(u,v) for v in ns) for u,ns in enumerate(adj)]
    count=0
    for m in cycle_masks[1:]:
        # In a cubic graph an even edge subset is a disjoint union of cycles.
        first=(m&-m).bit_length()-1
        seen={edges[first][0]}; todo=list(seen); traversed=0
        while todo:
            u=todo.pop(); bits=m&em[u]; traversed|=bits
            while bits:
                bit=bits&-bits;bits^=bit; a,b=edges[bit.bit_length()-1];v=a+b-u
                if v not in seen:seen.add(v);todo.append(v)
        if traversed==m:count+=1
    return count

witnesses=0;counts=0;missing=[]
for line in open(sys.argv[1]):
    v,num,*code=line.split();v=int(v);num=int(num);counts+=num
    if num:
        assert len(code)==1 and verify(code[0])==v,(v,code)
        witnesses+=1
    else:missing.append(v)
assert counts==14034 and witnesses==756 and len(missing)==426 and missing[-1]==1182
print(f'Independent witnesses PASS: {witnesses} graphs, {len(missing)} omitted counts, last {missing[-1]}; total census {counts}')
