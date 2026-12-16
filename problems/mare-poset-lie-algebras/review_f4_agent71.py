import numpy as np
import sympy as sp
from collections import defaultdict
Eedges=[[(3,2),(5,4),(8,7),(9,7),(10,8),(10,9),(13,11),(14,12),(18,16),(19,17),(24,23),(26,25)],[(6,3),(7,4),(8,5),(11,0),(12,1),(20,5),(21,18),(22,19),(23,8),(23,20),(24,10),(25,15)],[(0,21),(1,22),(2,23),(3,24),(4,25),(5,26)],[(15,1),(16,2),(18,3),(21,6),(25,12),(26,14)]]
N=27
E=[]
for edges in Eedges:
 m=np.zeros((N,N),dtype=np.int64)
 for i,j in edges:m[j,i]=1
 E.append(m)
F=[a.T for a in E]
def comm(A,B):return A@B-B@A
H=[comm(A,B) for A,B in zip(E,F)]
C=np.array([[2,-1,0,0],[-1,2,-2,0],[0,-1,2,-1],[0,0,-1,2]])
for i in range(4):
 for j in range(4):
  assert not np.any(comm(H[i],H[j]))
  assert np.array_equal(comm(H[i],E[j]),C[i,j]*E[j]),(i,j,comm(H[i],E[j]))
  assert np.array_equal(comm(H[i],F[j]),-C[i,j]*F[j])
  assert np.array_equal(comm(E[i],F[j]),H[i] if i==j else np.zeros((N,N)))
  if i!=j:
   for mats in [E,F]:
    z=mats[j]
    for _ in range(1-C[i,j]): z=comm(mats[i],z)
    assert not np.any(z),(i,j)
print('all Chevalley-Serre identities hold')
K=sp.Matrix(np.vstack(E+F)).nullspace();print('trivial line:',[(i,x) for i,x in enumerate(K[0]) if x], 'dim',len(K));assert len(K)==1
t=K[0];assert (t.T*t)[0]==3
weights=[tuple(int(h[i,i]) for h in H) for i in range(N)]
assert all(np.count_nonzero(h-np.diag(np.diag(h)))==0 for h in H)
W=defaultdict(list)
for i,w in enumerate(weights): W[w].append(i)
assert sorted(map(len,W.values()))==[1]*24+[3]
p=[]
for i,w in enumerate(weights):
 v=tuple(-x for x in w)
 p.append(W[v][0] if any(w) else i)
print('reversal:',p)
edges=[edge for color in Eedges for edge in color]
Adj=defaultdict(list)
for a,b in edges:
 Adj[a].append(b);Adj[b].append(a)
s={0:1};q=[0]
for i in q:
 for j in Adj[i]:
  if j not in s:s[j]=-s[i];q.append(j)
  assert s[j]==-s[i]
assert len(s)==N and all(s[i]==s[p[i]] for i in range(N))
if s[8]<0:s={i:-x for i,x in s.items()}
J=np.zeros((N,N),dtype=np.int64)
for i,j in enumerate(p):J[j,i]=s[i]
assert np.array_equal(J,J.T) and np.array_equal(J@J,np.eye(N,dtype=np.int64))
for M in E+F:assert not np.any(M.T@J+J@M)
assert sp.Matrix(J)*t==t
print('J signs:',[s[i] for i in range(N)])
W0=sp.Matrix.hstack(*t.T.nullspace());D=W0.T*sp.Matrix(J)*W0
assert D.det()==3
print('det=',D.det(), 'signature expected (14,12)')
assert (W0.T*W0).det()==3
U=sum(E);D=U.T
prime=1009
basis={};todo=[]
def insert(a):
 z=np.array(a.reshape(-1)%prime,dtype=np.int64)
 for j,v in sorted(basis.items()):
  if z[j]:z=(z-z[j]*v)%prime
 ix=np.flatnonzero(z)
 if not len(ix):return
 j=int(ix[0]);z=(z*pow(int(z[j]),-1,prime))%prime
 basis[j]=z;todo.append(z.reshape((N,N)))
insert(U);insert(D)
for a in todo:
 insert(comm(U,a));insert(comm(D,a))
assert len(todo)==52
print('unweighted pair Lie dimension >=',len(todo),'mod',prime)
