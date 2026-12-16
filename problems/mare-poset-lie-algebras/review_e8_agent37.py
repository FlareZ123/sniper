#!/usr/bin/env python3
"""Independent exact E8 reconstruction for Mare Q3; standard Python only.
Root basis is the author's lexicographic simple-root-coordinate basis.
All matrices are sparse dictionaries, values arbitrary-precision integers.
"""
from collections import defaultdict, deque
from itertools import product

N=8
EDGES=[(0,1),(1,2),(2,3),(3,4),(0,5),(5,6),(0,7)]
C=[[2*(i==j)-int((i,j) in EDGES or (j,i) in EDGES) for j in range(N)] for i in range(N)]
E=[tuple(int(i==j) for j in range(N)) for i in range(N)]
zero=(0,)*N

def innerrow(i,a):return sum(x*y for x,y in zip(C[i],a))
def addroot(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def refl(i,a):return addroot(a,tuple(-innerrow(i,a)*x for x in E[i]))
roots=set(E); todo=deque(E)
while todo:
 a=todo.popleft()
 for i in range(N):
  b=refl(i,a)
  if b not in roots:roots.add(b);todo.append(b)
R=sorted(roots); ix={a:i for i,a in enumerate(R)}
assert len(R)==240 and all(sum(a[i]*innerrow(i,a) for i in range(N))==2 for a in R)

def clean(A):return {p:x for p,x in A.items() if x}
def scale(A,t):return clean({p:t*x for p,x in A.items()})
def plus(A,B):
 R=A.copy()
 for p,x in B.items():R[p]=R.get(p,0)+x
 return clean(R)
def mul(A,B):
 row=defaultdict(list)
 for (i,j),x in B.items():row[i].append((j,x))
 res=defaultdict(int)
 for (i,k),x in A.items():
  for j,y in row[k]:res[i,j]+=x*y
 return clean(res)
def br(A,B):return plus(mul(A,B),scale(mul(B,A),-1))
def tr(A):return {(j,i):x for (i,j),x in A.items()}
def eps(i,a):return -1 if (a[i]+sum(C[i][j]*a[j] for j in range(i)))%2 else 1
X=[];Y=[];H=[]
for i in range(N):
 a=E[i];A={};B={}
 for b in R:
  if b==neg(a):A[240+i,ix[b]]=-1
  elif addroot(b,a) in roots:A[ix[addroot(b,a)],ix[b]]=eps(i,b)
  if b==a:B[240+i,ix[b]]=-1
  elif addroot(b,neg(a)) in roots:B[ix[addroot(b,neg(a))],ix[b]]=-eps(i,b)
 for j in range(N):
  A[ix[a],240+j]=-C[i][j];B[ix[neg(a)],240+j]=-C[i][j]
 X.append(clean(A));Y.append(clean(B));H.append(clean({(ix[b],ix[b]):innerrow(i,b) for b in R}))
G={(i,i):1 for i in range(240)}|{(240+i,240+j):C[i][j] for i,j in product(range(N),repeat=2) if C[i][j]}
for i,j in product(range(N),repeat=2):
 assert mul(tr(X[i]),G)==mul(G,Y[i])
 assert br(H[i],H[j])=={}
 assert br(H[i],X[j])==scale(X[j],C[i][j])
 assert br(H[i],Y[j])==scale(Y[j],-C[i][j])
 assert br(X[i],Y[j])==(H[i] if i==j else {})
 if i!=j:
  for Z in [X,Y]:
   t=Z[j]
   for _ in range(1-C[i][j]):t=br(Z[i],t)
   assert not t
print('240 roots; full Chevalley-Serre and Gram transpose identities PASS')
mask=36330007770707533922038131104067746549920721067367324840797083399393674
sign=lambda i:1-2*((mask>>i)&1)
s=[sign(i) for i in range(240)];t=[sign(240+i) for i in range(N)]
for i in range(N):
 assert s[ix[E[i]]]==s[ix[neg(E[i])]]
 for (u,v),x in X[i].items():
  if u<240 and v<240:assert s[u]*s[v]*t[i]*x==1
 for j in range(N):
  assert (t[i]*s[ix[E[i]]])*(t[j]*s[ix[E[j]]])*C[i][j]==abs(C[i][j])
print('all root signs and Gram signs PASS')
c=[6,5,4,3,2,4,2,3]
assert [innerrow(i,c) for i in range(N)]==list(E[4])
S=[set() for _ in range(N)];dim=240
for i,j in EDGES:
 p=set(range(dim,dim+c[i]*c[j]));dim+=len(p);S[i]|=p;S[j]|=p
for i in range(N):
 p=set(range(dim,dim+c[i]*innerrow(i,c)));dim+=len(p);S[i]|=p
assert dim==360
for i,j in product(range(N),repeat=2):assert len(S[i]&S[j])==c[i]*c[j]*abs(C[i][j])
# Direct sparse integer matrices on 360 vertices (not a floating isometry).
V=[];K=[]
for i in range(N):
 A={(u,v):c[i] for u,v in X[i] if u<240 and v<240}
 for z in S[i]:A[z,ix[neg(E[i])]]=A[ix[E[i]],z]=1
 V.append(A);K.append(br(A,tr(A)))
for i,j in product(range(N),repeat=2):
 assert br(K[i],V[j])==scale(V[j],c[i]**2*C[i][j])
 assert br(V[i],tr(V[j]))==(K[i] if i==j else {})
 if i!=j:
  B=V[j]
  for _ in range(1-C[i][j]):B=br(V[i],B)
  assert not B
U={};HH={}
for A,B in zip(V,K):U=plus(U,A);HH=plus(HH,B)
assert all(x>0 for x in U.values()) and HH==br(U,tr(U))
height=[sum(b) for b in R]+[0]*(dim-240)
assert all(height[u]==height[v]+1 for u,v in U)
w=[innerrow(i,[x*x for x in c]) for i in range(N)]
assert w==[22,-2,-2,-2,-1,-8,-8,-18]
# Degree partition refinement by extracted K_i, as in the manuscript.
classes=[set(i for i in range(N) if w[i]==a) for a in sorted(set(w))]
while True:
 singletons=[next(iter(p)) for p in classes if len(p)==1]
 new=[]
 for p in classes:
  groups=defaultdict(set)
  for i in p:groups[tuple(c[j]**2*C[j][i] for j in singletons)].add(i)
  new.extend(groups.values())
 if len(new)==len(classes):break
 classes=new
assert len(classes)==8
print('360-coordinate integral adjacency, scaled Chevalley-Serre, grading, and generator isolation PASS')
print('nonzero U entries',len(U),'total arrow multiplicity',sum(U.values()))
