#!/usr/bin/env python3
"""Exact Fourier-orbit certificates for the rank-two residuals of mixed_adapt11.
Optional NumPy uses signed int64 only for bounded sorting; all final bounds are
arbitrary-precision integers. No floating-point decisions.
"""
import mixed_adapt11 as A
from math import isqrt
from fractions import Fraction
from functools import lru_cache
from collections import Counter, defaultdict
try: import numpy as np
except ImportError: np=None
Q=10**6; U=10**24

def wcrit(p,u,m):
 N=2**u;M=N*p*p;n=m-u;L=A.cs(4*(p-1))-1
 best=n*L//4+1
 for b in range(max(2,min(p,A.cd(p*A.F(m),M))),p+1):
  g=b-1
  if not A.partial_ok(p,u,2,M,m,m,L,b,0):continue
  a,c=0,m-1
  while a<c:
   mid=(a+c+1)//2
   if A.partial_ok(p,u,2,M,m,m,L,b,mid):a=mid
   else:c=mid-1
  B=a
  if B<2:continue
  if 2*g<=B:best=min(best,g);continue
  if B>L:best=min(best,max(g,A.cd(g*n,B-L)))
  disc=((B-1)**2-4*g)*n*n
  if disc>=0:
   W=max(g,A.cd((B-1)*n-isqrt(disc),2))
   if W*W-(B-1)*n*W+g*n*n<=0:best=min(best,W)
 return best

@lru_cache(None)
def costs(q):
 c=[]
 for r in range(q):
  j=min(r,q-r);z2=Fraction(493*j*j,50*q*q)
  f=z2+z2*z2/6+2*z2**3/45+17*z2**4/1260+62*z2**5/14175
  c.append(int(f*Q))
 return tuple(c)

