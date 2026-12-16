#!/usr/bin/env python3
"""Exact bounded mixed-count oracle for the torsion family (no floating point)."""
from itertools import product
import sys


def capacity(d, u, v, a):
    best = -1
    for s, t in product(range(d), repeat=2):
        rem = [x-s*y-t*z for x,y,z in zip(a,u,v)]
        if min(rem) >= 0:
            best = max(best, s+t+sum(x//d for x in rem))
    return best


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def check(j, exhaustive):
    ell = 2*j+1
    d,m = 3*ell+2,(3*ell+1)//2
    u,v = (1,m,m),(m,1,m)
    a = (2*m*ell,2*m*ell,2*m*(ell+1))
    e = [(1,0,0),(0,1,0),(0,0,1)]
    pure = [tuple(d*x for x in b) for b in e]
    h = [(0,2*ell+2),(2*ell+2,0),(ell+2,ell+2)]
    assert len({((s+m*t)%d,(m*s+t)%d) for s,t in product(range(d),repeat=2)}) == d*d
    shifts = product(range(ell),repeat=2) if exhaustive else [(0,0),(ell-1,ell-1)]
    for s,t in shifts:
        w = tuple(x+s*y+t*z for x,y,z in zip(a,u,v))
        k = 3*ell+s+t
        assert sum(w)==d*k+1
        assert capacity(d,u,v,w)==k-1
        assert all(capacity(d,u,v,add(w,b))==k for b in e)
        assert all(capacity(d,u,v,add(w,b))>=k+1 for b in pure)
        for i,(p,q) in enumerate(h):
            target = [(p+s)*y+(q+t)*z for y,z in zip(u,v)]
            assert target[i]==w[i]+d-1
            assert all(target[z]<=w[z] for z in range(3) if z!=i)
            assert all((w[z]-target[z]-(z==i))%d==0 for z in range(3))
    w = tuple(x+(ell-1)*(y+z) for x,y,z in zip(a,u,v))
    k = 5*ell-2
    assert all(capacity(d,u,v,add(w,b))>=k+1 for b in [u,v])
    print(f'd={d} k_top={k} R={2*d-2} shift_check={"all" if exhaustive else "endpoints"}',flush=True)


if __name__ == '__main__':
    for j in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9):
        check(j,j<=4)
