# Exact Bernstein test with improved normalized share intervals.
from fractions import Fraction as F
from math import comb
from itertools import product

class Poly:
    def __init__(self,x=0):
        self.c={k:F(v) for k,v in x.items() if v} if isinstance(x,dict) else ({(0,0):F(x)} if x else {})
    def __add__(self,o):
        o=o if isinstance(o,Poly) else Poly(o); d=self.c.copy()
        for k,v in o.c.items():d[k]=d.get(k,0)+v
        return Poly(d)
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.c.items()})
    def __sub__(self,o):return self+(-o)
    def __rsub__(self,o):return -self+o
    def __mul__(self,o):
        o=o if isinstance(o,Poly) else Poly(o);d={}
        for (i,j),a in self.c.items():
            for (k,l),b in o.c.items():d[i+k,j+l]=d.get((i+k,j+l),0)+a*b
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,n):
        r=Poly(1)
        for _ in range(n):r=r*self
        return r
    def __truediv__(self,d):return self*F(1,d)
    def bernstein(self):
        n=max(i for i,j in self.c);m=max(j for i,j in self.c)
        b=[sum(v*F(comb(i,k),comb(n,k))*F(comb(j,l),comb(m,l))
               for (k,l),v in self.c.items() if k<=i and l<=j)
           for i,j in product(range(n+1),range(m+1))]
        return (n,m),b
Z=Poly({(1,0):1});W=Poly({(0,1):1});L=F(2,11);H=F(1,3)
# If both shares are <=2/11, divide by x^2; otherwise use undivided polynomial.
# Test all affine alpha corners; symmetry x>=y.
def check(h,K,U=F(1),verbose=False):
 c=F(4,3);beta=c/h;M=F(1,3)*(U+F(1,2))+beta/2
 mn=None;neg=0;total=0;worst=None
 for reg in range(3):
  if reg==0:x=L*Z;y=x*W;hi1=F(11,8)*x;hi2=F(11,8)*y
  if reg==1:x=L+(H-L)*Z;y=L*W;hi1=F(1,4);hi2=F(11,8)*y
  if reg==2:x=L+(H-L)*Z;y=L+(x-L)*W;hi1=hi2=F(1,4)
  for i,j in product(range(2),repeat=2):
   a=[F(3,4)*x,hi1][i];b=[F(3,4)*y,hi2][j];R=1-a-b;C=F(1,2)-R/3;B=beta*R
   P=K*(x*x+y*y)*(1-x*y)**2-C*(x+y-2*x*y)**2-(M-B)*x*y*(2-x-y)*(1-x*y)+beta*(a*y+b*x)*(1-x*y)**2
   if reg==0:
    assert all(i>=2 for i,j in P.c)
    P=Poly({(i-2,j):a/L**2 for (i,j),a in P.c.items()})
   deg,coef=P.bernstein();total+=len(coef);neg+=sum(v<=0 for v in coef)
   if mn is None or min(coef)<mn:mn=min(coef);worst=(reg,i,j,deg)
 if verbose:print(h,K,U,'min',mn,'nonpositive',neg,'total',total,'worst',worst)
 return neg==0
K={4:F(503,1000),5:F(141,250),6:F(61,100),7:F(129,200),8:F(337,500),9:F(697,1000),10:F(359,500)}
K9={4:F(463,1000),5:F(261,500),6:F(567,1000),7:F(601,1000),8:F(63,100),9:F(653,1000),10:F(673,1000)}
for U,tab in [(F(1),K),(F(16,19),K9)]:
 for h,k in tab.items():assert check(h,k,U,True)
# Harmonic reserve and nontrivial/trivial quotient intercept.
for r in range(4,10):
 t=F(1,2*(r-2));b=(r-2-2*t)/(2*r-2)**2
 assert t-98*b<0 and b>0
 z=min(1-(t-b*(m-2))*F(2+r*m,4) for m in range(1,100) if t-b*(m-2)>0)
 assert 0<=z<=1 and 1-z>=t+2*b
 print('r',r,'reserve zeta',z,'intercept',(t+2*b)/t,'PASS')
rho=F(16651,73260);lam=F(19147,73260);c=F(4,3)
D={}
for h in (6,7):
 beta=c/h;M=F(1,2)+beta/2;delta=1+beta-K[h]*F(25,24);ac=-delta;ic=-M+1+lam+F(1,20)+F(1,48)
 for r in range(4,h):
  t=F(1,2*(r-2));b=(r-2-2*t)/(2*r-2)**2;ac+=c/(r*(r+1)*t);ic-=c*(t+2*b)/(r*(r+1)*t)
 D[h]=(beta-rho,ac,ic)
a,b=D[6],D[7];wt=b[1]/(b[1]-a[1]);s=wt*a[0]+(1-wt)*b[0];i=wt*a[2]+(1-wt)*b[2]
assert wt==F(5417,6495) and 0<wt<1 and wt*a[1]+(1-wt)*b[1]==0
assert s==-F(983353,95164740) and i==F(1065326567,1903294800) and 55*s+i==-F(147403,17146800)<0
print('all q>=55 blend',wt,'slope',s,'intercept',i,'q55',55*s+i,'PASS')
