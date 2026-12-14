#!/usr/bin/env python3
"""Exact checks of the Dowling closed generating function, sharp upper rate,
and positive proper-truncation formula. Python standard library only.
"""
from fractions import Fraction as Q
from math import factorial, comb
from functools import lru_cache

@lru_cache(None)
def c(s):
    return tuple(Q(s,2)**min(i,s-i)/factorial(min(i,s-i)) for i in range(s+1)) if s else (Q(1),)
@lru_cache(None)
def beta(s):
    return tuple(Q(s,2)**min(i,s-1-i)/factorial(min(i,s-1-i)) for i in range(s))
def mul(f,g):
    out=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g):out[i+j]+=a*b
    return tuple(out)
def add(f,g):
    out=[0]*max(len(f),len(g))
    for i,a in enumerate(f):out[i]+=a
    for i,a in enumerate(g):out[i]+=a
    return tuple(out)
def sc(f,w):return tuple(w*a for a in f)
@lru_cache(None)
def rising(a,k):
    r=Q(1)
    for j in range(k):r*=a+j
    return r
@lru_cache(None)
def D(n,h):
    if n==0:return (Q(1),)
    out=[0]*(n+1)
    for s in range(1,n+1):
        w=comb(n-1,s-1)*h**(s-1)*factorial(s-1)
        for i,x in enumerate(mul(c(s),D(n-s,h))):out[i]+=w*x
    return tuple(out)
def closed(n,i,h):
    theta=1/h;xx=(n+theta)/2;ans=Q(0)
    for a in range(i+1):
        b=i-a;k=n-2*i+a
        ans+=rising(theta,a)/factorial(a)*rising(theta,k)/factorial(k)*xx**b/factorial(b)*(1-b/xx)
    return factorial(n)*h**n*ans

def gap(n,i,h):
    theta=1/h;j=i-1;ans=Q(0)
    # a-b=n-2j>=2; powers exp(theta*t*v^2/2) then Abel expansion
    for b in range(j+1):
        a=n-2*j+b;k=a+b
        coeff=(1-theta)*(a-b-1)*rising(theta,a-1)*rising(theta,b)/(factorial(a)*factorial(b))
        for l in range(j-b+1):
            r=j-b-l;m=k+2*l
            assert m+2*r==n
            ans+=coeff*(theta/2)**l/factorial(l)*Q(m,n)*Q(n,2)**r/factorial(r)
    return factorial(n)*h**n*ans

def poly_h_D(N):
    # d[n][i] in ordinary h-monomials, not an interpolation.
    d=[[(Q(1),)]]
    for n in range(1,N+1):
        out=[(Q(0),)]*(n+1)
        for s in range(1,n+1):
            w=comb(n-1,s-1)*factorial(s-1)
            for i,a in enumerate(c(s)):
                for j,p in enumerate(d[n-s]):
                    out[i+j]=add(out[i+j],(0,)*(s-1)+sc(p,w*a))
        d.append(out)
    return d

def gap_poly(n,i):
    j=i-1;ans=(Q(0),)
    # Exact coefficients of U/(h-1), in h-monomials.
    for b in range(j+1):
        a=n-2*j+b;k=a+b
        p=(Q(1),)
        for length in (a-1,b):
            for m in range(length):p=mul(p,(1,m))
        for l in range(j-b+1):
            r=j-b-l;m=k+2*l
            w=Q(a-b-1,factorial(a)*factorial(b))*Q(1,2)**l/factorial(l)*Q(m,n)*Q(n,2)**r/factorial(r)*factorial(n)
            ans=add(ans,(0,)*(n-k-l)+sc(p,w))
    return ans

@lru_cache(None)
def flat_table(n,h):
    # Nonzero-block count b; direct two-color partition recurrence.
    if not n:return ((Q(1),),)
    out=[(Q(0),)]*(n+1)
    for s in range(1,n+1):
        w=comb(n-1,s-1)*h**(s-1)*factorial(s-1)
        for k,f in enumerate(flat_table(n-s,h)):
            out[k]=add(out[k],sc(mul(c(s),f),w))
            out[k+1]=add(out[k+1],sc(mul(beta(s),f),w))
    return tuple(out)

def trunc_direct(n,delta,i,h):
    return sum((-1)**(b-delta-1)*(f[i] if i<len(f) else 0) for b,f in enumerate(flat_table(n,h)) if b>=delta+1)

@lru_cache(None)
def Lpower_coeff(b,k):
    # L(u)=sum_{r>=1} u^r/(r+1).
    if b==0:return Q(int(k==0))
    return sum(Q(1,r+1)*Lpower_coeff(b-1,k-r) for r in range(1,k+1))
@lru_cache(None)
def p_poly(theta,a):
    assert a>=1
    p=(theta/factorial(a),)
    for j in range(1,a):p=mul(p,(j+theta,theta))
    return p

def trunc_closed(n,delta,i,h):
    assert 1<=delta<n and 2*i<=n-delta
    theta=1/h;x0=(n+theta)/2;ans=Q(0)
    for k in range(i+1):
        r=x0**k/factorial(k)*(1-Q(k)/x0)
        for b in range(min(delta,i-k)+1):
            a=n-i-k-b
            assert a>=delta
            p=p_poly(theta,a)
            if delta-b>=len(p):continue
            u=sum(rising(theta,j)/factorial(j)*Lpower_coeff(b,i-k-j) for j in range(i-k+1))
            ans+=r*theta**b/factorial(b)*p[delta-b]*u
    return factorial(n)*h**n*ans

if __name__=='__main__':
    count=0
    for h in map(Q,(1,2,3,7,Q(3,2),Q(11,7))):
        for n in range(1,41):
            d=D(n,h)
            for i in range(n//2+1):
                assert d[i]==closed(n,i,h),(h,n,i)
                if i:
                    u=(n+1)*d[i-1]-2*i*d[i]
                    assert u==gap(n,i,h) and u>=0
                    assert (u==0)==(h==1)
                count+=1
    print('Closed formula and sharp-rate checks:',count,flush=True)
    N=30;d=poly_h_D(N);count=0
    for n in range(2,N+1):
        for i in range(1,n//2+1):
            a=add(sc(d[n][i-1],n+1),sc(d[n][i],-2*i))
            b=mul((-1,1),gap_poly(n,i))
            z=max(len(a),len(b));assert a+(0,)*(z-len(a))==b+(0,)*(z-len(b)),(n,i)
            count+=len(b)
    print('Exact sharp-gap polynomial coefficient checks:',count,flush=True)
    count=0;rates=0
    for h in map(Q,(1,2,7,Q(3,2))):
        for n in range(2,19):
            for delta in range(1,n):
                a=[trunc_direct(n,delta,i,h) for i in range((n-delta)//2+1)]
                for i,x in enumerate(a):
                    assert x==trunc_closed(n,delta,i,h) and x>0,(h,n,delta,i,x,trunc_closed(n,delta,i,h))
                    count+=1
                for i in range(1,len(a)-1):
                    assert i*a[i]**2>=(i+1)*a[i-1]*a[i+1],(h,n,delta,i)
                    rates+=1
    print('Positive proper-truncation coefficient checks:',count,flush=True)
    print('Proper-truncation factorial-normalized LC checks (conjectural):',rates,flush=True)
