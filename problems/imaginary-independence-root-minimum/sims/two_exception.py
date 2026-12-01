#!/usr/bin/env python3
"""Two marked vertices: summed one-mark and exact pair intersection profiles."""
import importlib.util, pathlib
P=pathlib.Path(__file__).with_name('golden-ratio-marked-two-clique-agent37.py')
spec=importlib.util.spec_from_file_location('base',P); B=importlib.util.module_from_spec(spec);spec.loader.exec_module(B)
from functools import lru_cache
from itertools import product
from math import gcd, floor
import numpy as np
from scipy.spatial import ConvexHull
from scipy.optimize import linprog
from scipy.sparse import hstack
import time,sys
C=B.C;lin=B.lin;constant=B.constant;Sys=B.Sys;turan=B.turan;kk=B.kk;colored_caps=B.colored_caps

def multi_profile(S,name,p,q,cap,L):
    """Sum of L two-clique incidence profiles with variable part sizes <=p,q."""
    @lru_cache(None)
    def X(s,k):
        if s<0 or s>q or k<0 or k>p or s+k>cap:return {}
        return S.var((name,s,k))
    @lru_cache(None)
    def F(s,j):return lin(*[(C(k,j),X(s,k)) for k in range(p+1)])
    @lru_cache(None)
    def Y(j,l):
        if j<0 or j>p or l<0 or l>q:return {}
        return lin(*[((-1)**(s-l)*C(s,l),F(s,j)) for s in range(l,q+1)])
    S.eq(F(0,0),L)
    for s in range(q+1):
        for k in range(p+1):
            v=X(s,k)
            if v:S.add(v,L*C(q,s))
    for j in range(p+1):
        for l in range(q+1):
            v=Y(j,l);S.add(lin((-1,v)))
            if j+l>cap:S.eq(v)
    def shape(Z,p,q):
        @lru_cache(None)
        def T(s,k):return lin(*[(1,Z(s,l)) for l in range(k,p+1)])
        for s in range(1,q+1):
            for k in range(1,p+1):
                S.add(lin((s,T(s,k)),(-(q-s+1),T(s-1,k))))
                S.add(lin((s,T(s,k)),(-C(q-1,s-1),T(1,k))))
                d=(k+(s-1)*p+s-1)//s
                if d<=p and s>=2:
                    # Sum of L convex binomial lower bounds, minimizing at
                    # equalized integer degrees. Its discrete slope is C(floor(x/L),s-1).
                    def low(x):
                        u,v=divmod(x,L);return (L-v)*C(u,s)+v*C(u+1,s)
                    for u in range(L*q):
                        z=low(u+1)-low(u);S.add(lin((z,T(1,d)),(-1,T(s,k))),z*u-low(u))
                if s>=3:
                    d=((k-1)*(s-1)+p)//s+1
                    if d<=p:S.add(lin((-1,T(s,k)),(q-s+1,T(s-1,d)),(1,T(s,0)),(-(q-s+1),T(s-1,0))))
        # Unions of disjoint labelled copies are hereditary; ordinary KK applies.
        for s in range(1,q):
            for k in range(1,p+1):S.rule(T(s,k),T(s+1,k),lambda z,s=s:kk(s,z),0,L*C(q,s))
        # Explicit total subset counts for a component of variable size are
        # recovered from transposed size histogram, so no additional total guess.
        return T
    T=shape(X,p,q);U=shape(Y,q,p)
    return X,F,Y,T,U

@lru_cache(None)
def local_points(q,cap,e):
    """All local clique vectors of a clique plus at most two vertices."""
    pts=set()
    for l in range(min(q,cap)+1):
        # no marks
        pts.add(tuple(C(l,s) for s in range(cap+1)))
        # one mark
        for h in range(min(l,cap-1)+1):
            pts.add(tuple(C(l,s)+C(h,s-1) for s in range(cap+1)))
        # two marks, possibly adjacent; intersection count constrained exactly
        for h1 in range(min(l,cap-1)+1):
            for h2 in range(h1,min(l,cap-1)+1):
                for h12 in range(max(0,h1+h2-l),min(h1,h2,cap-2 if e else l)+1):
                    pts.add(tuple(C(l,s)+C(h1,s-1)+C(h2,s-1)+e*C(h12,s-2) for s in range(cap+1)))
    return tuple(sorted(pts))

