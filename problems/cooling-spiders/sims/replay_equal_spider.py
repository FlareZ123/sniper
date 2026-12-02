"""Independent capacity and literal graph oracles for the equal-arm formula."""
from equal_spider_formula import *
from functools import lru_cache
from random import Random

def pareto(s):
 out=[];hi=-1
 for x,y in sorted({tuple(sorted(v,reverse=True)) for v in s},reverse=True):
  if y>hi:out.append((x,y));hi=y
 return out

def step(states,L,c):
 R=L+c;s=set(states)
 for x,y in states:
  s.add((max(x,(R+x)//2),y));s.add((x,max(y,(R+y)//2)))
  for X in range(x+1,R):
   for Y in range(y+1,R):
    if 2*X+2*Y+min(X,Y)-x-y-2*c>L:break
    s.add((X,Y))
 return pareto(s)

def witness_oracle(m,L,c):
 R=L+c;s=[(0,0)];best=0
 for k in range(m):
  for x,y in set(s)|{(y,x) for x,y in s}:
   for X in range(x,R):
    for Y in range(max(y+1,1+c),R+1):
     cost=(2*Y-y-c-1 if X==x else 2*X+2*Y+min(X,Y)-x-y-2*c-1-int(Y<=X))
     if cost>L:break
     z=R-ceildiv(R-X,1<<(m-k-1));best=max(best,z+Y+1-c)
  s=step(s,L,c)
 return best

def direct(m,L):
 n=1+m*L;adj=[0]*n
 for i in range(m):
  p=0
  for d in range(L):
   v=1+i*L+d;adj[p]|=1<<v;adj[v]|=1<<p;p=v
 full=(1<<n)-1
 @lru_cache(None)
 def expand(s):
  t=s
  while s:
   a=s&-s;s-=a;t|=adj[a.bit_length()-1]
  return t
 @lru_cache(None)
 def rec(s):
  if s==full:return 0,0
  t=expand(s)
  if t==full:return 0,1
  r=0;q=0;u=full^t
  while u:
   a=u&-u;u-=a
   x,y=rec(t|a);r=max(r,1+x);q=max(q,1+y)
  return r,q
 return rec(0),rec.cache_info().currsize

def main():
 ct=0
 for L in range(1,81):
  for c in (0,1):
   R=L+c;s=[(0,0)]
   for m in range(1,2*Kcap(R)+5):
    s=step(s,L,c);M=max(x+y for x,y in s)
    f=ordinary_mode(m,L,c)
    assert f==M,(L,m,c,f,M)
    ct+=1
 print('ordinary modes',ct,flush=True)
 ct=gap=0
 for L in range(1,41):
  for m in range(2,2*Kcap(L+1)+4):
   M,CL=solve(m,L);W=max(witness_oracle(m,L,c) for c in (0,1));assert CL==max(M,W),(m,L,M,CL,W)
   ct+=1;gap+=CL>M
 print('actual cooling',ct,'terminal rounds',gap,flush=True)
 ct=states=0
 for L in range(1,9):
  for m in range(2,19):
   if 1+m*L>19:continue
   d,k=direct(m,L);f=solve(m,L);assert d==f,(m,L,d,f)
   ct+=1;states+=k
 print('direct graph checks',ct,'states',states,flush=True)
 rng=Random(20261202)
 for _ in range(200):
  L=rng.randrange(1,1<<512);m=rng.randrange(2,3000);M,CL=solve(m,L);assert M<=CL<=M+1<=2*L+1
 print('binary input checks 200',flush=True)
if __name__=='__main__':main()
