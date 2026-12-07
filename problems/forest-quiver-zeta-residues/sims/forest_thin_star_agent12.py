"""Exact diagnostics for A12's thin-cover valuation budget (not proof premises)."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
from random import Random
import sympy as sp


def valuation(a, p):
    n = 0
    while a % p == 0:
        a //= p
        n += 1
    return n


def exact_tail_and_disjointness():
    count = 0
    for M in range(2, 401):
        for a in range(1, M):
            supports = []
            for l in (2, 3, 5, 7, 11):
                u = valuation(M, l)
                if not u:
                    continue
                for k0 in (k for k in range(1, l) if (l - 1) % k == 0):
                    for d in (0, 1, 2):
                        gamma = (-(d)) % k0 + 1 if k0 > 1 else 1
                        # least positive integer congruent to 1-d
                        active = [j for j in range(1, u + 1)
                                  if (a * l**j) % M == 0
                                  and ((a * l**j)//M - (1-d)) % k0 == 0]
                        lhs = sum((F(1, l**j) if j < u else F(1, (l-1)*l**(u-1)))
                                  for j in active)
                        if active:
                            r = active[0]
                            assert active == list(range(r, u+1))
                            assert lhs == F(l, (l-1)*l**r)
                            assert F(gamma, l**r) <= F(a, M)
                            supports.append(l)
                        else:
                            assert lhs == 0
                        count += 1
            assert len(set(supports)) <= 1
    return count


def cyclotomic_witnesses(Q, g, n):
    """Return exact T=l^v V and k0 for each cyclotomic witness."""
    result = []
    for k in sp.divisors(n):
        C = int(sp.cyclotomic_poly(g*k, Q))
        for l0 in sp.factorint(C):
            l = int(l0)
            v = valuation(k, l)
            h = valuation(g, l) + v
            k0 = k // l**v
            if h == 0:
                V = F(valuation(Q**(g*k)-1, l))
            elif l == 2 and h == 1:
                V = F(valuation(Q+1, 2))
            else:
                V = F(1, (l-1)*l**(h-1))
            assert (l-1) % k0 == 0
            result.append((l, k0, F(l**v)*V, g*k//l**h))
    return result


def field_cases():
    tested = 0
    for Q in (2, 3, 4, 5, 7, 8, 9):
        for g in range(1, 8):
            for n in range(2, 7):
                # Avoid factoring unnecessarily large integers; cases are diagnostic only.
                if g*n > 21:
                    continue
                W = cyclotomic_witnesses(Q, g, n)
                for graded in (False, True):
                    if (Q,g,n)==(2,1,2) and not graded:
                        continue
                    budgets = {}
                    for l,k0,T,prime_to_l in W:
                        gamma = min(((1-d-1) % k0)+1 for d in (1,2))
                        if graded and prime_to_l <= 2:
                            T *= 2
                        budgets[l] = max(budgets.get(l,F(0)), F(l-1,l)*T*gamma)
                    assert sum(budgets.values()) >= 1, (Q,g,n,graded,W,budgets)
                    tested += 1
    return tested


def face_diagnostics():
    rng = Random(1207)
    checked = 0
    for _ in range(180):
        # Center 0, each noncentral internal arm has exactly one private sink.
        arms = rng.randint(2, 4)
        direct = rng.randrange(3)
        K = 1 + 2*arms + direct
        edges = []
        for i in range(1, arms+1):
            edges += [(0,i) if rng.randrange(2) else (i,0), (i,arms+i)]
        edges += [(0,i) for i in range(2*arms+1,K)]
        w = [rng.randint(1, 8) for _ in range(K)]
        # Force at least two useful scales in a large fraction of instances.
        w[0] += (-sum(w)) % rng.choice((6,9,12,18,27))
        M = sum(w)
        n = rng.randint(2,5)
        E = [w[i] + M*(n-1)*(1-sum(a==i for a,b in edges)) for i in range(K)]
        assert sum(E)==M*n
        for l in (2,3,5):
            u = valuation(M,l)
            for k0 in sp.divisors(gcd(l-1,n)):
                for j in range(1,u+1):
                    s = M//l**j
                    R = s*k0
                    A = sum(E[i]%R==0 for i in range(1,arms+1))
                    for cut in range(1<<(K-1)):
                        parent = list(range(K))
                        def root(i):
                            while parent[i]!=i:
                                i=parent[i]
                            return i
                        for e,(a,b) in enumerate(edges):
                            if not (cut>>e)&1:
                                parent[root(a)] = root(b)
                        blocks = {root(i) for i in range(K)}
                        CE = {b:sum(E[i] for i in range(K) if root(i)==b) for b in blocks}
                        ced = [(root(a),root(b)) for a,b in edges if root(a)!=root(b)]
                        sinks = [b for b in blocks if all(a!=b for a,c in ced)]
                        for mask in range(1<<len(sinks)):
                            Z = {b for i,b in enumerate(sinks) if (mask>>i)&1}
                            if len(Z)<2 or any(CE[b]%R for b in blocks-Z):
                                continue
                            # Peel all nonzero leaves to obtain the zero-component hull.
                            hull = set(blocks)
                            while True:
                                leaves = {b for b in hull-Z if sum(b in (a,c) and a in hull and c in hull for a,c in ced)<=1}
                                if not leaves:
                                    break
                                hull -= leaves
                            H = len(hull-Z)
                            assert H-1 <= A, (edges,w,n,l,k0,j,cut,Z,H,A)
                            checked += 1
    return checked


if __name__ == '__main__':
    print('tail/disjointness:',exact_tail_and_disjointness())
    print('field-case diagnostics:',field_cases())
    print('literal contracted-face diagnostics:',face_diagnostics())
