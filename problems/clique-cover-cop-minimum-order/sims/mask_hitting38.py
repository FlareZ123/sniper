#!/usr/bin/env python3
"""Hitting-mask factorization of the projected aligned core system.
Every selected row is a DISTINCT incidence type, with arbitrary multiplicity.
G_M(r,a) records a feasible projected X witness against this one guard type.
H_M(S) means every selected type in M has some G_M(r,a) with a in S.
Universal residual constraints factor through H, independently of the
number of pairs of row types. No full-game sufficiency claim.
"""
import argparse,itertools as I
from local_sat_common38 import CNF

def points(r,t):return [x for x in range(t) if r>>x&1]
def compat(r,v,full):return bool(r&~v and v&~r and full&~(r|v))

def cells(t,d,w=None,v=None):
 r0=(1<<d)-1; x0=d
 gs={}
 for x in range(t):
  if x==x0:continue
  k=(bool(r0>>x&1),None if w is None else bool(w>>x&1),None if v is None else bool(v>>x&1))
  gs.setdefault(k,[]).append(x)
 return list(gs.values())

def subs(s):
 u=s
 while True:
  yield u
  if u==0:return
  u=(u-1)&s

def gen(t,d,w0=None,v0=None,R_override=None,sym=True,fix=True):
 F=CNF();A=range(t);full=(1<<t)-1;r0=(1<<d)-1
 R=[r for r in range(1<<t) if d<=r.bit_count()<=t-2] if R_override is None else sorted(R_override)
 fixU={r0} if fix else set();fixV=set()
 if w0 is not None:fixU.add(w0)
 if v0 is not None:fixV.add(v0)
 if not fixU|fixV<=set(R):raise ValueError('fixed type absent')
 # Filter impossible rows and witness points using mandatory rows only.
 def witness(r,same,opp):
  return [x for x in A if not r>>x&1 and all(not w>>x&1 or
   ((r&~w).bit_count()>=2 and all(r&~(w|v) for v in opp)) for w in same)]
 def keepU(r):
  return all(compat(r,v,full) for v in fixV) and bool(witness(r,fixU,fixV)) and (not fix or not r>>d&1 or ((r0&~r).bit_count()>=2 and all(r0&~(r|v) for v in fixV)))
 def keepV(v):
  return all(compat(w,v,full) for w in fixU) and bool(witness(v,fixV,fixU)) and (w0 is None or bool(r0&~(w0|v)))
 RU=[r for r in R if keepU(r)];RV=[v for v in R if keepV(v)]
 if not fixU<=set(RU) or not fixV<=set(RV) or (fix and d not in witness(r0,fixU,fixV)):
  F.var();F.cl();return F,None
 U={r:F.var() for r in RU};V={v:F.var() for v in RV}
 Y={(x,r):F.var() for r in RU for x in witness(r,fixU,fixV)}
 Z={(x,v):F.var() for v in RV for x in witness(v,fixV,fixU)}
 for r in sorted(fixU):F.cl(U[r])
 for v in sorted(fixV):F.cl(V[v])
 if fix:F.cl(Y[d,r0])
 if sym:
  for group in cells(t,d,w0,v0):
   for x,y in zip(group,group[1:]):
    def perm(r):return r if ((r>>x)^(r>>y))&1==0 else r^(1<<x)^(1<<y)
    F.lex(list(U.values())+list(V.values()),[U[perm(r)] for r in RU]+[V[perm(v)] for v in RV])
 for r,v in I.product(RU,RV):
  if not compat(r,v,full):F.cl(-U[r],-V[v])
 for M,P in [(U,Y),(V,Z)]:
  for r in M:
   xs=[z for (x,s),z in P.items() if s==r];F.cl(-M[r],*xs)
   for z in xs:F.cl(-z,M[r])
  for a in A:
   F.cl(*(z for r,z in M.items() if r>>a&1));F.cl(*(z for r,z in M.items() if not r>>a&1))
   F.cl(*(z for (x,r),z in P.items() if x==a))
 # Q[a,x] is true when BOTH opposite families admit a projected response
 # adjacent to old robber a, with A guard at x. Actual copies may coincide
 # by incidence type, so only existence is required.
 Q={}
 for a,x in I.product(A,repeat=2):
  if a==x:continue
  Q[a,x]=F.AND(F.OR(z for (xx,r),z in P.items() if xx==x and r>>a&1) for P in [Y,Z])
 G={};H={};Hdata=[]
 false=F.var();F.cl(-false)
 for k,M in enumerate([U,V]):
  for r in M:
   for a in points(full&~r,t):G[k,r,a]=F.AND([M[r]]+[Q[a,x] for x in points(r,t)])
  for s in range(full+1):
   if s.bit_count()<2:H[k,s]=false;continue
   z=F.var();H[k,s]=z;Hdata.append((z,k,s))
   for r,p in M.items():F.cl(-z,-p,*(G[k,r,a] for a in points(s&~r,t)))
  # Monotonicity is compatible with true universal hitting-set semantics.
  for s in range(full+1):
   if s.bit_count()<2:continue
   for a in points(full&~s,t):F.cl(-H[k,s],H[k,s|(1<<a)])
  for a in A:F.cl(*(G[k,r,a] for r in M if not r>>a&1))
 # A one-way gate T(k,w,S) demands that every opposite row has an
 # available common witness in S. For every possible good-point subset u
 # of S, either some good point lies outside u or H[other,u] must hold.
 # Thus the clause for u=S intersect Good(w) forces the desired property.
 T={};Tdata=[]
 def require(k,w,s):
  if (k,w,s) in T:return T[k,w,s]
  if s.bit_count()<2:return false
  z=F.var();T[k,w,s]=z;Tdata.append((z,k,w,s))
  for u in subs(s):F.cl(-z,H[1-k,u],*(G[k,w,a] for a in points(s&~u,t)))
  return z
 for k,(M,P) in enumerate([(U,Y),(V,Z)]):
  # Every pair of guards has a projected safe start.
  for w,p in M.items():F.cl(-p,require(k,w,full&~w))
  for (x,r),y in P.items():
   for w,p in M.items():
    if w>>x&1:F.cl(-y,-p,require(k,w,r&~w))
 return F,(U,V,Y,Z,Q,G,H,Hdata,T,Tdata,false)

