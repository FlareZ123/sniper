#!/usr/bin/env python3
"""Exact diagnostics for weighted-tail leading coefficient and envelope recursion."""
from fractions import Fraction as Q
from itertools import combinations
from math import factorial
from random import Random

def mask(items):
    return sum(1 << u for u in items)

def bits(u):
    return [1 << i for i in range(u.bit_length()) if u >> i & 1]

def add_laws(laws, weights):
    out = {}
    for law, w in zip(laws, weights):
        for N, a in law.items():
            out[N] = out.get(N, Q(0)) + w*a
    return {N:a for N,a in out.items() if a}

def block_law(n,d,perm=None):
    if perm is None: perm = list(range(n))
    return {mask(perm[i:i+d]):Q(d,n) for i in range(0,n,d)}

def rates(n,d,law):
    p=Q(d,n); q=1-p
    assert sum(law.values()) == 1
    assert all(N.bit_count()==d and a>0 for N,a in law.items())
    assert all(sum(a for N,a in law.items() if N & (1<<i))==p for i in range(n))
    z=[Q(0)]*(1<<n); a=[{} for _ in z]
    for U in range(1,1<<n):
        a[U]={u:sum(w/Q((N&U).bit_count()) for N,w in law.items() if N&u) for u in bits(U)}
        z[U]=1-sum(a[U].values())
        assert 0<=z[U]<=q
    return z,a

def leading(z,a,q,d):
    # Leading Laurent term at t=1/q of survival generating functions.
    orders=[-1]*len(z); coeff=[Q(0)]*len(z)
    for U in range(1,len(z)):
        children=[(U^u,w) for u,w in a[U].items() if w]
        j=max([0]+[orders[C] for C,w in children])
        numerator=(Q(1) if j==0 else Q(0)) + sum(w*coeff[C]/q for C,w in children if orders[C]==j)
        orders[U]=j+(z[U]==q)
        coeff[U]=numerator if z[U]==q else numerator/(1-z[U]/q)
        assert orders[U]<=d
    return coeff[-1]/factorial(d-1) if orders[-1]==d else Q(0)

def survival(z,a,H):
    v=[Q(0)]+[Q(1)]*(len(z)-1)
    out=[v[-1]]
    for h in range(H):
        v=[Q(0)]+[z[U]*v[U]+sum(w*v[U^u] for u,w in a[U].items()) for U in range(1,len(z))]
        out.append(v[-1])
    return out

def envelope(z,a,q,d,Lb):
    if not any(z[U]<q for U in range(1,len(z))): raise AssertionError('no fast states')
    delta=min(q-z[U] for U in range(1,len(z)) if z[U]<q)/2
    for count in range(1000):
        zu=[Q(0)]+[q if z[U]==q else z[U]+delta for U in range(1,len(z))]
        au=[{}]+[{u:w+delta for u,w in a[U].items()} for U in range(1,len(z))]
        if leading(zu,au,q,d)<Lb:
            return zu,au,count
        delta/=2
    raise AssertionError('no envelope found')

def main():
    rng=Random(5812)
    laws=[]
    for n,d in [(4,2),(6,2),(6,3),(8,2),(9,3)]:
        base=block_law(n,d)
        laws.append((n,d,base))
        for _ in range(12):
            ls=[base]; ws=[rng.randint(1,9)]
            for i in range(rng.randint(1,4)):
                perm=list(range(n)); rng.shuffle(perm)
                ls.append(block_law(n,d,perm)); ws.append(rng.randint(1,9))
            laws.append((n,d,add_laws(ls,[Q(w,sum(ws)) for w in ws])))
    # Non-complement-symmetric four triple law, each item appears twice.
    laws.append((6,3,{mask(t):Q(1,4) for t in [(0,1,2),(0,3,4),(1,3,5),(2,4,5)]}))
    # One isolated pair plus C4, and one isolated triple plus asymmetric six-item subsystem.
    laws.append((6,2,{mask((0,1)):Q(1,3),**{mask(e):Q(1,6) for e in [(2,3),(3,4),(4,5),(5,2)]}}))
    laws.append((9,3,{mask((0,1,2)):Q(1,3),**{mask(tuple(x+3 for x in t)):Q(1,6) for t in [(0,1,2),(0,3,4),(1,3,5),(2,4,5)]}}))
    states=checks=envs=max_halvings=0
    for n,d,law in laws:
        p=Q(d,n); q=1-p; b=n//d
        z,a=rates(n,d,law); states+=len(z)-1
        k=sum(w==p for w in law.values())
        expected=k*p**(d-1)*q**(-(d-1))/factorial(d-1)
        Lb=b*p**(d-1)*q**(-(d-1))/factorial(d-1)
        assert leading(z,a,q,d)==expected
        if k==b: continue
        zu,au,halvings=envelope(z,a,q,d,Lb); envs+=1; max_halvings=max(max_halvings,halvings)
        # Short exact recurrence sanity check only, not a proof of the infinite tail.
        if n<=6:
            f=survival(z,a,n+8); g=survival(zu,au,n+8)
            assert all(x<=y for x,y in zip(f,g)); checks+=len(f)
    print(f'PASS: {len(laws)} regular laws, {states} states, {envs} rational envelopes, max {max_halvings} halvings, {checks} exact finite recurrence comparisons.')

if __name__=='__main__': main()
