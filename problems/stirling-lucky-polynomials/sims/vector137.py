from functools import lru_cache
from itertools import product

def apos(s):
 d=(len(s)-1)//2
 r=0
 for i,k in enumerate(s):
  if r<d+1<=r+k:return i,d+1-r
  r+=k
  if i<len(s)-1:
   if r==d:return None
   r+=1
 return None

def bops(s):
 d=(len(s)-1)//2
 if d==0:return
 r=0
 for i in range(len(s)-2):
  r+=s[i]
  # r = rank of last X in factor i, or preceding separator if empty.
  if (s[i]>0 and r>d) or (s[i+1]==0 and r+1>d):
   yield i,s[:i]+(sum(s[i:i+3]),)+s[i+3:]
  r+=1

@lru_cache(None)
def V(s):
 if len(s)==1:return True
 a=apos(s)
 if a:
  i,_=a; t=s[:i]+(s[i]-1,)+s[i+1:]
  if V(t):return True
 return any(V(t) for i,t in bops(s))

def comps(k,m):
 if m==1:yield (k,);return
 for i in range(k+1):
  for s in comps(k-i,m-1):yield (i,)+s

if __name__=='__main__':
 for n in range(1,17):
  counts=[];bad=[];nV=0
  for d in range(n):
   c=0
   for s in comps(n-d,2*d+1):
    if not V(s):continue
    c+=1
    a=apos(s)
    if a and a[1]>1:
     i,_=a;t=s[:i]+(s[i]-1,)+s[i+1:]
     if V(t) and not any(V(u) for j,u in bops(s)):bad.append((s,a))
   counts.append(c)
  print(n,counts,sum(counts),'bad',len(bad),min(bad,default=None),flush=True)
  if bad:break
