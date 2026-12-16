"""Exact degree-12 polynomial certificate for MO 516643 endpoint.

No numerical solver, external package, or floating point is used in replay.
Every exponent is a tuple in N^4; coefficients are arbitrary-size integers.
The table was discovered with an LP, then frozen and verified exactly.
"""
from collections import defaultdict

ZERO = (0, 0, 0, 0)


def add(*ps):
    out = defaultdict(int)
    for p in ps:
        for e, v in p.items():
            out[e] += v
    return {e: v for e, v in out.items() if v}


def scale(p, n):
    return {e: n*v for e, v in p.items() if n*v}


def mul(*ps):
    out = {ZERO: 1}
    for p in ps:
        tmp = defaultdict(int)
        for a, v in out.items():
            for b, w in p.items():
                tmp[tuple(i+j for i, j in zip(a, b))] += v*w
        out = {e: v for e, v in tmp.items() if v}
    return out


def sq(p):
    return mul(p, p)


def sub(p, q):
    return add(p, scale(q, -1))


def mon(e, v=1):
    return {e: v}


def polynomial(a, b, c, d):
    S = add(sq(a), sq(b), sq(c), sq(d))
    A = add(mul(a, b), mul(c, d))
    C = sub(mul(add(mul(a, d), mul(b, c)), S), scale(mul(a, b, c, d), 8))
    return sub(mul(sq(A), sq(C)), scale(mul(S, a, b, b, c, d, d, sq(sub(c, a)), sq(sub(d, b))), 16))


# Each row is weight; exponent p; exponent q. The missing exponent is (p+q)/2.
# Subtract weight*(x^p + x^q - 2*x^((p+q)/2)) from the separated polynomial.
CERT = """
64 8 0 2 2 8 2 2 0
256 7 1 2 2 7 3 2 0
32 6 0 4 2 8 4 0 0
16 6 0 6 0 8 2 2 0
240 7 0 3 2 7 2 3 0
48 6 2 4 0 8 0 2 2
32 6 0 4 2 8 2 2 0
16 6 0 6 0 8 0 2 2
16 6 0 4 2 6 4 2 0
144 5 1 6 0 7 3 0 2
256 5 1 4 2 7 3 2 0
720 5 0 5 2 7 4 1 0
128 4 1 5 2 8 3 1 0
224 6 0 2 4 6 4 2 0
16 4 0 8 0 8 2 2 0
480 6 0 4 2 6 2 4 0
144 5 2 5 0 7 0 3 2
48 4 0 8 0 8 2 0 2
272 4 2 6 0 6 4 0 2
512 4 0 6 2 6 6 0 0
64 3 3 6 0 7 3 0 2
672 4 1 3 4 6 5 1 0
96 5 0 7 0 5 4 1 2
288 4 3 5 0 6 1 3 2
32 4 1 6 1 6 3 2 1
384 4 0 7 1 6 4 1 1
64 3 2 7 0 7 2 1 2
272 3 2 5 2 7 2 3 0
144 3 1 8 0 7 3 0 2
256 3 1 7 1 7 3 1 1
400 3 0 7 2 7 4 1 0
1200 5 1 2 4 5 3 4 0
80 5 1 4 2 5 1 6 0
288 4 0 6 2 6 2 4 0
64 3 0 9 0 7 2 1 2
16 2 0 10 0 8 2 0 2
480 3 2 6 1 5 4 2 1
2024 4 1 4 3 4 5 2 1
584 2 1 7 2 6 3 3 0
868 4 1 3 4 4 3 5 0
92 3 3 2 4 3 3 6 0
"""


def verify():
    x, y, z, w = [mon(tuple(int(i == j) for i in range(4))) for j in range(4)]
    b = add(x, y)
    c = add(b, z)
    d = add(c, w)
    P = polynomial(x, b, c, d)
    assert len(P) == 369 and sum(v < 0 for v in P.values()) == 19
    R = P
    count = 0
    for line in CERT.strip().splitlines():
        n, *es = map(int, line.split())
        assert len(es) == 8 and n > 0 and min(es) >= 0
        p, q = tuple(es[:4]), tuple(es[4:])
        assert all((i+j) % 2 == 0 for i, j in zip(p, q))
        e = tuple((i+j)//2 for i, j in zip(p, q))
        R = sub(R, add(mon(p, n), mon(q, n), mon(e, -2*n)))
        count += 1
    assert count == 41 and len(R) == 326 and min(R.values()) > 0
    assert all(sum(e) == 12 for e in R)
    Q = polynomial(x, c, b, d)
    assert len(Q) == 319 and min(Q.values()) > 0
    assert all(sum(e) == 12 for e in Q)
    print("PASS: separated 41 AM-GM squares + 326 positive monomials; interleaved 319 positive monomials")

    # Also check the unequal-weight relaxation counterexample exactly.
    from fractions import Fraction as F
    r = F(9, 11)
    points = [(F(24,25), F(-7,25)), (F(-24,25), F(7,25)),
              (F(99,101), F(-20,101)), (F(0), F(1))]
    for a, b in points:
        assert a*a+b*b == 1
    p = [F(1,4), F(1,4), F(101,242), F(20,242)]
    assert sum(p) == 1
    assert sum(q*a for q, (a,b) in zip(p, points)) == r/2
    assert sum(q*b for q, (a,b) in zip(p, points)) == 0
    ds = [(a-r)**2+b*b for a,b in points]
    assert ds[0] < F(315,1000)**2 and ds[1] > F(179,100)**2
    assert ds[2] < F(257,1000)**2 and ds[3] > F(129,100)**2
    lower = F(7,100)*(1/F(315,1000)-1/F(179,100)) + F(10,121)*(1/F(257,1000)-1/F(129,100))
    assert lower == F(949186445,2154182481) and lower > r/2
    print("PASS: unequal-weight relaxation has transverse component > r/2")


if __name__ == "__main__":
    verify()
