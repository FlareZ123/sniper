#!/usr/bin/env python3
"""Exploratory LP with finite suffix and prefix count offsets; not a proof."""
from itertools import product
from functools import lru_cache
from fractions import Fraction
import json
import numpy as np
from scipy.optimize import linprog
from shifted_k3_stage_lp_diagnostic_agent48 import block,PERMS,ARCS

def state(w):
 u=[0]*6;seen=set();cnt=[0]*3
 for x in reversed(w):
  for a,(i,j) in enumerate(ARCS):
   if x==i:u[a]=max(0,u[a]-1)
   elif x==j and x in seen:u[a]+=1
  seen.add(x);cnt[x]+=1
 return tuple(u),tuple(c-min(cnt) for c in cnt)

@lru_cache(None)
def paths(u):
 trans={};loops={};pending=[u]
 while pending:
  v=pending.pop()
  if v in trans:continue
  trans[v]={};loops[v]=[]
  for p in PERMS:
   w,a=block(v,p)
   if w==v:loops[v].append((p,a))
   else:trans[v][w]=p;pending.append(w)
 out=[]
 def dfs(v,path,route):
  if not trans[v]:
   cols=[(z,p,a)for z in path for p,a in loops[z]]
   out.append((cols,route))
  for w,p in trans[v].items():dfs(w,path+[w],route+[(p,w)])
 dfs(u,[u],[])
 return out

def main():
 starts={}
 for n in range(3,10):
  for w in product(range(3),repeat=n):
   if set(w)!=set(range(3)):continue
   # canonical reverse first appearances
   order=[]
   for x in reversed(w):
    if x not in order:order.append(x)
   if order!=[0,1,2]:continue
   u,c=state(w)
   if max(u[0]+u[2],u[1]+u[4],u[3]+u[5])>1:continue
   starts.setdefault((u,c),w)
 best=[];total=0
 for (u,c0),w in starts.items():
  for cols,route in paths(u):
   base=np.array([a for z,p,a in cols],dtype=float).T
   for cf in product(range(4),repeat=3):
    if min(cf)!=0:continue
    A=base+np.array([3*(cf[j]-cf[i])for i,j in ARCS])[:,None]
    rhs=np.array([1+c0[i]+cf[i]-c0[j]-cf[j]for i,j in ARCS])
    r=linprog([-3]*len(cols),A_ub=A,b_ub=rhs,bounds=(0,None),method='highs')
    total+=1
    if not r.success:continue
    ratio=-r.fun
    if ratio>3.75+1e-8:
     used=[{'state':z,'word':''.join(str(t+1)for t in p),'cost':a,'x':str(Fraction(float(x)).limit_denominator(10000))}for x,(z,p,a)in zip(r.x,cols)if x>1e-8]
     best.append({'ratio':ratio,'suffix':''.join(str(t+1)for t in w),'c0':c0,'prefix_counts':cf,'route':route,'used':used})
 print(json.dumps({'starts':len(starts),'lp_count':total,'improvements':sorted(best,key=lambda r:-r['ratio'])[:10]},indent=2))

if __name__=='__main__':main()
