"""Independent literal graph checks, not a proof of all-size connectivity.
Run Python 3, stdlib only. Enumerates all A,B,C compositions in each
stated budget, then compares union-find components with the exact formula.
"""
from collections import defaultdict
from itertools import product
from math import comb


def comps(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for v in comps(n-a, k-1):
            yield (a,) + v


def residue(m, d):
    return tuple((a-1) % d + 1 if a else 0 for a in m)


def flip(r, b):
    return residue(tuple(b*a for a in r), b*b-1)


class DSU:
    def __init__(self):
        self.p = {}
    def root(self, a):
        p = self.p
        if a not in p:
            p[a] = a
        while p[a] != a:
            p[a] = p[p[a]]
            a = p[a]
        return a
    def edge(self, a, b):
        self.p[self.root(a)] = self.root(b)


def graph_case(b, t, k, w):
    S = list(comps(t,k))
    U = list(comps(w,k))
    D = DSU()
    n = (b+1)*t + w
    for A in S:
        for B in S:
            for C in U:
                M = tuple(b*a+d+c for a,d,c in zip(A,B,C))
                N = tuple(a+b*d+c for a,d,c in zip(A,B,C))
                D.edge((0,M),(1,N))
    vis = {m for side,m in D.p if side == 0}
    # Compare literal visible vertex sets with the independent floor formula.
    if comb(n+k-1,k-1) <= 100000:
        assert vis == {m for m in comps(n,k) if sum(a//b for a in m) >= t}
    if w == 0:
        cells = defaultdict(set)
        for (side,m) in D.p:
            r = residue(m,b*b-1)
            if side: r = flip(r,b)
            cells[r].add(D.root((side,m)))
        assert all(len(c) == 1 for c in cells.values()), (b,t,k)
        assert len({next(iter(c)) for c in cells.values()}) == len(cells)
        for m in vis:
            assert (D.root((0,m)) == D.root((1,m))) == all(a%(b+1)==0 for a in m)
    else:
        for m in vis:
            assert D.root((0,m)) == D.root((1,m)), (b,t,k,w,m)
        cells = {}
    return len(S)**2 * len(U), len(D.p), len(cells)


def visibility_case(b, r, L):
    k = len(r)
    R = sum(r)
    d = b-1
    n = R+d*L
    values = [sum((a+d*z)//b for a,z in zip(r,Z)) for Z in comps(L,k)]
    costs = sorted(a+1 for a in r)
    rem = L
    e = 0
    for c in costs:
        if rem < c: break
        rem -= c
        e += 1
    if e == k: e += rem//b
    assert min(values) == L-e, (b,r,L,min(values),L-e)
    assert max(values) == min(L,n//b), (b,r,L,max(values),min(L,n//b))
    return len(values)


def main():
    totals = [0,0,0,0]
    for b in range(2,9):
        for k in range(1,6):
            for t in range(1,26):
                if comb(t+k-1,k-1)**2 > 60000: break
                e,v,c = graph_case(b,t,k,0)
                totals = [a+d for a,d in zip(totals,(1,e,v,c))]
    print('Resonance:',totals,'cases, literal edges, side-vertices, cells; PASS',flush=True)
    totals = [0,0,0,0]
    for b in range(2,6):
        for k in range(1,5):
            for t in range(1,8):
                for w in range(1,5):
                    if comb(t+k-1,k-1)**2*comb(w+k-1,k-1)>20000: continue
                    e,v,c = graph_case(b,t,k,w)
                    totals = [a+d for a,d in zip(totals,(1,e,v,c))]
    print('Spare:',totals[:3],'cases, literal edges, side-vertices; PASS',flush=True)
    cases = profiles = 0
    for b in range(2,9):
        for k in range(1,5):
            for r in product(range(1,b),repeat=k):
                if tuple(sorted(r)) != r: continue
                for L in range(16):
                    profiles += visibility_case(b,r,L)
                    cases += 1
    print('Visibility:',cases,'residue classes,',profiles,'profiles; PASS',flush=True)


if __name__ == '__main__':
    main()
