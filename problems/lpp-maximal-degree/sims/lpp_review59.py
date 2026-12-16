#!/usr/bin/env python3
"""Independent exact algebra checks and cyclotomic spectral tests for LPP."""
from fractions import Fraction as F
from math import gcd,isqrt,comb
import sympy as S
X,t,r,A,E,z=S.symbols('X t r A E z')
def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 while len(c)>1 and not c[-1]:c.pop()
 return c
def negx(a):return [(-1)**i*x for i,x in enumerate(a)]
def val(a,x):return sum(c*x**i for i,c in enumerate(a))
def mulx(a):return [0]+a
def shifted(a,d):return [sum(a[k]*comb(k,i)*d**(k-i) for k in range(i,len(a))) for i in range(len(a))]
def T(state):
 a,s=state;k=val(a,1)-val(a,-1)-sum(j*v for j,v in s.items())
 return add([k],mulx(negx(a))),{-j:-j*v for j,v in s.items() if v}
def R(state):
 a,s=state;g=shifted(a,-1);q=add(mulx(g),[-x for x in g]);return [F(x,2) for x in q],{2:-F(val(a,1),2),3:s.get(2,0)}
def D(state,n):
 a,s=state;return [2*a[i] if i<len(a) else 0 for i in range(1,2*n,2)]+[s.get(j,0)-s.get(-j,0) for j in (2,3)]
def DSext(state):
 a,s=state
 return [-val(a,1)+val(a,-1),s.get(2,0)-s.get(-2,0),s.get(3,0)-s.get(-3,0)],[-val(a,1)-val(a,-1),s.get(2,0)+s.get(-2,0),s.get(3,0)+s.get(-3,0)]
def virtual_tests():
 b=([0],{2:1});ss={1:([0],{3:1})}
 for n in range(2,7):
  ss={j:T(s) for j,s in ss.items()};ss[n]=T(R(b));b=T(b)
  if n==3:
   assert [D(ss[1],1),D(ss[3],1),D(R(b),1)]==[[-6,0,-9],[2,2,0],[0,3,-4]]
  if n==4:
   d,s=zip(*(DSext(ss[j]) for j in (1,3,4)))
   assert list(d)==[[18,0,-27],[6,-4,0],[0,6,-12]]
   assert list(s)==[[-48,0,27],[6,-4,0],[-12,-6,12]]
   assert S.Matrix(d).det()==-108 and S.Matrix(s).det()==36
  if n==6:
   rows=[D(ss[j],3) for j in (1,3,4,5,6)]+[D(R(b),3)]
   assert rows==[[126,18,0,0,243],[4,8,-2,16,0],[48,-2,2,-24,108],[44,-18,-2,4,0],[-6,4,2,-18,48],[-74,-40,-2,7,0]]
   a=S.Matrix(rows[1:]).det();c=S.Matrix(rows[:2]+rows[3:]).det();assert (a,c)==(-3141216,13625496) and gcd(a,c)==72
 print('independently generated virtual base rows PASS')
 # Derive F and its derivatives at 1 via the Taylor series of (-t)^r,
 # substituting E*(1+s)^r, without using the stated derivative formulas.
 s=S.symbols('s');power=E*sum(S.prod(r-i for i in range(k))/S.factorial(k)*s**k for k in range(4))
 P=S.series(-S.Rational(4,5)*(1-power)/(2+s)-S.Rational(6,5)*(A-power)/(s-3),s,0,4).removeO().expand()
 derivatives=[S.expand(P.coeff(s,k)*S.factorial(k)) for k in range(4)]
 # E and A are independent symbolic parameters except (-1)^r=E, (-4)^r=A.
 assert S.simplify(derivatives[0]-2*(A-1)/5)==0
 assert S.simplify(derivatives[1]-(2*A/15-E/3+S.Rational(1,5)))==0
 assert S.simplify(derivatives[2]-(4*A/45-2*E*r/3+E/9-S.Rational(1,5)))==0
 assert S.simplify(derivatives[3]-(4*A/45-E*r*r+4*E*r/3-7*E/18+S.Rational(3,10)))==0
 # Direct substitution into local jets of P(X) at X=+-1 and value at -2.
 f=S.Function('f'); k=-(4+6*A)/5
 def jets(expr):
  F4=4*(A-1)/25+3*r*A/10
  repl={f(1):derivatives[0],f(4):F4}
  for i in range(1,4):repl[S.Subs(S.Derivative(f(t),(t,i)),t,1)]=derivatives[i]
  def jet(x,i):return S.simplify(S.diff(expr,X,i).subs(X,x).doit().xreplace(repl))
  return jet
 # For A_i P is odd/even ordinary state just before insertion. H successor.
 odd=(X+2)*f(X**2);even=X*(2-X)*f(X**2)+k;nextodd=(X+2)*(-X**2*f(X**2)+k)
 expected=[(2*(A+4)/5,(120*A*r+14*A+50*E+11)/25,(71*A-120*E*r-10*E-81)/90,-(480*A*r-934*A+400*E*r*r+800*E*r+900*E+59)/100),(-4*(30*A*r+11*A-11)/25,-(4*A-2*E-3)/3,(240*A*r-242*A+200*E*r+250*E-33)/50,(1052*A-720*E*r*r-1200*E*r-1000*E-297)/540)]
 # Use the actual Q polynomials of R and T R rather than copying the four quotient formulas.
 for idx,(P0,H,s0,s1) in enumerate([(odd,even,A,0),(even,nextodd,0,-4*A)]):
  def Rpoly(P):return (X-1)*P.subs(X,X-1)/2
  g=Rpoly(P0); qA=X*(g+g.subs(X,-X)); dA2=-P0.subs(X,1); dA3=3*s0
  g=Rpoly(H);qC=g-g.subs(X,-X);dC2=-H.subs(X,1)/2;dC3=s1
  def quot(q,d2,d3):
   a=S.diff(q,X).subs(X,0);b=S.diff(q,X,3).subs(X,0)/6;c=q.subs(X,1)
   return a-2*c+d2+2*d3/3,-b+2*(c-a)-d2/4-2*d3/27
  qa,q2=quot(qA,dA2,dA3);cb,c2=quot(qC,dC2,dC3)
  repl={f(1):derivatives[0],f(4):4*(A-1)/25+3*r*A/10}
  for i in range(1,4):repl[S.Subs(S.Derivative(f(t),(t,i)),t,1)]=derivatives[i]
  # Sympy chooses dummy variable name _xi_1; normalize based on derivative count.
  def subjets(expr):
   expr=expr.doit().expand()
   for sub in expr.atoms(S.Subs):
    if sub.point==(S.Integer(1),) and isinstance(sub.expr,S.Derivative):
     expr=expr.xreplace({sub:derivatives[len(sub.expr.variables)]})
   return S.simplify(expr.xreplace(repl))
  vals=tuple(subjets(x) for x in (qa,cb,q2,c2))
  for a,b in zip(vals,expected[idx]):assert S.simplify(a-b)==0,(idx,a,b,S.simplify(a-b))
 print('symbolic quotient jets, derived directly from R and T, PASS')
 for idx,sg,AA,rr,det in [(0,1,-4,F(1,96),-F(36577,96)),(0,-1,-4,-F(19,96),-F(62053,288)),(1,1,F(5,4),-F(11,150),-F(20224837,168750)),(1,-1,F(1,4),F(11,10),-F(168821,750))]:
  a,b,a2,b2=[S.simplify(x.subs({A:-4*AA,E:-sg,r:rr+1})) for x in expected[idx]]
  assert S.simplify(a*b2-b*a2-det)==0
 print('all four independent repair determinants PASS')
 for p,sg,coef,target,root in [(79,1,96,1,14),(463,1,96,1,82),(62053,-1,96,-19,35551),(20224837,1,150,-11,7146109),(401,-1,10,11,362),(421,-1,10,11,380)]:
  assert all(p%d for d in range(2,isqrt(p)+1)) and root==target*pow(coef,-1,p)%p
  assert root>(p-1)//2 or (root%2==0)!=(sg==1) or p in (79,463) and pow(-4,root,p)!=p-4
 print('six exceptional-prime exclusions PASS')
