#!/usr/bin/env python3
"""Exact incidence-polytope and spectral residual screens for fixed r."""
from affine_enclose import rref,solve,affine
from fractions import Fraction as F
from itertools import combinations, permutations,product
from collections import Counter,defaultdict
import json,sys,time

def rank(A):
 if not A or not A[0]:return 0
 rr,piv=rref([list(row)+[0]for row in A],len(A[0]));assert rr is not None
 return len(piv)

def independent_rows(A):
 # Determine independent row indices using exact rank of transpose.
 if not A or not A[0]:return []
 rr,piv=rref([list(row)+[0]for row in zip(*A)],len(A));assert rr is not None
 return list(piv)

def vertices(A,b):
 n=len(A[0]);ix=independent_rows(A);rk=len(ix)
 # Ensure rhs consistent with the row dependencies.
 rr,piv=rref([list(row)+[y]for row,y in zip(A,b)],n)
 if rr is None:return []
 A0=[A[i]for i in ix];b0=[b[i]for i in ix]
 out=set()
 for js in combinations(range(n),rk):
  sol=solve([[row[j]for j in js]for row in A0],b0)
  if sol is not None and min(sol)>=0:
   v=[F(0)]*n
   for j,x in zip(js,sol):v[j]=x
   assert all(sum(x*y for x,y in zip(row,v))==z for row,z in zip(A,b))
   out.add(tuple(v))
 return list(out)

def possible(w):
 r=len(w);ns=[tuple((X>>i)&1 for i in range(r))for X in range(1,(1<<r)-1)if sum(w[i]for i in range(r)if X>>i&1)==r]
 ns=[x for x in ns if all(wi!=1 or xi for wi,xi in zip(w,x))]
 for a,wa in enumerate(w):
  if wa==r:ns=[x for x in ns if x[a] or all(wb!=F(r,r-1) or x[b]for b,wb in enumerate(w))]
 if not ns:return [],[]
 A=[[1]*len(ns)]+[[x[i]for x in ns]for i in range(r)];b=[F(1)]+[1/x for x in w];vs=vertices(A,b)
 good=[i for i in range(len(ns))if any(v[i] for v in vs)]
 return [ns[i]for i in good],[tuple(v[i]for i in good)for v in vs]

def perms_same(w):
 r=len(w);gs=[]
 for x in sorted(set(w)):gs.append([i for i,z in enumerate(w)if z==x])
 es=list(combinations(range(r),2));out=[]
 for t in product(*(permutations(g)for g in gs)):
  p=list(range(r))
  for g,h in zip(gs,t):
   for a,b in zip(g,h):p[a]=b
  out.append([es.index(tuple(sorted((p[a],p[b]))))for a,b in es])
 return out

def orbit_reps(ms,w):
 ps=perms_same(w);rem=set(ms);out=[]
 while rem:
  m=min(rem);bs=[i for i in range(len(ps[0]))if m>>i&1];orb={sum(1<<p[i]for i in bs)for p in ps}
  assert orb<=rem or orb<=set(ms)
  out.append((m,len(orb)));rem-=orb
 assert sum(n for m,n in out)==len(set(ms))
 return out

def gram_kernel(w,ns,H):
 r=len(w);rr,piv=rref([[wi*xi-1 for wi,xi in zip(w,x)]+[0]for x in ns],r);_,N,_=affine(rr,piv,r)
 E=set(H);missing=[(i,j)for i,j in combinations(range(r),2)if(i,j)not in E];A=[];b=[]
 for v in zip(*N):
  for i in range(r):
   A.append([v[j if i==k else k]if i in(k,j)else 0 for k,j in missing]);b.append(-(w[i]-1)*v[i])
 rr,piv=rref([row+[y]for row,y in zip(A,b)],len(missing))
 return rr is not None

def cov_bound_ok(c,w1,w2,beta):
 d=(w1-1)*(w2-1)
 if d==0:return c==0
 # |C_ab| <= (1-a_tau) sqrt(d) with a_tau + 1/a_tau=2+tau.
 # q=c^2/d <= tau*(1-sqrt(q)); square only when tau>=q.
 q=c*c/d;tau=(1-beta)/beta
 return q<=tau and (tau-q)**2>=tau*tau*q

def main(path,out):
 start=time.monotonic();cnt=Counter();orbits=Counter();remaining=[]
 for row in map(json.loads,open(path)):
  assert all(F(a)==F(b)for a,b in row['box']);w=tuple(F(a)for a,b in row['box']);r=len(w);es=list(combinations(range(r),2));A=sum(1/x for x in w);ns,vs=possible(w)
  print('weight',tuple(map(str,w)),'possible',len(ns),'vertices',len(vs),'masks',len(row['masks']),flush=True)
  if not ns:cnt['incidence']+=len(row['masks']);continue
  # Pairwise exact range over probability polytope vertices.
  rng={}
  for a,b in es:
   cs=[w[a]*w[b]*sum(v[i]for i,x in enumerate(ns)if x[a]and x[b])-1 for v in vs];l,h=min(cs),max(cs);rng[a,b]=F(0)if l<=0<=h else min(abs(l),abs(h))
  for m,mult in orbit_reps(row['masks'],w):
   H=[e for i,e in enumerate(es)if m>>i&1];h=sum(w[a]+w[b]for a,b in H);e=sum(w[a]*w[b]for a,b in H);beta=r*(3+A)/(h+r)
   assert (2+A)/(r+2)<=beta<=1 and 2*beta*e==sum(w)+r*r+r/beta
   status=None
   if any(not cov_bound_ok(rng[a,b],w[a],w[b],beta)for a,b in H):status='covariance_bound'
   elif not gram_kernel(w,ns,H):status='kernel'
   elif beta==1:
    M=[[1]*len(ns)]+[[x[i]for x in ns]for i in range(r)]+[[x[a]*x[b]for x in ns]for a,b in H];b=[F(1)]+[1/x for x in w]+[1/(w[a]*w[b])for a,b in H]
    if not vertices(M,b):status='covariance_joint'
   if status is None:
    status='residual';remaining.append({'w':list(map(str,w)),'mask':m,'beta':str(beta),'mult':mult,'ns':[sum(x<<i for i,x in enumerate(a))for a in ns]});print('RESIDUAL',remaining[-1],flush=True)
   cnt[status]+=mult;orbits[status]+=1
 print('counts',cnt,'orbits',orbits,'seconds',round(time.monotonic()-start,1),flush=True)
 with open(out,'w')as f:json.dump(remaining,f)
if __name__=='__main__':main(sys.argv[1],sys.argv[2])
