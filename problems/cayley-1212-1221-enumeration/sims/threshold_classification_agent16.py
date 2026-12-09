#!/usr/bin/env python3
"""Finite diagnostics for the threshold classification (not a proof of asymptotics)."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, permutations
from math import factorial


def endpoint_paths():
    """All canonical endpoint paths on tracked letters 1,2, optional 3."""
    def go(states, states_so_far, labels):
        if 1 not in states:
            yield states_so_far, labels
        for i, status in enumerate(states):
            for nxt in ((1, 2) if status == 0 else (2,) if status == 1 else ()):
                new = states[:i] + (nxt,) + states[i+1:]
                yield from go(new, states_so_far + (new,), labels + (i+1,))
    return list(go((0,0), ((0,0),), ()))


def block_poly(state, left, right, cap, primitive):
    """Exact loop-block count by (length, c12, c13, c23)."""
    alphabet = [i+1 for i, s in enumerate(state) if s == 1] + [3]
    result = Counter()
    dp = Counter({(left,0,0,0): 1})
    for n in range(cap+1):
        for (prev,a,b,c), count in dp.items():
            if not primitive or prev is None or prev != right:
                result[n,a,b,c] += count
        nd = Counter()
        for (prev,a,b,c), count in dp.items():
            for x in alphabet:
                if primitive and x == prev:
                    continue
                nd[x,a+int(x==2 and state[0]==1),
                   b+int(x==3 and state[0]==1),
                   c+int(x==3 and state[1]==1)] += count
        dp = nd
    return result


def multiply(a, b, maxlen):
    out = Counter()
    for (n,x,y,z), v in a.items():
        for (m,A,B,C), w in b.items():
            if n+m <= maxlen:
                out[n+m,x+A,y+B,z+C] += v*w
    return out


def path_counts(maxlen, qmax, primitive):
    """Central diagonal by a separate exterior-slack polynomial."""
    result = Counter()
    overlap_paths = 0
    for states, labels in endpoint_paths():
        e = len(labels)
        if e > maxlen:
            continue
        d2 = sum(x==2 and states[i][0]==1 for i,x in enumerate(labels))
        outside = Counter({(e,0,0,0):1})
        central = None
        for i,state in enumerate(states):
            block = block_poly(state, labels[i-1] if i else None,
                               labels[i] if i<e else None, maxlen-e, primitive)
            if state == (1,1):
                assert central is None
                central = block
            else:
                outside = multiply(outside, block, maxlen)
        if central is None:
            for (n,a,b,c),v in outside.items():
                assert a == 0
                for q in range(max(d2,b,c),qmax+1):
                    result[n,q] += v
        else:
            overlap_paths += 1
            # E_j(z): exterior words permitted by remaining cap j for letter 3.
            E = Counter()
            for (n,a,b,c),v in outside.items():
                assert a == 0
                for j in range(max(b,c),qmax+1):
                    E[n,j] += v
            # [X^q Y^q] C(X,Y) X^d2/(1-X) * sum_j E_j Y^j.
            for (m,a,b,c),v in central.items():
                assert b == c
                for q in range(max(d2+a,b),qmax+1):
                    for n in range(maxlen-m+1):
                        result[n+m,q] += v * E[n,q-b]
    assert overlap_paths == 4
    return result


def literal_counts(maxlen,qmax,primitive):
    out = Counter()
    for n in range(maxlen+1):
        for w in product(range(1,4),repeat=n):
            if primitive and any(a==b for a,b in zip(w,w[1:])):
                continue
            c = 0
            for a in (1,2):
                pos = [i for i,x in enumerate(w) if x==a]
                if len(pos)>1:
                    for b in range(a+1,4):
                        c = max(c, w[pos[0]+1:pos[-1]].count(b))
            for q in range(c,qmax+1):
                out[n,q] += 1
    return out


def central_direct(r,Nmax,z,L,R):
    """Primitive literal DP weighted by z^length and exact positive counts."""
    zero = (0,)*r
    ans = defaultdict(F)
    dp = {(L,zero): F(1)}
    for length in range(2*Nmax+2):
        nd = defaultdict(F)
        for (last,n),v in dp.items():
            if last!=R:
                ans[n] += v
            for c in range(1,r+2):
                if c==last or (c>1 and sum(n)==Nmax):
                    continue
                m = n if c==1 else n[:c-2]+(n[c-2]+1,)+n[c-1:]
                nd[c,m] += v*z
        dp = nd
    assert not dp
    return ans


def central_markov(r,Nmax,z,L,R):
    x = 1/(r-1+r*z)
    rho = z/x
    ans = defaultdict(F)
    for N in range(1,Nmax+1):
        for w in product(range(2,r+2),repeat=N):
            s = x*(int(w[0]!=L)+z*int(L!=1))
            t = int(w[-1]!=R)+z*int(R!=1)
            p = s*t*rho**N
            for a,b in zip(w,w[1:]):
                p *= x*(z+int(a!=b))
            n = tuple(w.count(i) for i in range(2,r+2))
            ans[n] += p
    return ans


def critical_weights():
    for r in range(2,15):
        z = F(1,r+1)
        w = F(factorial(r)**2)*z**(2*r)
        for j in range(1,r+1):
            w /= (1-j*z)**2
        assert w==1
        z = F(1,r)
        w = F(factorial(r)**2)*z**(2*r)*(1+z)**2
        for j in range(1,r):
            w /= (1-j*z)**2
        assert w==(1+z)**2


if __name__ == '__main__':
    cells = 0
    for primitive in (False,True):
        a = path_counts(9,4,primitive)
        b = literal_counts(9,4,primitive)
        assert a==b, (primitive,a-b,b-a)
        cells += 50
    print('PASS k=3 diagonal/exterior decomposition:',cells,'length-threshold cells; 4 overlap paths per mode')
    tests=0
    for r in range(2,5):
        for z in (F(1,r), (F(1,r)+F(1,r-1))/2):
            for L,R in product(range(1,r+1),repeat=2):
                a=central_direct(r,5,z,L,R)
                b=central_markov(r,5,z,L,R)
                assert all(a[n]==v for n,v in b.items())
                assert {n for n in a if sum(n) and a[n]}==set(b)
                tests += len(b)
    print('PASS primitive Markov block identities:',tests,'exact rational comparisons')
    critical_weights()
    print('PASS both critical prefactors for r=2..14')
