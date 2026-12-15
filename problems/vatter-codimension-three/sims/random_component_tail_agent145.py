#!/usr/bin/env python3
"""Independent exact checks for A145's random-proximity component theorem."""
from itertools import permutations, combinations, product
from math import factorial, prod, comb
from fractions import Fraction


def shapes(k, t, m=None):
    for gaps in product(range(1, k + 1), repeat=t - 1):
        a = [0]
        for gap in gaps:
            a.append(a[-1] + gap)
        if m is None or a[-1] < m:
            yield tuple(a)


def connected(a, b):
    # a and b are coordinates indexed by the same vertices.
    k = connected.k
    seen = {0}
    stack = [0]
    while stack:
        i = stack.pop()
        for j in range(len(a)):
            if j not in seen and abs(a[i]-a[j]) <= k and abs(b[i]-b[j]) <= k:
                seen.add(j)
                stack.append(j)
    return len(seen) == len(a)


def numerator(k, t, m=None):
    connected.k = k
    sh = tuple(shapes(k, t, m))
    result = 0
    for a in sh:
        for b in sh:
            c = sum(connected(a, z) for z in permutations(b))
            result += c if m is None else c * (m-a[-1]) * (m-b[-1])
    return result


def direct(k, m, t):
    connected.k = k
    subsets = tuple(combinations(range(m), t))
    candidates = tuple(a for a in subsets if all(y-x<=k for x,y in zip(a,a[1:])))
    total = hit = 0
    for beta in permutations(range(m)):
        n = sum(connected(a, tuple(beta[i] for i in a)) for a in candidates)
        total += n
        hit += bool(n)
    return Fraction(total, factorial(m)), Fraction(hit, factorial(m))


def falling(m,t):
    return prod(range(m-t+1,m+1))


def check_shapes():
    finite = 0
    for m in range(2, 8):
        for k in sorted({1, min(2,m-1), min(3,m-1), m+1}):
            for t in range(2, min(4,m)+1):
                expected, event = direct(k,m,t)
                n = numerator(k,t,m)
                assert expected == Fraction(n,falling(m,t)), (m,k,t,expected,n)
                assert event <= expected
                assert event <= Fraction(factorial(t)*k**(2*t-2)*m*m,falling(m,t))
                if m >= 2*t:
                    assert event <= Fraction(2**t*factorial(t)*k**(2*t-2),m**(t-2))
                if k >= m-1:
                    assert expected == comb(m,t) and event == 1
                if t == 2:
                    T = sum(m-s for s in range(1,min(k,m-1)+1))
                    assert expected == Fraction(2*T*T,m*(m-1))
                finite += 1
    print("exact finite shape / probability cases:", finite, flush=True)
    for k in range(1, 13):
        assert numerator(k,3) == 5*k**4-2*k**3-k*k, k
    print("triple shape polynomial: k=1..12 PASS", flush=True)


def swap(seq,i,j):
    seq[i],seq[j]=seq[j],seq[i]


def check_coupling():
    n=0
    for m in range(2,7):
        perms=tuple(permutations(range(m)))
        # Every position edge, every ordered distinct value pair, all input perms.
        for i,j in combinations(range(m),2):
            for a,b in permutations(range(m),2):
                seen=set()
                for beta in perms:
                    s=list(beta)
                    u=s.index(a); swap(s,i,u)
                    w=s.index(b); swap(s,j,w)
                    assert s[i]==a and s[j]==b and w!=i
                    tup=(tuple(s),u,w)
                    assert tup not in seen
                    seen.add(tup)
                    v=list(s); swap(v,j,w); swap(v,i,u)
                    assert tuple(v)==beta
                    n+=1
                assert len(seen)==factorial(m)
                # The valid target triples number (m-2)! * m * (m-1) = m!.
                assert len(seen)==factorial(m-2)*m*(m-1)
    print("conditional-swap bijection cases:",n,flush=True)


if __name__=="__main__":
    check_shapes()
    check_coupling()
    print("ALL EXACT DIAGNOSTICS PASS",flush=True)
