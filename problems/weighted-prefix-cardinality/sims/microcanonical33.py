#!/usr/bin/env python3
"""Exact diagnostics for the count-renewal and rational stock certificate."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random


def ud(code):
    C = set(code)
    S = {v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    seen = set()
    while S:
        if '' in S or S & C:
            return False
        seen |= S
        S = ({v[len(u):] for u in S for v in C if v.startswith(u)} |
             {u[len(v):] for u in S for v in C if u.startswith(v)}) - seen
    return True


def add_shift(out, dist, a, scale):
    for r, v in dist.items():
        out[r+a] += scale*v


def binom(n, p):
    return {a: comb(n,a)*p**a*(1-p)**(n-a) for a in range(n+1)}


def check(C, p):
    K = max(map(len,C)); N = 2*K+1
    mu = {w:p**w.count('a')*(1-p)**w.count('b') for w in C}
    F = sum(mu.values()); theta = {w:m/F for w,m in mu.items()}
    ell = sum(theta[w]*len(w) for w in C)
    B = [{0:Q(1)}]; P = [{0:Q(1)}]
    for k in range(1,N+1):
        b = defaultdict(Q); z = defaultdict(Q)
        for w,t in theta.items():
            if len(w)>=k:
                b[w[:k].count('a')] += t
            else:
                add_shift(b,B[k-len(w)],w.count('a'),t)
            for i in range(len(w)):
                s=w[i:]
                if len(s)>=k:
                    z[s[:k].count('a')] += t/ell
                else:
                    add_shift(z,B[k-len(s)],s.count('a'),t/ell)
        B.append(b); P.append(z)
        assert sum(b.values()) == sum(z.values()) == 1
    def completion(k, tail):
        out=defaultdict(Q)
        for w,t in theta.items():
            add_shift(out,tail(k-len(w)),w.count('a'),t)
        return out
    rec=completion(N,lambda k:P[k]); assert rec == P[N]
    S=completion(N,lambda k:binom(k,p)); U=binom(N,p)
    base=completion(K,lambda k:binom(k,p)); lifted=defaultdict(Q)
    for a,v in base.items(): add_shift(lifted,binom(N-K,p),a,v)
    assert dict(lifted) == dict(S)
    R={a:Q(sum(comb(N-len(w),a-w.count('a')) for w in C
        if 0<=a-w.count('a')<=N-len(w)),comb(N,a)) for a in U}
    assert all(U[a]*R[a] == F*S[a] for a in U)
    assert sum(U[a]*R[a] for a in U) == F
    if ud(C):
        assert F <= 1
        lhs=sum(U[a]*(R[a]-F)**2/(R[a]+F) for a in U)
        assert lhs*ell <= 8*N*(1-F)
        return True
    return False


def main():
    rng=Random(33120261210)
    words=[''.join(w) for k in range(1,6) for w in product('ab',repeat=k)]
    samples=[['a','b'],['aa','ab','ba','bb'],['a','ba'],['ab','ba'],['a','ab','bb']]
    samples += [rng.sample(words,rng.randint(1,10)) for _ in range(800)]
    total=good=0
    for C in samples:
        for p in (Q(1,3),Q(1,2),Q(2,3),Q(3,4)):
            good+=check(C,p); total+=1
    print(f'{total} exact renewal/lift/stock checks; {good} UD rational certificates PASS')

if __name__=='__main__': main()
