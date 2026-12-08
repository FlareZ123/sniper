"""Exact finite census for the six-step prime-power ratio obstruction."""
from math import isqrt

def divisors(n):
    assert n > 0
    out = set()
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            out.update((d, n // d))
    return sorted(out)

def coeff(b):
    return 32*b**3 - 78*b + 43

def P(A,b,x):
    return 1-2*x+(A-3)*x*(x-1)//2-b*x*(x-1)*(x+1)

def census():
    rows = []
    for b in range(2, 40):
        assert 0 < coeff(b) < 32*b**3
        for A in divisors(coeff(b)):
            if A < 17 or A % 8 != 1:
                continue
            x = A
            for _ in range(3):
                x = P(A,b,x) % A**3
            assert x != 0, (A,b,x)
            rows.append((b,A,x))
    assert len(rows) == 30
    return rows

if __name__ == "__main__":
    for row in census():
        print(*row)
    print("PASS: 30 exhaustive integer-divisor records, no sixth-offset zero mod A^3")
