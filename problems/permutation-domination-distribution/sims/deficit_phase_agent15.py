#!/usr/bin/env python3
"""Literal finite checks of the combinatorial bridge, not a proof of asymptotics."""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import comb, factorial, log, exp, sqrt


def components(p):
    start = 0
    for i, v in enumerate(p):
        if i == 0 or start == i:
            mx = v
        else:
            mx = max(mx, v)
        if mx == i:
            yield tuple(x-start for x in p[start:i+1])
            start = i+1


def literal(p):
    n = len(p)
    a = [1 << i for i in range(n)]
    for i in range(n):
        for j in range(i+1, n):
            if p[i] > p[j]:
                a[i] |= 1 << j
                a[j] |= 1 << i
    full = (1 << n)-1
    union = [0]*(full+1)
    k, t = n+1, 0
    for x in range(full+1):
        if x:
            u = x & -x
            union[x] = union[x-u] | a[u.bit_length()-1]
        if union[x] == full:
            z = x.bit_count()
            if z < k:
                k,t = z,1
            elif z == k:
                t += 1
    return n-k,t,a


def exact(max_n=8):
    connected = Counter()
    allhist = defaultdict(Counter)
    marker = Counter()
    checks = 0
    for n in range(max_n+1):
        for p in permutations(range(n)):
            r,t,a = literal(p)
            allhist[n][r,t] += 1
            cs = list(components(p))
            for i, part in enumerate(cs):
                e,v,_ = literal(part)
                if e >= 2:
                    residual = cs[:i] + cs[i+1:]
                    marker[n,len(part),e,r,len(residual)] += 1
            if len(cs) == 1 and n >= 2:
                connected[n,r,t] += 1
                A = [i for i in range(n) if all(p[j] < p[i] for j in range(i))]
                B = [i for i in range(n) if all(p[i] < p[j] for j in range(i+1,n))]
                assert not set(A)&set(B)
                assert len(A) >= n-r and len(B) >= n-r
                for S in (A,B):
                    cover = 0
                    for i in S:
                        cover |= a[i]
                    assert cover == (1 << n)-1
                checks += 1
    for (m,e) in {(m,e) for m,e,t in connected}:
        k = m-e
        c = sum(v for (mm,ee,t),v in connected.items() if (mm,ee)==(m,e))
        assert c*factorial(k)**4*factorial(e-k) <= factorial(m)**2
    for n in range(max_n+1):
        pred = Counter()
        for m,e,t in [(1,0,1)]+list(connected):
            if m > n:
                continue
            c = 1 if m==1 else connected[m,e,t]
            for (r,u),v in allhist[n-m].items():
                pred[e+r,t*u] += c*v
        if n:
            assert pred == allhist[n]
        # Independent core/gap DP: non-singleton lists, then insert singletons.
        D = [Counter() for _ in range(n+1)]
        D[0][0,0,1] = 1
        for s in range(1,n+1):
            for (m,e,t),c in connected.items():
                if m <= s:
                    for (r,j,u),v in D[s-m].items():
                        D[s][r+e,j+1,u*t] += c*v
        got=Counter()
        for s in range(n+1):
            for (r,j,t),v in D[s].items():
                got[r,t] += v*comb(n-s+j,j)
        assert got == allhist[n]
    # Unique giant insertion identity, including count of residual components.
    for (n,m,e,r,j),v in marker.items():
        if 2*e <= r:
            continue
        gc = sum(c for (mm,ee,t),c in connected.items() if (mm,ee)==(m,e))
        rc=0
        for p in permutations(range(n-m)):
            rr,_,_=literal(p)
            if rr==r-e and len(list(components(p)))==j:
                rc += 1
        assert v == gc*rc*(j+1)
    assert Counter({(m,t):c for (m,e,t),c in connected.items() if e==2}) == Counter({(3,1):2,(3,3):1,(4,4):2,(4,6):1})
    print('PASS literal permutations', sum(map(sum, (h.values() for h in allhist.values()))), 'connected record checks',checks,'unique giant bins',sum(2*e>r for n,m,e,r,j in marker))


def phase():
    lo,hi=.5,1-1e-10
    for _ in range(90):
        a=(lo+hi)/2
        if log(1-a)+2*a>0:lo=a
        else:hi=a
    a=(lo+hi)/2
    c=exp(a)/sqrt(a)
    print('critical alpha, c:',a,c)
    for cc in (1,2.4,c,2.6,4):
        print('c=',cc,'alpha+ =', (1+sqrt(1-4/cc**2))/2 if cc>=2 else None)


if __name__=='__main__':
    exact()
    phase()
