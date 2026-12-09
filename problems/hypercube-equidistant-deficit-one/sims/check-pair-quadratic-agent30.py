#!/usr/bin/env python3
"""Exact diagnostics for pair-fiber quadratic residue certificates (Agent30)."""
from fractions import Fraction
from itertools import combinations
from random import Random

rng = Random(301517)

def parity(x): return x.bit_count() & 1

def span(basis):
    out = [0]
    for v in basis:
        out += [x ^ v for x in out]
    assert len(set(out)) == len(out)
    return out

def dot(x, y): return parity(x & y)

def rank(vectors):
    piv = {}
    for v in vectors:
        while v:
            j = v.bit_length() - 1
            if j in piv: v ^= piv[j]
            else:
                piv[j] = v
                break
    return len(piv)

def dim(c):
    assert len(c) and len(c) & (len(c)-1) == 0
    return len(c).bit_length() - 1

def lin(basis, w):
    x = 0
    for i, v in enumerate(basis):
        if w >> i & 1: x ^= v
    return x

def inject(N, r):
    T = []
    while len(T) < r:
        x = rng.randrange(1 << N)
        if not parity(x) and rank(T + [x]) == len(T)+1: T.append(x)
    return T

def qT(T, w): return lin(T, w).bit_count() // 2 & 1

def qlift(T, U, w, N):
    t, u = lin(T, w), lin(U, w)
    return ((t.bit_count()//2) + (u & (((1<<N)-1)^t)).bit_count()) & 1

def lift(N, T, target):
    r = len(T); ones = (1<<N)-1
    assert rank(T+[ones]) == r+1
    corr = lambda w: target(w) ^ qT(T, w)
    U = []
    for i in range(r):
        e = 1<<i
        # Put each desired cross coefficient in one upper triangular entry.
        rhs = [corr(e)] + [corr(e ^ (1<<j)) ^ corr(e) ^ corr(1<<j) if j>i else 0 for j in range(r)]
        sol = [u for u in range(1<<N) if [dot(u,v) for v in [ones]+T] == rhs]
        assert sol
        U.append(rng.choice(sol))
    assert all(qlift(T,U,w,N)==target(w) for w in range(1<<r))
    return U

def rawL(N, t, u, s, z):
    a = ((1<<N)-1) ^ s ^ t
    w = ((z^u)&a).bit_count()
    return 2*a.bit_count()-4*w

def polar_rank(N, C, a):
    S = a
    short = [c for c in C if not c & ~S]
    hull = [c for c in short if all(not dot(c,d) for d in short)]
    return S.bit_count() - dim(short) - dim(hull)

fibers = chars = lifts = 0
for N in (4,6,8,10,12,16):
    for trial in range(12 if N < 16 else 5):
        r = rng.randrange(1, min(5,N//2-1)+1) if N<16 else 6
        ones = (1<<N)-1
        T = inject(N,r)
        while ones in span(T): T = inject(N,r)
        linear = rng.randrange(1<<r)
        cross = [(i,j) for i in range(r) for j in range(i+1,r) if rng.randrange(2)]
        def target(w): return dot(w,linear) ^ (sum((w>>i&1)*(w>>j&1) for i,j in cross)&1)
        U = lift(N,T,target); lifts+=1
        labels = [0]+[1<<i for i in range(r)]
        choices = [w for w in range(1<<r) if w not in labels]
        rng.shuffle(choices); labels += choices[:max(0,min(N-1,r+5)-len(labels))]
        # Random affine approximation, not necessarily minimizing mismatch.
        ell, c = rng.randrange(1<<r),rng.randrange(2)
        K = [w for w in labels if target(w) != (dot(w,ell)^c)]
        if len(K)>7: continue
        C0=span(T)
        ss=[s for s in range(1<<N) if not parity(s) and (ones^s) not in C0]
        rng.shuffle(ss)
        for s in ss[:8 if N<16 else 3]:
            v=ones^s; C=span(T+[v]); a={w:v^lin(T,w) for w in labels}
            F=[z for z in range(1<<N) if all((rawL(N,lin(T,w),lin(U,w),s,z)//4&1)==(1^target(w)^dot(w,ell)^c) for w in labels)]
            assert len(F)==1<<(N-r-1)
            qvals=[[rawL(N,lin(T,w),lin(U,w),s,z)//8&1 for w in K] for z in F]
            assert all(rawL(N,lin(T,w),lin(U,w),s,z)%8==0 for w in K for z in F)
            good=sum(all(q) for q in qvals)
            direct=sum(all(rawL(N,lin(T,w),lin(U,w),s,z)%16 for w in labels) for z in F)
            assert good==direct
            E=Fraction(0); total=len(F)
            for J in range(1,1<<len(K)):
                aj=lin([a[w] for w in K],J)
                R=polar_rank(N,C,aj)
                assert R>=0 and R%2==0
                signed=sum((-1)**sum(q[i] for i in range(len(K)) if J>>i&1) for q in qvals)
                assert signed==0 or signed*signed*(1<<R)==len(F)**2
                E+=Fraction(1,1<<(R//2)); total+=(-1)**J.bit_count()*signed
                chars+=1
            assert good*(1<<len(K))==total
            assert good>=Fraction(len(F),1<<len(K))*(1-E)
            fibers+=1

# Exact expectation of shortened-code size, over all even subspaces of dim d.
short_checks=0
for N in (4,6):
    E=[x for x in range(1<<N) if not parity(x)]
    for d in range(1,N//2+1):
        spaces={frozenset([0])}
        for _ in range(d):
            spaces={frozenset(set(C)|{x^a for x in C}) for C in spaces for a in E if a not in C}
        for a in E[1:]:
            containing=[C for C in spaces if a in C]
            mean=Fraction(sum(sum(not c&~a for c in C) for C in containing),len(containing))
            formula=2+Fraction((2**d-2)*(2**(a.bit_count()-1)-2),2**(N-1)-2)
            assert mean==formula
            short_checks+=1

# Local 32-coordinate extension: no mod-3 witness, but preserve all mod-16 witnesses.
extension_checks=0
patterns=[p for p in range(32) if not parity(p)]
for residue,first in [(4,[-1]*5),(8,[1,1,1,-1,-1]),(12,[1]*5)]:
    loc=first+[1,-1]
    plus_needed=16-loc.count(1)
    loc += [1]*plus_needed + [-1]*(25-plus_needed)
    assert len(loc)==32 and sum(loc)==0
    assert all((residue-2*sum(loc[j] for j in range(5) if p>>j&1))%16 for p in patterns)
    assert (residue-2*(loc[5]+loc[6]))%16
    extension_checks+=len(patterns)+1
for x in range(32):
    assert len({(x^p).bit_count()%3 for p in patterns})==3
    extension_checks+=1
print(f'PASS: {lifts} prescribed quadratic lifts, {fibers} pair fibers, {chars} exact quadratic character sums, {short_checks} conditional shortening expectations, {extension_checks} extension tests')
