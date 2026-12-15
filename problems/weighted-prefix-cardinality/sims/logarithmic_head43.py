#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Agent43's two-scale head theorem."""
from math import comb, isqrt
from fractions import Fraction
from itertools import combinations
from collections import Counter
import random

def pars(X):
    r = 16 + ((X-1).bit_length()+1)//2
    L = 64*r+8
    q = isqrt(isqrt(X))
    if q**4 < X:
        q += 1
    T = 256*q
    return r,L,T

def capacity(X,ell,t,D):
    return comb(ell-5,t-1) >= 3*(1 << (D-1))*((ell+2)**2+X*(ell+2))

def stock(d,v,S):
    H=J=0
    out=[]
    for s in range(S+1):
        H+=1-d.get(s,0)
        J+=H-v.get(s,0)
        out.append((H,J))
    return out

def sp(words):
    """Literal Sardinas-Patterson, no heuristic cutoff."""
    words=tuple(sorted(set(words)))
    if not words or '' in words:
        return bool(words) and '' not in words
    U={y[len(x):] for x in words for y in words if x!=y and y.startswith(x)}
    seen=set()
    while U:
        if '' in U:
            return False
        F=frozenset(U)
        if F in seen:
            return True
        seen.add(F)
        U={y[len(x):] for x in U for y in words if y.startswith(x)} | {
            x[len(y):] for x in U for y in words if x.startswith(y)}
    return True

def fixture(e):
    # All low words are common conjugates of a prefix family, via w'b=bw.
    raw={'b'} | {'a'*i+'b'+'a'*(s-i)+'b' for s in range(1,e+1) for i in range(1,s+1)}
    rot={w:'b'+w[:-1] for w in raw}
    assert all(rot[w]+'b'=='b'+w for w in raw)
    base=set(rot.values())
    Y=rot['a'*e+'bb']
    low=base-{Y}
    # Long pure-a macro token is safe: every a-run in a concatenation of base
    # is shorter than N; quotient/remainder restores marker multiplicities.
    r,L,T=pars(max(2,e))
    N=max(2*(e+2)+1,L+10)
    X='a'*N
    # Shor endpoint set is UD; shift each initial run by one, preserving UD.
    pairs=[(i,j) for i,js in [(0,[0,1,7,13,14]),(3,[0,2,4,6]),
                              (8,[0,2,4,6]),(11,[0,1,2])] for j in js]
    macro={'x'*(i+1)+'y'+'x'*j for i,j in pairs}
    assert sp(macro)
    # Substitution of macro UD code plus other distinct singleton tokens.
    high={X*(i+1)+Y+X*j for i,j in pairs}
    code=low | high
    assert len(code)==len(low)+len(high)
    assert 'bab' in low and 'b' in low  # neither orientation canonical-leading
    d=Counter(w.count('a') for w in code if w.count('b')==1)
    v=Counter(w.count('a') for w in code if w.count('b')==2)
    assert all(w.count('b') in (1,2) for w in code)
    HJ=stock(d,v,e+L-1)
    assert all(H>=0 and J>=0 for H,J in HJ)
    assert HJ[e-1]==(e-1,0) and HJ[e][1]==1
    assert sum(v[s] for s in range(e))>=e*(e-1)//2
    for p in (Fraction(1,3),Fraction(2,3),Fraction(7,8)):
        q=1-p
        head=sum((q*d[s]+q*q*v[s])*p**s for s in range(e))
        assert head==1-p**e*(1+(e-1)*q)
    # Direct SP of the finite conjugate low alphabet and the macro token
    # alphabet (without the long high dictionary, whose UD follows by substitution).
    assert sp(base)
    assert sp(base|{X})
    return len(code),N

def tag(root,length,t,choice):
    # choice is a tuple of t-1 distinct earlier b positions; last is b.
    bits=['a']*length
    for i in choice:
        bits[i]='b'
    bits[-1]='b'
    return root+''.join(bits)

def tests():
    rng=random.Random(4315689)
    xs=set(range(2,513))
    for k in range(1,257):
        xs.update([max(2,(1<<k)-1),1<<k,(1<<k)+1])
    xs.update(rng.randrange(2,1<<100) for _ in range(256))
    cap=0
    for X in sorted(xs):
        r,L,T=pars(X)
        assert X <= 1 << (2*(r-16))
        assert (1 << (3*r+26)) >= 48*(64*r+10)**2
        for ell in (L,L+1,2*L,3*L+5):
            assert capacity(X,ell,r,r+4)
            cap+=1
        for ell in (T,T+1,2*T,max(T,L)):
            assert capacity(X,ell,8,11)
            cap+=1
        # Exact squared form of the variable splitting-factor bound.
        assert (1 << (2*(r+3))) <= (1 << 40)*X
        assert T>=256 and (T//256)**4>=X
        # Upper size estimate without floating point (use integer roots).
        assert 3*(1<<20)*(514**2+514)*4 < (1<<42)
    # Terminal-b tags across distinct lengths and two disjoint lane roots.
    sample=[]
    for root,t in [('bba',3),('bbb',4)]:
        for length in range(t,t+5):
            for c in combinations(range(length-1),t-1):
                sample.append(tag(root,length,t,c))
    sample=sorted(sample)
    assert len(sample)==len(set(sample))
    assert all(not v.startswith(u) for u,v in zip(sample,sample[1:]))
    fixtures=[(e,*fixture(e)) for e in (2,3,5,8,12)]
    print('PASS capacity inequalities:',cap,'X values:',len(xs))
    print('PASS terminal tags:',len(sample),'noncanonical UD fixtures:',fixtures)
    print('PASS exact quadratic amortization constant')

if __name__=='__main__':
    tests()
