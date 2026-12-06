#!/usr/bin/env python3
"""Exact standard-library replay. Usage: python verify_fano_agent9.py [fano_agent9.json].
All vectors are point coordinates in H7 (sum zero); polynomials use ascending coefficients.
"""
from fractions import Fraction as Q
from itertools import product, combinations
from math import comb
from functools import lru_cache
from pathlib import Path
import sys,json

G=[]
for a,b,c in product(range(1,8),repeat=3):
 if len({0,a,b,c,a^b,a^c,b^c,a^b^c})==8:
  G.append(tuple(((a if i&1 else 0)^(b if i&2 else 0)^(c if i&4 else 0))-1 for i in range(1,8)))
assert len(set(G))==168
assert len({(g[0],g[1]) for g in G})==42
H=[[(-1)**((i&j).bit_count()) for i in range(1,8)] for j in range(1,8)]
assert all(sum(row)==-1 for row in H)
assert all(sum(H[i][k]*H[k][j] for k in range(7))==8*(i==j)-1 for i in range(7) for j in range(7))
assert all(tuple(sorted(tuple(g.index(i) for i in range(7)) for g in G))==tuple(sorted(G)) for _ in range(1))
# Fourier conjugation permutes all point actions: H P = P' H, checked by exact matrices.
rows={tuple(row):i for i,row in enumerate(H)}
for g in G:
 gp=tuple(rows[tuple(row[j] for j in g)] for row in H)
 assert gp in G

def comps(n,k):
 if k==1:
  yield (n,);return
 for a in range(n+1):
  for z in comps(n-a,k-1):yield (a,)+z
@lru_cache(None)
def orbits(d):
 seen=set();O=[]
 for e in comps(d,7):
  if e in seen:continue
  o=sorted({tuple(e[j] for j in g) for g in G});seen.update(o);O.append(o)
 return O

def pivots(A):
 A=[[Q(v) for v in row] for row in A];n=len(A);r=0;out=[]
 for j in range(len(A[0])):
  k=next((k for k in range(r,n) if A[k][j]),None)
  if k is None:continue
  A[r],A[k]=A[k],A[r];v=A[r][j];A[r]=[a/v for a in A[r]]
  for i in range(n):
   if i!=r and A[i][j]:v=A[i][j];A[i]=[a-v*b for a,b in zip(A[i],A[r])]
  out.append(j);r+=1
  if r==n:break
 return out

def basis(d):
 O=orbits(d);T=orbits(d-1);idx={e:i for i,o in enumerate(O) for e in o};M=[[0]*len(T) for _ in O]
 for j,t in enumerate(T):
  coeff={}
  for e in t:
   for k in range(7):
    z=list(e);z[k]+=1;z=tuple(z);coeff[z]=coeff.get(z,0)+1
  for e,v in coeff.items():
   if M[idx[e]][j]:assert M[idx[e]][j]==v
   M[idx[e]][j]=v
 B=pivots([row+[int(i==j) for j in range(len(O))] for i,row in enumerate(M)])
 assert B[:len(T)]==list(range(len(T))) and len(B)==len(O)
 return [O[i-len(T)] for i in B[len(T):]]
B=basis(6);assert len(B)==8 and len(basis(4))==3
assert [len(orbits(d)) for d in (3,4,5,6)]==[4,7,11,19]
REPS=[(0,0,0,0,0,0,6),(0,0,0,0,0,2,4),(0,0,0,0,0,3,3),(0,0,0,0,1,1,4),(0,0,0,0,1,2,3),(0,0,0,0,2,2,2),(0,0,0,1,1,1,3),(0,0,0,1,1,2,2)]
assert [o[0] for o in B]==REPS

# multivariate polynomials on H7 in six free variables, with x_7=-sum x_i.
Z=(0,)*6
one={Z:Q(1)}
def add(a,b):
 c=dict(a)
 for e,v in b.items():c[e]=c.get(e,0)+v
 return {e:v for e,v in c.items() if v}
def scale(a,s):return {e:v*s for e,v in a.items() if v*s}
def mul(a,b):
 c={}
 for e,v in a.items():
  for f,w in b.items():
   g=tuple(x+y for x,y in zip(e,f));c[g]=c.get(g,0)+v*w
 return {e:v for e,v in c.items() if v}
def powp(a,n):
 r=one
 for _ in range(n):r=mul(r,a)
 return r
def summ(L):
 r={}
 for v in L:r=add(r,v)
 return r
