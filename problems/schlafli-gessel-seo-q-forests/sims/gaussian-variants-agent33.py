import sympy as s
from fractions import Fraction as Q
from math import prod
q=s.symbols('q'); qi=lambda n:sum(q**j for j in range(n))
rows=[]
for m in (2,3,4):
 S=sum(qi(j) for j in range(1,m+1)); T=sum((j+1)*q**j for j in range(m)); rows.append([(1+q)*qi(m)-m*qi(m+1),(1+q)*T-m*qi(m+1),(1+q)*q**m*S-m*q*qi(m+1)])
assert s.expand(s.det(s.Matrix(rows))+q**4*(q-1)**3*(q+1)**4)==0
print('braided obstruction determinant exact',flush=True)
N=6
for q0 in (Q(1),Q(2),Q(3,2)):
 for a,b in ((1,1),(2,0),(0,3),(2,3)):
  def factq(n,p=q0):return prod(sum(p**j for j in range(i)) for i in range(1,n+1))
  def choose(n,k,p=q0):return Q(factq(n,p),factq(k,p)*factq(n-k,p))
  def qint(n):return sum(q0**j for j in range(n))
  T=[Q(0)]+[prod(qint(i)*a+q0**i*qint(n-i)*b for i in range(1,n)) for n in range(1,N+1)]
  F=[T[n]/factq(n) for n in range(N+1)]; F[0]=Q(0)
  powers=[[Q(1)]+[Q(0)]*N]
  for k in range(1,N+1):powers.append([sum(powers[-1][i]*F[n-i] for i in range(n+1)) for n in range(N+1)])
  for omega in (Q(1),1/q0):
   C=[[factq(n)*powers[k][n]/factq(k,omega) for k in range(N+1)] for n in range(N+1)]
   for n in range(N+1):
    for i in range(n+1):
     for j in range(n-i+1):
      assert C[n][i+j]*choose(i+j,i,omega)==sum(choose(n,k)*C[k][i]*C[n-k][j] for k in range(n+1))
  P=[Q(1)]+[prod(q0**i+qint(i)*a+q0**i*qint(n-i)*b for i in range(1,n)) for n in range(1,N+1)]
  G=[P[n]/factq(n) for n in range(N+1)]; A=[[Q(1)]+[Q(0)]*N]
  for m in range(8):
   A.append([sum(A[-1][i]*G[n-i]*q0**(m*(n-i)) for i in range(n+1)) for n in range(N+1)])
  for u in range(5):
   for v in range(5):
    for n in range(N+1):
     assert A[u+v][n]==sum(A[u][i]*A[v][n-i]*q0**(u*(n-i)) for i in range(n+1))
  print('q,a,b',q0,a,b,'commuting, braided and palette identities pass',flush=True)
