#!/usr/bin/env python3
"""Exact real-parameter certificates for common-residue equal-cost circle metrics.

All arithmetic uses integers/Fraction. This is not a rational sample: the
Farey phase cells and affine winner cells cover the entire real domain of
the finite horizon, and every bilinear objective is maximized over its
closed polygon by testing endpoints and edge stationary points.
See im-results/real-parameter-polygons-agent100.md.
"""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
import argparse
import heapq

def lin(a, p):
    x,y=p
    return a[0]+a[1]*x+a[2]*y

def clip(poly, a):
    out=[]
    if not poly:
        return out
    for p,z in zip(poly,poly[1:]+poly[:1]):
        u,v=lin(a,p),lin(a,z)
        if u>=0:
            out.append(p)
        if u*v<0:
            t=u/(u-v)
            out.append(tuple(x+t*(w-x) for x,w in zip(p,z)))
    return out

def bilinear(a,p):
    x,y=p
    return lin(a,p)+a[3]*x*y

def extrema(poly,a):
    # A non-affine bilinear function has an indefinite Hessian, so cannot
    # maximize in the interior of a 2D polygon. Degenerate polygons are
    # also covered by their edges. Include every exact edge maximum.
    for p,z in zip(poly,poly[1:]+poly[:1]):
        yield bilinear(a,p),p
        x,y=p
        dx,dy=z[0]-x,z[1]-y
        b=a[1]*dx+a[2]*dy+a[3]*(x*dy+y*dx)
        c=a[3]*dx*dy
        if c<0:
            t=-b/(2*c)
            if 0<t<1:
                v=(x+t*dx,y+t*dy)
                yield bilinear(a,v),v

def dif(a,b):
    return tuple(x-y for x,y in zip(a,b))

def diameter_regions(base,D,prune=False):
    if prune:
        D=list(dict.fromkeys(D))
        D=[a for a in D if not any(
            b!=a and all(lin(dif(b,a),p)>=0 for p in base)
            and any(lin(dif(b,a),p)>0 for p in base) for b in D)]
    for a in D:
        poly=base
        for b in D:
            poly=clip(poly,dif(a,b))
            if not poly:
                break
        if poly:
            yield a,poly

