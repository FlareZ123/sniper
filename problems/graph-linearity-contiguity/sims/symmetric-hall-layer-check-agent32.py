#!/usr/bin/env python3
"""Finite diagnostics for the symmetric Hall layer construction.
The asymptotic proof is analytic; these small parameters illustrate it.
"""
from collections import Counter
from itertools import combinations, product
from random import Random

rng = Random(321226)
m, b, k = 7, 3, 320
n = m*b
out = [[i for i in range(m) if 0 < (i-s)%m <= m//2] for s in range(m)]

def matching(choices):
    owner = {}
    def augment(i, seen):
        for j in choices[i]:
            if j in seen:
                continue
            seen.add(j)
            if j not in owner or augment(owner[j], seen):
                owner[j] = i
                return True
        return False
    if not all(augment(i, set()) for i in range(len(choices))):
        return None
    ans = [None]*len(choices)
    for j,i in owner.items():
        ans[i] = j
    return ans

for attempt in range(1,10000):
    tab = [[rng.randrange(1<<b) if rng.random()<0.25 else -1 for j in range(k)] for i in range(m)]
    allowed = [[[tuple(j for j in range(k) if tab[s][j]<0 and tab[i][j]==t) for t in range(1<<b)] for i in out[s]] for s in range(m)]
    if all(matching([allowed[s][i][t] for i,t in enumerate(ts)]) is not None
           for s in range(m) for ts in product(range(1<<b), repeat=len(out[s]))):
        break
else:
    raise AssertionError('no schedule')

cases = 0
edges_checked = 0
for density in (0, .05, .25, .5, .75, .95, 1):
    for trial in range(30):
        E = {e for e in combinations(range(n),2) if rng.random()<density}
        def adjacent(v,w):
            return tuple(sorted((v,w))) in E
        layers = [[] for _ in range(k+b)]
        sources = [[[] for _ in range(m)] for j in range(k)]
        for v in range(n):
            s=v//b
            ts=[sum(1<<h for h in range(b) if adjacent(v,b*i+h)) for i in out[s]]
            assign=matching([allowed[s][ii][t] for ii,t in enumerate(ts)])
            assert assign is not None
            for i,j,t in zip(out[s],assign,ts):
                assert tab[s][j]<0 and tab[i][j]==t
                if t:
                    sources[j][i].append(v)
        for j in range(k):
            for i, A in enumerate(sources[j]):
                if A:
                    T=[b*i+h for h in range(b) if (tab[i][j]>>h)&1]
                    assert T
                    layers[j].append((A,T))
        for v,w in E:
            if v//b==w//b:
                layers[k+(v+w)%b].append(([v],[w]))
        mult=Counter()
        reconstructed=[set() for v in range(n)]
        for layer in layers:
            used=set()
            order=[]
            opposite={}
            for A,T in layer:
                assert len(set(A+T))==len(A+T) and not used.intersection(A+T)
                used.update(A+T)
                order.extend(A+T)
                for v in A:
                    opposite[v]=T
                for w in T:
                    opposite[w]=A
                for v,w in product(A,T):
                    mult[tuple(sorted((v,w)))]+=1
            order.extend(v for v in range(n) if v not in used)
            assert sorted(order)==list(range(n))
            pos={v:j for j,v in enumerate(order)}
            for v,W in opposite.items():
                pp=sorted(pos[w] for w in W)
                assert pp==list(range(pp[0],pp[-1]+1))
                reconstructed[v].update(W)
        assert mult==Counter({e:1 for e in E})
        assert all(reconstructed[v]=={w for w in range(n) if adjacent(v,w)} for v in range(n))
        edges_checked+=len(E)
        cases+=1
print(f'Universal table found at attempt {attempt}; {m*(1<<b)**(m//2)} source-mode vectors verified; {cases} graphs, {edges_checked} edges exactly once; interval checks passed.')
