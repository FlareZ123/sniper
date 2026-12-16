"""Reverse complement Havel-Hakimi degree profiles (no graph assumption beyond graphicality)."""
from collections import Counter,deque
from functools import lru_cache

def forward(s):
 c=list(s);d=next((i for i,x in enumerate(c) if x),0);c[d]-=1
 rem=d
 orig=c.copy()
 for i in range(len(c)-1,-1,-1):
  b=min(rem,orig[i]);c[i]-=b
  if i==0:
   assert not b
  else:c[i-1]+=b
  rem-=b
  if not rem:break
 assert rem==0
 return tuple(c)

def reverse(s,D):
 # Enumerate selected multiset by threshold of largest pre-step degrees.
 # Any selected current entry x is <=D-1, and every unselected entry
 # <= min selected prior degree. Thus selected values differ from an
 # upper tail only at one boundary (selecting x or x-1 with tie).
 n=sum(s)
 for d in range(1,min(D,n)+1):
  # Prior min is d. Current values below d-1 are impossible.
  if any(s[:max(0,d-1)]):continue
  # enumerate threshold j=min incremented value (current).
  for j in range(max(1,d-1),D):
   # All current >j+1 must be selected. Current j+1 may be split,
   # current j partly selected, and current <j unselected.
   if s[D]:
    # existing degree D cannot be incremented, so selected prior
    # values must all >=D => threshold j=D-1.
    if j!=D-1:continue
   if any(s[:d]) and j!=d-1:continue
   a=[0]*(D+1)
   for x in range(j+2,D):a[x]=s[x]
   rem=d-sum(a)
   if rem<=0:continue
   # Existing D values never increment. If j+1=D, set selected there to 0.
   hi=0 if j+1==D else s[j+1]
   for b in range(max(1,rem-hi),min(s[j],rem)+1):
    a[j]=b;a[j+1]=rem-b
    if s[d-1] and a[d-1]!=s[d-1]:continue
    c=[s[x]-a[x]+(a[x-1] if x else 0)+(x==d) for x in range(D+1)]
    if min(c)<0:continue
    if any(c[:d]):continue
    c=tuple(c)
    if forward(c)==s:yield c

def profiles(r,t):
 D=r+t-1
 s=tuple(r if i==r-1 else 0 for i in range(D+1))
 seen={s};q=deque([s])
 while q:
  x=q.popleft()
  for y in reverse(x,D):
   if y not in seen:seen.add(y);q.append(y)
 return seen

def brute_reverse(s,D):
 import itertools
 seq=[j for j,n in enumerate(s) for _ in range(n)]
 n=len(seq)
 for d in range(1,min(D,n)+1):
  for I in itertools.combinations(range(n),d):
   if any(seq[i]==D for i in I):continue
   a=seq.copy()
   for i in I:a[i]+=1
   if min(a)<d:continue
   a.append(d);c=tuple(a.count(j) for j in range(D+1))
   if forward(c)==s:yield c

def budget(s,r):
 h=sum(s[r-1:]);L=sum(i*s[i] for i in range(r-1));A=sum(i*s[i] for i in range(r-1,len(s)))
 return h-r,(h*(h-1)-A+L)//2,L

if __name__=='__main__':
 for r in range(3,11):
  P=profiles(r,2)
  if r<=6:
   for s in P:
    if sum(s)<=12:assert set(reverse(s,r+1))==set(brute_reverse(s,r+1)),(s,set(reverse(s,r+1))^set(brute_reverse(s,r+1)))
  print(r,'profiles',len(P),'maxn',max(map(sum,P)),'maxk',max(budget(s,r)[0] for s in P),'maxB',max(budget(s,r)[1] for s in P),flush=True)