X=[{tuple(int(i==j) for i in range(6)):Q(1)} for j in range(6)]
X.append(scale(summ(X),-1));Y=[summ(scale(x,w) for x,w in zip(X,row)) for row in H]
R=summ(powp(x,2) for x in X);R2=powp(R,2);a=summ(powp(x,4) for x in X);b=scale(summ(powp(y,4) for y in Y),Q(1,64))
assert summ(powp(y,2) for y in Y)==scale(R,8)
A=[add(powp(x,2),scale(R,Q(-1,7))) for x in X]
C=[add(scale(powp(y,2),Q(1,8)),scale(R,Q(-1,7))) for y in Y]
assert summ(powp(x,2) for x in A)==add(a,scale(R2,Q(-1,7)))
assert summ(powp(x,2) for x in C)==add(b,scale(R2,Q(-1,7)))
assert summ(scale(mul(A[i],C[j]),H[i][j]) for i in range(7) for j in range(7))==add(scale(add(a,b),Q(2,3)),scale(R2,Q(-5,14)))

P=[[Q(x) for x in row] for row in [[0,72,-9,-18,-36,26,Q(-33,2),3],[180,16,-27,56,24,Q(-88,3),12,Q(2,3)],[0,0,0,-24,-16,Q(8,3),50,Q(-52,3)]]]
# Direct 7*Delta_H calculation on orbit sums.
for k,o in enumerate(B):
 lap={}
 for e in o:
  for i in range(7):
   if not e[i]:continue
   for j in range(7):
    if e[j]<(2 if i==j else 1):continue
    z=list(e);z[i]-=1;z[j]-=1
    p=one
    for w,n in zip(X,z):p=mul(p,powp(w,n))
    lap=add(lap,scale(p,(6 if i==j else -1)*e[i]*(e[j]-(i==j))))
 assert lap==summ([scale(R2,P[0][k]),scale(a,P[1][k]),scale(b,P[2][k])]),k
# Both simplex endpoints checked.
x=[6,-1,-1,-1,-1,-1,-1];y=[sum(i*j for i,j in zip(row,x)) for row in H];R0=sum(i*i for i in x)
assert Q(sum(i**4 for i in x),R0**2)==Q(31,42)
assert Q(sum(i**4 for i in y),64*R0**2)==Q(13,84)

# univariate exact integer coefficients, independent of generator's Cramer computation.
def uadd(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return c
def umul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return c
def uscale(a,s):return [v*s for v in a]
def bern(p,l,u):
 d=len(p)-1;h=u-l
 q=[sum(Q(p[i])*comb(i,j)*l**(i-j)*h**j for i in range(j,d+1)) for j in range(d+1)]
 return [sum(q[j]*Q(comb(k,j),comb(d,j)) for j in range(k+1)) for k in range(d+1)]
T=[[84*D*P[0][i]+12*a*P[1][i]+3*b*P[2][i] for D,a,b in [(8,22,32),(12,12,48),(1,1,11)]] for i in range(8)]
assert all(v.denominator==1 for row in T for v in row)
def evalpoly(p,q,o):
 v=[0]
 for e in o:
  z=[1]
  for i,n in enumerate(e):z=umul(z,[comb(n,k)*p[i]**k*q[i]**(n-k) for k in range(n+1)])
  v=uadd(v,z)
 return v
path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('fano_agent9.json')
C=json.loads(path.read_text());end=Q(1);checks=0;positives=0
for r in C:
 l,u=Q(r['lo']),Q(r['hi']);assert l==end and l<u;end=u
 d=r['den'];n=r['num'];z=r['curves'];assert len(n)==len(z)==6
 assert min(bern(d,l,u))>0;positives+=len(d)
 for p in n:assert min(bern(p,l,u))>=0;positives+=len(p)
 for p,q in z:
  assert len(p)==len(q)==7 and sum(p)==sum(q)==0
 for k,o in enumerate(B):
  s=[0]
  for w,(p,q) in zip(n,z):s=uadd(s,umul(w,evalpoly(p,q,o)))
  assert not any(uadd(s,uscale(umul(d,T[k]),-1))), (l,u,k)
  checks+=1
assert end==3 and len(C)==3
print(f'PASS GL(3,2) orbits 4/7/11/19; H7 dimensions 3/8; 8 Laplacian identities; {checks} exact polynomial lift identities; {positives} positive/nonnegative Bernstein coefficients; intervals [1,3/2], [3/2,2], [2,3].')
