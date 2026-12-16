"""Independent plethystic closed-character computation for braid inverse Z.
Uses weighted log(A^-1) coefficients and external-root forest expansion,
not the invariant partition lattice recursion in graphic_complete_equiv.
"""
from fractions import Fraction
from functools import lru_cache
from math import factorial
from graphic_complete_equiv import Y,group_options
from equivariant_uniform_verify import partitions

@lru_cache(None)
def mobius(n):
 return 1 if n==1 else -sum(mobius(d) for d in range(1,n) if n%d==0)

@lru_cache(None)
def logcoeff(typ):
 d=min(typ)
 if any(k%d for k in typ):return Fraction(0)
 a=typ.count(d);j=a//2
 if a%2 and d%2:return Fraction(0)
 c=Fraction(a**max(j-1,0),2**j*factorial(j)*(a if j==0 else 1))
 if a%2:c=-c
 rem=tuple(k//d for k in typ if k!=d)
 return d**(len(typ)-1)*factorial(a)*c*forest(a,rem)

@lru_cache(None)
def forest(f,typ):
 if not typ:return Fraction(1)
 out=sum(m*f*logcoeff(sel)*forest(f,rem) for sel,rem,m in group_options(typ))
 assert abs(out)<=f*(f+sum(typ))**(len(typ)-1)
 return out

@lru_cache(None)
def char(typ,i):
 n=sum(typ);assert 0<=i<=(n-1)//2
 f=typ.count(1)
 if f:
  m=n-f
  if m%2 or i<m//2:return Fraction(0)
  u=i-m//2;rest=tuple(k for k in typ if k>1)
  return factorial(f-1)*forest(f,rest)*Fraction(f**u,2**u*factorial(u))
 d=min(typ)
 if i%d or any(k%d for k in typ):return Fraction(0)
 return mobius(d)*d**(len(typ)-1)*char(tuple(k//d for k in typ),i//d)

if __name__=='__main__':
 import sys
 N=int(sys.argv[1]) if len(sys.argv)>1 else 18;cnt=0
 for n in range(1,N+1):
  for typ in partitions(n):
   y=Y(typ);sgn=(-1)**(n-len(typ))
   for i in range((n-1)//2+1):
    z=char(typ,i);assert z==sgn*y[i],(n,typ,i,z,y[i]);cnt+=1
  print(n,cnt,flush=True)
 print('PASS',cnt,'exact closed-character checks')
