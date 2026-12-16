#!/usr/bin/env python3
"""Exact replay of balanced-three-orbit-agent97.md (stdlib only).

All LP work was support discovery. This verifier uses only finite integer and
rational arithmetic; the proof supplies the invariant-span and cone bridges.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod

D = 4282902000
CERT = (
    ((-1,0,0,1,-1,0,0,1),2182382618),
    ((-2,0,0,3,-2,0,0,3),5391588),
    ((-1,-1,1,3,-1,-1,1,3),6078150),
    ((-1,-1,1,3,-1,0,1,2),12870000),
    ((-1,-1,1,3,-1,1,1,1),46296900),
    ((-1,-1,3,3,-1,-1,3,3),487500),
    ((-1,0,0,3,0,0,1,1),33277725),
    ((0,0,0,2,0,0,1,1),1180717200),
    ((0,0,1,1,0,0,1,1),1250066883),
    ((-1,0,1,3,-1,0,1,3),8273200),
    ((0,0,2,3,0,0,2,3),6270648),
    ((2,2,2,3,2,2,2,3),11700),
)


def e(x,k):
    return sum(prod(t) for t in combinations(x,k))


def vec(z):
    x,y=z[:4],z[4:]
    s=sum(x)
    a,b,c,d,f=e(x,2),e(y,2),e(x,3),e(x,4),e(y,4)
    assert s==sum(y) and c==e(y,3)
    return (c*c,a*f+b*d,a*d+b*f,a*a*b+b*b*a,a**3+b**3,
            s*(a+b)*c,s*s*(d+f),s*s*a*b,s*s*(a*a+b*b),
            s**3*c,s**4*(a+b),s**6)


def mixed(v,u):
    # [t^2] from the even part of a degree <=6 polynomial:
    # f_even(k)-f(0)=c2*k^2+c4*k^4+c6*k^6, k=1,2,3.
    a=vec(v)
    out=[F(0)]*12
    for k,c in enumerate((F(3,2),F(-3,20),F(1,90)),1):
        p=vec(tuple(x+k*y for x,y in zip(v,u)))
        m=vec(tuple(x-k*y for x,y in zip(v,u)))
        for i in range(12):
            out[i]+=c*F(p[i]+m[i]-2*a[i],2)
    return out


def target(V,U):
    out=[F(0)]*12
    for v in V:
        for u in U:
            for i,c in enumerate(mixed(v,u)):
                out[i]+=c
    return tuple(c/F(15*len(V)*len(U)) for c in out)


def rank(a):
    a=[list(map(F,r)) for r in a]
    i=0
    for j in range(len(a[0])):
        p=next((k for k in range(i,len(a)) if a[k][j]),None)
        if p is None: continue
        a[i],a[p]=a[p],a[i]
        v=a[i][j];a[i]=[x/v for x in a[i]]
        for k in range(i+1,len(a)):
            v=a[k][j];a[k]=[x-v*y for x,y in zip(a[k],a[i])]
        i+=1
        if i==len(a): break
    return i


def check():
    grid=[tuple(2*int(k==i) for k in range(4))+
          tuple(2*int(k==j) for k in range(4))
          for i in range(4) for j in range(4)]
    B=[x for x in product((-1,1),repeat=4) if sum(x)==0]
    zero=[x+y for x in B if x[0]==1 for y in B]
    assert len(grid)==16 and len(zero)==18
    T11=target(grid,grid)
    T12=target(grid,zero)
    T21=target(zero,grid)
    T22=target(zero,zero)
    assert tuple(15*x for x in T11)==(0,0,0,0,0,0,0,36,96,0,384,960)
    assert tuple(15*x for x in T12)==(0,0,0,0,0,0,0,0,32,-16,-64,0)
    assert tuple(15*x for x in T21)==(4,0,-8,-16,-48,16,8,16,32,0,0,0)
    assert tuple(45*x for x in T22)==(0,-20,-52,-208,-336,0,0,0,0,0,0,0)
    B1=[a+F(3,8)*(b+c) for a,b,c in zip(T11,T12,T21)]
    assert tuple(10*x for x in B1)==(1,0,-2,-4,-12,4,2,28,80,-4,240,640)
    assert all(w>0 for _,w in CERT)
    cols=[vec(z) for z,_ in CERT]
    assert rank(cols)==12
    assert all(sum(w*c[i] for (_,w),c in zip(CERT,cols))==D*B1[i] for i in range(12))
    # Reserve on the 3-by-3 signed-pair class in normalized orthogonal coordinates.
    # Normalized third moments after multiplying q2 A2 by 15 and subtracting
    # (7/9) S2. All exponent triples include repetitions.
    edges=[tuple(int(k in (i,j)) for k in range(6))
           for i in range(3) for j in range(3,6)]
    def crossing(i,j):return (i<3)!=(j<3)
    for i,j,k in combinations(range(6),3):
        target3=F(sum(crossing(a,b) for a,b in ((i,j),(i,k),(j,k))),27)
        got=sum(F((e[i]+f[i])*(e[j]+f[j])*(e[k]+f[k]),81)
                for e,f in combinations(edges,2))
        assert got==target3
    for i in range(6):
        got=sum(F((e[i]+f[i])**3,81) for e,f in combinations(edges,2))+F(8,9)
        assert got==F(38,27)
        for j in range(6):
            if i==j: continue
            got=sum(F((e[i]+f[i])**2*(e[j]+f[j]),81)
                    for e,f in combinations(edges,2))
            assert got==(F(20,81) if crossing(i,j) else F(1,9))
    assert F(16)/(1+F(7,9))==9
    assert 7+9==16 and 1+9<16
    print('PASS: 48 target entries, 12 strictly positive independent orbit masses,')
    print('12 Bernstein-control equations, all 56 energy moment types, and costs 7+9=16.')


if __name__=='__main__':
    check()
