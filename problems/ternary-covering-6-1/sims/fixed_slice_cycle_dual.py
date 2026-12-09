"""Discover integer fixed-slice certificates including odd-cycle constraints.
SciPy LP is discovery only; every reported certificate is checked in integers.
The separate fixed_slice_cycle_check.py checks the supplied compact witnesses.
"""
import itertools,json,sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix,csc_matrix
from fixed_slice_neighborhood import X,B,ALL,mask,points,cover,load_classes

def classes(path):
 yield from load_classes(path)

def cyclecuts(a,u,maxlen=7,cap=30000):
 T=ALL^(a|u);adj={x:{} for x in points(u)}
 for x in points(T):
  e=B[x]&u
  if e.bit_count()!=2:continue
  y,z=points(e);adj[y].setdefault(z,[]).append(x);adj[z].setdefault(y,[]).append(x)
 cut={}
 for start in adj:
  def dfs(path):
   x=path[-1]
   if len(path)>=3 and len(path)%2 and start in adj[x] and path[1]<x:
    for witnesses in itertools.product(*(adj[y][z] for y,z in zip(path,path[1:]+[start]))):
     q=0
     for y in witnesses:q|=B[y]
     if q not in cut:cut[q]=tuple(witnesses)
     if len(cut)>=cap:return
   if len(path)==maxlen:return
   for y in adj[x]:
    if y<=start or y in path:continue
    dfs(path+[y])
    if len(cut)>=cap:return
  dfs([start])
  if len(cut)>=cap:break
 kept=[]
 for q in sorted(cut,key=lambda x:(x.bit_count(),x)):
  if any(k&q==k for k in kept):continue
  kept.append(q)
 return [(q,cut[q]) for q in kept]

def solve(ids,a,cycles=True):
 u=ALL^cover(a);s=72-a.bit_count()-u.bit_count();T=ALL^(a|u)
 rows=[(B[x],x,2-(B[x]&u).bit_count(),[x]) for x in points(T) if (B[x]&u).bit_count()<2]
 if cycles:rows +=[(q,-1,1,ws) for q,ws in cyclecuts(a,u)]
 M=lil_matrix((len(rows),243));K=np.array([k for q,x,k,ws in rows])
 for i,(q,x,k,ws) in enumerate(rows):
  for y in points(q):M[i,y]=1
  if x>=0:M[i,x]=2
 r=linprog(np.ones(243),A_ub=-csc_matrix(M),b_ub=-K,bounds=[(0,None)]*243,method='highs')
 if not r.success:return dict(ids=ids,status=str(r.message))
 w=-r.ineqlin.marginals
 for den in [2,3,4,6,12,24,48,100,1000,10000,100000]:
  V=[max(0,int(round(x*den))) for x in w];C=[0]*243;val=0
  for (q,x,k,ws),v in zip(rows,V):
   if not v:continue
   val+=k*v
   for y in points(q):C[y]+=v
   if x>=0:C[x]+=v
  cap=max(C)
  if val>s*cap:
   return dict(ids=ids,s=s,lp=r.fun,cap=cap,val=val,cyclecuts=sum(x<0 for q,x,k,ws in rows),weights=[(x,ws,v) for (q,x,k,ws),v in zip(rows,V) if v],A=list(points(a)),status='CERT')
 return dict(ids=ids,s=s,lp=r.fun,cyclecuts=sum(x<0 for q,x,k,ws in rows),status='NO_CERT')
if __name__=='__main__':
 for ids,a in classes(sys.argv[1]):print(json.dumps(solve(ids,a)),flush=True)
