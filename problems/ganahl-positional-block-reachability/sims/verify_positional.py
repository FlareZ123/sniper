"""Exact finite quotient for the positional digit-block problem; Python 3."""
from math import gcd
from collections import deque

def orbit(b, m, d):
    o = set()
    while d not in o:
        o.add(d)
        d = m*d % b
    return o

def power_states(b, d, cap, first):
    s = (pow(b, first, d), min(b**first, cap))
    seen = set()
    while s not in seen:
        seen.add(s)
        yield s
        s = (b*s[0] % d, min(cap, b*s[1]))

def quotient(b, m, o):
    d = (m-1)*sum(o)
    assert d > 0 and d % b == 0
    vertices = {r for r in range(d) if r % b in o}
    edges = {r: set() for r in vertices}
    for u, tcap in power_states(b,d,m*d,0):
        for v, lcap in power_states(b,d,m*d,1):
            # The prefix term can take precisely the multiples of gcd(uv,d).
            prefixes = range(0,d,gcd(u*v,d))
            for a in prefixes:
                for c in range(min(tcap,d)):
                    for x in range(min(lcap,d)):
                        r = (a+x*u+c)%d
                        if r in vertices:
                            s = (r+(m-1)*x*u)%d
                            assert s in vertices
                            edges[r].add(s)
                    for y in range(min((lcap-1)//m+1,d)):
                        r = (a+m*y*u+c)%d
                        if r in vertices:
                            s = (r-(m-1)*y*u)%d
                            assert s in vertices
                            edges[r].add(s)
    return d, edges

def reach(g, start):
    seen = {start}
    q = deque(seen)
    while q:
        for v in g[q.popleft()] - seen:
            seen.add(v)
            q.append(v)
    return seen

def least_period(s,d):
    return next(k for k in range(1,d+1) if d%k==0
                and {(r+k)%d for r in s}==s)

classes = [
    {1,3,9,27},
    {2,6,14,18,22,26,34,38},
    {4,8,12,16,24,28,32,36},
    {5,15,25,35},
    {7,21,23,29},
    {11,13,17,19,31,33,37,39},
]
assert set.union(*classes) == {r for r in range(40) if r%10}
for o in ({1,3,7,9}, {2,4,6,8}, {5}):
    d,g = quotient(10,3,o)
    for r in g:
        expected = next(c for c in classes if r in c)
        assert reach(g,r) == {s%d for s in expected}
    print('decimal orbit', sorted(o), 'period', d, 'vertices',len(g),'PASS')
assert least_period(classes[0],40) == 40
for b,m in ((3,2),(4,3),(5,2),(6,5),(7,2),(8,3),(9,2),(10,7)):
    o = orbit(b,m,1)
    d,g = quotient(b,m,o)
    s = reach(g,1)
    print('base/multiplier',b,m,'period bound',d,'least period',least_period(s,d))
print('PASS exact finite quotient')
