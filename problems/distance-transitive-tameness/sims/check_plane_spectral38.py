"""Exact diagnostics for PlaneSpectral38: not a premise of the unbounded proof."""
from itertools import product


def rank2(rows):
    basis = {}
    for r in rows:
        while r:
            h = r.bit_length() - 1
            if h in basis:
                r ^= basis[h]
            else:
                basis[h] = r
                break
    return len(basis)


def outer(u, v, n):
    return tuple(v if u >> i & 1 else 0 for i in range(n))


def add(*ms):
    return tuple(__import__('functools').reduce(int.__xor__, z) for z in zip(*ms))


def wedge(u, v, n):
    return add(outer(u, v, n), outer(v, u, n))


def binary_forms():
    count = 0
    for n in range(2, 7):
        for m in range(2, 7):
            t = outer(1, 1, n)
            for u, v in product(range(2, 1 << n), range(2, 1 << m)):
                b = outer(u, v, n)
                bp = outer(u ^ 1, v ^ 1, n)
                assert rank2(add(t, b)) == rank2(add(t, bp)) == 2
                assert rank2(add(t, b, bp)) == 2
                assert outer((u ^ 1) ^ 1, (v ^ 1) ^ 1, n) == b
                count += 1
    symmetric = 0
    for n in range(2, 9):
        t = outer(1, 1, n)
        for u in range(2, 1 << n):
            b = outer(u, u, n)
            bp = outer(u ^ 1, u ^ 1, n)
            assert rank2(add(t, b)) == rank2(add(t, bp)) == rank2(add(t, b, bp)) == 2
            symmetric += 1
    alternating = 0
    for n in range(4, 9):
        t = wedge(1, 2, n)
        q = n - 2
        for x in range(1, 1 << q):
            for y in range(x + 1, 1 << q):
                # Choose a unique ordered basis of each quotient plane.
                if y >= x ^ y:
                    continue
                for a, b in product(range(4), repeat=2):
                    u, v = (x << 2) ^ a, (y << 2) ^ b
                    z, zp = wedge(u, v, n), wedge(u ^ 1, v ^ 2, n)
                    assert rank2(add(t, z)) == rank2(add(t, zp)) == rank2(add(t, z, zp)) == 4
                    alternating += 1
    return count, symmetric, alternating


def mul4(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        b >>= 1
        a <<= 1
        if a & 4:
            a ^= 7
    return r


def herm(u):
    return tuple(mul4(a, mul4(b, b)) for a in u for b in u)


def rank4flat(flat, n):
    rows = [list(flat[i*n:(i+1)*n]) for i in range(n)]
    rank = 0
    for j in range(n):
        pivot = next((i for i in range(rank, n) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        inv = mul4(rows[rank][j], rows[rank][j])
        rows[rank] = [mul4(inv, x) for x in rows[rank]]
        for i in range(rank+1, n):
            c = rows[i][j]
            rows[i] = [a ^ mul4(c,b) for a,b in zip(rows[i], rows[rank])]
        rank += 1
    return rank


def hermitian():
    count = 0
    for n in range(2, 7):
        t = herm((1,) + (0,)*(n-1))
        for u in product(range(4), repeat=n):
            if next((x for x in u[1:] if x), 0) != 1:
                continue
            b, bp = herm(u), herm((u[0]^1,)+u[1:])
            assert rank4flat(add(t,b),n) == rank4flat(add(t,bp),n) == rank4flat(add(t,b,bp),n) == 2
            count += 1
    return count


def vls_small():
    cases = 0
    edges = 0
    for n, poly, l in [(16,19,3),(256,285,3),(256,285,5)]:
        x = 1
        powers = []
        for _ in range(n-1):
            powers.append(x)
            x <<= 1
            if x >= n:
                x ^= poly
        assert x == 1 and set(powers) == set(range(1,n))
        S = set(powers[::l])
        for T in (S,set(range(1,n))-S):
            for t in (1,2):
                X = sorted(T-{t}-{t^v for v in T})
                Y = sorted({t^v for v in T}-{0}-T)
                M = {}
                def aug(u,seen):
                    for v in Y:
                        if v in seen or u^v not in T:
                            continue
                        seen.add(v)
                        if v not in M or aug(M[v],seen):
                            M[v] = u
                            return True
                    return False
                for u in X:
                    assert aug(u,set())
                assert len(M)==len(X)==len(Y)
                cases += 1
                edges += len(M)
    return cases,edges


if __name__ == '__main__':
    print('binary bilinear, symmetric, alternating:', binary_forms())
    print('Hermitian q=2:', hermitian())
    print('VLS small representative pairs and matched edges:', vls_small())
