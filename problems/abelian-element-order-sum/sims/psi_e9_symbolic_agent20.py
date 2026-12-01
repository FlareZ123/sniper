#!/usr/bin/env python3
"""Extend Agent29 resultant method to source exponent E; isolate unresolved carry cases.
Exact polynomial arithmetic; positive gaps only (equal-gap e<=12 covered by Agent12).
"""
from itertools import combinations
from math import gcd,isqrt,prod
from functools import lru_cache
import sympy as sp
from sympy.polys.domains import ZZ
from sympy.polys.galoistools import gf_pow_mod,gf_sub,gf_gcd,gf_factor,gf_mul,gf_strip
from collections import Counter
import sys
E=int(sys.argv[1]) if len(sys.argv)>1 else 9; CUT=2**(E-1)+3; x=sp.symbols('x')

def parts(e,m=None):
    if e==0:yield ();return
    if m is None:m=e
    for j in range(min(e,m),0,-1):
        for t in parts(e-j,j):yield (j,)+t

def psi(lam,p):
    e=sum(lam)
    return p**(2*e)-(p-1)*sum(p**(sum(min(j,a) for a in lam)+j) for j in range(e))

def positive_from(poly,lower):
    c=sp.Poly(sp.expand(poly.subs(x,x+lower)),x).all_coeffs()
    return all(t>=0 for t in c) and c[-1]>0

@lru_cache(None)
def residues(k):
    if k==1:return (-1,0)
    def positions(m):
        yield ()
        for i in range(m,k+1):
            for t in positions(i+2):yield (i,)+t
    D=[]
    for seq in positions(1):
        a=[0]*(k+1);a[0]=1
        for i in seq:
            a[i]-=1
            if i<k:a[i+1]+=1
        D.append(a)
    cs=set()
    for a in D:
        for b in D:
            h=[1]
            for j in range(1,k+1):
                h.append(a[j]-sum(b[i]*h[j-i] for i in range(1,j+1)))
            cs.update([h[k],h[k]-1])
    return tuple(sorted(cs))

