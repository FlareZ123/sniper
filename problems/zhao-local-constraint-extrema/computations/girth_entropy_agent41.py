#!/usr/bin/env python3
"""Exact small-instance diagnostics for the analytic arbitrary-girth theorem."""
from fractions import Fraction as F
from functools import lru_cache
import networkx as nx
from math import sqrt, log, exp
T=((1,1),(1,0))

def matmul(A,B):
 return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))

def power(A,n):
 R=((1,0),(0,1))
 while n:
  if n&1:R=matmul(R,A)
  A=matmul(A,A);n//=2
 return R

def trace(A):return A[0][0]+A[1][1]
def det(A):return A[0][0]*A[1][1]-A[0][1]*A[1][0]

def state(G,x,y,z):
 vs=list(G); ix={v:i for i,v in enumerate(vs)}; adj=[sum(1<<ix[w] for w in G[v]) for v in vs]
 @lru_cache(None)
 def count(S):
  if not S:return F(1)
  a=max((i for i in range(len(vs)) if S>>i&1),key=lambda i:(S&adj[i]).bit_count())
  rest=S^(1<<a)
  return count(rest)+z*count(rest&~adj[a])
 mask=((1<<len(vs))-1)&~((1<<ix[x])|(1<<ix[y]))
 return tuple(tuple(z**(i+j)*count(mask&~(adj[ix[x]] if i else 0)&~(adj[ix[y]] if j else 0)) for j in range(2)) for i in range(2))

def ring(H,x,y,n):
 G=nx.disjoint_union_all([H]*n);b=len(H)
 G.add_edges_from((i*b+y,((i+1)%n)*b+x) for i in range(n));return G

def spectral_compare(R,A,n):
 """Use rational characteristic polynomial at Perron root of R^n.
 Returns true exactly if rho(A)<rho(R)^n, for positive matrices positive det.
 Evaluate A polynomial at the larger root of R^n by linear reduction.
 """
 B=power(R,n); t,d=trace(B),det(B); ta,da=trace(A),det(A)
 # Root x of x^2-t*x+d=0; check x>ta/2 and f_A(x)>0.
 # Test sign of c*x+e using x=(t+sqrt(t*t-4*d))/2.
 disc=t*t-4*d
 def positive(c,e):
  u=c*t+2*e;v=c
  if u>=0 and v>=0:return u>0 or v>0
  if u<=0 and v<=0:return False
  if v>0:return v*v*disc>u*u
  return u*u>v*v*disc
 return positive(2,-ta) and positive(t-ta,da-d)

def test(z):
 B=nx.complete_bipartite_graph(3,3);H=B.copy();H.remove_edge(0,3)
 S=state(H,0,3,z);R=matmul(S,T)
 assert det(R)>0
 for n in range(2,7):
  G=ring(H,0,3,n);assert nx.is_bipartite(G) and all(d==3 for _,d in G.degree())
  G.remove_edge(0,4);A=matmul(state(G,0,4,z),T)
  assert trace(A)==trace(power(R,n)) and det(A)>0
  if spectral_compare(R,A,n):break
 else:raise AssertionError('no strict low ring in diagnostic range')
 # Compare a rational P to rho(R)^k via characteristic root sign.
 def below_power(P,k):
  M=power(R,k);t,d=trace(M),det(M)
  return P<=t/2 or P*P-t*P+d<0
 for u in range(2,51):
  p=trace(power(A,u))
  if below_power(p,n*u):break
 else:raise AssertionError('no finite low reference in diagnostic range')
 C=nx.cubical_graph();C.remove_edge(0,1);S1=state(C,0,1,z)
 a=matmul(matmul(matmul(T,power(R,50)),S1),T)[0][0]
 # Display values only as diagnostics; exact low comparison above.
 eta=exp(log((float(trace(R))+sqrt(float(trace(R)**2-4*det(R))))/2)/6)
 print('z',z,'S',S,'B_t',n,'low ring u',u,'low',exp(log(float(p))/(6*n*u)),'eta',eta,'high',float(trace(R))**(1/6),'J50 interval',exp(log(float(a))/310),exp(log(float((1+z)**2*a))/310))

if __name__=='__main__':
 for z in [F(1,2),F(1),F(2)]:test(z)
