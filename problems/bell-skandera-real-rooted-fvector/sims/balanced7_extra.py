"""Additional exact auxiliary inequalities and stronger trace chord; Agent 7.
Requires balanced7.py. Run: python balanced7_extra.py DEGREE RANK
"""
from math import comb
from functools import lru_cache
import sys
import balanced7 as base
Q=((1,-1),(1,-2),(1,-3),(1,-3,1),(1,-4,2),(1,-5,5),(1,-5,6,-1),(1,-6,9,-3),(1,-7,14,-8,1))
# (t, power, denominator C, exponent H, power of two K, resultant exponents)
CERTS=(
 (4,100,20,1835,39,(34,14,0,10,4,0,6,0,0)),
 (8,200,40,7917,194,(86,34,4,26,6,2,8,4,0)),
 (4,200,40,6748,103,(66,28,4,20,4,2,6,4,0)),
 (12,200,40,8447,258,(96,36,2,30,8,2,8,4,0)),
)

def cert(z):
 t,M,C,H,K,E=z;D=M+sum(e*(len(p)-1) for p,e in zip(Q,E))
 assert all(e>=0 and e%2==0 for e in E)
 assert D*C <= (H-D)*24
 assert (1+t)**M*24**D*C**H <= (1<<K)*(C+24)**H
 for p,e in zip(Q,E):
  if not e:continue
  m=len(p)-1
  c=[sum(p[m-j]*comb(j,r)*24**(j-r) for j in range(r,m+1)) for r in range(m+1)]
  assert all(0<=a<=comb(m,r)*24**(m-r) for r,a in enumerate(c))
 todo=[(0,24,1)];n=0;depth=0
 while todo:
  L,U,N=todo.pop();x=(N+t*U)**M
  for p,e in zip(Q,E):
   if e:x*=base.abs_upper(p,L,U,N)**e
  if x*(C*N)**H <= (1<<K)*(C*N+L)**H*N**D:n+=1;depth=max(depth,N);continue
  assert N<2**28,(z,L,U,N)
  mid=L+U;todo.extend(((2*L,mid,2*N),(mid,2*U,2*N)))
 print('AUX CERT',t,M,C,H,K,n,depth,flush=True)

@lru_cache(maxsize=30000)
def coeff_lower(d,i,a,b,S):
 B,C=comb(d,i),comb(d,i+1);out=[1,S]
 for j in range(2,d+1):
  Bj=comb(d,j)
  if j<=i:
   # chord between normalized coefficients A1=S/d and Ai=a/B
   v=base.nthceil(Bj**(i-1)*S**(i-j)*a**(j-1),d**(i-j)*B**(j-1),i-1)
   v=max(v,base.nthceil(Bj**i*a**j,B**j,i))
  elif j==i+1:v=b
  else:
   k=d-i-1;l=d-j;v=base.nthceil(Bj**k*b**l,C**l,k)
  out.append(v)
 return tuple(out)

@lru_cache(maxsize=10000)
def rhs(d,S,C,H,K):return (1<<(K*d))*(C*d+S)**(H*d),(C*d)**(H*d)

def aux(d,i,a,bb,S):
 b=-(-bb.numerator//bb.denominator)
 if base.lower_eval(d,i,a,b,S)>base.eval_cap(d,S):return True
 v=coeff_lower(d,i,a,b,S)
 for t,M,C,H,K,E in CERTS:
  value=sum(c*t**j for j,c in enumerate(v))
  num,den=rhs(d,S,C,H,K)
  if value**M*den>num:return True
 return False

if __name__=='__main__':
 if len(sys.argv)==2 and sys.argv[1]=='cert':
  for z in CERTS:cert(z)
 else:
  base.aux_exclude=aux
  d=int(sys.argv[1]);i=int(sys.argv[2]);bad,_=base.scan(d,i);sys.exit(bool(bad))
