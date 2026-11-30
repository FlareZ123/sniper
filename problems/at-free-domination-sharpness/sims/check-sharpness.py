#!/usr/bin/env python3
"""Construct/check sharp (2r+1) examples, r>=2, for AT-free graphs."""
from itertools import combinations

def graph(r,clone=2):
    assert r>=2 and clone>=1
    p=2*r-3;n=p;edges=[(i,i+1) for i in range(p-1)];z=r-2
    for s in range(p):
        W=list(range(n,n+clone));n+=clone
        edges.extend((s,w) for w in W);edges.extend(combinations(W,2))
    ports=[]
    for s in (0,p-1):
        a,b=n,n+1;n+=2;edges.extend(((s,a),(s,b)));ports.extend((a,b))
        A=[];B=[]
        for group,port in ((A,a),(B,b)):
            for _ in range(2):
                C=list(range(n,n+clone));n+=clone;group.extend(C)
                edges.extend((port,c) for c in C);edges.extend(combinations(C,2))
        edges.extend((u,v) for u in A for v in B)
    N=[1<<u for u in range(n)]
    for u,v in edges:N[u]|=1<<v;N[v]|=1<<u
    return n,edges,N,z,tuple(range(p))+tuple(ports)

def component(N,s,allowed):
    reached=0;front=(1<<s)&allowed
    while front:
        reached|=front;new=0
        while front:
            bit=front&-front;front-=bit;new|=N[bit.bit_length()-1]
        front=new&allowed&~reached
    return reached

def union(N,S):
    u=0
    for s in S:u|=N[s]
    return u

def test(r,clone,exhaustive=False):
    n,E,N,z,D=graph(r,clone);U=(1<<n)-1
    ball=1<<z
    for _ in range(r):ball=union(N,(v for v in range(n) if ball>>v&1))
    assert ball==U
    independent=0
    for a,b,c in combinations(range(n),3):
        if N[a]>>b&1 or N[a]>>c&1 or N[b]>>c&1:continue
        independent+=1
        assert not all(component(N,s,U&~N[t])>>v&1 for s,v,t in ((a,b,c),(b,c,a),(c,a,b))), (r,clone,a,b,c)
    assert len(D)==2*r+1 and union(N,D)==U
    if exhaustive:
        for k in range(len(D)):
            for S in combinations(range(n),k):
                R=U&~union(N,S)
                assert R
                if clone>=2: assert any(R>>u&1 and R>>v&1 for u,v in E),(k,S)
    print(f'r={r}, clone={clone}: n={n}, m={len(E)}, independent triples={independent}, AT-free, dominating witness size={len(D)}, center={z}, exhaustive lower={exhaustive}')

if __name__=='__main__':
    for clone in (1,2):
        test(2,clone,True)
        for r in range(3,10):test(r,clone)
