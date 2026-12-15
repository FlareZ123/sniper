#!/usr/bin/env python3
"""Independent exact audit of Agent 142's inactive finite-orbit certificate.

This deliberately reconstructs inverse-orbit gaps and the original finite metric
without calling Agent 142's coefficient or metric checkers.
"""
from fractions import Fraction as F
from math import gcd, ceil
from random import Random

from zhai_feedback142_v2 import gap_enclose, cuts, geom

def actual_gaps(j, u):
    pts = sorted({(i*u) % 1 for i in range(j)})
    return sorted([b-a for a,b in zip(pts, pts[1:]+[pts[0]+1])], reverse=True)

def check_gap_enclosures():
    checked = 0
    for j in range(2, 18):
        cs = cuts(j)
        for u in cs:
            upper, lower = gap_enclose(j, u, u)
            actual = actual_gaps(j, u)
            assert all(x <= y for x,y in zip(actual, upper)), (j,u,actual,upper)
            assert lower <= actual[0], (j,u,lower,actual[0])
            checked += 1
        for l,r in zip(cs,cs[1:]):
            upper, lower = gap_enclose(j,l,r)
            for k in range(1,10):
                u = l + (r-l)*F(k,10)
                actual = actual_gaps(j,u)
                assert all(x <= y for x,y in zip(actual,upper)), (j,l,r,u,actual,upper)
                assert lower <= actual[0], (j,l,r,u,lower,actual[0])
                checked += 1
    print("PASS independent Farey gap enclosures", checked)

def direct_coefficients(q,m,p,K):
    v = pow(p,-1,m)
    u = F(min(v,m-v),m)
    rho,e = F(m,q),F(1,q)
    hs=[F(0),rho]; bs=[F(0)]; ts=[F(0)]; ss=[F(0)]
    for j in range(1,K+1):
        gaps=actual_gaps(j,u)
        hs.append(rho*max(gaps))
        b=sum(sum(max(F(0),m*g-1-n) for n in range(q)) for g in gaps)/(q*m)
        t=sum((max(F(0),m*g-q-1)*(max(F(0),m*g-q-1)+1))/(2*q*m) for g in gaps)
        s=sum(max(F(0),m*g-q-1) for g in gaps)/m
        bs.append(b);ts.append(t);ss.append(s)
    box=((rho,rho),(u,u),(e,e))
    G=geom(box,K)
    assert G is not None
    assert G[6:]==(hs,bs,ts,ss), (q,m,p,G[6:],(hs,bs,ts,ss))
    return 1

def check_exact_coefficients():
    count=0
    for q in range(25,41):
        for m in range(q+2,min(2*q+1,q+14)+1):
            for p in range(1,m):
                if gcd(p,m)==1:
                    count += direct_coefficients(q,m,p,17)
    print("PASS independent exact coefficient reconstruction",count)

def distance_row(p,N,m):
    anchors={i*p % m for i in range(N+1)}
    return [min((ell-a) % m for a in anchors) for ell in range(m)]

def direct_metric(q,m,p,z,h,phi):
    ds=[distance_row(p,N,m) for N in range(2*q)]
    points=sorted({F(0),F(1),phi,(2*phi)%1})
    mu=F(0); diameter=F(0); a=h/q
    for l,r in zip(points,points[1:]):
        s=(l+r)/2
        c1=ceil(phi-s); c2=ceil(2*phi-s)
        I1=h-phi+c1; I2=2*(h-phi)+c2
        for n in range(q):
            for ell in range(m):
                w=min(ds[n][ell],
                      I1+ds[n+q][(ell-z-c1)%m],
                      I2)
                mu+=(r-l)*(n*a+s+w)
                diameter=max(diameter,n*a+r+w)
    return mu/(q*m),diameter

def check_original_metric():
    rng=Random(39017); count=0
    for _ in range(160):
        q=rng.randrange(25,41)
        m=rng.randrange(q+2,2*q+2)
        ps=[p for p in range(1,m) if gcd(p,m)==1]
        p=rng.choice(ps); z=rng.randrange(m)
        h=F(rng.randrange(13,161),10)
        phi=F(rng.randrange(8),8)
        mu,D=direct_metric(q,m,p,z,h,phi)
        R=F(2,3)-F(1,6*q*q)
        assert mu <= R*D, (q,m,p,z,h,phi,mu,D,R)
        count+=1
    print("PASS direct full-metric inequality",count)

if __name__=="__main__":
    check_gap_enclosures()
    check_exact_coefficients()
    check_original_metric()
