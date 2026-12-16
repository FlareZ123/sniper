#!/usr/bin/env python3
"""Exact integer certificates for two-clique anchored imaginary-root exclusions.

Default: enumerate all nonsquare h for n=17,r=8; close q=6,7,8 at h=2.
Requires Python 3, numpy, scipy, sympy (fallback), and GNU C++17 with Boost.
No solver result is accepted without checking an integer Farkas multiplier.
"""
import argparse
import functools
import itertools
import math
from pathlib import Path
import subprocess
import tempfile
from fractions import Fraction

import numpy as np
from scipy.optimize import linprog


def C(a,b):
    return math.comb(a,b) if 0 <= b <= a else 0


def turan(n,r,k):
    a=[1]+[0]*k
    for j in range(r):
        p=n//r+(j<n%r)
        for i in range(k,0,-1):
            a[i]+=p*a[i-1]
    return a[k]


def hull(points,upper):
    h=[]
    for x,y in points:
        while len(h)>=2 and ((h[-1][0]-h[-2][0])*(y-h[-1][1])-(h[-1][1]-h[-2][1])*(x-h[-1][0]))*(1 if upper else -1)>=0:
            h.pop()
        h.append((x,y))
    return h


def make(n,r,q,h):
    t=n-r-q
    assert 0<=t and 1<=q<=r
    ix=[(i,j,s) for s in range(t+1) for i in range(r+1) for j in range(q+1)
        if i+j+s<=r and j+s<=q and i+j+s]
    lookup={x:i for i,x in enumerate(ix)}
    L=len(ix); A=[]; B=[]

    @functools.lru_cache(None)
    def row(i,j,s):
        v=[0]*(L+1)
        if (i,j,s)==(0,0,0):v[-1]=1
        elif (i,j,s) in lookup:v[lookup[i,j,s]]=1
        return tuple(v)

    def lin(*terms):
        return tuple(sum(a*v[i] for a,v in terms) for i in range(L+1))

    def add(v,b=0):
        b-=v[-1]; v=v[:-1]
        if any(v) or b<0:A.append(v); B.append(b)

    def eq(v,b=0):
        add(v,b);add(tuple(-x for x in v),-b)

    @functools.lru_cache(None)
    def ck(k):
        return lin(*[(1,row(i,j,s)) for s in range(t+1) for i in range(r+1)
                     for j in range(q+1) if i+j+s==k])

    @functools.lru_cache(None)
    def first(k,j,s):
        return lin(*[((-1)**(i-k)*C(i,k),row(i,j,s)) for i in range(k,r+1)])

    @functools.lru_cache(None)
    def second(i,k,s):
        return lin(*[((-1)**(j-k)*C(j,k),row(i,j,s)) for j in range(k,q+1)])

    @functools.lru_cache(None)
    def ft(k,j,s):return lin(*[(1,first(a,j,s)) for a in range(k,r+1)])

    @functools.lru_cache(None)
    def st(i,k,s):return lin(*[(1,second(i,a,s)) for a in range(k,q+1)])

    for s in range(t+1):
        for j in range(q+1):
            if j+s>q:continue
            for k in range(r-j-s+1):
                add(lin((-1,first(k,j,s))))
                if j:add(lin((j,ft(k,j,s)),(-(q-j+1),ft(k,j-1,s))))
                if s:add(lin((s,ft(k,j,s)),(-(t-s+1),ft(k,j,s-1))))
        for i in range(r+1):
            if i+s>r:continue
            for k in range(min(q-s,r-i-s)+1):
                add(lin((-1,second(i,k,s))))
                if i:add(lin((i,st(i,k,s)),(-(r-i+1),st(i-1,k,s))))
                if s:add(lin((s,st(i,k,s)),(-(t-s+1),st(i,k,s-1))))
    for i in range(1,r+1):eq(row(i,0,0),C(r,i))
    for j in range(1,q+1):eq(row(0,j,0),C(q,j))
    for s in range(1,t+1):
        if s==1:eq(row(0,0,s),t)
        else:add(row(0,0,s),C(t,s))
    for i,j,s in ix:add(row(i,j,s),C(r,i)*C(q,j)*C(t,s))
    for k in range(1,r+1):
        add(ck(k),turan(n,r,k))
        add(lin((-1,ck(k))),-C(r,k)-C(q,k)-(t if k==1 else 0))
    add(ck(2),C(n,2)-n+1)
    for d in range(n-1):
        add(lin((4*d+2-n,ck(2)),(-3,ck(3))),n*d*(d+1)-(n-2))
    if h:
        for parity in [0,1]:
            eq(lin(*[((-1)**(k//2)*h**(r//2-k//2),ck(k))
                     for k in range(parity,r+1,2)]))

    def add_vector_hulls(V):
        assert V and all(len(v)==r+1 and v[0]==1 and v[1]==n for v in V)
        for k in range(2,r+1):
            add(ck(k),max(v[k] for v in V));add(lin((-1,ck(k))),-min(v[k] for v in V))
        for i,j in itertools.combinations(range(2,r+1),2):
            m={};M={}
            for v in V:
                m[v[i]]=min(v[j],m.get(v[i],v[j]));M[v[i]]=max(v[j],M.get(v[i],v[j]))
            for upper,P in [(True,M),(False,m)]:
                H=hull(sorted(P.items()),upper)
                for (a,b),(c,d) in zip(H,H[1:]):
                    z=1 if upper else -1
                    add(lin((z*(c-a),ck(j)),(z*(b-d),ck(i))),z*(b*(c-a)-(d-b)*a))
    return ix,A,B,ck,add_vector_hulls


def check(A,B,w):
    return (len(w)==len(B) and all(isinstance(x,int) and x>=0 for x in w)
            and sum(x*y for x,y in zip(w,B))<0
            and all(sum(w[i]*a for i,a in enumerate(col))>=0 for col in zip(*A)))


def farkas(A,B):
    """Use a floating-point LP solely to propose a certificate; accept exactly."""
    M=np.array(A,dtype=float); b=np.array(B,dtype=float)
    sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)))
    p=linprog(np.ones(len(B)),A_ub=np.vstack([-M.T/sc,b/sc]),
              b_ub=np.r_[np.zeros(M.shape[1]),-1.],bounds=(0,None),method='highs')
    if not p.success:return None
    for lim in [100,10000,1000000,1000000000]:
        v=[Fraction(float(x/s)).limit_denominator(lim) if x>1e-10 else Fraction(0)
           for x,s in zip(p.x,sc)]
        den=math.lcm(*(x.denominator for x in v));w=[int(x*den) for x in v]
        if check(A,B,w):return w
    import sympy as sp
    I=[i for i,x in enumerate(p.x) if x>1e-10]
    P=sp.Matrix([[A[i][j] for i in I] for j in range(M.shape[1])]+[[B[i] for i in I]])
    y=M.T@(p.x/sc); J=[j for j,x in enumerate(y) if abs(x)<1e-6]+[M.shape[1]]
    try:
        w=P[J,:].gauss_jordan_solve(sp.Matrix([0]*(len(J)-1)+[-1]))[0]
        w=w.subs({z:0 for z in w.free_symbols});den=math.lcm(*(int(x.q) for x in w))
        v=[0]*len(B)
        for i,x in zip(I,w):v[i]=int(x*den)
        if check(A,B,v):return v
    except (ValueError,TypeError):pass
    return None


