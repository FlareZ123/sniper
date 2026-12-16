#!/usr/bin/env python3
"""Independent exact ternary cyclic-code certificate, no DFT period eigenvector.
Polynomials F3[x] represented by two disjoint binary coefficient planes.
"""
from collections import Counter
from math import comb,isqrt
from itertools import product
import argparse

ZERO=(0,0); ONE=(1,0)
def add(a,b):
    u,v=a; s,t=b
    return ((u & ~(s|t)) | (s & ~(u|v)) | (v&t),
            (v & ~(s|t)) | (t & ~(u|v)) | (u&s))
def neg(a):return a[::-1]
def sub(a,b):return add(a,neg(b))
def shift(a,j):return (a[0]<<j,a[1]<<j)
def deg(a):return (a[0]|a[1]).bit_length()-1
def monic(a):return neg(a) if a[1]>>(deg(a))&1 else a

def divmod3(a,b):
    assert b!=ZERO
    d=deg(b); lead2=bool(b[1]>>d&1)
    q=[0,0]
    while deg(a)>=d:
        k=deg(a)-d
        q2=bool(a[1]>>(k+d)&1)^lead2
        q[q2]|=1<<k
        a=sub(a,shift(neg(b) if q2 else b,k))
    return tuple(q),a

def gcd(a,b):
    while b!=ZERO:a,b=b,divmod3(a,b)[1]
    return monic(a) if a!=ZERO else ZERO

def product_poly(a,b):
    p=ZERO
    for k in range(deg(b)+1):
        if b[0]>>k&1:p=add(p,shift(a,k))
        if b[1]>>k&1:p=add(p,shift(neg(a),k))
    return p

def bits(xs):return sum(1<<j for j in xs)
def prime(n):return n>1 and all(n%d for d in range(2,isqrt(n)+1))
def cosets(n):
    seen={0}; c=[]
    for i in range(1,n):
        if i in seen:continue
        cur=i; t=[]
        while cur not in seen:
            t.append(cur);seen.add(cur);cur=cur*3%n
        assert cur==i
        c.append(tuple(t))
    return c

def split_factors(n,C):
    # Each orbit sum B_i has values in F3 on every n-th root of unity.
    # Successive gcd splits separate them; completeness checked by degrees.
    R=(1<<n,1); fs=[R]
    for c in C:
        B=(bits(c),0); new=[]
        for f in fs:
            for k in range(3):
                d=gcd(f,sub(B,(ONE if k==1 else neg(ONE) if k==2 else ZERO)))
                if deg(d)>0:new.append(d)
        fs=new
        if len(fs)==len(C)+1:break
    assert sorted(map(deg,fs))==[1]+[len(C[0])]*len(C)
    assert len(set(fs))==len(fs)
    p=ONE
    for f in fs:p=product_poly(p,f)
    assert p==R
    return sorted(fs,key=lambda f:(deg(f),f))

def examine(n, full=True):
    assert prime(n) and n>3
    C=cosets(n); r=len(C); f=len(C[0]); assert all(len(c)==f for c in C)
    if f%2==0:return None
    fs=split_factors(n,C); nonzero=fs[1:]; assert fs[0]==(2,1) or fs[0]==(2,1) # x-1 monic is (2,1)
    cb=[bits(c) for c in C]; allbits=(1<<n)-1
    # Normalize constant coefficient to 1; simultaneous minus sign preserves ideal.
    witnessed={}; count=0
    for z in range(1<<r):
        # z means coefficient -1 on those coordinate cosets.
        if (n-2*f*z.bit_count())%3:continue
        negbits=bits([])
        for i,b in enumerate(cb):
            if z>>i&1:negbits|=b
        word=(allbits^negbits,negbits); count+=1
        m=0
        for i,h in enumerate(nonzero):
            if divmod3(word,h)[1]!=ZERO:m|=1<<i
        witnessed.setdefault(m,z)
    # Exact upward closure without testing any non-witnessed code.
    U=set(witnessed)
    for i in range(r):U |= {m|1<<i for m in U}
    minima=sorted(m for m in witnessed if not any(w!=m and w&m==w for w in witnessed))
    ub=(1<<r)-len(U); pred=sum(comb(r,j) for j in range(r//2+1))
    out=dict(n=n,f=f,r=r,zero_sum_fixed_words=count,witnessed=len(witnessed),minimal_count=len(minima),minimum_weight=min(map(int.bit_count,witnessed)) if witnessed else None,full_upper=len(U),N_upper=ub,predicted=pred,counts=[sum(m.bit_count()==k for m in U) for k in range(r+1)])
    if full:out.update(factors=fs,minima=minima,witness_patterns=[(m,witnessed[m]) for m in minima],reps=[c[0] for c in C])
    return out

def main():
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=431);p.add_argument('--scan',type=int,default=0);p.add_argument('--max-r',type=int,default=16);a=p.parse_args()
    if a.scan:
        for n in range(5,a.scan+1,2):
            if prime(n):
                C=cosets(n)
                if len(C[0])%2 and len(C)<=a.max_r:
                    print(examine(n,False),flush=True)
    else:print(examine(a.n))
if __name__=='__main__':main()
