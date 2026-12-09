"""Exact diagnostics for A42's three-run sandwich classification.
No external dependencies. All counts use arbitrary precision integers.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations
from math import comb


def polynomial_intersection(a, b, h):
    s = a + b
    upper = [1] * a + [2] * h + [1] * b
    out = Counter()
    extra = Counter()
    # Choose the occupied A positions in the final literal word.
    for inds in combinations(range(2 * s + h), s):
        chosen = set(inds)
        it = iter(upper)
        word = [0 if i in chosen else next(it) for i in range(2 * s + h)]
        mid = word[inds[a-1]+1:inds[a]]
        if mid.count(1) < h and mid.count(2) < h:
            continue
        j = sum(x == y for x, y in zip(word, word[1:]))
        out[j] += 1
        if mid.count(2) < h:
            extra[j] += 1
    return out, extra


def dfa(a, b, h):
    patterns = [(0,) * a + (1,) * h + (0,) * b,
                (0,) * a + (2,) * h + (0,) * b,
                (1,) * a + (2,) * h + (1,) * b]
    L = a + b + h

    @lru_cache(None)
    def go(state):
        out = []
        for c in range(3):
            target = tuple(q + (p[q] == c) for p, q in zip(patterns, state))
            if max(target) < L:
                out.append((c, target))
        return out
    return go


def pole(a, b, h):
    """Independent exact longest-pole DP on reachable ternary DFA states."""
    go = dfa(a, b, h)

    @lru_cache(None)
    def dfs(state):
        targets = go(state)
        loops = sum(state == t for _, t in targets)
        assert loops <= 1
        children = [dfs(t) for _, t in targets if t != state]
        e = max([0] + [e for e, _ in children])
        c = (1 if e == 0 else 0) + sum(c for j, c in children if j == e)
        return e + loops, c
    return dfs((0, 0, 0))


def sequence(a, b, h, n):
    go = dfa(a, b, h)
    states = {(0, 0, 0): 1}
    out = [1]
    for _ in range(n):
        new = defaultdict(int)
        for st, v in states.items():
            for _, t in go(st):
                new[t] += v
        states = new
        out.append(sum(states.values()))
    return out


def lead(a, b, h):
    return (comb(2*a-2, a-1)*comb(2*b+h-2, b-1)
            + comb(2*b-2, b-1)*comb(2*a+h-2, a-1))


def barrier(u, d, h):
    H = h*(h+1)
    def N(d): return (H*(u+d)-2*d*(u+h))*(u+d+h)
    def D(d): return (u+h)*(H*u+2*d*(u+d+h))
    q = 4*(u+d)*(u+d+h)
    lhs = (q+H)*N(d)*D(d+1)-q*N(d+1)*D(d)
    z = h*(h-1)
    A = u*(u+d)
    B = 2*d**3-4*d*d*u-16*d*u*u-8*u**3
    C = 4*u*(d**3+9*d*d*u+12*d*u*u+4*u**3)
    P = A*z*z+B*z+C
    rem = (z*(2*d*d*h+4*d*d+2*d*h+14*d*u+2*d+2*h*u+10*u*u+6*u)
           + h*(16*d*d*u+32*d*u*u+24*d*u+16*u**3+24*u*u+8*u)
           + 4*d*u*(5*u-1)+16*u**3)
    assert lhs == H*(u+h)*(u+d+h)*(P+rem)
    assert 4*A*C-B*B == 4*d*d*(-d**4+4*d**3*u+16*d*d*u*u+16*d*u**3+4*u**4)
    assert P >= 0 and lhs > 0


def main():
    inter = 0
    for s in range(2, 8):
        for a in range(1, s):
            b = s-a
            for h in range(3, 7):
                got, extra = polynomial_intersection(a,b,h)
                assert not extra or min(extra) >= 3*h-4
                assert got[h-1] == 4
                assert got[h] == 4*(s-2)
                assert got[h+1] == 4*((a-1)**2+(b-1)**2+(a-1)*(b-1))
                inter += 1
    poles = 0
    for a in range(1,9):
        for b in range(1,9):
            for h in range(3,11):
                assert pole(a,b,h) == (2*(a+b)+3*h-3,lead(a,b,h)), (a,b,h,pole(a,b,h))
                poles += 1
    comparisons = 0
    for s in range(4,101):
        for h in range(2,81):
            vals = [lead(a,s-a,h) for a in range(1,s//2+1)]
            assert all(x>y for x,y in zip(vals,vals[1:]))
            comparisons += len(vals)-1
    guards = 0
    for u in range(1,51):
        for d in range(51):
            for h in range(2,51):
                barrier(u,d,h)
                guards += 1
    seqs = 0
    for s in range(4,11):
        for h in range(3,8):
            allseqs = [sequence(a,s-a,h,3*(s+h)-6) for a in range(1,s//2+1)]
            for x,y in combinations(allseqs,2):
                assert x[:2*s+h] == y[:2*s+h]
                assert x != y
                seqs += 1
    # h=1 vs h=2: one common-lower double event appears at L+1.
    cross = 0
    for L in range(4,12):
        for a in range(1,L-1):
            for p in range(1,L-2):
                x = sequence(a,L-1-a,1,L+1)
                y = sequence(p,L-2-p,2,L+1)
                assert x[:L+1] == y[:L+1] and x[L+1] > y[L+1]
                cross += 1
    print(f'PASS {inter} literal intersections, {poles} exact DFA poles, {comparisons} split comparisons, {guards} barrier guards, {seqs} finite-length pairs, {cross} cross-height pairs')

if __name__ == '__main__':
    main()
