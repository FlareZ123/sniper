#!/usr/bin/env python3
"""Exact finite minimum and diagnostic for the g=8 support extension.
No external libraries. The all-order extension theorem is analytic.
"""
from collections import Counter
from itertools import combinations
from fractions import Fraction


def subset_sums(p):
    bits = 1
    for a, m in sorted(Counter(p).items()):
        old = bits
        for i in range(1, m + 1):
            shifted = old << (a * i)
            if shifted & bits:
                return None
            bits |= shifted
    return bits


def signed_bits(p):
    b = 1 << sum(p)
    for a in p:
        b |= (b << a) | (b >> a)
    return b


def central(p, radius):
    n = sum(p)
    mask = (1 << (2 * radius + 1)) - 1
    return ((signed_bits(p) >> (n - radius)) & mask) == mask


def inverse_squarefree(p):
    assert len(set(p)) == len(p)
    for a in p:
        rest = tuple(b for b in p if b != a)
        for m in range(2, a + 1):
            if a % m == 0 and a // m not in rest:
                yield tuple(sorted(rest + (a // m,) * m))
        for u in range(1, (a + 1) // 2):
            v = a - u
            if u not in rest or v not in rest:
                yield tuple(sorted(rest + (u, v)))


def fiber(n, w):
    if len(w) == 1:
        if n % w[0] == 0:
            yield (n // w[0],)
        return
    for m in range(n // w[0] + 1):
        for x in fiber(n - m * w[0], w[1:]):
            yield (m,) + x


def all_knapsack(n, minimum=1, bits=1, p=()):
    if n == 0:
        yield p
        return
    for a in range(minimum, n+1):
        b = bits
        for m in range(1, n//a+1):
            c = bits << (a*m)
            if c & b:
                break
            b |= c
            yield from all_knapsack(n-a*m, a+1, b, p+(a,)*m)


def positive_affine_solution(columns, target):
    # A minimal positive representation uses affinely independent columns.
    k = len(columns)
    A = [[Fraction(col[i]) for col in columns]+[Fraction(target[i])] for i in range(len(target))]
    for j in range(k):
        v = next((i for i in range(j,len(A)) if A[i][j]),None)
        if v is None:
            return False
        A[j],A[v]=A[v],A[j]
        piv=A[j][j]
        A[j]=[x/piv for x in A[j]]
        for i in range(len(A)):
            if i!=j and A[i][j]:
                f=A[i][j]
                A[i]=[x-f*y for x,y in zip(A[i],A[j])]
    return all(not row[-1] for row in A[k:]) and all(A[j][-1]>0 for j in range(k))


def vertex(p):
    c=Counter(p);w=tuple(c);x=tuple(c.values());d=len(w)
    alts=[y for y in fiber(sum(p),w) if y!=x]
    # If a target coordinate is a boundary value, every summand agrees.
    while alts:
        old=len(alts)
        for i in range(d):
            if alts and (min(y[i] for y in alts)>=x[i] or max(y[i] for y in alts)<=x[i]):
                alts=[y for y in alts if y[i]==x[i]]
        if len(alts)==old:
            break
    return not any(positive_affine_solution([y+(1,) for y in ys],x+(1,))
                   for k in range(2,min(d,len(alts))+1) for ys in combinations(alts,k))


def merge_children(p):
    c=Counter(p)
    for a,m in c.items():
        if m>1:
            q=c.copy();del q[a];q[a*m]+=1
            yield tuple(sorted(q.elements()))
    for a,b in combinations(c,2):
        m=min(c[a],c[b]);q=c.copy();q[a]-=m;q[b]-=m;q[a+b]+=m
        yield tuple(sorted(q.elements()))


def exact_minimum():
    count=0
    for n in range(1,29):
        K=list(all_knapsack(n));V=[p for p in K if vertex(p)]
        ck={q for p in K for q in merge_children(p)}
        cv={q for p in V for q in merge_children(p)}
        bad=(set(V)-cv)&ck
        assert bad == (set() if n<28 else {(3,4,8,13),(4,5,6,13),(3,4,5,16),(3,5,7,13)})
        for q in bad:
            assert [p for p in K if q in set(merge_children(p))] == [(3,3,4,5,13)]
        count+=len(K)
    print('exact minimum:',count,'knapsack partitions; four exceptions at 28; none below')


def main():
    x = (4, 5, 6, 13)
    y = (3, 3, 4, 5, 13)
    inv = list(inverse_squarefree(x))
    assert len(inv) == 18
    assert [z for z in inv if subset_sums(z) is not None] == [y]
    # Lexicographic (count of 13, count of 6) exposes x.
    F = list(fiber(28, x))
    assert [z for z in F if (z[3], z[2]) == max((w[3], w[2]) for w in F)] == [(1, 1, 1, 1)]
    # Index-three certificate, and no collision (index two).
    alt = ((0, 0, 3, 1), (1, 3, 0, 1), (5, 0, 0, 1))
    assert all(sum(a * b for a, b in zip(z, (3, 4, 5, 13))) == 28 for z in alt)
    assert tuple(sum(z[i] for z in alt) for i in range(4)) == (6, 3, 3, 3)
    assert subset_sums(y).bit_count() == 24
    assert central(x, 20)
    assert all(subset_sums(x + (a,)) is None for a in x[:-1])
    x0 = x + (29,)
    assert central(x0, 49)
    assert all(subset_sums(x0 + (a,)) is None for a in x0[:-1])
    assert [z for z in inverse_squarefree(x0) if subset_sums(z) is not None] == [y + (29,)]
    print('base: 18 inverses, exactly one knapsack nonvertex; explicit index 3; 29-extension PASS')
    exact_minimum()
    # Enumerate extension family through total 500 (finite diagnostic).
    todo = [x0]
    seen = checks = 0
    while todo:
        p = todo.pop(); s = sum(p); b = p[-1]; t = s - b
        assert b > t and b <= 2*t-8+1
        assert central(p, s-8) and central(p[:-1],t-8)
        assert all(subset_sums(p+(a,)) is None for a in p[:-1])
        assert subset_sums(p) is not None
        seen += 1
        for w in range(s+1, min(s+b-8,500-s)+1):
            q = p + (w,)
            # All legal inverses of newly appended part have midpoint collisions.
            for z in inverse_squarefree(q):
                if w not in z:
                    assert subset_sums(z) is None
                    checks += 1
            todo.append(q)
    print('extension diagnostics:', seen, 'prefixes;', checks, 'new-part inverses PASS')


if __name__ == '__main__':
    main()
