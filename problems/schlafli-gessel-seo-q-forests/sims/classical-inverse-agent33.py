import sympy as s
from itertools import combinations
from fractions import Fraction as F
import random
x,a,b,t=s.symbols('x a b t')
N=8
P=s.zeros(N);P[0,0]=1
R=s.zeros(N);R[0,0]=1
for n in range(1,N):
 p=s.Poly(x*s.prod(x+i*a+(n-i)*b for i in range(1,n)),x)
 for k in range(1,n+1):
  P[n,k]=p.nth(k)
  h=[s.Integer(1)]+[s.Integer(0)]*(n-k)
  for j in range(k+1):
   z=(k-j)*a+j*b
   for d in range(1,n-k+1):h[d]=s.expand(h[d]+z*h[d-1])
  R[n,k]=h[-1]
J=s.diag(*[(-1)**i for i in range(N)])
assert all(s.expand(z)==0 for z in P*J*R*J-s.eye(N))
count=0
for i,j in combinations(range(N),2):
 for k,l in combinations(range(N),2):
  d=s.Poly(s.expand(R[i,k]*R[j,l]-R[i,l]*R[j,k]),a,b)
  assert all(c>=0 for c in d.coeffs());count+=1
print('inverse and all',count,'2x2 minors through prefix',N,flush=True)
h=lambda n: s.Integer(0) if n<0 else sum(a**j*b**(n-j) for j in range(n+1))/s.factorial(n)
D=s.expand(s.Matrix(4,4,lambda i,j:h(2+i-j)).det())
print('left Toeplitz determinant:',s.factor(D),flush=True)
assert s.Poly(D,a,b).coeff_monomial(a**7*b)==-s.Rational(1,1440)
N=10
rng=random.Random(33)
for aa,bb in [(2,1),(3,1),(5,3),(10,9),(1,1),(1,0),(F(13,10),1)]:
 M=[[0]*N for _ in range(N)];M[0][0]=1
 for n in range(1,N):
  pp=[0,1]
  for i in range(1,n):
   z=i*aa+(n-i)*bb
   pp=[z*pp[0]]+[pp[j-1]+z*pp[j] for j in range(1,len(pp))]+[pp[-1]]
  M[n][:len(pp)]=pp
 for _ in range(150):
  d=rng.randrange(1,N+1);I=sorted(rng.sample(range(N),d));K=sorted(rng.sample(range(N),d));v=s.Matrix([[M[i][j] for j in K] for i in I]).det();assert v>=0
print('1050 sampled exact minors on rays and one nonspecialized rational shape pass',flush=True)
