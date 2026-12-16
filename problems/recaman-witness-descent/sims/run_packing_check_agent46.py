#!/usr/bin/env python3
"""Independent diagnostic; no computation is a premise of the analytic proofs."""
from itertools import product
import random

def direct(word):
    h, f = [0], [0]
    for c in word:
        f.append(f[-1] + h[-1])
        h.append(h[-1] + (1 if c == 'U' else -1))
    out = {}
    for t, c in enumerate(word):
        if c != 'U':
            continue
        starts = [s for s in range(t) if h[s] + 1 == h[t]
                  and f[t] - f[s] - h[s] * (t-s) == -1]
        if starts:
            out[t] = starts
    return h, out

def down_index(word):
    A = [0]
    up = 0
    for c in word:
        if c == 'U':
            up += 1
        else:
            A.append(up)
    D = len(A)-1
    A.append(up)
    B = [0]
    for a in A[1:D+1]:
        B.append(B[-1] + a)
    out = {}
    for j in range(1, D+1):
        for i in range(j-1, -1, -2):
            k = j-i
            num = B[j]-B[i]-(k*k-1)//2
            x, rem = divmod(num, k)
            if rem or not A[i] <= x <= A[i+1]:
                continue
            y = x+k+1
            if A[j] <= y < A[j+1]:
                out.setdefault(y+j, []).append(x+i)
    return {t: sorted(s) for t, s in out.items()}

def compress(word, witnesses):
    kept = set()
    for t, starts in witnesses.items():
        kept.update(range(starts[-1], t+1))
    z = ''.join(c for i,c in enumerate(word) if i in kept)
    assert 3*len(z) <= 14*z.count('D')
    _, wz = direct(z)
    assert len(wz) >= len(witnesses)
    return z

def check(word):
    h, w = direct(word)
    assert down_index(word) == w, word
    peak = h[0]
    cost = 0
    for t, c in enumerate(word):
        peak = max(peak,h[t+1])
        if c == 'D':
            H = peak-h[t+1]
            cost += max(0,H*(H-2))
    assert 3*len(w) <= 3*word.count('D')+cost
    compress(word,w)

if __name__ == '__main__':
    for n in range(17):
        for p in product('UD',repeat=n):
            check(''.join(p))
    rng=random.Random(4620261204)
    for i in range(1000):
        p=rng.random()
        check(''.join('U' if rng.random()<p else 'D' for _ in range(rng.randrange(17,161))))
    print('PASS: 131071 words of lengths 0..16, 1000 seeded random words; exact all-start formula, compression, drawdown bound')