def event_certificate(q,m,N,R):
    """Exact maximum of mu-R*D, restricted to first one-jump domination N0<=N.
    Normalize circumference m, phase difference p integer unit, total-cycle
    price h; t=h-phi, phi=fractional part of q*u, L=integer part modulo m.
    The finite cycle horizon is ceil((m-1)/q)+N-1.
    """
    K=(m-1+q-1)//q+N-1
    phis=sorted({F(j,i) for i in range(1,max(K,N)+1) for j in range(i+1)})
    best=None
    cases=polys=0
    for p in range(1,m//2+1):
        if gcd(p,m)!=1:
            continue
        for L in range(m):
            for ph0,ph1 in zip(phis,phis[1:]):
                ph=(ph0+ph1)/2
                d=max(F((j*ph).__floor__(),j) for j in range(1,N+1))
                breaks={-d,F(m)}
                layers=[]
                for n in range(q):
                    anchors=[]
                    for k in range(K+1):
                        for j in range(min(m-1,n+k*q)+1):
                            c=k*L+j*p
                            c-=m*((c+k*ph)/m).__floor__()
                            anchors.append((c,k))
                    anchors.sort(key=lambda a:a[0]+a[1]*ph)
                    assert len({c+k*ph for c,k in anchors})==len(anchors)
                    intervals=[]
                    for i,(c,k) in enumerate(anchors):
                        end=anchors[i+1] if i+1<len(anchors) else (anchors[0][0]+m,anchors[0][1])
                        by_slope={}
                        for j,(cc,kk) in enumerate(anchors):
                            b=-cc+(m if j>i else 0)
                            by_slope[kk]=min(by_slope.get(kk,b),b)
                        lines=[(b,kk) for kk,b in by_slope.items()]
                        # Keep only intersections on the lower envelope.
                        for (b1,k1),(b2,k2) in combinations(lines,2):
                            t=F(b2-b1,k1-k2)
                            if -d<t<m and all(b1+k1*t<=b+kk*t for b,kk in lines):
                                breaks.add(t)
                        intervals.append(((c,k),end,lines))
                    layers.append(intervals)
                breaks=sorted(breaks)
                for t0,t1 in zip(breaks,breaks[1:]):
                    t=(t0+t1)/2
                    base=clip([(t0,ph0),(t1,ph0),(t1,ph1),(t0,ph1)],(F(m),F(-1),F(-1)))
                    if not base:
                        continue
                    cases+=1
                    M=[F(0)]*4 # constant, t, phi, t*phi
                    D=[]
                    for n,intervals in enumerate(layers):
                        c0,k0=intervals[0][0]
                        # telescoping integral of z, and layer baseline
                        M[0]+=m*c0+F(m*m,2)
                        M[2]+=m*k0
                        M[1]+=F(m*n,q)
                        M[2]+=F(m*n,q)
                        for (c,k),(ce,ke),lines in intervals:
                            b,kw=min(lines,key=lambda a:a[0]+a[1]*t)
                            g0,g1=ce-c,ke-k
                            M[0]+=g0*b
                            M[1]+=g0*kw
                            M[2]+=g1*b
                            M[3]+=g1*kw
                            D.append((F(ce+b),F(n,q)+kw,F(n,q)+ke))
                    M=tuple(x/(q*m) for x in M)
                    for a,poly in diameter_regions(base,D,True):
                        polys+=1
                        obj=tuple(M[i]-R*a[i] for i in range(3))+(M[3],)
                        for value,xy in extrema(poly,obj):
                            if best is None or value>best[0]:
                                best=(value,p,L,xy,bilinear(M,xy),lin(a,xy))
    assert best is not None
    print("event",q,m,"N",N,"R",R,"cells",cases,"polygons",polys,
          "max",best[0],"witness",best[1:],flush=True)
    return best,cases,polys

def qmoment(pts,m):
    pts=sorted(pts)
    return sum(g*(g-1)//2 for g in
               [b-a for a,b in zip(pts,pts[1:]+[pts[0]+m])])

def cap_certificate(q,m):
    """Maximum of compensated mu upper minus Rq times relaxed D lower.
    p denotes the inverse step; use forward-only upper on the last two
    cap strips. Symmetry of the bounds permits r>=phi, where r={t}.
    """
    R=F(4*q*q-1,6*q*q)
    best=None
    polys=0
    for p in range(1,m//2+1):
        if gcd(p,m)!=1:
            continue
        H=[]; delta=[]
        pts=[0]
        last=m*(m-1)//2
        for j in range(1,m):
            H.append(max(b-a for a,b in zip(pts,pts[1:]+[m])))
            pts=sorted(pts+[j*p % m])
            new=qmoment(pts,m)
            delta.append(last-new)
            last=new
        inv=pow(p,-1,m)
        C0=sum(qmoment([j*inv % m for j in range(n+1)],m) for n in range(q))
        for k in range(m):
            z,o=F(0),F(1)
            base=clip([(z,z),(o,z),(o,o),(z,o)],(z,o,-o))
            base=clip(base,(F(m-k),-o,-o))
            D=[(1+F((q-1)*k,q),F(q-1,q),F(q-1,q))]
            for j in range(1,m):
                c=F(min(q-1,H[j-1]-2),q)
                if j<=k:
                    D.append((1+j+c*k,c,c))
                elif j==k+1:
                    D.append((1+k+c*k,1+c,c))
                else:
                    D.append((1+k+c*k,1+c,1+c))
            low=sum(j*delta[j-1] for j in range(1,k+1))
            high=sum(delta[k:])
            A=F(1,2)+F((q-1)*k,2*q)+F(low+k*high,q*m)
            B=F(q-1,2*q)+F(high,q*m)
            E=-F(delta[k],q*m) if k<m-1 else F(0)
            if k>=m-2:
                A=F(1,2)+F((q-1)*k,2*q)+F(C0,q*m)
                B=F(q-1,2*q); E=F(0)
            for a,poly in diameter_regions(base,D):
                polys+=1
                obj=(A-R*a[0],B-R*a[1],B-R*a[2],E)
                for value,xy in extrema(poly,obj):
                    if best is None or value>best[0]:
                        best=(value,p,k,xy,lin(a,xy))
    assert best is not None
    print("cap",q,m,"R",R,"polygons",polys,"max",best[0],"witness",best[1:],flush=True)
    return best,polys

def grid_witness(q,M,u,v,x):
    n=q*M
    dist=[10**9]*n
    dist[0]=0
    hp=[(0,0)]
    while hp:
        d,i=heapq.heappop(hp)
        if d!=dist[i]:
            continue
        z,k=divmod(i,M)
        for dq,dp,c in ((0,1,1),(1,u,x),(1,v,x)):
            j=((z+dq)%q)*M+(k+dp)%M
            nd=d+c
            if nd<dist[j]:
                dist[j]=nd
                heapq.heappush(hp,(nd,j))
    return sum(dist),max(dist)

def core():
    for q,m,N,R,ncells,npolys in [(1,3,7,F(5,8),343,614),
                                    (2,5,5,F(51,80),802,1600)]:
        best,cells,polys=event_certificate(q,m,N,R)
        assert best[0]==0 and cells==ncells and polys==npolys
    assert grid_witness(1,15,4,9,1)==(30,3)
    assert grid_witness(2,40,7,15,2)==(572,11)
    vals=[F(-5,81),F(-1,448),F(-3,50),F(-75911,552960),F(-8,49),F(-34621,230400)]
    counts=[14,56,60,85,82,205]
    for q,expected,count in zip(range(3,9),vals,counts):
        best,polys=cap_certificate(q,q+3)
        assert best[0]==expected and polys==count and expected<0
    print("CORE EXACT REAL-PARAMETER CERTIFICATES PASS",flush=True)

def extra(q,m):
    # N0>N implies (N0-1)/9+7/9-(3m-2)/(6q)>0.
    # This gives the analytic tail for R=2/3.
    N=max(2,(F(9*m-6,2*q)-7).__floor__()+1)
    best,_,_=event_certificate(q,m,N,F(2,3))
    assert best[0]<0
    print("EXTRA STRICT 2/3 CERTIFICATE PASS",q,m,flush=True)

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--extra",nargs=2,type=int,metavar=("Q","M"))
    args=parser.parse_args()
    if args.extra:
        extra(*args.extra)
    else:
        core()
