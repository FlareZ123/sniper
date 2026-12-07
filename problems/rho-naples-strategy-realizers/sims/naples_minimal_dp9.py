"""Exact threshold-state minimal rho-Naples strategy counter/unranker.
Run Python 3 (stdlib only). Independent checker enumerates literal canonical
outcomes and compares by coordinatewise dominance, without tree thresholds.
"""
from functools import lru_cache
from itertools import product
import random


class MinimalDP:
    def __init__(self, a, bounds=None):
        self.a = tuple(a)
        self.n = n = len(a)
        assert n and all(1 <= x <= n for x in a)
        self.bounds = tuple(bounds) if bounds is not None else tuple((0, i) for i in range(n))
        assert len(self.bounds) == n
        self.pivots = {}
        for l in range(1, n+1):
            for h in range(l, n+1):
                m = h-l+1
                ids = [i for i, x in enumerate(a) if l <= x <= h][:m]
                if len(ids) != m:
                    self.pivots[l,h] = ()
                    continue
                j = ids[-1]
                hist = [0]*m
                for i in ids[:-1]:
                    hist[a[i]-l] += 1
                prefix = 0
                ps = []
                for p, k in enumerate(hist, l):
                    if not k and prefix == p-l:
                        ps.append((p,j))
                    prefix += k
                self.pivots[l,h] = tuple(ps)
        self.count = lru_cache(None)(self._count)

    def terms(self, l, h, v):
        n = self.n
        for p,j in self.pivots[l,h]:
            x = self.a[j]
            budget = max(0,x-p)
            lo,hi = self.bounds[j]
            if not lo <= budget <= hi or (h < n and p < x and v <= p):
                continue
            b = min(x,p)
            t = b if h == n else min(b,v)
            w = n+1 if h == n else (0 if v <= p else max(v,x+1))
            yield p,j,budget,t,w

    def _count(self,l,h,v):
        if l > h:
            return 1
        return sum(self.count(l,p-1,t)*self.count(p+1,h,w)
                   for p,j,c,t,w in self.terms(l,h,v))

    def total(self):
        return self.count(1,self.n,self.n+1)

    def unrank(self,k):
        assert 0 <= k < self.total()
        c = [None]*self.n
        def visit(l,h,v,k):
            if l > h:
                assert k == 0
                return
            for p,j,b,t,w in self.terms(l,h,v):
                L,R = self.count(l,p-1,t),self.count(p+1,h,w)
                if k >= L*R:
                    k -= L*R
                    continue
                c[j] = b
                q,r = divmod(k,R)
                visit(l,p-1,t,q)
                visit(p+1,h,w,r)
                return
            raise AssertionError('rank not covered')
        visit(1,self.n,self.n+1,k)
        assert None not in c
        return tuple(c)

    def sample(self,rng):
        return self.unrank(rng.randrange(self.total()))


def brute(a):
    n = len(a)
    out = []
    def rec(i,H,c):
        if i == n:
            out.append(c)
            return
        x = a[i]
        lo = max((p for p in H if p <= x),default=0)
        hi = min((p for p in H if p >= x),default=n+1)
        if 0 < lo < x:
            rec(i+1,H-{lo},c+(x-lo,))
        if hi <= n:
            rec(i+1,H-{hi},c+(0,))
    rec(0,set(range(1,n+1)),())
    return {c for c in out if not any(d != c and all(x <= y for x,y in zip(d,c)) for d in out)}


def check(a,rng=None):
    D = MinimalDP(a)
    B = brute(a)
    assert D.total() == len(B),(a,D.total(),len(B))
    C = [D.unrank(k) for k in range(D.total())]
    assert len(set(C)) == len(C) and set(C) == B,(a,C,B)
    if rng is not None:
        bounds = tuple(sorted((rng.randrange(i+1),rng.randrange(i+1))) for i in range(len(a)))
        E = MinimalDP(a,bounds)
        X = {c for c in B if all(lo <= x <= hi for x,(lo,hi) in zip(c,bounds))}
        assert E.total() == len(X) and {E.unrank(k) for k in range(E.total())} == X
    return len(C)


if __name__ == '__main__':
    words = outputs = 0
    for n in range(1,7):
        for a in product(range(1,n+1),repeat=n):
            outputs += check(a)
            words += 1
        print(n,words,outputs,flush=True)
    rng = random.Random(920261207)
    larger = 0
    for _ in range(2000):
        n = rng.randrange(7,15)
        a = tuple(rng.randrange(1,n+1) for i in range(n))
        larger += check(a,rng)
    print('PASS',words,'exhaustive words,',outputs,'minima;',
          '2000 random words with independent box constraints,',larger,'minima')
    a = (6,)*7+(5,)+(10,)*4
    assert check(a) == 463
    print('A11 extremal example: 463')
