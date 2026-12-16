#!/usr/bin/env python3
"""Exact certificate for the e=6 and e=7 primitive two-prime exclusion.
Python 3 + SymPy. All finite prime tests and modular scans exact.
"""
from itertools import combinations
from math import gcd,isqrt
import sympy as sp
from sympy.polys.domains import ZZ
from sympy.polys.galoistools import gf_pow_mod,gf_sub,gf_gcd,gf_factor,gf_mul,gf_strip
import sys
E=int(sys.argv[1]) if len(sys.argv)>1 else 6
assert E in (6,7)
CUT=2**(E-1)+3
x=sp.symbols('x')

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

assert [residues(k) for k in range(1,6)]==[(-1,0),tuple(range(-2,3)),tuple(range(-4,3)),tuple(range(-4,6)),tuple(range(-9,5))]

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

def prime_divisors(n):
    assert n>0
    r=set();d=2
    while d*d<=n:
        if n%d==0:
            r.add(d)
            while n%d==0:n//=d
        d+=1
    if n>1:r.add(n)
    assert all(prime(q) for q in r)
    return r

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

L=list(parts(E))
A=[sp.expand(psi(l,x)) for l in L]
assert len(set(A))==len(L)
zero_gap=gap_one=large_pairs=nonzero=zero=0
allq=set();qchecks=modchecks=modhits=primehits=0
survivors=[]
for i,j in combinations(range(len(L)),2):
    a,b=A[i],A[j]; l1,l2=L[i],L[j]
    # The e=6,7 lex order is decreasing in psi, checked exactly.
    positive_from(a-b,2)
    d=l1[0]-l2[0]
    f=sp.cancel((a-b)/(x-1)**2);v=min(sp.Poly(f,x).monoms())[0]
    assert v>=2
    f=sp.cancel(f/x**v)
    assert sp.Poly(f,x).get_domain()==sp.ZZ
    positive_from(f,2)
    if d==0:
        zero_gap+=1
        positive_from((x+1)**3-f,2)
        continue
    if d==1:
        gap_one+=1;continue
    H,rem=sp.div(a,b,x)
    assert sp.Poly(H,x).get_domain()==sp.ZZ and rem!=0
    T=H-(1 if sp.LC(sp.Poly(rem,x))<0 else 0)
    positive_from(a-T*b,CUT);positive_from((T+1)*b-a,CUT)
    if T==x**3-1 and sp.expand(f-(x*x-x+1)*(x*x+x+1)**2)==0:
        # Same Phi6*Phi3^2 and floor p^3-1 as e=5 special case.
        assert d==3
        continue
    if d==2 and T==x*x-1:continue # composite nearest prime
    large_pairs+=1
    content,fac=sp.factor_list(f)
    assert content==1
    assert sp.expand(sp.prod(h**m for h,m in fac)-f)==0
    rset=set()
    for (h,m),(g,n) in combinations(fac,2):
        r=abs(int(sp.resultant(h,g,x)));assert r>0;rset.add(r)
    for k in range(1,d):
        for c in residues(k):
            for h,m in fac:
                r=abs(int(sp.resultant(h,T-c,x)))
                if r:
                    nonzero+=1;rset.add(r)
                else:
                    zero+=1
                    assert m==1 and sp.degree(h,x)<=2
                    positive_from(h,CUT)
                    positive_from((x+1)**2-h,CUT)
    qs=set().union(*(prime_divisors(r) for r in rset)) if rset else set()
    allq.update(qs)
    coeff=[int(c) for c in sp.Poly(f,x).all_coeffs()]
    for q in sorted(qs):
        if q<=CUT:continue
        qchecks+=1; modulus=q*q
        # All roots modulo q, no primality assumption on p until a q^2 hit.
        for p in roots(coeff,q):
            if not CUT<=p<q:continue
            modchecks+=1
            val=0
            for c in coeff:val=(val*p+c)%modulus
            if val:continue
            modhits+=1
            if not prime(p):continue
            primehits+=1
            for k in range(1,d):
                if match(p,l1,l2,k,q):survivors.append((p,l1,l2,k,q))

# All small p; integer q candidates, no primality test on q.
smallpairs=smallq=0
for p in range(2,CUT):
    if not prime(p):continue
    for l1,l2 in combinations(L,2):
        smallpairs+=1
        d=l1[0]-l2[0]
        if d==0:continue
        a,b=psi(l1,p),psi(l2,p)
        for k in range(1,max(2,d)):
            m=rootfloor(a,b,k)
            for q in (m,m+1):
                if q<=p:continue
                smallq+=1
                if match(p,l1,l2,k,q):survivors.append((p,l1,l2,k,q))
print('zero/gap-one/general positive pairs:',zero_gap,gap_one,large_pairs)
print('nonzero/zero resultants:',nonzero,zero)
print('distinct resultant primes/max:',len(allq),max(allq))
print('large pair-q tests / integer p roots / modular hits / prime hits:',qchecks,modchecks,modhits,primehits)
print('small partition pairs / integer q tests:',smallpairs,smallq)
print('initial small survivors:',survivors)

# Composite q is not a prime. For q-adic valuation 2 the numerator
# must be cyclic, whence its normalized factor is smaller and R<q^k.
final=[]
for p,l1,l2,k,q in survivors:
    if not prime(q):continue
    a,b=psi(l1,p),psi(l2,p);g=gcd(a,b);a//=g;b//=g;D=a-b
    if D%q**2==0 and D%q**3!=0 and a>=b*q**k:continue
    final.append((p,l1,l2,k,q))
print('post-cyclic-bound survivors:',final)
if E==6:
    assert not final,final
else:
    assert E==7 and final==[(2,(7,),(2,2,1,1,1),3,3),(2,(4,3),(2,1,1,1,1,1),1,3)]
    # First: valuation 2 forces cyclic numerator; 11 divides a,
    # but 3 has odd order 5 modulo 11.
    a,b=3641,149
    assert psi((7,),2)*b==psi((2,2,1,1,1),2)*a
    assert a%11==0 and pow(3,5,11)==1 and (a-b)%27!=0
    # Second: valuation 3 forces one rank-two partition; R>28/9
    # forces tied top of numerator, and R>36/11 unique top of denom.
    a,b=1463,383
    assert psi((4,3),2)*b==psi((2,1,1,1,1,1),2)*a
    assert (a-b)%27==0 and (a-b)%81!=0
    assert 9*a>28*b and 11*a>36*b and a%7==0
    assert {(12*pow(27,i,7)+1)%7 for i in range(2)}=={3,6}
print('all residuals excluded')
