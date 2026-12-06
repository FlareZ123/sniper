# Agent 39: literal finite-field certificates, no search dependencies.
from itertools import combinations

B = [2181, 2400, 2673, 657, 1888]
RECORDS = [(79, 0x8a1df574810b5ccaeb49),
           (81, 0x2221df2027b03a2a3cfd9),
           (87, 0xaa368aff0f19e575a5e909),
           (89, 0x22250da7b2cd2ec0e9c44bd)]

def rem(a, p):
    while a.bit_length() >= p.bit_length():
        a ^= p << (a.bit_length() - p.bit_length())
    return a

def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a

def square(a, p):
    x = 0
    for i in range(a.bit_length()):
        if a >> i & 1:
            x ^= 1 << (2*i)
    return rem(x, p)

def irreducible(p, m):
    x = 2
    for _ in range(m//2):
        x = square(x, p)
        if gcd(p, x ^ 2) != 1:
            return False
    return True

def independent(v):
    basis = {}
    for x in v:
        while x and x.bit_length() in basis:
            x ^= basis[x.bit_length()]
        if not x:
            return False
        basis[x.bit_length()] = x
    return True

def verify(m, p):
    assert p.bit_length() == m+1 and m % 2 and irreducible(p, m)
    n = (m-1)//2
    S = [0]
    for b in B:
        S += [b ^ c for c in S]
    assert len(set(S)) == 32 and max(S).bit_length() <= m
    cols = {}
    for b in sorted(S[1:]):
        v = []
        for _ in range(n):
            v.append(b)
            b = rem(b << 2, p)
        cols[v[0]] = v
    count = 0
    for b, c in combinations(sorted(cols), 2):
        if c < b ^ c:
            assert independent(cols[b] + cols[c]), (m, b, c)
            count += 1
    assert count == 155

if __name__ == '__main__':
    for m, p in RECORDS:
        verify(m, p)
        print(m, 'PASS')
    assert {m for m in range(75, 91, 2) if m % 5 and m % 7 and m != 83} == {m for m, _ in RECORDS}
    print(len(RECORDS), 'moduli;', 155*len(RECORDS), 'full-rank pairs; coverage PASS')
