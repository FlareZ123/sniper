"""Finite diagnostics for the binary Grassmann parity and rank-one relation lemmas.

Enumerates every binary 2-plane and every positive Pluecker monomial of
squarefree degree < j for j=3..8. Also exhausts 2-dimensional linear relation
spaces in F2^4 tensor F2^2 (enough support for a pair of relations).
These tests corroborate the analytic all-dimensional proof, not replace it.
"""
from itertools import combinations
from math import comb
from tagged_centroid39 import basis


def plane_bases(j):
    for a in range(1, 1 << j):
        for b in range(a+1, 1 << j):
            if a ^ b > b:  # exactly the ordered two smallest nonzero vectors
                yield a, b


def check_grassmann(j):
    planes = list(plane_bases(j))
    assert len(planes) == ((1 << j)-1)*((1 << j)-2)//6
    columns = []
    for i, k in combinations(range(j), 2):
        bset = 0
        for m, (a, b) in enumerate(planes):
            p = ((a >> i & 1)*(b >> k & 1)) ^ ((a >> k & 1)*(b >> i & 1))
            bset |= p << m
        columns.append(bset)
    count = 0
    for deg in range(1, j):
        for inds in combinations(range(len(columns)), deg):
            x = columns[inds[0]]
            for i in inds[1:]:
                x &= columns[i]
            assert x.bit_count() % 2 == 0, (j, inds, x.bit_count())
            count += 1
    assert count == sum(comb(len(columns), k) for k in range(1,j))
    print('Grassmann', j, 'planes', len(planes), 'monomials', count, 'PASS')
    return count


def mul(v, i, d):
    n = 1 << d
    out = 0
    while v:
        t = v & -v
        v -= t
        k, m = divmod(t.bit_length()-1, n)
        if m >> i & 1 == 0:
            out ^= 1 << (k*n+(m | (1 << i)))
    return out


def encode(v,d):
    n = 1 << d
    return sum(1 << (k*n+(1 << i)) for k in range(2) for i in range(d)
               if v >> (k*d+i) & 1)


def relation_length(d, a, b):
    R = basis([encode(a,d), encode(b,d)])
    total = len(R)
    for _ in range(2,d+1):
        R = basis(mul(v,i,d) for v in R for i in range(d))
        total += len(R)
    return total


def rank_one_direction(v,d):
    m = (1 << d)-1
    a, b = v & m, v >> d
    if not b: return 1
    if not a: return 2
    if a == b: return 3
    return 0


def check_relations():
    d = 4
    count = special = 0
    for a,b in plane_bases(2*d):
        dirs = [rank_one_direction(x,d) for x in (a,b,a^b)]
        length = relation_length(d,a,b)
        common = dirs[0] != 0 and dirs.count(dirs[0]) == 3
        if common:
            assert length == 3*(1 << (d-2))
            special += 1
        else:
            assert length >= 1 << d, (a,b,dirs,length)
        count += 1
    print('Relations', count, 'common rank-one', special, 'PASS')
    return count


if __name__ == '__main__':
    total = sum(check_grassmann(j) for j in range(3,9))
    print('Total Grassmann monomials', total)
    check_relations()
