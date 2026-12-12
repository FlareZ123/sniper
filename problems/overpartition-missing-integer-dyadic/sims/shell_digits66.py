#!/usr/bin/env python3
"""Exact integer diagnostics for the cross-shell digit theorem (Agent 66).
No numerical approximations; finite checks do not prove eventual periodicity.
"""
from math import gcd, isqrt
from functools import lru_cache
import argparse

@lru_cache(None)
def pp(n):
    z=n; a=[]; p=3
    while p*p<=z:
        if z%p==0:
            q=1
            while z%p==0:z//=p;q*=p
            a.append(q)
        p+=2
    if z>1:a.append(z)
    return tuple(a)

@lru_cache(None)
def idem(m):
    es=[0]
    for q in pp(m):
        c=m//q; a=c*pow(c,-1,q)
        es += [(e+a)%m for e in es]
    return tuple(es)

def B(j,m):
    Q=1<<j
    return sum(Q*e//m for e in idem(m))&1

def shell(k):
    for t in range(1,k//2+1):
        L=k-2*t
        yield L, k-t

def ann(L):
    return range(max(3,(1<<L)|1),1<<(L+1),2)

def A(k):
    return sum(B(j,m) for L,j in shell(k) for m in ann(L))&1

def C(k):
    return sum(B(k+1,m) for m in ann(k))&1

def P(k):
    return sum(len(pp(m))==1 for m in range(3,1<<(k-1),2))&1

def digit_I(k):
    return (1+P(k)+sum(B(j,m)^B(j+1,m) for L,j in shell(k) for m in ann(L)))&1

def euclid_I(k):
    M=1<<(k+1); X=M//2; E=0
    for z in range(1,X,2):
        a,b=z,M-z
        while a!=b:
            if a>b:a,b=b,a
            q=(b-1)//a
            E += 1-(a&1)
            b-=q*a
    assert E%2==1
    return ((E-1)//2)&1

def literal_odd_count(Q,x,y):
    return sum((Q-x*b)>0 and (Q-x*b)%y==0 and ((Q-x*b)//y)&1 for b in range(1,(Q-1)//x+1,2))

def pairs(m):
    return [(x,m//x) for x in range(1,isqrt(m)+1,2) if m%x==0 and x<m//x and gcd(x,m//x)==1]

def exact_period(m):
    r=2%m; a=1
    while r!=1:r=2*r%m;a+=1
    return a

def least_cyclic_period(xs):
    n=len(xs)
    return next(d for d in range(1,n+1) if n%d==0 and all(xs[i]==xs[(i+d)%n] for i in range(n)))

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-k',type=int,default=16);a=p.parse_args()
    count=0
    for m in range(3,200,2):
        assert sorted(idem(m))==[e for e in range(m) if e*(e-1)%m==0]
        for j in range(1,11):
            Q=1<<(j+1)
            total=sum(literal_odd_count(Q,x,y) for x,y in pairs(m))
            assert total%2==B(j,m)^B(j+1,m),(m,j,total)
            count+=1
    print('literal odd-solution digit identities:',count)
    vals={}
    for k in range(4,a.max_k+1):
        v=digit_I(k); vals[k]=v
        assert v==euclid_I(k),(k,v)
        assert v==(1+P(k)+A(k)+A(k+2)+C(k))%2
    for k in range(4,a.max_k-6):
        assert sum(vals[k+i] for i in range(8))%2 == (A(k)+A(k+1)+A(k+8)+A(k+9)+sum(P(k+i)+C(k+i) for i in range(8)))%2
    print('Euclid/potential checks:',len(vals),'eight-windows:',max(0,a.max_k-10),'values:', ''.join(str(v) for v in vals.values()))
    cnt=0
    for d in range(3,70,2):
        for j in range(1,10):
            # one block of d consecutive odd c, excluding nonunits
            h=sum(((1<<j)*pow(c,-1,d)//d)&1 for c in range(1,2*d,2) if gcd(c,d)==1)
            phi=sum(gcd(c,d)==1 for c in range(1,d))
            assert h%2==(phi//2)%2
            cnt+=1
    print('complete unit-block cancellations:',cnt)
    for m in range(3,100,2):
        h=exact_period(m);digits=[B(j,m) for j in range(1,h+1)]
        diff=[digits[i]^digits[(i+1)%h] for i in range(h)]
        r=2%m; s=1
        while r not in (1,m-1):r=2*r%m;s+=1
        assert all(diff[i]==diff[(i+s)%h] for i in range(h))
        if len(pp(m))==1:assert least_cyclic_period(diff)==s
    for e in range(1,10):
        m=3**e; h=2*3**(e-1)
        assert exact_period(m)==h
        n=sum((r&1)^((16*r%m)&1) for r in range(1,m) if r%3)
        assert abs(2*n-h)<=32
        print('3-power phase density:',m,n,h)

if __name__=='__main__':main()
