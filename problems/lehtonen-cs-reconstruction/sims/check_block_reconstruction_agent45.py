#!/usr/bin/env python3
"""Literal block-minor graph checks for sharp threshold n=t*k+1 (t>=2)."""
from itertools import product, permutations
from collections import Counter


def state(word):
    c = Counter(word)
    return tuple(sorted(c.items())), tuple(a for a in word if c[a] == 1)


def check(k, t, n):
    m = n - t
    words = list(product(range(k), repeat=m))
    keys = sorted({state(w) for w in product(range(k), repeat=n)})
    ids = {key: i for i, key in enumerate(keys)}
    def key(w):
        return state(w + (w[-1],) * t)
    wordid = {w: ids[key(w)] for w in words}
    rev = [ids[(c, s[::-1])] for c, s in keys]
    S = len(keys)
    mismatch = swapfail = weakfail = perms = 0
    for p in permutations(range(m)):
        perms += 1
        par = list(range(2 * S))
        def root(i):
            while par[i] != i:
                par[i] = par[par[i]]
                i = par[i]
            return i
        for w in words:
            par[root(wordid[w])] = root(S + wordid[tuple(w[i] for i in p)])
        same = all(root(i) == root(S+i) for i in range(S))
        reverse = all(root(rev[i]) == root(S+i) for i in range(S))
        weakfail += not (same or reverse)
        q = p[-1]
        if q != m-1:
            mismatch += 1
            def swapped(w):
                v = list(w)
                v[q], v[-1] = v[-1], v[q]
                return tuple(v)
            swapfail += not all(root(wordid[w]) == root(wordid[swapped(w)]) for w in words)
    result = (S, len(words), perms, mismatch, weakfail, swapfail)
    print(k,t,n,result,flush=True)
    return result

if __name__ == '__main__':
    for k,t in [(2,2),(2,3),(2,4),(3,2)]:
        S,N,P,M,bad,sw = check(k,t,t*k+1)
        assert bad == sw == 0
    print('PASS: higher-block visibility threshold and mark alignment')
