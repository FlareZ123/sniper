#!/usr/bin/env python3
"""All-parameter sumset cardinalities via canonical coin rectangles."""
from math import gcd, comb
import argparse

def thresholds(a,b):
    assert 1<a<b
    q,r=divmod(b,a)
    period=a//gcd(a,r)
    Y=[None]*a
    T=[None]*a
    yf=tf=a
    for t in range(1,period+1):
        u,v=divmod(t*r,a)
        d=t*(q+r-1)-(a-1)*u
        assert d>0
        if v<yf:
            Y[v:yf]=[t*q+u]*(yf-v)
            yf=v
        if d>=a-1 and yf>0:
            Y[:yf]=[t*q+u+1]*yf
            yf=0
        if v and d<a-1 and a-v<tf:
            T[a-v:tf]=[t]*(tf-(a-v))
            tf=a-v
    assert yf==0 and all(y>0 for y in Y)
    return Y,T

def B2(n): return comb(n+2,2) if n>=0 else 0
def B3(n): return comb(n+3,3) if n>=0 else 0

def value(h,a,b):
    assert h>=0
    Y,T=thresholds(a,b)
    return sum(B2(h-x)-B2(h-x-y)-(B2(h-x-t)-B2(h-x-y-t) if t is not None else 0)
               for x,(y,t) in enumerate(zip(Y,T)))

def remainder_one(h,a,q):
    m=(a-2+q)//q
    return (B3(h)-B3(h-a)-B3(h-q-1)+B3(h-q-a)-B2(h-q*m-1)
            -(m-1)*(B2(h-a)-B2(h-a-q)))

def hilbert_numerator(a,b,s=1):
    Y,T=thresholds(a,b) if s==1 else all_s(a,b,s)
    Q={}
    for x,(y,t) in enumerate(zip(Y,T)):
        c=(x+s-1)//s
        for j in range(y):
            Q[c+j]=Q.get(c+j,0)+1
            if t is not None: Q[c+j+t]=Q.get(c+j+t,0)-1
    return {d:v for d,v in Q.items() if v}

def profiles(hmax,a,b):
    Y,T=thresholds(a,b)
    vals=[]
    for h in range(hmax+1):
        vals.append(sum(B2(h-x)-B2(h-x-y)-(B2(h-x-t)-B2(h-x-y-t) if t is not None else 0)
                    for x,(y,t) in enumerate(zip(Y,T))))
    return vals

def brute(hmax,a,b):
    sums={0}
    vals=[1]
    for h in range(1,hmax+1):
        sums={n+d for n in sums for d in (0,1,a,b)}
        vals.append(len(sums))
    return vals

def all_s(a,b,s):
    assert 1<=s<a<b
    q,r=divmod(b,a)
    P=a//gcd(a,r)
    C=lambda x:(x+s-1)//s
    Y,T=[],[]
    for x in range(a):
        y=None;tmin=None
        for t in range(1,P+1):
            u,v=divmod(t*r,a)
            e=int(x<v)
            xf=x-v+a*e
            w=t*q+u+e
            if y is None and t-w+C(xf)-C(x)<=0:
                y=w
            e=int(x+v>=a)
            xb=x+v-a*e
            w=t*q+u+e
            if tmin is None and w-t+C(xb)-C(x)<0:
                tmin=t
        assert y is not None
        Y.append(y);T.append(tmin)
    return Y,T

def value_s(h,a,b,s):
    Y,T=all_s(a,b,s)
    C=lambda x:(x+s-1)//s
    return sum(B2(h-C(x))-B2(h-C(x)-y)-(B2(h-C(x)-t)-B2(h-C(x)-y-t) if t is not None else 0) for x,(y,t) in enumerate(zip(Y,T)))

def test():
    n=0
    for a in range(2,31):
        for b in range(a+1,4*a+11):
            hmax=45
            got=profiles(hmax,a,b); want=brute(hmax,a,b)
            assert got==want,(a,b,[(h,x,y) for h,(x,y) in enumerate(zip(got,want)) if x!=y][:1])
            Y,T=thresholds(a,b)
            assert sum(y for y,t in zip(Y,T) if t is None)==b,(a,b,Y,T)
            assert (Y,T)==all_s(a,b,1)
            if b%a==1:
                assert got==[remainder_one(h,a,b//a) for h in range(hmax+1)]
            Q=hilbert_numerator(a,b)
            assert sum(Q.values())==b
            D=max(Q)
            intercept=sum((1-d)*v for d,v in Q.items())
            for h in range(hmax+1):
                assert got[h]==sum(v*max(h-d+1,0) for d,v in Q.items())
                if h>=D-1: assert got[h]==b*h+intercept
            if 0<=D-2<=hmax: assert got[D-2]!=b*(D-2)+intercept
            n+=hmax+1
    print('four-element exact profiles:',n,'(including h=0)')
    n=0
    for a in range(2,14):
        for b in range(a+1,3*a+5):
            for s in range(1,a):
                Y,T=all_s(a,b,s)
                C=lambda x:(x+s-1)//s
                A=[*range(s+1),a,b]
                sums={0}
                for h in range(25):
                    got=sum(B2(h-C(x))-B2(h-C(x)-y)-(B2(h-C(x)-t)-B2(h-C(x)-y-t) if t is not None else 0) for x,(y,t) in enumerate(zip(Y,T)))
                    assert got==len(sums),(s,a,b,h,got,len(sums))
                    n+=1
                    sums={x+d for x in sums for d in A}
                assert sum(y for y,t in zip(Y,T) if t is None)==b
    print('interval-prefix exact profiles:',n)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('args',type=int,nargs='*');ns=p.parse_args()
    if ns.test: test()
    elif len(ns.args)==3: print(value(*ns.args))
