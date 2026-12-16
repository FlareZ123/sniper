"""Pure-a marker admissibility from a pure-a SP mask (A26 symmetry lemma).
Exact additional all-bias Kraft rows for the augmented UD code.
"""
from pressure import *
@lru_cache(None)
def minaxis(mask,d=5):
 for k in range(d+1,2*d+1):
  if all(k-i>d or bool(mask>>(i-1)&1)==bool(mask>>(k-i-1)&1) for i in range(1,d+1)):return k
 return 2*d+1
AX=[Q(n,100) for n in (50,55,60,62,64,65,66,67,68,69,70,72,74,76,78,80,82,85,90)]+[Q(2,3)]

def axis_rows(F,V,mask,reverse=None):
 k=minaxis(mask)
 if reverse is not None:k=min(k,minaxis(reverse))
 fs=list(map(typ,F));vt=list(map(typ,V));B=max([1]+[t[1] for t in fs]+[t[1] for t in vt]);scale=10**8;rows=[]
 for x in AX:
  a,b=x.numerator,x.denominator;den=b**max(k,5+B);n=max(k,5+B)
  def mass(t):i,j=t[:2];return a**i*(b-a)**j*b**(n-i-j)
  rhs=den-a**k*b**(n-k)-sum(mass(t) for t in fs)
  rows.append(({i:scale*mass(t)//den for i,t in enumerate(vt)},-(-scale*rhs//den)))
 return rows,k
