#!/usr/bin/env python3
"""Exact modular obstruction for l=1 in prime-order-inside-agent67.md.
No external libraries. Run: python3 semiprime_singleton_moments_director.py 10000
"""
from collections import Counter
from fractions import Fraction
from math import isqrt
from random import Random
import sys


def primes(n):
    s = bytearray(b'\x01')*(n+1)
    s[:2] = b'\x00\x00'
    for i in range(2, isqrt(n)+1):
        if s[i]: s[i*i:n+1:i] = b'\x00'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if s[i]]


def factors(n):
    n = abs(n); p = 2
    while p*p <= n:
        if n%p == 0:
            yield p
            while n%p == 0: n //= p
        p += 1 if p == 2 else 2
    if n > 1: yield n


def isprime(n):
    return n >= 2 and next(factors(n)) == n


def tables(d):
    inv = [0]*d; inv[1] = 1
    for i in range(2,d): inv[i] = -(d//i)*inv[d%i]%d
    pref = [[0]*d for _ in range(5)]
    for i in range(1,d):
        v = 1
        for j in range(1,5):
            v = v*inv[i]%d
            pref[j][i] = (pref[j][i-1]+v)%d
    roots = [None]*d
    for a in range((d+1)//2): roots[a*a%d] = a
    return inv,pref,roots


def ds(d,e,r,m,inv,pref):
    t=r+1
    S=[m-r]+[(pow(inv[e],j,d)*pref[j][m]-pref[j][r])%d for j in range(1,5)]
    D0=m*t-e*m*(m+1)//2-r*(r+1)//2
    return [D0%d]+[(t*S[j]-S[j-1])%d for j in range(1,5)]


def moments(d,r,A,D,inv):
    t=r+1; z,b,c,f,g=D
    B2=((t*t-1)*c-2*t*b+z)*inv[3]%d
    B3=((t*t-1)*f-2*t*c+b)%d
    B4=((t*t-1)*g-2*t*f+c)*inv[3]%d
    C4=((3*t**4-10*t*t+7)*g+(-12*t**3+20*t)*f+(18*t*t-10)*c-12*t*b+3*z)*inv[15%d]%d
    return [z,A*b%d,(A*A*c+B2)%d,(A**3*f+A*B3)%d,(A**4*g+6*A*A*B4+C4)%d]


def direct(d,e,r,X,inv):
    P=[0]*d; W=[0]*d
    for i in range(1,r+1):
        for h in range(r-i+1): P[(X-h)*inv[i]%d]+=1
    for i in range(e,d+r+1,e):
        for h in range(d+r-i+1): W[(X-h)*inv[i%d]%d]+=1
    return [w-p for w,p in zip(W,P)]


def verify_formula():
    rng=Random(20261208); count=0
    pp=primes(97)
    for d in pp:
        if d<7: continue
        inv,pref,roots=tables(d)
        for e in pp:
            if not 5<=e<d: continue
            for _ in range(8):
                r=rng.randrange(d); X=rng.randrange(d); m=(d+r)//e
                v=direct(d,e,r,X,inv)
                actual=[sum(n*pow(2*y-1,j,d) for y,n in enumerate(v))%d for j in range(5)]
                assert actual==moments(d,r,(2*X-r)%d,ds(d,e,r,m,inv,pref),inv)
                count+=1
    return count


def run(n):
    pp=primes(n); count=Counter(); survivors=[]
    for d in pp:
        if d<7: continue
        inv,pref,roots=tables(d)
        for e in pp:
            if not 5<=e<d: continue
            for m in range(d//e,(2*d-1)//e+1):
                a=roots[(1-4*(e-1)*m*(m+1))%d]
                if a is None: continue
                for z in {a,-a}:
                    r=(m+(z-1)*inv[2])%d
                    if (d+r)//e!=m: continue
                    D=ds(d,e,r,m,inv,pref); assert D[0]==0
                    count['zero']+=1
                    B2=moments(d,r,0,D,inv)[2]
                    if D[1]: xs=[0] if not B2 else []
                    elif D[2]:
                        b=roots[-B2*inv[D[2]]%d]
                        xs=[] if b is None else list({b,(-b)%d})
                    elif B2: xs=[]
                    else:
                        count['degenerate']+=1; xs=list(range(d))
                    if not xs: continue
                    count['one_two']+=1; count['targets']+=len(xs)
                    xs=[A for A in xs if not moments(d,r,A,D,inv)[3]]
                    if not xs: continue
                    count['three']+=1
                    xs=[A for A in xs if not moments(d,r,A,D,inv)[4]]
                    if not xs: continue
                    count['four']+=1
                    for A in xs:
                        X=(A+r)*inv[2]%d
                        v=direct(d,e,r,X,inv)
                        if len(set(v))==1: survivors.append((d,e,r,X))
    return dict(count),survivors


def boundary():
    # Comparable d<15e. For r=0 or r=d-2 the total and first two
    # moments force the listed nonzero rational numerator to vanish mod d.
    checked=[]; candidates=[]
    for mode in (0,-2):
        H=Fraction(0)
        for m in range(1,30):
            H+=Fraction(1,m)
            if m%2 or (mode==0 and m>=15): continue
            f=(m+1)*H-2*m if mode==0 else m*H-2*(m+1)
            assert f
            fac=list(factors(f.numerator)); checked.append((mode,m,f.numerator,fac))
            for d in fac:
                if d<7 or d<=m: continue
                x,y=(d+2,m+1) if mode==0 else (2*d-2,m)
                if x%y: continue
                e=x//y; r=0 if mode==0 else d-2
                if 5<=e<d<15*e and isprime(e) and (d+r)//e==m:
                    candidates.append((d,e,r,m))
    return checked,candidates


if __name__=='__main__':
    print('Direct moment checks:',verify_formula())
    checked,candidates=boundary()
    print('Boundary numerator factorizations:',checked)
    print('Boundary candidates:',candidates); assert not candidates
    n=int(sys.argv[1]) if len(sys.argv)>1 else 10000
    count,survivors=run(n);print('Bound',n,'counts',count,'literal survivors',survivors)
    assert not survivors
