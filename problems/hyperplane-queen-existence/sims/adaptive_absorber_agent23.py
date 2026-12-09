#!/usr/bin/env python3
"""Replay a small adaptive grouped absorber from the three-line signed witness."""
import itertools as I,random,math
from collections import Counter
from functools import lru_cache
from cyclotomic_absorber_agent23 import V,from_lines,L3,dot
s=len(V);FULL=(1<<s)-1
C=lambda a,b:(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
opts={}
for a,b in I.combinations(V,2):
 h=C(a,b);m=sum(1<<j for j,v in enumerate(V) if dot(v,h)==0);opts[m]=h
for i,v in enumerate(V):
 for h in sorted(I.product(range(-5,6),repeat=3),key=lambda h:sum(abs(x) for x in h)):
  if any(h) and [j for j,w in enumerate(V) if dot(w,h)==0]==[i]:opts[1<<i]=h;break
bybit=[[g for g in opts if g>>i&1] for i in range(s)]
@lru_cache(None)
def partitions(m):
 if not m:return ((),)
 i=(m&-m).bit_length()-1
 best=[];length=s+1
 for g in bybit[i]:
  if g&m!=g:continue
  for p in partitions(m^g):
   if len(p)+1<length:best=[];length=len(p)+1
   if len(p)+1==length:best.append((g,)+p)
 return tuple(best)
@lru_cache(None)
def bits(m):return tuple(j for j in range(s) if m>>j&1)

def run(w,seed=5):
 rng=random.Random(seed)
 low=list(w);pr=[tuple(dot(v,u)%7 for v in V) for u in low]
 E={};active=[set(),set()];kill=[0]*s;blocks=[];ix=0;measure=0
 def add(u,h,sgn):
  nonlocal ix,measure
  z=sum(1<<j for j in range(s) if not h&~kill[j]);E[ix]=(u,h,sgn,z)
  if z:active[sgn>0].add(ix)
  if sgn<0:measure+=z.bit_count()
  ix+=1
 def rem(i):
  nonlocal measure
  u,h,sgn,z=E.pop(i)
  if z:active[sgn>0].remove(i)
  if sgn<0:measure-=z.bit_count()
  return u,h,sgn,z
 for i,u in enumerate(low):
  for _ in range(abs(w[u])):add(i,0,1 if w[u]>0 else -1)
 steps=0
 while active[0]:
  candidates=[]
  for ni in sorted(active[0]):
   u,a,_,z=E[ni]
   for pi in sorted(active[1]):
    v,b,_,zz=E[pi]
    shared=z&zz
    if not shared or not any(pr[u][j]==pr[v][j] for j in bits(shared)):continue
    J=sum(1<<j for j in range(s) if pr[u][j]==pr[v][j] and not (a^b)&~kill[j]);r=(J&z).bit_count()
    if not r:continue
    ps=partitions(FULL^J);g=len(ps[0]);cost=max(0,(1<<g)-2)
    candidates.append(((cost/r,g,-r,rng.random()),ni,pi,J,ps,r))
  assert candidates
  _,ni,pi,J,ps,r=min(candidates)
  groups=rng.choice(ps);old=measure
  u,a,_,_=rem(ni);v,b,_,_=rem(pi)
  new=[]
  for G in groups:
   h=1<<len(blocks);blocks.append(opts[G]);new.append(h)
   for j in bits(G):kill[j]|=h
  for subset in range(1,1<<len(new)):
   h=sum(new[j] for j in range(len(new)) if subset>>j&1);sgn=(-1)**(subset.bit_count()+1)
   add(v,b|h,sgn);add(u,a|h,-sgn)
  assert old-measure==r
  steps+=1
 assert measure==0
 N=sum(sgn<0 for u,h,sgn,z in E.values());P=len(E)-N
 assert P-N==7
 coll=0
 for j in range(s):
  pos=Counter();neg=Counter()
  for u,h,sgn,z in E.values():
   key=(pr[u][j],h&~kill[j]);(pos if sgn>0 else neg)[key]+=1
  assert max(pos.values())==max(neg.values())==1
  assert set(pos)==set(neg)|{(r,0) for r in range(7)}
  nr=Counter(r for r,h in neg);coll+=sum(math.comb(x,2) for x in nr.values())
 maxlow=max(Counter(u for u,h,sgn,z in E.values() if sgn<0).values())
 k=49*max(maxlow,2*coll//49+1)
 assert max(abs(dot(v,h)) for v in V for h in blocks)<100
 return N,P,steps,len(blocks),coll,k

if __name__=='__main__':
 ans=run(from_lines(L3,19))
 print('N, P, repairs, blocks, collisions, k:',ans)
 assert ans==(2620,2627,53,297,10322947,20645905)
 qbound=(20*ans[-1]**9)**2
 print('q >',qbound,'digits',len(str(qbound)))
