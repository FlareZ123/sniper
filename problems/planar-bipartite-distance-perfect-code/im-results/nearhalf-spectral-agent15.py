"""Finite diagnostics for the analytic near-half spectral theorem (not premises).
Python 3, SymPy, NumPy, NetworkX. No convex-covering code is used.
"""
from itertools import combinations, product
from fractions import Fraction as Q
import math
import sympy as sp
import numpy as np
import networkx as nx
from collections import Counter

x=sp.symbols('x')
P=[sp.Poly(1,x),sp.Poly(x,x)]
for j in range(1,100):P.append(sp.Poly(x,x)*P[-1]-P[-2])

def B(h):
 b=sp.zeros(h+1);b[0,0]=-1;b[0,1]=3;b[h,h]=1
 for j in range(1,h+1):
  b[j,j-1]=1
  if j<h:b[j,j+1]=1
 return b

def sharp(h,a):
 m=3*a; G=nx.Graph()
 for i in range(m):
  for k in range(h):
   G.add_edge(2*(k*m+i),2*(k*m+i)+1)
   G.add_edge(2*(k*m+i)+1,2*(k*m+(i+1)%m))
  for k in range(h-1):G.add_edge(2*(k*m+i)+1,2*((k+1)*m+i))
 word=[i for i in range(a-1) for _ in range(2)]+[a-1]*3+list(range(a-2,-1,-1))
 for i,j in enumerate(word):
  G.add_edge(2*h*m+j,2*i);G.add_edge(2*h*m+a+j,2*((h-1)*m+i)+1)
 X=set(range(2*h*m,2*h*m+a)); z=nx.multi_source_dijkstra_path_length(G,X)
 return G,z

def switch(k,reflected=False):
 m=24*k; G=nx.Graph(); E=[]
 for t in range(m):
  for s in (0,1):E.append((2*t+s,2*((t+1)%m)+s))
  if t%4!=2:E.append((2*t,2*t+1))
 for s in (0,1):
  for g in range(k):
   b=2*m+4*(s*k+g);root=b+3
   for j in range(3):E.extend(((b+j,2*(24*g+8*j+2)+s),(b+j,2*(24*g+8*j+6)+s),(b+j,root)))
 G.add_edges_from(E); z={}
 for t in range(m):
  r=min(t%8,8-t%8)
  if reflected:r=4-r
  z[2*t]=r;z[2*t+1]=r+1
 for s in (0,1):
  for g in range(k):
   b=2*m+4*(s*k+g)
   for j in range(3):z[b+j]=1 if s==0 else 4
   z[b+3]=0 if s==0 else 5
 return G,z

def decode(G,A,h,X):
 if not X:return None
 z=nx.multi_source_dijkstra_path_length(G,X);M=2*h+1
 if max(z.values())!=M:return None
 if all(z[v]%2==int(v not in A) and all(abs(z[w]-z[v])==1 for w in G[v]) and sum(z[w]==z[v]+1 for w in G[v])==(3 if z[v]==0 else 0 if z[v]==M else 2 if z[v]%2 else 1) for v in G):return z
 return None

def pseq(h):
 p=[sp.Poly(1,x,domain=sp.QQ),sp.Poly((x+1)/3,x,domain=sp.QQ)]
 for j in range(1,h):p.append(sp.Poly(x,x)*p[-1]-p[-2])
 return p

def interval_theta(h,bits):
 f=P[h]+2*P[h-1];lo=Q(-5,2);hi=Q(-2);sgn=(-1)**h
 # exact Horner evaluation over rational numbers; unique root in bracket
 coeff=[int(c) for c in f.all_coeffs()]
 for _ in range(bits):
  u=(lo+hi)/2;y=Q(0)
  for c in coeff:y=y*u+c
  if y==0:return u,u
  if (y>0)==(sgn>0):lo=u
  else:hi=u
 return lo,hi

def peval(h,t):
 p=[Q(1),(t+1)/3]
 for j in range(1,h):p.append(t*p[-1]-p[-2])
 return p

