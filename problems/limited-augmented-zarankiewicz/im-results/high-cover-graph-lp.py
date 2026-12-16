"""Complete cover-graph census, with exact rational dual validation.

Run python high-cover-graph-lp.py K T (N=K+T); scipy/NumPy required only
to discover duals. For K=8,9,10 and T=3 all graph representatives are
enumerated. The exact inequality check, not floating optimizer status,
certifies the upper bound.
"""
from itertools import combinations, combinations_with_replacement, permutations
import numpy as np
from scipy.optimize import linprog
from fractions import Fraction as Q
import sys,time,math

def comps(n,t):
 if t==1:yield (n,);return
 for x in range(n+1):
  for y in comps(n-x,t-1):yield (x,)+y

def reps(k,t):
 # One fixed size-k independent set A, its cover B of size t.
 # Group A columns by their subset of B neighbours; enumerate
 # all weak compositions and all graphs on B, modulo B permutations.
 ts=list(combinations(range(t),2));inv={e:i for i,e in enumerate(ts)}
 ps=[]
 for p in permutations(range(t)):
  pp=[sum(1<<p[j] for j in range(t) if x>>j&1) for x in range(1<<t)]
  pq=[inv[tuple(sorted((p[i],p[j])))] for i,j in ts]
  ps.append((pp,pq))
 for c in comps(k,1<<t):
  for e in range(1<<len(ts)):
   x=(c,e);canonical=True
   for p,q in ps:
    cc=[0]*len(c)
    for i,a in enumerate(c):cc[p[i]]=a
    ee=sum(1<<q[i] for i in range(len(ts)) if e>>i&1)
    if (tuple(cc),ee)<x:canonical=False;break
   if canonical:yield c,e

def model(k,t,c,e):
 n=k+t;gs=[i for i in range(1<<t) if c[i]];g=[c[i] for i in gs]+[1]*t;G=len(g);a=len(gs)
 edge=[(i,a+j) for i,s in enumerate(gs) for j in range(t) if s>>j&1]
 edge += [(a+i,a+j) for bit,(i,j) in enumerate(combinations(range(t),2)) if e>>bit&1]
 rows=[]
 for b in range(1<<t):
  if any(b>>i&1 and b>>j&1 for bit,(i,j) in enumerate(combinations(range(t),2)) if e>>bit&1):continue
  cap=[c[i] if not (i&b) else 0 for i in gs];need=k-b.bit_count()
  if sum(cap)<need:continue
  for rem in comps(sum(cap)-need,a):
   if any(x>y for x,y in zip(rem,cap)):continue
   r=tuple(y-x for x,y in zip(rem,cap))+tuple((b>>j)&1 for j in range(t))
   for j,x in enumerate(r):
    if x:
     rr=list(r);rr[j]-=1;rows.append(rr)
 # All rows of size <=2t may be represented by one padded class.
 sizes=list(range(k,2*t,-1))+[2*t];C=len(sizes);H=len(rows)
 # High row-base type counts, lower-class row counts, constrained
 # column-group pairs, free pairs by row class, free high consumption.
 pair=[];free=[]
 for i,j in combinations_with_replacement(range(C),2):
  s,r=sizes[i],sizes[j]
  if s+r+k>2*n:
   for u,v in edge:
    pair.append((i,u,j,v))
    if i!=j:pair.append((i,v,j,u))
  else:free.append((i,j))
 Z=H+C-1;P=Z;F=P+len(pair);U=F+len(free);N=U+G
 obj=np.zeros(N);obj[:H]=-(k-1)
 for i in range(1,C):obj[H+i-1]=-(sizes[i]-1)
 eq=[];be=[];ineq=[];bu=[]
 a0=np.zeros(N);a0[:Z]=1;eq.append(a0);be.append(1)
 use=np.zeros((C,G,N));freeuse=np.zeros((C,N))
 for z,(i,u,j,v) in enumerate(pair):use[i,u,P+z]+=1;use[j,v,P+z]+=1
 for z,(i,j) in enumerate(free):freeuse[i,F+z]+=1;freeuse[j,F+z]+=1
 for j in range(G):
  a0=use[0,j].copy();a0[:H]=[-r[j] for r in rows];a0[U+j]=1;eq.append(a0);be.append(0)
 a0=freeuse[0].copy();a0[U:]=-1;eq.append(a0);be.append(0)
 for i in range(1,C):
  a0=use[i].sum(axis=0)+freeuse[i];a0[H+i-1]=-(sizes[i]-1);eq.append(a0);be.append(0)
  for j in range(G):
   a0=use[i,j].copy();a0[H+i-1]=-g[j];ineq.append(a0);bu.append(0)
 return obj,np.array(eq),np.array(be),np.array(ineq),np.array(bu)

def check(obj,E,b,A,d,r):
 # Minimization dual: y_eq free, z_ub<=0, E.T*y+A.T*z<=obj.
 y=[Q(float(x)).limit_denominator(1000000) for x in r.eqlin.marginals]
 z=[Q(float(x)).limit_denominator(1000000) for x in r.ineqlin.marginals]
 assert all(x<=0 for x in z)
 den=math.lcm(*(x.denominator for x in y+z))
 Yi=[int(x*den) for x in y];Zi=[int(x*den) for x in z]
 # Exact scaled-integer matrix products, with explicit overflow checks.
 assert max(abs(x) for x in Yi+Zi)*max(len(Yi)+len(Zi),len(obj))*max(2,abs(E).max(),abs(A).max(),abs(obj).max())<2**62
 assert max(abs(obj))*den<2**62
 Y=np.array(Yi,dtype=np.int64);Z=np.array(Zi,dtype=np.int64)
 assert np.all(E.astype(np.int64).T@Y+A.astype(np.int64).T@Z<=obj.astype(np.int64)*den)
 return -Q(int(b.astype(np.int64)@Y+d.astype(np.int64)@Z),den*2)

def run(k,t):
 assert t==3 and k in (8,9,10)
 s=time.time();best=Q(0);bad=0;num=0
 target={8:Q(63,20),9:Q(7,2),10:Q(42,11)}[k]
 for c,e in reps(k,t):
  obj,E,b,A,d=model(k,t,c,e)
  r=linprog(obj,A_ub=A,b_ub=d,A_eq=E,b_eq=b,bounds=(0,None),method='highs');assert r.success
  val=check(obj,E,b,A,d,r)
  if val>best:best=val;print('best',best,c,e,'at',num,'time',time.time()-s,flush=True)
  if val>target:bad+=1
  num+=1
  if num%1000==0:print('at',num,'bad',bad,'best',best,'elapsed',time.time()-s,flush=True)
 print('DONE',num,'bad',bad,'best',best,flush=True)
 return num,bad,best
if __name__=='__main__':
 assert __debug__
 k,t=map(int,sys.argv[1:]);num,bad,best=run(k,t)
 assert not bad
