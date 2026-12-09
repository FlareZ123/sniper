"""Symmetric root certificate from a single maximal ordinary mask.
All inequalities are checked exactly with fractions, without LP tolerances.
"""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from scipy.optimize import linprog

def bound(n,k):
 g=(k,n-k)
 rows=[(a,b) for a in range(k+1) for b in range(n-k+1) if 2<=a+b<=k]
 ep=[(r,t) for r in rows for t in (0,1) if r[t]];idx={e:i for i,e in enumerate(ep)}
 def comp(x,y):
  S,t=x;R,u=y
  if t==u:
   exclusive=(S[t]<g[t] and R[t]<g[t])
   if t==0:exclusive=exclusive and S[0]+R[0]<=g[0]
   if exclusive:return True
   return all(S[z]+R[z]<=g[z]+(z==t) for z in (0,1))
  if S[u]<g[u] and R[t]<g[t]:return True
  if R[t] and all(S[z]+R[z]<=g[z]+(z==t) for z in (0,1)):return True
  if S[u] and all(S[z]+R[z]<=g[z]+(z==u) for z in (0,1)):return True
  return False
 cons=[];rhs=[];N=len(ep)
 for i,j in combinations_with_replacement(range(N),2):
  if not comp(ep[i],ep[j]):continue
  a=[0]*(N+1);a[i]-=1;a[j]-=1;cons.append(a);rhs.append(-1)
 for r in rows:
  for t in (0,1):
   if not r[t]:continue
   a=[0]*(N+1)
   for u in (0,1):
    if r[u]:a[idx[r,u]]=r[u]-(u==t)
   a[N]=-1;cons.append(a);rhs.append(0)
 obj=[0]*N+[1];res=linprog(obj,A_ub=cons,b_ub=rhs,bounds=(0,None),method='highs');assert res.success
 y=[Q(float(x)).limit_denominator(10000000) for x in res.x];assert all(x>=0 for x in y)
 for a,b in zip(cons,rhs):assert sum(x*v for x,v in zip(y,a) if v)<=b
 return y[-1],len(cons)
if __name__=='__main__':
 assert __debug__
 expected={(11,9):Q(85,28),(11,10):Q(27,10),(12,10):Q(10,3),(12,11):Q(290,99),(13,11):Q(161,45),(13,12):Q(77,24),(14,12):Q(85,22),(14,13):Q(492,143),(15,13):Q(271,66),(15,14):Q(26,7),(16,14):Q(57,13),(16,15):Q(154,39),(17,15):Q(421,91),(17,16):Q(135,32)}
 for (n,k),v in expected.items():
  a,b=bound(n,k);assert a==v;print(n,k,a,b,flush=True)
