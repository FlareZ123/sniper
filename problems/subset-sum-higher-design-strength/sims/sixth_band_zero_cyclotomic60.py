from math import gcd
from functools import lru_cache

def trim(a):
 while a and a[-1]==0:a.pop()
 return a

def divrem(a,b):
 a=trim(list(a));b=trim(list(b));q=[0]*max(0,(len(a)-len(b)+1));assert b[-1]==1
 while len(a)>=len(b):
  i=len(a)-len(b);v=a[-1];q[i]=v
  for j,c in enumerate(b):a[i+j]-=v*c
  trim(a)
 return trim(q),a

@lru_cache(None)
def phi(n):
 a=[-1]+[0]*(n-1)+[1]
 for d in range(1,n):
  if n%d==0:
   a,r=divrem(a,phi(d));assert not r
 return tuple(a)

def mulcyc(a,b,D):
 c=[0]*D
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:c[(i+j)%D]+=x*y
 return c

def numerator(D,L):
 factors=[]
 for s in range(1,L+1):
  if gcd(s,D)>1:continue
  a=pow(2*s,-1,D);f=[0]*D;f[a]=1;f[-a%D]=-1;factors.append(f)
 total=[0]*D
 for i in range(len(factors)):
  a=[1]+[0]*(D-1)
  for j,f in enumerate(factors):
   if j!=i:a=mulcyc(a,f,D)
  total=[x+y for x,y in zip(total,a)]
 return total

def main():
 count=0
 for D in range(9,49,2):
  if not any(D%d==0 for d in range(2,D)):continue
  for L in (6,7):
   _,r=divrem(numerator(D,L),phi(D));assert r,(D,L)
   count+=1
   print(D,L,len(r)-1,next((i,c) for i,c in enumerate(r) if c))
 assert count==18
if __name__=='__main__':main()
