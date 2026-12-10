from width32 import K,prod,comps,cap,compatible
from math import comb,prod as multiply
from functools import lru_cache
from itertools import combinations_with_replacement
@lru_cache(None)
def frontier(a,b):
 if a==1:return ((b,0,0),)
 if b==1:return tuple((d,d*(a-d),0) for d in range(1,a+1))
 if a>9 or comb((1<<a)+b-2,b)>200000:return ((a*b,comb(a,2)*b,comb(a,2)*comb(b,2)),)
 pairs=[(1<<i,1<<j) for i in range(a) for j in range(i+1,a)]
 vals=set()
 for masks in combinations_with_replacement(range(1,1<<a),b):
  degrees=[z.bit_count() for z in masks];e=sum(degrees);X=sum(d*(a-d) for d in degrees)
  M=0
  for x,y in pairs:
   u=sum(bool(z&x) and not(z&y) for z in masks);v=sum(bool(z&y) and not(z&x) for z in masks);M+=u*v
  vals.add((e,X,M))
 out=[]
 for x in sorted(vals,reverse=True):
  if not any(all(a<=b for a,b in zip(x,y)) for y in out):out.append(x)
 return tuple(out)

def tradecap(w,s,threshold=0):
 d=len(w);base=1+(s-d+1)+comb(s-d+1,2)
 terms=[]
 for j in range(1,d+1):
  b=s-max(0,d-j-1);terms.append((0,j,multiply(w[:j])*prod(j+2,b+2)))
  for i in range(1,min(j,d-j)+1):
   z=multiply(comb(a,2) for a in w[:i])*multiply(w[i:j])*prod(i+j+2,b+2)
   if z:terms.append((i,j,z))
 best=base+sum(z for i,j,z in terms)
 if best<threshold:return best
 for t in range(1,d):
  a,b=w[t-1:t+1];c0=base;ce=cx=cm=0
  for i,j,z in terms:
   if j<=t:c0+=z
   elif i>=t+1:cm+=z//(comb(a,2)*comb(b,2))
   elif i==t:cx+=z//(comb(a,2)*b)
   else:ce+=z//(a*b)
  best=min(best,c0+max(ce*e+cx*x+cm*m for e,x,m in frontier(a,b)))
  if best<threshold:return best
 return best

def maxd(n,r):
 s=n-r;g=K(n)-K(n-1)
 for d in range(r-1,0,-1):
  w=[v for v in comps(r-1,d) if cap(v,s)>=g and tradecap(v,s,g)>=g]
  if any(compatible(x,y,r) for i,x in enumerate(w) for y in w[i:]):return d
 return 0
if __name__=='__main__':
 import sys
 start=int(sys.argv[1]) if len(sys.argv)>1 else 15;end=int(sys.argv[2]) if len(sys.argv)>2 else 47
 for n in range(start,end+1):
  ds=[maxd(n,r) for r in range(1,n//2+1)]
  print(n,','.join(map(str,ds)),flush=True)
