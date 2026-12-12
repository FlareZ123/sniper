#!/usr/bin/env python3
"""Necessary projected losing-core constraints on distinct incidence row TYPES.
Multiplicities of row types are unbounded: no distinct-type cardinality claim.
All masks of cardinality d..t-2 included, where d is min row into target.
The min row and a full witness are fixed by target/source relabeling.
"""
import argparse,itertools as I
from local_sat_common38 import CNF

def gen(t,d,R_override=None,sym=True):
 F=CNF();A=range(t);full=(1<<t)-1;R=[r for r in range(1<<t) if d<=r.bit_count()<=t-2] if R_override is None else sorted(R_override)
 bit=lambda r,x:bool(r>>x&1)
 pts=lambda r:[x for x in A if bit(r,x)]
 U={r:F.var() for r in R};V={r:F.var() for r in R}
 Y={(x,r):F.var() for r in R for x in A if not bit(r,x)};Z={(x,r):F.var() for r in R for x in A if not bit(r,x)}
 X={};pairs=[];pv={w:[] for w in R};pu={w:[] for w in R}
 for r,v in I.product(R,repeat=2):
  if not (r&~v and v&~r and full&~(r|v)):
   F.cl(-U[r],-V[v]);continue
  pairs.append((r,v));pv[r].append(v);pu[v].append(r)
  xs=[]
  for a in pts(full&~(r|v)):
   z=F.var();X[r,v,a]=z;xs.append(z);F.cl(-z,U[r]);F.cl(-z,V[v])
  F.cl(-U[r],-V[v],*xs)
 for x in A:
  for M,P in [(U,Y),(V,Z)]:
   F.cl(*(M[r] for r in R if bit(r,x)))
   F.cl(*(M[r] for r in R if not bit(r,x)))
   F.cl(*(P[x,r] for r in R if not bit(r,x)))
  F.cl(*(X[r,v,x] for r,v in pairs if (r,v,x) in X))
 for M,P in [(U,Y),(V,Z)]:
  for r in R:
   F.cl(-M[r],*(P[x,r] for x in A if not bit(r,x)))
   for x in A:
    if not bit(r,x):F.cl(-P[x,r],M[r])
 # Fix a globally minimal row and one of its full witnesses.
 r0=(1<<d)-1;F.cl(U[r0]);F.cl(Y[d,r0])
 # Lex-leader under adjacent transpositions within the support and outside
 # the fixed witness. A minimum under the full allowed group satisfies all.
 for group in ([list(range(d)),list(range(d+1,t))] if sym else []):
  for x,y in zip(group,group[1:]):
   def perm(r):return r if bit(r,x)==bit(r,y) else r^(1<<x)^(1<<y)
   left=[M[r] for M in [U,V] for r in R];right=[M[perm(r)] for M in [U,V] for r in R]
   F.lex(left,right)
 # Universal ordinary-arrival support. T[w,S] requires every selected
 # opposite guard to permit some X[w,v] in residual S. Reuse T for all r,x
 # with r\w=S. One-way gate suffices since T is forced only when needed.
 guards=[]
 for M,N,P,partners,flip in [(U,V,Y,pv,False),(V,U,Z,pu,True)]:
  T={}
  for w,r in I.product(R,repeat=2):
   xs=pts(w&~r)
   if not xs:continue
   S=r&~w
   if S.bit_count()<2:
    for x in xs:F.cl(-P[x,r],-M[w])
    continue
   if (w,S) not in T:
    z=F.var();T[w,S]=z;guards.append((z,w,S,partners[w],flip))
    for v in partners[w]:
     F.cl(-z,-N[v],*(X[(v,w,a) if flip else (w,v,a)] for a in pts(S&~v)))
   for x in xs:F.cl(-P[x,r],-M[w],T[w,S])
 # Every possible X state has projected adjacent responses at every cop
 # destination x in either source neighborhood. Two actual vertices may
 # share the same incidence type, so only one type is forced here.
 Q={}
 for P,k in [(Y,0),(Z,1)]:
  for x,a in I.product(A,repeat=2):
   if x!=a:Q[k,x,a]=F.OR(P[x,r] for r in R if bit(r,a) and not bit(r,x))
 for (r,v,a),z in X.items():
  for x in pts(r|v):
   F.cl(-z,Q[0,x,a]);F.cl(-z,Q[1,x,a])
 return F,(U,V,X,Y,Z,guards)

def control():
 n=13;D={0,1,4,6};R=range(n)
 def edge(c,a,d,b):
  if c==d:return True
  if (d-c)%3==1:return (b-a)%n in D
  return (a-b)%n in D
 def safe(c,r,i,j):return not edge(c,r,(c+1)%3,i) and not edge(c,r,(c+2)%3,j)
 # Confirm full aligned evasion for every safe state of this actual graph.
 for c,i,j in I.product(range(3),R,R):
  assert any(safe(c,r,i,j) for r in R)
  for r in R:
   if not safe(c,r,i,j):continue
   for vac in [(c+1)%3,(c+2)%3]:
    p,q=(vac+1)%3,(vac+2)%3
    for x,y in I.product(R,repeat=2):
     if (edge((c+1)%3,i,p,x) and edge((c+2)%3,j,q,y)) or (edge((c+1)%3,i,q,y) and edge((c+2)%3,j,p,x)):
      assert any(edge(c,r,vac,t) and safe(vac,t,x,y) for t in R)
 # The min row at B_0 and its witness A_d are distinguished.
 first=[a for a in R if edge(1,0,0,a)]
 x=next(a for a in R if a not in first and any(safe(1,0,j,a) for j in R))
 pa=first+[x]+[a for a in R if a not in first and a!=x]
 us={sum(1<<a for a in R if edge(1,i,0,pa[a])) for i in R}
 vs={sum(1<<a for a in R if edge(2,j,0,pa[a])) for j in R}
 # The control uses only the actual support universe, not all 13-point masks.
 # No lex leaders are imposed in this restricted universe.
 F,(U,V,X,Y,Z,guards)=gen(n,4,us|vs,False)
 val={z:r in us for r,z in U.items()};val.update({z:r in vs for r,z in V.items()})
 val.update({z:r in us and v in vs for (r,v,a),z in X.items()})
 val.update({z:r in us for (x,r),z in Y.items()});val.update({z:r in vs for (x,r),z in Z.items()})
 for z,w,S,partners,flip in guards:
  val[z]=all(not val[(U if flip else V)[v]] or any(val[X[(v,w,a) if flip else (w,v,a)]] for a in R if S>>a&1 and not v>>a&1) for v in partners)
 F.evaluate(val)
 print('control support sizes',len(us),len(vs),'variables',F.n,'clauses',len(F.clauses))

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('t',type=int,nargs='?',default=7);p.add_argument('d',type=int,nargs='?',default=2);p.add_argument('out',nargs='?');p.add_argument('--control',action='store_true');a=p.parse_args()
 if a.control:control()
 else:
  F,ids=gen(a.t,a.d);F.write(a.out);print('CNF',F.n,len(F.clauses),a.out,flush=True)
