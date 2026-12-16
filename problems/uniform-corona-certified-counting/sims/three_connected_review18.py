"""Independent exact enumeration of Agent54's three-terminal cap."""
from collections import Counter

R = [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),
     (3,8),(3,9),(4,11),(4,12),(5,6),(5,7),(5,11),(6,10),
     (6,12),(7,11),(8,10),(8,13),(10,13)]
K = R + [(4,7)]
C = R + [(4,15),(7,15),(14,15)]
S = sum(1 << v for v in (0,1,3,4,5,10))

def degrees(edges, n):
    d = [0]*n
    assert len(edges) == len(set(edges))
    for i,j in edges:
        assert 0 <= i < j < n
        d[i] += 1
        d[j] += 1
    return d

def maximum_sets(edges, n):
    forbidden = [(1<<i)|(1<<j) for i,j in edges]
    best, maxima = -1, []
    for s in range(1<<n):
        if any(s & e == e for e in forbidden):
            continue
        size = s.bit_count()
        if size > best:
            best, maxima = size, [s]
        elif size == best:
            maxima.append(s)
    return best, maxima

assert degrees(K,15) == [3]*14+[2]
assert degrees(R,15) == [2 if v in (4,7,14) else 3 for v in range(15)]
assert degrees(C,16) == [3]*16
a,m = maximum_sets(K,15)
b,p = maximum_sets(R,15)
assert (a,m) == (6,[S])
assert b == 6 and len(p) == 13
assert all(s & (1<<4) for s in p)
assert [s for s in p if not (s & (1<<7))] == [S]
assert not (S & (1<<14))
assert all(sum(bool(S & (1<<w)) for u,w in K + [(v,u) for u,v in K] if u==i)>=2
           for i in range(15) if not S & (1<<i))
# Fix apex 15 outside the shore; every proper cut has exactly one such representative.
cuts = Counter(sum(((s>>i)^(s>>j))&1 for i,j in C) for s in range(1,1<<15))
assert min(cuts) == 3 and sum(cuts.values()) == 32767
print('K:',a,m,'R:',b,p)
print('Closure cut histogram:',sorted(cuts.items()))
print('PASS: 65536 candidate masks, 32767 cuts.')
