#!/usr/bin/env python3
"""Exact r=21 exclusion. Run in sims/; requires g++ and Boost cpp_int.
All tests are integer or rational; the only nontrivial imported computation
is A52's existing prime_quotient_digit_lift_agent52.py (p=5, m=132).
"""
from collections import defaultdict
from fractions import Fraction
from math import comb, gcd, isqrt
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from prime_quotient_digit_lift_agent52 import digit_lift, poly, central
from itertools import product
R,L,M=21,87,1145
PR=[p for p in range(2,M+1) if all(p%d for d in range(2,isqrt(p)+1))]

def check_cutoff():
    a=[1,L]
    for n in range(1,R): a.append((L+n)*a[-1]-2*L*n*a[-2])
    assert min(a)>0
    k=R-1
    for m in range(M+1,L*L+3):
        C=comb(m,k)
        beta=Fraction(4*k,m)+sum(Fraction(4**d*comb(m,2*d-R)*comb(m-2*d,k-d),comb(2*d,2*d-R)*C) for d in range(R//2+1,k+1))
        assert (1-beta)*C>comb(L+k-1,k)**2,m
    print('cutoff PASS m<=1145',flush=True)

def rough(m):
    for p in PR:
        if p>R: break
        while m%p==0: m//=p
    return m

def kraw(m,b):
    t=m-2*b;u,v=1,t
    for k in range(1,R): u,v=v,t*v-k*(m-k+1)*u
    return v

def initial():
    S=[]; parity={}
    for m in range(2*R,M+1):
        h=rough(m)
        if h>1 and (m//h<=R//2 or any(rough(m-j)>1 for j in range(1,R))):continue
        if comb(m,R)%2==0:
            b=[b for b in range(m//2+1) if kraw(m,b)==0]
            if not b:continue
            parity[m]=b
        S.append(m)
    assert len(S)==244
    assert {m:b for m,b in parity.items() if m%2 or b!=[m//2]}=={42:list(range(1,22,2)),49:[2]}
    print('initial size/parity PASS',len(S),flush=True)
    return S,parity

def q3_sieve(S):
    here=Path(__file__).resolve().parent
    with TemporaryDirectory() as d:
        exe=str(Path(d)/'q3')
        run(['g++','-O3','-std=c++17',str(here/'exact_twenty_one_q3_agent26.cpp'),'-o',exe],check=True)
        q=run([exe],input=' '.join(str(m) for m in S if comb(m,R)%3==0),text=True,capture_output=True,check=True)
    assert q.stderr.strip().splitlines()[-1]=='TOTAL 5711131 1386',q.stderr
    roots=defaultdict(list)
    for line in q.stdout.splitlines():
        m,a,b,c=map(int,line.split());roots[m].append((a,b,c))
    assert dict(roots)=={64:[(20,22,22)]},roots
    S=[m for m in S if comb(m,R)%3 or m in roots]
    assert len(S)==49
    print('C3 PASS',len(S),flush=True)
    return S

def ordp(g,p):
    n=1;v=g
    while v!=1:v=v*g%p;n+=1
    return n

def resonance(m):
    for p in PR:
        if p<=R or m%p!=1:continue
        c=m//p
        if not 1<=c<=min(p-2,R//2):continue
        L=ordp(R*pow(R-1,-1,p)%p,p);d=(p-1)//L
        if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return p

def factor(n):
    out=[]
    for p in PR:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            out.append((p,e))
        if n==1:break
    assert n==1
    return out

def divisors(n):
    ds=[1]
    for p,e in factor(n):ds=[d*p**i for d in ds for i in range(e+1)]
    return sorted(ds)

def auto_balanced(m,t,parity):
    if m%t or gcd(R,t)>1:return False
    return all(any(comb(m//d-1,R//d)%q for q,e in factor(d)) or (d==2 and m%2==0 and parity.get(m)==[m//2]) for d in divisors(t) if d>1)

def first(m,p,q):
    assert m%q==0 and R%q and p>R
    return next((k for k in range(1,p) if sum((-1)**l*comb(m//q,l)*pow(R-l*q,k-1,p) for l in range(R//q+1))%p==0),p)

def ordinary_nr(m,p,K):
    j=m%p
    return all(sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p for k in range(j+1,K+1))

# Exact certificates: (m,p,t,first mixed resonance,K).
MIX=[(50,47,50,7,3),(52,47,26,6,6),(64,61,64,52,3),(76,73,38,41,4),(78,73,26,9,7),
     (156,151,26,151,10),(210,199,2,199,115),(320,317,64,18,7),(375,373,125,373,4),
     (400,389,50,194,18),(456,449,38,246,18),(484,479,242,62,6),(646,643,646,195,3),
     (672,659,32,50,33),(726,719,242,719,9),(780,773,26,259,36),(1024,1021,1024,443,3)]

def check_mixed(S,parity):
    for m,p,t,f,K in MIX:
        assert m in S and p>R and p in PR and comb(m,R)%p==0 and comb(m,R)%(p*p)!=0
        assert comb(m,R)%t==0 and gcd(p,t)==1 and auto_balanced(m,t,parity)
        c,j=divmod(m,p);d=m//t
        assert 1<=c<p and 1<=j<R and f==min(first(m,p,q) for q in divisors(t) if q>1)
        assert f>=min(p,2*d) and K==d+j-1 and K<p-1 and ordinary_nr(m,p,K)
    S=[m for m in S if m not in {x[0] for x in MIX}]
    assert S==[49,132,616],S
    print('mixed sparse PASS',len(MIX),'remaining',S,flush=True)
    return S

def check_q5():
    # Frobenius initial residues: every c_x is a_x mod 5 and high blocks are central.
    m=616;q=5;T=comb(m,R)//q;roots=[];tested=0
    for a in product(range(q),repeat=q):
        if sum(a)>m or (m-sum(a))%q:continue
        tested+=1
        v=central(poly(a,q,R,q),q,R,(m-sum(a))//q,q)[R]
        if all(x==T%q for x in v):roots.append(a)
    assert tested==625 and not roots
    print('m=616 mod5 PASS',tested,flush=True)
    z,stats=digit_lift(132,R,5)
    assert not z and stats==[40,4105,1230,0]
    print('m=132 C5 PASS',flush=True)

def check_two_minority():
    m=49;p=47;N=comb(m,R);c=(m-2)//p
    assert m-2==c*p and p>R-1 and p in PR and N%p==0 and N%(p*p)!=0
    assert 2*c<=R and N%8==0 and N%16!=0 and (p-1)//2>8
    print('m=49 two-minority theorem PASS',flush=True)

if __name__=='__main__':
    check_cutoff();S,parity=initial();S=q3_sieve(S)
    S=[m for m in S if resonance(m) is None]
    assert S==[49,50,52,64,76,78,132,156,210,320,375,400,456,484,616,646,672,726,780,1024]
    print('one-exception resonance PASS',len(S),flush=True)
    check_mixed(S,parity);check_q5();check_two_minority()
    print('ALL r=21 EXCLUDED',flush=True)
