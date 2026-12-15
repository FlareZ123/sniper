"""Independent exact certificate for Sun's scalar weight extension, Agent 47."""
from fractions import Fraction as F
from math import comb

A = F(9, 20)

def normalized(n):
    v = [F(1)]
    for i in range(n):
        v.append(v[-1] * F(2*(n-i), 2*n-i))
    return v

def bound(n):
    v = normalized(n)
    w = normalized(n-1) + [F(0)]
    c = comb(2*n, n)
    cprev = comb(2*n-2, n-1)
    assert v == [F(2**j * comb(2*n-j, n), c) for j in range(n+1)]
    assert w == [F(2**j * comb(2*n-2-j, n-1), cprev) for j in range(n)] + [F(0)]
    assert all(0 <= y <= x <= 1 for x, y in zip(v, w))
    return F((n+1)*(2*n-1), 1+A) * sum(A**j*x*(x-y) for j, (x, y) in enumerate(zip(v, w)))

def R(n, m, q):
    return sum(comb(n+k, k)**m * q**k for k in range(n+1))

def main():
    vals = [(n, bound(n)) for n in range(2, 128)]
    assert all(b < F(5, 6) for n, b in vals)
    nmax, bmax = max(vals, key=lambda x: x[1])
    T = 2*A*A/(1-A)**3
    U = 2*A**14/(1-A)*(F(13, 1-A)+A/(1-A)**2)
    B = (F(9, 16)*(T-U)+F(255, 127)*U)/(1+A)
    assert B == F(949326513649364188683, 1003944550400000000000)
    assert B < F(19, 20)
    checks = 0
    for m in range(2, 9):
        for q in (F(20, 9*2**m), F(1), F(3, 2)):
            rows = [R(n, m, q) for n in range(42)]
            for n in range(1, 41):
                assert rows[n]**2 < rows[n-1]*rows[n+1], (n,m,q)
                checks += 1
    print(f"PASS: {len(vals)} exact finite bounds; max n={nmax}, value~{float(bmax):.12f}")
    print(f"PASS: tail bound {B} < 19/20; {checks} exact scalar regression inequalities")

if __name__ == "__main__":
    main()
