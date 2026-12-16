"""Finite 7^4 spin and reflection models, exact matching for all differences."""
import itertools as it
import numpy as np
from affine16_codes import graph_check
P=7;N=7**4
V=np.array(list(it.product(range(7),repeat=4)),dtype=np.int64)
weights=7**np.arange(3,-1,-1,dtype=np.int64)
I2=np.eye(2,dtype=np.int64);I4=np.eye(4,dtype=np.int64)
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=X@Z
G=np.array([np.kron(X,I2),np.kron(Z,I2),np.kron(Y,X),np.kron(Y,Z),np.kron(Y,Y)])%7
Q=np.array([1,1,-1,-1,1])%7
for i in range(5):
 assert np.array_equal(G[i]@G[i]%7,Q[i]*I4%7)
 for j in range(i):assert not np.any((G[i]@G[j]+G[j]@G[i])%7)

def spin():
 # W = sum-zero F7^7 / radical allones. Basis e_i-e_7 (i=1..5),
 # with e_6-e_7 equivalent to minus the sum of those five.
 Gram=-(np.eye(5,dtype=np.int64)+np.ones((5,5),dtype=np.int64))%7
 U=np.array(list(it.product(range(7),repeat=5)),dtype=np.int64)
 norms=((U@Gram)*U).sum(1)%7
 basis=[]
 for q in Q:
  good=norms==q
  for b in basis:good&=U@Gram@b%7==0
  basis.append(U[np.flatnonzero(good)[0]])
 basis=np.array(basis)
 assert np.array_equal(basis@Gram@basis.T%7,np.diag(Q))
 print('orthogonal basis',basis.tolist())
 # r_i=e_i-e_{i+1}, i=1,...,6
 f=np.vstack([np.eye(5,dtype=np.int64),-np.ones((1,5),dtype=np.int64),np.zeros((1,5),dtype=np.int64)])%7
 R=(f[:-1]-f[1:])%7
 coords=(R@Gram@basis.T*Q)%7
 assert np.array_equal(coords@basis%7,R)
 C=np.einsum('ij,jkl->ikl',coords,G)%7
 for c in C:assert np.array_equal(c@c%7,5*I4%7)
 # Lifts of adjacent 3-cycles generate projective A7; add scalar 3.
 matrices=[C[i]@C[i+1]%7 for i in range(5)]+[3*I4%7]
 perms=[(V@a%7)@weights for a in matrices]
 for p in perms:assert np.unique(p).size==N
 def orbit(seed):
  S={seed};q=[seed]
  for v in q:
   for p in perms:
    w=int(p[v])
    if w not in S:S.add(w);q.append(w)
  return S
 O=orbit(1);O2=orbit(next(i for i in range(1,N) if i not in O))
 print('spin orbits',len(O),len(O2))
 assert len(O|O2)==N-1 and not O&O2 and sorted([len(O),len(O2)])==[720,1680]
 S=np.zeros(N,dtype=bool);S[list(O if len(O)==720 else O2)]=True
 diff=((V[:,None,:]-V[None,:,:])%7)@weights
 graph_check(S[diff],720,229,210,full=True,complement_bound=True)

def witting():
 # Witting rays reduce omega to 2 mod 7; both choices conjugate.
 rays=[(x,x) for x in I4]
 for j,k in it.product(range(3),repeat=2):
  a,b=2**j%7,2**k%7;aa,bb=4**j%7,4**k%7
  rays.extend([(np.array([0,1,-a,b]),np.array([0,1,-aa,bb])),(np.array([1,0,-a,-b]),np.array([1,0,-aa,-bb])),(np.array([1,-a,0,b]),np.array([1,-aa,0,bb])),(np.array([1,a,b,0]),np.array([1,aa,bb,0]))])
 S=np.zeros(N,dtype=bool)
 for r,rb in rays:
  for s in range(1,7):S[(s*r%7)@weights]=True
 assert S.sum()==240
 perms=[]
 for r,rb in rays:
  M=(I4+np.outer(rb,r)*pow(int(r@rb%7),-1,7))%7
  p=(V@M%7)@weights
  assert np.unique(p).size==N and np.array_equal(S,S[p])
  perms.append(p)
 perms.append((V*3%7)@weights)
 def orbit(seed):
  O={seed};q=[seed]
  for v in q:
   for p in perms:
    w=int(p[v])
    if w not in O:O.add(w);q.append(w)
  return O
 O=orbit(1);O2=orbit(next(i for i in range(1,N) if i not in O))
 assert len(O|O2)==N-1 and not O&O2 and O==set(np.flatnonzero(S))
 print('Witting reflection orbits',len(O),len(O2))
 diff=((V[:,None,:]-V[None,:,:])%7)@weights
 graph_check(S[diff],240,59,20,full=True,complement_bound=True)
if __name__=='__main__':
 spin();witting()
