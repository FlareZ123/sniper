#!/usr/bin/env python3
"""Exact diagnostics for the symmetric fork/multi-arm theorem (not proof).

Independent ideal-chain recursion at rational x; exact ramified p-adic
truncation of the separate partial-fraction expansion at x**M=p.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb, factorial, prod
from random import Random


def compositions(m, l):
    if l == 1:
        yield (m,)
    else:
        for i in range(m + 1):
            for tail in compositions(m-i, l-1):
                yield (i,) + tail


def vp(a, p):
    assert a
    a = abs(a)
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    return v


def data(k,m,a,b,c,w,n):
    M = k*(a+b)+c+m*sum(w)
    B = tuple(sum(w[i:]) for i in range(len(w)))
    E = (0,) + tuple((n-1)*M+z for z in B)
    return M,B,E


def terms(k,m,a,b,c,w,n):
    """Yields (coefficient, monomial exponent, signed factor powers).
    This is partial fractions, not the proof's inclusion-exclusion transfer.
    Every factor is (1-X**e), and its power may be negative.
    """
    M,B,E = data(k,m,a,b,c,w,n)
    s=a+b
    for counts in compositions(m,len(E)):
        multinomial=factorial(m)//prod(factorial(z) for z in counts)
        base=defaultdict(int)
        for e in E[1:]: base[e]+=m
        for i,ci in enumerate(counts):
            if ci:
                for j,ej in enumerate(E):
                    if j!=i: base[ej-E[i]]-=ci
        moment=sum(z*e for z,e in zip(counts,E))
        for j in range(k+1):
            factors=base.copy()
            factors[s]+=j
            factors[(n-1)*M-a]-=j
            factors[-n*M+j*((n-1)*M+b)+moment]-=1
            fac={}
            power=-n*M+j*((n-1)*M-a)
            coeff=multinomial*comb(k,j)
            for e,h in factors.items():
                if not h: continue
                assert e, (k,m,a,b,c,w,n,counts,j)
                if e<0:
                    power+=e*h
                    if h%2: coeff=-coeff
                    e=-e
                fac[e]=fac.get(e,0)+h
            yield coeff,power,{e:h for e,h in fac.items() if h}


def transfer(k,m,a,b,c,w,n,x):
    x=F(x)
    M,B,E=data(k,m,a,b,c,w,n)
    z=F(0)
    for coeff,power,fac in terms(k,m,a,b,c,w,n):
        z+=coeff*x**power*prod((1-x**e)**h for e,h in fac.items())
    r=n-1
    C=x**(-r*M-b)
    AC=x**(-a-b)
    Cin=-C/((1-C)*(1-AC))
    Q=prod(1-x**e for e in E[1:])
    # z = x**(-n*M)*Q**m times the fork-expanded center sum.
    return z*x**(n*M)*Cin**k/Q**m


def chain(k,m,a,b,c,w,n,x):
    """Literal weighted ideal-chain recursion; no center decomposition."""
    M,_,_=data(k,m,a,b,c,w,n)
    mass=[c]; arrows=[]
    for _ in range(k):
        i=len(mass); mass.extend((a,b)); arrows.extend(((i,0),(i,i+1)))
    for _ in range(m):
        i=0
        for z in w:
            j=len(mass); mass.append(z); arrows.append((i,j)); i=j
    out=[0]*len(mass)
    for i,j in arrows: out[i]+=1
    weights=[-z-(n-1)*M*(1-o) for z,o in zip(mass,out)]
    ideal=[0]; vals={0:F(1)}; powered={0:F(1)}
    for S in range(1,1<<len(mass)):
        if any((S>>j)&1 and not (S>>i)&1 for i,j in arrows): continue
        z=F(x)**sum(e for i,e in enumerate(weights) if (S>>i)&1)
        vals[S]=(1+sum(powered[T] for T in ideal[1:] if T&S==T))/(1-z)
        powered[S]=z*vals[S]; ideal.append(S)
    return vals[(1<<len(mass))-1]


def multiply_factors(fac, limit):
    z={0:1}
    for e,h in sorted(fac.items()):
        if e>limit: continue
        r=limit//e if h<0 else min(h,limit//e)
        coeff=[comb(-h+i-1,i) if h<0 else (-1)**i*comb(h,i) for i in range(r+1)]
        nxt=defaultdict(int)
        for i,v in z.items():
            for j in range(min(r,(limit-i)//e)+1): nxt[i+j*e]+=v*coeff[j]
        z={i:v for i,v in nxt.items() if v}
    return z


def padic_val(k,m,a,b,c,w,n,p):
    M,B,E=data(k,m,a,b,c,w,n)
    s=a+b; D=len(w)*M-sum(B)
    low=min(M*vp(m-1,p),D,M*vp(k,p)-s,
            *[(j*(n-1)-n)*M-j*a+M*vp(comb(k,j),p) for j in range(2,k+1)])
    cap=low+2*M
    total=defaultdict(int)
    for coeff,power,fac in terms(k,m,a,b,c,w,n):
        v=vp(coeff,p); power+=M*v; coeff//=p**v
        if power>cap: continue
        for i,vv in multiply_factors(fac,cap-power).items(): total[power+i]+=coeff*vv
    total={i:v for i,v in total.items() if v}
    if not total: return None
    low0=min(total)
    reduced=defaultdict(int)
    for i,v in total.items():
        q,r=divmod(i-low0,M)
        reduced[r]+=v*p**q
    vv=min((low0+r+M*vp(v,p) for r,v in reduced.items() if v),default=cap+1)
    return vv if vv<=cap else None


def main():
    rng=Random(4104081)
    exact=0
    for _ in range(24):
        k=rng.choice((2,3)); m=rng.choice((2,3)); L=rng.choice((1,2))
        if 1+2*k+m*L>12: L=1
        a,b,c=(rng.randint(1,3) for _ in range(3)); w=tuple(rng.randint(1,3) for _ in range(L)); n=rng.choice((2,3,4)); x=rng.choice((2,3))
        assert transfer(k,m,a,b,c,w,n,x)==chain(k,m,a,b,c,w,n,x), (k,m,a,b,c,w,n,x)
        exact+=1
    cases=[]
    for _ in range(120):
        cases.append((rng.randint(2,7),rng.randint(2,7),rng.randint(1,7),rng.randint(1,7),rng.randint(1,5),tuple(rng.randint(1,5) for _ in range(rng.randint(1,3))),rng.randint(3,5),rng.choice((2,3,5))))
    # Force D=I with v=L and sum suffix masses equal to a+b.
    for p,n,L in ((2,4,1),(2,5,2),(3,3,1),(3,4,2),(5,3,1)):
        for w in ((3,)*L,(5,)*L):
            S=sum(sum(w[i:]) for i in range(L))
            for a in range(1,min(S,5)):
                k=p**L; m=p**L+1
                cases.append((k,m,a,S-a,2,w,n,p))
    # Exceptional binary diagonal tie, including long paths and d=a.
    for v in (1,2):
        for L in (v+1,v+2):
            for a in (1,2,6):
                for d in (1,a,9):
                    w=(2,)*(L-1)+(d,)
                    cases.append((2**v,2**v+1,a,a,1,w,3,2))
    # Exceptional binary unequal tie, t=max(a+b,2a).
    for a,b,w in ((2,3,(5,)),(3,2,(6,)),(4,1,(2,3)),(2,5,(1,3))):
        if sum(sum(w[i:]) for i in range(len(w)))==max(a+b,2*a):
            v=len(w); cases.append((2**v,2**v+1,a,b,1,w,3,2))
    for case in cases:
        assert padic_val(*case) is not None, case
    print(f'{exact} exact rational ideal-chain comparisons; {len(cases)} exact ramified p-adic nonzero truncations PASS')

if __name__=='__main__': main()
