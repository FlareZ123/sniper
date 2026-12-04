"""Exact replay of the finite-degree shear identities (not a proof by sampling)."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def eye(n):return [[F(i==j) for j in range(n)] for i in range(n)]

def mul(A,B):
 n=len(A)
 return [[sum(A[i][k]*B[k][j] for k in range(j,i+1)) if j<=i else F(0) for j in range(n)] for i in range(n)]

def plus(A,B):return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]

def scale(A,a):return [[a*x for x in r] for r in A]

def lowerinv(A):
 n=len(A);B=eye(n)
 for i in range(n):
  for j in range(i):B[i][j]=-sum(A[i][k]*B[k][j] for k in range(j,i))
 return B

def Tmatrix(n,m,a):
 A=eye(n)
 for i in range(1,n):
  for j in range(1,i):
   h=min(j,m);d=i-j
   A[i][j]=F(C(h+d-1,d))*a**d
 return A

def Rmatrix(n,a):return [[a**(i-j) if i>=j else F(0) for j in range(n)] for i in range(n)]

def checker(A):return [[(-1)**(i-j)*x for j,x in enumerate(r)] for i,r in enumerate(A)]

def band(A,d):return [[x if 0<=i-j<=d else F(0) for j,x in enumerate(r)] for i,r in enumerate(A)]

def minus_scaled(A):
 n=len(A); B=eye(n)
 for i in range(1,n):
  for j in range(1,i):B[i][j]=F(j+1,i+1)*A[i-1][j-1]
 return B

def det(A):
 A=[list(r) for r in A];n=len(A);ans=F(1)
 for j in range(n):
  r=next((r for r in range(j,n) if A[r][j]),None)
  if r is None:return F(0)
  if r!=j:A[r],A[j]=A[j],A[r];ans=-ans
  piv=A[j][j];ans*=piv
  for i in range(j+1,n):
   c=A[i][j]/piv
   if c:
    for k in range(j+1,n):A[i][k]-=c*A[j][k]
 return ans

def pentry(i,j,m,a):
 if i<j:return F(0)
 h=min(max(j-1,0),m);p=min(i,m);d=i-j
 # Exact termwise integral of exp(ut)*(1-at)^p*(1-aut)^(-h).
 v=F(0)
 for l in range(min(p,d)+1):
  for s in range(d-l+1):
   r=d-l-s
   hh=1 if s==0 else C(h+s-1,s)
   v+=(-a)**l*C(p,l)*hh*a**s*F(j+1,(j+d-l+1)*factorial(r))
 return v

def alpha(D):return F(1,2**(D+8)*factorial(D)**2*(D+1)**3)

if __name__=='__main__':
 entry_tests=matrix_tests=minor_tests=0
 for D in (1,2,3,4,5):
  for m in (0,1,2,4,8,16):
   for a in (F(1,8),alpha(D)):
    n=12
    T=Tmatrix(n,m,a);Tm=minus_scaled(T);Ti=lowerinv(T)
    Tp=Tmatrix(n+1,m,a);Tp=[r[1:] for r in Tp[1:]]
    B=[[F(j+1,(i+1)*factorial(i-j)) if i>=j else F(0) for j in range(n)] for i in range(n)]
    L=eye(n)
    for i in range(1,n):L[i][i-1]=a if i<=m else F(0)
    assert mul(T,L)==Tp
    P=mul(mul(lowerinv(Tp),B),Tm)
    assert P==mul(mul(lowerinv(L),Ti),mul(B,Tm));matrix_tests+=2
    for i in range(n):
     for j in range(i+1):
      assert P[i][j]==pentry(i,j,m,a),(D,m,a,i,j,P[i][j],pentry(i,j,m,a));entry_tests+=1
      if a==alpha(D) and i-j<=D:
       assert abs(F(i+1,j+1)*P[i][j]-F(1,factorial(i-j)))<=24*a*(D+1)**2
    for A in (F(0),F(1),F(7)):
     Ga=eye(n)
     for i in range(1,n):Ga[i][i-1]=A
     H=plus(Ga,plus(L,scale(eye(n),-1)))
     assert mul(mul(mul(Ti,Ga),B),Tm)==mul(H,P);matrix_tests+=1
    S=checker(T);U=mul(mul(lowerinv(minus_scaled(S)),B),S)
    # For columns in the cap tail, S commutes with R.
    R=Rmatrix(n,F(2));LHS=mul(mul(mul(lowerinv(minus_scaled(S)),B),R),S);RHS=mul(U,R)
    for j in range(m,n):
     for i in range(j,n):assert LHS[i][j]==RHS[i][j];matrix_tests+=1
    if a==alpha(D):
     # Check small local minors only; the uniform analytic bound proves every size.
     for r in range(1,min(D,3)+1):
      for I in combinations(range(6),r):
       for J in combinations(range(6),r):
        d=sum(I)-sum(J)
        if 0<=d<=D and all(i>=j for i,j in zip(I,J)):
         assert det([[P[i][j] for j in J] for i in I])>0;minor_tests+=1
 assert pentry(4,0,8,F(1,8))==F(-11,20480)
 print('PASS',entry_tests,'entry identities,',matrix_tests,'factorization/tail identities,',minor_tests,'local minors; full-degree obstruction',pentry(4,0,8,F(1,8)))

def arbitrary_knots():
 n=13;count=0
 for D in (2,3,4,5):
  a=alpha(D)
  for pattern in (lambda k:k%5,lambda k:(k*k+1)%7,lambda k:0 if k>5 else k):
   beta=[F(0)]+[a*F(pattern(k),8) for k in range(1,n+1)]
   T=eye(n+1)
   for i in range(1,n+1):
    for j in range(1,i):T[i][j]=T[i-1][j-1]+beta[j]*T[i-1][j]
   Tp=[r[1:] for r in T[1:]];T=T[:n];T=[r[:n] for r in T]
   B=[[F(j+1,(i+1)*factorial(i-j)) if i>=j else F(0) for j in range(n)] for i in range(n)]
   P=mul(mul(lowerinv(Tp),B),minus_scaled(T))
   for i in range(n):
    for j in range(i+1):
     d=i-j;num=[F(1)]+[F(0)]*d
     for b in beta[1:i+1]:
      for k in range(d,0,-1):num[k]-=b*num[k-1]
     den=[F(1)]+[F(0)]*d
     for b in beta[1:j]:
      for k in range(1,d+1):den[k]+=b*den[k-1]
     val=sum(num[l]*den[s]*F(j+1,(j+d-l+1)*factorial(d-l-s)) for l in range(d+1) for s in range(d-l+1))
     assert val==P[i][j];count+=1
     if d<=D:assert abs(F(i+1,j+1)*P[i][j]-F(1,factorial(d)))<=24*a*(D+1)**2
 print('PASS',count,'nonuniform-knot entry identities')

if __name__=='__main__':arbitrary_knots()