def dual(cost,labels,n,L,W):
 # cost gives one cell type per entry; each has labels actual cells.
 # Any penalty beta>=0 supplies a certified dual bound. Search beta by
 # the monotone slope; the validity does not require attaining the maximum.
 assert n<=len(cost)*labels*L
 if np is not None:
  cc=np.repeat(np.array(cost,dtype=np.int64),L)
  ww=np.tile(np.array([k//2 for k in range(1,L+1)],dtype=np.int64),len(cost))
  # Sort encoded (marginal, increment) lexicographically, no float.
  base=L+1; take,rest=divmod(n,labels)
  assert (max(cost)+(max(cost)*2+1)*L)*base+L < 2**62
  assert n*(max(cost)+(max(cost)*2+1)*L)<2**62
  def val(beta):
   zz=(cc+beta*ww)*base+ww
   zz.sort();a=zz[:take]
   total=int((a//base).sum())*labels;w=int((a%base).sum())*labels
   if rest:
    x=int(zz[take]);total+=rest*(x//base);w+=rest*(x%base)
   return total-beta*W,w
 else:
  def val(beta):
   arr=sorted((c+beta*(k//2),k//2) for c in cost for k in range(1,L+1))
   total=w=0;left=n
   for x,y in arr:
    t=min(left,labels);total+=t*x;w+=t*y;left-=t
    if not left:break
   return total-beta*W,w
 lo,hi=0,max(cost)*2+1;best=0
 while lo<=hi:
  b=(lo+hi)//2;v,w=val(b);best=max(best,v)
  if w>W:lo=b+1
  else:hi=b-1
 return best

@lru_cache(None)
def eup(num,den):
 # e^(-num/den) <= U^-1 times return value. Positive Taylor upper
 # polynomial at 2^-16 scale, then exact upward-rounded repeated squaring.
 assert num>=0 and den>0
 num=min(num,64*den);d=den*(1<<16)
 v=A.cd(U*(2*d*d-2*num*d+num*num),2*d*d)
 for _ in range(16):v=A.cd(v*v,U)
 return min(U,v)

def single_orbit(p,u,m,q,W,paired=True):
 N=2**u;n=m-u;L=A.cs(4*(p-1))-1;c=costs(q)
 ts=[t for t in range(1,q//2+1) if t%p and (q==p or t%2)]
 lb=dual(c,N*p//q,n,L,W)
 if not paired:return lb,(p-1)*eup(lb,2*Q),(p-1)*eup(lb,Q)
 ps=[max(2*lb,dual(tuple(c[r]+c[r*t%q] for r in range(q)),N*p//q,n,L,W)) for t in ts]
 xs=[2*lb]+[x for x in ps if x>=2*lb]
 return lb,max(2*sum(eup(max(x,2*P-x),4*Q) for P in ps) for x in xs),max(2*sum(eup(max(x,2*P-x),2*Q) for P in ps) for x in xs)

def joint_orbit(p,u,m,W,lb0,lb1):
 N=2**u;n=m-u;L=A.cs(4*(p-1))-1;c=costs(2*p)
 # Fix the binary character of a minimum-cost lift. For every odd unit t,
 # any competing binary character has one of the parity pattern types below.
 def pair(t,kind):
  if kind=='00':patterns=((0,0),)
  elif kind=='01':patterns=((0,0),(0,1))
  elif kind=='10':patterns=((0,0),(1,0))
  elif kind=='11':patterns=((0,0),(1,1))
  else:patterns=((0,0),(0,1),(1,0),(1,1))
  arr=tuple(c[(2*a+p*b)% (2*p)]+c[(2*t*a+p*d)%(2*p)] for a in range(p) for b,d in patterns)
  return dual(arr,N//len(patterns),n,L,W)
 bounds=[]
 for base,lb in [(0,lb0),(1,lb1)]:
  ps=[]
  for t in range(1,(p-1)//2+1):
   types=('00','01') if base==0 else (('10','11','12') if u>=2 else ('10','11'))
   other={'00':lb0,'01':lb1,'10':lb0,'11':lb1,'12':lb1}
   # C_min of all competing lifts at this odd unit obeys every applicable lower bound.
   ps.append(min(max(lb+other[k],pair(t,k)) for k in types))
  low=max(lb0 if base==0 else lb1,min(lb0,lb1))
  # x is the minimum over all binary lifts and all unit multiples; x>=low.
  xs=[2*low]+[P for P in ps if P>=2*low]
  # If P/2<low, its breakpoint does not enter the feasible ray.
  ma=max(2*sum(eup(max(x,2*P-x),4*Q) for P in ps) for x in xs)
  ms=max(2*sum(eup(max(x,2*P-x),2*Q) for P in ps) for x in xs)
  bounds.append((ma,ms))
 # Distinct binary lifts at the same odd phase have product of absolute
 # Fourier magnitudes <=2^-k, where k>=2m/7. At most one exceeds 2^-k/2.
 k=A.cd(2*m,7)
 return max(x[0] for x in bounds)+(p-1)*(N-1)*A.cd(U,1<<(k//2)),max(x[1] for x in bounds)+(p-1)*(N-1)*A.cd(U,1<<k)

def exclude(p,u,m):
 N=2**u;M=N*p*p;W=wcrit(p,u,m)-1;D=min(M-1,A.F(m)-1)
 a=single_orbit(p,u,m,p,W,False);b=single_orbit(p,u,m,2*p,W,False)
 def okay(x,y):return (p+1)*x<U or (p+1)*y*D<(M-D)*U
 if okay(a[1]+(N-1)*b[1],a[2]+(N-1)*b[2]):return 'individual'
 aa=single_orbit(p,u,m,p,W);bb=single_orbit(p,u,m,2*p,W)
 if okay(aa[1]+(N-1)*bb[1],aa[2]+(N-1)*bb[2]):return 'unit_orbit'
 x,y=joint_orbit(p,u,m,W,a[0],b[0])
 if okay(x,y):return 'joint_binary_orbit'
 return None

def candidates():
 # Cover all residual singleton rows; reconstruct from original exact interval sieve.
 _,fail=A.check()
 for p,rows in fail.items():
  for u,d,a,b,k in rows:
   N=2**u;M=N*p**d;L=A.logup(M)
   actual=[m for m in range(a,b+1) if A.cert(p,N,d,u,M,m,m,L) is None]
   assert len(actual)==k and d==2
   for m in actual:yield p,u,m

def check():
 ct=Counter();bad=defaultdict(list)
 for p,u,m in candidates():
  typ=exclude(p,u,m);ct[typ or 'unresolved']+=1
  if not typ:bad[p].append((u,m))
 print('orbit_counts',dict(ct),'remaining',dict(bad),flush=True)
 return ct,bad
if __name__=='__main__':
 ct,bad=check()
 assert ct==Counter(individual=335,unit_orbit=82,joint_binary_orbit=27,unresolved=15)
 assert dict(bad)=={37:[(1,m) for m in range(73,81)],41:[(1,m) for m in range(81,86)],43:[(1,85),(1,86)]}
 print('PASS p>=47, 15 residual singleton rows')
