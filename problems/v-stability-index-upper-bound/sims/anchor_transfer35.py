#!/usr/bin/env python3
"""Exact independent diagnostics for the anchored unit-private construction.
The manuscript is analytic; these tests are not an exhaustive proof for all m.
"""
from random import Random
import numpy as np


def data(m,a,b):
    assert 3<=a and 3<=b and a%2==b%2==1 and 2*max(a,b)<m
    d=2*m; r1=d-b-3; r2=d-a-3
    f=[(m+a*(s+1)+1)//d+int(s>=m-2) for s in range(m)]
    g=[(m+b*(t+1)+1)//d+int(t>=m-2) for t in range(m)]
    assert f[0]==g[0]==0
    assert all(f[s]-f[s-1] in (0,1) and g[s]-g[s-1] in (0,1) for s in range(1,m))
    U=[s for s in range(1,m) if f[s]==f[s-1]]+[m,m]
    V=[s for s in range(1,m) if g[s]==g[s-1]]+[m,m]
    nU,nV=len(U),len(V)
    assert 2*nU==2*m-a-1 and 2*nV==2*m-b-1
    r=np.array([2*T-1 for T in U+V]+[r1,r2],dtype=np.int64)
    q=np.array([int(T<m) for T in U+V]+[(b+1)//2,(a+1)//2],dtype=np.int64)
    u=np.array([2]*nU+[0]*nV+[1,a],dtype=np.int64)
    v=np.array([0]*nU+[2]*nV+[b,1],dtype=np.int64)
    assert u.sum()==v.sum()==d
    k=int(q.sum()+3); assert k==2*m-1
    return d,U,V,r,q,u,v,k


def check(m,a,b):
    d,U,V,r,q,u,v,k=data(m,a,b)
    s=np.arange(m,dtype=np.int64);t=s.copy()
    # Independently derive private cap counts from the threshold multiset.
    f=s-np.count_nonzero(s[:,None]>=np.array(U)[None,:],axis=1)
    g=t-np.count_nonzero(t[:,None]>=np.array(V)[None,:],axis=1)
    S=s[:,None];T=t[None,:]
    G=f[:,None]+g[None,:]+(r[-2]-S-b*T)//d+(r[-1]-a*S-T)//d
    assert G.max()==2 and np.all(G[-1,:]==2) and np.all(G[:,-1]==2)
    witnesses=[(T%m,m-1) for T in U]+[(m-1,T%m) for T in V]+[(m-2,m-1),(m-1,m-2)]
    x=d*q+r
    for i,(S,T) in enumerate(witnesses):
        cap=-((r-S*u-T*v)//d)
        assert np.all(cap<=q)
        assert int(S+T-cap.sum())==2 and int((r[i]-S*u[i]-T*v[i])%d)==d-1
        pure=q-cap;pure[i]+=1
        assert np.all(pure>=0) and int(S+T+pure.sum())==k
        prod=S*u+T*v+d*pure
        assert prod[i]==x[i]+1 and np.all(np.delete(prod,i)<=np.delete(x,i))
    # The two unaltered carry rows per direction bound all ordinary counts.
    assert U[-2:]==[m,m] and V[-2:]==[m,m]
    return int(r.sum()-3*d+1)


def compare(m,a,b,h1,h2):
    # Literal integer counts from the analytic comparison, not approximate floor sums.
    assert b-1<=h1<=m-b-2 and 0<=h2<=m-2*a-1
    s=np.arange(m,dtype=np.int64)
    A=a*s%(2*m);B=b*s%(2*m)
    z1=h1-b+1;z2=h2+a-1
    c=int(np.count_nonzero(A<=m-a-2))-int(np.count_nonzero((s<=h1)&(A<=h2)))
    e=int(np.count_nonzero(B<=m-b-2))-int(np.count_nonzero((s<=z2)&(B<=z1)))
    X=m-1-h1;Y=m-1-h2
    assert 2*(c+e-2)>X+Y-a-3,(m,a,b,h1,h2,c,e)


if __name__=='__main__':
    n=0
    for m in range(7,61):
        for a in range(3,(m-1)//2+1,2):
            for b in range(3,(m-1)//2+1,2):
                check(m,a,b);n+=1
    rng=Random(3502);nc=0
    for _ in range(1000):
        a=rng.randrange(3,20,2);b=rng.randrange(3,20,2)
        m=a*b*(a+b+8)+rng.randrange(100)
        h1=rng.randrange(b-1,m-b-1);h2=rng.randrange(m-2*a)
        compare(m,a,b,h1,h2);nc+=1
        compare(m,a,b,m-b-2,m-2*a-1);nc+=1
        compare(m,a,b,b-1,0);nc+=1
    print(f'PASS {n} complete anchor base grids and witnesses; {nc} exact integer comparison instances')
