#!/usr/bin/env python3
"""Exact asymmetric nested four-front skew schedules and kernel certificate."""
from skew_fourfront_agent5 import EDGES,trace
from itertools import product
import random

def graph(rs):
    edges=[]; specs=[]; n=0
    for i,(a,b) in enumerate(rs):
        keep=[x for x in range(13) if i==len(rs)-1 or x not in (2,12)]
        d={x:n+j for j,x in enumerate(keep)};n+=len(d)
        p=list(range(n,n+2*a));n+=2*a
        q=list(range(n,n+2*b));n+=2*b
        for x,y in EDGES:
            if x in d and y in d and (x,y) not in [(0,8),(3,4)]:edges.append((d[x],d[y],-2 if (x,y)==(0,1) else 1))
        for path in ([d[0]]+p+[d[8]],[d[3]]+q+[d[4]]):edges.extend((u,v,1) for u,v in zip(path,path[1:]))
        if specs: edges.append((specs[-1][0][3],d[7],1))
        specs.append((d,p,q))
    A=[0]*n
    for u,v,w in edges:A[u]|=1<<v;A[v]|=1<<u
    return A,specs,edges

def expected(specs):
    a=[];b=[]
    for i,(d,p,q) in enumerate(specs):
        a += [[d[x]] for x in (5,1,8)]+[[x] for x in p[::2][::-1]]+[[d[10]]]+[[x] for x in q[1::2][::-1]]+[[d[3]]]
        if i==len(specs)-1:a+=[[d[2],d[12]]]
        b.append([[x] for x in q[::2]]+[[d[4]],[d[0]]]+[[x] for x in p[1::2]]+[[d[x]] for x in (6,11,7)])
    return list(map(frozenset,a+[y for block in b[::-1] for y in block]))

def check(rs):
    A,specs,edges=graph(rs); m=len(rs);n=len(A)
    s=[d[9] for d,p,q in specs];f=[d[0] for d,p,q in specs]
    ss=trace(A,s);ff=trace(A,f)
    assert n==11*m+2+2*sum(a+b for a,b in rs)
    assert ss==expected(specs),(rs,ss,expected(specs))
    assert len(ss)==n-m-1
    assert len(ff)<=max(max(a+5,b+3) for a,b in rs),(rs,len(ff))
    for d,p,q in specs:
        z={d[0]:1,d[4]:-1,d[6]:-1,d[9]:-1,d[10]:1}
        z.update((v,1) for v in p[1::2]); z.update((v,-1) for v in q[::2])
        az=[0]*n
        for u,v,w in edges:az[u]+=w*z.get(v,0);az[v]-=w*z.get(u,0)
        assert not any(az),(rs,d,az)
    return n

if __name__=='__main__':
    count=0
    for m in range(1,5):
        for rs in product([(2,2),(2,5),(5,2),(5,5)],repeat=m):check(rs);count+=1
    rng=random.Random(20261202)
    for _ in range(75):
        rs=[(rng.randint(2,30),rng.randint(2,30)) for _ in range(rng.randint(1,12))];check(rs);count+=1
    print(f'{count} exact nested schedules and block-kernel certificates PASS')
    import math
    for n in range(400,200001):
        s=math.sqrt(n)/2
        m=min((i for i in range(max(1,math.floor(s)-4),math.ceil(s)+5) if (n-11*i-2)%2==0),key=lambda i:abs(i-s))
        total=(n-11*m-2)//2
        assert total>=4*m
        T=max(7,(n+5*m-2+4*m-1)//(4*m))
        assert total<=m*(2*T-8)
        assert m+T+1<=math.sqrt(n)+10/3
    print('all-order arithmetic 400..200000 PASS')
