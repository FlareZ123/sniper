from math import gcd
from functools import reduce
from itertools import combinations, permutations
from collections import Counter
import sys

def det(a,b,c):
 return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])

def canonical(A):
 m=0;T=[]
 for i,j,k in combinations(range(len(A)),3):
  d=abs(det(A[i],A[j],A[k]))
  if d>m:m=d;T=[]
  if d==m:T.append((i,j,k))
 if not m:raise ValueError('rank')
 best=None
 for tr in T:
  for i,j,k in permutations(tr):
   a,b,c=A[i],A[j],A[k];d=det(a,b,c);sgn=1 if d>0 else -1;B=sorted((sgn*det(a,x,c),sgn*det(a,b,x)) for x in A);g=reduce(gcd,(z for p in B for z in p),m);key=(m//g,tuple((x//g,y//g) for x,y in B))
   if best is None or key<best:best=key
 return best

def run(fn,outfn):
 seen=set();hist=Counter();tot=Counter();out=open(outfn,'w')
 for l in open(fn):
  u,d,*z=map(int,l.split());tot[u,d]+=1
  if d==1:
   g=reduce(gcd,z);a=tuple(x//g for x in z);key=(d,min(a,tuple(a[-1]-x for x in reversed(a))))
  elif d==2:key=(d,canonical(list(zip(z[::2],z[1::2]))))
  else:raise ValueError('rank>2')
  if key in seen:continue
  seen.add(key);hist[u,d]+=1;out.write(l)
 print('raw',tot,'canonical',hist,'total',len(seen))
if __name__=='__main__':run(sys.argv[1],sys.argv[2])
