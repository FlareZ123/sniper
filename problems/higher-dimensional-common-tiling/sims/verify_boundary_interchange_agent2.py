#!/usr/bin/env python3
"""Exact diagnostic for the boundary interchange theorem; no solver needed."""
from itertools import product
from verify_overlap_repair_agent14 import figure

def add(p,q):
    return tuple(a+b for a,b in zip(p,q))

def mul(k,p):
    return tuple(k*a for a in p)

def cyclic(S,v,m):
    rem=set(S); forward={}; inverse={}
    for p in sorted(S,key=lambda p: sum(a*b for a,b in zip(p,v))):
        if p not in rem:
            continue
        tile=[add(p,mul(j,v)) for j in range(m)]
        assert set(tile)<=rem
        rem.difference_update(tile)
        for a,b in zip(tile,tile[1:]+tile[:1]):
            forward[a]=b; inverse[b]=a
    assert not rem and len(forward)==len(S)==len(inverse)
    return forward,inverse

def verify(S,b,c,lengths=(2,2,2,2,2),k=1,l=1):
    steps=((1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1))
    perms=[cyclic(S,v,m) for v,m in zip(steps,lengths)]
    d=l*c-k*b
    assert 0<=d<lengths[1] and 0<k<min(lengths[0],lengths[3])
    assert 0<l<min(lengths[2],lengths[4])
    mn=min((p[0],p[2]) for p in S)
    U={p for p in S if (p[0],p[2])==mn}
    def ap(i,p,n):
        for _ in range(abs(n)):
            p=perms[i][n<0][p]
        return p
    low=high=first_low=first_high=0
    for p in U:
        q=add(p,(0,d,0))
        if q not in U:
            continue
        r=ap(0,ap(4,p,l),k)
        assert r==ap(3,ap(2,q,l),k)
        assert ap(3,r,-k)==ap(2,q,l)
        assert ap(0,r,-k)==ap(4,p,l)
        if add(p,(0,-k*b,0)) not in U:
            s=ap(0,p,k)
            fail1=r!=ap(4,s,l)
            fail2=ap(3,ap(4,s,l),-k)!=ap(4,ap(3,s,-k),l)
            assert fail1 or fail2
            low+=1;first_low+=fail1
        if add(q,(0,k*b,0)) not in U:
            t=ap(3,q,k)
            fail1=r!=ap(2,t,l)
            fail2=ap(0,ap(2,t,l),-k)!=ap(2,ap(0,t,-k),l)
            assert fail1 or fail2
            high+=1;first_high+=fail1
    assert low and high
    print(b,c,lengths,'mass',len(S),'boundary',len(U),'lower/upper',low,high,
          'first failures',first_low,first_high,'PASS')
    return low,high

def main():
    for b in (5,6,7):
        verify(figure(b),b,b+1)
    S=figure(6)
    for t in (2,3,4):
        F={(x,t*y+j,z) for x,y,z in S for j in range(t)}
        assert len(F)==t*len(S)
        verify(F,6*t,7*t,(2,2*t,2,2,2))
    for b in (2,3,4,5):
        T={(e-a,b*(e-f),d-f) for a,d,e,f in product((0,1,3,4),repeat=4)}-{(0,0,0)}
        assert len(T)==224
        for m in range(2,b+1):
            F={(x,y+j,z) for x,y,z in T for j in range(m)}
            assert len(F)==m*len(T)
            verify(F,b,b,(2,m,2,2,2))
    print("16 exact controls PASS")

if __name__=="__main__":
    main()
