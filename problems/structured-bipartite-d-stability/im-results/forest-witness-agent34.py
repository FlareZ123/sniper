"""Exact rational forest incidence witness; Python 3 + SymPy."""
from itertools import combinations
import sympy as s
r=s.Rational(5,17)
w=[s.Rational(19,50),s.Rational(91,100)]
v=[s.Rational(1,10000),s.Rational(1),s.Rational(1,1000)]
B=s.Matrix([[1,r,-w[0],-w[0],0],[r,1,0,-w[1],-w[1]],
            [-v[0],0,1,r,r],[-v[1],-v[1],r,1,r],[0,-v[2],r,r,1]])
D=s.diag(20,10000,15,10000,1)
mins=[min(B.extract(S,S).det() for S in combinations(range(5),k))
      for k in range(1,6)]
assert mins==[1,s.Rational(9,100),s.Rational(21,7225),
              s.Rational(11597517659,4176050000000),
              s.Rational(5665070956337663,70992850000000000)]
assert all(q>0 for q in mins)
def hurwitz(A):
    a=(-A).charpoly().all_coeffs()
    H=s.Matrix(5,5,lambda i,j:a[2*j-i+1] if 0<=2*j-i+1<=5 else 0)
    return [H[:k,:k].det() for k in range(1,6)]
u=hurwitz(B);v=hurwitz(D*B)
assert all(q>0 for q in u)
assert v[3]==s.Rational(-2476218349784731566545891706343114610168911498323,
                        29646969124250000000000)
assert v[3]<0
print('principal-minor minima:',mins,'unscaled Hurwitz:',u,'scaled Hurwitz:',v)
