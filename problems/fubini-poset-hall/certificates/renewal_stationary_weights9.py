from fractions import Fraction as F
from math import factorial
import sys
h=int(sys.argv[1]);M=10**35;Q=10**60
L=2*sum(F(1,3**(2*k+1)*(2*k+1)) for k in range(80));H=L+F(2,3**161*161)*F(9,8)
a=(L*Q).__floor__();b=(H*Q).__ceil__();assert b==a+1
lo=F(a,Q);hi=F(b,Q);loP=[lo**j for j in range(h+3)];hiP=[hi**j for j in range(h+3)]
def mul(x,y):
 c=[F(0)]*(len(x)+len(y)-1)
 for i,u in enumerate(x):
  for j,v in enumerate(y):c[i+j]+=u*v
 return c
def add(*ps):
 c=[F(0)]*max(map(len,ps))
 for p in ps:
  for j,x in enumerate(p):c[j]+=x
 return c
def neg(p):return [-x for x in p]
T=[[F(1)]+[-F(1,factorial(t)) for t in range(1,l+1)] for l in range(h)]
Tp=[add([F(0)],*[([F(0)]*(t-1)+[-F(t,factorial(t)),F(2,factorial(t))]) for t in range(1,l+1)]) for l in range(h)]
def emit(p):return (M*sum(x*(hiP[j] if x>0 else loP[j]) for j,x in enumerate(p))).__ceil__()
print(h,M)
print(emit(add(mul([1,-1],add(*T)),neg(mul([0,1],add(*Tp))))))
for a in range(1,h+1):
 for b in range(a,h+1):
  g=b-a;P=mul(T[a-1],T[h-b]);Pp=add(mul(Tp[a-1],T[h-b]),mul(T[a-1],Tp[h-b]))
  for j in range(1,g+2):
   coeff=[F(0)]*g+[g-1,3-2*j]
   v=add(mul(P,coeff),[F(0)]*(g+1)+Pp)
   print(a,b,j,emit(v))
