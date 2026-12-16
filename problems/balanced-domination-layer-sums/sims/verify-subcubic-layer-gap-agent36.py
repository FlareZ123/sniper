#!/usr/bin/env python3
"""Exact replay of degree-optimal bipartite layer-sum counterexamples.

Finite replay includes exhaustive ternary enumeration in an exact rational
kernel basis, including k=6 where extra real Fourier modes must be excluded.
"""
from collections import Counter,deque
from itertools import product,islice
import json,math
import numpy as np
import sympy as sp

E=((0,4),(0,5),(0,6),(1,4),(1,5),(1,6),(2,4),(2,5),(2,7),(3,6),(3,8),(3,9))
NP={(1,6)}
NZ={(1,5)}
Q=(1,1,-2,-1,0,0,-1,2,1,1)
R=(1,-1,0,-1,0,0,-1,0,1,1)

def block(negative,z):
    a=sp.eye(10)
    for u,v in E:a[u,v]=a[v,u]=-1 if (u,v) in negative else 1
    a[2,4],a[4,2]=z,1/z
    return a

def graph(k,negative):
    vertices=[(v,e,j) for v in range(10) for e in range(2) for j in range(k)]
    index={x:i for i,x in enumerate(vertices)}
    adj=[set() for _ in vertices]
    for u,v in E:
        for e in range(2):
            for j in range(k):
                a=index[u,e,j]
                b=index[v,e^int((u,v) in negative),(j+int((u,v)==(2,4)))%k]
                assert a!=b and b not in adj[a]
                adj[a].add(b);adj[b].add(a)
    return vertices,index,adj

def connected(adj):
    seen={0};todo=deque([0])
    while todo:
        for w in adj[todo.popleft()]:
            if w not in seen:seen.add(w);todo.append(w)
    return len(seen)==len(adj)

def all_ternary(adj):
    a=sp.eye(len(adj))
    for u,neighbors in enumerate(adj):
        for w in neighbors:a[u,w]=1
    cols=a.nullspace()
    basis=sp.Matrix.hstack(*cols)
    d=basis.cols
    # Each coefficient is itself a coordinate of the represented function.
    # Thus enumerating ternary coefficient choices is exhaustive.
    for j in range(d):
        assert any(all(basis[i,l]==int(l==j) for l in range(d)) for i in range(len(adj)))
    denominator=math.lcm(*[int(x.q) for x in basis])
    integral=np.array(basis*denominator,dtype=np.int64)
    assert max(np.sum(np.abs(integral),axis=1))<2**62
    words=product((-1,0,1),repeat=d)
    counts=Counter()
    while batch:=list(islice(words,1024)):
        values=np.array(batch,dtype=np.int64)@integral.T
        accepted=values[np.all((values==-denominator)|(values==0)|(values==denominator),axis=1)]
        for total in accepted.sum(axis=1):
            assert total%denominator==0
            counts[int(total//denominator)]+=1
    return d,dict(sorted(counts.items()))

def main():
    z=sp.Symbol('z',nonzero=True)
    unsigned,positive,zero=[block(n,z) for n in (set(),NP,NZ)]
    assert sp.factor(unsigned.det()-4*(z-1)**2/z)==0
    assert sp.factor(zero.det()+4)==0
    assert sp.factor(positive.det())==0
    assert unsigned.subs(z,1).rank()==positive.subs(z,1).rank()==9
    assert unsigned.subs(z,1)*sp.Matrix(Q)==sp.zeros(10,1)
    assert positive*sp.Matrix(R)==sp.zeros(10,1)
    cases=[]
    for k in (1,2,3,6):
        vp,ip,ap=graph(k,NP);vz,iz,az=graph(k,NZ)
        assert vp==vz and connected(ap) and connected(az)
        assert max(map(len,ap))==max(map(len,az))==3
        for adj in (ap,az):
            for u,vertex in enumerate(vp):
                counts=[0]*10
                for w in adj[u]:
                    assert (vertex[0]<4)!=(vp[w][0]<4)
                    counts[vp[w][0]]+=1
                assert counts==[int((min(vertex[0],v),max(vertex[0],v)) in E) for v in range(10)]
            for u,(v,e,j) in enumerate(vp):
                assert {ip[vp[w][0],vp[w][1]^1,vp[w][2]] for w in adj[u]}==adj[ip[v,e^1,j]]
                assert {ip[vp[w][0],vp[w][1],(vp[w][2]+1)%k] for w in adj[u]}==adj[ip[v,e,(j+1)%k]]
        dp,cp=all_ternary(ap);dz,cz=all_ternary(az)
        assert cp=={-2*k:2**k,0:3**k,2*k:2**k}
        assert dz==1 and cz=={0:1}
        cases.append({'k':k,'vertices':20*k,'maximum_degree':3,
                      'positive_nullity':dp,'positive_weight_counts':cp,'zero_weight_counts':cz})
    print(json.dumps({'all_exact_checks_passed':True,'symbolic_unsigned_determinant':'4*(z-1)^2/z',
                      'symbolic_zero_signed_determinant':-4,'cases':cases},indent=2))

if __name__=='__main__':main()
