"""Exact residual certificates for Agent 69's three-point localization theorem."""
from collections import Counter
from math import comb

EXPECTED = {
    1: (3, 5, 5, 8, 9, 12, 13, 18, 17, 24, 22, 29),
    2: (3, 4, 6, 8, 12, 11, 18, 18, 20, 23, 33, 25),
    3: (3, 5, 6, 11, 10, 12, 20, 21, 18, 28, 31, 30),
}

def certificate(a, r):
    m = 2*r - 1 + (r-3)//a
    b = [comb(m, i)*a**i for i in range(r+2)]
    d = [comb(r, i)*a**i for i in range(r+1)]
    e = [comb(r+1, i)*a**i for i in range(r+2)]
    c = Counter(x*y for x in b[:-1] for y in e)
    c.subtract(x*y for x in b for y in d)
    p = {x:v for x,v in c.items() if v>0}
    n = {x:-v for x,v in c.items() if v<0}
    P, N = max(p), max(n)
    C, Q = p[P], sum(n.values())
    assert P > N
    L = 2
    while C*P**L <= Q*N**L:
        L += 1
        assert L <= 100
    assert C*P**L > Q*N**L
    for l in range(2, L):
        assert sum(v*x**l for x,v in c.items()) > 0, (a,r,m,l)
    return L

def main():
    count = 0
    finite = 0
    for a, expected in EXPECTED.items():
        actual = tuple(certificate(a,r) for r in range(3,15))
        assert actual == expected
        count += len(actual)
        finite += sum(L-2 for L in actual)
        print(f"a={a}: {actual}")
    print(f"PASS: {count} exact infinite-tail certificates, {finite} finite signs")

if __name__ == "__main__":
    main()
