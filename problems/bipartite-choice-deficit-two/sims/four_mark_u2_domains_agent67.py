import itertools as I
from functools import lru_cache
import json,sys
p=1000000007

def rankmat(M):
 if not M:return 0
 M=[list(row) for row in M];k=0
 for j in range(len(M[0])):
  q=next((i for i in range(k,len(M)) if M[i][j]%p),None)
  if q is None:continue
  M[k],M[q]=M[q],M[k]
  inv=pow(M[k][j]%p,p-2,p);a=[x*inv%p for x in M[k]]
  for i in range(k+1,len(M)):
   x=M[i][j]%p
   if x:M[i]=[(b-x*c)%p for b,c in zip(M[i],a)]
  k+=1
  if k==len(M):break
 return k

def triangulate(vs,fs):
 vs=tuple(sorted(set(vs)));n=len(vs);fs=list(set(fs));fs.sort(key=lambda f:tuple(sorted(f)))
 @lru_cache(None)
 def rank(face):
  q=sorted(face);return rankmat([[vs[i][j]-vs[q[0]][j] for j in range(len(vs[0]))] for i in q[1:]]) if len(q)>1 else len(q)-1
 @lru_cache(None)
 def tri(face):
  dim=rank(face)
  if dim==0:return (tuple(face),)
  if len(face)==dim+1:return (tuple(sorted(face)),)
  a=min(face);facets=set(face&f for f in fs if a not in f)
  res=[]
  for f in sorted(facets,key=lambda x:tuple(sorted(x))):
   if len(f)<dim or rank(f)!=dim-1:continue
   res.extend((a,)+s for s in tri(f))
  assert res
  return tuple(res)
 face=frozenset(range(n));ts=tri(face);dim=rank(face)
 assert all(len(s)==dim+1 and rank(frozenset(s))==dim for s in ts)
 return vs,ts

def domain(center,full,pure):
 vs=[]
 if center:
  # Store a_i, s_i, s_i in slots; the C++ driver knows cross forms are divided by 2.
  for S in I.combinations(range(4),2):
   for a in range(5):
    if a in S or (full and a==4):continue
    vs.append(tuple(z for i in range(4) for z in (int(a==i),int(i in S),int(i in S))))
 else:
  for a,u,v in I.product(range(5),range(4),range(4)):
   if full and a==4:continue
   if u==pure:continue
   if len({x for x in [a,u,v] if x<4})!=sum(x<4 for x in [a,u,v]):continue
   vs.append(tuple(int([a,u,v][j]==i) for i in range(4) for j in range(3)))
 vs=tuple(sorted(set(vs)));fs=[]
 for k in range(12):fs.append(frozenset(i for i,v in enumerate(vs) if v[k]==0))
 for k in range(4):fs.append(frozenset(i for i,v in enumerate(vs) if sum(v[3*k:3*k+(2 if center else 3)])==1))
 fs.append(frozenset(i for i,v in enumerate(vs) if sum(v[0::3])==1))
 return triangulate(vs,fs)

def graphmask(pairs):
 return sum(1<<list(I.combinations(range(4),2)).index(tuple(sorted(p))) for p in pairs)

def perm_mask(m,p):return graphmask([(p[i],p[j]) for b,(i,j) in enumerate(I.combinations(range(4),2)) if m>>b&1])

def graph_cases(nonraw,pure):
 # Raw conflict graphs from disjoint residual dimers: empty, one edge, disjoint edges, K1,2,K1,3,K2,2.
 base=[0,1,3,7,12,30] if nonraw<0 else [0,8,24]
 perms=list(I.permutations(range(4)))
 allowed=[p for p in perms if (nonraw<0 or p[nonraw]==nonraw)]
 allm={perm_mask(m,p) for m in base for p in allowed}
 stab=[p for p in allowed if pure<0 or p[pure]==pure]
 return sorted({min(perm_mask(m,p) for p in stab) for m in allm})

if __name__=='__main__':
 for name,center,full,pure,nr in [('center_all',True,False,-1,-1),('center_three',True,True,-1,0),('pure_all',False,False,0,-1),('pure_three_0',False,True,0,0),('pure_three_1',False,True,1,0)]:
  vs,ts=domain(center,full,pure);masks=graph_cases(nr,pure);print(name,'vertices',len(vs),'dim',len(ts[0])-1,'simplices',len(ts),'graphs',masks,'total',len(ts)*len(masks),flush=True)
  with open('/tmp/sniper67/'+name+'.txt','w') as f:
   print(len(ts[0]),6,int(center),file=f)
   for k,s in enumerate(ts):
    for m in masks:
     print(k,m,nr,file=f)
     for j in s:print(*vs[j],file=f)
