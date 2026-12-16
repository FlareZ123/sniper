"""Generate rational root-bracket proposals for the exact C++ checker.
Requires Python 3, NumPy, SciPy. Floating-point roots only propose endpoints;
all root inequalities and Bessel signs are independently certified in C++.
"""
import numpy as np
from scipy.linalg import eigh_tridiagonal
from scipy.special import jv
from scipy.optimize import brentq
from functools import lru_cache
from fractions import Fraction as F
import sys
ZS=1000000
KB=16
# Rational c bands covering [1/3,2], or optional custom list of endpoints.
DEFAULT=['3/10','3001/10000','1501/5000','751/2500','301/1000','151/500','303/1000','61/200','31/100','63/200','8/25','13/40','1/3','17/50','7/20','9/25','3/8','2/5','9/20','1/2','3/5','3/4','1','5/4','3/2','2']
@lru_cache(None)
def roots(N,c):
 c=float(c);j=np.arange(N,dtype=float)
 diag=2*j+c;off=np.sqrt(j[1:]*(j[1:]-1+c))
 t=eigh_tridiagonal(diag,off,eigvals_only=True,lapack_driver='sterf')
 return np.sqrt((4*N+2*c)*t)
@lru_cache(None)
def bessel(c):
 a=float(c)-1;out=[]
 for i in range(1,KB+1):
  if c==F(1,2):z=(i-.5)*np.pi
  elif c==F(3,2):z=i*np.pi
  else:
   if c<F(1,2):lo=max(1e-8,(i-1.5)*np.pi);hi=(i-.5)*np.pi
   elif c<F(3,2):lo=(i-.5)*np.pi;hi=i*np.pi
   else:lo=i*np.pi;hi=(i+.5)*np.pi
   z=brentq(lambda x:jv(a,x),lo,hi,xtol=1e-12)
  out.append((int(np.floor(z*ZS))-1,int(np.ceil(z*ZS))+1))
 return out

def groups():
 N=1
 while N<512:
  hi=min(511,N+max(1,N//10)-1) if N>=41 else N
  yield N,hi
  N=hi+1
 yield 512,0

def main():
 cs=list(map(F,sys.argv[1:] or DEFAULT))
 assert len(cs)>=2 and all(a<b for a,b in zip(cs,cs[1:]))
 gs=list(groups());print(len(cs)-1)
 for c0,c1 in zip(cs,cs[1:]):
  print(c0.numerator,c0.denominator,c1.numerator,c1.denominator,len(gs))
  bs=bessel(c0)
  for lo,hi in gs:
   k=min(lo,256);zshi=roots(lo,c1)[:k]
   if hi:zslo=roots(hi,c0)[:k]
   else:zslo=None
   print(lo,hi,k)
   if not hi:
    for a,b in bs:print(a,b)
   for i,h in enumerate(zshi,1):
    if hi:a=int(np.floor(zslo[i-1]*ZS))-1
    elif i<=KB:a=bs[i-1][0]
    else:a=bs[-1][0]+(i-KB)*3140000-10000
    b=int(np.ceil(h*ZS))+1
    assert 0<a<=b
    print(a,b)
if __name__=='__main__':main()
