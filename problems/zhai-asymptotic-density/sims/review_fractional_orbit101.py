#!/usr/bin/env python3
"""Independent exact finite-grid replay for Agent 18's fractional orbit reduction.
All arithmetic is Fraction/integer. This is regression evidence, not the all-real proof.
"""
from fractions import Fraction as F
from math import gcd, lcm
from heapq import heappush, heappop
from itertools import product


def dijkstra(q, circumference, edges):
    n=q*circumference
    inf=10**100
    dist=[inf]*n
    dist[0]=0
    heap=[(0,0)]
    while heap:
        d,v=heappop(heap)
        if d!=dist[v]:
            continue
        layer,pos=divmod(v,circumference)
        for dl,dp,cost in edges:
            w=((layer+dl)%q)*circumference+(pos+dp)%circumference
            nd=d+cost
            if nd<dist[w]:
                dist[w]=nd
                heappush(heap,(nd,w))
    assert all(x<inf for x in dist)
    return dist


def circle_profile(L, phi, h):
    # Exact shortest path on a one-layer circle with forward travel and a
    # same-layer extra-cycle edge; integer units are 1/L.
    return dijkstra(1,L,[(0,1,1),(0,phi,h)])


def one_jump_bound(f,L):
    mean=F(sum(f),L*L)+F(1,2*L)
    diam=F(max(f)+1,L)
    assert diam>0 and 2*diam-mean>0
    # mean/diam <= 2-sqrt(2), expressed without radicals.
    assert (2*diam-mean)**2 >= 2*diam**2
    return mean,diam


def exact_case(q,m,p,a,phi,shift):
    assert gcd(p,m)==1 and 1<=m<=q+1 and a>0 and 0<=phi<1
    u=(phi+shift)/q
    L=lcm(a.denominator,u.denominator,phi.denominator)
    M=m*L
    aL=int(a*L); uL=int(u*L); phiL=int(phi*L); hL=q*aL
    f=circle_profile(L,phiL,hL)
    one_jump_bound(f,L)
    # Prefix anchors and exact integer distances to their preceding point.
    pref=[]
    for n in range(q):
        anchors={(j*p)%m for j in range(n+1)}
        pref.append([min((ell-j)%m for j in anchors) for ell in range(m)])
    # Full product-group shortest paths, independently from the formula.
    dist=dijkstra(q,M,[(0,1,1),(1,uL,aL),(1,uL+p*L,aL)])
    # Exact formula (1) at every grid point; all possible extra cycles are
    # compressed into the separately solved one-circle profile f.
    for n,ell,s in product(range(q),range(m),range(L)):
        pos=(n*uL+ell*L+s)%M
        b=hL+f[(s-phiL)%L]
        predicted=n*aL+min(s+pref[n][ell]*L,b)
        assert dist[n*M+pos]==predicted, (q,m,p,a,phi,shift,n,ell,s,dist[n*M+pos],predicted)
    mu=F(sum(dist),q*M*L)+F(1,2*L)
    D=F(max(dist)+1,L)
    ratio=mu/D
    if q==1:
        assert (2-ratio)**2>=2 and 2-ratio>0
    elif q==2 and m==2:
        assert (3-2*ratio)**2>=3 and 3-2*ratio>0
    elif q>=2:
        R=F(2,3)-F(1,6*q*q)
        assert ratio<=R, (q,m,p,a,phi,shift,ratio,R)
        if ratio==R:
            assert q>=3 and m==q and a==1 and p%m in (1,m-1)
    return q*M*m


def main():
    # Dense exact boundary grid for q<=7, all admissible orders and primitive
    # generators; includes phi=0, cap transitions, and common-phase shifts.
    cases=states=0
    phis=[F(0),F(1,4),F(1,3),F(1,2),F(2,3),F(3,4)]
    for q in range(1,8):
        for m in range(1,q+2):
            ps=[p for p in range(m) if gcd(p,m)==1]
            if m==1: ps=[0]
            for p,phi in product(ps,phis):
                costs={F(1,4*q),F(1,2*q),F(1,q),F(max(1,m-1),q),F(m,q),F(m+1,q)}
                for a in sorted(costs):
                    for shift in {0,1,max(0,m*q-1)}:
                        states+=exact_case(q,m,p,a,phi,shift)
                        cases+=1
    print(f"PASS {cases} exact rational parameter cases; {states} grid states",flush=True)


if __name__=="__main__":
    main()
