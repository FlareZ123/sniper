#!/usr/bin/env python3
"""Integer-polynomial critical-window decisions; no factorial-sized integers needed.

Uses the A64 equality-partition method for the spread anchor, with the
coefficient vectors of bounded_hub18.py, and A64's nested forest polynomial.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb, factorial, prod, isqrt, sqrt, log, log1p
from fractions import Fraction
from random import Random
from bounded_hub18 import forced_vec, add, val

def fall(n,k):return prod(n-i for i in range(k)) if n>=k else 0

@lru_cache(None)
def partitions(n):
    if n==0:return ((),)
    return tuple(p+(a,) for p in partitions(n-1) for a in range(max(p,default=-1)+2))

@lru_cache(None)
def patterns(q,i,I):
    """Pattern counts by y requirement, distinct free requirements, forest vector."""
    L=2*q-1;k=len(I);ans=Counter()
    for p in partitions(2+2*k):
        y,z=p[:2]
        if y==z:continue
        pairs=tuple(tuple(sorted(p[2+2*l:4+2*l])) for l in range(k))
        if any(a==b for a,b in pairs):continue
        vec=tuple(forced_vec(y,z,pairs,L))
        if not any(vec):continue
        R=[0]*(max(p)+1);R[z]|=1<<i
        for l,j in enumerate(I):
            a,b=pairs[l];R[a]|=1<<j;R[b]|=1<<j
        ans[(R[0],tuple(sorted(R[1:])),vec)]+=1
    return tuple(ans.items())

def spread_vec(q,B):
    """Coefficients at the proved maximizing spread anchor."""
    d=(B+q-1)//q;a=q*d-B;L=2*q-1;i=q-1
    allmask=(1<<q)-1;A=allmask^(1 if a else 0)
    types=Counter({allmask:d-a});types.update(allmask^(1<<j) for j in range(a))
    assert types[A]>0
    available=[sum(c for r,c in types.items() if r&s==s)-int(A&s==s) for s in range(1<<q)]
    @lru_cache(None)
    def inject(R):
        if not R:return 1
        r,*tail=R;tail=tuple(tail)
        if not available[r]:return 0
        return available[r]*inject(tail)-sum(inject(tuple(sorted(tail[:j]+(r|s,)+tail[j+1:]))) for j,s in enumerate(tail))
    ans=[0]*(L+1)
    for k in range(q):
        part=[0]*(L+1)
        for I in combinations(range(q-1),k):
            for (r,R,v),mult in patterns(q,i,I):
                if A&r==r:add(part,v,mult*inject(R))
        assert all(x%(1<<k)==0 for x in part)
        add(ans,[x//(1<<k) for x in part])
    return tuple(ans)

def nested_vec(q,B,s):
    """L_h(s) of A64, at a safe largest-hub anchor."""
    h=q-1;L=2*q-1;t=B-h*s
    assert 0<=s<t
    ans=[0]*(L+1);ans[0]=t-1
    for k in range(1,h+1):
        for c in range(1,k+1):
            N=fall(h,k)*fall(s,k+c)*comb(k-1,c-1)
            n,r=divmod(N,factorial(c));assert r==0
            for ell in range(c+1):ans[k+ell]+=n*(t-1-k-c)*(-1)**ell*comb(c,ell)
            for ell in range(c):ans[k+ell]+=n*c*(-1)**ell*comb(c-1,ell)
    return tuple(ans)

def key(m,v):
    """Exact C=A Q_L+R; lexicographic comparison valid eventually for fixed q."""
    L=len(v)-1;A=0;R=v[-1];f=1;p=0
    for j in range(L,0,-1):
        A+=v[j-1]*f;R+=v[j-1]*p
        f=(m-j)*f;p=1+(m-j)*p
    return A,R

def normalized(m,v):
    L=len(v)-1;F=fall(m-2,L-1)
    return Fraction(key(m,v)[0],F)

def asym_min(q,m,B,guess,halfwidth):
    # The proof ensures strict convexity in a suitable neighborhood, not an arbitrary interval.
    lo=max(1,int(guess-halfwidth));hi=min((B-1)//q,int(guess+halfwidth)+1)
    def first(s):return key(m,nested_vec(q,B,s+1))[0]>key(m,nested_vec(q,B,s))[0]
    while lo<hi:
        mid=(lo+hi)//2
        if first(mid):hi=mid
        else:lo=mid+1
    return lo

def branch(q,l):
    h=q-1;a=l/q;y=1/(l+sqrt(l*l-(2*q-1)));x=l-h*y
    P=1+a*a;V=1+y*y
    return a,x,y,P,V

def lambda_star(q):
    lo=sqrt(2*q-1);hi=q
    for _ in range(60):
        l=(lo+hi)/2;a,x,y,P,V=branch(q,l)
        if log(a/x)+(q-1)*(log(P)-log(V))<0:lo=l
        else:hi=l
    return (lo+hi)/2

def constants(q,l,a):
    h=q-1;al,x,y,P,V=branch(q,l);A0=(1-al*al)*P**(h-1)
    b=a/q*A0-P**h-(3*h-int(a>0))*al*al*P**(h-1)-h*(h-1)*al**4*P**(h-2)
    c=-(h+2)/2*V**h-h*(h+1)/2*y*y*V**(h-1)
    D=(1+(2*h+1)*al*al)*P**(h-1)/q-V**h
    sigma=(1+(3*q+1)*y*y)/(2*(1-(2*q-1)*y*y))
    return b,c,D,sigma

def literal_vec(S,i,y):
    L=2*len(S)-1;A=[0]*(L+1);H=[j for j in range(len(S)) if i!=j]
    for k in range(len(S)):
        for I in combinations(H,k):
            for z in S[i]-{y}:
                for E in product(*(combinations(sorted(S[j]),2) for j in I)):
                    add(A,forced_vec(y,z,E,L))
    return tuple(A)

def test_exact():
    n=0
    for q in range(2,5):
        for d in range(3,6):
            for a in range(q):
                B=q*d-a;S=[set(range(d))-{j} if j<a else set(range(d)) for j in range(q)]
                assert spread_vec(q,B)==literal_vec(S,q-1,0 if a else d-1)
                n+=1
        for s in range(2,6):
            t=s+3;B=t+(q-1)*s;S=[set(range(s)) for j in range(q-1)]+[set(range(t))]
            assert nested_vec(q,B,s)==literal_vec(S,q-1,t-1)
            n+=1
    rng=Random(181002);count=0
    for q in range(2,5):
        for _ in range(60):
            m=rng.randrange(50,150);B=rng.randrange(q*4,2*q*isqrt(m));s=rng.randrange(2,(B-1)//q+1)
            v=spread_vec(q,B);u=nested_vec(q,B,s)
            # Exact recurrence decomposition and comparison, not a floating test.
            for a in [v,u]:
                A,R=key(m,a)
                from bounded_hub18 import Qval
                assert val(m,a)==A*Qval(m,len(a)-1)+R
            assert (key(m,v)>key(m,u))==(val(m,v)>val(m,u))
            count+=1
    print('literal forest vector comparisons:',n,'; exact polynomial decomposition/comparisons:',count)

def test_phase():
    checks=0;roundchecks=0
    for q in range(2,5):
        l=lambda_star(q)
        for m in (10**6,10**8,10**10):
            w=sqrt(m);mid=round(l*w)
            for B in range(mid-2,mid+4*q+12):
                a=(-B)%q;la=B/w;al,x,y,P,V=branch(q,la);b,c,D,sigma=constants(q,la,a)
                s=asym_min(q,m,B,w*y,0.015*w)
                assert abs(s-(w*y+sigma))<0.5+100/w,(q,m,B,s,w*y+sigma)
                roundchecks+=1
                vb=spread_vec(q,B);va=nested_vec(q,B,s)
                cb=float(normalized(m,vb));ca=float(normalized(m,va))
                pred_b=w*al*P**(q-1)+b;pred_a=w*x*V**(q-1)+c
                assert abs(cb-pred_b)<500/w and abs(ca-pred_a)<500/w
                b0,c0,D0,_=constants(q,l,a);pred=D0*(B-l*w)+(b0-c0)
                if abs(pred)>500/w:assert (cb>ca)==(pred>0),(q,m,B,cb-ca,pred)
                checks+=1
    print('critical correction diagnostics:',checks,'; shifted-rounding diagnostics:',roundchecks)
    for q in (2,3):
        l=lambda_star(q);b0,c0,D0,_=constants(q,l,0);b1,c1,D1,_=constants(q,l,1)
        tau0=(c0-b0)/D0;tau1=(c1-b1)/D1
        assert tau0-tau1>1
        target=(tau1+tau0-1)/2;B=q*100000-1;m=round(((B-target)/l)**2)
        signs=[]
        for BB in (B,B+1):
            al,x,y,P,V=branch(q,BB/sqrt(m));s=asym_min(q,m,BB,sqrt(m)*y,0.01*sqrt(m))
            signs.append(key(m,spread_vec(q,BB))>key(m,nested_vec(q,BB,s)))
        assert signs==[True,False],(q,m,B,signs)
        print('exact reentry witness q,m,B:',q,m,B)

def test_small_rational():
    for q in range(2,8):
        lo=Fraction({2:3302,3:2224,4:1847,5:1651,6:1530,7:1448}[q],1000);hi=lo+Fraction(1,1000)
        f=lambda u:(q-1)*u*u-(q+1)*u-1
        assert f(lo)<0<f(hi)
        if q>=4:assert ((1+hi)/2)**(q-1)<(1+q*lo)/(1+lo)
        else:assert ((1+lo)/2)**(q-1)>(1+q*hi)/(1+hi)
    # e^(3/2)<9/2 by terms 0..5 plus geometric majorant starting at term 6.
    eupper=sum(Fraction(3,2)**i/factorial(i) for i in range(6))+Fraction(3,2)**6/factorial(6)/(1-Fraction(3,14))
    assert eupper<Fraction(9,2)
    print('six rational transition-sign brackets and exponential bound PASS')

if __name__=='__main__':
    test_exact();test_phase();test_small_rational()
