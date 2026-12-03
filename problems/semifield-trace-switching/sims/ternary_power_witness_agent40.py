#!/usr/bin/env python3
"""Exact finite certificate for q=3^e trace-switching rigidity.

No finite-field enumeration. n=5 uses a 32-state carry automaton with
nontrivial-s flags, proving every exponent e>=2 at once. n=6,7 use a
seven-pattern obstruction independent of e. All masks include the optional
constant coefficient at bit zero. Interval sums are ordinary base-three.
"""
from collections import Counter, deque
from itertools import combinations_with_replacement

def digits(a, n):
    return tuple((a // 3**i) % 3 for i in range(n))

def integer(ds):
    return sum(d * 3**i for i, d in enumerate(ds))

def counts(n, mask):
    es = [0] if mask & 1 else []
    es += [sum(3**((i+j) % n) for j in range(d))
           for d in range(1, n) if (mask >> d) & 1 for i in range(n)]
    assert len(set(es)) == len(es)
    return Counter(a+b for a, b in combinations_with_replacement(es, 2))

def low_alternatives(t, n):
    ds = digits(t, n)
    for threshold in (1, 2):
        for r in range(3):
            yield integer((ds[i]+r+(ds[i-1] >= threshold)) % 3 for i in range(n))
    yield t + (3**n-1)//2

def carry_transitions(t, c, n):
    for r in range(3):
        sums = tuple(d+r+((c >> i) & 1) for i, d in enumerate(digits(t, n)))
        out = integer(d % 3 for d in sums)
        nxt = sum((d//3) << i for i,d in enumerate(sums))
        flags = int(r != 0) | (2 * int(r != 2))
        yield out, nxt, flags

def no_alias_all_e_ge_2(A, B, n, S):
    # States (carry-vector, s flags, depth capped at 2). The first layer
    # uses A; all subsequent layers use B. c_e is c_0 shifted right.
    visited = 0
    for c0 in range(0, 1 << n, 2):
        target = c0 >> 1
        todo = deque((c, f, 1) for d,c,f in carry_transitions(A,c0,n) if d in S)
        seen = set()
        while todo:
            c,f,h = todo.popleft()
            if (c,f,h) in seen:
                continue
            seen.add((c,f,h))
            assert len(seen) <= 8*(1 << n)
            if h == 2 and f == 3 and c == target:
                return False, visited + len(seen)
            for d,c2,f2 in carry_transitions(B,c,n):
                if d in S:
                    todo.append((c2, f | f2, 2))
        visited += len(seen)
    return True, visited

W5 = [
    '11000','10000','11110','11000','11000','10000',
    '12210','11100','20000','11100','11110','11110',
    '10100','10100','22220','11110','11000','11000',
    '11110','11000','11000','10100','12210','11110',
    '12100','12100','11110','12100','11200','11200',
]

def from_string(s):
    return integer(map(int,s))

def main():
    states = 0
    for mask, a in enumerate(W5, 2):
        A = from_string(a)
        B = from_string('22200') if mask >= 30 else A
        C = counts(5, mask)
        assert 0 < A < 3**4 and 0 < B < 3**4
        assert C[A] == C[B] == 1, (mask,A,B,C[A],C[B])
        ok, v = no_alias_all_e_ge_2(A,B,5,C.keys())
        assert ok, (mask,A,B)
        states += v
    print('n=5: 30 masks, all e>=2,', states, 'reachable states checked')
    for n in (5,6,7):
        N = (3**n-1)//2
        for m in range(2, 1<<n):
            C = counts(n,m)
            assert any(c == 1 and C[t+N] == 0 for t,c in C.items() if 0<t<N), (n,m)
        print('n=%d, e=1: %d masks' % (n,(1<<n)-2))
    for n in (6,7):
        witnesses = []
        for m in range(2, 1<<n):
            C = counts(n,m)
            t = next(t for t,c in sorted(C.items()) if c==1 and 0<t<3**(n-1)
                     and all(C[v]==0 for v in low_alternatives(t,n)))
            witnesses.append(t)
        print('n=%d: %d masks, seven low-plane patterns checked for all e' % (n,len(witnesses)))
    print('PASS')

if __name__ == '__main__':
    main()
