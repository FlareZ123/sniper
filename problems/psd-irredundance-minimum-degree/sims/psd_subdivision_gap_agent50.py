"""Exhaustive certificate: one-edge and connected sharp PSD-irredundance gaps.
Python 3.10+ standard library only. Two independent characterizations are checked.
"""
from itertools import product

A = (330, 285, 658, 387, 166, 592, 289, 28, 75, 36)
ROOT = 5


def bits(s):
    while s:
        v = s & -s
        yield v
        s ^= v


def component(a, start, allowed):
    seen = todo = start
    while todo:
        v = todo & -todo
        todo ^= v
        new = a[v.bit_length()-1] & allowed & ~seen
        seen |= new
        todo |= new
    return seen


def closure(a, blue):
    V = (1 << len(a)) - 1
    while True:
        white = todo = V ^ blue
        add = 0
        while todo:
            C = component(a, todo & -todo, white)
            todo ^= C
            for b in bits(blue):
                x = a[b.bit_length()-1] & C
                if x and not x & (x-1):
                    add |= x
        if not add:
            return blue
        blue |= add


def private(F, S):
    p = 0
    for f in F:
        w = f & S
        if w and not w & (w-1):
            p |= w
    return p == S


def census(a, root):
    n = len(a)
    V = (1 << n) - 1
    r = 1 << root
    assert all(not a[i] >> i & 1 and not a[i] & ~V for i in range(n))
    assert all((a[i] >> j & 1) == (a[j] >> i & 1) for i in range(n) for j in range(n))
    assert component(a, 1, V) == V
    forts = [f for f in range(1, V+1)
             if component(a, f & -f, f) == f
             and all((a[b.bit_length()-1] & f).bit_count() != 1 for b in bits(V^f))]
    off = [f for f in forts if not f & r]
    on = [f for f in forts if f & r]
    cl = [closure(a, s) for s in range(V+1)]
    ir = [private(forts, s) for s in range(V+1)]
    assert all(ir[s] == all(not cl[s^b] & b for b in bits(s)) for s in range(V+1))
    M = [s for s in range(V+1) if ir[s] and not any(ir[s|b] for b in bits(V^s))]
    counts = tuple(sum(ir[s] for s in range(V+1) if s.bit_count() == k) for k in range(n+1))
    maxima = tuple(sum(s.bit_count() == k for s in M) for k in range(n+1))
    P, Q, F = (bytearray(V+1) for _ in range(3))
    for s in range(V+1):
        if s & r:
            continue
        P[s] = ir[s]
        Q[s] = private(off, s)
        F[s] = any(not f & s for f in on)
        assert Q[s] == all(not cl[(s^b)|r] & b for b in bits(s))
        assert F[s] == (not cl[s] & r)
    families = [P, Q, [p and f for p, f in zip(P, F)], [q and f for q, f in zip(Q, F)]]
    profile = []
    for fam in families:
        row = []
        for q, f in product(range(2), repeat=2):
            sizes = [s.bit_count() for s in range(V+1)
                     if not s&r and fam[s] and (Q[s],F[s]) == (q,f)
                     and not any(fam[s|b] for b in bits(V^s^r))]
            row.append(min(sizes, default=None))
        profile.append(tuple(row))
    print('n=',n,'connected forts=',len(forts),'IR=',counts,'max=',maxima,'profile=',tuple(profile))
    return len(forts), counts, maxima, tuple(profile), min(s.bit_count() for s in M)


def subdiv(a):
    a = list(a)
    w = 1 << len(a)
    assert a[0] & 2 and a[1] & 1
    a[0] = (a[0]^2)|w
    a[1] = (a[1]^1)|w
    a.append(3)
    return a


if __name__ == '__main__':
    old = census(A, ROOT)
    new = census(subdiv(A), ROOT)
    assert old == (221,(1,10,45,119,194,148,0,0,0,0,0),
                   (0,0,0,0,1,148,0,0,0,0,0),
                   ((5,5,None,None),(None,None,None,3),(None,4,None,4),(None,None,None,3)),4)
    assert new == (300,(1,11,55,163,305,295,0,0,0,0,0,0),
                   (0,0,0,0,0,295,0,0,0,0,0,0),
                   ((5,5,None,None),(None,None,None,4),(None,4,None,4),(None,None,None,4)),5)
    print('PASS: all exact counts and rooted minimum profiles, both closure and fort tests.')
