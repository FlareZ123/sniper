"""Third retained layer for residual structures; rational witness exclusions."""
from fractions import Fraction as F
from itertools import product,combinations
from collections import Counter
import numpy as np
from count import h,phi
from fastshort import energy_gate
from deepedges import DeepGate
from short import inv
from refine import cubic_g

def partitions(xs):
 if not xs:yield ();return
 x=xs[0]
 for ps in partitions(xs[1:]):
  yield ((x,),)+ps
  for i,p in enumerate(ps):yield ps[:i]+((x,)+p,)+ps[i+1:]

def check(P,g,ed,groups,rs,extra=(),complete=False,unassigned=()):
 D=DeepGate(P,g);n=D.N;N=n+len(groups);A=np.zeros((N,N));A[:n,:n]=D.A;edges=D.edges.copy();ts=D.ts.copy();adj=[a.copy() for a in D.adj]+[[] for _ in groups];degrees=list(P.b)+D.r+list(rs)
 rem=[r-len(p) for r,p in zip(rs,groups)]
 def edge(i,j,k=1):
  r,s=degrees[i],degrees[j];v=h(r,s);c=k*v;x=float(c);A[i,i]+=x;A[j,j]+=x;A[i,j]-=x;A[j,i]-=x;edges.append((i,j,c));R=1/v;ts.append((i,j,-1,R*(1-R)));adj[i]+=[(j,s,v)]*k;adj[j]+=[(i,r,v)]*k
 for z,w,k in ed:edge(z+7,w+7,k)
 for j,ps in enumerate(groups):
  for z in ps:edge(z+7,n+j)
 for z,w,k in extra:edge(n+z,n+w,k);rem[z]-=k;rem[w]-=k
 for z in range(7,N):
  if degrees[z]!=3:continue
  for (i,s,c),(j,t,e) in combinations(adj[z],2):
   if i==j:continue
   R=1/c;T=1/e;ts.append((i,j,-1,R*(1-R)+T*(1-T)-1/(c*e)))
 R=P.R[0];gz=cubic_g(P.d,3,1,3,1)[0];ga=P.g[0][0]
 for j,ps in enumerate(groups):
  r=rs[j];c=h(3,r);H=6+c
  for z in ps:
   a=sum(g[z][1]);gw=(H*gz-2-3*(a*ga+(2-a)*gz)+F(4,3)+F(1,3)+F(1,r))/c
   slope=(-H*F(2,3)+3*a*R+3*(2-a)*(2*R+1)-3)/c
   ts.append((n+j,None,1,gw+max(F(0),slope)*P.ehi))
  if P.d>14:ts.append((n+j,None,1,(phi(r)-phi(P.d))/(1-F(14,P.d))))
 s=[F(0)]*n+[(1 if complete else 2)*t*h(r,3) for r,t in zip(rs,rem)]
 for z in unassigned:s[z+7]=h(3,3)
 if not energy_gate(A,P.c,edges,s,ts):return False,None
 if complete and not any(rem):
  M=[[F(0)]*N for _ in range(N)]
  for i,c in enumerate(P.c):M[i][i]+=c
  for i,j,c in edges:M[i][i]+=c;M[j][j]+=c;M[i][j]-=c;M[j][i]-=c
  Q=inv(M);ep=[(P.g[i][0]-Q[i][i])/P.R[i] for i in range(7)]
  if len(set(ep))!=1 or ep[0]<=0 or (1/ep[0]).denominator!=1:return False,None
 return True,tuple(rem)

def solve(P,res):
 assert P.b==(3,)*7 and not any(map(sum,P.w))
 out=[];ct=Counter()
 for idx,(g,ed) in enumerate(res):
  rem=[r-sum(n) for r,n in g]
  for z,w,k in ed:rem[z]-=k;rem[w]-=k
  assert any(rem) and all(t<=1 for t in rem) and all(r==3 for r,n in g)
  def rec(left,ps,rs):
   if left:
    z,*tail=left
    for k in range(len(tail)+1):
     for group in combinations(tail,k):
      p=(z,)+group;new=tuple(j for j in tail if j not in group)
      for r in P.rs:
       if r<len(p):continue
       ct['partial_states']+=1
       if check(P,g,ed,ps+(p,),rs+(r,),unassigned=new)[0]:rec(new,ps+(p,),rs+(r,))
    return
   ct['partial_pass']+=1
   remain=[r-len(p) for r,p in zip(rs,ps)];pairs=list(combinations(range(len(ps)),2))
   def walk(i,extra):
    if i==len(pairs):
     ct['leaf']+=1;ok,r=check(P,g,ed,ps,rs,extra,True)
     if ok:out.append((idx,ps,rs,extra,r));ct['survive']+=1
     return
    z,w=pairs[i];kmax=min(remain[z],remain[w]) if rs[z]==rs[w] else min(remain[z],remain[w],1)
    for k in range(kmax+1):
     remain[z]-=k;remain[w]-=k;walk(i+1,extra+((z,w,k),) if k else extra);remain[z]+=k;remain[w]+=k
   walk(0,())
  rec(tuple(i for i,t in enumerate(rem) if t),(),())
  print('LAYER3 case',P.d,idx,dict(ct),'survivors',len(out),flush=True)
 print('LAYER3',P.d,dict(ct),'survivors',len(out),flush=True)
 return out,ct
