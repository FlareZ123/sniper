#!/usr/bin/env python3
"""Exact online five-list steady-word strategy; standard library only."""
from collections import Counter
from functools import lru_cache
from random import Random
import sys
K, H, Q = 8, 10000, 5

def canon(w):
    seen = {}
    return tuple(seen.setdefault(x, len(seen)) for x in w)

def new_ok(w):
    n = len(w)
    for p in range(1, min(K, n//2)+1):
        if w[-2*p:-p] == w[-p:]:
            return False
        if 2*p+1 <= n:
            z = w[-2*p-1:]
            for i in range(1, 2*p):
                y = z[:i] + z[i+1:]
                if y[:p] == y[p:]:
                    return False
    return True

def local_ok(w):
    return all(new_ok(w[:i]) for i in range(1, len(w)+1))

def table():
    B = set()
    def add(w):
        if local_ok(w[:-1]) and local_ok(w[1:]):
            B.add(canon(w))
    def gen(w, d):
        j = len(w)
        if j:
            z = w+w
            add(z)
            for i in range(1, 2*j):
                for a in range(d+1):
                    add(z[:i]+(a,)+z[i:])
        if j < K:
            for a in range(d+1):
                v = w+(a,)
                if new_ok(v):
                    gen(v, max(d,a+1))
    gen((),0)
    S = {v[:i] for v in B for i in range(len(v))}
    assert (len(B),len(S)) == (3109,12319)
    @lru_cache(None)
    def suffix(z):
        best = None
        for i in range(len(z)+1):
            v = canon(z[i:])
            if v in B:
                return None
            if best is None and v in S:
                best = v
        assert best is not None
        return best
    edges = {}
    for s in S:
        d = len(set(s))
        e = [suffix(s+(a,)) for a in range(d+1)]
        edges[s] = e + [e[-1]]*(Q-1)
    h = {s:H for s in S}
    h[None] = 0
    rounds = 0
    while True:
        rounds += 1
        v = {None:0}
        for s,e in edges.items():
            z = min(h[s],20*sum(sorted(h[t] for t in e)[:Q])//49)
            v[s] = z if z >= 4000 else 0
        if v == h:
            break
        h = v
    assert rounds == 33 and h[()] == H
    assert sum(x > 0 for x in h.values()) == 11507
    assert min(x for x in h.values() if x > 0) == 4003
    assert all(20*sum(sorted(h[t] for t in e)[:Q]) >= 49*h[s]
               for s,e in edges.items())
    return h, suffix

class Strategy:
    def __init__(self):
        self.h, self.suffix = table()
        self.w = ()
        self.s = ()
        self.active = Counter()  # completion suffix -> witness multiplicity
        self.p5 = [1]
        self.p11 = [1]

    def numerator(self, active, n):
        # Omega = numerator/11**n. Remaining length <= n.
        return H*sum(m * (Q if None in r else 1)
                     * self.p5[len(r)]*self.p11[n-len(r)]
                     for r,m in active.items())

    def candidates(self, L):
        assert len(L) == Q and len(set(L)) == Q and None not in L
        n = len(self.w)+1
        if len(self.p5) <= n:
            self.p5.append(5*self.p5[-1])
            self.p11.append(11*self.p11[-1])
        ext = self.active.copy()
        for j in range(K+1, len(self.w)):
            seed = self.w[-j-1:]
            for u in range(1,j+1):
                ext[seed[:u]+seed[u+1:]] += 1
        for j in range(K+1,len(self.w)+1):
            seed = self.w[-j:]
            for u in range(1,j-1):
                ext[seed[:u]+(None,)+seed[u:]] += 1
        good = []
        sum_h = sum_omega = 0
        for c in L:
            q = self.w[-len(self.s):] if self.s else ()
            t = self.suffix(canon(q+(c,)))
            if not self.h[t]:
                continue
            a = Counter()
            for r,m in ext.items():
                assert r
                if r[0] is None or r[0] == c:
                    a[r[1:]] += m
            omega = self.numerator(a,n)
            sum_omega += omega
            sum_h += self.h[t]
            if omega < self.h[t]*self.p11[n]:
                good.append((c,t,a,omega))
        assert sum_h*20 >= self.h[self.s]*49
        assert sum_omega < sum_h*self.p11[n]
        assert good
        return good

    def step(self,L):
        c,s,a,omega = min(self.candidates(L), key=lambda x:x[3]-self.h[x[1]]*self.p11[len(self.w)+1])
        self.w += (c,)
        self.s = s
        self.active = a
        assert () not in a
        return c

def steady(w):
    n = len(w)
    for j in range(1,n//2+1):
        for s in range(n-2*j+1):
            if w[s:s+j] == w[s+j:s+2*j]:
                return False
        for s in range(n-2*j):
            z = w[s:s+2*j+1]
            for u in range(1,2*j):
                v = z[:u]+z[u+1:]
                if v[:j] == v[j:]:
                    return False
    return True

if __name__ == '__main__':
    n = int(sys.argv[1]) if len(sys.argv)>1 else 120
    S = Strategy()
    rng = Random(44)
    for i in range(n):
        pool = list(range(5+(sum(S.w[-2:])%3)))
        L = rng.sample(pool,5)
        S.step(L)
    assert steady(S.w)
    print(f'length={n}, exact online choices checked, active templates={sum(S.active.values())}')
