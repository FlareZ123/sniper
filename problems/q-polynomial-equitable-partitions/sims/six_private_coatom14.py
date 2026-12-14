#!/usr/bin/env python3
"""Necessary one-primary scalar-C3 coatom rank sequences for the six-primary case.
Pure Python, exact integer arithmetic, no layer-size/exponent cutoff.
"""
from itertools import combinations_with_replacement, product
from functools import lru_cache

# A=1, B=0, C=2. Trace gap values and normalized residues.
PAIRS = tuple(combinations_with_replacement(range(3), 2))

def vp(a, p):
    assert a != 0
    a = abs(a)
    t = 0
    while a % p == 0:
        t += 1
        a //= p
    return t

def prime(q):
    return q >= 2 and all(q % k for k in range(2, int(q**.5)+1))

def prime_power(q):
    if q <= 1:
        return None
    for p in range(2,q+1):
        if q % p == 0 and prime(p):
            v = vp(q,p)
            if p**v == q:
                return (p,v)
            return None
    return None

@lru_cache(None)
def viable(p, foreign, scale, X, Y, require_c=True):
    """Necessary rank sequence, using exact integer radial trace digits.

    All normalized lower-rank pair residues agree. Since X is nonzero
    modulo p, the three-label residue partition has at most one collision.
    Traces are injective in each fixed unordered residue-pair class.
    An exponent below S can be padded with its constant terminal pair;
    an exponent above S has constant pair and zero further digits.
    """
    assert scale == p*foreign and X > 0 and Y not in (0,X)
    assert X % p != 0
    M = 32//foreign
    vals = (0,X,Y)  # B,A,C
    t = {z:sum(vals[i] for i in z) for z in PAIRS}
    res = {z:tuple(sorted(vals[i]%p for i in z)) for z in PAIRS}
    S = 1+max(vp(a-b,p) for a in set(t.values()) for b in set(t.values()) if a != b)
    for first in PAIRS:
        if first == (0,0): # BB would give scalar double cyclotomic factor
            continue
        # Any equal pair is scalar. AC is necessarily diagonal because
        # it has a grade gap of 2 on a unit-containing slab.
        if first[0] == first[1] or first == (1,2):
            if max(abs(scale*vals[i]) for i in first) > 32*p:
                continue
        grp = tuple(z for z in PAIRS if res[z] == res[first])
        assert len({t[z] for z in grp}) == len(grp)
        for suffix in product(grp, repeat=S-1):
            states = (first,)+suffix
            if not any(1 in z for z in states):
                continue
            if require_c and not any(2 in z for z in states):
                continue
            trace = (0,)+tuple(t[z] for z in states)
            nxt = 0
            digits=[]
            for i in range(S,0,-1):
                jump = trace[i]-trace[i-1]
                pw = p**(i-1)
                if jump % pw:
                    break
                nxt += jump//pw
                if abs(nxt)>M:
                    break
                digits.append(nxt)
            else:
                return (states,trace[1:],tuple(reversed(digits)))
    return None

def run():
    for r, xmax in [(5,57),(7,20)]:
        M=32//r
        all_x=[]
        for X in range(1,xmax+1):
            for mu in ([1,2] if r==5 else [1]):
                if X%mu:
                    continue
                pp=prime_power(X//mu)
                if pp is not None and pp[0] not in (2,3,r):
                    all_x.append((X,mu,*pp))
        print('r=',r,'X possibilities:',all_x)
        survivors=[]
        n=0
        for X,mu,q,h in all_x:
            if X<=2*M:
                continue  # possible no C at immediate lower 3-rank, Y unbounded
            for Y in range(-2*M,2*M+1):
                if Y in (0,X) or Y%3 != X%3:
                    continue # normalized 3-residue: A and C merge
                n+=1
                a=viable(3,r,3*r,X,Y,True)
                if a is None:
                    continue
                b=viable(r,3,3*r,X,Y,True)
                if b is not None:
                    survivors.append((X,Y,mu,q,h,a,b))
        print('large gap candidates checked:',n,'survivors:',len(survivors))
        for x in survivors:
            print(x)

if __name__=='__main__':
    run()
