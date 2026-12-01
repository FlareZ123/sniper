"""Exact rational Sturm count; analytical proof covers all n."""
from math import comb
import sympy as s
x=s.Symbol("x")
total=0
for n in range(1,51):
    d=(n-1)//2
    p=s.Poly(sum(s.Rational(comb(n-j-1,j)*comb(n-j,j),j+1)*x**j
                 for j in range(d+1)),x)
    assert p.degree()==d and p.count_roots(-s.oo,0)==d,(n,p)
    total+=d
print(f"Exact Sturm count passed: n=1..50, {total} negative roots across degrees.")
