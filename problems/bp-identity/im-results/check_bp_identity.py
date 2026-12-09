"""Finite regression for the BP-Identity commutator and CRT compiler.
The manuscript gives the unbounded proof. Only stdlib is required.
"""
from itertools import product, permutations
from random import Random
from math import prod


def run_word(y, a, b, u, v, eq, q):
    for _ in range(2):
        a ^= eq(y)
        y = u(y)
        b ^= a & q(y)
        y = v(y)
    return y, a, b


def check_commutator():
    cnt = 0
    for n in range(1, 5):
        for p in permutations(range(n)):
            v = tuple(p.index(i) for i in range(n))
            for pred in product((0, 1), repeat=n):
                for x in range(n):
                    for y, a, b in product(range(n), (0, 1), (0, 1)):
                        got = run_word(y, a, b, p.__getitem__, v.__getitem__,
                                       lambda z: z == x, pred.__getitem__)
                        assert got == (y, a, b ^ ((y == x) & pred[p[y]]))
                        cnt += 1
    return cnt


def eval_qbf(quant, table, i=0, prefix=0):
    if i == len(quant):
        return table[prefix]
    a = eval_qbf(quant, table, i + 1, prefix)
    b = eval_qbf(quant, table, i + 1, prefix | (1 << i))
    return (a | b) if quant[i] else (a & b)


def apply_gate_at(bits, t, i, target, quant, table, lengths):
    n = len(quant)
    if i == n:
        return bits ^ (table[bits & ((1 << n) - 1)] << target)
    m = lengths[i + 1]
    f0, f1 = n + 2*i, n + 2*i + 1
    if t < m:
        return apply_gate_at(bits, t, i+1, f0, quant, table, lengths)
    t -= m
    if t == 0:
        return bits ^ (1 << i)
    t -= 1
    if t < m:
        return apply_gate_at(bits, t, i+1, f1, quant, table, lengths)
    t -= m
    if t == 0:
        a, b = (bits >> f0) & 1, (bits >> f1) & 1
        return bits ^ (((a | b) if quant[i] else (a & b)) << target)
    t -= 1
    if t < m:
        return apply_gate_at(bits, m-1-t, i+1, f1, quant, table, lengths)
    t -= m
    if t == 0:
        return bits ^ (1 << i)
    t -= 1
    assert 0 <= t < m
    return apply_gate_at(bits, m-1-t, i+1, f0, quant, table, lengths)


def check_qbf():
    rng = Random(30)
    tested = 0
    for n in range(6):
        ls = [1] * (n+1)
        for i in reversed(range(n)):
            ls[i] = 4*ls[i+1]+3
        for _ in range(80):
            quant = [rng.randrange(2) for _ in range(n)]
            table = [rng.randrange(2) for _ in range(1 << n)]
            for b in (0, 1):
                y = b << (3*n)
                for t in range(ls[0]):
                    y = apply_gate_at(y, t, 0, 3*n, quant, table, ls)
                assert y == ((b ^ eval_qbf(quant, table)) << (3*n))
                tested += 1
            y = rng.randrange(1 << (3*n+1))
            initial = y
            for t in range(ls[0]):
                y = apply_gate_at(y, t, 0, 3*n, quant, table, ls)
            for t in reversed(range(ls[0])):
                y = apply_gate_at(y, t, 0, 3*n, quant, table, ls)
            assert y == initial
            tested += 1
    return tested


def check_clock():
    primes = (2, 3, 5)
    L = prod(primes)
    e = tuple((L//p) * pow(L//p, -1, p) for p in primes)
    # U = NOT on the single main bit; A checks y=0; B checks q(y).
    checked = 0
    for pred in product((0,1), repeat=2):
        # Word A,U,B,U^-1,A,U,B,U^-1 (remaining slots identity).
        for start in product(*(range(1 << ((p-1).bit_length())) for p in primes)):
            valid = all(r < p for r,p in zip(start,primes))
            for data in product((0,1), repeat=3):
                regs = start
                y,a,b = data
                for _ in range(L):
                    if all(r < p for r,p in zip(regs,primes)):
                        t = sum(r*v for r,v in zip(regs,e)) % L
                        if t in (0,4): a ^= y == 0
                        if t in (1,3,5,7): y ^= 1
                        if t in (2,6): b ^= a & pred[y]
                    regs = tuple((r+1)%p if r<p else r for r,p in zip(regs,primes))
                assert regs == start
                if not valid or not pred[1]:
                    assert (y,a,b) == data
                if valid and start == (0,0,0):
                    assert (y,a,b) == (data[0],data[1],data[2]^((data[0]==0)&pred[1]))
                checked += 1
    return checked


if __name__ == '__main__':
    print('commutator states:', check_commutator())
    print('QBF evaluator checks:', check_qbf())
    print('full clock cycles:', check_clock())
