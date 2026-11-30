#!/usr/bin/env python3
"""Exact supplementary replay of the fixed-seven-layer cyclic-cover theorem."""
from collections import deque
import json
import sympy as sp

E=((0,1),(0,3),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4),(3,5),(5,6))
NP={(1,5),(2,3),(2,5)}
NZ=NP|{(3,4),(3,5)}
Q=(-1,1,1,-1,2,-1,1)
R=(-1,1,-1,1,0,-1,1)
STATES=((0,0),(0,2),(0,-2),(1,1),(1,-1),(-1,1),(-1,-1))

def block(negative,z):
    a=sp.eye(7)
    for u,v in E:a[u,v]=a[v,u]=-1 if (u,v) in negative else 1
    a[0,3],a[3,0]=z,1/z
    return a

def graph(k,negative):
    vertices=[(v,e,j) for v in range(7) for e in range(2) for j in range(k)]
    index={x:i for i,x in enumerate(vertices)}
    adj=[set() for _ in vertices]
    for u,v in E:
        for e in range(2):
            for j in range(k):
                a=index[u,e,j]
                b=index[v,e^int((u,v) in negative),(j+int((u,v)==(0,3)))%k]
                assert a!=b and b not in adj[a]
                adj[a].add(b);adj[b].add(a)
    return vertices,index,adj

def connected(adj):
    seen={0};todo=deque([0])
    while todo:
        for w in adj[todo.popleft()]:
            if w not in seen:seen.add(w);todo.append(w)
    return len(seen)==len(adj)

def main():
    z=sp.Symbol('z',nonzero=True)
    matrices=[block(set(),z),block(NP,z),block(NZ,z)]
    expected=[z+1/z-2,2-z-1/z,6-z-1/z]
    for a,d in zip(matrices,expected):assert sp.factor(a.det()-d)==0
    m,p,s=[a.subs(z,1) for a in matrices]
    assert m.rank()==p.rank()==6 and s.det()==4
    assert m*sp.Matrix(Q)==sp.zeros(7,1)
    assert p*sp.Matrix(R)==sp.zeros(7,1)
    cases=[]
    for k in range(1,9):
        vp,ip,ap=graph(k,NP);vz,iz,az=graph(k,NZ)
        assert vp==vz and connected(ap) and connected(az)
        assert max(map(len,ap))==max(map(len,az))==5
        for adj in (ap,az):
            for u,vertex in enumerate(vp):
                counts=[0]*7
                for w in adj[u]:counts[vp[w][0]]+=1
                assert counts==[int((min(vertex[0],v),max(vertex[0],v)) in E) for v in range(7)]
            for u,(v,e,j) in enumerate(vp):
                assert {ip[vp[w][0],vp[w][1]^1,vp[w][2]] for w in adj[u]}==adj[ip[v,e^1,j]]
                assert {ip[vp[w][0],vp[w][1],(vp[w][2]+1)%k] for w in adj[u]}==adj[ip[v,e,(j+1)%k]]
        weights=[]
        for lam,mu in STATES:
            f=[(lam*Q[v]+(-1)**e*mu*R[v])//2 for v,e,j in vp]
            assert all(x in (-1,0,1) for x in f)
            assert all(f[u]+sum(f[w] for w in ap[u])==0 for u in range(len(f)))
            weights.append(sum(f))
        assert sorted(weights)==[-2*k,-2*k,0,0,0,2*k,2*k]
        if k<=4:
            dims=[]
            for adj in (ap,az):
                a=sp.eye(len(adj))
                for u,neighbors in enumerate(adj):
                    for w in neighbors:a[u,w]=1
                dims.append(len(adj)-a.rank())
            assert dims==[2,1]
        cases.append({'k':k,'vertices':14*k,'maximum_degree':5,'positive_weights':sorted(weights),
                      'quotient_integer_count':2*k+1})
    print(json.dumps({'all_exact_checks_passed':True,'determinants':[str(sp.factor(x)) for x in expected],
                      'cases':cases},indent=2))

if __name__=='__main__':main()
