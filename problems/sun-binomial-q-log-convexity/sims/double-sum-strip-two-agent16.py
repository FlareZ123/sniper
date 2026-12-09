"""Exact polynomial certificate for all-n exponent-two strip and colour obstruction."""
import sympy as s
from math import comb
from collections import defaultdict
from fractions import Fraction

n,b,z,t=s.symbols('n b z t')
A=n+1;k=b/2;h=A-k
F=n**2*(5*n**2-2*n+1)/8;Q=n**2*(n+1)*(3*n-1)/8
G=(5*n**4-2*n**3-n**2-6*n+6)/8;L=(2*n-1)*(n**2-n+1)/2;R=(n**2+2*n-2)*(3*n**2-4*n-1)/8
D=(b+2)*(b+3)
P=A**2*((h+z/2)*(h-1+z/2))**2*(D*G+L*(b+3)*z-R*(z*z+b+2))-n**2*(h*h-z*z/4)**2*(D*F-Q*(z*z+b+2))
P=s.Poly(s.expand((P+P.subs(z,-z))/2),z)
d=(k-z/2)**2*(h-z/2)**2;p=d.subs(z,-z)
J1=s.Poly(s.expand(d*((z+2)**2-z**2)+p*((z-2)**2-z**2)),z)
J2=s.Poly(s.expand(d*((z+2)**4-z**4)+p*((z-2)**4-z**4)),z)
M4=s.cancel(-(J1.nth(0)+J1.nth(2)*t)/J1.nth(4))
M6=s.cancel(-(J2.nth(0)+J2.nth(2)*t+J2.nth(4)*M4)/J2.nth(6))
assert s.cancel(J1.nth(0)+J1.nth(2)*t+J1.nth(4)*M4)==0
assert s.cancel(J2.nth(0)+J2.nth(2)*t+J2.nth(4)*M4+J2.nth(6)*M6)==0
C=s.cancel((P.nth(0)+P.nth(2)*t+P.nth(4)*M4+P.nth(6)*M6)*16*(4*n+1)*(4*n+3)/A)
C0=s.cancel(C.subs(t,0));C1=s.cancel(s.diff(C,t))
assert s.cancel(C-C0-C1*t)==0
H=s.Poly(s.cancel((t*M6-M4**2)*(4*n+1)*(4*n+3)**2),t)
h0,h1,h2=[H.nth(i) for i in range(3)]
certs=[C1,-(h2*C0**2-h1*C0*C1+h0*C1**2),h1*C1-2*h2*C0,-h2]

def power(a,d,k):
 return {(i,j):comb(k,i)*comb(k-i,j)*a**(k-i-j)*d**j for i in range(k+1) for j in range(k-i+1) if a**(k-i-j)*d**j}
def shift(terms,a,c,d):
 N=[power(a,1,k) for k in range(40)];B=[power(c,d,k) for k in range(40)];out=defaultdict(int)
 for (i,j),v in terms:
  assert v.is_Integer
  for (x,y),w in N[i].items():
   for (u,r),z0 in B[j].items():out[x+u,y+r]+=int(v)*w*z0
 return {k:v for k,v in out.items() if v}
def fixed_deficit(terms):
 out=defaultdict(int)
 for (i,j),v in terms:
  for p0 in range(i+1):
   for q0 in range(j+1):out[p0+q0]+=int(v)*comb(i,p0)*2**(i-p0)*comb(j,q0)*4**(j-q0)*2**q0
 return {k:v for k,v in out.items() if v}
counts=[]
for c in certs:
 terms=s.Poly(c,n,b).terms()
 lo=shift(terms,2,2,0);hi=shift(terms,1,1,2);edge=fixed_deficit(terms)
 assert min(lo.values())>0 and lo[(0,0)]>0
 assert min(hi.values())>0 and hi[(0,0)]>0
 assert min(edge.values())>0 and edge[0]>0
 counts.append((len(lo),len(hi),len(edge)))
assert counts==[(77,75,10),(475,451,22),(200,195,15),(27,27,6)]
print('PASS coefficient certificates',counts)

def B(N,j):return comb(N,j) if 0<=j<=N else 0
def grouped(N,b0):
 return sum(((B(N-1,i)*B(N+1,2-i)*B(N-1,j)*B(N+1,b0-j))**2-(B(N,i)*B(N,2-i)*B(N,j)*B(N,b0-j))**2)*comb(i+j,i)*comb(2+b0-i-j,2-i) for i in range(3) for j in range(b0+1))
for N in range(2,16):
 for b0 in range(2,2*N+1):
  W=[(B(N+1,j)*B(N+1,b0-j))**2 for j in range(b0+1)]
  m0=sum(W);m2=sum(w*(b0-2*j)**2 for j,w in enumerate(W))
  actual=grouped(N,b0)
  pp=C0.subs({n:N,b:b0})*m0+C1.subs({n:N,b:b0})*m2
  assert pp == actual*32*(N+1)**3*N**2*(4*N+1)*(4*N+3),(N,b0,pp,actual)
  assert actual>0
print('PASS direct strip identities n=2..15')

Fcoef=[9,144,-144];Gcoef=[36,56,-91]
def mul(P,Q):
 out=[0]*(len(P)+len(Q)-1)
 for i,p0 in enumerate(P):
  for j,q0 in enumerate(Q):out[i+j]+=p0*q0
 return out
f=g=[1]
for d0 in range(1,28):
 f=mul(f,Fcoef);g=mul(g,Gcoef)
 diff=sum((Fraction(b0-a0,i+1) for i,(a0,b0) in enumerate(zip(f,g))),Fraction(0))
 assert (diff>0)==(d0<=26) and diff!=0
assert Fraction(1856,1183)*Fraction(116,117)**54 < (1-Fraction(4,15)**27)**2
print('PASS repeated exponent-two colour threshold 27')
