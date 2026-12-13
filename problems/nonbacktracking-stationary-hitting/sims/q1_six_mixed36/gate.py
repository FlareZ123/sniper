"""Exact necessary boundary gate, six nonmajority spokes. No hidden graph-order bound."""
from count import profiles,h,f,phi
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache
import sys

def run(d, printres=False):
 stats=Counter(); survivors=[]
 a=F(1,d); R3=F(2,3)-a
 for b,R,c,C,diag,kmin,fmax in profiles(d):
  base=[(x-1)*fmax[i] for i,x in enumerate(b)]
  gains=[[h(b[i],b[j])-fmax[i] if i!=j else F(0) for j in range(6)] for i in range(6)]
  allowed_hidden=[r for r in range(3,d) if phi(r)>phi(d)+(1-F(12,d))/C]
  def maxmult(i,j):return 1 if b[i]!=b[j] or b[i]==3 else min(b[i]-1,b[j]-1)
  @lru_cache(None)
  def mu(r,e,s,f):
   T=F(2,3)-F(1,r); V=F(2,3)-F(1,s)
   return r*(F(1,3)+e*(T+R3)-R3*T*f/V)
  @lru_cache(None)
  def local_cubic(direct):
   if not direct:return None
   r,e=direct[0]
   if len(direct)==2:
    s,f=direct[1]; u=mu(r,e,s,f)
    opts=[(s,f,u)] if u==mu(s,f,r,e) else []
   else:
    opts=[]
    for s in allowed_hidden:
     for f in (1,2) if s==3 else (1,):
      u=mu(r,e,s,f)
      opts.append((s,f,u))
   ans=set()
   for s,f,u in opts:
    if u<=0 or (d*u).denominator!=1 or (6*u).denominator!=1 or 12*u<sum(b)+6:continue
    m=int(d*u); eps=1/F(m)
    if len(direct)==1:
     T=F(2,3)-F(1,s); V=F(2,3)-F(1,r)
     g=R3*(1-R3-eps)+T*(1-R3-T)-eps*T*(1+f+R3*(f/T-e/V))
     if g<1/C+1/(s*h(s,3)) or g*(1-F(12,d)+6*eps)>phi(s)-phi(d):continue
    ans.add(m)
   return frozenset(ans)
  def sat_m(i):
   T=sum(arr[i][j]*h(b[i],b[j])*(F(1,b[i])-F(1,b[j])) for j in range(6) if arr[i][j]);L=sum(arr[i][j]*lab[i][j] for j in range(6))
   if T==1:return set()
   u=F(2+L-T,2*(1-T))
   if u<=0 or (d*u).denominator!=1 or (6*u).denominator!=1 or 12*u<sum(b)+6:return set()
   return {int(d*u)}
  def intersect(M,N):return N if M is None else M if N is None else M&N
  def filter_m(M):
   if M is None:return M
   return frozenset(m for m in M if all(R[i]*(1-R[i]-F(1,m))>=1/C+(1-c[i]/C)**2/(c[i]+cap[i]-c[i]*c[i]/C) for i in range(6)))
  arr=[[0]*6 for i in range(6)];lab=[[0]*6 for i in range(6)];left=[x-1 for x in b]; cap=base.copy()
  def walk(i,j,M):
   if i==6:
    stats['local_pass']+=1
    seen=set()
    for i0 in range(6):
     if i0 in seen:continue
     st=[i0]; comp={i0}
     while st:
      x=st.pop()
      for y in range(6):
       if arr[x][y] and y not in comp:comp.add(y);st.append(y)
     seen|=comp
     if len(comp)<6 and all(left[x]==0 for x in comp):stats['isolated_saturated']+=1;return
    lengths=6+sum(arr[i][j]*lab[i][j] for i in range(6) for j in range(i+1,6))+sum(left)
    if M is not None:
     M=frozenset(m for m in M if (6*m>=d*lengths) and (sum(left)>0 or 6*m==d*lengths))
     if not M:stats['budget']+=1;return
     M=filter_m(M)
     if not M:stats['exactcap']+=1;return
    stats['resid']+=1
    survivors.append((b,tuple(tuple(arr[i]) for i in range(6)),tuple(tuple(lab[i]) for i in range(6)),M))
    return
   if j>=6:
    if cap[i]<=kmin[i]:return
    if b[i]==3:
     direct=tuple(sorted((b[k],lab[i][k]) for k in range(6) if arr[i][k]))
     M=intersect(M,local_cubic(direct))
     if M is not None and not M:stats['cubic_arith_prune']+=1;return
    if left[i]==0:
     M=intersect(M,sat_m(i))
     if M is not None and not M:stats['sat_arith_prune']+=1;return
    if M is not None:
     M=frozenset(m for m in M if R[i]*(1-R[i]-F(1,m))>=1/C+(1-c[i]/C)**2/(c[i]+cap[i]-c[i]*c[i]/C))
     if not M:stats['early_exactcap']+=1;return
    walk(i+1,i+2,M);return
   gs=[]
   for k in range(j,6):
    n=min(left[i],left[k],maxmult(i,k))
    if gains[i][k]>0:gs.extend([gains[i][k]]*n)
   gs.sort(reverse=True)
   if cap[i]+sum(gs[:left[i]])<=kmin[i]:return
   n=min(left[i],left[j],maxmult(i,j))
   for w in range(n+1):
    left[i]-=w;left[j]-=w;cap[i]+=w*gains[i][j];cap[j]+=w*gains[j][i];arr[i][j]=arr[j][i]=w
    for e in ((0,) if w==0 else (2,) if w>1 else (1,2) if b[i]==b[j] else (1,)):
     if any(b[k]==b[j] and all((arr[t][k],lab[t][k])==(arr[t][j],lab[t][j]) for t in range(i)) and 3*arr[i][k]+lab[i][k]>3*w+e for k in range(i+1,j)):continue
     lab[i][j]=lab[j][i]=e
     walk(i,j+1,M)
    left[i]+=w;left[j]+=w;cap[i]-=w*gains[i][j];cap[j]-=w*gains[j][i];arr[i][j]=arr[j][i]=lab[i][j]=lab[j][i]=0
  walk(0,1,None)
 print(d,dict(stats),'profiles',Counter(x[0] for x in survivors),flush=True)
 if printres:
  for x in survivors[:20]:print(x)
 return survivors
if __name__=='__main__':
 for d in map(int,sys.argv[1:]):run(d)
