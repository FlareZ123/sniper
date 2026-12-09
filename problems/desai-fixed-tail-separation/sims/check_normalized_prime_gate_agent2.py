#!/usr/bin/env python3
"""Exact rational diagnostics for lifted near-triple prime-power gates.
Independent of factorial-size computation and valid for arbitrary cofactors.
This tests identities and congruences, not existence of collisions.
"""
from collections import Counter
from fractions import Fraction as F
from math import factorial, prod, comb
from random import Random

def gb(x,k):
    return prod(x-i for i in range(k))/factorial(k) if isinstance(x,F) else F(prod(x-i for i in range(k)),factorial(k))

def A(x,d): return gb(x,d)+2*gb(x,d+1)
def bc(x,d): return comb(x,d) if x>=d>=0 else 0
def Ap(x,d): return bc(x,d)+2*bc(x,d+1)
def g(x,d): return Ap(x,d)+2*Ap(d-1-x,d)
def h(x,t): return F(prod(x-i for i in range(t+1)))
def offsets(e): return [(0,1),(1,1),(e+3,1),(2,-2),(e,-1)]
def distribution(rho, signed):
    D=Counter({0:1})
    for l in rho:
        E=Counter()
        for s,w in D.items():
            if signed:
                E[s]+=w; E[s+l]+=w*(-1)**(l+1)
            else:
                for u in range(l): E[s+u]+=w
        D=E
    return D

def normalized(L,e,rho):
    M=3*L+e+4+sum(rho); R=e+3+sum(rho)
    ratio=[F(1)]
    for r in range(1,R+1): ratio.append(ratio[-1]*F(L+r,M-L-r+1))
    return sum(side*(-1)**o*w*(M-2*L-2*(o+s))*ratio[o+s]
               for o,side in offsets(e) for s,w in distribution(rho,True).items())

def diagonal(e,rho,j):
    H=sum(l-1 for l in rho); c=len(rho); t=c+1+2*j
    b=F(-(e+H+3-2*j),3); d=2*j+2; R=e+3+sum(rho)
    values=[]
    for r in range(R+1):
        num=[b+i for i in range(1,r+1)]
        den=[t-b-i+1 for i in range(1,r+1)]
        if 0 in den:
            assert 0 in num; num.remove(0); den.remove(0)
            v=F(1,2)*prod(num)/prod(den)
        else: v=F(prod(num))/prod(den)
        values.append(v)
        k=b+r
        ref=(-1)**r*h(k,t)/h(b,t)
        if b.denominator==1 and k>t: ref*=-F(1,2)
        assert v==ref,(e,rho,j,r,v,ref)
    diag=sum(side*(-1)**o*w*(t-2*(b+o+s))*values[o+s]
             for o,side in offsets(e) for s,w in distribution(rho,True).items())
    if b.denominator==1:
        K=sum(side*w*g(int(b)+o+s,d) for o,side in offsets(e) for s,w in distribution(rho,False).items())
        assert K>0
        expected=(-1)**c*factorial(t+2)*K/(2*h(b,t))
    else:
        K=sum(side*w*A(b+o+s,d) for o,side in offsets(e) for s,w in distribution(rho,False).items())
        expected=-(-1)**c*factorial(t+2)*K/h(b,t)
    assert diag==expected,(e,rho,j,diag,expected)
    return diag,K

def mul(a,b,j): return [sum(a[k]*b[i-k] for k in range(i+1)) for i in range(j+1)]
def q(x,j): return [gb(x,2*k+1) for k in range(j+1)]
def coeff_gate(e,rho,j):
    b=F(-(e+sum(l-1 for l in rho)+3-2*j),3)
    qa=mul(mul(q(b,j),q(b+1,j),j),q(b+e+3,j),j)
    qb=mul(mul(q(b+2,j),q(b+2,j),j),q(b+e,j),j)
    v=[a-b for a,b in zip(qa,qb)]
    for l in rho: v=mul(v,q(l,j),j)
    return F(v[j])/(4**j)

def mod(a,m): return a.numerator*pow(a.denominator,-1,m)%m

def prime(p): return p>=2 and all(p%d for d in range(2,int(p**.5)+1))
def nextprime(n):
    p=n+1
    while not prime(p): p+=1
    return p

def main():
    rng=Random(41072249); n=0; cases=Counter(); ident=0
    for _ in range(650):
        e=2*rng.randint(1,10); j=rng.randint(-1,e//2)
        rho=tuple(rng.randint(2,12) for _ in range(rng.randint(0,5)))
        C=sum(rho); H=C-len(rho); a=e+H+3-2*j
        if j==-1 and a%3: continue
        p=nextprime(8*(e+C+2*abs(j)+6)+rng.randint(0,31)); v=rng.randint(1,5); pv=p**v
        # Any cofactor congruent to a/p^v mod 3 and odd; sometimes >p.
        m=rng.choice([rng.randrange(1,30),rng.randrange(p,4*p),rng.randrange(pv,2*pv)])
        while m%2!=1 or (m*pv-a)%3: m+=1
        L=(m*pv-a)//3
        assert L>e+4
        d,K=diagonal(e,rho,j)
        assert mod(normalized(L,e,rho),pv)==mod(d,pv),(e,rho,j,p,v,m)
        if j>=0:
            b=F(-a,3)
            polynomial=sum(side*w*A(b+o+s,2*j+2) for o,side in offsets(e) for s,w in distribution(rho,False).items())
            assert polynomial==coeff_gate(e,rho,j),(e,rho,j,polynomial,coeff_gate(e,rho,j))
            ident+=1
        cases[(a%3==0,v)]+=1; n+=1
    print(f'PASS: {n} arbitrary-cofactor prime-power lifts; {ident} coefficient identities; {dict(sorted(cases.items()))}')
if __name__=='__main__': main()
