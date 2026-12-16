#!/usr/bin/env python3
"""Exact independent diagnostic of dyadic moving-annulus valuation layers."""
from collections import Counter
from math import gcd,isqrt

def valuation2(a):
    assert a>0
    return (a&-a).bit_length()-1

def literal(j):
    X=1<<j
    counts=Counter()
    for u in range(1,X):
        for b in range(max(u+1,X-u+1),X):
            m=u+b
            if m%2==0 or (X*X-u*u)%m:continue
            a,c=X-u,X-b
            d,e=gcd(a,m),gcd(c,m)
            assert d*e==m and gcd(d,e)==1
            A,B=a//d,c//e
            if A%2:d,e,A,B=e,d,B,A
            assert A%2==0 and B%2==1
            alpha,beta=A//2,B
            x,y=(d-beta)//2,e-2*alpha
            assert min(alpha,beta,x,y)>0 and y%2==1
            assert (x+beta)*(y+4*alpha)==X+alpha*beta and x*y>alpha*beta
            v=valuation2(alpha*beta)
            T=(alpha*beta)>>v
            p=x+beta;q=y+4*alpha
            assert valuation2(p)==v
            w=(alpha*p)>>(2*v)
            assert w>0 and w%2==1
            counts[v,w,T]+=1
    assert all(c==1 for c in counts.values())
    return counts

def cutoff(h,r,w):
    H=1<<h;L=1<<(r-2)
    assert w>0 and w%2 and w<L
    return (isqrt(H*H*L*(L-w)-1)-H*(L-w))//(2*L)

def formula(j):
    C=Counter()
    for v in range((j-3)//2+1):
        h=j-v;r=j-2*v;H=1<<h
        for w in range(1,1<<(r-2),2):
            B=cutoff(h,r,w)
            for T in range(1,B+1,2):
                if T*(H+T)%w:continue
                a=gcd(T,w);p0=w//a;beta=T//a
                assert (H+T)%p0==0
                q=(H+T)//p0;alpha=(1<<v)*a;p=(1<<v)*p0
                x=p-beta;y=q-4*alpha
                assert x>0 and y>0 and y%2 and x*y>alpha*beta
                assert p*q==(1<<j)+alpha*beta
                d=2*x+beta;e=y+2*alpha;m=d*e
                X=1<<j;u,b=sorted((X-d*2*alpha,X-e*beta))
                assert 0<u<b<X and X<m<2*X and m%2 and (X*X-u*u)%m==0
                C[v,w,T]+=1
    return C

def top_odd_count(h):
    H=1<<h
    B=(isqrt(2*H*H-1)-H)//4
    return max(0,(B+1)//2)

def top_even_count(h):
    H=1<<h
    B=(isqrt(12*H*H-1)-3*H)//8
    c=max(0,(B+1)//2)
    N=1<<(h-4)
    excluded=(N+2)//3 if h%2==0 else (N-2)//3
    assert (N-excluded)%2==0
    return c+N-excluded

if __name__=='__main__':
    total=0
    for j in range(1,12):
        A=literal(j);B=formula(j)
        assert A==B,(j,A-B,B-A)
        if j>=3:
            v=(j-3)//2;h=j-v
            top=sum(c for (vv,w,T),c in A.items() if vv==v)
            pred=top_odd_count(h) if j%2 else top_even_count(h)
            assert top==pred,(j,top,pred)
        total+=len(A)
        print(j,len(A),sum(c for (v,w,T),c in A.items() if v==(j-3)//2))
    print('PASS literal bijection through j=11, distinct triples',total)
    for h in range(4,301):
        assert top_odd_count(h)==(cutoff(h,3,1)+1)//2
        assert (top_even_count(h)&1)==((cutoff(h,4,1)+1)//2)&1
        assert cutoff(h,4,3)==(1<<(h-3))-1
    print('PASS exact top-layer formula checks h=4..300')
