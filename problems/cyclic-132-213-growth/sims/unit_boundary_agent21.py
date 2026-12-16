#!/usr/bin/env python3
"""Exact certificates for Laudone Q4.13. No floating-point arithmetic.
State (b,d,inner): capped half lower bounds for last part, endpoint gap,
and either no interior, one interior, or first and last of >=2 interiors.
The 117-state automaton overestimates all eligible suffix words.
"""
from itertools import product
from collections import defaultdict
from fractions import Fraction

CAP = 3
NUM, DEN = 64, 169
D = DEN ** CAP


def states():
    for b, d in product(range(1, CAP + 1), repeat=2):
        yield (b, d, ())
        for u in range(1, CAP + 1):
            yield (b, d, (u,))
        for u, v in product(range(1, CAP + 1), repeat=2):
            yield (b, d, (u, v))


def transitions(state):
    b, d, inner = state
    a = min(CAP, b + d)
    def mk(b, d, inner):
        return min(CAP, b), min(CAP, d), tuple(inner)
    yield d, mk(a, d, inner)  # A
    if not inner:
        yield b, mk(b, a + b, ())  # B
        yield a, mk(a, a + b, ())  # BR
        yield a, mk(a, a, (b,))  # C
        yield b, mk(b, b, (a,))  # CR
    elif len(inner) == 1:
        u = inner[0]
        yield u, mk(u, a + u, (b,))
        yield u, mk(u, b + u, (a,))
        yield a, mk(a, a, (u, b))
        yield b, mk(b, b, (u, a))
    else:
        u, v = inner
        yield u, mk(u, a + u, (1, b))
        yield v, mk(v, b + v, (1, a))
        yield a, mk(a, a, (u, b))
        yield b, mk(b, b, (v, a))


def certify_tail():
    ss = list(states())
    ix = {s: i for i, s in enumerate(ss)}
    assert len(ss) == len(ix) == 117
    ee = [[(NUM**c * DEN**(CAP-c), ix[t])
           for c, t in transitions(s)] for s in ss]
    assert all(len(e) == 5 for e in ee)
    # Construct integer positive potential by monotone rounded iteration.
    v = [1] * len(ss)
    for _ in range(70):
        v = [1 + (sum(w * v[j] for w, j in row) + D - 1) // D
             for row in ee]
    assert min(v) >= 1 and max(v) == 97
    assert all(D + sum(w * v[j] for w, j in row) <= D * v[i]
               for i, row in enumerate(ee))
    print('117 states, 585 weighted edges: integer potential PASS, max', max(v))
    return v


def symbolic_moves(p):
    a, b = p[0], p[-1]
    assert a > b > 0
    yield a - b, (2*a-b,) + p[1:-1] + (a,)
    for q in (p, p[::-1]):
        a, u = q[0], q[1]
        if u:  # no B step may consume the opaque list marker
            yield u, (a+2*u,) + q[2:] + (u,)
        yield a, (2*a,) + q[1:] + (a,)


def known_return(p):
    return len(p) >= 4 and p[0] == 2 and p[-2:] == (2, 1)


def certify_macros(limit=22):
    todo = [defaultdict(int) for _ in range(limit+1)]
    todo[0][(2, 0, 2, 1)] = 1  # 0 is an opaque nonempty list
    h = [0] * (limit+1)
    for j in range(limit+1):
        for p, count in todo[j].items():
            for cost, q in symbolic_moves(p):
                k = j + cost
                if k > limit:
                    continue
                if known_return(q):
                    h[k] += count
                else:
                    todo[k][q] += count
    assert h == [0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
    numerator = sum(h[j] * 3**j * 5**(limit-j) for j in range(1,limit+1))
    denominator = 5**limit
    assert numerator > denominator
    print('prefix-free macro counts:', h)
    print('exact renewal inequality:', numerator, '>', denominator)
    return h


def literal_cyclic(p):
    n = sum(p)
    perm = []
    end = n
    for a in p:
        perm.extend(range(end-a, end))
        end -= a
    x = 0
    count = 0
    while True:
        x = perm[x]
        count += 1
        if x == 0:
            return count == n


def normalized_reduce(p):
    while sum(p) > 2:
        if len(p) == 1 or p[0] == p[-1]:
            return False
        if p[0] < p[-1]:
            p = p[::-1]
        a, b = p[0], p[-1]
        if a < 2*b:
            p = (b,) + p[1:-1] + (2*b-a,)
        elif a == 2*b:
            p = (b,) + p[1:-1]
        else:
            p = (a-2*b,b) + p[1:-1]
    return p in ((1,), (1,1))


def compositions(n):
    if n == 0:
        yield ()
    else:
        for a in range(1,n+1):
            for tail in compositions(n-a):
                yield (a,) + tail


def diagnostic():
    # Independent literal permutation versus reduction, not used as proof.
    checked = 0
    for n in range(1, 15):
        for p in compositions(n):
            assert literal_cyclic(p) == normalized_reduce(p), p
            checked += 1
    print('literal cycle/reduction diagnostic:', checked, 'PASS')


if __name__ == '__main__':
    certify_tail()
    certify_macros()
    diagnostic()
