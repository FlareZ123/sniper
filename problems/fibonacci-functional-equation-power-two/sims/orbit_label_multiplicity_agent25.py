#!/usr/bin/env python3
"""Literal T-orbit diagnostic for analytic orbit-label/stabilizer theorem."""
from collections import Counter, defaultdict
from math import isqrt, lcm

def prime(p):
    return p>=2 and all(p%q for q in range(2,isqrt(p)+1))
def order(a,p):
    b=a; n=1
    while b!=1: b=b*a%p; n+=1
    return n

def test(p,a,b):
    A,B=order(a,p),order(b,p)
    if A>B: a,b,A,B=b,a,B,A
    L=lcm(A,B); d=order(a*pow(b,-1,p)%p,p)
    # Literal walk through all p^2 states (not the compressed ratio generator).
    seen=bytearray(p*p)
    supports=defaultdict(list)
    for i in range(1,p*p):
        if seen[i]: continue
        u,v=divmod(i,p); x,y=u,v; proj=[]
        while not seen[x*p+y]:
            seen[x*p+y]=1; proj.append((x+y)%p)
            x,y=x*a%p,y*b%p
        assert (x,y)==(u,v)
        if 0 not in proj and len(set(proj))==len(proj):
            supports[frozenset(proj)].append((u,v))
    mixed=extra=0
    fourth=[s for s in range(1,p) if pow(s,4,p)==1]
    for S,labels in supports.items():
        assert len(labels)==(2 if A==B else 1), (p,S,labels)
        pure=[not(u and v) for u,v in labels]
        assert all(pure) or not any(pure)
        if all(pure): continue
        mixed+=1
        u,v=labels[0]
        assert sum(pow(x,4,p) for x in S)%p==L*6*pow(u*v,2,p)%p
        actual={s for s in fourth if {s*x%p for x in S}==S}
        expect=L//d
        if A==B and d%4==0 and (pow(u,d,p)+pow(v,d,p))%p==0:
            expect=4; extra+=1
        assert len(actual)==expect,(p,S,actual,expect)
    return A==B,mixed,extra,len(supports)

if __name__=='__main__':
    tally=Counter()
    for p in range(7,522):
        if not prime(p): continue
        roots=[a for a in range(p) if (a*a-a-1)%p==0]
        if not roots: continue
        assert len(roots)==2
        eq,mixed,extra,n=test(p,*roots)
        tally['equal_primes' if eq else 'unequal_primes']+=1
        tally['equal_mixed_supports' if eq else 'unequal_mixed_supports']+=mixed
        tally['order4_stabilizers_with_K2']+=extra
        tally['all_supports']+=n
    print(dict(tally))
