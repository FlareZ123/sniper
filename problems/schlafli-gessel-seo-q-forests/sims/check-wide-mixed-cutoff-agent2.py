# exact D4 polynomial after low-degree p scaling, specialized L=12+15R
import sympy as s
from fractions import Fraction
from math import comb
from itertools import permutations
import sys
p,R=s.symbols('p R'); w=Fraction(sys.argv[1]); L=s.Rational(w.numerator,w.denominator)*(12+15*R)
A={n:s.Poly(s.prod(L+p**(5-n)*(1+(R-p)*p**j) for j in range(n-1)),p,R) for n in range(1,6)}
for n in (6,7): A[n]=s.Poly(s.prod(1+(R-p)*p**j+L*p**(n-5) for j in range(n-1)),p,R)
# copied scale of earlier mass-gate, exact entry formulas
t=[[A[1],A[2],A[3],A[4]*p**6], [A[2],A[3],A[4],A[5]*p**6], [A[3],A[4],A[5],A[6]*p], [A[4]*p**6,A[5]*p**6,A[6]*p,A[7]]]
D=s.Poly(0,p,R)
for v in permutations(range(4)):
 sign=(-1)**sum(v[i]>v[j] for i in range(4) for j in range(i+1,4)); t0=s.Poly(sign,p,R)
 for i in range(4):t0*=t[i][v[i]]
 D+=t0
D=s.Poly(D.as_expr()/p**2,p,R)
print('degrees',D.degree(p),D.degree(R),'terms',len(D.terms()))
# Convert power coeffs from p=a+(b-a)*t, R=c+(d-c)*u to Bernstein exact.
# use fraction, then adapt split if necessary.
terms=[(i,j,Fraction(c)) for ((i,j),c) in D.terms()]
def test(a,b,c,d):
 m,n=D.degree(p),D.degree(R)
 # substitute both vars
 T=[[Fraction(0) for _ in range(n+1)] for _ in range(m+1)]
 for i,j,k in terms:
  for l in range(i+1):
   x=k*comb(i,l)*a**(i-l)*(b-a)**l
   for h in range(j+1):T[l][h]+=x*comb(j,h)*c**(j-h)*(d-c)**h
 # Bernstein coefficients: B_ij=sum_k<=i, l<=j Tkl * comb(i,k)/comb(m,k)*comb(j,l)/comb(n,l)
 P=[[sum(T[k][l]*Fraction(comb(i,k),comb(m,k)) for k in range(i+1)) for l in range(n+1)] for i in range(m+1)]
 B=[[sum(P[i][l]*Fraction(comb(j,l),comb(n,l)) for l in range(j+1)) for j in range(n+1)] for i in range(m+1)]
 mx=max(map(max,B));print('box',a,b,c,d,'max',mx,flush=True);return mx<0
a,b=map(Fraction,sys.argv[2:4]); todo=[(a,b,Fraction(1),Fraction(2),0)]; n=0
while todo:
 a,b,c,d,dep=todo.pop()
 if test(a,b,c,d):n+=1;continue
 if dep>=8:raise RuntimeError('failed')
 if (b-a)*6>d-c:
  m=(a+b)/2;todo.extend([(a,m,c,d,dep+1),(m,b,c,d,dep+1)])
 else:
  m=(c+d)/2;todo.extend([(a,b,c,m,dep+1),(a,b,m,d,dep+1)])
print('PASS',w,sys.argv[2:4],n)
