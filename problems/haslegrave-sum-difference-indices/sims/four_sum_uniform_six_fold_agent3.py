#!/usr/bin/env python3
"""Explicit 6-direction fold of both formal 4-sum parity classes."""
from itertools import product

P=((0,3,6),(5,4,2))
C=(-2,1,-1)

def rail(a,l):
    if l==0:return C[a]
    return 7*(abs(l)-1)+P[l<0][a]

def triangle_rail(a,l):
    if l>=0:return 7*l+a
    return 7*(-l-1)+a+2

def fold(v):
    x,y,z=v
    assert x%2==1 and z%2==0
    s=1 if x>0 else -1
    i=(abs(x)-1)//2
    n=i+(s<0)
    Y,Z=s*y,s*z
    mm=Y+Z+2*n
    k=Z//2
    if y%2:
        t=n-(mm+1)//2
        l=2*k+t
        j=(abs(mm)-1)//2
        g=triangle_rail(int(mm>0),l)
    else:
        m=mm//2
        t=n-m
        l=2*k+t
        j=max(abs(m)-1,0)
        a=(m>0)-(m<0)+1
        g=rail(a,l)
    return(g,i,j)

STEPS={(1,0,0),(2,0,0),(3,0,0),(7,0,0),(0,1,0),(0,0,1)}
REFL=[(0,0,0),(2,0,0),(0,2,0),(0,0,2)]

def check(R=30):
    for parity in (0,1):
        V=product(range(-2*R+1,2*R,2),range(-2*R+parity,2*R+1,2),range(-2*R,2*R+1,2))
        seen=set();n=0;e=0
        for v in V:
            a=fold(v)
            assert a not in seen,(v,a)
            seen.add(a);n+=1
            for c in REFL:
                w=tuple(x-y for x,y in zip(c,v))
                if w==v:continue
                b=fold(w)
                delta=tuple(abs(x-y)for x,y in zip(a,b))
                assert delta in STEPS,(v,w,a,b,delta)
                e+=1
        print(f'PASS parity y={parity}: {n} distinct vertices; {e} oriented nonloop edges; radius {R}')

if __name__=='__main__':
    import sys
    check(int(sys.argv[1])if len(sys.argv)>1 else 30)
