#!/usr/bin/env python3
"""Exact diagnostics for centered cyclic-square ambiguity; no finite proof premise."""
from itertools import product
from math import gcd,isqrt
from random import Random
import sympy as sp

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def split2(n):
    m=1
    while n%2==0: m*=2; n//=2
    return m,n

def unique(n,full=False):
    m,q=split2(n)
    if not full: return prime(n) or q==1 or n in (6,9)
    if m>1: return q==1 or (prime(q) and q%4==3)
    return prime(n) or (isqrt(n)**2==n and prime(isqrt(n)) and isqrt(n)%4==3)

def cyc(a,b):
    n=len(a)
    return tuple(sum(a[i]*b[(j-i)%n] for i in range(n)) for j in range(n))

def valid(s):
    n=len(s)
    return s[0]==0 and all(x in (-1,0,1) for x in s) and all(s[i]==s[-i%n] for i in range(n)) and (n%2 or s[n//2]!=0)

def key(s): return tuple(x!=0 for x in s),cyc(s,s)

def exhaustive(n,full):
    ranges=[(1,-1) if full or 2*i==n else (0,1,-1) for i in range(1,n//2+1)]
    cache={};count=0;collision=False
    for v in product(*ranges):
        if next((x for x in v if x),0)<0: continue
        s=[0]*n
        for i,x in enumerate(v,1): s[i]=s[-i%n]=x
        assert valid(s)
        k=key(s);count+=1
        if k in cache: collision=True
        else: cache[k]=s
    assert collision!=unique(n,full),(n,full,collision)
    return count

def periodic(n,m,a,b):
    u=[int(i%m in (a%m,-a%m)) for i in range(n)]
    v=[0]*n
    for i,x in ((b,1),(b+m,-1)):
        v[i]=v[-i%n]=x
    return u,v

def arbitrary_witness(n):
    m,q=split2(n)
    if m>1:
        if m>=4:return periodic(n,m,m//2,1)
        u=[i%2 for i in range(n)];v=[0]*n
        for i,x in ((2,1),(4,-1)):v[i]=v[-i%n]=x
        return u,v
    m=max(i for i in range(2,n) if n%i==0)
    return periodic(n,m,2,1)

def full_witness(n):
    m,q=split2(n)
    d=next((d for d in range(5,q+1,4) if q%d==0 and n//d>1),None)
    if d is not None:
        m=n//d;u=[int(i%m!=0) for i in range(n)];v=[0]*n
        for i in range(1,(d+1)//2):v[i*m]=v[-i*m%n]=1 if i<=(d-1)//4 else -1
        return u,v
    # Odd N with distinct prime factors: direct-product axis/interior split.
    a=next(a for a in range(2,n) if n%a==0 and gcd(a,n//a)==1);b=n//a
    def antisym(i,k):return 0 if i==0 else (1 if 2*i<k else -1)
    u=[int(i%b==0)-int(i%a==0) for i in range(n)]
    v=[antisym(i%a,a)*antisym(i%b,b) for i in range(n)]
    return u,v

def deck(a):
    """Literal connected-set compositions via intervals and cycle complements."""
    r=len(a);p=2*r+1;n=p+2
    path=[v for x in a for v in (x,1-x)]
    # root x=0, inner y=1, leaf x=0; entries are (size,ycount)
    out=[[0]*(k+1) for k in range(n+1)]
    def add(k,j):out[k][j]+=1
    for i in range(2*r):
        y=0
        for j in range(i,2*r):y+=path[j];add(j-i+1,y)
    for k,j in ((1,1),(1,0),(2,1)):add(k,j)
    for length,y in [(0,0)]+[(j-i+1,sum(path[i:j+1])) for i in range(2*r) for j in range(i,2*r)]:
        for k,b in ((1,0),(2,1),(3,1)):add(2*r-length+k,r-y+b)
    return out

def even_queries(r):
    if r%2:return [2*j for j in range(1,(r+1)//2+1)]
    return [2*(r+1-t) for t in range(1,r//2+1)]

def check_pair(n,u,v,full):
    assert all(not(a and b) for a,b in zip(u,v)) and any(u) and any(v)
    assert not any(cyc(u,v))
    s=[a+b for a,b in zip(u,v)];t=[a-b for a,b in zip(u,v)]
    assert valid(s) and valid(t) and key(s)==key(t)
    if full: assert all(s[1:])
    b=[0]*n
    for i in range(1,(n+1)//2):
        if not s[i]:b[i]=1;b[-i%n]=-1
    a=[(s[i]+b[i]+1)//2 for i in range(1,n)]
    c=[(t[i]+b[i]+1)//2 for i in range(1,n)]
    assert a!=c and a!=[1-x for x in c[::-1]]
    A,C=deck(a),deck(c)
    for k in even_queries(n-1):assert A[k]==C[k],(n,k)
    assert A!=C
    m,q=split2(n);p=isqrt(n)
    if full and (m>1 and prime(q) or m==1 and p*p==n and prime(p)):
        j=m if m>1 else p
        assert A[2*j+1]!=C[2*j+1]

def check_signlocks():
    z=sp.Symbol("z");rng=Random(79);tests=forced=0
    for n in range(3,29):
        divs=[d for d in range(1,n+1) if n%d==0]
        factors={d:sp.Poly(sp.cyclotomic_poly(d,z),z,domain=sp.QQ) for d in divs}
        m,q=split2(n)
        for trial in range(8):
            s=[0]*n
            for i in range(1,n//2+1):
                x=rng.choice((1,-1) if trial%2 or 2*i==n else (0,1,-1));s[i]=s[-i%n]=x
            assert valid(s)
            F=sp.Poly.from_list(s[::-1],z,domain=sp.QQ)
            K=sp.Poly.from_list([int(x!=0) for x in s[::-1]],z,domain=sp.QQ)
            roots={d:F.rem(A) for d,A in factors.items() if not F.rem(A).is_zero}
            signs={d:rng.choice((1,-1)) for d in roots}
            roots={d:signs[d]*v for d,v in roots.items()}
            for i,d in enumerate(roots):
                A=factors[d];v=roots[d];ka=K.rem(A)
                for e in list(roots)[i+1:]:
                    B=factors[e];w=roots[e];kb=K.rem(B)
                    inv=A.invert(B);ra=(v-ka).mul_ground(sp.Rational(1,2))
                    feasible=[]
                    for sign in (1,-1):
                        rb=(sign*w-kb).mul_ground(sp.Rational(1,2))
                        x=ra+A*((rb-ra)*inv).rem(B)
                        if all(c.q==1 for c in x.all_coeffs()):feasible.append(sign)
                    assert signs[d]*signs[e] in feasible
                    tests+=1
                    if len(feasible)==1:forced+=1
                    dd,ee=split2(d)[1],split2(e)[1]
                    if dd==ee:
                        h=sp.Poly(sp.cyclotomic_poly(dd,z),z,modulus=2)
                        k=sp.Poly(K.as_expr(),z,modulus=2)
                        if not k.rem(h).is_zero:assert len(feasible)==1
    return tests,forced

def main():
    ex=sum(exhaustive(n,False) for n in range(3,21))
    fu=sum(exhaustive(n,True) for n in range(3,27))
    a=f=0
    for n in range(3,101):
        if not unique(n):check_pair(n,*arbitrary_witness(n),False);a+=1
        if not unique(n,True):check_pair(n,*full_witness(n),True);f+=1
    tests,forced=check_signlocks()
    print(f'PASS {ex} general and {fu} full-support exact square keys; {a} general and {f} full-support literal deck collision witnesses; {tests} pair-CRT tests, {forced} forced relative signs')
if __name__=='__main__':main()
