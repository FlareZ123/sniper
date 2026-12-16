#!/usr/bin/env python3
"""Independent exact diagnostics for A19 and A41 lower-tail couplings.
No finite computation is used as an all-order proof. Python standard library.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import gcd
from random import Random

OLD_BLOCKS = [(150,1,5),(36,1,2),(161,10,2),(19,2,2),(13,2,2),(49,10,2),(39,10,2),(33,10,2),(14,5,2),(13,5,1),(23,10,2),(37,19,3),(7,4,2),(3,2,3)]

def check_old():
    pprod, cprod, h = 1, 1, 0
    for p,q,b in OLD_BLOCKS:
        assert p >= 2*q-1 and 2*p >= 3*q and p > q
        pprod *= p**b; cprod *= (p-q)**b; h += b
        assert pprod*p**h*5**32 <= cprod*q**h*11**32
    assert h == 32
    cases = obstructions = 0
    for q in range(1,21):
        for p in range(q+1, 3*q+1):
            if gcd(p,q)!=1: continue
            if p < 2*q-1:
                d = pow(p,-1,q); a=q-d; X=q; Z=p
                assert q*(Z+1-p*a//q)>p*(X+1-a)
                obstructions+=1
            else:
                for X in range(1,31):
                    for a in range(X+1):
                        assert q*(p*X//q+1-p*a//q)<=p*(X+1-a)
                        cases+=1
    return cases,obstructions

def bound(d,q,r,x):
    return x+max(0,d*x//q-r)

def place(d,q,r,X,N):
    """Spend one reserve unit. X target columns, N source rows.
    Integer row mass q, column capacity q+d. Return row intersections.
    """
    assert r>=1 and N<=bound(d,q,r,X)
    p=q+d; pos=0; rows=[]; caps=[0]*X; low=1
    for y in range(1,N+1):
        while bound(d,q,r-1,low)<y: low+=1
        pos=max(pos,(low-1)*p)
        end=pos+q
        assert end<=min(p*y,p*X)
        row=[]
        for j in range(pos//p+1,(end-1)//p+2):
            w=min(end,j*p)-max(pos,(j-1)*p)
            if w:
                assert j<=y<=bound(d,q,r-1,j)
                row.append((j,w)); caps[j-1]+=w
        assert sum(w for _,w in row)==q
        rows.append(row); pos=end
    assert max(caps,default=0)<=p
    return rows

def check_hall():
    hall=transport=shift=0
    for q in range(1,18):
        for d in range(0,30):
            for X in range(1,21):
                for r in range(1,8):
                    N=bound(d,q,r,X)
                    for a in range(X+1):
                        assert q*max(0,N-bound(d,q,r-1,a)) <= (q+d)*(X-a)
                        hall+=1
                    # Check actual row construction for a representative grid.
                    if (q+d+X+r)%13==0:
                        place(d,q,r,X,N); transport+=1
    for m in range(1,50):
        for d in range(0,50):
            for r in range(0,8):
                for x in range(1,m+1):
                    assert bound(d,m+1,r,x+1)>=bound(d,m,r,x)+1
                    shift+=1
    return hall,transport,shift

# Independent literal Dyck-word insertion, not the coordinate transition.
def coords(w):
    z=0; a=[]
    for v in w:
        if v==0:z+=1
        else:a.append(z)
    return tuple(a)

def word(x):
    w=[]; z=0
    for a in x:
        w.extend([0]*(a-z));w.append(1);z=a
    w.extend([0]*(len(x)-z)); return tuple(w)

@lru_cache(None)
def moves(x,A):
    w=word(x); out=[]
    for g in range(len(w)+1):
        v=list(w[:g]+(1,1)+w[g:]); p=v.index(1)
        if (p==g)!=A: continue
        v[p]=0
        z=coords(v)
        assert all(i<=a<=len(z) for i,a in enumerate(z,1))
        out.append(z)
    return tuple(out)

@lru_cache(None)
def states(m):
    if m==0:return ((),)
    return tuple(sorted({z for x in states(m-1) for A in (False,True) for z in moves(x,A)}))

@lru_cache(None)
def count(x,sig):
    if not sig:return 1
    return sum(count(z,sig[1:]) for z in moves(x,sig[0]))

def compare(x,z,sig,d):
    m=len(x);r=sum(sig)
    if not all(a<=b<=bound(d,m,r,a) for a,b in zip(x,z)):return False
    cap=Q(1)
    for t,A in enumerate(sig,m+1):
        if A:cap*=Q(t+d,t)
    assert count(z,sig)<=cap*count(x,sig), (x,z,sig,d,cap)
    return True

def check_suffixes():
    checks=flips=0
    for m in range(1,6):
        for x in states(m):
            for z in states(m):
                if any(a>b for a,b in zip(x,z)):continue
                for d in (1,2,3,5,10,30,50):
                    for sig in product((False,True),repeat=4):
                        checks+=compare(x,z,sig,d)
            t=m+1
            for sig in product((False,True),repeat=3):
                r=sum(sig)
                for d in (1,3,10,20,50):
                    y0=(t*(t+r)+t+d-1)//(t+d)
                    if y0>x[0]+1:continue
                    A_moves=moves(x,True)
                    assert len(A_moves)==x[0]+1
                    for y in range(y0,x[0]+2):
                        z=A_moves[y-1]
                        for b in moves(x,False):
                            assert compare(z,b,sig,d)
                            flips+=1
    return checks,flips

def bin_bound(n,w):
    J=n.bit_length()-1; H=J//2; T0=1<<((J+1)//2)
    k=sum(w); assert k<=T0//2
    L0=max(2,(H-1).bit_length()); A=(L0*k+H-1)//H; K=48*(A+1)
    M=(K-1).bit_length(); C=3*2**((M+1)*(M+2)//2)
    good=[]; caps=[]
    for h in range((J+1)//2,J):
        T=1<<h; a=sum(w[T-1:2*T-1]); cap=Q(1)
        for s in range(T,n+1):
            if w[s-1]:cap*=Q(s+K*T,s)
        caps.append(cap)
        if a>A:continue
        good.append((cap,T)); B=w[T-1:2*T-1]
        run=mx=0
        for z in B:
            run=0 if z else run+1;mx=max(mx,run)
        assert 2*(A+1)*mx>=T
        L=mx
        assert (6*T*T+K*T-1)//(K*T)<=(L+3)//4
    assert len(good)*L0>=H*(L0-1)
    # exp(1)<3 gives the rational version of the log sum bound.
    p=Q(1)
    for c in caps:p*=c
    assert p<=C**k
    assert min(c for c,_ in good)**len(good)<=C**k

def check_bins():
    rng=Random(4105); checks=0
    for n in (16,63,64,127,256,1000,2048,8191,16384):
        T0=1<<(((n.bit_length()-1)+1)//2)
        for _ in range(10):
            k=rng.randrange(1,T0//2+1); w=[False]*n;w[0]=True
            for j in rng.sample(range(1,n),k-1):w[j]=True
            bin_bound(n,w);checks+=1
    return checks

if __name__=='__main__':
    print('A19 Hall inequalities/obstructions:',check_old(),flush=True)
    print('A41 exact tail/interval/shift checks:',check_hall(),flush=True)
    print('Literal suffix and initial flip comparisons:',check_suffixes(),flush=True)
    print('Dyadic-bin scalar checks:',check_bins(),flush=True)
