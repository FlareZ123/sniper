"""Exact finite diagnostic for the prism real-zero theorem; requires SymPy."""
import sympy as s
x = s.symbols("x")
X = s.Poly(x, x)
a, b = s.Poly(2, x), s.Poly(1+x, x)
for n in range(2, 31):
    a, b = b, (1+X)*b + X*a
    if n < 3:
        continue
    p = b + (-X)**n
    assert p.degree() == n - n % 2
    assert p.count_roots(-s.oo, 0) == 2*((n+2)//4)
    assert s.gcd(p, p.diff()).degree() == 0
print("Exact Sturm counts and square-freeness verified n=3..30")
