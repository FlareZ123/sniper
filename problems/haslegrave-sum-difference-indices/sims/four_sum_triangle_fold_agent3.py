#!/usr/bin/env python3
"""Exact diagnostics for the formal 4-sum parity-weight-3 five-step fold."""
from itertools import product

def f0(k): return abs(4*k+1)
def f1(k):
    if k>=0: return 4*k+4
    if k==-1: return 0
    return -4*k-2

def f(t,k):
    assert t>=0
    return (f1 if t%2 else f0)(k+t//2)

def fold(v):
    x,y,z=v
    assert x%2==1 and y%2==1 and z%2==0
    s=1 if x>0 else -1
    i=(abs(x)-1)//2
    n=i+(s<0)
    Y,Z=s*y,s*z
    mm=Y+Z+2*n
    j=(abs(mm)-1)//2
    t=n-(mm+1)//2
    k=Z//2
    if mm<0:
        g=2*f(t,k)-1
    elif t>=0:
        g=2*f(t,k)
    else:
        g=2*(f(-t-1,-k)-1)
    return(g,i,j)

STEPS={(1,0,0),(2,0,0),(6,0,0),(0,1,0),(0,0,1)}
REFL=[(0,0,0),(2,0,0),(0,2,0),(0,0,2)]

def check(R=25):
    V=list(product(range(-2*R+1,2*R,2),range(-2*R+1,2*R,2),range(-2*R,2*R+1,2)))
    F={v:fold(v)for v in V}
    assert len(set(F.values()))==len(F)
    n=0
    for v,a in F.items():
        for c in REFL:
            w=tuple(x-y for x,y in zip(c,v))
            b=fold(w)
            delta=tuple(abs(x-y)for x,y in zip(a,b))
            assert delta in STEPS,(v,w,a,b,delta)
            n+=1
    print(f'PASS: {len(V)} distinct source vertices; {n} exact oriented edge checks; radius {R}')

if __name__=='__main__':
    import sys
    check(int(sys.argv[1])if len(sys.argv)>1 else 25)
