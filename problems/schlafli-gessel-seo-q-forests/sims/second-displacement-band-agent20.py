#!/usr/bin/env python3
"""Independent exact rescaled-entry and determinant diagnostics; standard library."""
from functools import lru_cache
from math import comb
import random

R=8
one={(0,0):1}
def add(a,b,scale=1):
    c=a.copy()
    for k,v in b.items():
        x=c.get(k,0)+scale*v
        if x:c[k]=x
        elif k in c:del c[k]
    return c
def mul(a,b):
    c={}
    for (r,k),v in a.items():
        for (s,l),w in b.items():
            if r+s<=R:
                p=(r+s,k+l);c[p]=c.get(p,0)+v*w
    return {k:v for k,v in c.items() if v}
def prod(*args):
    a=one
    for b in args:a=mul(a,b)
    return a
@lru_cache(None)
def qpow(h):return {(s,0):comb(h,s) for s in range(min(h,R)+1)}
@lru_cache(None)
def qr(h):return {k:v for k,v in qpow(h).items() if k[0]}
@lru_cache(None)
def qbin(n,k):
    if k<0 or k>n:return {}
    if k==0 or k==n:return one
    return add(qbin(n-1,k),mul(qpow(n-k),qbin(n-1,k-1)))
@lru_cache(None)
def qint(n):
    return {(r,0):sum(comb(h,r) for h in range(r,n)) for r in range(min(n-1,R)+1)} if n>0 else {}
@lru_cache(None)
def g(k):return prod(qpow(k*(k-1)//2),*(qr(h) for h in range(1,k+1)))
@lru_cache(None)
def G(u,l):
    return prod(*(add(one,{(s,1):v for (s,_),v in qr(h).items()}) for h in range(l,u)))
@lru_cache(None)
def entry(u,v):
    # Direct defining formula, not the second-band identity.
    if u>v:
        if u-v>R:return {}
        return prod(entry(v,u),G(u,v),qpow((u*(u-1)-v*(v-1))//2),*(qr(h) for h in range(v+1,u+1)))
    if v>2*u:return {}
    out={}
    for l in range(u+1):
        for h in range(min(l,u-l,R)+1):
            t=v-u+h
            if not 0<=t<=l:continue
            w=prod({(0,l):1},qpow(l*(l-1)//2+(u-h)*(l-t)),qbin(u,l),G(u,l),
                   qbin(l,h),qbin(u-l,h),g(h),qbin(l,t))
            out=add(out,w)
    return out
def clip(p):return {k:v for k,v in p.items() if k[1]<=2}
def shift(p,b):return {(r,k+b):v for (r,k),v in p.items() if k+b<=2}
@lru_cache(None)
def row(u):
    # Rescaled path recursion: ordinary marks, long source edge and stay.
    if u==0:return {0:one}
    states={u:{0:one}}
    for h0 in range(u,0,-1):
        for y,w in states.get(h0,{}).items():
            h=h0-1; M=qr(2*h+y+1)
            if y==0:M=add(M,mul(qpow(h),qint(h+1)))
            def push(n,z,a):
                d=states.setdefault(n,{})
                d[z]=add(d.get(z,{}),clip(mul(w,a)))
            push(h,y+1,add(one,shift(M,1)))
            push(h,y+2,qpow(h))
            if y==0 and h0>=2:
                push(h,y,shift(prod({(1,0):1},qpow(h),qint(h0),qint(h0-1)),2))
                push(h0-2,y+2,shift(prod(qpow(2*h0-3),qbin(h0,2)),2))
    return states.get(0,{})
def delta(I,J):return sum(abs(u-v) for u,v in zip(I,J))
@lru_cache(maxsize=60000)
def det_band(I,J,extra):
    if not I:return one
    cap=delta(I,J)+extra
    if extra<0:return {}
    out={}
    for j,v in enumerate(J):
        u=I[0]; I1=I[1:]; J1=J[:j]+J[j+1:]
        d1=delta(I1,J1); d=abs(u-v)
        if d+d1>cap:continue
        e={k:w for k,w in entry(u,v).items() if k[1]<=cap-d1}
        if not e:continue
        f=det_band(I1,J1,cap-d-d1)
        out=add(out,{k:w for k,w in mul(e,f).items() if k[1]<=cap},(-1)**j)
    return out
def main():
    global R
    n=0
    for u in range(25):
        for v in range(2*u+3):
            exact={(r,b+u-v):x for (r,b),x in entry(u,v).items() if 0<=b+u-v<=2}
            assert exact==row(u).get(v,{}),(u,v)
            n+=1
    print('rescaled second-order exact entry identities:',n)
    for f in (qpow,qr,qbin,qint,g,G,entry,row,det_band):f.cache_clear()
    R=5
    rng=random.Random(236917)
    counts=[]
    for m in range(2,8):
        n=mixed=0
        for _ in range(300):
            I=tuple(sorted(rng.sample(range(1,16),m)))
            J=tuple(sorted(set(max(1,i+rng.randint(-2,3)) for i in I)))
            if len(J)!=m:continue
            d=delta(I,J); neg=sum(max(0,u-v) for u,v in zip(I,J))
            if neg>3:continue
            D=det_band(I,J,2)
            assert all(w>=0 for w in D.values()),(I,J,d)
            n+=1;mixed+=int(0<neg<d)
        counts.append((n,mixed))
    print('determinant diagnostics by order 2..7:',counts,'total',sum(a for a,b in counts),'mixed',sum(b for a,b in counts))
if __name__=='__main__':main()
