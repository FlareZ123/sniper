#!/usr/bin/env python3
import width2_extremal_agent1 as bnd
import width2_top_extremal_agent1 as unb
from width2_extremal_agent1 import mubs

def original(up,d):
 n=len(up); mu=[[mubs(up,a,x) for x in range(n)] for a in range(n)]
 goal=n-2-d
 maxmatch=0; hard=0; good=0
 for a in range(n):
  for b in range(a+1,n):
   if up[a]>>b&1 or up[b]>>a&1:
    m=sum(bool(mu[a][x]&mu[b][x]) for x in range(n) if x not in (a,b));maxmatch=max(maxmatch,m)
    assert m<=goal
    continue
   l=[x for x in range(n) if x!=b and mu[a][x]&up[b]]
   r=[y for y in range(n) if y!=a and mu[b][y]&up[a]]
   if min(len(l),len(r))<=goal:
    good+=1;continue
   hard+=1
   adj={x:[y for y in r if mu[a][x]&mu[b][y]] for x in l}
   match={}
   def aug(x,vis):
    for y in adj[x]:
     if y in vis:continue
     vis.add(y)
     if y not in match or aug(match[y],vis):match[y]=x;return True
    return False
   for x in l:aug(x,set())
   m=len(match);maxmatch=max(maxmatch,m)
   if m>goal:return False,(a,b,m,goal,len(l),len(r),good,hard)
 return True,(maxmatch,goal,good,hard)

def small(d,e):
 if d==1:
  n=4+e;t=n-1;up=[(1<<n)-1,(1<<1)|(1<<t)]
  up.extend(sum(1<<j for j in range(i,n)) for i in range(2,n))
  return up
 if d==2:
  n=8+e;t=n-1;A=list(range(5,6+e));B=6+e
  up=[(1<<n)-1]+[(1<<i)|(1<<t) for i in range(1,n)]
  for i in [1,2]:up[i]|=1<<B
  for i in [3,4]:up[i]|=sum(1<<j for j in A)
  up[1]|=(1<<2)|sum(1<<j for j in A)
  up[3]|=(1<<4)|(1<<B)
  for k,i in enumerate(A):up[i]|=sum(1<<j for j in A[k:])
  return up
 raise ValueError(d)

if __name__=='__main__':
 count=0;hard=0
 for d in range(1,16):
  for e in range(6):
   up=small(d,e) if d<3 else bnd.construct(d,e)
   ok,res=original(up,d);assert ok,(d,e,res);count+=1;hard+=res[-1]
   if d>=6:
    p=4 if d<=7 else 5
    up,_=unb.construct(d,p,e)
    ok,res=original(up,d);assert ok,(d,e,res);count+=1;hard+=res[-1]
  print('d',d,'checked',count,'explicit augmenting checks',hard,flush=True)
 print('PASS',count,'families')