def actual_tests():
 # Literal field convolution at p=7 checks the bridge independently of the
 # virtual model and Hasse recurrence.
 p=7
 I=lambda x: pow(x%p,p-2,p)
 tau=lambda s:1 if s==0 else 0 if s==1 else s
 def literal(ell):
  W=[pow(s,ell[0],p) for s in range(p)]
  for l in ell[1:]:W=[sum(W[u]*pow(I(tau(s)-I(u)),l,p) for u in range(p))%p for s in range(p)]
  B={j:-sum(W[s]*pow(s,p-j,p) for s in range(p))%p for j in range(2,p-1)}
  return [(B[j]-B[p-j])%p for j in range(2,(p+1)//2)]
 assert [literal([2,1,1]),literal([1,1,2])]==[[2,1],[6,6]]
 assert [literal([2,1,1,1]),literal([1,1,2,1])]==[[6,3],[3,2]]
 # Full coefficient arrays (not the aggregated residue model) in extension fields.
 def full(p,q,ell):
  m=q-2;w=[0]*(m+1);w[ell[0]]=1
  for l in ell[1:]:
   v=[0]*(m+1)
   for b in range(1,m+1):
    if q-1-b>=l:v[q-1-b-l]=-comb(b+l,l)*w[b]%p
   k=sum(v[1:])%p;w=[(x+k)%p for x in v]
  B=[0]*p
  for b in range(1,m):B[(b+1)%p]=(B[(b+1)%p]+w[b])%p
  return ([(B[j]-B[p-j])%p for j in range(1,(p+1)//2)],[(B[j]+B[p-j])%p for j in range(1,(p+1)//2)])
 for p,q in [(5,25),(7,49),(11,121)]:
  rows=[full(p,q,[2 if i==j else 1 for i in range(1,5)]) for j in (1,3,4)]
  d=[[18,0,-27],[6,-4,0],[0,6,-12]];v=[[-48,0,27],[6,-4,0],[-12,-6,12]]
  for k,(D0,S0) in enumerate(rows):
   if p==5:assert D0==[d[k][0]%p,(d[k][1]-d[k][2])%p] and S0==[v[k][0]%p,(v[k][1]+v[k][2])%p]
   else:assert D0==[x%p for x in d[k]]+[0]*((p-1)//2-3) and S0==[x%p for x in v[k]]+[0]*((p-1)//2-3)
 print('literal Fin7 and full extension coefficient checks PASS')
if __name__=='__main__':virtual_tests();actual_tests()
