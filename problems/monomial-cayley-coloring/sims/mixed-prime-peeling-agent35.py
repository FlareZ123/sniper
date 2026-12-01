#!/usr/bin/env python3
"""Exact certificate for two ordered mixed-prime supports (SymPy proposals checked)."""
from fractions import Fraction as Q
from functools import lru_cache
from math import gcd,lcm,isqrt,prod
import sympy as s
x=s.symbols('x')
F=(1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1)
f=sum(a*x**i for i,a in enumerate(F))
INITIAL=[(2,1023),(3,59048),(5,406901),(7,282475248)]
SUPPORTS=[
[73,127,761,67,103,983,101,113,131,179,743,211,967,229,241,373,269,331,673,929,347,379,419,503,509,523,541,977,547,599,601,631,647,691,701,727,733,809,823,829,863,883,907,941,997],
[673,23,977,547,37,67,79,103,983,101,113,401,127,131,179,211,229,241,373,269,271,331,929,347,379,419,503,509,523,599,601,647,691,701,727,733,809,823,829,863,883,907,941,997]]
@lru_cache(None)
def factors(n):
    n=int(n); fs={int(p):int(e) for p,e in s.factorint(n).items()}
    assert prod(p**e for p,e in fs.items())==n
    for p in fs: certify_prime(p)
    return fs
@lru_cache(None)
def certify_prime(n):
    assert n>=2
    if n==2:return
    fs=factors(n-1)
    # Lucas' criterion, requiring a witness, not a probable-prime test.
    a=next((a for a in range(2,min(n,10000)) if pow(a,n-1,n)==1 and all(gcd(pow(a,(n-1)//q,n)-1,n)==1 for q in fs)),None)
    assert a is not None, n

def mul(a,b,g,m):
    d=len(g)-1;c=[0]*(2*d-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]=(c[i+j]+u*v)%m
    for j in range(2*d-2,d-1,-1):
        v=c[j]
        for i,t in enumerate(g[:-1]):c[j-d+i]=(c[j-d+i]-v*t)%m
    return tuple(c[:d])
def power(n,g,m):
    d=len(g)-1
    a=(-g[0]%m,) if d==1 else (0,1)+(0,)*(d-2)
    r=(1,)+(0,)*(d-1)
    while n:
        if n&1:r=mul(r,a,g,m)
        n//=2
        if n:a=mul(a,a,g,m)
    return r
def trim(a):
    a=list(a)
    while a and a[-1]==0:a.pop()
    return a
def rem(a,b,p):
    a=trim([v%p for v in a]);b=trim([v%p for v in b]);assert b
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        c=a[-1]*inv%p;k=len(a)-len(b)
        for j,v in enumerate(b):a[k+j]=(a[k+j]-c*v)%p
        a=trim(a)
    return a
def pgcd(a,b,p):
    a=trim([v%p for v in a]);b=trim([v%p for v in b])
    while b:a,b=b,rem(a,b,p)
    return len(a)-1

def ordinary_mul(a,b,p):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]=(c[i+j]+u*v)%p
    return tuple(c)
def sub(a,b,p):
    assert len(a)==len(b)
    return tuple((u-v)%p for u,v in zip(a,b))
def reciprocal(g,p):return tuple(t*pow(g[0],-1,p)%p for t in reversed(g))
def val(n,p):
    v=0
    while n%p==0:n//=p;v+=1
    return v
@lru_cache(None)
def groups(p):
    certify_prime(p)
    leading,fac=s.factor_list(f,modulus=p)
    assert int(leading)%p==1
    gs=[];product=(1,)
    for g,m in fac:
        assert m==1
        g=tuple(int(s.Poly(g,x,modulus=p).nth(i))%p for i in range(s.degree(g,x)+1))
        assert g[-1]==1 and g[0]!=0
        n=len(g)-1;xx=power(1,g,p)
        assert power(p**n,g,p)==xx
        for l in factors(n):assert pgcd(g,sub(power(p**(n//l),g,p),xx,p),p)==0
        gs.append(g);product=ordinary_mul(product,g,p)
    assert product==tuple(a%p for a in F) and len(set(gs))==len(gs)
    G=set(gs);out=[]
    while G:
        g=min(G);G.remove(g);g1=reciprocal(g,p);d=len(g)-1;self=g==g1
        if self:
            assert d%2==0;d//=2;bound=p**d+1
        else:
            assert g1 in G;G.remove(g1);bound=p**d-1
        h=bound;one=(1,)+(0,)*(len(g)-2);fs=factors(bound)
        for l in fs:
            while h%l==0 and power(h//l,g,p)==one:h//=l
        assert power(h,g,p)==one
        for l in fs:
            if h%l==0:assert power(h//l,g,p)!=one
        out.append((g,self,d,h))
    h=lcm(*(a[3] for a in out));lift=power(h,F,p*p)
    assert all((v-(i==0))%p==0 for i,v in enumerate(lift))
    b=[((v-(i==0))//p)%p for i,v in enumerate(lift)]
    assert pgcd(F,b,p)==0
    return tuple(out),h

def check(support):
    prior=list(INITIAL);count=0;worst=(Q(0),0);high=Q(0)
    assert len(set(support))==len(support)
    for p in support:
        G,h0=groups(p);G=list(G);L=lcm(*(h for _,h in prior));assert L%p!=0
        beta=Q(p-3,3*(p-1))-Q(1,1000)
        assert 0<beta<Q(1,3)
        hp=Q(1,p)+Q(p-1,p)*beta;assert hp<Q(1,3);high=max(high,hp)
        while G:
            rows=[]
            for i,(g,self,d,h) in enumerate(G):
                other=lcm(L,*(v[3] for j,v in enumerate(G) if i!=j))
                D=gcd(h,other*prod(q**val(h,q) for q,_ in prior))
                q=p**d;w=isqrt(q)+(isqrt(q)**2!=q)
                rows.append((Q(D+2*w,h),i))
            z,i=min(rows);assert z<beta**2,(p,z,beta)
            count+=1;worst=max(worst,(z,p));G.pop(i)
        prior.append((p,h0))
    print('support',len(prior),'groups',count,'max squared bound',worst,'max high bound',high,flush=True)
    return set(p for p,_ in prior)
if __name__=='__main__':
    A,B=[check(t) for t in SUPPORTS]
    print('union size (not a single supported family)',len(A|B))
