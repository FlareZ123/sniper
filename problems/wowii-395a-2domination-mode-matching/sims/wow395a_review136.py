#!/usr/bin/env python3
"""Independent exact regression for WOWII 395a, A21's frozen witness.
Only the finite cases are enumerated; arbitrary t,L follow the manuscript proof.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations

CORE = [(0,3),(3,1),(0,4),(4,2),(5,6),(6,7),(7,8),(8,5),
        (1,5),(1,7),(2,6),(2,8)]


def graph(n, edges):
    g = [0]*n
    for a,b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        assert not (g[a] >> b & 1)
        g[a] |= 1 << b
        g[b] |= 1 << a
    reached = frontier = 1
    while frontier:
        bit = frontier & -frontier
        frontier ^= bit
        new = g[bit.bit_length()-1] & ~reached
        frontier |= new
        reached |= new
    assert reached == (1 << n)-1
    return g


def masks(g):
    deg = [x.bit_count() for x in g]
    freq = Counter(deg)
    mode = min(freq, key=lambda x: (-freq[x],x))
    a_delta = sum(1 << v for v,d in enumerate(deg) if d == min(deg))
    n_a2 = 0
    for v,d in enumerate(deg):
        if d == 2:
            n_a2 |= g[v]
    return freq, mode, freq[mode], a_delta, n_a2


def matching(g, vertices):
    @lru_cache(None)
    def solve(s):
        if not s:
            return 0
        bit = s & -s
        s ^= bit
        answer = solve(s)
        nbr = g[bit.bit_length()-1] & s
        while nbr:
            w = nbr & -nbr
            nbr ^= w
            answer = max(answer,1+solve(s^w))
        return answer
    return solve(vertices)


def minimum(g, forced=0, exempt=0):
    # Iterate all subsets by increasing cardinality. A vertex in exempt
    # has no internal quota (used only for the rooted-core relaxation).
    free = [v for v in range(len(g)) if not (forced >> v & 1)]
    for size in range(len(free)+1):
        count = 0
        for comb in combinations(free,size):
            s = forced | sum(1 << v for v in comb)
            if all((s|exempt) >> v & 1 or (adj & s).bit_count() >= 2
                   for v,adj in enumerate(g)):
                count += 1
        if count:
            return forced.bit_count()+size,count
    raise AssertionError('all vertices should be valid')


def check(g, expected, force_leaves=False):
    freq, mode, m, leaves, nb = masks(g)
    allv = (1 << len(g))-1
    mu = matching(g, allv ^ leaves)
    munb = matching(g, nb)
    forced = leaves if force_leaves else 0
    gamma, opt = minimum(g, forced=forced)
    got = (mode,m,mu,munb,gamma)
    assert got == expected, (got,expected)
    print(f'n={len(g)} freq={sorted(freq.items())} mode,M,mu,muN,gamma={got} optimal={opt}')
    return opt


def single(L):
    return graph(9+L, CORE+[(0,i) for i in range(9,9+L)])


def family(t,L):
    h=9*t
    return graph(h+1+L, [(9*j+a,9*j+b) for j in range(t) for a,b in CORE]
                 + [(h,9*j) for j in range(t)] + [(h,i) for i in range(h+1,h+1+L)])


def main():
    q=graph(9,CORE)
    assert minimum(q,exempt=1)[0] == 5
    assert minimum(q)[0] == 5
    assert matching(q,511) == matching(q,510) == 4
    assert check(single(6),(1,6,4,0,11)) == 14
    check(single(7),(1,7,4,0,12),True)
    check(family(2,14),(1,14,9,0,24),True)
    check(family(2,15),(1,15,9,0,25),True)
    # Direct graph and matching checks at more parameter values; gamma
    # certified for all t,L by the local lower bound and explicit upper set.
    for t in range(2,9):
        for L in (7*t,7*t+1,7*t+5):
            g=family(t,L)
            f,mode,m,leaves,nb=masks(g)
            assert f == Counter({1:L,2:2*t,3:7*t,L+t:1})
            assert mode == 1 and m == L
            assert all((g[v]&nb)==0 for v in range(len(g)) if nb>>v&1)
            assert matching(g,((1<<len(g))-1)^leaves) == 4*t+1
            S=leaves|sum(103<<(9*j) for j in range(t))
            assert S.bit_count()==L+5*t
            assert all(S>>v&1 or (g[v]&S).bit_count()>=2 for v in range(len(g)))
    print('All checks passed: finite root/core enumeration, witness and family regressions')

if __name__ == '__main__':
    main()
