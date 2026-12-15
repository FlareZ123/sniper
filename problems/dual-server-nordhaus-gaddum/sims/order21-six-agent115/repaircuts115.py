"""Conflict-aware exact repair cuts for a balanced split of the reference set."""
from functools import lru_cache as cache
from math import gcd
from itertools import combinations

def no1(M,R,B,lam=1,rs=True,bs=True):
 # Necessary for failure to save one selection, relative to individual repairs.
 # List entries are (closed-candidate lower bound, singleton flag).
 x,y=len(R),len(B)
 return (sum(v for v,s in R)<=M-y and sum(v for v,s in B)<=M-x and
         lam*x*y<=M-x-y and (not rs or sum(s for v,s in R)<=1) and
         (not bs or sum(s for v,s in B)<=1))

def minunion2(vals):
 # No matching of two compatible pairs and no candidate covering three.
 if len(vals)<2:return sum(vals)
 s=sum(vals)
 z=s-max(vals)
 for i,j,k in combinations(vals,3):z=min(z,s-i-j-k+(i+j+k+1)//2)
 return z

def no2(M,R,B,lam=1):
 # Necessary if no two-selection saving is possible.
 x,y=len(R),len(B)
 # Cross adjacency: pick either endpoint in the other's missing color.
 for i in range(x):
  for j in range(y):
   rr=R[:i]+R[i+1:];bb=B[:j]+B[j+1:]
   if no1(M-1,[(max(1,v-1),s) for v,s in rr],bb,lam,False,True) and no1(M-1,rr,[(max(1,v-1),s) for v,s in bb],lam,True,False):return True
 # No cross adjacency. At most one side has compatible pairs.
 if sum(s for v,s in B)<=1 and sum(v for v,s in B)<=M-x and minunion2([max(v,lam*y+1) for v,s in R])<=M-y:return True
 if sum(s for v,s in R)<=1 and sum(v for v,s in R)<=M-y and minunion2([max(v,lam*x+1) for v,s in B])<=M-x:return True
 # Both sides have compatible pairs, but only one shared candidate can work.
 if (sum(s for v,s in R)<=2 and sum(s for v,s in B)<=2 and
     sum(v for v,s in R)<=M-y+1 and sum(v for v,s in B)<=M-x+1 and lam*x*y<=M-x-y+3):return True
 return False

@cache(None)
def fails(n,A,d,lam=1,single=True):
 V=n-d-1;q=A-d;a=d//2;b=d-a
 B=(q+1,d-b+1,q+1,d-a+1)
 @cache(None)
 def go(x0,x1,x2,x3,r,s):
  x=(x0,x1,x2,x3)
  if sum(x)==0:return True
  t=r+s
  if t==q:return False
  if sum(x)<=q-t:return True
  M=V-t
  if M<=0:return True
  # Class-specific greedy and same-color combined incidence.
  for i,z in enumerate(x):
   if z<=0:continue
   opp=s if i<2 else r
   cov=(z*max(1,min(M,B[i]-opp))+M-1)//M
   if i%2==0 and opp==0:cov=max(cov,min(2,z))
   y=list(x);y[i]=max(0,z-cov)
   if go(*y,r+int(i<2),s+int(i>=2)):return True
  for i,opp in ((0,s),(2,r)):
   if x[i]+x[i+1]<=0:continue
   v=sum(x[j]*max(1,min(M,B[j]-opp)) for j in (i,i+1))
   cov=(v+M-1)//M
   if opp==0:cov=max(cov,min(2,x[i]))
   z=x[i]+x[i+1]-cov
   ok=True
   for w in range(max(0,z-x[i+1]),min(x[i],z)+1):
    y=list(x);y[i]=w;y[i+1]=z-w
    if not go(*y,r+int(i==0),s+int(i==2)):ok=False;break
   if ok:return True
  return False
 out=[]
 for X in range(V+1):
  for x0 in range(X+1):
   if not single and x0:continue
   for x1 in range(X-x0+1):
    if b<2 and x1:continue
    for x2 in range(X-x0-x1+1):
     if not single and x2:continue
     x3=X-x0-x1-x2
     if a<2 and x3:continue
     if X<=q:continue
     R=[(B[0],1)]*x0+[(B[1],0)]*x1;Q=[(B[2],1)]*x2+[(B[3],0)]*x3
     if X==q+1 and not no1(V,R,Q,lam):continue
     if X==q+2 and not no2(V,R,Q,lam):continue
     if not go(x0,x1,x2,x3,0,0):out.append((X,x0+x2))
 return sorted(set(out))

@cache(None)
def cuts(n,A,d,lam=1,single=True):
 p=fails(n,A,d,lam,single)
 if not p:return []
 raw=set()
 # Keep small-slope cuts; select only nonredundant lower hull edges.
 for u in range(1,9):
  for v in range(0,2*u+1):
   if gcd(u,v)!=1:continue
   c=min(u*x-v*s for x,s in p)
   # retain cuts supported by at least two distinct singleton counts,
   # plus the simple minimum raw-defect constraint.
   if v==0 or len({s for x,s in p if u*x-v*s==c})>=2:raw.add((u,v,c))
 return sorted(raw)

if __name__=='__main__':
 for n in (21,22):
  A=(n-1)//2
  for d in range(2,9):
   p=fails(n,A,d); print(n,d,'fail points',len(p),'cuts',cuts(n,A,d),'envelope',[(s,min(x for x,t in p if t==s)) for s in sorted(set(t for x,t in p))],flush=True)
