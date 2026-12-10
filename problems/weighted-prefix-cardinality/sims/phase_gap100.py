"""Exact arithmetic diagnostics for phase-gap pressure (not a proof)."""
from fractions import Fraction as Q
from itertools import product
import random


def ud(C):
    seen = set()
    todo = {v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    while todo:
        x = todo.pop()
        if not x:
            return False
        if x in seen:
            continue
        seen.add(x)
        for c in C:
            if c.startswith(x):
                todo.add(c[len(x):])
            if x.startswith(c):
                todo.add(x[len(c):])
    return True


def gaps(w):
    return tuple(map(len, w.split('b')))


def reserve(W, mark):
    # Descending exact selection outside one specified reserved path.
    stock = [0] * (len(W) + 1)
    r = 0
    for j, (v, a) in enumerate(zip(W, mark), 1):
        for t in range(j, 0, -1):
            stock[t] += stock[t-1]
        if a == 'a':
            stock[r] += 1
            r += 1
        else:
            stock[r+1] += 1
        for t in range(j, -1, -1):
            n = min(stock[t], v // (1 << t))
            stock[t] -= n
            v -= n << t
        if v:
            return False
    return True


def check(C, d):
    assert C and ud(C) and all(w.count('b') % d == 0 and 'a' in w and 'b' in w for w in C)
    K = max(map(len, C))
    W = [0] * K
    for w in C:
        W[len(w)-1] += 1 << w.count('a')
    R = 1
    for j, v in enumerate(W, 1):
        R = 3*R-v
        if d >= 3:
            assert R >= (1 << (j+1))-1
        else:
            assert R >= 1 << j
    assert reserve(W, 'a'*K if d >= 3 else 'b'+'a'*(K-1))
    runs = [gaps(w) for w in C]
    G = [set() for _ in range(d)]
    for gs in runs:
        for i, g in enumerate(gs[1:-1], 1):
            G[i % d].add(g)
    G[0].update(u[-1]+v[0] for u in runs for v in runs)
    for p in (Q(1,2), Q(2,3), Q(3,4)):
        q = 1-p
        z = Q(1)
        for gg in G:
            z *= sum(q*p**g for g in gg)
        m = [p**w.count('a')*q**w.count('b') for w in C]
        assert sum(x/z**(w.count('b')//d) for x,w in zip(m,C)) <= 1
        bmin = min(w.count('b')//d for w in C)
        assert sum(m) <= (1-p**(K-d+1))**((d-1)*bmin)


def main():
    rng = random.Random(100)
    n = 0
    mixed = 0
    for d in (2,3,4,5):
        U = [''.join(w) for k in range(d+1, 11) for w in product('ab', repeat=k)
             if w.count('b') % d == 0 and 'a' in w and 'b' in w]
        for _ in range(160):
            C = []
            for w in rng.sample(U, min(32,len(U))):
                if ud(C+[w]):
                    C.append(w)
                if len(C) >= rng.randrange(3,12):
                    break
            for j in sorted(set(map(len,C))):
                E = [w for w in C if len(w)<=j]
                check(E,d)
                n += 1
                mixed += len({w.count('b') for w in E}) > 1
    # Scalar margin 3/2 alone does not preserve the all-a path.
    W = [0]*5 + [632,62,126,254,510]
    R = 1
    for j,v in enumerate(W,1):
        R = 3*R-v
        assert 2*R >= 3*(1 << j)
    assert not reserve(W,'a'*len(W))
    assert reserve(W,'b'+'a'*(len(W)-1))
    print(f'PASS: {n} exact UD truncations, {mixed} with varying B, scalar barrier')


if __name__ == '__main__':
    main()