def check_state(G,z,h):
 A={v for v in G if z[v]%2==0};X=frozenset(v for v in A if z[v]==0)
 assert decode(G,A,h,X)==z
 p=pseq(h);F=P[h]+2*P[h-1]
 for v in A:
  # check actual graph pencil over Q[x]/F, not a numerical eigenvalue
  rhs=sum((p[z[w]//2] for u in G[v] for w in G[u]),sp.Poly(0,x,domain=sp.QQ))
  assert (rhs-sp.Poly(5+2*x,x)*p[z[v]//2]).rem(F).is_zero
 # rational evaluation at an isolated dyadic midpoint; use deliberately perturbed values
 lo,hi=interval_theta(h,8*h+64);p=peval(h,(lo+hi)/2)
 assert all(abs(p[j])<Q(1,2**j) for j in range(1,h+1))
 f={v:p[z[v]//2]+Q(1 if v%2 else -1,8) for v in A}
 assert frozenset(v for v in A if f[v]>Q(1,2))==X
 return A,X

def small_decoder(G,A,h):
 """Independent numerical basis demonstration; acceptance and reference count exact.
 The theorem's certified algebraic preprocessing and Dadush cover are analytic, not implemented here.
 """
 A=sorted(A);Bv=sorted(set(G)-set(A));a=len(G)//(6*h+2)
 T=nx.bipartite.biadjacency_matrix(G,A,Bv,dtype=float).toarray();T=T@T.T
 lo,hi=interval_theta(h,80);p=peval(h,(lo+hi)/2);lam=float(5+lo+hi)
 e,C=np.linalg.eigh(T);C=C[:,abs(e-lam)<1e-8];m=C.shape[1]
 direct={frozenset(X) for X in combinations(A,a) if decode(G,set(A),h,X)}
 if m==0:
  assert not direct;return m,len(direct)
 # greedy independent rows, then local max-volume improvements
 piv=[]
 for i in range(len(A)):
  if np.linalg.matrix_rank(C[piv+[i],:],tol=1e-8)>len(piv):piv.append(i)
  if len(piv)==m:break
 for _ in range(1000):
  D=C@np.linalg.inv(C[piv,:]);i,j=np.unravel_index(abs(D).argmax(),D.shape)
  if abs(D[i,j])<=2+1e-10:break
  piv[j]=i
 else:raise AssertionError('maxvol failed')
 assert abs(D).max()<2.00001
 k=math.ceil(math.log2(32*m));alpha=[float(p[j]) for j in range(min(k,h+1))]
 if k<=h:alpha.append(0.)
 assert len(alpha)**m<=500000
 found=set()
 for u in product(alpha,repeat=m):
  f=D@u;X=frozenset(v for v,y in zip(A,f) if y>0.5)
  if len(X)==a and decode(G,set(A),h,X):found.add(X)
 assert found==direct
 lev=(C*C).sum(axis=1)
 assert all(lev[A.index(v)]>=1/(2*a)-1e-8 for X in direct for v in X)
 assert sum(lev>=1/(2*a)+1e-8)<=2*a*m
 assert len(found)<=(11/3)**m+1e-8
 return m,len(found)

if __name__=='__main__':
 for h in range(2,61):
  F=P[h]+2*P[h-1]
  assert F.eval(-2)==(-1)**h*(1-h)
  assert F.eval(sp.Rational(-5,2))==sp.Rational((-1)**h,2**h)
  assert F.is_irreducible
  assert sp.Poly(B(h).charpoly(x).as_expr(),x)==sp.Poly(x-2,x)*F
 print('exact characteristic/irreducibility/dyadic checks',59)
 for h in range(2,101):
  F=P[h]+2*P[h-1]
  for n in range(3,81):
   # t polynomial, exact gcd; avoids floating roots
   if h<=20:assert sp.Poly(x**(2*h+2)+2*x**(2*h+1)-2*x-1,x).gcd(sp.Poly(sp.cyclotomic_poly(n,x),x)).degree()==0
 print('exact cyclotomic exclusions',19*78)
 seen=Counter();total=0
 for h in (2,3,4,7,12,25):
  for a in (1,2,3,4):
   G,z=sharp(h,a);check_state(G,z,h);seen['sharp']+=1;total+=len(G)
 for k in (1,2,3):
  for r in (False,True):
   G,z=switch(k,r);check_state(G,z,2);seen['switch']+=1;total+=len(G)
 print('exact graph eigenvectors',dict(seen),'vertices',total)
 small=[]
 for h,a in ((2,1),(3,1),(4,1),(2,2),(3,2)):
  G,z=sharp(h,a);small.append((G,{v for v in G if z[v]%2==0},h))
 for h,a in ((2,1),(3,1),(2,2)):
  G=nx.circular_ladder_graph((6*h+2)*a//2)
  if nx.is_bipartite(G):small.append((G,{v for v,c in nx.bipartite.color(G).items() if c==0},h))
 G,z=switch(1);small.append((G,{v for v in G if z[v]%2==0},2))
 print('small decoder multiplicity and exact counts',[small_decoder(*s) for s in small])
