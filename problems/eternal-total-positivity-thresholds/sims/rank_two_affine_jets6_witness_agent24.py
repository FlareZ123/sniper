"""Exact rectangular order-six witness with equiaffine sign bounds and determinant signs."""
import sympy as s
from fractions import Fraction as F
from itertools import permutations
from math import factorial,lcm
x,y=s.symbols('x y')
def make_curve(z,L,M,w,v):
 return s.Matrix(w)*(z+L*z**3/6+M*z**4/24+L**2*z**5/120)+s.Matrix(v)*(z**2/2+L*z**4/24+M*z**5/60)
U=make_curve(x,-10,1,(1,0),(0,1));V=make_curve(y,-1,100,(1,1),(1,2));h=s.Rational(5,100000)
def det2(A,B):return s.expand(A[0]*B[1]-A[1]*B[0])
def lower(poly):
 p=s.Poly(poly,x,y);return p.coeff_monomial(1)-sum(abs(c)*h**sum(k) for k,c in p.terms() if sum(k)>0)
def geom(U,z):
 W=U.diff(z);Z=W.diff(z);T=Z.diff(z);o=det2(W,Z);op=o.diff(z)
 C=s.expand(o*det2(T,Z)-o*o.diff(z,2)/3+5*op**2/9)
 J=s.expand(C.diff(z)*o-s.Rational(8,3)*C*op)
 assert lower(o)>0 and lower(-C)>0 and lower(J)>0
 print('positive equiaffine det and curvature/derivative margins',float(lower(o)),float(lower(-C)),float(lower(J)),flush=True)
 return W,Z,o,op
u,z,ou,oup=geom(U,x);v,w,ov,ovp=geom(V,y)
A=u.dot(v);B=3*ov*u.dot(w)-ovp*A;C=3*ou*z.dot(v)-oup*A
assert all(lower(p)>0 for p in (A,B,C))
print('positive a,b,d margins',*(float(lower(p)) for p in (A,B,C)),flush=True)
X=[s.Rational(i,100000) for i in range(6)]
logs=[[F(U.subs(x,p).dot(V.subs(y,q))) for q in X] for p in X]
den=lcm(*(q.denominator for row in logs for q in row));A=[[int(q*den) for q in row] for row in logs]
terms=[]
for pi in permutations(range(6)):
 sign=(-1)**sum(pi[i]>pi[j] for i in range(6) for j in range(i+1,6));terms.append((sign,sum(A[i][pi[i]] for i in range(6))))
cs=[sum(sg*v**k for sg,v in terms) for k in range(34)]
assert cs[:8]==[0]*8 and cs[8]>0
print('PASS first full-minor power t^8 positive',flush=True)
def encl(t,N=30):
 zmax=F(max(v for sg,v in terms),den)*t;assert 0<zmax<=1 and min(v for sg,v in terms)>=0
 val=sum(F(cs[k],factorial(k))*(t/den)**k for k in range(N+1))
 err=2160*zmax**(N+1)/factorial(N+1)
 return val-err,val+err
for t,sign in [(F(1,1000),1),(F(1,10),-1),(F(1),1)]:
 lo,hi=encl(t);assert (lo>0 if sign==1 else hi<0)
 print('PASS t=',t,'sign=',sign,'det interval=',float(lo),float(hi),flush=True)
