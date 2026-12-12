"""Exact incremental minimal-fan diagnostic. Random samples, not proof."""
from collections import Counter
from itertools import combinations
from functools import cmp_to_key
from math import gcd, comb
import sys
from random import Random

def det(p,q): return p[0]*q[1]-p[1]*q[0]
def neg(p):return tuple(-a for a in p)
def weight(d):return sum(max(0,a) for a in d)
def corner(d):return tuple(max(0,a) for a in d)
def dom(a,b):return all(x<=y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))

def deficit(P,h,n):
 def G(w):return comb(h-w+n,n)if w<=h else 0
 def J(*cs):return sum(map(max,zip(*cs)))
 ans=sum(G(sum(c))for c in P.values())
 for a,b in combinations(P,2):
  if abs(det(a,b))==1:
   ans-=G(J(P[a],P[b]));r=add(a,b)
   if r in P:ans+=G(J(P[a],P[b],P[r]))
 return ans

def check(k,h,trials,seed=711):
 rng=Random(seed);stats=Counter();mx=[0,0];ties=0
 for t in range(trials):
  scale=rng.choice((1,1,2,3,4,5,6)); u=tuple(rng.randint(-h//scale,h//scale) for _ in range(k-1));u+=(-sum(u),)
  v=tuple(rng.randint(-h//scale,h//scale) for _ in range(k-1));v+=(-sum(v),)
  if max(weight(u),weight(v))>h:continue
  ds=[abs(u[a]*v[b]-u[b]*v[a])for a,b in combinations(range(k),2)]
  if gcd(*ds)!=1 or 0 in ds:continue
  if any(all(u[l]*v[m]==u[m]*v[l]for l,m in combinations([j for j in range(k)if j not in(a,b)],2))for a,b in combinations(range(k),2)):continue
  D=max(ds);R=2*h*max(map(abs,v))//D;S=2*h*max(map(abs,u))//D
  if (2*R+1)*(2*S+1)>10000:continue
  dirs=[]
  for a in range(-R,R+1):
   for b in range(-S,S+1):
    if (a>0 or a==0 and b>0) and gcd(a,b)==1:
     d=tuple(a*x+b*y for x,y in zip(u,v))
     if weight(d)<=h:dirs.append(((a,b),d))
  if len(dirs)<2 or any(0 in d for p,d in dirs):continue
  if any(len({abs(d[j])for p,d in dirs})!=len(dirs)for j in range(k)):continue
  dirs.sort(key=lambda t:(weight(t[1]),sum(x*x for x in t[1]),t[0]))
  assert abs(det(dirs[0][0],dirs[1][0]))==1
  ties+=len(dirs)-len(set(weight(d)for p,d in dirs))
  mx[0]=max(mx[0],len(dirs))
  for i in range(k):
   M={};P={}
   for p,d in dirs:
    if d[i]>0:p=neg(p);d=neg(d)
    c=corner(d);P[p]=c
    if any(dom(a,c)for a in M.values()):stats['discard']+=1;continue
    assert not any(dom(c,a)for a in M.values())
    if len(M)>=2:
     rays=sorted(M,key=cmp_to_key(lambda a,b:-det(a,b)))
     if det(rays[0],p)>0 and det(p,rays[-1])>0:
      a,b=next((a,b)for a,b in zip(rays,rays[1:])if det(a,p)>0 and det(p,b)>0)
      assert p==add(a,b),(u,v,i,p,a,b)
      stats['interior']+=1
     else:
      a,b=rays[0],rays[-1]
      assert p in (add(a,neg(b)),add(b,neg(a))),(u,v,i,p,a,b)
      stats['boundary']+=1
    M[p]=c
    if len(M)>=2:
     rays=sorted(M,key=cmp_to_key(lambda a,b:-det(a,b)))
     assert all(det(a,b)==1 for a,b in zip(rays,rays[1:])) and det(rays[0],rays[-1])==1
   assert deficit(P,h,k-1)==deficit(M,h,k-1),(u,v,i,P,M)
   mx[1]=max(mx[1],len(M));stats['orientation']+=1
 print('k,h,trials:',k,h,trials,'max(full,min)',mx,'weight ties',ties,'counts',stats,flush=True)
if __name__=='__main__':
 for k in (4,5,6,7,8):check(k,180,int(sys.argv[1])if len(sys.argv)>1 else 12000)
