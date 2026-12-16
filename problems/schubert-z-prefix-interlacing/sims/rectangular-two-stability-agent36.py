#!/usr/bin/env python3
from collections import defaultdict
from math import factorial, comb
from fractions import Fraction
import sympy as s
n,b,k,x,N=s.symbols('n b k x N'); A=2*b*(n+1);B=(n+2)*(n+3);C=(n+3)*(n+6)
p=A*k*(k+1)**2+B*k*k+C*k+12
q=s.cancel(p+(n+1)*(p.subs(n,n+1)-p)/(2*k))
assert s.expand(q-p-(n+1)*(b*(k+1)**2+(n+3)*k+n+5))==0

def symbol(f):
 f=s.Poly(f,k);return s.expand(sum(c*sum(s.functions.combinatorial.numbers.stirling(j,l,kind=2)*x**l for l in range(j+1)) for (j,),c in f.terms()))
P=symbol(p);Q=symbol(q.subs(k,k+1));H=s.expand(Q-P)
S=(n+1)*(b*(x*x+5*x+4)+(n+3)*x+2*n+8)
assert s.expand(H-s.diff(P,x)-S)==0
R=s.cancel(-s.resultant(P,H,x)/(4*b*(n+1)))
pol=s.Poly(R.subs(n,N+2),b,N);assert len(pol.terms())==35 and min(pol.coeffs())==2 and pol.coeff_monomial(1)==721350
assert s.expand(s.resultant(P.subs(b,0),H.subs(b,0),x)+4*(n+3)*(2*n**5+32*n**4+171*n**3+417*n**2+487*n+223))==0
print('PASS: symbol and 35 positive resultant coefficients')
for j in range(5):
 c=s.Poly(s.Poly(R.subs(n,N+2),b).nth(j),N);print(j,[c.nth(i) for i in range(c.degree()+1)])

def direct(m):
 # unsigned enumeration by (height,number of upsteps,positive internal positions,first-step-up)
 dp={(0,0,0,0):1}
 for i in range(1,m+1):
  nd=defaultdict(int)
  for (h,j,l,e),c in dp.items():
   for d in (-1,0,1):
    g=h+d
    if not 0<=g<=m-i: continue
    nd[g,j+(d==1),l+(i<m and g>0),int(d==1) if i==1 else e]+=c
  dp=nd
 r=defaultdict(lambda:[0,0])
 for (h,j,l,e),c in dp.items():
  assert h==0
  r[j][0]+=c*comb(l+2,2)
  r[j][1]+=c*e*comb(l+1,2)
 return r
count=0
for m in range(1,31):
 d=direct(m)
 for j in range(m//2+1):
  ratio=Fraction(factorial(m),2*factorial(m-2*j)*factorial(j)*factorial(j+3))
  p0=(m+2)*(m+3)*j*j+(m+3)*(m+6)*j+12
  p1=2*(m+1)*j*(j+1)**2
  assert d[j]==[ratio*p0,ratio*p1],(m,j,d[j],ratio*p0,ratio*p1)
  count+=1
print('PASS: direct symbolic width Motzkin coefficients',count,'(30 ranks)')
