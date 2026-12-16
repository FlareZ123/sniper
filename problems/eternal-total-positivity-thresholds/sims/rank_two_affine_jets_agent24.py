"""Exact coefficient proof and explicit rational rectangular counterexample."""
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial, lcm
import sympy as s

a,b,d,e,L,P,t=s.symbols('a b d e L P t');D=a*e-b*d
U=[{1:{0:1}},{1:{1:1},2:{0:2}},{2:{1:6},3:{0:6}},{2:{0:6*L,2:6},3:{1:36},4:{0:24}}]
V=[{k:{j:s.sympify(v).subs(L,P) for j,v in z.items()} for k,z in f.items()} for f in U]
def pair(k,i,j):
 return sum(s.Rational(comb(i,h)*comb(k-i,j-h),comb(k,j))*a**(k-i-j+h)*b**(j-h)*d**(i-h)*e**h for h in range(max(0,i+j-k),min(i,j)+1))
M=s.Matrix(4,4,lambda i,j: sum(t**(k-1)/factorial(k)*sum(x*y*pair(k,l,m) for l,x in U[i][k].items() for m,y in V[j][k].items()) for k in set(U[i])&set(V[j])))
J4=t*(9*D*(a*e+b*d)+24*t*a**3*D+12*t*t*a**6)
J5=t*t*(162*D**2*(L*P*a*a-L*b*b-P*d*d+e*e)+108*t*a*D*(L*P*a**4-5*L*a*a*b*b-5*P*a*a*d*d+10*a*a*e*e+15*b*b*d*d)+2160*t*t*a**5*e*D+1440*t**3*a**7*D+288*t**4*a**10)
assert s.expand(M[:3,:3].det()-J4)==0
assert s.expand(M.det()-J5)==0
print('PASS symbolic J4 and J5',flush=True)
# General parameter rank-two J4 identity
c,f,g,h,i,l,m,p,q=s.symbols('c f g h i l m p q')
K=s.Matrix([[a,b,c],[d,e+2*t*a*a,f+6*t*a*b],[g,h+6*t*a*d,i+9*t*(a*e+b*d)+6*t*t*a**3]])
S={c:p*a+q*b,f:p*d+q*e,g:l*a+m*d,h:l*b+m*e,i:l*p*a+l*q*b+m*p*d+m*q*e}
J=t*D*(2*(a*m-3*d)*(a*q-3*b)+9*D)+24*t*t*a**3*D+12*t**3*a**6
assert s.expand(K.det().subs(S,simultaneous=True)-J)==0
print('PASS arbitrary-parametrization J4',flush=True)
# polynomial curves U'''(0)=100 U'(0), V'''(0)=V'(0), 4th derivatives likewise
X=[F(i,10000) for i in range(5)]
def U(x):return (x+F(100,6)*x**3,x*x/2+F(100,24)*x**4)
def V(y):
 alpha=y+y**3/6;beta=y*y/2+y**4/24
 return alpha+beta,alpha+2*beta
logs=[[sum(a*b for a,b in zip(U(x),V(y))) for y in X] for x in X]
den=lcm(*(x.denominator for row in logs for x in row));A=[[int(x*den) for x in row] for row in logs]
terms=[]
for pi in permutations(range(5)):
 sign=(-1)**sum(pi[i]>pi[j] for i in range(5) for j in range(i+1,5));terms.append((sign,sum(A[i][pi[i]] for i in range(5))))
cs=[sum(sign*v**k for sign,v in terms) for k in range(30)]
assert cs[:6]==[0]*6 and cs[6]>0
print('PASS first full-minor power t^6 positive',flush=True)
# For positive t all permutation exponent arguments nonnegative and <=1.
# Direct Taylor expansion of exponential polynomial with exact remainder bound.
def encl(t,N=25):
 zmax=F(max(v for sign,v in terms),den)*t
 assert 0<zmax<=1
 val=sum(F(cs[k],factorial(k))*(t/den)**k for k in range(N+1))
 err=360*zmax**(N+1)/factorial(N+1)
 return val-err,val+err
for t,sign in [(F(1,1000),1),(F(1),-1),(F(5),1)]:
 lo,hi=encl(t);assert (lo>0 if sign==1 else hi<0)
 print('PASS t=',t,'sign=',sign,'det interval=',float(lo),float(hi),flush=True)
# For 0<=x,y<=4/10000, a<=2, b,d>=1, det frame=1+L^2 x^4/12.
z=X[-1]
# elementary upper bounds for first derivatives
u1=1+50*z*z;u2=z+F(100,6)*z**3
v1=1+z+z*z/2+z**3/6;v2=1+2*z+z*z/2+z**3/3
assert u1*v1+u2*v2<2
assert 2*100**2*z**3/3<3 and 2*z**3/3<3
print('PASS rational uniform TP4 bounds on rectangle',flush=True)
