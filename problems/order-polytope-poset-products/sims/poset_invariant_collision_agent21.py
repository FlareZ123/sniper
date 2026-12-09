#!/usr/bin/env python3
"""Exact ideal transforms and small invariant-collision example."""
from math import comb
from crown_product_face_dp_agent21 import Frontier

def ideals(n,edges):
    pred=[0]*n
    for a,b in edges:
        assert 0<=a<b<n
        pred[b]|=1<<a
    I=[0]
    for i in range(n):I += [m|(1<<i) for m in I if m&pred[i]==pred[i]]
    return I

def hstar(n,I):
    id={m:i for i,m in enumerate(I)}
    steps=[[] for i in range(n)]
    for i,m in enumerate(I):
        s=m
        while s:
            b=s&-s;s-=b
            j=id.get(m-b)
            if j is not None:steps[b.bit_length()-1].append((j,i))
    f=[1]*len(I);L=[1]
    for t in range(n):
        for E in steps:
            for i,j in E:f[j]+=f[i]
        L.append(f[id[(1<<n)-1]])
    h=[sum((-1)**(k-j)*comb(n+1,k-j)*L[j] for j in range(k+1)) for k in range(n+1)]
    while len(h)>1 and h[-1]==0:h.pop()
    return tuple(h)

def fpoly(n,edges):
    D=Frontier()
    for a in range(n+2):D.introduce(a)
    D.edge(n,n+1,'S')
    for a,b in edges:D.edge(a,b)
    for a in set(range(n))-{b for a,b in edges}:D.edge(n,a)
    for a in set(range(n))-{a for a,b in edges}:D.edge(a,n+1)
    for a in range(n):D.forget(a)
    D.forget(n,True);D.forget(n+1,True)
    return tuple([1]+D.dp[()])

def product_ideals(n,I):return [a|(b<<n) for a in I for b in I if a&b==b]

if __name__=='__main__':
    for E in [[(0,1),(1,2),(1,3)],[(0,1),(0,2),(1,3),(2,3)]]:
        I=ideals(4,E)
        Ep=E+[(a+4,b+4) for a,b in E]+[(i,i+4) for i in range(4)]
        print('covers',E,'F',fpoly(4,E),'h*',hstar(4,I))
        print('product F',fpoly(8,Ep),'product h*',hstar(8,product_ideals(4,I)))
