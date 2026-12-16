"""Independent symbolic verification of all exceptional cubic cases for F=11."""
import sympy as sp
A,B,C,X = sp.symbols('a b c x')
F=X**3+C*X**2+B*X+A
# Polynomial remainder computed independently by polynomial division.
v={n:sp.Matrix([sp.rem(X**n,F,X).coeff(X,i) for i in [1,2]]) for n in range(14)}
assert all(sp.expand(t)==0 for t in (v[11]+A**2*v[5]-(B**2-A*C)*v[7]-(B*C-2*A)*v[8]+C*v[10]))
assert all(sp.expand(t)==0 for t in (v[11]-A**2*v[5]-(2*A*C-B**2)*v[7]-(C**2-2*B)*v[9]))
def det(i,j): return sp.expand(sp.Matrix.hstack(v[i],v[j]).det())
assert sp.expand(det(6,8)-(A-B*C)*(2*A**2*B+3*A**2*C**2-4*A*B**2*C+B**4))==0
for i in [6,8]:
    terms=sp.Poly(det(i,11),A,B,C).terms()
    assert terms
    for (x,y,z),coef in terms:
        assert x+2*y+z>=6 and x+y>=3 and 2*x+4*y+z>=10
    print('D(%s,11) monomial support checked:'%i,len(terms))
print('All three universal cubic symbolic checks passed.')
