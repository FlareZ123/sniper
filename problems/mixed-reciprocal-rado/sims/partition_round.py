from agent54_arity import divisors
from fractions import Fraction as F

def partition(t,r,D):
 ds=[d for d in divisors(D) if d<=r];vals=sorted(set(F(d,m) for d in ds for m in range(1,t+1)));mask=(1<<(r+1))-1
 def reach(v,restore=False):
  dp=[1]+[0]*t
  for m in range(1,t+1):
   x=0
   for c in range(1,m+1):
    for d in ds:
     if d*v.denominator>c*v.numerator:break
     x|=dp[m-c]<<d
   dp[m]=x&mask
  if not restore:return bool(dp[t]>>r&1)
  if not dp[t]>>r&1:return None
  p=[];m=t;s=r
  while m:
   found=False
   for c in range(1,m+1):
    for d in ds:
     if d*v.denominator>c*v.numerator or d>s:break
     if dp[m-c]>>(s-d)&1:
      p.append((c,d));m-=c;s-=d;found=True;break
    if found:break
   assert found
  assert s==0
  return p
 lo=0;hi=len(vals)-1
 if not reach(vals[hi]):return None
 while lo<hi:
  mid=(lo+hi)//2
  if reach(vals[mid]):hi=mid
  else:lo=mid+1
 v=vals[lo];p=reach(v,True);x=F(D)/v
 assert x.denominator==1
 return int(x),p,t-F(x*r,D)

if __name__=='__main__':
 D=58075341924600;r=131
 for t in range(14,32):
  print(t,partition(t,r,D),flush=True)
