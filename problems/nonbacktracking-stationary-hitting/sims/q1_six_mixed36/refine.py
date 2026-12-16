from fractions import Fraction as F
from count import h, f, phi
from collections import Counter
from functools import lru_cache
from gate import run
from short import canonical,short_gate

def data(d,b):
 a=F(1,d);R=[1-a-F(1,x) for x in b];c=[1/r for r in R];C=sum(c)
 rs=[r for r in range(3,d) if phi(r)>phi(d)+(1-F(12,d))/C]
 return R,c,C,rs

def cubic_g(d,r,e,s,f):
 R=F(2,3)-F(1,d);T=F(2,3)-F(1,r);V=F(2,3)-F(1,s)
 return R*(1-R)+T*(1-R-T), R+T*(1+e+R*(e/T-f/V))

@lru_cache(None)
def f1(b,r):
 c=h(b,r)
 return c-c*c/(c+(r-1)*h(r,3))

def kneed(R,c,C,eps):
 diag=R*(1-R-eps)-1/C
 if diag<=0:return None
 return (1-c/C)**2/diag-c+c*c/C

def ktest(R,c,C,cap,eps):
 x=kneed(R,c,C,eps)
 return x is not None and (x<=cap if eps else x<cap)

def refine(d,b,w,l,M):
 R,c,C,rs=data(d,b)
 cap=[sum(w[i][j]*h(b[i],b[j]) for j in range(6) if w[i][j])+(b[i]-1-sum(w[i]))*max(f1(b[i],r) for r in rs) for i in range(6)]
 if not all(ktest(R[i],c[i],C,cap[i],F(0)) for i in range(6)):return False
 if M is not None and not any(all(ktest(R[i],c[i],C,cap[i],F(1,m)) for i in range(6)) for m in M):return False
 return True

def sat344(d,b):
 R,c,C,rs=data(d,b);i=next(i for i,x in enumerate(b) if x==3);j=next(i for i,x in enumerate(b) if x==4)
 out=[]
 for e in (1,2):
  for s in rs:
   for f0 in (1,2) if s==3 else (1,):
    g0,g1=cubic_g(d,3,e,s,f0)
    H=2*h(3,3)+h(3,4)
    q0=(2+2*h(3,3)*R[i]*(1-R[i])+h(3,4)*R[j]*(1-R[j])-2*F(2,3)-F(7,12))/H
    q1=(2*(h(3,3)*R[i]-e)+h(3,4)*R[j]-1)/H
    if g1==q1:
     assert g0!=q0;continue
    eps=(g0-q0)/(g1-q1)
    if eps<=0:continue
    m=1/eps;mu=m/d
    if m.denominator!=1 or (6*mu).denominator!=1 or 12*mu<sum(b)+6:continue
    cap=3*max(f1(4,r) for r in rs)
    if ktest(R[j],c[j],C,cap,eps):out.append((e,s,f0,int(m)))
 return out

def independent_high(d,b):
 R,c,C,rs=data(d,b);i=next(i for i,x in enumerate(b) if x==4)
 if sat344(d,b):return True
 hc=h(4,3);den=hc+3+2
 if b.count(4)>=2 or any(x>4 for x in b):den=max(den,2*hc+3)
 cap3=hc-hc*hc/den
 cap=max(cap3,max(f1(4,r) for r in rs if r!=3))
 return ktest(R[i],c[i],C,3*cap,F(0))

def reduced(d,res):
 rem=[x for x in res if refine(d,*x)]
 rem2=[x for x in rem if not (d>=14 and not any(map(sum,x[1])) and 4 in x[0] and 3 in x[0] and not independent_high(d,x[0]))]
 print('refined',d,len(res),len(rem),len(rem2),Counter(x[0] for x in rem2),flush=True)
 return rem2

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:] or ['12','13','14','15','16']):
  res=[x for x in run(d) if canonical(*x[:3]) and short_gate(d,*x)]
  rem=reduced(d,res)
  if d>=14:assert not rem