@lru_cache(None)
def local_hull(q,cap,e,s):
    pts=sorted({(p[1],p[2],p[s]) for p in local_points(q,cap,e)})
    if len(pts)<4 or np.linalg.matrix_rank(np.asarray(pts,float)-pts[0])<3:return []
    ch=ConvexHull(np.asarray(pts,float));out=set()
    for tri in ch.simplices:
        a,b,c=(pts[i]for i in tri);n=B.cross(tuple(b[i]-a[i]for i in range(3)),tuple(c[i]-a[i]for i in range(3)))
        if not any(n):continue
        d=sum(x*y for x,y in zip(n,a));v=[sum(x*y for x,y in zip(n,p))-d for p in pts]
        if max(v)<=0:pass
        elif min(v)>=0:n=tuple(-x for x in n);d=-d
        else:continue
        g=gcd(*n,d);n=tuple(x//g for x in n);d//=g
        assert all(sum(x*y for x,y in zip(n,p))<=d for p in pts)
        out.add((*n,d))
    return sorted(out)

def build(r,q,e):
    S=Sys();m=q+2;n=r+m
    X,F,Y,T,U=B.bipartite_profile(S,'U',r,q,r)
    x,f,y,t,u=multi_profile(S,'M',r-1,q-1,r-1,2)
    z,g,w,v,h=multi_profile(S,'P',r-1-e,q-1-e,r-1-e,1)
    # F1 counts rectangles in either marked neighbor graph; F2 exactly
    # their intersection, regardless of adjacency of the marked vertices.
    for s in range(q+1):
        for j in range(r+1):
            S.add(lin((2,g(s,j)),(-1,f(s,j))))
            S.add(lin((1,f(s,j)),(-1,g(s,j)),(-1,F(s,j))))
    for full,one,pair,P,Q in [(T,t,v,r,q),(U,u,h,q,r)]:
        for s in range(Q+1):
            for k in range(P+1):
                S.add(lin((2,pair(s,k)),(-1,one(s,k))))
                # Double incidence above k forces intersection degree >=2k-P.
                S.add(lin((1,one(s,k)),(-1,full(s,k)),(-1,pair(s,max(0,2*k-P)))))
                S.add(lin((1,one(s,k)),(-2,full(s,k))))
    @lru_cache(None)
    def A(s,k):return lin((1,X(s,k)),(1,x(s-1,k)),(e,z(s-2,k)))
    @lru_cache(None)
    def cl(s,k=0):return lin(*[(1,A(s,j)) for j in range(k,r-s+1)])
    @lru_cache(None)
    def moments(s,j):return lin(*[(C(k,j),A(s,k)) for k in range(r-s+1)])
    @lru_cache(None)
    def cc(j):return lin((1,constant(C(r,j))),*[(C(k,j-s),A(s,k)) for s in range(1,q+1) for k in range(r-s+1)])
    S.residue_start=len(S.rows);pows=B.powers(r)
    for i in range(4):S.eq(lin(*[(pows[j][i],cc(j)) for j in range(r+1)]))
    S.residue_end=len(S.rows)
    zt=turan(n,r)
    for j in range(2,r+1):S.add(cc(j),zt[j])
    for j in range(1,r):S.add(lin((r*(j+1),cc(j+1)),(-n*(r-j),cc(j))))
    for p in range(n):S.add(lin((2*(2*p+1)-n,cc(2)),(-3,cc(3))),n*p*(p+1))
    for s in range(2,q+1):
        for k in range(r-s+1):
            S.add(lin((s,cl(s,k)),(-(m-s+1),cl(s-1,k))))
            S.add(lin((s,cl(s,k)),(-C(m-1,s-1),cl(1,k))))
            d=(k+(s-1)*r+s-1)//s
            if k and d<=r-1:
                for v0 in range(m):
                    z0=C(v0,s-1);b=C(v0,s)-z0*v0
                    S.add(lin((z0,cl(1,d)),(1,cl(s)),(-1,cl(s,k))),C(m,s)-b)
            if s>=3 and k:
                d=((k-1)*(s-1)+r)//s+1
                if d<=r-s+1:S.add(lin((1,cl(s)),(-1,cl(s,k)),(-(m-s+1),cl(s-1)),(m-s+1,cl(s-1,d))))
        if s>=3:
            z0=C(m-2,s-2);S.add(lin((z0,cl(2)),(-1,cl(s))),z0*C(m,2)-C(m,s))
    for j in range(r):
        cap=min(q,r-j);zt=turan(m,cap)
        for s in range(1,cap):S.add(lin((cap*(s+1),moments(s+1,j)),(-m*(cap-s),moments(s,j))))
        for s in range(2,cap+1):S.add(lin((m,moments(s,j)),(-zt[s],moments(1,j))))
        for s in range(3,cap+1):
            for a,b,c,d in local_hull(q,cap,e,s):
                S.add(lin((a,moments(1,j)),(b,moments(2,j)),(c,moments(s,j))),d*C(r,j))
    for k in range(r-1):
        for s in range(2,min(q,r-k)+1):S.add(lin((m,cl(s,k)),(-turan(m,q)[s],cl(1,k))))
    for k in range(r-2):
        for s in range(3,min(q,r-k)+1):
            for a,b,c,d in B.hull(m,q,s,-1,True):S.add(lin((a,cl(1,k)),(b,cl(2,k)),(c,cl(s,k))),d)
    tabs=colored_caps(n,r)
    for k in range(2,r):
        tab=tabs[k-1];S.rule(cc(k),cc(k+1),lambda z,tab=tab:tab[min(z,len(tab)-1)],C(r,k),turan(n,r)[k])
    for s in range(1,q):
        for k in range(r-s):
            S.rule(cl(s,k),cl(s+1,k),lambda z,s=s:kk(s,z),0,turan(m,q)[s])
    ext=colored_caps(m,q)
    for s in range(2,q+1):
        for k in range(r-s+1):
            S.rule(cl(1,k),cl(s,k),lambda z,s=s:turan(z,q)[s] if len(turan(z,q))>s else 0,0,m)
            if s>=3:
                def cap(z,s=s):
                    for k2 in range(2,s):
                        tab=ext[k2-1];z=tab[min(z,len(tab)-1)]
                    return z
                S.rule(cl(2,k),cl(s,k),cap,0,turan(m,q)[2])
    return S,cc,cl,moments

if __name__=='__main__':
    r,q,e=map(int,sys.argv[1:4]);S,*_=build(r,q,e);print('BUILD',len(S.indices),len(S.rows),len(S.rules),flush=True);w=B.solve(S);print('EXACT ROOT' if w is not None else 'OPEN ROOT')
