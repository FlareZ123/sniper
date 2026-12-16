"""Exact rank insertion factorization for arbitrary oriented paths.

Usage: python3 fence_rank_words95.py [max_n]
Checks against literal weak maps for all sign words through max_n (default 9).
The proof is symbolic; this check is independent finite diagnostic evidence.
"""
from collections import Counter
from itertools import product
from math import factorial
import sys


def rank_step(states, sign):
    k = len(states)
    out = [Counter() for _ in range(k + 1)]
    for r, poly in enumerate(states, 1):
        if sign == '+':
            same = r + 1
            shift = r
            others = range(r + 2, k + 2)
        elif sign == '-':
            same = r
            shift = k + 1 - r
            others = range(1, r)
        else:
            raise ValueError(sign)
        for deg, c in poly.items():
            out[same - 1][deg] += shift * c
            out[same - 1][deg + 1] += c
            for j in others:
                out[j - 1][deg + 1] += c
    return out


def rank_polynomial(word):
    states = [Counter({1: 1})]
    for sign in word:
        states = rank_step(states, sign)
    poly = sum(states, Counter())
    return [poly[d] for d in range(len(word) + 2)]


def count_weak(word, t):
    # Literal adjacent inequalities (no rank-state implementation).
    v = [1] * t
    for sign in word:
        if sign == '+':
            v = [sum(v[:j+1]) for j in range(t)]
        else:
            v = [sum(v[j:]) for j in range(t)]
    return sum(v)


def eval_poly(p, t):
    y = 0
    for c in reversed(p):
        y = y * t + c
    return y


def path_words(word):
    """Explicit linear-extension indexed words (small n only)."""
    states = [[(0,)]]
    for s in word:
        k = len(states)
        out = [[] for _ in range(k + 1)]
        for r, ws in enumerate(states, 1):
            if s == '+':
                out[r].extend(w + (r,) for w in ws)
                for j in range(r + 2, k + 2):
                    out[j-1].extend(w + (0,) for w in ws)
            else:
                out[r-1].extend(w + (k+1-r,) for w in ws)
                for j in range(1, r):
                    out[j-1].extend(w + (0,) for w in ws)
        states = out
    return [w for ws in states for w in ws]


def expand_words(words, n):
    p = [0] * (n + 1)
    for w in words:
        q = [1]
        for s in w:
            q = [s*q[0]] + [q[i-1]+s*q[i] for i in range(1,len(q))] + [q[-1]]
        for i,c in enumerate(q):
            p[i] += c
    return p


def verify(max_n):
    paths = evals = expanded = 0
    for n in range(1, max_n + 1):
        for w in product('+-', repeat=n-1):
            p = rank_polynomial(w)
            for t in range(n + 1):
                assert eval_poly(p, t) == factorial(n)*count_weak(w,t), (w,t,p)
                evals += 1
            paths += 1
            if n <= 7:
                words = path_words(w)
                assert all(len(s)==n and all(0<=a<n for a in s) for s in words)
                assert expand_words(words,n) == p
                expanded += 1
        print(f'n={n}: {2**(n-1)} orientations')
    print(f'{paths} sign words; {evals} literal evaluation identities; '
          f'{expanded} explicit word-expansion identities.')

if __name__ == '__main__':
    verify(int(sys.argv[1]) if len(sys.argv)>1 else 9)
