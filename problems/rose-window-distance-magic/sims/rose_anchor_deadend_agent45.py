#!/usr/bin/env python3
"""Exact diagnostics for the two unbounded geometric obstruction families."""
from itertools import product
from math import gcd, lcm

def frames(u):
    a,b,c,d=u
    return ((2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d))

def shape(f):
    assert len(set(map(abs,f)))==4 and 0 not in f
    assert len({x%2 for x in f})==1
    D=max(map(abs,f))
    cells={((D+s*x)//2,i//2) for i,x in enumerate(f) for s in (-1,1)}
    assert len(cells)==8 and len({x for x,_ in cells})==8
    k0=next(k for x,k in cells if x==0)
    return frozenset((x,k^k0) for x,k in cells)

def place(s,anchor,orientation):
    return frozenset((x+anchor,k^orientation) for x,k in s)

def oddpart(n):
    while n%2==0: n//=2
    return n

def check_arithmetic(u,v):
    assert gcd(*u,*v)==1
    assert tuple(x%2 for x in u)==(0,0,1,0)
    assert tuple(x%2 for x in v)==(1,1,0,1)
    assert sum(x*x for x in u+v)%8==0
    J=lcm(*(oddpart(gcd(u[2],u[3],v[2],v[3],u[0]+e*u[1],v[0]+f*v[1])) for e,f in product((-1,1),repeat=2)))
    assert J==1
    F=frames(u)+frames(v)
    return F,[shape(f) for f in F]

def family_a(k,a):
    u=(6*k+4*a,10*k+6*a,6*k+3*a,2*k)
    v=(a,4*k+a,8*k+6*a,4*k+3*a)
    F,S=check_arithmetic(u,v)
    assert max(map(abs,sum(F,())))==24*k+13*a
    p=((4*k+3*a,16*k+9*a,4*k+2*a),(4*k+3*a,12*k+7*a,4*k+4*a),(12*k+7*a,16*k+9*a,12*k+7*a))
    for i,j in product(range(3),repeat=2):
        collision=place(S[i],0,0)&place(S[j+3],0,1)
        assert any(z==p[i][j] for z,_ in collision)
    return 9

def family_b(k):
    u=(6*k+4,10*k+4,6*k+1,2*k)
    v=(1,4*k+1,8*k+4,4*k+3)
    F,S=check_arithmetic(u,v)
    assert max(map(abs,sum(F,())))==24*k+9
    raw=(
        ((0,0),(4*k,0),(4*k+3,1),(8*k+4,1),(12*k+4,1),(16*k+5,1),(16*k+8,0),(20*k+8,0)),
        ((0,0),(4*k+1,1),(4*k+4,0),(8*k+4,1),(12*k+5,1),(16*k+5,0),(16*k+8,1),(20*k+9,0)),
        ((0,0),(8*k+1,1),(8*k+4,1),(12*k+4,0),(12*k+5,0),(16*k+5,1),(16*k+8,1),(24*k+9,0)),
        ((0,0),(4*k+1,0),(4*k+3,1),(8*k+3,1),(8*k+5,1),(12*k+5,1),(12*k+7,0),(16*k+8,0)),
        ((0,0),(4*k,1),(4*k+2,0),(8*k+3,1),(8*k+4,1),(12*k+5,0),(12*k+7,1),(16*k+7,0)),
        ((0,0),(4*k+2,1),(4*k+4,1),(8*k+4,0),(8*k+5,0),(12*k+5,1),(12*k+7,1),(16*k+9,0)))
    assert S==list(map(frozenset,raw))
    starts=[]
    for i,j in product(range(3),range(3,6)):
        A,B=place(S[i],0,0),place(S[j],0,1)
        if not A&B: starts.append((i,j,A|B))
    assert [(i,j) for i,j,_ in starts]==[(0,3),(2,4)]
    witnesses=(
        ((8*k+3,0),(8*k+4,1),(16*k+5,1),(8*k+3,0),(16*k+5,1),(12*k+4,1)),
        ((8*k+3,0),(8*k+4,1),(12*k+4,0),(8*k+3,0),(12*k+4,0),(8*k+4,0)))
    placements=0
    for z,(_,_,covered) in enumerate(starts):
        target=(4*k,1)
        assert (4*k,0) in covered and target not in covered
        candidates=set()
        for t,s in enumerate(S):
            for x,b in s:
                anchor=target[0]-x
                if anchor<0: continue
                e=target[1]^b
                cells=place(s,anchor,e)
                assert target in cells and cells&covered
                candidates.add((t,anchor,e))
        assert candidates=={(t,4*k,1) for t in range(6)}|{(0,0,1),(4,0,0)}
        for t,p in enumerate(witnesses[z]):
            assert p in covered and p in place(S[t],4*k,1)
        placements+=len(candidates)
    return 9,placements

def main():
    ca=cb=tests=placements=0
    for k in range(1,202,2):
        for a in range(1,102,2):
            if gcd(k,a)!=1: continue
            tests+=family_a(k,a);ca+=1
    for k in range(3,2004,2):
        t,p=family_b(k);tests+=t;placements+=p;cb+=1
    print(f'PASS: {ca} primitive A frame pairs, {cb} B frame pairs, {tests} mixed same-anchor tests, {placements} exact blocked-cell candidates')

if __name__=='__main__': main()
