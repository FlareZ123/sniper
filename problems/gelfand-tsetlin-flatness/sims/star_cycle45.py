#!/usr/bin/env python3
"""Exact marked-cycle recurrence; all arithmetic is over F_2."""
from collections import Counter
from functools import lru_cache
import argparse

@lru_cache(None)
def partitions(n, cap):
    if n == 0:
        return ((),)
    return tuple((i,) + p for i in range(1, min(n, cap) + 1)
                 for p in partitions(n-i, i))

def typ(w):
    n = len(w)
    seen = {n-1}
    q = w[n-1]
    while q not in seen:
        seen.add(q)
        q = w[q]
    length = len(seen)
    ps = []
    for i in range(n-1):
        if i not in seen:
            j, k = i, 0
            while j not in seen:
                seen.add(j)
                k += 1
                j = w[j]
            ps.append(k)
    return length, tuple(sorted(ps, reverse=True))

def representative(n, t):
    length, ps = t
    blocks = [list(range(length-1)) + [n-1]]
    i = length-1
    for p in ps:
        blocks.append(list(range(i, i+p)))
        i += p
    w = list(range(n))
    for b in blocks:
        for i,j in zip(b,b[1:] + b[:1]):
            w[i] = j
    assert typ(w) == t
    return w

def run(n):
    ts = [(l, ps) for l in range(1, n+1)
          for ps in partitions(n-l, n-l)]
    d = {t:i for i,t in enumerate(ts)}
    trans = []
    for l,ps in ts:
        row = Counter()
        for t in range(1,l):
            row[d[t,tuple(sorted(ps+(l-t,),reverse=True))]] += 1
        for s,c in Counter(ps).items():
            other = list(ps)
            other.remove(s)
            row[d[l+s,tuple(other)]] += s*c
        assert sum(row.values()) == n-1
        if n <= 12:
            w = representative(n,(l,ps))
            literal = Counter()
            for i in range(n-1):
                v = w[:]
                v[i],v[-1] = v[-1],v[i]
                literal[d[typ(v)]] += 1
            assert row == literal
        trans.append([j for j,c in row.items() if c%2])

    def mul(v):
        return [sum(v[j] for j in row)%2 for row in trans]
    def cyc(l):
        return [int(t == (l,(1,)*(n-l))) if l <= n else 0 for t in ts]
    for l in range(2,n+1,2):
        v = cyc(l)
        assert mul(mul(v)) == [a ^ ((l//2%2)*b) for a,b in zip(cyc(l+2),v)]
    v = cyc(1)
    basis = {}
    for k in range(2*n):
        z = sum(x<<j for j,x in enumerate(v))
        c = 1<<k
        while z:
            h = z.bit_length()-1
            if h not in basis:
                basis[h] = z,c
                break
            u,b = basis[h]
            z ^= u
            c ^= b
        else:
            expect = 5 if n == 2 else 2
            if n > 2:
                for j in range(1,n//2+1):
                    expect = (expect<<2) ^ (expect if j%2 else 0)
            assert c == expect, (n,k,c,expect)
            print(n,len(ts),k, [j for j in range(k+1) if c>>j&1],flush=True)
            return
        v = mul(v)
    raise AssertionError(n)

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=27)
    a = p.parse_args()
    for n in range(2,a.max_n+1):
        run(n)
    print('PASS: exact recurrence, even-cycle identity and minimal polynomials')