def control():
 n=13;D={0,1,4,6};R=range(n)
 def e(c,a,d,b):
  if c==d:return True
  if (d-c)%3==1:return (b-a)%n in D
  return (a-b)%n in D
 def safe(c,r,i,j):return not e(c,r,(c+1)%3,i) and not e(c,r,(c+2)%3,j)
 # Replay actual full aligned evasion before trusting projection.
 for c,i,j in I.product(range(3),R,R):
  assert any(safe(c,r,i,j) for r in R)
  for r in R:
   if not safe(c,r,i,j):continue
   for vac in [(c+1)%3,(c+2)%3]:
    p,q=(vac+1)%3,(vac+2)%3
    for x,y in I.product(R,repeat=2):
     if (e((c+1)%3,i,p,x) and e((c+2)%3,j,q,y)) or (e((c+1)%3,i,q,y) and e((c+2)%3,j,p,x)):
      assert any(e(c,r,vac,t) and safe(vac,t,x,y) for t in R)
 first=[a for a in R if e(1,0,0,a)]
 x=next(a for a in R if a not in first and any(safe(1,0,j,a) for j in R))
 pa=first+[x]+[a for a in R if a not in first and a!=x]
 us={sum(1<<a for a in R if e(1,i,0,pa[a])) for i in R}
 vs={sum(1<<a for a in R if e(2,j,0,pa[a])) for j in R}
 # Full 13-point universe is not needed for this actual graph control.
 F,(U,V,Y,Z,Q,G,H,Hdata,T,Tdata,false)=gen(n,4,R_override=us|vs,sym=False)
 val={z:r in us for r,z in U.items()};val.update({z:r in vs for r,z in V.items()})
 val.update({z:r in us for (x,r),z in Y.items()});val.update({z:r in vs for (x,r),z in Z.items()});val[false]=False
 def lit(x):return val[abs(x)]==(x>0)
 for v,isand,ls in F.gates:val[v]=(all if isand else any)(lit(x) for x in ls)
 for z,k,s in Hdata:
  M=(U,V)[k];val[z]=all(not val[p] or any(val[G[k,r,a]] for a in points(s&~r,n)) for r,p in M.items())
 for z,k,w,s in Tdata:
  ss=sum(1<<a for a in points(s,n) if val[G[k,w,a]])
  val[z]=val[H[1-k,ss]]
 F.evaluate(val);print('control',F.n,len(F.clauses),flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('t',type=int,nargs='?',default=8);p.add_argument('d',type=int,nargs='?',default=2);p.add_argument('out',nargs='?');p.add_argument('--w',type=int);p.add_argument('--v',type=int);p.add_argument('--control',action='store_true');a=p.parse_args()
 if a.control:control()
 else:
  F,ids=gen(a.t,a.d,a.w,a.v);F.write(a.out);print('CNF',F.n,len(F.clauses),a.out,'types',None if ids is None else [len(ids[0]),len(ids[1])],flush=True)
