import sympy as s
from math import comb
z=s.symbols('z');R=s.Rational
L5=1/(1+2*z);U4=1/(1+z*L5);L3=1/(1+2*z*U4);U2=1/(1+2*z*L3);L1=s.cancel(1/(1+2*z*U2))
K=1+6*z+3*z*z;bt=(1+z)/(1+3*z);u=(1+z)/(1+5*z+2*z*z)
ht=s.cancel(1+2*z*s.diff(bt,z)/bt);hd=s.cancel(1+z*s.diff(u,z)/u)
U1=s.cancel((bt+u/bt)/2);U2n=s.cancel((U1+u/U1)/2);l=s.cancel(u/U2n)
# exact rational lower bound for derivative after replacing sqrt(u) only in
# the increasing numerator/denominator ratio, not the subtracted terms.
def lower(t,a):
 b=t-a;S=(3-t)*L1+a*bt+b*l;N=(3-t)*L1+a*bt*(1+ht)+b*l*(1+hd)
 return s.cancel(N/(2*(1+z*S))-a*ht*bt**2/(2*(1+z*bt**2))-b*hd*u/(2*(1+z*u))-(6+6*z)/(4*K))

def coeff(f):
 p,q=map(lambda x:s.Poly(x,z),s.fraction(s.cancel(f)));N=max(p.degree(),q.degree());assert all(c.is_Integer for c in p.all_coeffs()+q.all_coeffs());p=[int(p.nth(i))for i in range(N+1)];q=[int(q.nth(i))for i in range(N+1)]
 if q[0]<0:p=[-x for x in p];q=[-x for x in q]
 assert q[0]>0
 return p,q,N

def transform(p,N,D,a,b):
 # P_D(x)=D^N p(x/D). Shift by a; then y=(b-a)t/(1+t).
 # Horner shift avoids symbolic expansion.
 v=[]
 for j in range(N,-1,-1):
  new=[0]*(len(v)+1)
  for i,x in enumerate(v):new[i]+=a*x;new[i+1]+=x
  new[0]+=p[j]*D**(N-j);v=new
 return [sum(v[j]*(b-a)**j*comb(N-j,i-j) for j in range(i+1)) for i in range(N+1)]

def pos(p,q,N,D,a,b):
 P=transform(p,N,D,a,b);Q=transform(q,N,D,a,b);assert min(Q)>0
 return min(P)>=0

def lower_scaled(p,q,N,D,a,b,scale):
 P=transform(p,N,D,a,b);Q=transform(q,N,D,a,b);assert min(Q)>0
 return min(x*scale//y for x,y in zip(P,Q))

for t in range(4):
 for a in range(t+1):
  print('type',t,a,flush=True)
  p,q,N=coeff(lower(t,a));print(' degree',N,'positive 0..3/5',pos(p,q,N,5,0,3),flush=True);assert pos(p,q,N,5,0,3)
  D=100;scale=10**9;integral=0;minend=None;start=None;end=None
  for i in range(D):
   lb=lower_scaled(p,q,N,D,i,i+1,scale);integral+=lb
   if i+1==60:start=integral
   if i+1>=60:minend=integral if minend is None else min(minend,integral)
  # integral is lower bound numerator with denominator scale*D
  threshold=a*7*scale*D//5000
  assert minend>=threshold
  print(' start lower',start,'end lower',integral,'min endpoint lower',minend,'threshold',threshold,'denom',scale*D,flush=True)
print('PASS',flush=True)