@lru_cache(None)
def prime(n):
    if n<2:return False
    if n<10000:return all(n%d for d in range(2,isqrt(n)+1))
    if not sp.isprime(n):return False
    fac=sp.factorint(n-1)
    assert prod(int(p)**int(e) for p,e in fac.items())==n-1
    assert all(prime(int(p)) for p in fac)
    for a in range(2,n):
        if pow(a,n-1,n)==1 and all(gcd(pow(a,(n-1)//int(p),n)-1,n)==1 for p in fac):return True
    raise AssertionError('no Lucas certificate')

@lru_cache(None)
def prime_divisors(n):
    assert n>0
    fac=sp.factorint(n)
    assert prod(int(p)**int(e) for p,e in fac.items())==n
    assert all(prime(int(p)) for p in fac)
    return frozenset(map(int,fac))

def rootfloor(a,b,k):
    lo,hi=0,1
    while b*hi**k<=a:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if b*m**k<=a:lo=m
        else:hi=m
    return lo

def match(p,l1,l2,k,q):
    a,b=psi(l1,p),psi(l2,p);g=gcd(a,b);a//=g;b//=g
    return q>p and b*q**(k+1)<a*(q+1) and a*q<b*q**k*(q+1) and (a-b)%(q*q*(q-1)**2)==0 and gcd(a*b,q*(q-1))==1

def roots(coeff,q):
    c=gf_strip([int(a)%q for a in coeff]);assert c
    if len(c)<=1:return []
    xp=gf_pow_mod([1,0],q,c,q,ZZ)
    h=gf_gcd(c,gf_sub(xp,[1,0],q,ZZ),q,ZZ)
    lc,fac=gf_factor(h,q,ZZ)
    assert lc==1 and all(len(g)==2 and m==1 for g,m in fac)
    prod=[1];R=[]
    for g,m in fac:
        prod=gf_mul(prod,g,q,ZZ);R.append((-int(g[1])*pow(int(g[0]),-1,q))%q)
    assert prod==h and len(set(R))==len(h)-1
    return sorted(R)

def ratio(l1,l2,p):
    a,b=psi(l1,p),psi(l2,p);g=gcd(a,b);a//=g;b//=g;assert a>b
    return a,b

L=list(parts(E));Ps=[sp.expand(psi(l,x)) for l in L]

def large_pair(i,j):
    A0,B0=Ps[i],Ps[j];l1,l2=L[i],L[j];C=Counter();unresolved=[];survivors=[];allq=set()
    assert positive_from(A0-B0,2);d=l1[0]-l2[0]
    if d==0:C['zero_gap']+=1;return C,unresolved,survivors,allq
    if d==1:C['gap_one']+=1;return C,unresolved,survivors,allq
    H,rem=sp.div(A0,B0,x);assert sp.Poly(H,x).get_domain()==sp.ZZ and rem!=0
    T=H-(1 if sp.LC(sp.Poly(rem,x))<0 else 0)
    if not (positive_from(A0-T*B0,CUT) and positive_from((T+1)*B0-A0,CUT)):
        unresolved.append(('FLOOR',l1,l2,T));return C,unresolved,survivors,allq
    if d==2 and T==x*x-1:C['floor_composite']+=1;return C,unresolved,survivors,allq
    C['large_pairs']+=1
    G=sp.gcd(A0,B0);A=sp.cancel(A0/G);B=sp.cancel(B0/G)
    diff=sp.expand(A-B);f=sp.cancel(diff/(x-1)**2)
    v=min(sp.Poly(f,x).monoms())[0];assert v>=2
    f=sp.cancel(f/x**v);assert sp.Poly(f,x).get_domain()==sp.ZZ
    content,fac=sp.factor_list(f);assert content==1
    assert sp.expand(sp.prod(h**m for h,m in fac)-f)==0
    rset=set()
    def add(r):
        r=abs(int(r));assert r>0;rset.add(r)
    add(sp.resultant(A,B,x))
    for (h,m),(g,n) in combinations(fac,2):add(sp.resultant(h,g,x))
    for k in range(1,d):
        for c in residues(k):
            for h,m in fac:
                r=abs(int(sp.resultant(h,T-c,x)))
                if r:C['nonzero']+=1;add(r);continue
                C['zero']+=1
                if m==1 and sp.degree(h,x)<=2 and positive_from(h,CUT) and positive_from((x+1)**2-h,CUT):continue
                ell=0;g=T-c
                while sp.rem(g,h,x)==0:ell+=1;g=sp.cancel(g/h)
                assert ell>=1
                H=sp.cancel(diff/h**m);add(sp.resultant(h,g,x))
                for t in range(ell,k+1,ell):
                    if m*(t//ell)<2:continue
                    for a0 in range(-2**(k-t),2**(k-t)+1):
                        if not a0:continue
                        for eps in [-1,1]:
                            K=sp.rem(sp.expand(H**ell*a0**m-(eps*B)**ell*g**m),h,x)
                            r=abs(int(sp.resultant(h,K,x)))
                            if not r:unresolved.append(('CARRY',l1,l2,k,c,h,m,ell,t,a0,eps));continue
                            add(r);C['carrycases']+=1
    if unresolved:return C,unresolved,survivors,allq
    qs=set().union(*(prime_divisors(r) for r in rset));allq.update(qs)
    coeff=[int(c) for c in sp.Poly(f,x).all_coeffs()]
    for q in sorted(qs):
        if q<=CUT:continue
        C['qchecks']+=1
        for p in roots(coeff,q):
            if not CUT<=p<q:continue
            C['modchecks']+=1
            val=0
            for c in coeff:val=(val*p+c)%(q*q)
            if val:continue
            C['modhits']+=1
            if not prime(p):continue
            C['primehits']+=1
            for k in range(1,d):
                if match(p,l1,l2,k,q):survivors.append((p,l1,l2,k,q))
    return C,unresolved,survivors,allq

if __name__=='__main__':
    pairs=list(combinations(range(len(L)),2));lo=int(sys.argv[2]) if len(sys.argv)>2 else 0;hi=int(sys.argv[3]) if len(sys.argv)>3 else len(pairs)
    C=Counter();unresolved=[];survivors=[];allq=set()
    for index,(i,j) in enumerate(pairs[lo:hi],lo):
        c,u,s,q=large_pair(i,j);C.update(c);unresolved.extend(u);survivors.extend(s);allq.update(q)
        print('PAIR',index,L[i],L[j],dict(c),'unresolved',u,'survivors',s,'primes',len(q),flush=True)
    print('TOTAL',E,lo,hi,dict(C),'unresolved',unresolved,'survivors',survivors,'primes',len(allq),max(allq,default=0),flush=True)
