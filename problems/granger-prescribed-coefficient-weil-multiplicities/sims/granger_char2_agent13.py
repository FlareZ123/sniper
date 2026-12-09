#!/usr/bin/env python3
"""Independent exact enumeration of trace/subtrace for F_(2^(rn))/F_(2^r).
No third-party packages.  Check n=2 mod 4 formula for small r,n.
"""
from collections import Counter

def mul(a,b,f,m):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a>>m: a^=f
    return z

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a

def irreducible(f,m):
    x=rem(2,f); y=x
    for i in range(1,m+1):
        y=mul(y,y,f,m)
        if i<=m//2 and gcd(x^y,f)!=1:return False
    return y==x

def field(m):
    f=next(f for f in range((1<<m)|1,1<<(m+1),2) if irreducible(f,m))
    # Squaring is F2-linear, hence table via basis images.
    b=[mul(1<<j,1<<j,f,m) for j in range(m)]
    sq=[0]*(1<<m)
    for i in range(1,1<<m):
        l=i&-i;sq[i]=sq[i^l]^b[l.bit_length()-1]
    return f,sq

def census(r,n):
    m=r*n; q=1<<r; size=1<<m
    f,sq=field(m)
    def frob(x):
        for _ in range(r):x=sq[x]
        return x
    qpow=[frob(x) for x in range(size)]
    def abs_trace(x):
        z=0
        for _ in range(r):z^=x;x=sq[x]
        assert z in (0,1)
        return z
    subfield=[x for x in range(size) if qpow[x]==x]
    assert len(subfield)==q
    ct=Counter()
    for x in range(size):
        a=b=0;y=x
        for _ in range(n):
            b^=mul(a,y,f,m);a^=y;y=qpow[y]
        ct[a,b]+=1
    assert sum(ct.values())==size
    assert all(a in subfield and b in subfield for a,b in ct)
    if n%4==2:
        lam=((-1)**r)*q*q;k=(n-2)//4
        errors=set()
        for u in subfield:
            for t in subfield:
                if u:
                    den=sq[u];z=1
                    # den^(q-2) in the subfield
                    for j in range(q-2):z=mul(z,den,f,m)
                    eps=(-1)**abs_trace(mul(t,z,f,m))
                    predicted=q**(n-2)-eps*lam**k
                else:predicted=q**(n-2)
                assert ct[u,t]==predicted,(r,n,u,t,ct[u,t],predicted)
                errors.add(ct[u,t]-q**(n-2))
        for t in subfield:
            predicted=q**(n-1)-(q-1 if t==0 else -1)*lam**k
            assert sum(ct[u,t] for u in subfield)==predicted
        print(f'r={r} n={n}: all {q*q} pairs and {q} subtraces PASS; errors {sorted(errors)}')
    return len(ct),size

if __name__=='__main__':
    total=0;cells=0
    for r,n in [(1,2),(1,6),(1,10),(1,14),(2,2),(2,6),(3,2),(4,2),(5,2),(6,2)]:
        c,s=census(r,n);total+=s;cells+=(1<<r)**2+(1<<r)
    print(f'PASS {total} elements, {cells} exact pair/subtrace counts')
