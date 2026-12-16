#!/usr/bin/env python3
"""Enumerate Fano star skeletons up to permutation of the 12 A rows.
All AA star incidence weights are 0..6 because p<=10,q<=5,r<=3.
A loop contributes 1, an ordinary edge contributes 2.
"""
import itertools as it, collections as co,json,sys
from functools import lru_cache
A=12;Q=(8,2,2)
@lru_cache(None)
def perms(k):return list(it.permutations(range(k)))
@lru_cache(None)
def cells(k):return [(i,j)for i in range(k)for j in range(i,k)]
def code(edges,p):
 return tuple(sorted((min(p[i],p[j]),max(p[i],p[j])) for i,j in edges))
def graphs(m):
 for k in range(m+1):
  if k==0:
   if m==0:yield 0,(),(),[()]
   continue
  seen=set();loops=list(range(k));pairs=list(it.combinations(range(k),2))
  for l in range(min(k,m)+1):
   if (m-l)%2:continue
   e=(m-l)//2
   for L in it.combinations(loops,l):
    for E in it.combinations(pairs,e):
     es=tuple(sorted(tuple((i,i)for i in L)+E));d=[0]*k
     for i,j in es:d[i]+=1;d[j]+=i!=j
     if not all(1<=x<=3 for x in d):continue
     if es in seen:continue
     orbit={code(es,p) for p in perms(k)};seen.update(orbit)
     es=min(orbit);d=[0]*k
     for i,j in es:d[i]+=1;d[j]+=i!=j
     aut=[p for p in perms(k)if code(es,p)==es]
     yield k,es,tuple(d),aut
@lru_cache(None)
def passive(k,u,v,w):
 if min(u,v,w)<0 or max(u,v,w)>k:return ()
 res=[]
 def dfs(mask,left,u,v,w,t):
  if mask==8:
   if left==u==v==w==0:res.append(tuple(t))
   return
  lim=min([left]+[x for bit,x in enumerate((u,v,w)) if mask>>bit&1]);
  if mask==7 and (left!=u or left!=v or left!=w):return
  for a in range(lim+1):
   dfs(mask+1,left-a,u-a*(mask&1!=0),v-a*(mask&2!=0),w-a*(mask&4!=0),t+[a])
 dfs(0,k,u,v,w,[])
 return tuple(res)
def maskperm(ms,p):
 # perm maps old vertex to new
 return tuple(ms[p.index(i)] for i in range(len(ms)))
def gen():
 for m in range(7):
  for k,edges,d,aut in graphs(m):
   for ms in it.product(*(range(8)for _ in range(k))):
    s=tuple(x+mask.bit_count()for x,mask in zip(d,ms))
    if max(s,default=0)>3:continue
    if ms!=min(maskperm(ms,p) for p in aut):continue
    uq=tuple(Q[b]-sum(mask>>b&1 for mask in ms)for b in range(3))
    for cnt in passive(A-k,*uq):
     full=ms+tuple(mask for mask in range(8)for _ in range(cnt[mask]));stars=s+tuple(mask.bit_count()for mask in full[k:]);p,q,r=(sum(x>=l for x in stars)for l in (1,2,3))
     if not (8<=p<=10 and q<=5 and r<=3):continue
     assert p+q+r==12+m
     yield {'profile':[p,q,r],'m':m,'active':k,'edges':edges,'masks':full,'stars':stars}
if __name__=='__main__':
 sk=list(gen());counts=co.Counter(tuple(x['profile'])for x in sk);print('skeletons',len(sk),'profiles',len(counts));print('AA mass',sorted(co.Counter(x['m']for x in sk).items()));print('profile counts',sorted(counts.items()));print('graph counts',[(m,len(list(graphs(m))))for m in range(7)]);json.dump(sk,open(sys.argv[1] if len(sys.argv)>1 else 'starskel.json','w'))
