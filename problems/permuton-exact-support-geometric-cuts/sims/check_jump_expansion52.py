#!/usr/bin/env python3
"""Exact finite diagnostics for the signed-sum and finite-cycle transport cores.
No external packages; these checks do not replace the infinite proofs.
"""
from itertools import product, combinations
from collections import deque
from math import gcd
import random


def balanced(n):
    out = []
    while n:
        d = (n+2) % 5 - 2
        out.append(d)
        n = (n-d)//5
    return tuple(out)


def support(word):
    return {i for i, d in enumerate(word) if d}


def value(word):
    return sum(d * 5**i for i, d in enumerate(word))


def signed_values(weights):
    s = {0}
    for w in weights:
        s = s | {x+w for x in s} | {x-w for x in s}
    return s


def check_digits():
    uniques = pairs = 0
    for n in range(1, 8):
        words = list(product(range(-2,3), repeat=n))
        vals = [value(w) for w in words]
        assert len(set(vals)) == 5**n
        for w, v in zip(words, vals):
            b = balanced(v)
            assert w == b + (0,)*(n-len(b))
            uniques += 1
    for n in range(1, 7):
        words = list(product((-1,0,1), repeat=n))
        vals = [value(w) for w in words]
        admissible = set(vals)
        supports = [support(w) for w in words]
        for i, a in enumerate(vals):
            for j, b in enumerate(vals):
                assert ((a+b in admissible and a-b in admissible)
                        == supports[i].isdisjoint(supports[j]))
                pairs += 1
    return uniques, pairs


def check_towers():
    rng = random.Random(521212)
    cases = intervals = 0
    for d in range(1, 10):
        for _ in range(6):
            w = []
            for j in range(d):
                w.append(2*sum(w)+rng.randint(1,19))
            vals = [sum(w[j] for j in range(d) if x >> j & 1)
                    for x in range(1 << d)]
            assert all(x < y for x,y in zip(vals, vals[1:]))
            roof = [w[j] - sum(w[:j]) for j in range(d)]
            acc = [0]
            for x in range((1 << d)-1):
                firstzero = ((x+1) & -(x+1)).bit_length()-1
                acc.append(acc[-1] + roof[firstzero])
            assert acc == vals
            diffs = {acc[y]-acc[x] for y in range(len(acc)) for x in range(y)}
            assert diffs == {v for v in signed_values(w) if v > 0}
            cases += 1
            intervals += len(vals)*(len(vals)-1)//2
    return cases, intervals


def is_chain(nodes):
    return all(a == b[:len(a)] or b == a[:len(b)] for a,b in combinations(nodes,2))


def check_shifted_tree():
    rng = random.Random(523012)
    checks = witnesses = 0
    nodes = [(), (0,), (1,), (0,0), (0,1), (1,0), (0,0,0)]
    for _ in range(80):
        labels = rng.sample(nodes,len(nodes))
        D = {value(w) for w in product((-1,0,1),repeat=len(nodes))
             if is_chain([labels[i] for i in support(w)]) and value(w)>0}
        for m in (-6,-5,-3,-1,0,1,2,4,6):
            Q = 5
            while Q <= 2*abs(m):
                Q *= 5
            B = sorted(v-m for v in D if v-m>0 and (v-m)%Q == 0)
            for a,b in combinations(B,2):
                checks += 1
                if m+a+b not in D or m+b-a not in D:
                    continue
                sa,sb = support(balanced(a)),support(balanced(b))
                assert sa.isdisjoint(sb)
                assert is_chain([labels[i] for i in sa|sb])
                witnesses += 1
    return checks, witnesses


def check_cycles():
    cases = obstructions = 0
    for n in range(2, 13):
        for mask in range(1,1<<n):
            K = [i for i in range(n) if mask>>i & 1]
            g = gcd(n,*K)
            cases += 1
            missing = set(range(0,n,g))-set(K)
            if not missing:
                continue
            for m in missing:
                # Forward path m -> 0 using K; a path in the residue subgroup
                # always exists, even if m=0 (zero-step path allowed here).
                prev = {m:None}
                queue = deque([m])
                while queue and 0 not in prev:
                    a = queue.popleft()
                    for k in K:
                        b = (a+k)%n
                        if b not in prev:
                            prev[b] = (a,k)
                            queue.append(b)
                assert 0 in prev
                path = [0]
                while prev[path[-1]] is not None:
                    path.append(prev[path[-1]][0])
                path.reverse()
                cap = [path.count(i) for i in range(n)]
                a = [path[:-1].count(i) for i in range(n)]
                b = [path[1:].count(i) for i in range(n)]
                assert all(0<=a[i]<=cap[i] and 0<=b[i]<=cap[i] for i in range(n))
                assert [cap[i]-a[i] for i in range(n)] == [int(i==0) for i in range(n)]
                assert [cap[i]-b[i] for i in range(n)] == [int(i==m) for i in range(n)]
                assert m not in K
                obstructions += 1
    return cases, obstructions


if __name__ == '__main__':
    print('balanced digit words / sum-difference pairs:', *check_digits())
    print('dyadic weighted towers / all forward intervals:', *check_towers())
    print('shifted finite-tree pairs / surviving disjoint-chain pairs:', *check_shifted_tree())
    print('cyclic residue sets / exact partial-completion obstructions:', *check_cycles())
    print('PASS')
