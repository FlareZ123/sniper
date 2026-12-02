#!/usr/bin/env python3
"""Exact rational certificate for zero-free once-subdivisions (Agent 30)."""
from fractions import Fraction as F
from functools import lru_cache
import json, sys, math
S=10**24
ONE=(S,S)
def rat(q):
    n,d=F(q).as_integer_ratio(); return (n*S//d,-(-n*S//d))
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def div(a,k):assert k>0;return a[0]//k,-(-a[1]//k)
def mul(a,b):
    v=[x*y for x in a for y in b];return min(v)//S,-(-max(v)//S)
bl=F(618033988749894848,10**18);bh=bl+F(1,10**18)
assert bl*bl+bl<1<bh*bh+bh
B=(rat(bl)[0],rat(bh)[1])
@lru_cache(maxsize=200000)
def exp(x):
    n=0
    while abs(x)>1:x/=2;n+=1
    z=rat(x);t=v=ONE
    assert 3*S<math.factorial(29)
    for i in range(1,29):t=div(mul(t,z),i);v=add(v,t)
    v=add(v,(-1,1))
    for _ in range(n):v=mul(v,v)
    return v
@lru_cache(maxsize=200000)
def sincos(x):
    n=0
    while abs(x)>1:x/=2;n+=1
    z=rat(x);zz=neg(mul(z,z));s=ts=z;c=tc=ONE
    assert S<math.factorial(29)
    for i in range(1,15):
        ts=div(mul(ts,zz),(2*i)*(2*i+1));s=add(s,ts)
        tc=div(mul(tc,zz),(2*i-1)*(2*i));c=add(c,tc)
    s=add(s,(-1,1));c=add(c,(-1,1))
    for _ in range(n):s,c=scale(mul(s,c),2),add(mul(c,c),neg(mul(s,s)))
    return s,c
@lru_cache(maxsize=200000)
def log_small(q):
    assert 1<=q<=2
    t=rat((q-1)/(q+1));tt=mul(t,t);term=t;v=t
    for j in range(1,32):term=mul(term,tt);v=add(v,div(term,2*j+1))
    assert F(2,65)*F(1,3)**65/F(8,9)*S<1
    return add(scale(v,2),(-1,1))
@lru_cache(maxsize=200000)
def log(q):
    assert q>0;k=0
    while q<1:q*=2;k-=1
    while q>2:q/=2;k+=1
    return add(log_small(q),scale(log_small(F(2)),k))
@lru_cache(maxsize=200000)
def atan_small(q):
    assert abs(q)<=F(1,2)
    t=rat(q);tt=neg(mul(t,t));term=t;v=t
    for j in range(1,48):term=mul(term,tt);v=add(v,div(term,2*j+1))
    assert F(1,2)**97/F(97)*S<1
    return add(v,(-1,1))
PI=add(scale(atan_small(F(1,5)),16),scale(atan_small(F(1,239)),-4))
@lru_cache(maxsize=200000)
def atan(q):
    if q<0:return neg(atan(-q))
    if q<=F(1,2):return atan_small(q)
    if q>2:return add(div(PI,2),neg(atan_small(1/q)))
    return add(div(PI,4),atan_small((q-1)/(q+1)))
def message(x,y,needlog):
    s,c=sincos(y);a=mul(B,exp(-x));re=add(ONE,mul(a,s));im=mul(a,c)
    if re[0]<=0 or not needlog:return None,re
    norm=add(mul(re,re),mul(im,im));assert norm[0]>0
    r=div((log(F(norm[0],S))[0],log(F(norm[1],S))[1]),2)
    qs=[F(u,v) for u in im for v in re]
    return (r,(atan(min(qs))[0],atan(max(qs))[1])),re

def hull(p):
    p=sorted(set(p));assert len(p)>=3
    def cross(o,a,b):return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
    def half(q):
        out=[]
        for x in q:
            while len(out)>=2 and cross(out[-2],out[-1],x)<=0:out.pop()
            out.append(x)
        return out[:-1]
    r=half(p)+half(reversed(p));assert len(r)>=3;return r

def polygon(N,h):
    rows=[(a,b,F(c)) for (a,b),c in zip(N,h)];p=[]
    for j,(a,b,c) in enumerate(rows):
        for d,e,f in rows[:j]:
            t=a*e-b*d
            if not t:continue
            x=(c*e-b*f)/t;y=(a*f-c*d)/t
            if all(A*x+B*y<=C for A,B,C in rows):p.append((x,y))
    return hull(p)

def check(N,h,out):
    """Boundary enclosure, then harmonic max/min in convex polygon."""
    pts=polygon(N,h) if any(h) else [(F(0),F(0))];leaves=0
    def rec(p,q,depth):
        nonlocal leaves
        x=(p[0]+q[0])/2;y=(p[1]+q[1])/2
        d=(abs(p[0]-q[0])+abs(p[1]-q[1]))/2
        z,re=message(x,y,out is not None)
        M=F(mul(B,exp(-min(p[0],q[0])))[1],S)
        wlo=F(re[0],S)-M*d
        if wlo>0:
            if out is None:leaves+=1;return
            if z is not None:
                err=M*d/wlo
                if all(F(c)-F(add(scale(z[0],a),scale(z[1],b))[1],S)>(abs(a)+abs(b))*err for (a,b),c in zip(N,out)):
                    leaves+=1;return
        assert depth<28,(p,q,h,out,wlo)
        mid=(x,y);rec(p,mid,depth+1);rec(mid,q,depth+1)
    for p,q in zip(pts,pts[1:]+pts[:1]):rec(p,q,0)
    return leaves

def verify(row):
    N=[tuple(n) for n in row['normals']];assert len(set(N))==len(N)
    assert all(n in N for n in [(-1,0),(1,0),(0,-1),(0,1)])
    scale0=row['scale'];assert scale0>0
    P,Q,A,H=([F(c,scale0) for c in row[k]] for k in ('P','Q','HA','HB'))
    assert all(len(h)==len(N) for h in (P,Q,A,H))
    for h in (P,Q,A,H):polygon(N,h)
    zero=[F(0)]*len(N);d,a,D,b=(row[k] for k in ('d','a','D','b'))
    assert 0<=a<=d and (D>=1 and 0<=b<=D or D==b==0)
    def mix(u,v):return [u*x+v*y for x,y in zip(P,Q)]
    def plus(x,y):return [p+q for p,q in zip(x,y)]
    checks=[]
    def C(tag,h,o):checks.append((tag,check(N,h,o)))
    C('leaf P',zero,P);C('leaf Q',zero,Q)
    C('A->port',A,P);C('B->port',H,Q)
    for u in range(d):
        for v in range(a+1):
            if u+v<=d-1:C(f'A child {u} {v}',mix(u,v),A)
    for u in range(d+1):
        for v in range(a+1):
            if u+v<=d:C(f'A root {u} {v}',mix(u,v),None)
    if D:
        for u in range(D):
            for v in range(b+1):
                if u+v<=D-1:C(f'B child {u} {v}',mix(u,v),H)
        for u in range(D+1):
            for v in range(b+1):
                if u+v<=D:C(f'B root {u} {v}',mix(u,v),None)
    else:
        delta=-P[N.index((-1,0))];assert delta>0
        rad=min(c/(abs(x)+abs(y)) for c,(x,y) in zip(H,N));assert rad>0
        K=row['K'];assert K>0
        t=F(mul(B,exp(-K*delta))[1],S)
        assert 0<t<1 and t/(1-t)<rad
        for k in range(K):C(f'B child/root {k}',mix(k,0),H)
    for tag,h in [('W leaf',zero),('W A',A),('W B',H),('W AA',plus(A,A)),('W AB',plus(A,H))]+([('W BB',plus(H,H))] if b else []):C(tag,h,None)
    print('EXACT PASS',d,a,D,b,'checks',len(checks),'boundary leaves',sum(n for _,n in checks),flush=True)

if __name__=='__main__':
    data=json.load(open(sys.argv[1]))
    for i in (list(map(int,sys.argv[2:])) if len(sys.argv)>2 else range(len(data))):verify(data[i])
