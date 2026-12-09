"""Exact rational certificate for the 3-dimensional quadratic-modulus bound.
No floating point. SymPy expands a polynomial matrix; integer arithmetic
verifies copositivity of every coefficient matrix by the simplex KKT test.
"""
import sympy as S
from itertools import combinations
from math import lcm
k=S.symbols('k0:3', positive=True);a,b,c=S.symbols('a b c', nonnegative=True)
mu=S.Rational(69,100);nu=S.Rational(229,500) # trace = 287/250
A=16*mu*nu-3;W=4*nu*(mu+nu)-1
L=2*S.prod(k)*S.prod(k[i]+k[j] for i,j in combinations(range(3),2))
C=S.Matrix(3,3,lambda i,j:S.cancel(L/(k[i]+k[j])))
B=S.diag(*[2*x for x in k]);s=2*sum(k)
sub={k[0]:a,k[1]:a+b,k[2]:a+b+c}
def poly(x):return S.Poly(S.expand(x.subs(sub)),a,b,c)
L=poly(L);s=poly(s);C=[[poly(C[i,j]) for j in range(3)] for i in range(3)];B=[poly(B[i,i]) for i in range(3)]
v=[W*L-sum(C[i][j]*B[j] for j in range(3)) for i in range(3)]
M=[[A*s*L*C[i][j]-s*sum(C[i][z]*B[z]*C[z][j] for z in range(3))+v[i]*v[j] for j in range(3)] for i in range(3)]
# positive multiplier (a+b+c)^15; extract exact integer coefficient matrices.
mult=S.Poly(a+b+c,a,b,c)**15
M=[[p*mult for p in row] for row in M]
scale=lcm(*[int(S.denom(co)) for row in M for p in row for co in p.coeffs()])
coef={}
for i in range(3):
 for j in range(i,3):
  for mon,val in M[i][j].terms():
   if mon not in coef:coef[mon]=[[0]*3 for _ in range(3)]
   coef[mon][i][j]=coef[mon][j][i]=int(val*scale)
assert len(coef)==368
# A negative minimum on a simplex has a minimum-support representative.
# On its support the bordered stationary system is nonsingular; otherwise
# a null tangent direction leads to a boundary minimizer of equal value.
# Check every nonempty support using exact rational Cramer's rule.
def det(M):
 n=len(M)
 if n==1:return M[0][0]
 return sum((-1)**i*M[0][i]*det([r[:i]+r[i+1:] for r in M[1:]]) for i in range(n))
checked=singular=stationary=0
for mon,m in coef.items():
 for size in (1,2,3):
  for I in combinations(range(3),size):
   checked+=1
   B0=[[m[i][j] for j in I]+[-1] for i in I]+[[1]*size+[0]]
   den=det(B0)
   if not den:singular+=1;continue
   rhs=[0]*size+[1]
   numer=[det([r[:j]+[rhs[i]]+r[j+1:] for i,r in enumerate(B0)]) for j in range(size+1)]
   if all(x*den>0 for x in numer[:size]):
    stationary+=1
    assert numer[-1]*den>=0,(mon,I,m,numer,den)
print(f'PASS: {len(coef)} exact coefficient matrices, {checked} support tests ({singular} singular; {stationary} interior stationary points).')
