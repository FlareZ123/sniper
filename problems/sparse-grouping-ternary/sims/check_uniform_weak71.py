#!/usr/bin/env python3
"""Exact rational regressions for the conditional lemmas, not the analytic proof."""
from fractions import Fraction as F
from itertools import product
import random


def mean(x):
    return sum(x, F(0)) / len(x)


def oscillation(x):
    u = mean(x)
    return sum(abs(z-u) for z in x) / (len(x)*u)


def variance(x):
    u = mean(x)
    return sum((z/u-1)**2 for z in x) / len(x)


def stop_check(x, alpha):
    """Check every step of the induction using a balanced interval tree."""
    if len(x) == 1:
        return 0
    u = mean(x)
    stopped, leaves = [], []

    def descend(lo, hi, par):
        y = x[lo:hi]
        v = mean(y)
        if par is not None:
            assert abs(v-par) <= 3*alpha*par
        if abs(v-u) > 4*alpha*u:
            assert abs(v-u) <= 8*alpha*u
            stopped.append(y)
        elif hi-lo == 1:
            leaves.append(y[0])
        else:
            mid = (lo+hi)//2
            descend(lo, mid, v)
            descend(mid, hi, v)

    descend(0, len(x), None)
    q = F(sum(map(len, stopped)), len(x))
    assert q <= F(1,4)
    assert len(leaves)+sum(map(len, stopped)) == len(x)
    between = (sum(((v/u-1)**2 for v in leaves), F(0)) +
               sum(len(y)*(mean(y)/u-1)**2 for y in stopped))/len(x)
    within = sum((F(len(y),len(x))*(mean(y)/u)**2*variance(y)
                  for y in stopped), F(0))
    assert between <= 28*alpha**2
    assert between+within == variance(x)
    count = len(stopped)
    for y in stopped:
        count += stop_check(y, alpha)
    assert variance(x) <= 64*alpha**2
    return count


def max_osc(x):
    return max(oscillation(x[i:j]) for i in range(len(x))
               for j in range(i+1,len(x)+1))


def prefix_error(x):
    S, cur, ans = sum(x), F(0), F(0)
    for j,z in enumerate(x,1):
        cur += z
        ans = max(ans,abs(cur/S-F(j,len(x))))
    return ans


def split_weights(m, eta, rng):
    # Deliberately use the weaker TV hypothesis only.
    raw = [1+rng.randrange(-4,5)*eta/4 for _ in range(m)]
    p = [z/sum(raw) for z in raw]
    assert sum(abs(z-F(1,m)) for z in p) <= 4*eta
    assert max(p) <= F(3,4)
    return p


def tree_weights(m,t,r,eta,rng):
    if r == 0:
        raw = [F(rng.randrange(1,100)) for _ in range(t)]
        return [v/sum(raw) for v in raw]
    out = []
    for p in split_weights(m,eta,rng):
        out.extend(p*z for z in tree_weights(m,t,r-1,eta,rng))
    return out


def coarse_check(m,t,r,eta,rng):
    k = t*m**r
    L = m**(r+1)
    p = split_weights(m,eta,rng)
    cells = [tree_weights(m,t,r,eta,rng) for _ in range(m)]
    D = max(map(prefix_error,cells))
    assert D <= 8*eta+F(3,4)**r
    raw = [p[j]*v for j in range(m) for v in cells[j]]
    X = [sum(raw[i*L:(i+1)*L]) for i in range(t)]
    Y = [sum(p[j]*F(max(0,min((i+1)*L,(j+1)*k)-max(i*L,j*k)),k)
             for j in range(m)) for i in range(t)]
    assert sum(X)==sum(Y)==1
    assert sum(abs(y-F(1,t)) for y in Y) <= sum(abs(z-F(1,m)) for z in p)
    crossed = [i*L//k for i in range(1,t) if i*L%k]
    assert len(crossed)==len(set(crossed))
    assert sum(abs(x-y) for x,y in zip(X,Y)) <= 2*D*sum(p[j] for j in crossed)
    assert sum(abs(x-F(1,t)) for x in X) <= 4*eta+2*D


def main():
    rng=random.Random(711215)
    tests=stops=0
    for n in range(1,7):
        for a in product((100,101,104),repeat=n):
            x=list(map(F,a)); alpha=max_osc(x)
            assert alpha <= F(1,24)
            stops += stop_check(x,alpha); tests+=1
    # Long slow ramps exercise nonempty stopping regions, not just near-constant leaves.
    for n in (31,64,127,256):
        for step in (25,100,200):
            x=[F(100000+step*((n//i).bit_length()-1)) for i in range(1,n+1)]
            alpha=max_osc(x)
            assert alpha <= F(1,24)
            stops += stop_check(x,alpha); tests+=1
    assert stops>0
    geom=0
    for m in range(2,7):
        for t in range(1,m+1):
            for r in range(4):
                for eta in (F(1,64),F(1,4096)):
                    coarse_check(m,t,r,eta,rng); geom+=1
    print(f'PASS: {tests} exact variance profiles ({stops} nontrivial stops); {geom} exact coarse-grid/prefix cases')

if __name__=='__main__':
    main()
