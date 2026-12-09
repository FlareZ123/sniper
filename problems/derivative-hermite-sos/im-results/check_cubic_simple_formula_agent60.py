"""Exact symbolic-in-n cubic simple-graph formula; no graph search or LP."""
from collections import defaultdict
from math import prod
import sympy as sp

n=sp.Symbol('n',integer=True,positive=True)
t,x,y,z=sp.symbols('t x y z')
e1=x+y+z
e2=x*y+x*z+y*z
e3=x*y*z
q=t**3-3*e1*t**2/n+6*e2*t/(n*(n-1))-6*e3/(n*(n-1)*(n-2))
discriminant=sp.Poly(sp.discriminant(q,t),x,y,z)
rows=[(4,2),(3,3),(2,2,2)]
target=sp.Matrix([
 sp.factor(discriminant.coeff_monomial(x**4*y**2)/(n-2)),
 sp.factor(discriminant.coeff_monomial(x**3*y**3)/(2*(n-2))),
 sp.factor(discriminant.coeff_monomial(x**2*y**2*z**2)/6),
])
types=[(3,[(0,1),(1,2),(0,2)]),(4,[(0,1),(1,2),(2,3)]),
       (5,[(0,1),(1,2),(3,4)]),(6,[(0,1),(2,3),(4,5)]),
       (4,[(0,1),(0,1),(2,3)])]
columns=[]
for size,edges in types:
 variables=sp.symbols(f'x0:{size}')
 polynomial=sp.Poly(prod((variables[i]-variables[j])**2 for i,j in edges),*variables)
 aggregated=defaultdict(int)
 for exponents,coefficient in polynomial.terms():
  partition=tuple(sorted((e for e in exponents if e),reverse=True))
  if 1 not in partition:aggregated[partition]+=int(coefficient)
 assert all(partition in rows or coefficient==0 for partition,coefficient in aggregated.items())
 columns.append(sp.Matrix([aggregated.get(row,0)for row in rows]))
assert sp.Matrix.hstack(*columns)==sp.Matrix([[6,4,2,0,4],[-6,-2,0,0,0],[-6,4,6,8,12]])
assert columns[1]==columns[0]/3+columns[2]
assert columns[4]==2*columns[2]
den=n**4*(n-1)**3*(n-2)
# These are the orbit coefficients multiplied by (n-3)!.
weights=sp.Matrix([18*(n+3)/den,108*(n-3)/den,
 27*(n-3)*(n-4)*(n-5)/(2*den*(n-2))])
matrix=sp.Matrix.hstack(columns[0],columns[2],columns[3])
assert all(sp.factor(value)==0 for value in matrix*weights-target)
assert target.subs(n,3)==columns[0]/6
assert target.subs(n,4)==sp.Rational(5,768)*columns[0]+sp.Rational(1,128)*columns[1]
assert weights[2].subs(n,5)==0
print('PASS five exact graph-coordinate columns, redundant-path identity, and doubled-edge elimination')
print('PASS complete symbolic rational-in-n cubic formula in the determining coordinates')
print('PASS n=3 and n=4 positive identities; n=5 unavailable matching coefficient is zero')
print('All-n completeness uses the translation-invariance coefficient recursion in the manuscript.')
