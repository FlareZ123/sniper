"""Exact inverse-Z characters of complete-graph graphic matroids.

Group element specified by cycle partition of the vertices. Fixed partition
lattices are evaluated recursively by component-orbit decomposition.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb,gcd,factorial
from fractions import Fraction
from equivariant_uniform_verify import partitions,character,class_size

def mul(A,B):
 C=[0]*(len(A)+len(B)-1)
 for i,a in enumerate(A):
  for j,b in enumerate(B): C[i+j]+=a*b
 return tuple(C)

def group_options(typ):
 c=Counter(typ); keys=list(c); a=keys[0];c[a]-=1
 for nums in product(*(range(c[k]+1) for k in keys)):
  mult=1;sel=[];rem=[]
  for k,j in zip(keys,nums):
   mult*=comb(c[k],j);sel.extend([k]*(j+(k==a)));rem.extend([k]*(c[k]-j))
  yield tuple(sel),tuple(rem),mult

@lru_cache(None)
def weight(typ):
 """Contribution of one orbit of blocks, summed over all orbit lengths."""
 n=sum(typ);g=0
 for k in typ:g=gcd(g,k)
 out=[0]*n
 for l in range(1,g+1):
  if g%l:continue
  y=Y(tuple(k//l for k in typ));r=n//l-1
  m=(-1)**(l+(l-1)*r)*l**(len(typ)-1)
  for i,a in enumerate(y):out[l*i]+=m*a
 return tuple(out)

@lru_cache(None)
def allpart(typ):
 if not typ:return (1,)
 n=sum(typ);out=[0]*n
 for sel,rem,m in group_options(typ):
  P=mul(weight(sel),allpart(rem))
  for i,a in enumerate(P):out[i]+=m*a
 return tuple(out)

@lru_cache(None)
def Y(typ):
 n=sum(typ);r=n-1
 if n==1:return (1,)
 h=r//2;out=[0]*(h+1)
 for sel,rem,m in group_options(typ):
  if rem:
   P=mul(weight(sel),allpart(rem))
   for i,a in enumerate(P[:h+1]):out[i]+=m*a
  else:
   # full group, orbit length one excluded (top flat)
   g=0
   for k in sel:g=gcd(g,k)
   for l in range(2,g+1):
    if g%l:continue
    y=Y(tuple(k//l for k in sel));rb=n//l-1
    f=(-1)**(l+(l-1)*rb)*l**(len(sel)-1)
    for i,a in enumerate(y):
     if l*i<=h:out[l*i]+=f*a
 return tuple(out+out[:(r-1)//2+1][::-1])

def test_small(N):
 # Independent direct fixed-lattice calculation. Graphic matroid of K_n
 # is the binary column matroid with columns e_i+e_j.
 from equiv_fixed import fixed_Y
 from itertools import combinations
 def flats_from_partitions(n,es):
  def setparts(k):
   if k==0:yield ();return
   for blocks in setparts(k-1):
    yield blocks+((k-1,),)
    for j in range(len(blocks)):
     yield blocks[:j]+(blocks[j]+(k-1,),)+blocks[j+1:]
  for blocks in setparts(n):
   block={v:j for j,B in enumerate(blocks) for v in B}
   yield (sum(1<<j for j,(a,b) in enumerate(es) if block[a]==block[b]),n-len(blocks))
 for n in range(2,N+1):
  es=list(combinations(range(n),2));F=list(flats_from_partitions(n,es));idx={e:i for i,e in enumerate(es)}
  for typ in partitions(n):
   p=[];off=0
   for k in typ:p.extend(off+(i+1)%k for i in range(k));off+=k
   perm=tuple(idx[tuple(sorted((p[a],p[b])))] for a,b in es)
   a=fixed_Y(F,perm);b=Y(typ)
   assert a==b,(n,typ,a,b)
 print('small lattice comparison PASS through',N)

def dominance(N=13):
 cnt=0
 for n in range(1,N+1):
  pts=partitions(n);T=[Y(p) for p in pts];sz=[class_size(n,p) for p in pts];r=n-1
  assert pts[-1]==(1,)*n and sum(sz)==factorial(n)
  worst=Fraction(0)
  for i,a in enumerate(T[-1]):
   k=min(i,r-i);assert a*2**k*factorial(k)==factorial(n-1)*n**k
  for i in range(1,r):
   for j in range(i,min(r-1,r-i)+1):
    D=[a[i]*a[j]-a[i-1]*a[j+1] for a in T]
    total=sum(s*abs(d) for s,d in zip(sz[:-1],D[:-1]))
    assert D[-1]>0 and total<=D[-1],(n,i,j,total,D[-1])
    cnt+=1;worst=max(worst,Fraction(total,D[-1]))
  print(n,worst,'cumulative pairs',cnt,flush=True)
 print('PASS',cnt,'exact character-dominance comparisons')

def main(N):
 test_small(6);dominance(min(13,N))
 cnt=0
 for n in range(2,N+1):
  pts=partitions(n);sz=[class_size(n,p) for p in pts];fac=factorial(n)
  T=[Y(typ) for typ in pts];r=n-1
  W=[[s*character(lam,p) for s,p in zip(sz,pts)] for lam in pts]
  C=list(zip(*T))
  for v in C:
   for w in W:
    val=sum(a*b for a,b in zip(w,v));assert val%fac==0 and val>=0,(n,'coefficient',val)
  for i in range(1,r):
   for j in range(i,min(r-1,r-i)+1):
    d=[a*b-c*e for a,b,c,e in zip(C[i],C[j],C[i-1],C[j+1])]
    for lam,w in zip(pts,W):
     v=sum(a*b for a,b in zip(w,d));assert v%fac==0 and v>=0,(n,i,j,lam,v)
     cnt+=1
  print(n,len(pts),cnt,'PASS',flush=True)
  character.cache_clear()
 print('PASS total',cnt)
if __name__=='__main__':
 import sys
 main(int(sys.argv[1]) if len(sys.argv)>1 else 14)
