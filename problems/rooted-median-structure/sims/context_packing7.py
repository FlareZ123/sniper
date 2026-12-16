#!/usr/bin/env python3
"""Finite private-context multiset packing CNFs and exact DFS.
Each context may occur at most twice (triple of repeats violates good).
The 4-context C4 obstruction is optional. No assumptions on minimum rank.
"""
import argparse,itertools,collections

def good(t):
 x,y,z=t;I=x&y&z;x^=I;y^=I;z^=I
 D=(x&y)|(x&z)|(y&z)
 return bool(x and y and z and D.bit_count()>=2)
def cycle4(t):
 I=t[0];U=0
 for x in t:I&=x;U|=x
 D=U^I
 if D.bit_count()!=4:return False
 X=[x^I for x in t]
 return len(set(X))==4 and all(x.bit_count()==2 for x in X) and all(sum(bool(x&b) for x in X)==2 for b in (1<<j for j in range(D.bit_length()) if D>>j&1))
SIX_PATTERNS=[(3,5,10,12),(3,3,12,12),(7,13,6,8),(11,21,6,24),(1,22,26,28)]
def orbit(r,t):
 m=(t[0]|t[1]|t[2]|t[3]).bit_length()
 assert not(t[0]&t[1]&t[2]&t[3]) and (t[0]|t[1]|t[2]|t[3])==(1<<m)-1
 ans=set()
 for p in itertools.permutations(range(r),m):
  free=((1<<r)-1)^sum(1<<j for j in p)
  x=tuple(sum(1<<p[j] for j in range(m) if a>>j&1) for a in t)
  z=free
  while True:
   ans.add(tuple(sorted(a|z for a in x)))
   if z==0:break
   z=(z-1)&free
 return ans
def six_quads(r):
 return set().union(*(orbit(r,t) for t in SIX_PATTERNS))
def generate(r,s,cycle,path,six=False):
 # Two selection variables per possible context. Count exactly chosen copies.
 n=1<<r;vs=2*n;nv=vs+1;C=nv;clauses=[[C]]
 def add(*ls):
  q=set(ls)
  if C in q or any(-l in q for l in q):return
  q.discard(-C);clauses.append(sorted(q,key=lambda x:(abs(x),x)))
 def new():
  nonlocal nv
  nv+=1;return nv
 for x in range(n):add(-(2*x+2),2*x+1)
 for i,j,k in itertools.combinations(range(vs),3):
  if not good((i//2,j//2,k//2)):add(-i-1,-j-1,-k-1)
 if six:
  assert r==6
  for t in sorted(six_quads(r)):
   cnt=collections.Counter();ls=[]
   for x in t:
    cnt[x]+=1;assert cnt[x]<=2;ls.append(-2*x-cnt[x])
   add(*ls)
 elif cycle:
  for t in itertools.combinations(range(n),4):
   if cycle4(t):add(*(-2*x-1 for x in t))
 # DP: q[i,j] iff at least j of first i selection literals.
 dp=[C]+[-C]*s
 for v in range(1,vs+1):
  nxt=[C]
  for j in range(1,s+1):
   a,b,c=dp[j],v,dp[j-1];z=new()
   add(-a,z);add(-b,-c,z);add(-z,a,b);add(-z,a,c);nxt.append(z)
  dp=nxt
 add(dp[s])
 with open(path,'w') as f:
  f.write(f'p cnf {nv} {len(clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in clauses)
 print(r,s,cycle,nv,len(clauses))
def dfs(r,cycle):
 n=1<<r;hist=collections.Counter();best=[]
 def go(start,xs):
  hist[len(xs)]+=1
  if not best or len(xs)>len(best[0]):best[:]=[tuple(xs)]
  elif len(xs)==len(best[0]):best.append(tuple(xs))
  for z in range(start,n):
   if xs.count(z)>=2 or any(not good((x,y,z)) for x,y in itertools.combinations(xs,2)):continue
   if cycle and any(cycle4((x,y,w,z)) for x,y,w in itertools.combinations(xs,3)):continue
   go(z,xs+[z])
 go(0,[]);print('hist',dict(sorted(hist.items())),'max',len(best[0]),'extremals',len(best));print(*best,sep='\n')
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('s',type=int);p.add_argument('out');p.add_argument('--cycle',action='store_true');p.add_argument('--six',action='store_true');p.add_argument('--dfs',action='store_true');a=p.parse_args();generate(a.r,a.s,a.cycle,a.out,a.six)
 if a.six and a.dfs:raise ValueError('use separate six-context DFS')
 if a.dfs:dfs(a.r,a.cycle)
