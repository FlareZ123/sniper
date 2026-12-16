from fractions import Fraction as F
from boundary import h,f,phi,f1
def data(d,b):
 a=F(1,d);R=[1-a-F(1,x) for x in b];c=[1/r for r in R];C=sum(c)
 rs=[r for r in range(3,d) if phi(r)>phi(d)+(1-F(14,d))/C]
 return R,c,C,rs
def cubic_g(d,r,e,s,f):
 R=F(2,3)-F(1,d);T=F(2,3)-F(1,r);V=F(2,3)-F(1,s)
 return R*(1-R)+T*(1-R-T),R+T*(1+e+R*(e/T-f/V))
def kneed(R,c,C,eps):
 diag=R*(1-R-eps)-1/C
 if diag<=0:return None
 return (1-c/C)**2/diag-c+c*c/C
def ktest(R,c,C,cap,eps):
 x=kneed(R,c,C,eps)
 return x is not None and (x<=cap if eps else x<cap)
