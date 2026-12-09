#!/usr/bin/env python3
"""Exact signed/pointwise peeling certificate for Davidson's degree-20 residual.

Uses the preceding exact factor/order/unit-lift checker. SymPy factorization
proposals are verified by modular product, Rabin, and Lucas tests.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import gcd,lcm,isqrt,prod,factorial
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("peeling35",Path(__file__).with_name("mixed-prime-peeling-agent35.py"))
old=module_from_spec(spec);spec.loader.exec_module(old)
groups,power,val=old.groups,old.power,old.val

def atan_bounds(q,n=20):
    a=sum((-1)**i*Q(1,(2*i+1)*q**(2*i+1)) for i in range(n))
    b=a+(-1)**n*Q(1,(2*n+1)*q**(2*n+1))
    return min(a,b),max(a,b)
pl,pu=atan_bounds(5);ql,qu=atan_bounds(239)
PI_LO,PI_HI=16*pl-4*qu,16*pu-4*ql
assert Q(3141592653589793,10**15)<PI_LO<PI_HI<Q(3141592653589794,10**15)
DEN=10**8
@lru_cache(None)
def cos_bounds(p):
    out=[]
    for t in range(p):
        d=min(t,p-t);a=2*PI_LO*d/p;err=2*(PI_HI-PI_LO)*d/p
        if not d:out.append((DEN,DEN));continue
        z=sum((-1)**j*a**(2*j)/factorial(2*j) for j in range(20))
        rem=PI_HI**40/factorial(40)+err
        lo=(z-rem)*DEN;hi=(z+rem)*DEN
        out.append((lo.numerator//lo.denominator,-((-hi.numerator)//hi.denominator)))
    return out
@lru_cache(None)
def exact_quad(p,g,sf,h,signed):
    assert len(g)==(3 if sf else 2)
    S=set()
    for n in range(h):
        if sf:a,b=power(n,g,p)
        else:
            a=power(n,g,p)[0];b=pow(a,-1,p)
        S.add((a,b))
        if signed:S.add((-a%p,-b%p))
    assert len(S)==h*(2 if signed and h%2 else 1)
    assert all((-a%p,-b%p) in S for a,b in S)
    C=cos_bounds(p);bound=0;least=0;zeros=0
    for u in range(p):
        for v in range(p):
            if u==v==0:continue
            hist=[0]*p
            for a,b in S:hist[(u*a+v*b)%p]+=1
            lo=sum(hist[t]*C[t][0] for t in range(p));hi=sum(hist[t]*C[t][1] for t in range(p))
            bound=max(bound,-lo,hi);least=min(least,lo);zeros=max(zeros,hist[0])
    return Q(bound,DEN*len(S)),Q(least,DEN*len(S)),Q(zeros,len(S))

def wceil(n):return isqrt(n)+(isqrt(n)**2!=n)
def ordinary_bound2(p,G,i,prior=()):
    g,sf,d,h=G[i];L=lcm(*(hp for _,hp in prior),*(v[3] for j,v in enumerate(G) if i!=j))
    D=gcd(h,L*prod(q**val(h,q) for q,_ in prior))
    w=wceil(p**d)
    result=min(Q(2*w*D,h)**2,Q(D+2*w,h))
    if D==1 and d==1 and h%2==0 and p<=200:
        result=min(result,exact_quad(p,g,sf,h,False)[0]**2)
    return result

def signed_bound(p,row):
    g,sf,d,h=row;size=h*(2 if h%2 else 1)
    B=Q(2*wceil(p**d),size)
    Z=Q(1,p)+Q(p-1,p)*B
    if d==1:
        Z=min(Z,Q(2,size))
        if p<=200:
            B=min(B,exact_quad(p,g,sf,h,True)[0])
    return B,Z

def primary(p):
    G,h=groups(p);G=list(G);beta=Q(p-3,3*(p-1));path=[]
    while len(G)>1:
        z,i=min((ordinary_bound2(p,G,i),i) for i in range(len(G)))
        if not z<beta**2:return None
        path.append((G[i][2],G[i][3],str(z)));G.pop(i)
    B,Z=signed_bound(p,G[0])
    if not (B<Q(1,3) and Z<Q(1,3)):return None
    return h,path,(G[0][2],G[0][3],str(B),str(Z))

PRIMES=[31,41,47,59,61,107,109,137,139,149,151,173,191,193,199,257,277]
if __name__=='__main__':
    for p in PRIMES:
        r=primary(p);assert r is not None,p
        print(p,r,flush=True)
    print('PASS: all',len(PRIMES),'primary families')
