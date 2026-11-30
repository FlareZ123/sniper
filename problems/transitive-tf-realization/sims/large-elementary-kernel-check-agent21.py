#!/usr/bin/env python3
"""Exact nonsplit elementary-kernel witness and finite two-choice lemma checks."""
from itertools import product
from pathlib import Path
import runpy, random
import numpy as np
D=Path(__file__).parent
G=runpy.run_path(str(D/"large-abelian-kernel-check-agent21.py"));Group=G["Group"];check_full=G["check_full"]
refine=runpy.run_path(str(D/"large-inverted-cyclic-check-agent21.py"))["refine"]

BASE=[0,32,35,45,58,44,27,40,46,39,10,20,7,61,34,41] # Agent 43, rank-six Haar set

def periodic_exact(N,t,extra,rng):
 canon=lambda x:min(x,N.add(x,t));C=sorted({canon(x) for x in N.vals});idx={x:i for i,x in enumerate(C)}
 assert len(C)==64
 D=np.array([[idx[canon(N.add(x,y))] for y in C] for x in C],np.int32)
 for trial in range(5000):
  S=set(BASE)
  if extra:S.update(rng.sample(sorted(set(range(64))-S),extra))
  U=np.array([i in S for i in range(64)],np.uint8)
  if refine(U[D])[0]==128:
   V={x for x in N.vals if idx[canon(x)] in S};assert N.periods(V)=={t};return V
 raise AssertionError('no exact subset')

def elementary_witness():
 rng=random.Random(601);N=Group((2,)*7);B=Group((4,)+(2,)*7);z=N.zero
 zeta=(1,0,0,0,0,0,0);d=(0,1,0,0,0,0,0);w=(0,0,1,0,0,0,0)
 t1=N.add(w,N.add(zeta,d));Q=list(product(range(2),repeat=2))
 lift=lambda q,u:(q[0]+2*u[0],q[1])+u[1:]
 beta=lambda x:(-x[0]%4,x[1],x[2]^(x[0]%2))+x[3:]
 L0={z,N.add(zeta,d),w,t1}
 T=L0|set(rng.sample(sorted(set(N.vals)-L0),29));assert len(T)==33
 def periodic(t,k):
  C=sorted({min(x,N.add(x,t)) for x in N.vals});U=set(rng.sample(C,k));return U|N.translate(U,t)
 R={(0,0):set(N.vals)-T,(0,1):set(rng.sample(N.vals,5)),(1,0):periodic(d,3),(1,1):periodic(d,5)}
 W={(0,0):periodic_exact(N,w,0,rng),(1,0):periodic_exact(N,t1,1,rng),(0,1):periodic(w,3),(1,1):periodic(t1,5)}
 assert len(set(map(len,R.values())))==4 and len(set(map(len,W.values())))==4
 assert N.n-2*len(T)>4*max(len(R[q]) for q in Q if q!=(0,0))
 for q in Q:
  assert N.periods(R[q])==({d} if q[0] else set())
  assert N.periods(W[q])==({t1} if q[0] else {w})
 Rset={lift(q,u) for q in Q for u in R[q]};Wset={lift(q,u) for q in Q for u in W[q]}
 check_full(B,beta,lift((0,0),w),B.zero,Rset,Wset)

def exhaustive_lemma(dims):
 G=Group(dims);n=G.n;pts=G.vals;idx={x:i for i,x in enumerate(pts)};I=np.arange(n)
 A=np.array([[idx[G.add(x,y)] for y in pts]for x in pts]);neg=np.array([idx[G.neg(x)]for x in pts]);tw=A[I,I]
 ords=[{i for i,x in enumerate(pts) if all((d*z)%k==0 for z,k in zip(x,dims))} for d in dims]
 count=cases=0
 for images in product(*ords):
  b=np.zeros(n,dtype=int)
  for j,u in enumerate(images):
   U=np.zeros(n,dtype=int)
   for step in range(dims[j]-1):
    mask=np.array([x[j]>step for x in pts]);U[mask]=A[U[mask],u]
   b=A[b,U]
  if not np.array_equal(b[b],I) or np.array_equal(b,I):continue
  p=neg[b];K=set(np.flatnonzero(p==I));S=set(np.flatnonzero(tw==0));DD=set(A[p,neg]);Z=set(tw)
  es=[0] if np.array_equal(p,I) else [0,1]
  count+=1
  for w in K:
   th=A[b,w];expect={(0,0,0)}
   if len(Z)==2 and K==S and len(DD)==2:
    zeta=next(iter(Z-{0}));delta=next(iter(DD-{0}))
    if w==zeta:expect.add((1,1,0))
    if w==delta:expect.add((1,1,delta))
   got=set()
   for e,f in product(es,repeat=2):
    M=A[p if e else I,:][:,p if f else I]
    for t in range(n):
     U=A[M,t]
     if np.all((U==A)|(U==th[A])):got.add((e,f,t))
   assert got==expect,(dims,images,w,got,expect)
   cases+=1
 print('two-choice',dims,'nonidentity involutions',count,'shift cases',cases,'PASS',flush=True)

if __name__=='__main__':
 for dims in [(4,), (8,), (4,2), (4,2,2), (4,4), (8,2)]:exhaustive_lemma(dims)
 elementary_witness()
