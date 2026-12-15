#!/usr/bin/env python3
"""Exact coefficient prime spectrum for path/cycle graphs (A39).

Finite compression enumerates every nonzero connected coefficient with
positive exponents, up to repeated adjacent 1 pairs; see manuscript.
The literal expansion cross-check is independent of the transfer recurrence.
"""
from itertools import product
from math import factorial
import argparse

I = (1, 0, 0, 1)

def mat(e):
    return (e, -1, e*(e-1), -e)

def mul(A, B):
    a,b,c,d = A
    e,f,g,h = B
    return (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)

def coeff(profile, cyclic):
    t = sum(profile) - (len(profile) if cyclic else len(profile)-1)
    if t < 0: return 0
    P = I
    for e in (profile if cyclic else profile[:-1]):
        P = mul(P, mat(e))
    scalar = P[0]+P[3] if cyclic else P[0]+P[1]*profile[-1]
    num = factorial(t)*scalar
    den = 1
    for e in profile: den *= factorial(e)
    assert num % den == 0, (profile, cyclic, num, den)
    return num//den

def compositions(t):
    if t == 0:
        yield ()
    else:
        for a in range(1,t+1):
            for b in compositions(t-a): yield (a,)+b

def prefixes(E, cyclic):
    for comp in compositions(E):
        if not comp:
            if cyclic: yield ()  # even all-ones trace 2; odd trace 0
            else:
                yield ()
                yield (1,)
            continue
        for bits in product(range(2),repeat=len(comp)+(not cyclic)):
            result = []
            if not cyclic and bits[0]: result.append(1)
            for a,b in zip(comp,bits[-len(comp):]):
                result.append(a+1)
                if b: result.append(1)
            yield tuple(result)

def profiles(t, cyclic):
    if cyclic:
        yield from prefixes(t, True)
    elif t >= 1:
        for a in range(t):
            for pre in prefixes(t-1-a,False):
                yield pre+(a+1,)

def prime_factors(z):
    z=abs(z)
    q=2
    while q*q<=z:
        if z%q==0:
            yield q
            while z%q==0: z//=q
        q=3 if q==2 else q+2
    if z>1: yield z

def literal(profile, cyclic):
    n=len(profile)
    edges=[(i,i+1) for i in range(n-1)]+([(n-1,0)] if cyclic else [])
    t=sum(profile)-len(edges)
    if t<0:return 0
    ans=0
    for bits in product(range(2),repeat=len(edges)):
        r=list(profile)
        for (u,v),b in zip(edges,bits): r[v if b else u]-=1
        if min(r,default=0)<0:continue
        den=1
        for x in r:den*=factorial(x)
        ans+=(-1)**sum(bits)*factorial(t)//den
    return ans

def crosscheck():
    count=0
    for n in range(1,6):
        for d in product(range(4),repeat=n):
            for cyclic in (False,True):
                if cyclic and n==1:continue
                assert coeff(d,cyclic)==literal(d,cyclic),(d,cyclic)
                count+=1
    print('literal coefficient crosschecks:',count)

def spectrum(p,C):
    bad={}
    count=0
    for t in range(C+1):
        for cyc in (False,True):
            for d in profiles(t,cyc):
                z=coeff(d,cyc)
                if not z:continue
                count+=1
                for q in prime_factors(z):
                    if q>=p:bad.setdefault(q,(t,'cycle' if cyc else 'path',d,z))
        print(f't={t} cumulative_nonzero={count} bad={sorted(bad)}')
    for q,w in sorted(bad.items()):print(q,w)
    return set(bad)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--p',type=int,default=7)
    ap.add_argument('--c',type=int,default=None)
    args=ap.parse_args()
    c=args.p-1 if args.c is None else args.c
    assert args.p>c>=0
    crosscheck()
    ans=spectrum(args.p,c)
    known={(3,2):set(),(5,4):{5},(7,4):set(),(7,5):{11},(7,6):{7,11,19}}
    if (args.p,c) in known:assert ans==known[args.p,c]
