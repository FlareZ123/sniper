#!/usr/bin/env python3
"""Sparse-stack implementation of the A47 Class-1953A forest bijection.
Trees are None (leaf) or a triple of subtree references. For valid inputs,
encode/decode do O(N) word-RAM operations and O(N) extra storage, without
recursion on trees. The test enumerates target trees independently.
"""
from functools import lru_cache
from math import comb
import sys

class Forest:
    def __init__(self, trees=()):
        self.n = 0
        self.internal = []  # strictly increasing, one-based positions
        for t in trees:
            self.push(t)

    def push(self, t):
        self.n += 1
        if t is not None:
            self.internal.append((self.n, t))

    def pop(self):
        assert self.n > 0
        if self.internal and self.internal[-1][0] == self.n:
            t = self.internal.pop()[1]
        else:
            t = None
        self.n -= 1
        return t

    def pad_to(self, n):
        assert self.n <= n
        self.n = n

    def trim_leaves(self, n):
        assert 0 <= n <= self.n
        assert not self.internal or self.internal[-1][0] <= n
        self.n = n

    def pack(self, n):
        c, b, a = self.pop(), self.pop(), self.pop()
        self.push((a, b, c))
        self.pad_to(n)

    def unpack(self):
        pos, _ = self.internal[-1]
        self.trim_leaves(pos)
        a, b, c = self.pop()
        self.push(a)
        self.push(b)
        self.push(c)

    def dense(self):
        out = [None] * self.n
        for i, t in self.internal:
            out[i - 1] = t
        return tuple(out)

class Word:
    def __init__(self, word=()):
        self.e = []
        self.tops = [(0, 0)]  # (max, second max with multiplicity)
        for v in word:
            self.push(v)

    def push(self, v):
        M, m = self.tops[-1]
        assert m <= v <= len(self.e)
        self.tops.append((v, M) if v >= M else (M, v))
        self.e.append(v)

    def pop(self):
        self.tops.pop()
        return self.e.pop()

    def label(self):
        M, m = self.tops[-1]
        return len(self.e) - M, M - m

    def full(self, s):
        h, d = self.label()
        return 2*h + d - s

    def baseline(self, s):
        return self.label()[0] - s


def encode(word, trees, s):
    assert s in (0, 1) and len(word) >= s
    w, f = Word(word), Forest(trees)
    assert f.n == w.baseline(s)
    f.pad_to(w.full(s))
    pending = []
    while True:
        if not w.e:
            assert s == 0 and f.n == 0
            tail = None
            break
        if s == 1 and len(w.e) == 1:
            assert w.e == [0] and f.n == 1
            first, tail = f.pop(), None
            break
        # Terminal type I with i=1 iff last value equals parent length.
        v = w.pop()
        if v == len(w.e):
            b, a = f.pop(), f.pop()
            assert f.n == w.baseline(s)
            pending.append((a, b))
            f.pad_to(w.full(s))
        else:
            f.pack(w.full(s))
    for a, b in reversed(pending):
        tail = (a, b, tail)
    return (first, tail) if s else tail


def unnormalize(w, f, s):
    assert f.n == w.full(s)
    while f.internal and f.internal[-1][0] > w.baseline(s):
        h, _ = w.label()
        M = w.tops[-1][0]
        pos, _ = f.internal[-1]
        # Rightmost internal node determines unique predecessor type.
        if pos > 2*h-s:
            v = M - (pos - (2*h-s))
        else:
            v = len(w.e) - (pos - (h-s))
        f.unpack()
        w.push(v)
        assert f.n == w.full(s)
    f.trim_leaves(w.baseline(s))


def decode(target, s):
    assert s in (0, 1)
    if s:
        first, tail = target
    else:
        tail = target
    pending = []
    while tail is not None:
        a, b, tail = tail
        pending.append((a, b))
    if s:
        w, f = Word((0,)), Forest((first,))
        unnormalize(w, f, s)
    else:
        w, f = Word(), Forest()
    for a, b in reversed(pending):
        w.push(len(w.e))
        f.push(a)
        f.push(b)
        unnormalize(w, f, s)
    return tuple(w.e), f.dense()


def literal(word):
    """Independent chronological test, not the top-two transition rule."""
    return all(0 <= v <= i and sum(x > v for x in word[:i]) <= 1
               for i, v in enumerate(word))

@lru_cache(None)
def trees(n):
    if not n:
        return (None,)
    return tuple((a,b,c) for i in range(n) for j in range(n-i)
                 for a in trees(i) for b in trees(j) for c in trees(n-1-i-j))

@lru_cache(None)
def words(n):
    if not n:
        return ((),)
    return tuple(w+(v,) for w in words(n-1) for v in range(n)
                 if sum(x>v for x in w)<=1)

@lru_cache(None)
def forests(k, n):
    if not k:
        return ((),) if not n else ()
    return tuple((t,)+r for i in range(n+1) for t in trees(i)
                 for r in forests(k-1,n-i))


def test(max_n):
    total = 0
    for N in range(max_n+1):
        for s in (0,1):
            if N<s:
                continue
            targets = (trees(N) if s==0 else
                tuple((a,b) for i in range(N) for a in trees(i)
                      for b in trees(N-1-i)))
            recovered = set()
            for T in targets:
                w, f = decode(T,s)
                assert literal(w) and len(w)>=s
                assert len(f)==len(w)-max(w,default=0)-s
                assert encode(w,f,s)==T
                recovered.add((w,f))
            expected = {(w,f) for n in range(s,N+1) for w in words(n)
                        for f in forests(n-max(w,default=0)-s,N-n)}
            assert recovered==expected
            assert len(recovered)==len(targets)
            count = comb(3*N,N)//(2*N+1) if s==0 else 2*comb(3*N-1,N-1)//(3*N-1)
            assert len(recovered)==count
            total += count
            print(f'N={N} s={s} count={count} PASS')
    print(f'{total} complete inverse/coverage pairs PASS')


def large_test(n):
    # Right and left combs stress both minimal-I growth and packed-tree expansion.
    for s in (0,1):
        for side in (0,2):
            t=None
            for _ in range(n):
                t=(t,None,None) if side==0 else (None,None,t)
            T=(None,t) if s else t
            w,f=decode(T,s)
            E=encode(w,f,s)
            # Iterative structural comparison, avoiding Python recursive tuple equality.
            stack=[(E[0],T[0]),(E[1],T[1])] if s else [(E,T)]
            while stack:
                a,b=stack.pop()
                if a is None or b is None:
                    assert a is b
                else:
                    stack.extend(zip(a,b))
            print(f'large comb internal={n} s={s} side={side} word={len(w)} PASS')

if __name__=='__main__':
    test(int(sys.argv[1]) if len(sys.argv)>1 else 8)
    large_test(int(sys.argv[2]) if len(sys.argv)>2 else 100000)
