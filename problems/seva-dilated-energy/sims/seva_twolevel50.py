import sympy as sp
from itertools import combinations
from math import comb
import sys
x,h=sp.symbols('x h', real=True)

def intervals(m):
 T=[sp.S(0),x/m,sp.Rational(1,m),(x-1)/(2*m),(x+1)/(2*m),x,sp.S(1),(x-1)/2,(x+1)/2]
 cuts={sp.S(1)}
 for u,v in combinations(T,2):
  z=sp.solve(u-v,x)
  if z and z[0]>1:cuts.add(z[0])
 cuts=sorted(cuts)
 assert cuts=={3:list(map(sp.Rational,[1,'5/3',2,3,5,7])),4:list(map(sp.Rational,[1,'3/2','5/3',2,3,4,7,9]))}[m]
 for i,L in enumerate(cuts):
  R=cuts[i+1] if i+1<len(cuts) else None
  mid=(L+R)/2 if R is not None else L+1
  ts=sorted(T,key=lambda t:t.subs(x,mid))
  yield L,R,mid,ts

def pieces(m,mid,ts):
 def pos(z):return z if z.subs(x,mid)>0 else sp.S(0)
 def pick(z,w):return z if z.subs(x,mid)<w.subs(x,mid) else w
 def f(t):return pos(x-t)+h*pos(1-t)
 def g(t):return pos(pick(x-t,t+1)-pos(t-1))+h*pos(1-t)
 fm=[f(m*t) for t in ts];gm=[g(m*t) for t in ts]
 fs=[f(t) for t in ts];gs=[g(t) for t in ts]
 def dot(a,b):
  return sp.expand(sum((ts[i+1]-ts[i])*(2*a[i]*b[i]+a[i]*b[i+1]+a[i+1]*b[i]+2*a[i+1]*b[i+1])/6 for i in range(len(ts)-1)))
 return dot(fm,fs),dot(fm,gs),dot(gm,gs)

def coeffs(poly,L,R,H,K):
 y,z=sp.symbols('y z')
 px=L+y if R is None else L+(R-L)*y
 ph=H+z if K is None else H+(K-H)*z
 p=sp.Poly(sp.expand(poly.subs({x:px,h:ph})),y,z)
 a,b=max(p.degree(y),0),max(p.degree(z),0)
 v=[]
 for i in range(a+1):
  for j in range(b+1):
   s=sp.S(0)
   for k in range(i+1) if R is not None else [i]:
    for l in range(j+1) if K is not None else [j]:
     s+=p.coeff_monomial(y**k*z**l)*(sp.Rational(comb(i,k),comb(a,k)) if R is not None else 1)*(sp.Rational(comb(j,l),comb(b,l)) if K is not None else 1)
   v.append(s)
 return v

def cert(m):
 assert m in (3,4)
 c=sp.Rational(3*m-1,3*m*m);mins=[]
 for L,R,mid,ts in intervals(m):
  a,b,d=pieces(m,mid,ts)
  for H,K,r1,r2 in [(sp.S(0),sp.S(m-1),h,0),(sp.S(m-1),None,m-1,h-m+1)]:
   gap=sp.factor(c*(x+h)**3-2*(a+r1*b+r2*d))
   v=coeffs(gap,L,R,H,K)
   assert min(v)>=0,(m,L,R,H,K,gap,min(v))
   if K is None:mins.append(min(v))
   else:assert min(v)==0
   print(m,'x',L,R,'h',H,K,'min',min(v),'gap',gap)
 assert mins=={3:list(map(sp.Rational,[0,'14/81','17/54','22/27','58/27',0])),4:list(map(sp.Rational,[0,'35/384','5/36','23/96','7/12','95/96','31/12',0]))}[m]
 print('PASS',m,2*len(mins),'rectangles')
if __name__=='__main__':cert(int(sys.argv[1]))
