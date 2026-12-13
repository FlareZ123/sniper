#!/usr/bin/env python3
"""Exact bounded thick-order remainder, 23<=P<200. Standard library only."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb, gcd, isqrt, lcm, prod

def prime(p):
    return p >= 2 and all(p%d for d in range(2,isqrt(p)+1))

@lru_cache(None)
def factor(n):
    f={}
    for p in range(2,isqrt(n)+1):
        while n%p==0:
            f[p]=f.get(p,0)+1
            n//=p
    if n>1:f[n]=1
    return f

def N(r,m,s,a):
    return ((m-2)*(a*(a-1)*(m-1-s)+(r-a)*(r-a-1)*s)
            -2*r*(r-1)*s*(m-1-s))

def coarse():
    c=Counter(); phase=[]; near=[]; exact=[]
    for r in range(5,200,2):
        if not prime(r):continue
        for m in range(23,3000,2):
            n=r*m; f=factor(n);P=max(f)
            if not 23<=P<200 or n<P*P or len(f)==1:continue
            if m>=200 and m**3>400000*r*r:continue
            for s in range(max(7,7*P//r),min((m-1)//2,15 if m>=200 else 100)+1):
                if (s+1)*r-1<=7*P or s*r>(n-3)//2:continue
                c['profiles']+=1
                B=comb(m-3,s-1);U3=comb(m//3,s//3);U5=comb(m//5,s//5)
                K=min((s+1)*r-1,(n-3)//2)
                E=min((n+K)*K*U3,(2*K*r+K*(K+1))*U3+n*K*U5,
                      ((6*r*(r-1) if n%3==0 else 0)+K*(K+1))*U3+n*K*U5)
                L=2*s*(m-1-s)*E//B
                if 2*E>=B:phase.append((r,m,s))
                for a in range(1,r+1):
                    k=r*s+a-1
                    if not 7*P<k<=(n-3)//2:continue
                    x=N(r,m,s,a)
                    if x==0:exact.append((r,m,s,a))
                    elif abs(x)<=L:near.append((r,m,s,a))
    assert (c['profiles'],len(phase),len(near),len(exact))==(198868,153,10,3)
    print('coarse profiles',c['profiles'],'phase',len(phase),'near',len(near),'exact',len(exact))
    return set(phase+[x[:3] for x in near])

def parts(a,lo=1):
    if not a:yield ()
    else:
        for b in range(lo,a+1):
            for rest in parts(a-b,b):yield (b,)+rest

def divisors(n):return [d for d in range(1,n+1) if n%d==0]

def types(m):
    f=factor(m)
    for z in product(*(list(parts(e)) for e in f.values())):
        if 3 in f and len(z[list(f).index(3)])!=1:continue
        yield tuple(p**a for p,part in zip(f,z) for a in part)

def ordercounts(H):
    E=lcm(*H);A={}
    for d in divisors(E):
        A[d]=prod(gcd(d,x) for x in H)-sum(v for q,v in A.items() if d%q==0)
    return A

def coeff_bound(n,Q,v):
    if v<0:return 0
    if n==Q:return v+1
    a=n//Q-2;b=v//Q
    return min(Q,v+1)*comb(a,b) if b<=a else 0

def sharp(profiles):
    c=Counter(); phase=[];near=[];roots=[]
    for r,m,s in sorted(profiles):
        n=r*m;P=max(factor(n))
        assert r==P and m%r!=0
        for H in types(m):
            A=ordercounts(H);E=r*lcm(*H)
            for a in range(1,r+1):
                k=r*s+a-1
                if not 7*r<k<=(n-3)//2:continue
                c['type-size']+=1
                J=sum(cnt*sum(coeff_bound(n,r*d,k-d*v) for v in range(1,r))
                      for d,cnt in A.items() if d>1)
                K=sum(coeff_bound(n,E,k-i) for i in range(1,min(E,k+1)) if gcd(i,E)==1)
                err=J+2*K;B=comb(m-3,s-1);x=N(r,m,s,a)
                if 2*err>=B:phase.append((r,m,s,a,H))
                if x==0:roots.append((r,m,s,a,H))
                elif abs(x)*B<=2*s*(m-1-s)*err:near.append((r,m,s,a,H))
    assert (c['type-size'],len(phase),len(near),len(roots))==(7180,112,1,0)
    assert Counter((r,m,H) for r,m,s,a,H in phase)==Counter({(23,25,(5,5)):68,(23,25,(25,)):22,(23,27,(27,)):22})
    print('sharp type-sizes',c['type-size'],'phase',len(phase),'near',len(near),'exact',len(roots))
    return set(phase+near)

@lru_cache(None)
def root_mod(n):
    L=next(i*n+1 for i in range(2,10000,2) if prime(i*n+1))
    for z in range(2,L):
        g=pow(z,(L-1)//n,L)
        if all(pow(g,n//p,L)!=1 for p in factor(n)):
            assert pow(g,n,L)==1
            return L,g
    raise AssertionError(n)

@lru_cache(None)
def setup(n,m,k,eta):
    L,g=root_mod(n);b=next(x for x in range(n) if x%m==1 and x%(n//m)==0)
    vals=[pow(g,i,L) for i in range(n)];coeff=[]
    for c in range(1,n):
        d=gcd(c,n)
        if eta%d:continue
        Q=n//d;i0=(eta//d)*pow(c//d,-1,Q)%Q
        assert i0
        rho=vals[c*b%n]
        if rho!=1:den=pow(1-rho,-1,L)
        W=0
        for h in range(k//Q+1):
            wh=(-1)**h*comb(n//Q,h)
            for i in range(i0,k-h*Q+1,Q):
                z=k-h*Q-i+1
                S=z if rho==1 else (1-pow(rho,z,L))*den
                W=(W+wh*S)%L
        if W:coeff.append((c,W))
    return L,vals,coeff

def moment(n,m,k,eta,t):
    L,vals,coeff=setup(n,m,k,eta)
    return sum(W*vals[-c*t%n] for c,W in coeff)%L

def literal_fourier(rows):
    ks=set()
    for p,m,s,a,H in rows:
        assert p==23 and m in (25,27)
        k=p*s+a-1;q=5 if m==25 else 3
        if q==5:assert N(q,p*m//q,k//q,k%q+1)!=0
        if len(H)!=1:continue
        if (k+1)%q==0:ks.add((p,m,k,q))
    assert len(ks)==11
    cnt=0
    for p,m,k,q in sorted(ks):
        n=p*m
        for t in range(n):
            if (2*t+1)%q:continue
            cnt+=1
            assert moment(n,m,k,p,t)!=moment(n,m,k,p+m,t),(n,k,t)
    assert cnt==1909
    print('finite cyclic sizes',len(ks),'targets',cnt,'all rejected')

def largest_scalar_roots():
    orders=profiles=0;roots=[]
    for p in range(23,200,2):
        if not prime(p):continue
        for m in range(p,4000,2):
            if m**3>=1000000*p*p:break
            n=p*m;f=factor(n)
            if max(f)!=p or len(f)==1:continue
            orders+=1;A=2*p*(p-1)
            for a in range(2,p):
                profiles+=1;B=-(p-1)*((p+2*a)*m-4*a);C=a*(a-1)*(m-1)*(m-2)
                disc=B*B-4*A*C
                if disc<0:continue
                d=isqrt(disc)
                if d*d!=disc:continue
                for num in {-B+d,-B-d}:
                    if num%(2*A):continue
                    s=num//(2*A);k=p*s+a-1
                    if not 7*p<k<=(n-3)//2:continue
                    assert N(p,m,s,a)==0
                    bad=[r for r in f if r!=p and (k+1)%r and (r==3 or N(r,n//r,k//r,k%r+1)!=0)]
                    assert bad,(p,m,s,a)
                    roots.append((p,m,a,s,k,min(bad)))
    assert (orders,profiles,len(roots))==(18521,2444703,15)
    print('largest scalar orders',orders,'digit profiles',profiles,'roots',len(roots),'all rejected')
    for row in roots:print(*row)

if __name__=='__main__':
    literal_fourier(sharp(coarse()))
    largest_scalar_roots()
