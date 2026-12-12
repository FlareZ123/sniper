#!/usr/bin/env python3
"""Independent exact grid and modular-count checks; not a finite proof of theorem."""
from math import lcm
from random import Random
import numpy as np


def check(P,Q,a,b,scale=1):
    assert Q<=P<2*Q and 3<=a<P/2 and 3<=b<Q/2 and a%2==b%2==1
    d=2*lcm(P,Q)*scale; U=d//(2*P); V=d//(2*Q); M=d//2
    r1=d-1-2*U-b*V; r2=d-1-a*U-2*V
    s=np.arange(P,dtype=np.int64); t=np.arange(Q,dtype=np.int64)
    f=(P+a*(s+1)+V//U)//(2*P)+(s>=P-2)
    g=(Q+b*(t+1)+U//V)//(2*Q)+(t>=Q-2)
    assert f[0]==g[0]==0
    assert np.all((np.diff(f)>=0)&(np.diff(f)<=1))
    assert np.all((np.diff(g)>=0)&(np.diff(g)<=1))
    Tu=[i for i in range(1,P) if f[i]==f[i-1]]+[P,P]
    Tv=[i for i in range(1,Q) if g[i]==g[i-1]]+[Q,Q]
    nU,nV=len(Tu),len(Tv)
    assert 2*nU==2*P-a-1 and 2*nV==2*Q-b-1
    u=np.array([2*U]*nU+[0]*nV+[U,a*U],dtype=np.int64)
    v=np.array([0]*nU+[2*V]*nV+[b*V,V],dtype=np.int64)
    r=np.array([2*U*T-1 for T in Tu]+[2*V*T-1 for T in Tv]+[r1,r2],dtype=np.int64)
    q=np.array([int(T<P) for T in Tu]+[int(T<Q) for T in Tv]+[(b+1)//2,(a+1)//2],dtype=np.int64)
    assert u.sum()==v.sum()==d and np.all(r>=0) and np.all(r<d)
    assert np.all(-((r-(P-1)*u-(Q-1)*v)//d)<=q)
    # Independent cap computation, not reuse of f,g as computed above.
    f=s-np.count_nonzero(s[:,None]>=np.array(Tu)[None,:],axis=1)
    g=t-np.count_nonzero(t[:,None]>=np.array(Tv)[None,:],axis=1)
    G=f[:,None]+g[None,:]+(r1-U*s[:,None]-b*V*t[None,:])//d+(r2-a*U*s[:,None]-V*t[None,:])//d
    assert G.max()==2 and np.all(G[-1,:]==2) and np.all(G[:,-1]==2)
    k=int(q.sum()+3); assert k==P+Q-1
    witnesses=[(T%P,Q-1) for T in Tu]+[(P-1,T%Q) for T in Tv]+[(P-2,Q-1),(P-1,Q-2)]
    x=d*q+r
    for i,(S,T) in enumerate(witnesses):
        cap=-((r-S*u-T*v)//d)
        pure=q-cap; pure[i]+=1
        assert np.all(cap<=q) and S+T-cap.sum()==2
        assert np.all(pure>=0) and S+T+pure.sum()==k
        prod=S*u+T*v+d*pure
        assert prod[i]==x[i]+1 and np.all(np.delete(prod,i)<=np.delete(x,i))
    return int(r.sum()-3*d+1)


def compare(P,Q,a,b,h1,h2,U,V):
    M=P*U; assert M==Q*V
    z1=h1-b*V+U; z2=h2+a*U-V
    assert min(h1,h2,z1,z2)>=0
    assert h1+2*U<M and h2+2*a*U<M and z1+2*b*V<M and z2+2*V<M
    s=np.arange(P,dtype=np.int64); t=np.arange(Q,dtype=np.int64)
    R=a*s%(2*P); S=b*t%(2*Q)
    c=int(np.count_nonzero(R<=P-a-2))-int(np.count_nonzero((s<=h1//U)&(R<=h2//U)))
    e=int(np.count_nonzero(S<=Q-b-2))-int(np.count_nonzero((t<=z2//V)&(S<=z1//V)))
    X=M-U-h1; Y=M-a*U-h2
    delta=X+Y-U-V-2
    assert 2*U*(c-1)+2*V*(e-1)>delta,(P,Q,a,b,h1,h2,U,V,c,e)
    # Check the literal staircase bound vs. the anchor, independently of counts.
    f=R*0+(a*s)//(2*P)+1-((s<=h1//U)&(R<=h2//U)); f[-1]+=1
    g=S*0+(b*t)//(2*Q)+1-((t<=z2//V)&(S<=z1//V)); g[-1]+=1
    F=(P+a*(s+1)+V//U)//(2*P)+(s>=P-2)
    H=(Q+b*(t+1)+U//V)//(2*Q)+(t>=Q-2)
    assert (f-F).sum()>=c-1 and (g-H).sum()>=e-1
    assert 2*U*int((f-F).sum())+2*V*int((g-H).sum())>delta


if __name__=='__main__':
    n=0
    for Q in range(7,25):
        for P in range(Q,2*Q):
            for a in range(3,(P-1)//2+1,2):
                for b in range(3,(Q-1)//2+1,2):
                    check(P,Q,a,b); n+=1
    rng=Random(353501);nc=0
    for _ in range(400):
        a=rng.randrange(3,14,2);b=rng.randrange(3,14,2)
        Q=a*b*(a+b+9)+rng.randrange(10); P=rng.randrange(Q,2*Q)
        M=lcm(P,Q)*rng.randrange(1,6);U=M//P;V=M//Q
        hlo=b*V-U;hhi=M-b*V-U-1
        vlo=0;vhi=M-2*a*U-1
        for h1,h2 in [(rng.randrange(hlo,hhi+1),rng.randrange(vlo,vhi+1)),(hlo,vlo),(hhi,vhi),(hlo,vhi),(hhi,vlo)]:
            compare(P,Q,a,b,h1,h2,U,V);nc+=1
    print(f'PASS {n} complete unequal/adjacent anchor grids and products; {nc} weighted modular comparisons')
