import sympy as s
from math import comb
z=s.symbols('z');R=s.Rational
At=1+3*z;Ad=1+5*z+2*z*z;C=1+z;K=1+6*z+3*z*z;bt=C/At;bd2=C/Ad
p=s.cancel(z*bt**2/(1+z*bt**2));g=s.cancel(1-z*(bd2-bt**2)**2/(4*bt**2*(1+z*bt**2)*(1+z*bd2)))
r=[1,1,s.cancel(1/(At*bt**2)),s.cancel(1/(At*bt**3))];a=s.cancel(z*bt/(1+z*(bt+2)))
B4=s.cancel(At**4*(1+z*bt**2)**6*g**6/K**3);base=s.cancel((1-1/B4)/4)

def trans(p,lo,hi):
 # (1+t)^n p((lo+hi*t)/(1+t)), check coefficients.
 # first shift p(lo+y), then y=(hi-lo)t/(1+t)
 p=s.Poly(p,z);n=p.degree();l=s.Poly(p.as_expr().subs(z,z+lo),z).all_coeffs()[::-1]
 return [sum(l[j]*(hi-lo)**j*comb(n-j,i-j) for j in range(i+1)) for i in range(n+1)]
def positive(p,lo,hi,depth=0):
 cs=trans(p,lo,hi)
 if all(c>=0 for c in cs):return 1,depth
 if depth>=12:raise ValueError(('failed',lo,hi,min(cs)))
 mid=(lo+hi)/2;x,dx=positive(p,lo,mid,depth+1);y,dy=positive(p,mid,hi,depth+1);return x+y,max(dx,dy)
for i in range(4):
 corr=0
 for k in range(i+1):
  f=s.cancel(sum(comb(3-i,j)*p**j*(1-p)**(3-i-j)*r[k+j] for j in range(4-i)))
  corr+=comb(i,k)*a**k*(1-a)**(i-k)*2*(f-1)/(f+1)
 print('s',i,'cancel',flush=True)
 B=s.cancel(base+corr)
 cases=[(B,R(0),R(1))] if i==0 else [(B,R(0),R(3,5)),(B+i*R(7,5000),R(3,5),R(1))]
 for f,lo,hi in cases:
  num,den=s.fraction(s.cancel(f));num=s.Poly(num,z);den=s.Poly(den,z)
  if den.eval(1)<0:num=-num;den=-den
  assert den.eval(0)>0;assert min(trans(den,lo,hi))>0
  print(' degrees',num.degree(),den.degree(),'den positive',positive(den,lo,hi),'num positive',positive(num,lo,hi),flush=True)
