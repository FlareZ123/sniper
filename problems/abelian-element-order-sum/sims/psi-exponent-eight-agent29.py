#!/usr/bin/env python3
"""Exact certificate for the exponent-eight primitive two-prime exclusion.
Python 3 + SymPy. Includes higher carry resultant bound and exact prime checks.
"""
from itertools import combinations
from math import gcd,isqrt,prod
from functools import lru_cache
import sympy as sp
from sympy.polys.domains import ZZ
from sympy.polys.galoistools import gf_pow_mod,gf_sub,gf_gcd,gf_factor,gf_mul,gf_strip
E=8; CUT=2**(E-1)+3; x=sp.symbols('x')

def parts(e,m=None):
    if e==0: yield ();return
    if m is None:m=e
    for j in range(min(e,m),0,-1):
        for t in parts(e-j,j):yield (j,)+t

def psi(lam,p):
    e=sum(lam)
    return p**(2*e)-(p-1)*sum(p**(sum(min(j,a) for a in lam)+j) for j in range(e))

def positive_from(poly,lower):
    c=sp.Poly(sp.expand(poly.subs(x,x+lower)),x).all_coeffs()
    assert all(t>=0 for t in c) and c[-1]>0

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
    return q>p and b*q**(k+1)<a*(q+1) and a*q<b*q**k*(q+1) and (a-b)%(q*q*(q-1)**2)==0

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

def first_bad(n,d,q):
    assert n>0 and d>0 and n!=d and gcd(d,q)==1
    inv=pow(d,-1,q);last=None;prev=None;i=0
    while True:
        digit=(n*inv)%q;n=(n-d*digit)//q
        if digit not in (0,1) or (i==0 and digit!=1):return i
        if digit:
            if last is not None:
                gap=i-last
                if prev is not None and gap>prev:return i
                prev=gap
            last=i
        elif prev is not None and i-last>=prev:return i
        i+=1

L=list(parts(E));Ps=[sp.expand(psi(l,x)) for l in L]
zero_gap=gap_one=large_pairs=nonzero=zero=carrycases=0
allq=set();qchecks=modchecks=modhits=primehits=0
survivors=[]; smallzero=0
for i,j in combinations(range(len(L)),2):
    A0,B0=Ps[i],Ps[j];l1,l2=L[i],L[j]
    positive_from(A0-B0,2);d=l1[0]-l2[0]
    if d==0:
        zero_gap+=1
        f0=sp.cancel((A0-B0)/(x-1)**2);v=min(sp.Poly(f0,x).monoms())[0];f0=sp.cancel(f0/x**v)
        try:
            positive_from((x+1)**3-f0,2);continue
        except AssertionError:
            pass
        positive_from((x+2)*(A0-B0)-B0,CUT)
        continue
    if d==1:gap_one+=1;continue
    H,rem=sp.div(A0,B0,x);assert sp.Poly(H,x).get_domain()==sp.ZZ and rem!=0
    T=H-(1 if sp.LC(sp.Poly(rem,x))<0 else 0)
    positive_from(A0-T*B0,CUT);positive_from((T+1)*B0-A0,CUT)
    if d==2 and T==x*x-1:continue
    large_pairs+=1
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
                if r:nonzero+=1;add(r);continue
                zero+=1
                if m==1 and sp.degree(h,x)<=2:
                    positive_from(h,CUT);positive_from((x+1)**2-h,CUT);continue
                ell=0;g=T-c
                while sp.rem(g,h,x)==0:ell+=1;g=sp.cancel(g/h)
                assert ell>=1
                H=sp.cancel(diff/h**m);add(sp.resultant(h,g,x))
                for t in range(ell,k+1,ell):
                    if m*(t//ell)<2:continue
                    for C in range(-2**(k-t),2**(k-t)+1):
                        if not C:continue
                        for eps in [-1,1]:
                            K=sp.rem(sp.expand(H**ell*C**m-(eps*B)**ell*g**m),h,x)
                            add(sp.resultant(h,K,x));carrycases+=1
    qs=set().union(*(prime_divisors(r) for r in rset));allq.update(qs)
    coeff=[int(c) for c in sp.Poly(f,x).all_coeffs()]
    for q in sorted(qs):
        if q<=CUT:continue
        qchecks+=1
        for p in roots(coeff,q):
            if not CUT<=p<q:continue
            modchecks+=1
            val=0
            for c in coeff:val=(val*p+c)%(q*q)
            if val:continue
            modhits+=1
            if not prime(p):continue
            primehits+=1
            for k in range(1,d):
                if match(p,l1,l2,k,q):survivors.append((p,l1,l2,k,q))
    print('large pair',l1,l2,'candidate primes',len(qs),flush=True)

smallpairs=smallq=0
for p in range(2,CUT):
    if not prime(p):continue
    for l1,l2 in combinations(L,2):
        smallpairs+=1;d=l1[0]-l2[0];a,b=ratio(l1,l2,p)
        if d==0:
            for q in prime_divisors(a-b):
                if q>p and (a-b)%(q**3*(q-1)**2)==0 and a*q<b*(q+1):
                    smallzero+=1;survivors.append((p,l1,l2,0,q))
            continue
        for k in range(1,max(2,d)):
            m=rootfloor(a,b,k)
            for q in (m,m+1):
                if q<=p:continue
                smallq+=1
                if match(p,l1,l2,k,q) and prime(q):survivors.append((p,l1,l2,k,q))
print('zero/gap-one/general positive pairs:',zero_gap,gap_one,large_pairs)
print('nonzero/zero/extra carry resultant tests:',nonzero,zero,carrycases)
print('distinct resultant primes/max:',len(allq),max(allq))
print('large pair-q tests / integer p roots / modular hits / prime hits:',qchecks,modchecks,modhits,primehits)
print('small partition pairs / integer q tests / zero-gap survivors:',smallpairs,smallq,smallzero)
print('initial survivors:',survivors)
final=[]
for p,l1,l2,k,q in survivors:
    a,b=ratio(l1,l2,p);D=a-b
    r=first_bad(b,a,q)-1;s=first_bad(a,b,q)-1
    if k>0 and s<=1:continue
    if D%q**3!=0 and a>=b*q**k:continue
    final.append((a,b,k,q,r,s))
print('post-rank and cyclic-bound survivors:',final)
assert final==[(21847,895,3,3,4,2),(10927,991,2,3,4,2),(2927,767,1,3,2,4)]
a,b,k,q,r,s=final[0]
assert 28*a<729*b and b%179==0
assert prime(179) and pow(27,89,179)==1 and pow(-pow(12,-1,179),89,179)!=1
a,b,k,q,r,s=final[1]
assert 3*a>28*b
a,b,k,q,r,s=final[2]
assert 9*a>28*b and a%2927==0
assert prime(2927) and pow(27,209,2927)==1 and pow(-pow(12,-1,2927),209,2927)!=1
print('all residuals excluded')
