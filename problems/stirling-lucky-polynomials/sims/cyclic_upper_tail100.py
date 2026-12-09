#!/usr/bin/env python3
"""Exact diagnostics for A100's cyclic weighted safe-flip theorem.
No external packages; arithmetic is integer. The all-order argument is in the note.
"""
from collections import Counter, defaultdict
from itertools import product
import argparse


def insert(s, g):
    """High positions, one-based. Shift, add pair, delete minimum."""
    h = sorted([x + 2 * (x > g) for x in s] + [g+1, g+2])
    return tuple(h[1:]), int(bool(s) and g >= s[0])


def counts(s, x):
    return sum(h <= x for h in s)


def update_count(s, g, x):
    if x <= g:
        return max(0, counts(s, x)-1)
    if x == g+1:
        return counts(s, g)
    return counts(s, x-2)+1


def ballot(seq):
    level = 0
    for b in seq:
        level += 1-2*b
        if level < 0:
            return False
    return True


def cyclic_edges(w):
    """Return (target, zero-based changed position, positive integral weight)."""
    N = len(w)
    k = sum(w)
    assert 2*k < N
    survivors = [i for i in range(N)
                 if not w[i] and ballot(w[i+1:]+w[:i])]
    assert len(survivors) == N-2*k
    for a, i in enumerate(survivors):
        p = survivors[a-1]
        block = w[p+1:i] if p < i else w[p+1:]+w[:i]
        assert ballot(block) and 2*sum(block) == len(block)
        yield w[:i]+(1,)+w[i+1:], i, 1+sum(block)


def check_flow(Nmax):
    edges = sources = targets = 0
    for N in range(1, Nmax+1):
        incoming = Counter()
        for w in product((0,1), repeat=N):
            k = sum(w)
            if 2*k >= N:
                continue
            sources += 1
            total = 0
            for v, i, a in cyclic_edges(w):
                assert ballot(w[i+1:])
                total += a
                incoming[v] += a
                edges += 1
            assert total == N-k
        for v in product((0,1), repeat=N):
            k = sum(v)
            if k and 2*(k-1) < N:
                assert incoming[v] == k, (N,v,incoming[v],k)
                targets += 1
    print('cyclic flow:', sources, 'source words;', targets,
          'target words;', edges, 'weighted edges, N <=', Nmax, 'PASS')


def literal_luck(w):
    occupied = set()
    lucky = set()
    for a in w:
        z = a
        while z in occupied:
            z += 1
        occupied.add(z)
        if a == z:
            lucky.add(a)
    n = len(w)//2
    return tuple(int(i not in lucky) for i in range(1,n+1))


def check_histories(Nmax):
    # Independent literal Stirling words and greedy parking, plus gap histories.
    checked = toggles = 0
    def visit(w, s, gs, signs):
        nonlocal checked, toggles
        n = len(gs)
        assert literal_luck(w) == signs
        checked += 1
        # All linear suffix-safe changes, all replacement B gaps, exact signs.
        for t in range(n):
            if signs[t] or not ballot(signs[t+1:]):
                continue
            p = ()
            for g in gs[:t]:
                p, _ = insert(p,g)
            h = p[0] if p else 1
            for b in range(h,2*t+1):
                z, bit = insert(p,b)
                assert bit == 1
                for g, expected in zip(gs[t+1:],signs[t+1:]):
                    z, bit = insert(z,g)
                    assert bit == expected
                toggles += 1
        if n == Nmax:
            return
        for g in range(2*n+1):
            z,b = insert(s,g)
            assert all(counts(z,x)==update_count(s,g,x) for x in range(2*n+3))
            visit(w[:g]+(n+1,n+1)+w[g:],z,gs+(g,),signs+(b,))
    visit((),(),(),())
    print('literal histories:', checked, '; safe replacements:', toggles,
          '; n <=', Nmax, 'PASS')


def check_words(Nmax):
    # Independent per-sign-word exact forward DP, not a row-shape assumption.
    dp = {(): Counter({():1})}
    inequalities = 0
    for n in range(Nmax+1):
        sizes = {w:sum(d.values()) for w,d in dp.items()}
        coeffs = Counter()
        for w,a in sizes.items():
            coeffs[sum(w)] += a
        for K in range(1,n):
            N = n-K
            for w,a in sizes.items():
                p,u = w[:K],w[K:]
                if 2*sum(u) >= N:
                    continue
                for v,i,_ in cyclic_edges(u):
                    t = K+i+1  # one-based step
                    assert t*sizes.get(p+v,0) >= (t-1)*a
                    inequalities += 1
            for j in range((N+1)//2):
                assert (K+1)*(j+1)*coeffs[j+1] >= K*(N-j)*coeffs[j]
        if n == Nmax:
            break
        nd = defaultdict(Counter)
        for w,d in dp.items():
            for s,a in d.items():
                for g in range(2*n+1):
                    z,b = insert(s,g)
                    nd[w+(b,)][z] += a
        dp = nd
    print('per-word inequalities:', inequalities, '; all prefixes and row bounds n <=', Nmax, 'PASS')


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--flow',type=int,default=16)
    p.add_argument('--literal',type=int,default=7)
    p.add_argument('--words',type=int,default=10)
    a = p.parse_args()
    check_flow(a.flow)
    check_histories(a.literal)
    check_words(a.words)

if __name__ == '__main__':
    main()