def vectors(exe,n,r,h):
    p=subprocess.run([str(exe),str(n),str(r),str(h)],check=True,text=True,capture_output=True)
    V=[tuple(map(int,l.split())) for l in p.stdout.splitlines()]
    assert p.stderr.splitlines()[-1]==f'count {len(V)}'
    return V


def close(n,r,q,h,V):
    ix,A,B,ck,addh=make(n,r,q,h)
    for top in sorted({v[r] for v in V}):
        a=len(A);W=[v for v in V if v[r]==top];addh(W)
        w=farkas(A,B)
        if w is None or not check(A,B,w):raise RuntimeError(('uncertified',n,r,q,h,top))
        print('EXACT',n,r,q,h,top,len(W),len(ix),len(B),sum(x>0 for x in w),flush=True)
        del A[a:];del B[a:]


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--source',type=Path,default=Path(__file__).with_name('order17-vectors-agent8.cpp'))
    p.add_argument('--q',type=int,nargs='+',default=[6,7,8])
    p.add_argument('--only-h2',action='store_true')
    a=p.parse_args()
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'vectors'
        subprocess.run(['g++','-O3','-std=c++17',str(a.source),'-o',str(exe)],check=True)
        H=[2] if a.only_h2 else [h for h in range(2,41) if math.isqrt(h)**2!=h]
        for h in H:
            V=vectors(exe,17,8,h)
            if h!=2:assert not V,(h,len(V));continue
            assert len(V)==3326
            assert [(j,sum(v[-1]==j for v in V)) for j in sorted({v[-1] for v in V})]==[(2,2797),(4,514),(6,15)]
            for q in a.q:close(17,8,q,h,V)
        print('PASS',len(H),'quadratic factors; exact certificates checked',flush=True)


if __name__=='__main__':main()
