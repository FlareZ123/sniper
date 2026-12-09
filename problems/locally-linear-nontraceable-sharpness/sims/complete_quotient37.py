#!/usr/bin/env python3
"""Exact local certificate for three-boundary complete-quotient traceability.

Enumerates labeled cycle supergraphs at d=4,5,6,7 only. A surviving
pattern is a necessary local configuration of a nontraceable graph;
no realization of a survivor is assumed. Python standard library only.
"""
from collections import Counter
from itertools import combinations, product


def census(d):
    V = set(range(d))
    cycle = {tuple(sorted((v, (v+1) % d))) for v in V}
    chords = sorted(set(combinations(range(d), 2)) - cycle)
    counts = Counter()
    profiles = Counter()
    for mask in range(1 << len(chords)):
        E = cycle | {e for i, e in enumerate(chords) if mask >> i & 1}
        N = [{w for w in V if tuple(sorted((v,w))) in E} for v in V]
        Z = set()
        for v in V:
            # The induced link inside this cycle must be a disjoint union
            # of paths, with the cycle neighbors as full-link endpoints.
            a, b = (v-1) % d, (v+1) % d
            deg = {w: len(N[w] & N[v]) for w in N[v]}
            if max(deg.values()) > 2 or deg[a] > 1 or deg[b] > 1:
                break
            left = set(N[v]); comps = []
            while left:
                stack = [left.pop()]; component = set(stack)
                while stack:
                    w = stack.pop()
                    new = N[w] & left
                    left -= new; component |= new; stack.extend(new)
                comps.append(component)
            if any(sum(deg[w] for w in C) != 2*(len(C)-1) for C in comps):
                break
            if any({a,b} <= C for C in comps):
                if len(comps) != 1:
                    break
            else:
                Z.add(v)
        else:
            # Every external run has two nonadjacent external-support
            # vertices as its same-cycle endpoints in the full link.
            if len(Z) < 4 or any(not any(y not in N[x]
                    for x,y in combinations(N[v] & Z, 2)) for v in Z):
                continue
            deficit = []
            for u,v in E:
                missing = (1 if (u,v) in cycle else 2) - len(N[u] & N[v])
                if missing < 0 or (missing and not {u,v} <= Z):
                    break
                if missing:
                    deficit.append((u,v))
            else:
                counts['graphs'] += 1
                # Independent endpoint computation by subset DP. Each
                # state is the set of possible endpoints of a path from s.
                ends = {}
                for s in Z:
                    dp = [0] * (1 << d)
                    dp[1 << s] = 1 << s
                    for M, bits in enumerate(dp):
                        while bits:
                            bit = bits & -bits; bits ^= bit
                            v = bit.bit_length()-1
                            for w in N[v]:
                                if not M >> w & 1:
                                    dp[M | 1 << w] |= 1 << w
                    ends[s] = dp[-1]
                z = sorted(Z)
                for word in product((1,2,3), repeat=len(z)):
                    color = dict(zip(z,word))
                    X = {v for v in Z if color[v] & 1}
                    Y = {v for v in Z if color[v] & 2}
                    if not X or not Y:
                        continue
                    ymask = sum(1 << y for y in Y)
                    if any(ends[x] & ymask for x in X):
                        continue
                    if any(not color[u] & color[v] for u,v in deficit):
                        continue
                    t = sum(v in N[u] and w in N[u] and w in N[v]
                            for u,v,w in combinations(range(d),3))
                    profiles[(len(E)-d-t, len(X & Y))] += 1
                    counts['patterns'] += 1
    return counts, profiles


if __name__ == '__main__':
    expected = {4:(1,0,{}),5:(6,0,{}),
                6:(35,12,{(0,1):12}),
                7:(295,112,{(0,1):98,(0,2):14})}
    for d in range(4,8):
        c,p = census(d)
        got = (c['graphs'],c['patterns'],dict(p))
        assert got == expected[d], (d,got)
        print(d,got)
    print('PASS: no d<=5 pattern; all d=6,7 have e-d-t=0; double bounds 1,2')
