#!/usr/bin/env python3
"""Exact replay of modular-prefix sparse seed; no interval witness claimed."""
from collections import Counter
from math import gcd

def frames(u):
    a,b,c,d=u
    return [(2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d)]

def labels(f,C):
    a,b,c,d=f
    return [C+a,C-a,C+b,C-b,-C+c,-C-c,-C+d,-C-d]

def prefix_q(u,q):
    p=Counter()
    for i,a in enumerate(u):
        e=1 if i<2 else -1
        p[a]+=e;p[-a]+=e
    running=Counter();H={}
    for n in range(min(p),max(p)+1):
        running[n%q]+=p[n]
        if abs(running[n%q])>1:return None
        if running[n%q]:H[n+(q-1)//2]=running[n%q]
    if any(running.values()):return None
    assert all(H.get(-n-1,0)==-v for n,v in H.items())
    return H

TABLE={
    -6:(5,7,9,11,13,15,17,37,39,41,43,45,47,49,51),
    -2:(5,15,17,47,49,51),
    0:(1,3,5,7,15,19,33,49,51,67),
    2:(7,17,19,49,51,53),
    4:(5,),
    6:(5,7,17,19,21,23,25,27,29,49,51,53,55,57,59,61,63),
    8:(7,),
}

def check(q):
    assert q>=11 and q%4==3
    u=(8*q,24*q,9*q,26*q);v=(1,3,q+1,6*q+3)
    fs=frames(u)+frames(v)
    assert gcd(*u,*v)==1
    assert sum(x*x for x in u+v)%8==0
    assert max(abs(x) for f in fs for x in f)==67*q
    assert all(len(set(map(abs,f)))==4 and all(f) for f in fs)
    pu,pv=prefix_q(u,q),prefix_q(v,q)
    assert pu is not None and pv is not None
    cs=[[q+2]+[(2*i+1)*q+6 for i in range(6)],[0],[0],[-17*q,-49*q,-51*q],[0],[0]]
    assert set(cs[0])=={2*n+1 for n,x in pv.items() if x==1}
    assert set(cs[3])=={2*n+1 for n,x in pu.items() if x==-1}
    assert [len(x) for x in cs]==[7,1,1,3,1,1]
    tiles=[labels(f,c) for f,cc in zip(fs,cs) for c in cc]
    ls=[x for t in tiles for x in t]
    assert len(ls)==len(set(ls))==112 and all(x%2 for x in ls)
    assert set(ls)==set(-x for x in ls)
    assert {x for x in ls if x>0}=={k*q+r for r,ks in TABLE.items() for k in ks}
    assert max(map(abs,ls))==67*q
    owners={x:i for i,t in enumerate(tiles) for x in t}
    connected={0};stack=[0]
    while stack:
        for x in tiles[stack.pop()]:
            j=owners[-x]
            if j not in connected:connected.add(j);stack.append(j)
    assert connected==set(range(7))|set(range(9,12))

if __name__=='__main__':
    for q in range(11,400,4):check(q)
    print('PASS 98 primitive all-odd modular-prefix sparse seeds')
