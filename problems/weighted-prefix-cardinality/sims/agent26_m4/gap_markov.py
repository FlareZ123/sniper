"""Finite-state gap pressure for arbitrary marker exponent (including absent).
Proof: row-substochastic gap laws and normalized-list multiplicity bound.
Numerical search proposes rational laws only; certificate uses exact Fraction
matrices. No numerical eigenvalue is a proof.
"""
from fractions import Fraction as F
from functools import lru_cache
import numpy as np
from scipy.optimize import minimize

@lru_cache(None)
def word_info(w):
 c=w.strip('b');l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'))
 gaps=tuple(len(s) for s in c[1:-1].split('a')) if c.count('a')>1 else ()
 assert len(gaps)==c.count('a')-1
 return l,r,gaps

def iid_contrib(w,p,m,R):
 l,r,g=word_info(w);z=np.prod([p[k] if k<len(p) else 0 for k in g])
 out=np.zeros((R,R));out[:,r]=[z*sum(p[k] for k in (range(t+l,len(p),m) if m else [t+l]) if k<len(p)) for t in range(R)]
 return out

def iid_float_model(words,weights,p,m,R):
 H=np.array([[sum(p[k] for k in (range(t+l,len(p),m) if m else [t+l]) if k<len(p)) for l in range(R)] for t in range(R)])
 z=np.zeros((R,R))
 for w,v in zip(words,weights):
  if v==0:continue
  l,r,g=word_info(w);z[l,r]+=v*np.prod([p[k] if k<len(p) else 0 for k in g])
 return H@z

def best_iid(words,weights,m,R,G=12,starts=5):
 assert all('a' in w for w in words) and len(words)==len(weights)
 weights=np.array(weights,dtype=float)
 rng=np.random.default_rng(20261210)
 def matrix(p):return iid_float_model(words,weights,p,m,R)
 def fun(p):return -max(abs(np.linalg.eigvals(matrix(p))))
 best=None
 seeds=[]
 for x in [0.55,0.65,0.7,0.75,0.8]:
  p=(1-x)**np.arange(G+1);p=p/p.sum();seeds.append(p)
 for i in range(starts):seeds.append(rng.dirichlet(np.array([5]+[0.5]*G)))
 for seed in seeds:
  sol=minimize(fun,seed,bounds=[(0,1)]*(G+1),constraints=[{'type':'eq','fun':lambda x:x.sum()-1}],method='SLSQP',options={'maxiter':80,'ftol':1e-8})
  if best is None or sol.fun<best[0]:best=(sol.fun,sol.x)
 p=best[1];q=np.maximum(np.round(p*10**6),0).astype(int);q[0]+=10**6-q.sum();assert min(q)>=0
 return -best[0],tuple(int(v) for v in q)

def matmul(A,B):
 n=len(A);return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def matadd(A,B):return [[a+b for a,b in zip(u,v)] for u,v in zip(A,B)]
def ident(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def zeros(n):return [[0]*n for _ in range(n)]

def exact_transfer(w,P,m,R):
 """P[g] is a matrix of nonnegative rational probabilities. States (r,s)."""
 l,r,g=word_info(w);n=len(P[0]);Z=ident(n)
 assert l<R and r<R
 for k in g:Z=matmul(Z,P[k] if k<len(P) else zeros(n))
 T=zeros(R*n)
 for t in range(R):
  H=zeros(n)
  for k in (range(t+l,len(P),m) if m else [t+l]):
   if k<len(P):H=matadd(H,P[k])
  A=matmul(H,Z)
  for i in range(n):
   for j in range(n):T[t*n+i][r*n+j]=A[i][j]
 return T

def exact_rows(base,V,P,m,R,q,S=None,t=0):
 """Return exact disjunctive rows: at least one row is <= 1.
 Also return a single valid linear row, the coordinatewise minima.
 q is strictly positive on S. All base words containing a go into fixed blocks.
 """
 n=len(P[0]);N=R*n
 assert all(len(A)==n and all(len(r)==n and min(r)>=0 for r in A) for A in P)
 assert all(sum(sum(A[i]) for A in P)<=1 for i in range(n))
 if S is None:S=list(range(N))
 assert S and len(q)==N and all(q[i]>0 for i in S)
 T=zeros(N)
 for w in base:
  if 'a' in w:T=matadd(T,exact_transfer(w,P,m,R))
 K=ident(N);U=ident(N)
 for _ in range(t):U=matmul(U,T);K=matadd(K,U)
 rows=[[] for i in S]
 for w in V:
  M=matmul(K,exact_transfer(w,P,m,R))
  for row,i in zip(rows,S):row.append(F(sum(M[i][j]*q[j] for j in S),q[i]))
 return rows,[min(z) for z in zip(*rows)] if V else []

def iid_exact_rows(base,V,p,m,R,x=None,t=0):
 P=[[[F(v,sum(p))]] for v in p];N=R
 A=np.zeros((N,N));F0=np.zeros_like(A)
 pf=np.array(p,dtype=float)/sum(p)
 for w in base:
  if 'a' in w:F0+=iid_contrib(w,pf,m,R)
 K=np.eye(N);U=np.eye(N)
 for _ in range(t):U=U@F0;K+=U
 if x is None:x=np.ones(len(V))
 for w,v in zip(V,x):A+=v*iid_contrib(w,pf,m,R)
 A=K@A
 eigs,vecs=np.linalg.eig(A);j=np.argmax(eigs.real);z=np.abs(vecs[:,j]);z=z/max(z.max(),1e-15)
 S=[i for i in range(N) if z[i]>1e-8];q=[F(max(1,round(v*10**6))) for v in z]
 if not S:S=list(range(N))
 return exact_rows(base,V,P,m,R,q,S,t)

def cover_row(rows,J,M=10**9):
 """Exact common omission-weight cut from a violated row disjunction."""
 ds=[sum(row[i] for i in J)-1 for row in rows]
 if not ds or min(ds)<=0:return None
 gammas=[max(min(F(1),r[i]/d) for r,d in zip(rows,ds)) for i in J]
 coeff=[(M*g.numerator+g.denominator-1)//g.denominator for g in gammas]
 assert all(c<=M for c in coeff)
 for r,d in zip(rows,ds):
  assert all(c==M or c*d>=M*r[i] for i,c in zip(J,coeff))
 return tuple((i,c) for i,c in zip(J,coeff) if c),sum(coeff)-M
