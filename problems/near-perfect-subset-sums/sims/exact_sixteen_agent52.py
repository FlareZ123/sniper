#!/usr/bin/env python3
"""Exact r=16 exclusion; all finite arithmetic is integer/rational.
Run in this directory (requires g++ with Boost cpp_int)."""
from math import comb,isqrt
from fractions import Fraction
from subprocess import run
from tempfile import TemporaryDirectory
from pathlib import Path
from collections import defaultdict
from itertools import product
from prime_quotient_digit_lift_agent52 import digit_lift,moment_initial,poly,central,canonical
R=16
L=62
BOUND=762
PRIMES=[p for p in range(2,BOUND) if all(p%d for d in range(2,isqrt(p)+1))]
INITIAL=[32,48,49,50,52,54,55,56,60,63,65,80,81,84,88,90,91,112,117,120,121,125,126,144,147,150,154,156,176,180,182,189,208,210,216,220,240,242,243,245,250,252,273,275,280,286,308,312,315,336,338,343,350,351,375,378,400,405,432,440,441,468,500,504,507,528,539,540,560,567,572,594,600,605,624,625,630,637,660,693,700,702,720,726,728,729,735,756]
AFTER_C3=[48,52,54,60,63,80,81,84,90,117,120,125,126,144,147,150,156,180,189,210,216,240,242,243,252,273,286,312,315,336,350,351,375,378,405,432,441,468,504,507,528,539,540,567,594,600,624,630,637,660,693,700,702,720,726,728,729,735,756]
AFTER_RESONANCE=[63,81,120,125,126,144,156,210,242,243,273,286,315,350,351,375,378,432,441,507,528,540,630,637,726,729]
AFTER_MIXED3=[81,120,125,126,242,286,350,378,441,528,630,637,726,729]
AFTER_C5=[120,125,242,350,441,630]

def check_cutoff():
    a=[1,L]
    for n in range(1,R):a.append((L+n)*a[-1]-2*L*n*a[-2])
    assert min(a)>0
    k=R-1
    for m in range(BOUND,L*L+3):
        C=comb(m,k)
        beta=Fraction(4*k,m)+sum(Fraction(4**d*comb(m,2*d-R)*comb(m-2*d,k-d),comb(2*d,2*d-R)*C) for d in range(R//2+1,k+1))
        assert (1-beta)*C>comb(L+k-1,k)**2,m
    print('cutoff PASS m<762',flush=True)

def rough(m):
    for p in (2,3,5,7,11,13):
        while m%p==0:m//=p
    return m

def parity_coeff(m,b):
    t=m-2*b;u,v=1,t
    for k in range(1,R):u,v=v,t*v-k*(m-k+1)*u
    return v

def size_sieve():
    out=[]
    for m in range(2*R,BOUND):
        h=rough(m)
        if h>1 and (m//h<=R//2 or any(rough(m-j)>1 for j in range(1,R))):continue
        if comb(m,R)%2==0 and not any(parity_coeff(m,b)==0 for b in range(m//2+1)):continue
        out.append(m)
    assert out==INITIAL
    print('smoothness/order-two PASS',len(out),flush=True)
    return out

def q3_sieve(A):
    c3=[m for m in A if comb(m,R)%3==0]
    here=Path(__file__).resolve().parent
    with TemporaryDirectory() as d:
        exe=str(Path(d)/'q3')
        run(['g++','-O3','-std=c++17',str(here/'exact_sixteen_q3_agent52.cpp'),'-o',exe],check=True)
        p=run([exe],input=' '.join(map(str,c3)),text=True,capture_output=True,check=True)
    print(p.stderr,flush=True)
    roots=defaultdict(list)
    for line in p.stdout.splitlines():
        m,a,b,c=map(int,line.split());roots[m].append((a,b,c))
    assert sum(map(len,roots.values()))==50
    for m,vs in roots.items():
        assert vs==([(14,17,17),(16,16,16)] if m==48 else [(m//3,)*3]),(m,vs)
        assert m%3==0
    out=[m for m in A if comb(m,R)%3 or roots[m]]
    assert out==AFTER_C3
    print('order-three PASS',len(out),flush=True)
    return out,roots

def order(g,p):
    n=1;v=g
    while v!=1:v=v*g%p;n+=1
    return n

def resonance(m):
    for p in PRIMES:
        if p<=R or m%p!=1:continue
        c=m//p
        if not 1<=c<=min(p-2,R//2):continue
        t=order(R*pow(R-1,-1,p)%p,p);d=(p-1)//t
        if t>=3 and (d==1 or (t>=d>=2 and 2*(d-1)*m<d*t*(t-d+1))):return p

def mixed_first(m,p,q):
    assert m%q==0 and R%q and p>R
    return next((k for k in range(1,p) if sum((-1)**l*comb(m//q,l)*pow(R-l*q,k-1,p) for l in range(R//q+1))%p==0),p)

def scalar_nr_through(m,p,K):
    j=m%p
    return all(sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p for k in range(j+1,K+1))

def sparse(m,p,q,relaxed=False):
    c,j=divmod(m,p);K=m//q+j-1;N=comb(m,R)
    return (p>R and p in PRIMES and q in PRIMES and q!=p and m%q==0 and R%q and N%q==0
            and 1<=c<p and 1<=j<R and K<p-1 and N%p==0 and N%(p*p)!=0
            and mixed_first(m,p,q)>=(min(p,2*(m//q)) if relaxed else p)
            and scalar_nr_through(m,p,K))

def check_initial(m,q):
    """Independent direct residue enumeration for small primes."""
    N=comb(m,R);T=N//q
    a=set()
    for c in product(range(q),repeat=q):
        if sum(c)>m or (m-sum(c))%q:continue
        row=central(poly(c,q,R,q),q,R,(m-sum(c))//q,q)[R]
        if all(x==T%q for x in row):a.add(canonical(c))
    assert moment_initial(m,R,q)==a,(m,q)
    return a

def main():
    check_cutoff();A,roots=q3_sieve(size_sieve())
    re=[(m,resonance(m)) for m in A if resonance(m)]
    A=[m for m in A if not resonance(m)]
    assert A==AFTER_RESONANCE;print('resonance exclusions',re,flush=True)
    mix=[(m,next((p for p in PRIMES if sparse(m,p,3)),None)) for m in A if m%3==0 and roots[m]==[(m//3,)*3]]
    mix=[(m,p) for m,p in mix if p is not None]
    A=[m for m in A if m not in dict(mix)]
    assert A==AFTER_MIXED3;print('mixed C3 exclusions',mix,flush=True)
    good=[]
    for m in A:
        if comb(m,R)%5:good.append(m);continue
        ini=check_initial(m,5)
        s,stats=digit_lift(m,R,5,initial=ini)
        if s:
            assert s=={(m//5,)*5} and m%5==0
            good.append(m)
    assert good==AFTER_C5;print('C5 digit-lift survivors',good,flush=True)
    for m,p in [(120,37),(350,337),(630,313)]:assert sparse(m,p,5)
    A=[125,242,441]
    for m,q,p in [(242,11,229),(441,7,433)]:
        ini=moment_initial(m,R,q);assert ini=={(0,)*q}
        s,stats=digit_lift(m,R,q,initial=ini)
        assert s=={(m//q,)*q}
        assert sparse(m,p,q)
    assert mixed_first(125,113,5)==102
    assert sparse(125,113,5,relaxed=True) and not sparse(125,113,5)
    print('FINAL PASS: r=16 all sizes excluded; last m=125 by sparse mixed-prefix lemma',flush=True)
if __name__=='__main__':main()
